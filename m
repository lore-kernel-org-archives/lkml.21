Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797554441;
	b=BpsDgOaNsE2X8ElbOTh95t+ZOALJ2JCqjqFnzhWOridqKMJCLQzO1kZ31jMyLUJVqUvS
	 dmLQaa4AQmK9loKDpQgp7Iz+r4GQoIF8cfWmWzz8mau6u9R0eaACAzH4iT38J9MBYOfLi
	 sVWY05Y307qrMPeSmCLg+P8WWuURwENrsPMDuxjJGB6hvuf4RoW/5ozhPgZKgMsltb4fv
	 OWVOmO+C83O4N8pil3WQrSp2m8irZvfKuoVLunk0ikOCmxmlS5elcS7ILtp0GW1tjOlX4
	 Re6GUX6HGhC/8ccDjKLx2SuwNj+kjR7wnFmum0Ap068M3uqXrdHGzR2P2gDMQBpGqpQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797554441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=x9ZdzkhkydtggFiNMIzDTHL7lZawBddvFEXdjmbneBE=;
	b=XaWjrx1zBOApI4Xkv6O7DgVx+w/GWVX+A+EN5d1dO8BMQpU+E3SdZzIERMrj57cajY7X
	 M8TTFtNihr+fONOufS99HWLemjC1Rk7LGFJNfydts4b47R0K8mSoZcfAjs6C42l8Mza39
	 48xJT4lrOOvGIlTWGpLXFHyy8EHvmkUk05vZkoYbF6N+Blyt7BpPTV/Urv10HTaY3xf5m
	 GKT+9fDaz6BE3WRNgBLnJhRYAVfe2ySyoP7XJyidbhjviDK2BAXuDvCavZd+X5TvtKkAG
	 mclSBfbuwsHzarOC9n3uUkmxfQ6qqkYxk6ehlnJHtffZ74BSEWKIBU5Lp/QFITY39iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iLyautss;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A689B606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 00:40:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A689B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=iLyautss
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso615951a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 16:40:40 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797554440; cv=none;
        d=google.com; s=arc-20260327;
        b=Zgg4kJJ47sx5TGIkDe9SuaXFFM8SZeSFuMMY0ZnkVG13sGMXVhDRxyBvo+ScMk0jDO
         it/YLbQAaEbulzJwXTegWy36CDhZzNpWZx5coEdYwPzR4PA6ggM8Un/SohEVTQb1xXdV
         TBtt2LXJ+CPfoDW2qu1Ja7mCTSHhy/n5nAr/6FaT+JxRSRM39lRDxhxSyxTeg07ETsF2
         tiuklhVw2FVHL8+LtqiEdLLo8KgwuHS3i3vdotH/GqIr+neCxizZGWG/GteJ+M5SBC7X
         TZSXeVxI9/Z1owQoiOIdPOmf2j+mpn6tWxCmUGaVb6HVuVMgU7XFNwjx1xhZ+lrn704a
         gEaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=x9ZdzkhkydtggFiNMIzDTHL7lZawBddvFEXdjmbneBE=;
        fh=M0/ikKLat0u/9tLB7wVqwtZRyt+LrGjJ346Q+wykOpg=;
        b=piBOqv3RkUScruCf86tFtYwtpZehu42QJVgIWsEHrGMfij0A8VfhW4ntqkGxWsHoZD
         aJNRCnw4FzBicn4O5HdNcObwtDNl5ujUwBeV011UICmS2TwQPeB/reG6suOfMqZ5j0uU
         oaZwfd9rBhV/uYbFwDUVYMmXkeoaWizZ/oZ6QdkZpSVnKILQQgs1YNfrZ7yS8FCDQK6z
         2ICVrPufZsAssfhhVj1DrxBf2Y32sJAFuG1Zv+hDB6BylVChIiLCU+b08GwShomeVGF2
         ru2VFKIV0GMhtqC9trkjrQYm2QzqMCp5oUjUifDfIPTkh22ypyg7TK4ePibqjMIaFJUQ
         1eew==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797554440; x=1798159240; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x9ZdzkhkydtggFiNMIzDTHL7lZawBddvFEXdjmbneBE=;
        b=iLyautssvP2ly9owkw7VNWffar8tg5dIXM1P0T5OTLKeTD0YkwNm6BAGBwY0QHPaAH
         7fCl0Hliavh48ruW8bCu8GYxTkSHjLxGGW4OOADqYEReiqxUlM+2XVIxp2G0RxFTCkgz
         gx5mhKb11DCmZbEFkMt2nn3401H83UhzfbhiwJjt83kflXabiqBIPTr1gp6Osbq8zgeP
         Ezz8KW5CknNYIaNV3ORHudzQJCjJ6T7rAVbxX4p5QJY7BtomCx5DJgV7b5ObGfczUekC
         RhKiUFUHh9Cf87Rlo4ZNYzrYsRYq0f9D8xzz6jYstjmU3sv/EVkbmyRg/8L1w3hXh44W
         wRUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797554440; x=1798159240;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=x9ZdzkhkydtggFiNMIzDTHL7lZawBddvFEXdjmbneBE=;
        b=J36Eb3VdqSIuO3scR+83af6IEqzXN6tP0+4OX02OGOZuKkalqOG4D3oJmmborYrKDN
         nJV8t2rQHUv5K3SI0K/NOD9pi2BaUvSPtbR6mOIn1o9QrjsRsia/wxnX+m2gvRWHBnNi
         aIrryF1DPeKl3fEkSuqZWSVDL8QINbtTVYHdWHGBimEzaRoietA1ZNcsHAFuwnsVlspn
         XT1OMW99kXNNbBbTstAwu6dpyj+Ya8E27vPxj3XA/xDcXuCwmIfzuOD9zp01eRDl9SS/
         FHJ2DYimc0g0LYD7WJuFFsX18Y+a1H1y+CuR+vBP0JZFdJwzQm+2Bic4OtrMpi4zjiKB
         uTlA==
