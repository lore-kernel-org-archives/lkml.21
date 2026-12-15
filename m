Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797354667;
	b=4lQd++CW/TLrpGqIkVupGdck3j2+MWnaloLRzhOgMsTJvrW3JTFrxJZIVWJhNNaLvBIy
	 x11CU741Lyjtb6xJzYwcf3Xg8EyhmKJFNaHXSmoMY3wSM8Av8qjPyiZIIsRTu3qaCX58N
	 c3QoJ6G/uvSfPJrCNSqQ3kppB0UjfJo6oVr4RyDxh4QQeVHo7GMhkMsUAqLUyCPCJlPKK
	 S0a/X6IF0NlOntsO4BpHVqkj2h8ekUFYEmpH0we/mHMrIO4YTZ3PG5u5bRPVmFOcz29Bc
	 LBglidSj7hsTqTAUS9P74gc9nG5FK7mvSOkff5cLC+1oqS0APSqzB4D1t7c3HjrypNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797354667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/tM1R/4NxWHtx5Fm73+sAj28yRc3+V/G7tNM48yJ4hk=;
	b=J8nD49nSGTCcf7JszuJxH8VPQQQnjdxrgSNTDD+8qY+E0W/KZM3DjxmhOi7jD6tYXUD9
	 EnBVOD5C2t8OZnVOdmkXIcPWJesy8NLHOZAorIe01CSOK05mm1iWAZZ55nnCecsJz24b3
	 2swgrOM/Ut6xQHFG6YBK39DYqGQeTksGKUwmFzx79KNc+O8q+p2sdFiKM4qXEab/BCei0
	 jt+4iBTMv9lAhTj4llEcYTSDlDVBRw2ttyy1swQVsTe9rMXzfCoFNgbxAKs8FvnEMOMPr
	 vCtqmF4+l2Y8TXx4ccf+45DOkXJp2MZs8YPw/B6vi1qriKrb95CuUlxBgv0bl7kLG6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=foJRIFQT;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F703606A331
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 17:11:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F703606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=foJRIFQT
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2248558eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 09:11:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797354666; x=1797959466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/tM1R/4NxWHtx5Fm73+sAj28yRc3+V/G7tNM48yJ4hk=;
        b=foJRIFQTfV+tYOEXNa+wytO1BfjR8BsQSS9LwSenAdZD4yLZq11GWw2t+zbJvnwOqc
         m7/IrLLUDlfk0y4hnQ+abnFrmO/b7W3VBKvccSmJnTj7Ze/haVMB/v2jyotEEgZDbYtJ
         hGajDeNnHF1cHa4nOA3mGbBp1nWkENP2Zb5JLWW8scRclNyH3l7wc8oFxjPkgmGVuJj7
         mNlsxnEEeENeFjHk115gLMdX9SbeBx7VtDuqUNZo66IQwU5N3LJVnmUTSMm8OTduXVfr
         srqTfAXJe/unKiyLYzAIlZFPEGIZ31SS9mUJisyQ5bC7i391ZyFIKMC9Y1lh8RLZJYuO
         zrIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354666; x=1797959466;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/tM1R/4NxWHtx5Fm73+sAj28yRc3+V/G7tNM48yJ4hk=;
        b=dgywvXnJNfHNWZ6gQYTsdcfoG3rxY5YvWdamg1+UUAEMuAqQNyV/IOkTNXNiwMnnO1
         YHuZSIi81wbfNk++4BmnHM8hKkU0Xfif6mmAt9+3ROb585o4LxBaEME9HwWzEPewKUwB
         zi/OCGfSQox3rIA+p4tyhqtFpXhAeK2vhmAeV8x8Mspjox+7EBIGFMmPDFdT3vFrMg7Q
         9E8j1XZXZrdyKwLaUTp//7YBmCsGMvKeDFlRctpy5MRXApZ954Xm6F7WqKBwTDTsXKoj
         PMwRvdGa5hgrN0xV1ZzzbjgHmEifMBy4cwcTX5zVjIGmO/iCKbvIJ2Y7aDLQplS+7Niu
         JN7A==
