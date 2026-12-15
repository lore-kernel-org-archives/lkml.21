Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797346540;
	b=UKCkvUGnQONWddXDHP/Ycq7vCl9cvG+8hvMA4PULw1aCBlMnMe9T0xJzNKiTlsbGj46N
	 Us0TOOopkmtx1FHQavql2SkwjKuNV2VOxCXHBiK5a/kS5/c9XLpeKl6f3FFmyBvBypRcs
	 x/4o+WX4ZM5TA+Gzt7qoW9s9+FmHqpI1jWxJ0X9GxXNUvsqQ9tMXELV8p7+hl15gE2+fP
	 rYcbSi5ar/tG7606mtAmTNS8UR5Lg6PHbJj72+VxikE1v8ZCQ+qGNtolulMMmtnKOUCXI
	 aod0xLWhtaUE6j9WGH2f7pAdCvQdNdy+L8o4poLWSY6ryBXiRPTEaxdZKkE+/JztwsA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346540;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=uKBuKEVEw7EmA6eFzVJTfXZKXvrbTmZEm4dMoOOzodA=;
	b=QuVunCdiVDi/AmQMGr6PWQxROJVnuDXInvs9+EvbkHVi7jWA1txbNph99DPgK1PpgqnZ
	 2xC0kauFTg0b0QXwoMGbs+OA4V/BTuRZsHPTcKGXPc97i+ILCPewk33U1oRcuQTzHxAax
	 2t6BTB3rN7+uPfzBZBOPpJQ+Q2z+0/qrwAwCzc0qEjFAabEl11uODmvAqkTIopvePsjCy
	 873KaBv9NRmjAeIJxJ2w1kWR8KYzoUqM3o3J2pLm5T0KMj4N8JCVRRUjReUkeyEHv6hM7
	 tpcQk4j0nmOw+g1l7M1dGbBAP+psiP2rFpdg2OjQRhqq1H6VfucSMdO5l+mp/UGfkLQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mechasystems.com;
	spf=pass smtp.mailfrom=mechasystems.com;
	dkim=pass header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=EO2qxLXN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E5C1606A680
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:55:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E5C1606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mechasystems.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=mechasystems.com header.i=@mechasystems.com header.a=rsa-sha256 header.s=google header.b=EO2qxLXN
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a3c08d6928so1322677c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:55:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797346538; cv=none;
        d=google.com; s=arc-20260327;
        b=W13wD51K3+mzjoj0gxz57Jd6m32uFqDbLsG1f+5718VHkAh+hu3uAuE0NSBg0I3JHn
         ez+5EMrwmSWUU4CvsoRQ9kkicZiVAadZoDxMZWtiYvP60wn/pWKWcCivcEtPkn5lbRHA
         0zuuOoOUSpi3Np+yOlFUT4QrsIcLLPLo1f3cRKBNFzhG7/ggj37KEhyI22kTbYldVClo
         Nx/zLHAwRtgeYGLdIv4NyDxq7zKaxzOixRO6ffiH2ks2IIJUj+/qU4LD/mHLR2p/6HQZ
         YAlErqYAxTAD3gX2nc/mf98i99RBlk8+3glh/0kHLKFWPIzclnbx+CLQAp/Wy/QFBL9W
         JMrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=uKBuKEVEw7EmA6eFzVJTfXZKXvrbTmZEm4dMoOOzodA=;
        fh=XsZ1DSpFTS1HhoQ6iZbQ+defBxdI38J4RvSElgcpj0M=;
        b=qde7UluVdJJuNxQn5/2QrFtTcGXILOPTdHQlM4SUUz1L+Cx8VsSyTao198A0l3TjR1
         XJXuwvLE2doN55xfPgrKQ6V8oojt8mFW/Mbpz0FueEQ8AUJ0v1G/XsgxDCzIJSg/dfKL
         Wh6X2pmsoqW+ChBVWj64RanhcdwtR/3N4DVdRgP8Zlo3jrH8LlF7H9yn1LCnlb7qo8Mi
         jzY/DFg9Z10sKy+LIzY1cNeJkP4i9XKKyJ3dGYbUOA6sejYC+RXVHsVgoxvTHdVfWj+V
         TspHWk6vtzqmAbBLLq9uY5GKfdapgvSLgswlUGN4LQQEMjZs+vUFStuPCbLrvB8M+Rgn
         K0Sw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=mechasystems.com; s=google; t=1797346538; x=1797951338; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uKBuKEVEw7EmA6eFzVJTfXZKXvrbTmZEm4dMoOOzodA=;
        b=EO2qxLXNu0ZHedDnHGZGrp2sK5k8dN1zpZxBMvo8FDIqLTL52jJ/B9pdmFsrsuAD1o
         26WuaJIhRb85l3iYbeK/qIBce+8HEgrJXNch/Lk9+Icxxz778VWX5DrJmPukg3z3vGQZ
         VDSiG0m3kMtPP7NcfcuVv7iBayz7BmKKpT15UYkMZ5qZHhGpTm4WHX++yZ/ILE4JunJH
         +HXoWcyeo1Q9dKVyg9a6WwXOli9yyQ5icCzV8+g0ispY3u+TubQVFp+w3UzINXU3+z46
         k2Zxoq8vvGFP8tkN64QAODxchGpHtCIt51AJw9NkJgwz+f8oF6JpZc3zapgiSspkS4cD
         LDHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346538; x=1797951338;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uKBuKEVEw7EmA6eFzVJTfXZKXvrbTmZEm4dMoOOzodA=;
        b=f0G/11gjvqEaXEd/OuWfx73m+KVe96fCoMEGJ7nBJi5Kj+s0pnBy6LSBcX2fp8V6+h
         Q0VE3Ic1r1Hy2+YkPdgrHkTg3C55LcjBAoCt+fVwBS0cgQY2KUmfbAQYgLgngkEzTNhQ
         y1y6R7pOmC650jdDFvq286ykQTzje+ZMtIkN1Qrto9lHpK9PogxguCVUXRrB5+K4O/BC
         B/YZOL48BxOgs0PSpLTTXHyN2SKzjTuXDIwV4pQF9YM87+BtAnBU168XiYFxI7s8q90w
         WpH4oaUz8/lnRm7xSClzd4LBYkKjx53VgMR/oPyahEYro3ErabGAsMpV0hzRLPsEECgW
         L6Ng==
