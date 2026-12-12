Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074092;
	b=J2kBBoMtzR+BCasLr4USIZZtWVdbg+j6j6NqZxfhrHQ7bKtrZ/oLQ10/NUhWsoscUwky
	 3DFvIQ+O6RTN4t4kNG0nSH/k5yLcKyLzY5C2Ystv8Td8PVZb3BHZEbwH7BaN+3xyB0zWt
	 ymEnkGQqOk7BV7jCr8Mv2QeetZ/JlX4XEizRCfpeAVv/R1d6ewMQgb7zTyzVgAUQTwz2S
	 G1hTYX4+feRuSt9gEiUVTvqIxNPZag+fMWYZI8EKZoCTwX805IlUHksCJwfrWCe1Ed9iO
	 qnAyHekbTe5Jj8DYYc1No+Emm4V9GhLU2Ns4XORnEimfiHZ0CjiYlAE3HkARTsEKlZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZsJU6UYvvGYcXrRSx2rsYwVjT1UTn4NdvENrbP1WdEk=;
	b=qXMoMLEjnVfd1H7x9TcuYL7NDVsmJiYHHsD1BiOf2uVTnbp/7GIo2/onwaF9OU43dNrk
	 Tn7tQbLOVZtBR3YCuOaQhagFEsEGceY0X2YnSp2WmaXN4ZXgvt3p6ChD24Cm+4hN8t43+
	 53j1Tavk1twEOnQXUpsrcgzhWc7Tl58G/KJBy3jljZv/1WX6+uUD+9VoqKBZo4NMvJUvw
	 wfng6aLCIHffY34Pb23TDXXagbAZzndA4a69ioTsxH8jmDzix8tExnYQTugFp8ScG55Dc
	 dDuwF99599xeAltAV4ISYXa3+XJUn3V6CeCnaZPvhVxYhhuVbxb6huP4Zsh5ywkOmJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+wHZ3tU;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290CA606A325
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 290CA606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+wHZ3tU
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b877050391so972351a91.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:14:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797074091; x=1797678891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZsJU6UYvvGYcXrRSx2rsYwVjT1UTn4NdvENrbP1WdEk=;
        b=R+wHZ3tUcx30GYA/yITvvTQk9xgfqGPL6uNB7MX1eWuJmpbyEUVu/DCHxwvj9fWidF
         mvDCYYJTeiLMNTsHBKHQMfGRaZOBQdV2/UlOMhZ+C6AEHMeEAk7C/tatIbSBOjxoFeeU
         dNF9UcseoJyKpYLFKX21v13cwJqrD0fgxM3AeQbyPCw2sWRyqjgXlh2MXHy95sM3sy3D
         1kCOCXsgiKfE3MoX7EQ9vTagp8ecPJ77R4wXKkLvED+QMis9+wIX9FKSZK8Ldp6GIvck
         8e3cfMLPRc8rbwp+RmWZtjWZyB33qjIvt7OD8nXgyJqn5JSwe7ooMq+rBpbTtGhnOlHJ
         pSbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074091; x=1797678891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZsJU6UYvvGYcXrRSx2rsYwVjT1UTn4NdvENrbP1WdEk=;
        b=ri98Sw/GCi99G1qZSZqc7PrVoM7sdT6lRsnCyIaOiHIt3UJf1N7tyK1s3laBONO1wP
         v7x/hx+0ue3/Dqn9wYyfE1IQFrDCc7yzeEiUDqRRo4+Sz0Q5xBNWsX3rY3Bln9/nyqk2
         c9FH1uUqNRCqlzUhXYLLmK4KEQtH/2ADplV7asQ5B0xfz+yyYhGZqsVrV86KmIIqqD5z
         VRYgfy00h3MBEiRM3hJlrSn65c/DOzt8BfnwbmqHAsZTZodD0XyTD7m9ZSITep3lmS/N
         VQwQGGz1Yhixn7vi+0pdS+zyB/kpsZ0oR2m4+Ex3MNwtImCVzsQBoF8QbMjPQyfm+1GA
         TvuA==
X-Forwarded-Encrypted: i=1; AL+hErHWZXdxBwhK/BVlSzie0ihPFCjVldef3/rOJJwGeh8qFt41aYLsPmN+lxLJsckHgJi3RUlg0Vdq4PEcYHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEgWcdXJeI3H64MotOfDBTGvwBQ8FeXj45QzSNDsSuaGKjWGY8m
	Gw2AqH35IJevDhADjLsFTaHBBtw8v5tIq61Vfafw0MYCFlXF5axWufpn
