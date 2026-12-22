Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797955809;
	b=FrJ1VTu/+oTL1Qb3aRumeazmF9NL1ASRGuztOXa4GOYNV705OnvxfPSoBhBm1A5wzHYs
	 UQJUijHjJGQQtet771Gluga3fQUwGBUg17LgclRkUKk57oEKtxmwd7E7Hyy0gRCRPxcR3
	 SGlO5yFZ+8eETQTcBSS1BE8A2QwOLc/mziBmY+VSL85KI9TOsEphHipoDqspzCUlKRvwl
	 5ASkZKsDLV+DwAN3LD2rP9X5WXNB0r/8uSoC8G+hxmVEI+N5RU9slM5f5pli1RKGNKW6g
	 f//lwTm3OVEP+Jh8Z5HGcHmiAp6Fpum7pY9BNPc/w/dcbTtH2lhiYI7zvNm3BXz0YPA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 In-Reply-To:References:MIME-Version:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
	b=zvVwERCeRITbIkFvhlUaV451VuSX5wAkxWA0vqinWGi7F0y+v3ZzrQLwKDRLCg65ECns
	 kGZ5azGI6dbthXhDEHnDHzgo53QtmhRwmMpuOUslrrCeKUA2pS88fEvvM3c+C7gI9d5Fi
	 6Es5E9hxLjpstwipL+AHuEkf5fEMFlvZS25BqpEx0hgrmYaV6LmVRmbM4RJSLc2KHbbNq
	 rCRc9h1JxbBpFuqgu0GOYRz/sd5Y3HqbasX+cjKVKC3xvkt6i1ivxzOBdpnu+BF1NmeyK
	 vJi2CSlcnqSG6RyfeOKbnlcm61R3G8WYcOwQK3hmjB91gqVo2iaxSF8/OJ8X0YjLl/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LiBTVG+y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526DC606E174
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:10:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 526DC606E174
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LiBTVG+y
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-4ad654ea104so262245fac.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 08:10:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797955808; cv=none;
        d=google.com; s=arc-20260327;
        b=kJ8d7D3mtXyhpJk3CJ6Eph9MQb5RaFpuPbj0ythvUctil8d7Xi9/O9cXiA27UvDKUn
         gueogDeFwmV55r2CmQmh5nHq+OR4qCOww47PFdYfXLqDwQW5QhMSZc9vG2SaRJgS7/xd
         K5+qpGOb9pPivdZmdECykI9gaCK+ATdVj8ldAuH28JUauozKfw9bLd751q3lg9pKnzIh
         t/JiP3onwXYXwL0MvvwjPMvNGMuJE5ynGXHeNljUaq99sbwZT4B2szGLbkihrT3n0/Nn
         PjNHyweYniAKbofaY9z8pxZTv1aOe0x5JIJsn3Y4bEuU8Arl6qNugJMdXSV+HXpJyp+4
         8G9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:references
         :in-reply-to:dkim-signature;
        bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
        fh=DsrsNzy0hcvC7cpmCW6jOWhUzoz8SC8AEnvhL7i6X4A=;
        b=T2eTJD73+toO1uA09UEpc904ZQAPYIinjLU4IjKueWffBokusxvjRXwnRmSNaOs8Qx
         ipjG5YRNgbhhnuIsuiLAOjvMet1exiOi7OCnfXVEgUuwfbTFfqpxneV23Xaf1yd2DjEb
         dPxCi1xYRQJHi40UJ8uOnu44ErV6aGgN8Y5UN0fzBT+X02I3SLLfLNIol3ma7uvo/m5d
         Nh8Cmzv8QNQr1RVblkhupS2CHAigsTaeKjROFyizNGmLJvRqG/DWZY78YpT8t9FO4uo4
         Q1oZRz6cDLZOwdvje5eaKqPuPmxMymPiND3PIf1MKQTkHFL+c9RQ/qeZTsGMz39dRbld
         vacA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797955808; x=1798560608; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
        b=LiBTVG+yZAvowUkwOCoaMgCz54YW7Qoykv1NB31S2OE78Jlm0EpnobTjACUe8WTNat
         JrnzShKBOxIibapNQHK9QmTuZQDhacezdDi/9JEn0ZFE8Z53xlQA4M2t4hkriHFQTX7L
         cGNys+n+y4qr8EEYIrLBTm20vqEQbhHvFrc+gldXQI+zYucxt/WY6UiuZ+YF5QqmatmM
         QlflVbprMCZdQOc+tQe3+HAj2qDDrXEXXzN4MGPdCKr6rBnCwOKxjlUTbyosfLyX70Po
         /td0uAKNoZo/IcCPx5RDYcMQsTChn2lUmGf7G2sB+vBUUZLPafhprBJOS4ELWdg1kWZN
         nssA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797955808; x=1798560608;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cNfwPZtlS4yP3Ix9urzD5q6Lx3rUDE+bjxgKzquZpSM=;
        b=uOzq1kmza1v9URp8PZZQUgczIK68hEVJLNOTiyoGXrWrPKCiGaIFdOeFX8VzXYPLrC
         FrpkMPlrxe5SZipTyi8B8TW6dCjTu40QBorP5npCBTKGyXxLHoAgJHymAVxGjI3tEAtC
         eW8f88tPedEEKTmpLc5PkCw7lRoTxxr3xuiDYGBOSQaFdJMKPKCJ//BDPDONHTUalu2r
         xdrWQnp+5J5vyMaCokXTsu6SnnRqOYXPgGJec3D7CxIlfbfwd/pBHvzR+sWYkGVEpXHS
         ugMDI+szJaNjQEriM7z8kGcgOJCiI9TPuQ9zLy0V3O8xOVLBwzo3+7Y+/OXQ0IL4bbsm
         G2BA==
