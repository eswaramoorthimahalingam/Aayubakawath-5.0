import React from "react";
import bannerImage from "../../../assets/images/pop.jpeg";

export default function BanrCombo() {
  const bannerFrameClass =
    "relative w-full overflow-hidden rounded-[var(--radius-lg)] shadow-lg aspect-[4063/938] min-h-[120px] sm:min-h-[160px] lg:min-h-[220px] max-h-[340px] group cursor-pointer";

  return (
    <div className="w-full max-w-full overflow-x-hidden px-3 lg:px-4 pt-0 pb-4 sm:pb-5">
      <div className="w-full max-w-[1400px] mx-auto">
        <div className={bannerFrameClass}>
          <img
            src={bannerImage}
            alt="Offer Banner"
            loading="lazy"
            decoding="async"
            className="absolute inset-0 w-full h-full object-cover group-hover:scale-[1.03] transition-transform duration-700"
          />
        </div>
      </div>
    </div>
  );
}