X-Gm-Gg: AZFdTZfD+NA4qPJSCu0XsnkMLyOv9r53D8hMYPosJwDpM5YQTfjQ00OpwNKXv5F9xz/
	+bwPyUyJNxUIuNSrSLUhCpQ5V5TIqMLnEzhwKiAv8cwSieKy1/HaRlgQndo4x/tjVgDf6aLwh12
	j5ldfdAKrJ+mkgpdip4tF0JHHe6oi9KhMXbrWKmzMOHlddGjREmVMlVkX9T85Jc1tWoF2HRfdTP
	0lO89jh+plPI0sTy7nL+q8oMC2h3h3luHB7jhdpmxm9hKVgvCV+g3mYhljft/nO4mEy/1l8mm9c
	ccYQAQJAq2xsLl/4+H86jPOMD6/A99KJJ+GJSU+nGZNbmvV54Fuvrp44TpdRy6MC2Seno/5ur+R
	sA9GLtlr4CeBI8/o61CKqHq9CHIOBsrc6fiZ+H6T1APlSEQ7MYHOqopLVEv1qU++47UytOax+AD
	EI6c7dBUcJ6Q5pCyHHjowyaDjoUxq+5uB0Jkk98OkqeRxPHhAVGS5U8Ngkg7uIa5yr1l0t7LsOt
	HLQIqqE+lFDOWngoR/hn4262U26zuHo/prHwwkSJpCpxBwkmMmCeA1SzAQJWhNikEdtzmEPTSN1
	TryFzAbU5OXqyJJbrEPnYHcJCMigyGX1QrxGiR2oPqV7y1nS5JcAhb+onjqg
X-Received: by 2002:a17:90b:3f8d:b0:3a0:cca0:4a8c with SMTP id 98e67ed59e1d1-3b8dd738941mr907972a91.7.1797074091406;
        Sat, 12 Dec 2026 03:14:51 -0800 (PST)
Received: from X870E-AORUS-MASTER.kkp-group.com ([2400:4053:d960:1a00:fc86:6903:8c67:e17b])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm8122991a91.0.2026.12.12.03.14.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:14:51 -0800 (PST)
From: Shigeaki Asai <asai.6265@gmail.com>
To: kuldeep.singh@oss.qualcomm.com
Cc: neeraj.soni@oss.qualcomm.com,
	andersson@kernel.org,
	konradybcio@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	sophon@radxa.com,
	konrad.dybcio@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 1/2] arm64: dts: qcom: kodiak: enable inline crypto engine for SDHC
Date: Sat, 12 Dec 2026 20:14:36 +0900
Message-ID: <20261212111436.1509928-1-asai.6265@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260707-ice_emmc_support-v9-1-701c86f3c25b@oss.qualcomm.com>
References: <20260707-ice_emmc_support-v9-1-701c86f3c25b@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

I am running LibreELEC on the Radxa Dragon Q6A (QCS6490). I am reporting
an issue that has arisen on the Q6A following the commit 2cbc3fca923e
("arm64: dts: qcom: kodiak: enable inline crypto engine for SDHC")
that enabled sdhc_ice by default.

Issue:
With the device tree (DT) left as-is (i.e., with sdhc_ice enabled) and
the kernel configured with BLK_INLINE_ENCRYPTION=y and MMC_CRYPTO=y, the 
system resets during the boot process without any output, and then 
enters a continuous reset loop. No eMMC module is inserted.

Observations:
I have confirmed that the ICE probe completes successfully:
  qcom-ice 7c8000.crypto: Found QC Inline Crypto Engine (ICE) v3.2.0
  qcom-ice 7c8000.crypto: QC Hardware Key Manager (HWKM) version v1
  qcom-ice 7c8000.crypto: A supported HWKM is not present. Supporting raw keys only.

Subsequently, the system resets when the deferred probe process resumes
(occurring before the sdhci_msm entry for 7c4000.mmc appears).
This was verified via UART with the keep_bootcon parameter enabled.

Environment:
The kernel 7.4-rc6 with https://lore.kernel.org/all/20261211-dragon-q6a-feat-fixes-v2-0-213d08b9c7df@radxa.com/
patch series; boot firmware is the Radxa WP version
(BOOT.MXF.1.0.1-00549-KODIAKWP-1).

Workaround:
In LibreELEC, the issue was avoided by disabling sdhc_ice in the Q6A
device tree (with MMC_CRYPTO also set to off).

The problem was investigated with the help of Claude (AI).
