Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796174274;
	b=BUGAFzhQZjHB2TNRyF3zxnf9N7B0HU+ho0Ib+mIsX76fnAjf8jFfoDrSRITBniHXzEWw
	 eBp+DkphobVGJC0kAXQdeQhqaPkynxf8+12axTwf9FAQbGx9O55PF0+tRa81ZRTCPiqOO
	 byjQhB411L9FRB7D+hyYp5NDiZm3rJyciPu91rMrpK5njQwANHxk1lQh2k2kC+Gaca/Mc
	 0GbJorUEOMOU6K64LfWipNf/sBngC9pzw/0pawVPVowM8fcnpKsqJRyFBrUq7+CL5gBIl
	 g3oWd2jOQ7QfMsy+l1Zh8lxDnaiWlRlzpR5DILmXI8Zcn9iybNSMygi/bQ5VO58Gl/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796174274;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=IEfg43uDqFqpoDQDLAgU4EdY1sBu+lUvAK3CgSOCoOA=;
	b=jSNdH/QLCw+aMFxQnK7S7eTmgVI9Ipy76Dw6yIwv8bQQ98XirVIEFchyXaZiAqU+FMSE
	 zj4BRA4DGMP5iyrXz1f3cszGX1sCJ6ZbX3DHBi29HUHcYvbtmKGlnitRZ9ZmljzRB+Ut8
	 tmZU7Y++jH1Knar7MYNfPQ3w5GTiAbhNpolj476yZbD2/FObg4qyqMWZkitXoe+QjRVJi
	 gY9UAWCFUtokkjp+3jVNYrSmhiD4t5eLLv1qdFPmRJLR59xTjGBuYxVjHNiNaydsLl3ee
	 D8Wg1yWtlM29LmspQjuAASWtBs2C5vkDdNdkz4Q5HydBUvrPL79Ofg1qh7v5RN3v8pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d0QNzRiW;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 633F0606A31A
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 01:17:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 633F0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=d0QNzRiW
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso8306798a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 17:17:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796174274; x=1796779074; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IEfg43uDqFqpoDQDLAgU4EdY1sBu+lUvAK3CgSOCoOA=;
        b=d0QNzRiWRf8ZHwvLqMpykGLdoYTu8nxZ/+d9/h39qzcusohV9TSjNjk5WGgjPK3YVF
         2uFyBKCWEyN5sds6RQAExj5xsdlIPQykBW0nn71wqS54kS2Z02HRixnOif9VTcQkzTwa
         nAqJEO0yWkgnz2R7SvwkJvPXxsRuB6oxAWAE6OcMUpUbmH43sU4GALH6RV5GuRieDaoI
         8j64BRuHvaIO5wXbiRYwew6oUW3L0NYP3O565uP6uDpnCxrjLa4p2YzgXu2R+IsiwJCz
         Gy2VrGFbK4Df94gbFFjoAUgXwmuOGvWBKDHsqadHIBhJQ08FHKHwegwwZokypbjZl37V
         hecQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796174274; x=1796779074;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IEfg43uDqFqpoDQDLAgU4EdY1sBu+lUvAK3CgSOCoOA=;
        b=szs9XrjbgYPp/rtGG7SjDU0Zyn3HePBQEd4aGt1pnTYbRBT5+MVlGdc4QiqBNRpINC
         XPNI0Bg5uwQMdX/BeGsUOvNiV9fz0V4XKUQkrMQMLhh05rGfTINjOiv/xostDCPeJkYm
         EareOcsU4oXS4odV2w/26PgNMpCNmfQU6wNqtZXbo8YaZIU2Hl7dfGr4Xw6YWLQ2ViI8
         y5qa9BrrAsvdEE+/5JOsfiuAVviqyy2cmFPzHeQh5G3dpLauEw1zYHT8K+ZFgd1fmSGa
         onUL/Sg8O3EsWHKTTmQLMVj3hvufwhy6ZcF+yYAtU2+ji+uN9pbxCqX8xKxEVI+eZIOf
         x0kg==
X-Forwarded-Encrypted: i=1; AL+hErGPtDkPRxJNTE6NV7VpxSz+m/3ZpGX281Iu1AMvQYgATFrlU9sUM9vaaSfDEzkbuTM624T/qy+0RI31LHE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pCPshKAkz/lY1/NN11LU940Q9seKuDF6+RRx48BlBSnXelUGG
	icRPncrGBS0HLSg6PPlFvMUO/Eu1u2c1vqCuX/iRgxShzAQzBZKuMAnNVtjmxd4KzDg=
