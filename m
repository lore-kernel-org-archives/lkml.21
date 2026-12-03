Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796256487;
	b=SvmUH1FSzPS7934hQJEnv5QRwOto1ela7JhkYarknrUM208C/jQcHw1yFVT0/X+4Ugt1
	 EkJAgCfKsaCF5RyBzwy24I86t8q4EzY9GgD6J+koqNrQeHI1i243Yw7g6o8jigEQWjez0
	 cgVsH6Zi2GODbUVFRNHyKCvEtPwdmM4VlJPUJ/z0ZVJVhDwo81MgeFveEGIh1hFJBG1ae
	 SbQumMkuKVAx0K1pcOMOSTbicCdnVFdvoK1RWF5ds1EJlK0eMY3e6Z8c2eO6MCKQsNi4/
	 hbqC6rJ9++l6+mF41Xn1whc5+UD6dbvaYvDuGyKugvNvTDRplDc/lcPqGI3mrJ1e4kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796256487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=3tBDirwpHaQJNj5+VCjvNrEUoiuvvSv4NNx+ZLJFUnI=;
	b=bd2jYtb/aBk2vJsroK4zSCFNdiWoSHzXyq/DobC/o6XAoD/QvOVTPcPLNZupRiiyronx
	 e1mtonYzHrRCCZMlfL/TSaA5I8EmcgBwkXlTFQ8EZfzZmo5RRyN69tYEpVKzzgTLrGOqA
	 ZhXmx3uK2jo1BOgJkOj9r8GWTuL4UmTCE3zvNHK+UAryfep1ULzFF1BB7UvnCwzQ06+0w
	 f6VDk+AqP9ym68Pgj/KLlxPlkzeJBAs0R281o9xEStRDNXoDkPymS8dpJfQ45uK+rkUXD
	 psEV7uFGBU+oqMRlzOQCqcIK2s+RgUP+FxII9TtflfScR21HeSdHx+79js1KzyACuqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eaEkq1Ad;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1FE3606A685
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1FE3606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=eaEkq1Ad
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f03920c477so113460905ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796256486; x=1796861286; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3tBDirwpHaQJNj5+VCjvNrEUoiuvvSv4NNx+ZLJFUnI=;
        b=eaEkq1AdQ3JMLthOl7mMxKCPWN9awt5+e9fGkcO1zsVUBsUNVNAzBINx7/BV3B26tN
         mcDoqUQt9UlGuSEet6tpbWSkwwfTqfbOR06mRnMYzHRFYL8EmdhdPL0RN7Jd8ydZCe+v
         7Ay//iuaYL01eTdYgwRF49Ec10uqYITGWXl63kJ/kadIpefZBRjqYTBtP9wIFwmu05Rz
         kQJfN0CD8nhbF1SenwOrEM/vfBBq9E41shaksL0OgvaCIYcNSo01akd0ak6TkpWhislJ
         q9d/gGDfHcx/eOXgezK//Ub6aN7fU2vW0W4T6gbIgETnRI45CVGPQOjRcl+W1LpkgFdZ
         2yxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796256486; x=1796861286;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3tBDirwpHaQJNj5+VCjvNrEUoiuvvSv4NNx+ZLJFUnI=;
        b=RSqtJszvp08woemBKpCpGCsuvqcvUvfWyJ4lp23WILJdxKTMuNUzL3jufQibBa0h6U
         y6105DNGZ6LMNw8KHlOhOURJZdV8VYp16ILMgZ24PjVv0Wd1y8RVqkFXyLd1qfOCeVXN
         n2qSHNQDpeGPvdzo5G5VRQf0ElI/8PGW2jdQp7eMmuCvQhLtXoV9zB6nA1KfTUJwjkK1
         biHd3MfOuiRwU54ynVNCa1dWuiz85ubLeBG4MCgDVuoPtGvr/DtgrpEgxagz75WhSg+u
         ADrAgWGpuvAxwnYeJRtXKxIGlCiIa+ewQZpaMe9uO2DqLmsrHARhtXv7z8cXtPxjaq1I
         aeuw==
