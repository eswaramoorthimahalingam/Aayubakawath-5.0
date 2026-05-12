import React, { useEffect, useRef, useState } from "react";
import banner from "../../../assets/images/ban-2.jpg";

export default function ShopPageBanner() {
  const [visible, setVisible] = useState(false);
  const ref = useRef(null);
  const bannerFrameClass =
    "relative w-full overflow-hidden rounded-[var(--radius-lg)] shadow-lg aspect-[4063/938] min-h-[120px] sm:min-h-[160px] lg:min-h-[220px] max-h-[340px]";

  useEffect(() => {
    const observer = new IntersectionObserver(
      ([entry]) => {
        if (entry.isIntersecting) {
          setVisible(true);
          observer.disconnect();
        }
      },
      { threshold: 0.15 }
    );
    if (ref.current) observer.observe(ref.current);
    return () => observer.disconnect();
  }, []);

  return (
    <section className="media_cutom_control w-full max-w-full overflow-x-hidden px-3 lg:px-4 py-4 sm:py-5">
      <div className="mx-auto w-full max-w-[1400px]">
        <div
          ref={ref}
          className={bannerFrameClass}
          style={{
            opacity: visible ? 1 : 0,
            transform: visible
              ? "scale(1) translateY(0)"
              : "scale(0.98) translateY(24px)",
            transition: "opacity 0.7s ease, transform 0.7s ease",
          }}
        >
          <img
            src={banner}
            alt="Wellness offer banner"
            loading="lazy"
            decoding="async"
            className="absolute inset-0 h-full w-full object-cover object-center"
            style={{
              transform: visible ? "scale(1)" : "scale(1.03)",
              transition: "transform 0.9s ease",
            }}
          />
        </div>
      </div>
    </section>
  );
}