X-Forwarded-Encrypted: i=1; AL+hErGJlJXhsTaPHYuvw67T7yIOImm7uRY08JtiwyPBMmdJIO6hwMWo+m6YDVQ2K9ayT5oKlrN+NcP3dgaHYpA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+5U4oBpCzrj082BZ158BV2jk8V+EuUB26HFcpuS/5Sg4W6GID
	njv8+X6GPIBStCl5rg6RAPGoAE8yZ64Rd/QgtXLuXUG2DG/J1fdzOHx+5rCjCrW0FosQ4a4NtvZ
	VmN69Lf1mcWK4vupOzkCeqM7fDBHdXuFLXIPhVCdUkg==
X-Gm-Gg: AZFdTZeOqOi65Qdz34x3vOtVeUHHZgAg2mtgKcahfdRzym0xJg/+RQAHco+44Ao6TJM
	TIiZLwiov6X0RNFfAZ2qrGb8f1OBpMd8DNpRRLEQzbxbgMJeuMgoC1bTDEHT9rfySLDNxRSX1J2
	ZEIoQM0nWzLfPHoygnrQ10+zDA0oOOS1+IoPwp+xvOfJ9SJFgzQ0UCHNp47uyIjx6vl8miXR2Uk
	QdVw+jVmeIxEu7xeZLPfJweXGODyGiLQKIzxDF+JoN/dWKsDVtraVOKOOfQAJn37D1Q9rva6Sj4
	4l+1XW96Y6EdU7lFCheCWl47NtdPRJtxY+RBN1imFeVX6rv3haJhRpD2eEcf7YEQNrTOY779e9A
	+tEDUCAq7y+fQ7KvTLOQFHLaQeNJ81t8yt0hUg9jcnjkUxTz8rgN9DPdzdoU7B2QXqwt1byPXGc
	VTqg==
X-Received: by 2002:a17:90b:4fc4:b0:3b9:47df:639 with SMTP id
 98e67ed59e1d1-3b97013dd36mr2915084a91.11.1797554439803; Thu, 17 Dec 2026
 16:40:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-mt8196-smmu-wrapper-v2-0-d96223b83c43@baylibre.com>
 <20261217-mt8196-smmu-wrapper-v2-2-d96223b83c43@baylibre.com> <sashiko-outbox-276411@kernel.org>
In-Reply-To: <sashiko-outbox-276411@kernel.org>
From: Alexandre Mergnat <amergnat@baylibre.com>
Date: Fri, 18 Dec 2026 01:40:26 +0100
X-Gm-Features: Aa3M54oz9Yo8uJRnOc-nkGtDWV181SUz7P3eKDFwgq-rFRgd5zV_kQA_GK_DvO0
Message-ID: <CAFGrd9p8GNWs=-_5mZszRfm4QX_FrwQ9GAbQEDAPDOihAnOg=Q@mail.gmail.com>
Subject: Re: [PATCH v2 2/2] irqchip: Add MediaTek SMMU wrapper driver
To: sashiko-bot@kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"

Hi,

On Thu, Dec 17 2026 at 23:49, sashiko-bot@kernel.org wrote:
> [Severity: Medium]
> Can the posted writel_relaxed() to MTK_SMMU_WP_IRQ_DIS in
> mtk_smmu_wp_irq_unmask() drop an early SMMU interrupt?
>
> wp->base is Device-nGnRE on arm64, so writes are posted relative to
> smmu->base.  arm_smmu_setup_irqs() unmasks the wrapper IRQ and immediately
> enables SMMU interrupts via arm_smmu_write_reg_sync(); if an interrupt
> arrives before the posted unmask lands, IRQ_DIS drops it before latching.

Right. The unmask done by request_irq() is followed by the IRQ_CTRL
write to the SMMU, which can reach the SMMU first, and a source that
fires while it is masked is lost. v3 reads IRQ_DIS back after the
write in irq_mask() and irq_unmask(), as the driver already does for
IRQ_ACK.

> [Severity: Medium]
> Should this fallback path also mask BIT(src) in MTK_SMMU_WP_IRQ_DIS before
> acknowledging the unmapped source?

No change here. The probe masks every source, and the core unmasks only
the sources that are requested, so a source without a mapping stays
masked and is never latched. It can only fire if IRQ_DIS is back at its
reset value after a power-off of the wrapper, which is the next point.

> [Severity: High]
> Will wrapper state be lost across system suspend when the required
> MT8196_POWER_DOMAIN_MM_INFRA1 power domain powers off?

This is known and stated in the cover letter. On the board I test with,
the boot firmware holds a vote that keeps MM_INFRA1 on, and the wrapper
and SMMU registers are unchanged after s2idle. If the domain did go
off, the SMMU would lose its configuration too: arm-smmu-v3 has no
suspend support yet, so restoring the wrapper alone would not bring the
interrupts back. For the same reason, runtime PM in the wrapper would
not let the domain go off while the SMMU in it has none.

A resume_noirq callback that restores the wrapper registers belongs
with the arm-smmu-v3 sleep support [1].

[1] https://lore.kernel.org/all/20260929034510.2023173-1-praan@google.com/

Thanks,
Alexandre
