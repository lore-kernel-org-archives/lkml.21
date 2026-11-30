Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027854;
	b=GxPNPQc5prekqrmauYpC3yfIvA5VtLZfnQeVJfaQOZoIX0UIxHqkm+JjEiX7wMOCGDib
	 8pb8/l8Z+EVIZe2NuoOWof4aQdadLYisya7b80ra9AazuGHFrHay4h4FFhvs+OB19liS8
	 oqU66TEZ0m5PaqUy33hN7KOJ4KZU3QYyUM4zhyVwNqi1x1Ofi3NKys/4WIYisKpHjZ66t
	 lh7mHLcIJsly67SI61apt7WJm691Y43tvjB49/Zpn0tVLsoqQlNFQzUv6esHS3GcN0InB
	 KFHeTjOE4JFXwISPMjpRoIxG8AICWSMcF/zvsDf72I4O/q1ph6szB7N1D7ZKLvyhbMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027854;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=oMAmhQxYNZVsjEl5Mo3GHXk+xq7t3Ru4hA+/mpc8GR8=;
	b=wPNZaEWTtWy4EJ+JdCLt/IzH57FsLNFmWppNvfGyxCC011frO0YHAO46CjwceezTZK3M
	 05X39WpG36ChqgeOIwa8NOo0hOEM6TwDqNPfzSDq0PeBYQBGGkH6q8wkB1wP65IZy0sRJ
	 CljZ0y9UwBmG+M43IPHRx2M/j+vJAQaWK7Yv973J0lo1Z3JXalF8QAI52V4tJsgo5PA8m
	 fbKn4WMhjpeWlkAZkaSafmnhbzCFSRh9e6GIgYJGXlkomgnx6WX9peLf3mwnRMsw7yCFm
	 O0mCC/PJgeOnvGTC3L1VgOOVvOQc6NcCPGcDfA47a5HaahwRqP3yG+L8fAFHO3AkxjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bP6uESTt;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BE52606A33A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BE52606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bP6uESTt
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so8556225f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796027853; x=1796632653; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oMAmhQxYNZVsjEl5Mo3GHXk+xq7t3Ru4hA+/mpc8GR8=;
        b=bP6uESTtl93l0wLzyy9OSi7LKn/6wFQ30YqHKCkPTezsMHz1eMtxwGgjRHhpu0ePqS
         Gv1hirkW2EDJr6xwTseGwZvHZSHGe0GJci6EJnIK1vvEn7Z4ctV7f+JYnG2qDZcipgcb
         xCUu3OmW73kpv2XW4X9Y82MrMqSUs+BCS3rb8EkpaR/n2xrmBibHI0fV7OdFYGsQYoK2
         3NVPIE1y7i2lWd3lzrIm/+6jRJGKZ+PDtXyUHbUvZb9okEbrSHNg3uMChex1tXM9ZCp/
         FW1BSV7wSFvM7XQk1IO9UrLVutDsGUeW6ytgIoI38wbzpxNfDxGeuEKhclQyab+8owM7
         UUUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796027853; x=1796632653;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oMAmhQxYNZVsjEl5Mo3GHXk+xq7t3Ru4hA+/mpc8GR8=;
        b=W+Fo6lSHZBm/FAsyFH2XSx1iBqFiDWj6BDAcUbzPk2gxeBCBBQ5Oy5+uBAWWSID4+Q
         w7dlbeliOmW0ehdrQLC9SY8+NnTIaIgEZVkOIAno6efoFcNhC1M1QEZ64biddlhYLWR6
         jXN0qc6cFJeIrZiLwCd3LzeIoomrhxDghV7mUcQKrhNzzeY40Na9TIqIk0P2TSmlrr37
         viPc88vrCMpvBWo1AAtnD1qUMpln8eNMnjm93VG1KwwR4GFP1d0ezjSBNZBp1tD6oMTE
         Ch/OSlEiZzPsiNw9rxQgITnYw7cnMz0ROFUtrhFcse+3JwH/ArG6GySJ2izTbXJXkkwO
         nKaA==
X-Forwarded-Encrypted: i=1; AL+hErHBGm1mjEAfRMekOJVo/56gfw2pI2ofiTRB8rC4xNW2kjBZSVLymnXbEL3u+ZkM39SdjjcfXMv2fmx4kW0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/0lpSMD9kosz679guHL9qtGoLH9ds+AwSmVu7sjpMPtXbzSI1i
	pCevWrIWdNAloXa99VlLKovqAehhXY6aaZVONb66eMDlrRkoUgLb1vwA6LTtTN0Ap4A=