X-Gm-Gg: AZFdTZe2ENeTW+l4tUTbKMIe/wKww4SB59xnVgAIbTJ+1oyv+cPl0V2A4qrluaNDd+D
	nVOdfVr+gQoiEBndgEQK3Q7qsJMCz6CQa/e+csZOWLE7KKVk8aSqYPdxETp7jAJxsZFk3ISN8IM
	+xEKrL97dWxzlqD9oRf6QnV0gHeW0qtgdKwP4VlacJCUic+4wbUnuktrhsIds1ztQ07+Tl72o93
	6akwsoEwrYtDRLd5hpsdHsVcfVxJ1iHj4OxqKDV3v6zgjlZV8yX4REo+RTo+lBOn2Hw2da7z0SI
	Cjbj1eo1awzcM3opDMRRjWDbRyvmnFvlOL4kyd6FRXxhEx3NjAd8Y2PNu/swn0PWIaksm/6tc10
	4eRzFNGR2TGJkH5Kj6088QO3vYCw8TEFkP2sgrudOjb8rvwTCC5NGirTuVgOM6K7z/2CvootMoM
	+QM7qYjd50KuLTHSMbPE5ZCgTssEHTKzDgjdk3nh4a0fc4WJI50fmh+j8Vr7Sib2jS65Bf0btnl
	1lHVAKB7aazIuHsofttaZa23OrljVPTsO3yotOFoJPNCl+cv1e9Q8/8W3KRcl9YLpomNaxw9JrQ
	3cb4aXBMRMrnm9l5YG5hfykLcpbmtJbvEcnCBw4ixgnoIL0=
X-Received: by 2002:a17:90b:1649:b0:3b1:2810:dfd6 with SMTP id 98e67ed59e1d1-3b41cb50c4fmr40056809a91.64.1796174273445;
        Tue, 01 Dec 2026 17:17:53 -0800 (PST)
Received: from localhost ([71.212.200.170])
        by smtp.gmail.com with UTF8SMTPSA id 98e67ed59e1d1-3b40578dca0sm63189207a91.2.2026.12.01.17.17.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:17:52 -0800 (PST)
From: Kevin Hilman <khilman@baylibre.com>
To: Aaro Koskinen <aaro.koskinen@iki.fi>, 
 Andreas Kemnade <andreas@kemnade.info>, Roger Quadros <rogerq@kernel.org>, 
 Tony Lindgren <tony@atomide.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Christopher Obbard <chris.obbard@oss.qualcomm.com>, 
 Andrew Goodbody <andrew.goodbody@linaro.org>, 
 Paul Walmsley <paul@pwsan.com>, Russell King <linux@armlinux.org.uk>, 
 Rouven Czerwinski <rouven.czerwinski@linaro.org>, 
 Ettore Chimenti <ettore.chimenti@linaro.org>
Cc: linux-omap@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Christopher Obbard <chris.obbard@oss.qualcomm.com>
In-Reply-To: <20261102-patch-ektor5-dm8168-dts-v3-0-9bd6d1d128f2@linaro.org>
References: <20261102-patch-ektor5-dm8168-dts-v3-0-9bd6d1d128f2@linaro.org>
Subject: Re: [PATCH v3 0/9] ARM: dts: omap: dm816x: fixes and peripheral
 updates for DM8168 SoC
Message-Id: <179617427255.4194226.12120671775670671430.b4-ty@b4>
Date: Tue, 01 Dec 2026 17:17:52 -0800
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


On Mon, 02 Nov 2026 20:52:46 +0100, Ettore Chimenti wrote:
> This patch series collects several fixes and peripheral enhancements for TI
> DM816x SoCs and the DM8168-EVM board:
> 
> - Pinctrl: add correct pullup/down enable defines for DM816X SoCs, which
>   they appear to be inverted respect to OMAP2/3.
> - SD: explicit pullup disable in DM8168-EVM SD card pinmuxing.
> - Storage (MMC): Update MMC node settings, dropped mmc1 hwmod.
> - USB: Update MUSB node, enable multipoint mode, dropped usb-otg hwmod.
> 
> [...]

Applied, thanks!

[1/9] ARM: dts: omap: dm816x: Add specific pinctrl config defines
      commit: 91bb0a92239fae81352fcda21af4b5b6ecaa07b0
[2/9] ARM: dts: omap: dm816x: use dedicated SoC pinctrl
      commit: 8f8dd3ae72ebcb9411e720fb98b5f3e1f30219f8
[3/9] ARM: dts: omap: dm816x: Fix pinctrl range
      commit: 039631bb1d1871fac8312f78e6f5a58a82e740b5
[4/9] ARM: dts: omap: dm816x: refactor and align MMC node
      commit: d71b088dc1d3d5cff0c80a3f1a6f4b02040f0713
[5/9] ARM: OMAP2+: ti816x: Remove mmc1 hwmod
      commit: b427c226ca1cef4805df5c8c6ccc72739b292840
[6/9] ARM: dts: omap: dm816x: Update USB node
      commit: 569296291bdc0e984de8f235cdf6058687f7b17c
[7/9] ARM: OMAP2+: ti816x: Remove hwmod code for USB
      commit: cbd26c6a4ee2605a3ffbde95d250792f11a05def
[8/9] ARM: dts: omap: dm8168-evm: Correct SD card pinmux
      commit: 339bbf47e050412f82fe9e024c8f0d6d65903aa1
[9/9] ARM: dts: omap: dm8168-evm: enable MUSB multipoint support
      commit: 15b20a6e0c673491d68bc6425f58ced2bd6c5059

Best regards,
-- 
Kevin Hilman (TI) <khilman@baylibre.com>