X-Forwarded-Encrypted: i=1; AL+hErE+rFw8jLpZvrgsPc31Hrz4eKfaWuzSGHNq7rqFB+52yElffdiwc88jXldFAHAYbgmDyaZaHFTetK/1ByI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdrHjIdnBRAHUxxZWXayZ+Z1A15Tz+iJVcW2qYHbYvpBiDQgVw
	D1T121INLMR/hVTTe3VuxAAo/sNjlbAZonE84bd48kBIc8eRpVqt1alcpov9VqBMInzAWxzEjtA
	vuSvSxhGVlDxQ5SGmKtRcWsRcG93DDNxditDBhKRpoRBGjGQ6t6a/X9g=
X-Gm-Gg: AZFdTZe3tKku83bhEW/l5Ceyo9mZ2sbRH8j273AJ5RsCqEf48UXIhvaNXRiExxTSlW9
	jKTjOPxvIZmNF7A2i0zVGKJELqB4CUB1tPcgrdkgEqRWcGBC9/lJwAdHfxeTuWC0letJCClewxs
	DibOKcYL1nxqnZNIq3aVWhYUQt90hO3KuUqjnoNoScnxwuP+/17OCxdwRZO2819TqO+xSaufuKe
	ej6LxnzO4VwlGkpL21LZcI/8A/xASIoh7yeJk6Y8SQp6smQrornzq4DBodDzWoGR4LOcInwAi8W
	F/J4pf06SeeLpW5bOUYQcSm2kskf/hHPpI4b1UEwEQP0QPo/bWNCpelAzi1QvUSksiLDTq+iLhk
	hiJ6rtb+95GbSIDSSr541Pkufp7x+5/4EO8LfElUcGTIxcXMVgNfadO5UQx7lM4zB5wT6yfqOCF
	6KlnM=
X-Received: by 2002:a05:701a:cbd2:10b0:1b7:7922:68b8 with SMTP id
 a92af1059eb24-1b783b10614mr1935027c88.5.1797346538277; Tue, 15 Dec 2026
 06:55:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Advait Dhamorikar <advaitd@mechasystems.com>
Date: Tue, 15 Dec 2026 20:25:27 +0530
X-Gm-Features: Aa3M54oL0as73XoxVugcYbrBzq7RUzSORc-K7BED7Jiqp9sJfaXCj4PpRyJGxKA
Message-ID: <CAAPs2HRD0tdyT8sz2phFUQhkSPQ_nx7+GSA=OimAqV4kxcyoeg@mail.gmail.com>
Subject: usb: dwc3: imx8mp: avoiding xHCI reinit on resume without USB wakeup
To: linux-usb@vger.kernel.org, linux-pm@vger.kernel.org, imx@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Cc: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Ulf Hansson <ulfh@kernel.org>, 
	Frank Li <Frank.Li@nxp.com>, Sascha Hauer <s.hauer@pengutronix.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Xu Yang <xu.yang_2@nxp.com>
Content-Type: text/plain; charset="UTF-8"

Hi all,

On i.MX8MP (Mecha Comet, dwc3-imx8mp in host mode with an onboard
GL3523 hub), USB is not configured as a wakeup source (explained later).
So, the glue's power/wakeup is disabled, and the dwc3 core child is never made
wakeup capable, dwc3_suspend_common() always takes the dwc3_core_exit()
path in system suspend, and genpd then powers off the HSIO USB domain.
Every resume ends with "xHC error in resume, USBSTS 0x411, Reinit", "root hub
lost power", and port resets on both halves of the hub, costing about
~2 s on device resume due to the reinit. I am trying to bring total resume time
down and this seems to be the largest cost.

Making USB a wakeup source doesn't seem to be an option: with wakeup
enabled on the glue, dwc3-imx8mp arms USB_WAKEUP_DPDM_EN and the
wakeup IRQ, and the system wakes up immediately after entering suspend.
I don't need USB wakeup, only for the controller to keep its state.

To avoid the reinit, I kept the controller and PHYs powered:
- set GENPD_FLAG_ACTIVE_WAKEUP on the HSIO USB domain in
  imx8mp-blk-ctrl (the USB PHY domains already have it);
- in dwc3-imx8mp, behind a `keep-power-in-suspend` DT property, enabled
  wakeup on the dwc3 core child only (so the core is kept instead of
  dwc3_core_exit(), with no wakeup armed on the glue), kept the
  suspend clock on, and set the awake path on the glue and PHY providers.

With this, xHCI resumes with its state intact, the USB2 side of the
hub no longer resets, and device resume drops to ~0.5 s. The
SuperSpeed side still resets, which I am investigating. Suspend
current goes from 0.029 A to 0.036 A.

How should I upstream this cleanly?
- Would dwc3 accept keeping the core powered when USB is not a wakeup
  source?
- Is a DT property acceptable for this, or should it be runtime policy?

Happy to send a series once I have some clarity.

Best regards,
Advait
