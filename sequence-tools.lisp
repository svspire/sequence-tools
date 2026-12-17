;;; sequence-tools.lisp
;;; 31-Oct-2026 SVS
;;; Routines to treat sequences more generically

;; Copyright (c) 2026, Shannon Spires
;; All rights reserved.

;; Redistribution and use in source and binary forms, with or without
;; modification, are permitted provided that the following conditions are
;; met:

;;   * Redistributions of source code must retain the above copyright
;;     notice, this list of conditions and the following disclaimer.

;;   * Redistributions in binary form must reproduce the above copyright
;;     notice, this list of conditions and the following disclaimer in
;;     the documentation and/or other materials provided with the
;;     distribution.

;;   * Neither Shannon Spires nor the names of its contributors of the
;;     software may be used to endorse or promote products derived from
;;     this software without specific prior written permission.

;; THIS SOFTWARE IS PROVIDED BY THE COPYRIGHT HOLDERS AND CONTRIBUTORS
;; "AS IS" AND ANY EXPRESS OR IMPLIED WARRANTIES, INCLUDING, BUT NOT
;; LIMITED TO, THE IMPLIED WARRANTIES OF MERCHANTABILITY AND FITNESS FOR
;; A PARTICULAR PURPOSE ARE DISCLAIMED. IN NO EVENT SHALL THE COPYRIGHT
;; HOLDER OR CONTRIBUTORS BE LIABLE FOR ANY DIRECT, INDIRECT, INCIDENTAL,
;; SPECIAL, EXEMPLARY, OR CONSEQUENTIAL DAMAGES (INCLUDING, BUT NOT
;; LIMITED TO, PROCUREMENT OF SUBSTITUTE GOODS OR SERVICES; LOSS OF USE,
;; DATA, OR PROFITS; OR BUSINESS INTERRUPTION) HOWEVER CAUSED AND ON ANY
;; THEORY OF LIABILITY, WHETHER IN CONTRACT, STRICT LIABILITY, OR TORT
;; (INCLUDING NEGLIGENCE OR OTHERWISE) ARISING IN ANY WAY OUT OF THE USE
;; OF THIS SOFTWARE, EVEN IF ADVISED OF THE POSSIBILITY OF SUCH DAMAGE.


(in-package :sequence-tools)

;;; Mapping over sequences generically, since this is impossible
;;;   with (loop ... collect ...)

(defmethod map-seq (fn (seq sequence) &rest other-sequences)
  "Like mapcar but it also works with vector inputs and returns a vector
   in that case. This is slightly less general than #'map because
   this assumes the desired output type is that of the first sequence."
  (apply #'map (type-of seq) fn seq other-sequences))

(defmethod mapc-seq (fn (seq sequence) &rest other-sequences)
  "Like mapc but this works with any kind of sequence accepted by #'map"
  (apply #'map nil fn seq other-sequences))

(defmethod sappend ((seq sequence) &rest other-sequences)
  "Like append but it works on general sequences. Output type
   is that of first sequence."
  (apply #'concatenate (type-of seq) sequence other-sequences))

(defmethod as-list ((list list))
  list)

(defmethod as-list ((vec vector))
  (coerce vec 'list))

(defmethod as-vector ((list list))
  (coerce list 'vector))

(defmethod as-vector ((vec vector))
  vec)

(defmethod sum ((seq sequence) &rest rest)
  "A bit of syntactic sugar over calling #'reduce directly when all you want is a sum"
  (apply #'reduce #'+ seq :initial-value 0 rest))