X-Forwarded-Encrypted: i=1; AL+hErHw5R5PKlI/7v0E4GYcrUACEPXcSTzBr7ZJv3HsxOLR7tnyagLMV5NOHpina9DDAsvWDK8aCD3a1yxcS5o=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIwveNEMVIp6HA8R1EIu9h4zzEG/TbeitwWC8DOHx5WVeA2d2h
	1ksyyoQF9NE3OO7jrdEWCuA/vJgzCbxjSPd8cGLpUs2KwrNXUgWIG0W5
X-Gm-Gg: AZFdTZdixHg7vq0NMzyF20Wcj0kijED4REKyIbETJlRxEPLIu7bkkYpOEobi38V1h2N
	DzqUKpyN1ZLUDNAByW+VDyd/IFTZT1T12QoEwZ27DA0RvTB8h/lq5MaKwM631CJgxhddM3G+bcV
	m8a1BfaGHimFF36+dwOfgCxBTDSBV0xEat1Tq7xsYsNSo6iXeMIQosyMOL6LZLnzpr09kV3ActS
	613PnCplnfK0zXH12mNdcgsU+vtVEHN3pzWg6j7ZHYTFNTfdIp7YTxE/ZKRK1ubiwk0/uftdb2j
	IsWzr1+sSzNRZiU1hEiqEwPzuEleXRBsSysF8rK4eGad6P5yPWGMK4mVMbIf/aRHosBRE63FGd0
	Hyooa8G5D6iqV1X/9Ia3X4IgxlfcANBvHWNTJqUeZZiNTs/FU+Pc4SwK9x4EpYlNCgWfbnISHqf
	n+A6/w799mN6fAEpLI4rRnmj7LXN8x9JjaUT2rkeGYzBXetzQWja7NFMPc9jQkJE/EPadJMFmkQ
	DdZ69QlUIP7S+Id1wCKcx1MmqC2kRqY6WLTr45jaqNOiMZ1Yg+1RfbtomWSMRwRyuS12tkPap8Q
	wrFRB+/0q4zxPZu35kfF7dA7eadW5WdChfh8JDdfqkvOs4T29CEHnBweg/Pt9xJ2W5bJZ/7R8Yc
	=
X-Received: by 2002:a05:7300:2d07:b0:386:a915:8b97 with SMTP id 5a478bee46e88-389fc953553mr12811723eec.27.1797354666242;
        Tue, 15 Dec 2026 09:11:06 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419ffe03sm6316175eec.13.2026.12.15.09.11.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:11:05 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	Nicolas Dufresne <nicolas.dufresne@collabora.com>,
	Benjamin Gaignard <benjamin.gaignard@collabora.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>,
	Hans Verkuil <hverkuil@kernel.org>,
	Boris Brezillon <boris.brezillon@collabora.com>,
	Andrzej Pietrasiewicz <andrzej.p@collabora.com>,
	Sergei Khomenkov <shomenkow@gmail.com>,
	linux-media@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v3 3/5] media: verisilicon: Report fixed JPEG colorimetry on the encoder
Date: Tue, 15 Dec 2026 17:10:45 +0000
Message-ID: <20261215171051.2074901-2-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261126-hantro-jpeg-enc-fixes-v3-3-07357d84a64b@gmail.com>
References: <20261126-hantro-jpeg-enc-fixes-v3-0-07357d84a64b@gmail.com> <20261126-hantro-jpeg-enc-fixes-v3-3-07357d84a64b@gmail.com>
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

On Thu, Nov 26, 2026 at 05:00:55PM +0000, Arun Iyengar wrote:
>   fail: v4l2-test-formats.cpp(892): fmt_raw.g_colorspace() != V4L2_COLORSPACE_SRGB

Hi Arun,

On the RK3588's VEPU121 (v7.4-rc6 plus the laptop's own patches, Sergei
Khomenkov's stream-limit v3, then this series): the colorspace failure
is gone. v4l2-compliance was 57 of 58 on stock and 49 of 49 with the
series, no warnings (fewer tests ran; I haven't checked why). Both
queues report sRGB, BT.601, full range. The samples pass through: luma
PSNR against the source, compared without range conversion, is 39.5 dB
at quality 50 and 49.2 dB at 90.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588 VEPU121

Thanks,
Weihong