X-Gm-Gg: AZFdTZe0q8b7yy9Eq8Fbbe3h+8XfuKwbgq22N3vwHkHR0//wO28gNs9aeNno5lXSvZU
	9JpvwDZUsCEBEuJSnmU/roiq/050aksAh2Arn7Efju8OXlA34rqL4fyKeSbLzpFnfdw+A+QhyhB
	K45fvpHezTjmd54QBQprJjLo6cGzRm5FBy9XEzGAo5g+alB+7MFS+nQ3Lf8OEs5n8kWPXNlKSm9
	bs037my7sAyWAO+uWqJwj4y/Y+FOpMkNdfSRwliBSq2Z2aqSgWHSTuCnC2lj9YSbB5aCsmltRg/
	ILB7gS6pE93qSVvXvZV8v8amdZbr2hCPfdW925/HTArxd8VEBDPh7bXOi+jXa8MY647TX1FmwEj
	KP//hx2b5Nylctt0Vgy1erp5CW1cEGg0hy3AZnPU+tJu2CEgdUyIVEndaYS4MlZaIjWLbyvq52g
	iixlCmvh3eIXG56vr14Q6Ee8rm+LX/5sf4gNwhuQF1XfMKqbiC5vi92wuGVcrA2KfYYOfnhHSrO
	DqL7UVXI2wkKHQ72jy+ETKZYy3jahVP9c0L0a0R2kjo9iplZMmS6qxhEZNQoDNePcTYxJuBsyUt
	iWOAF9Jkqwf3HTtb4u6uE1ybkG3aTYB+a4YB0O6/MBN5joPHKoQ=
X-Received: by 2002:a05:600c:8b83:b0:4a3:59c9:a747 with SMTP id 5b1f17b1804b1-4bb8880642cmr623242315e9.17.1796027852412;
        Mon, 30 Nov 2026 00:37:32 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:8261:5fff:fe11:bdda])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm752977225e9.0.2026.11.30.00.37.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:37:32 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Kevin Hilman <khilman@baylibre.com>, 
 Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Ronald Claveau <linux-kernel-dev@aliel.fr>
Cc: linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261115-fix-amlogic-dt-warnings-v1-0-94cbd67a32ea@aliel.fr>
References: <20261115-fix-amlogic-dt-warnings-v1-0-94cbd67a32ea@aliel.fr>
Subject: Re: [PATCH 0/7] arm64: dts: amlogic: Fix dtc warnings with W=1
Message-Id: <179602785175.1116420.5528391923522070528.b4-ty@b4>
Date: Mon, 30 Nov 2026 09:37:31 +0100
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
X-Mailer: b4 0.15.2

Hi,

On Sun, 15 Nov 2026 23:29:35 +0100, Ronald Claveau wrote:
> Building the Amlogic device trees with W=1 CHECK_DTBS=y currently
> produces several dtc warnings, all related to the same pattern:
> 
>   Warning (unit_address_vs_reg): /soc/bus@.../pinctrl@XXXX: node has a
>   unit name, but no reg or ranges property
>   Warning (simple_bus_reg): /soc/bus@.../pinctrl@XXXX: missing or
>   empty reg/ranges property
> 
> [...]

Thanks, Applied to https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git (v7.5/arm64-dt)

[1/7] arm64: dts: amlogic: t7: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/f7c15fc6fd1b1c94e5b630370f8b3e455c02d73c
[2/7] arm64: dts: amlogic: a1: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/b58460636df64bce0f3399dc850ef11c08b4a992
[3/7] arm64: dts: amlogic: axg: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/d962a72b3044d280a0480567d5718d9003f04c62
[4/7] arm64: dts: amlogic: g12: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/fc16919c6e026f2c69e6f34e5701ea1b7ef6b3ef
[5/7] arm64: dts: amlogic: gxbb: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/f5accb7e7479d65febe73448cb83268338ec91d6
[6/7] arm64: dts: amlogic: gxl: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/93f91aba164f8aed3ad07e5b0a516844c56f1fe5
[7/7] arm64: dts: amlogic: s4: Add ranges to periphs pinctrl node
      https://git.kernel.org/amlogic/c/d236b5fecb4d667b656191144a30f349cd38b7ea

These changes has been applied on the intermediate git tree [1].

The v7.5/arm64-dt branch will then be sent via a formal Pull Request to the Linux SoC maintainers
for inclusion in their intermediate git branches in order to be sent to Linus during
the next merge window, or sooner if it's a set of fixes.

In the cases of fixes, those will be merged in the current release candidate
kernel and as soon they appear on the Linux master branch they will be
backported to the previous Stable and Long-Stable kernels [2].

The intermediate git branches are merged daily in the linux-next tree [3],
people are encouraged testing these pre-release kernels and report issues on the
relevant mailing-lists.

If problems are discovered on those changes, please submit a signed-off-by revert
patch followed by a corrective changeset.

[1] https://git.kernel.org/pub/scm/linux/kernel/git/amlogic/linux.git
[2] https://git.kernel.org/pub/scm/linux/kernel/git/stable/linux.git
[3] https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git

-- 
Neil

