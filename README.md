# kramers-kronig-diamond
Numerically demonstrating the Kramers-Kronig relations that connect the real and imaginary parts of the refractive index by comparing KK calculations with published data.

Causality forces the real and imaginary parts of the dielectric response to be related by the
Kramers–Kronig (KK) relations. In this problem you will demonstrate that connection numerically for
Diamond

# Task

• Obtain tabulated values of the imaginary part of the refractive index, k(λ), for diamond covering
at least the deep-UV through the near-IR. Cite the source you use.

• Numerically evaluate the Kramers–Kronig integral to compute n(ω) from k(ω). Plot n and k
versus wavelength on a common axis.

• Compare your reconstructed n(λ) in the visible (say 400–800 nm) against the tabulated n(λ) from
the same source. Quantify the agreement.

• Now repeat the KK calculation with the UV absorption band (below ~230 nm) artificially set to
zero. Plot the resulting n(λ) in the visible and briefly comment on see. Anything you can
conclude about the physical origin of diamond’s visible high refractive index?

# Practical notes

• Tabulated data is typically given on a non-uniform wavelength grid. You will likely need to
interpolate onto a uniform grid in frequency (or log-frequency) before integrating. Justify your
choice.

• The KK integral is a principal value. Use any standard numerical scheme — trapezoidal rule with
the singular point excluded, Maclaurin’s method, or an FFT-based Hilbert transform are all
acceptable. State which you used. For this you can look up internet resources

• Your reconstructed n will be sensitive to where the data is truncated at high frequency.
Comment on this in your discussion.

# References

• H. R. Philipp and E. A. Taft, “Kramers-Kronig analysis of reflectance data for diamond,” Phys. Rev.
136, A1445 (1964): https://journals.aps.org/pr/abstract/10.1103/PhysRev.136.A1445

• Tabulated n and k from the Philipp–Taft analysis (downloadable as CSV / TXT):
https://refractiveindex.info/?shelf=main&amp;book=C&amp;page=Phillip

• D. F. Edwards and H. R. Philipp, “Cubic Carbon (Diamond),” in Handbook of Optical Constants of
Solids, ed. E. D. Palik (Academic Press, 1985), p. 665. Useful for an extended tabulation that also
includes the weak two- and three-phonon IR absorption.