X-Forwarded-Encrypted: i=1; AL+hErHB/ZuJ6RnS6VRfJb4TbGoiNhBnmkxZ+Us/j4i+GTtsqX2DcqTZ94ZGlIzyU9x6Gb3SXEQJHWr/z1H2jPo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUStiyMrwOtAiODvPBRKnRCxyzcjDW4r3X9RTRgKQX9mZxbQEZ
	jzorwcofkm4JQurxuk0craQBK21sa7zpWnKFul+D2S/b/oxZwxBku9ZRleDOYWkOCHIuFHQS2O9
	IhzRySXykdpRkGTrPTXC4iHkqs0HVw04=
X-Gm-Gg: AZFdTZeGTfdbFOQwExf4lgy0zLOmgf0tku3VBRRe+FGMmxuSai5fAhWOc4gqGIskRDt
	IlLuiQCGlBpWInpPFxfgj+pKjQo5RvxnPCKscp9oDYulkgNT/wOZYV0QsqiCa8MJfWIIdteEe1+
	s85mbkHkYqD8/2O4kz5AauvpVGD1BQX0c0oAeioRDXCe89ZA/2VAmoZvRtKbKBFV8QDThcOD0XM
	YqFiWFS9L4tTDdZN91Z3BbfnRzrAFQjK878jq49+RhMDKX2bTejmpXmIgNo2oVBchz6wCOeyYez
	MuGKorESuiTQ1WUdfKIukt46w1bUlBE1rbMJ7+t2dM45iVvyPca03M23dZ1QjJyxyrBLvYIrrT6
	/9Dk5/K2bI7D6dP1G4AuJZT51ENhekChBYItI6AsQHBGh6iSURkDjkdTR
X-Received: by 2002:a05:6870:678d:b0:465:8554:94b7 with SMTP id
 586e51a60fabf-51a77afe564mr2766141fac.12.1797955808325; Tue, 22 Dec 2026
 08:10:08 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Tue, 22 Dec 2026 08:10:07 -0800
In-Reply-To: <20261222-cherubic-artificial-cockatrice-0fe68d@quoll>
References: <20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com>
 <20261220-mfd-exynos-lpass-exynos7420-v1-1-76a3c0d303cf@gmail.com> <20261222-cherubic-artificial-cockatrice-0fe68d@quoll>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Tue, 22 Dec 2026 08:10:07 -0800
X-Gm-Features: Aa3M54pqT2MYQu71AUrZSOzUYgEr6UxOFuHjea5L7AhQdeKuuIEp4B_5kMdZrvA
Message-ID: <CANiBRxfdok190dkt0ZrmMsUr8zNdOyij2x=znUvT6w8+pJrxFQ@mail.gmail.com>
Subject: Re: [PATCH 1/2] dt-bindings: mfd: samsung,exynos5433-lpass: Describe Exynos7420
To: krzk@kernel.org
Cc: robh@kernel.org, peter.griffin@linaro.org, lee@kernel.org, 
	krzk+dt@kernel.org, s.nawrocki@samsung.com, conor+dt@kernel.org, 
	mfd@lists.linux.dev, linux-samsung-soc@vger.kernel.org, 
	alim.akhtar@samsung.com, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Krzysztof,

> You miss PCLK (sfr0_ctrl)

The downstream Exynos7420 clock enum lists pclk_sfr0 (411) and
pclk_sfr1 (412) [1], while the downstream gate table only registers
ENABLE_PCLK_AUD bits 25 through 28 (uart, pcm, i2s and timer) and
omits both pclk_sfr0 and pclk_sfr1 [2]. I need to verify the
hardware gate bit for pclk_sfr0 before exposing it in clk-exynos7.c
and referencing sfr0_ctrl here.

> And DMAC looks like you merged DMA controller here.

Downstream exynos7420.dtsi [4] and lpass.c [3] list aclk_dmac and
aclk_sramc on the LPASS node and toggle them around the MEM, I2S and
DMA resets before disabling clk_dmac. In contrast, mainline
samsung,exynos5433-lpass.yaml puts CLK_ACLK_DMAC on the
dma-controller@11420000 child node as apb_pclk. I agree that putting
dmac on the LPASS parent node looks like merging the DMA controller
into it. I'll check whether dmac belongs solely on the
dma-controller child node and how the Exynos7420 reset path behaves
without it on the parent.

> Quite incomplete.

Agreed. I'll expand the Exynos7420 example with power-domains and
its child nodes (dma-controller, i2s and serial, matching
Exynos5433) before sending a v2.

[1] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/drivers/clk/samsung/clk-exynos7420.c#L80
[2] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/drivers/clk/samsung/clk-exynos7420.c#L3320-L3332
[3] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/sound/soc/samsung/lpass.c#L634-L641
[4] https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/arch/arm64/boot/dts/exynos7420.dtsi#L525-L550

Best regards,
Jiang Tianyou
