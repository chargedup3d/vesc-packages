;! Vehicle values.
; Carved out of main.lisp. This file is one contiguous run of that
; program and is read back in its original position, so the order of
; evaluation is exactly what it was.
;
; pack and battery state, and the build stamp

@const-start
; pack state, filled in by the bms frame from the link
(def bms-n 0)          (def bms-cells nil)
(def bms-i 0.0)        (def bms-ah 0.0)     (def bms-ahfull 0.0)
(def bms-tmax 0.0)     (def bms-tmin 0.0)
(def bms-charging false)
(def bms-v 0.0)        (def bms-soc 0.0)
(def bms-last 0)
(def e2-last nil)
(defun e2-live () (and e2-last (< (secs-since e2-last) 2.0)))

; ANT BMS on the second BLE link. Off until a battery is chosen, because a
; display with no pack attached should not spend its radio looking for one.
(def cfg-ab-en false)
(def cfg-ab-mac "")
(def cfg-ab-period 5.0)   ; seconds between requests; a pack is not urgent

; Regen is also current into the battery. Only replace the riding page
; after 20 continuous seconds of both stationary speed and charging current.
; Track actual speed-bearing packets: unrelated CAN status cannot keep an
; old zero-speed reading fresh. The BMS normally polls every 5 s; allow 3 s
; for its reply, rather than using the cells page's 30 s display timeout.
(def charge-speed-t nil)
(def charge-bms-t nil)
(def charge-since nil)
(def charge-on false)
(defun charge-reset () { (def charge-since nil) (def charge-on false) })
(defun charge-eligible () (and cfg-auto-charge cfg-ab-en
    charge-speed-t (< (secs-since charge-speed-t) 2.0) (< (abs d-speed) 0.5)
    charge-bms-t (< (secs-since charge-bms-t) 8.0) (> bms-n 0) (> bms-i 0.2)))
(defun charge-update () {
    (if (charge-eligible) {
        (if (not charge-since) (def charge-since (systime)))
        (def charge-on (>= (secs-since charge-since) 20.0))
    } (charge-reset))
})
(defun charge-speed-sample () {
    ; A returning packet must not hide a gap while the drawing loop slept.
    (if (and charge-speed-t (>= (secs-since charge-speed-t) 2.0)) (charge-reset))
    (def charge-speed-t (systime))
    (charge-update)
})
(defun charge-bms-sample () {
    (if (and charge-bms-t (>= (secs-since charge-bms-t) 8.0)) (charge-reset))
    (def charge-bms-t (systime))
    (charge-update)
})
(def bl-night-on false)
(def btn-debug false)
(def touch-ok false)   ; the driver loads in its own thread
; printed at boot so the running build is never in doubt
; Bumped with every release. A board in the field prints this at boot
; and answers it over the REPL, which is the only way to ask a unit
; what it is running - the hardcoded date this used to carry never
; moved, so every version claimed to be the same one.
(def build-id "v2.13.1-mode-sync25")
(def layout-ver 13)   ; bumped when auto placement changes


@const-end