X-Forwarded-Encrypted: i=1; AL+hErHnGXm58jF2Kyqp47GRPrnMFlwk0fMIzDDobXFqx7u7bUL8RvAsIB+dQ+gc+eIrAQjXMkmdlzx8CcTyzDU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ruAG6KUTDqwvxTGlZq0nJUcZMz1Zd1ya2RCF78lAP/Vjg+Spg
	dbjsU/vBxC5z/nmplY1WClNoHvak5qtIaJjvjtWDIxKL3dErD096Tq7G9SjyQZWJQoE=
X-Gm-Gg: AZFdTZc+N/+Mx+0GX9H9ECRjJDdkSZyb0ZRVe5mzV2WV6RKPiFPDllIWeXBCz3C/cui
	oj97BX+c8Jg7W+Zn+H8MG342o3fZgk1YbhWFFlPqc4fYMJ/F0pquQwGPbLZI2BSMcaCPBPG73LN
	Z9skvtec2elNfa9yfWI36qZQI15JYIza/Y4x4zn+bcitrK3zWr0ybeb5HsbRrlFZMNoZglBgOX4
	l1AMsE5KlnfqoaPHcYcG6nT1UlOy82ADhj4nmHUWcyFPz/AFNVAQcu6COZeakc25Wc1ZdtqTLp9
	9Q8B/28smU7sPuyhLBCs4cDBkpBfatXrtNbe2oAQQGnaGnKJe4xM2WYKmEZAZczgm3nIJm2/hj+
	HEHU2cdOoilyIosWsB3k779gX6oEHUXDSB4wKn1RfdWhf/ZoDHnjwP4qul81awhpsJV66V6Zhem
	ohoG78h8Mb8tRd35jQmJbkDT412CMp+OPAsNQJAuf1hJM3uyU+K5a9reOWyDahnXDRmYUNRakRp
	aQS142+/0YnASgvQL2TCiDbABF3tdVkP8UYfJCw50AJCKewWQzEg1vy6RuP9G6RIj5Z64hrLpUK
	6lrfH71IrhlBzW1EijHEa5RzEA==
X-Received: by 2002:a17:902:da83:b0:2ef:e5b9:5841 with SMTP id d9443c01a7336-2f050c1d8cemr449303935ad.35.1796256486254;
        Wed, 02 Dec 2026 16:08:06 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id d9443c01a7336-2f03ee844acsm215110485ad.2.2026.12.02.16.08.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:08:05 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Santosh Shilimkar <santosh.shilimkar@ti.com>, 
 Sricharan R <r.sricharan@ti.com>, Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Bhargav Joshi <j.bhargav.u@gmail.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 goledhruva@gmail.com, m-chawdhry@ti.com, daniel.baluta@gmail.com, 
 simona.toaca@nxp.com, linux-omap@vger.kernel.org
In-Reply-To: <20261113-ti-l3-noc-v4-0-5084dcf4ffb4@gmail.com>
References: <20261113-ti-l3-noc-v4-0-5084dcf4ffb4@gmail.com>
Subject: Re: [PATCH v4 0/3] dt-bindings: bus: omap-l3: Convert to DT schema
Message-Id: <179625648538.815688.5717637829390443719.b4-ty@b4>
Date: Wed, 02 Dec 2026 16:08:05 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.16.0


On Fri, 13 Nov 2026 00:24:01 +0530, Bhargav Joshi wrote:
> This series converts the TI OMAP L3 binding from text to DT schema.
> 
> The text binding grouped OMAP3 (SMX IP) and OMAP4+ (Arteris NoC IP)
> together. split into two schemas because OMAP3 (SMX) and OMAP4+ (Arteris
> NoC) are different hardware IPs.
> 
> - patch 1 adds a missing unit address to the ABB regulator node in the
>   OMAP36xx devicetree to fix a validation warning.
> - patch 2 converts OMAP3 L3 SMX interconnect.
> - patch 3 converts the OMAP4+ L3 NoC interconnect.
> 
> [...]

Applied, thanks!

[1/3] ARM: dts: omap36xx: Add unit address to ABB regulator node
      commit: 07eccee40ff78350759b809ab2f61116f389398f
[2/3] dt-bindings: bus: ti,omap3-l3-smx: Convert to DT schema
      commit: 0115d68cc6bb8d5e2bbb78b298c874c1a2921c69
[3/3] dt-bindings: bus: ti,omap-l3-noc: Convert to DT schema
      commit: ab8bfe5aeed8130f0e6e3f63d3456622b9e7e1e1

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>

