Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569716;
	b=QsQjKQE+iTJDh2HR7l+Wh6ko1ISB1cvTvK0PdEvVZlgjvweZlYoJ6+tYPR7vvbsSQJHA
	 JaRBp0F9BFSnQlxAzIqoyssVGm2GhcjkJwJ/e+bq1SlarkR7919+o4baJri3+H3aVeA2K
	 JtXlB/SwXUpx8/m7U/eg+R1fFOniNn3MQP4srj8vCrwekgqoxX/41tqLtLXGiAEYGbnPd
	 m/I98slPyc1eYVNFQJRbPk3cDqrCH4YRGo96zJ81YygMg9rtvSmoyLodQxU+GnjSMvPvJ
	 IhNNpaoKuoRzwAGF9irNBG+P3iqZb2BpwUb5fSKOheZYgnp7/8oyM8fjmsgAmMMXHTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=92Pqyvpgme/vTRw824z4bAd6sfg81pOiqHrQEifwDiU=;
	b=aZn8j/2Op868LGoDRyLKjKbA5/eWjEEvkJ24dtQAozqSUmdK0hW592hVMcQN6sy+a+oM
	 j7yIQIJ2lZbPHTP0QKK6Tk9IrkrhYpKAqVuRi854NPrnGP66BgidbR64ipS7ZfYM4mXDC
	 +lZw9nq1eipTYPRfJOGw08tEA1dEKaENv41IDjFJTZi2C7ZWVUv91SM5Js7GrfXpiqRFE
	 Fb+6rMQT/vmdpTCyuFCREu5SP1dHcrecEIU+n0NsUpMoY57UHbdTwyemzfZLGvVMkwuWl
	 mzwGGq1/W1jfm2Yy+uAvurLRXGfXu9+PEz/9LyDK1PDZ6fH/o/3dD9cbt3USoY8aJHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQ9QxsiX;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439EE606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:55:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 439EE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HQ9QxsiX
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-387486ad5abso2639654eec.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:55:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797569715; x=1798174515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=92Pqyvpgme/vTRw824z4bAd6sfg81pOiqHrQEifwDiU=;
        b=HQ9QxsiXQroTQDE8ADE7FpF6NJFQEbUY/FWe4A/0+3WGViqHmv+ob/r+hLirk/YT16
         XjL/HDKO4jmWWDEsUUY4EMQIDxicXfzk8uQjmvDHD0T00GgpSQX19cGwuNmRwR+MdQTe
         Azgb4kDhy9w7ImJuvvXbJfD13/tNGNyDGiGxKxIDRy8I2SUk76phtl3xaH+cUQueoyR8
         LkMzp0r3Eh1cPG6aky80FGMIKnQFR65lNJ7qgzqL1S8dp7by3AgyGW39wdMvJYh0+70M
         GBZn8ldEVsyIJ6tbhpXBfJjcnPQemaLS0YG1AFp2RhcoK+g4lEhxd9B+cHVpwyWHZ8rL
         5y6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797569715; x=1798174515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=92Pqyvpgme/vTRw824z4bAd6sfg81pOiqHrQEifwDiU=;
        b=dlZrfHcza6lcDDE3t4ucRR3kjkBV7RWHeZjRjoo6DqzCmE8ScuGY0+8Zq3xCFscG5s
         oXSeZZOk0scOcEusrkj+5shOdYUprbBJIFNDAtU8f00s9+CxLS21Iu6ARlHLmJqGE1wu
         zDwUhCKGs/WvY0L3M5c5xbwogWXk0HzPm12BrrgyNqrw1uQAcrIBVCCHjX+CJiSbXPa6
         rGS5IaCxhLNreoqshJi12Dcoo1CLEP3ahlGD2Lk1Er1zNEtlpod4XBaqJ2zQjUyZfog/
         wZAYnJ7bOnkke98BbKq2E34Mu/gr4P3XtLvCbepc+erdX2w2/vJCVIMCaEEytYO2Jieu
         SFAg==
X-Forwarded-Encrypted: i=1; AL+hErEtA++A0eTfVxnm7w5aCZGxMH0N+x9nsnX36v6kMp17y7w2dxnluDn7WloGbrXmh70d0XCGcaUskcbQnwk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLmRUxN4pBF/hcAv8jVLCil1bC21te8NaMVmzPi3BCD6ekzRPC
	NBPvvuC9qmVOq9/DUkwfnfF8uiQKHfzg+FIVeer8FQ0GDkRbFgOcbulfd/uprg==
X-Gm-Gg: AZFdTZcyXiZFzBWFXShBaZ1YlWqrMPinmlZb3O/eZHJoJ0S7ay6B6xvtcrmMh9LVflS
	kwCoVV7A7nnNozCpa4VLgm6VAhWwLwld/AAZMFxmCNcIJqlMtopzl+fiZ61ArWgr1PMz9+6NNM2
	RhL/kU4t1UlGOfqpaiD7k8eTbwoFhVKYCzw6pBdTJmh5loIcShJMB1giHTNOTWN7LbBZjGCq/KZ
	ZPM8ZBsGUpN+laFyfb5F7Hdw5OJ/oAMXNhIzFCmLfUcOmBV/FnXJ77wI0VQRLWzf5F+PihZFUtB
	PjpV+xgzYSxq+m5oMX7I9dKvLUyatg9UhLtz+xOixtl2CP3y3A8OMvKJNt/Bl1LQCGowKwsO/fj
	+BIZUiyig/MQXs7okX03BenWUvXEUL//GyKrOb9dZzxONlNqrviIPg1dbFGujvUb3lgQttZvGVq
	AnD8T/3+aN6CdrGpOSATNXrZ8POrDM8CgOb0oJCsava0puuCW0kQW4KR67MvphMV1xtS3qwk/z2
	K0M+MScb9I1E8RRbvakg0sl+shW+YZ6hijdE7/EuLZWIT1uABiHfOnTTU2dEvsTvsQwis3X8Hlo
	jiRhOHXwaiFgFXVRJmcP+N3dCGYJOyP2vt1plUif71ePD6IKO8X9u2C+9f6shJErJ/T1XyZIPYt
	8q3SOpfvxiwFWu8S5ki9R6r0ORSpzUwXXBmGU
X-Received: by 2002:a05:7300:320f:b0:386:95e7:8497 with SMTP id 5a478bee46e88-38a84dba22bmr1181950eec.28.1797569715286;
        Thu, 17 Dec 2026 20:55:15 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([112.170.199.84])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a9308esm24198036eec.28.2026.12.17.20.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:55:14 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Daniel Scally <dan.scally@ideasonboard.com>
Cc: =?UTF-8?q?Niklas=20S=C3=B6derlund?= <niklas.soderlund@ragnatech.se>,
	Jacopo Mondi <jacopo.mondi+renesas@ideasonboard.com>,
	Jai Luthra <jai.luthra+renesas@ideasonboard.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>,
	linux-media@vger.kernel.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] media: rppx1: Validate and process a copy of the parameters buffer
Date: Fri, 18 Dec 2026 13:55:03 +0900
Message-Id: <20261218045503.319447-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202170442.755465-1-hyeonjunhong330@gmail.com>
References: <20261202170442.755465-1-hyeonjunhong330@gmail.com>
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

Hi Dan,

Earlier in this thread I told Niklas I would rework this patch as a
series on top of your "Introduce v4l2-isp reset buffers" series [1]:
move the copy of the parameters buffer into the v4l2-isp helpers and
convert the four drivers that use them (rkisp1, mali-c55, c3-isp and
rppx1), then drop this patch.

Before I start I would like to check the base with you.

v1 no longer applies to media-committers next (fe39b5f05004). Patches
1/7 and 2/7 apply, 3/7 fails in rppx1.h, rkisp1-common.h and
rkisp1-params.c.

In the discussion on your cover letter you mentioned two possible
changes: moving the "reapply on resume" flag into
struct v4l2_isp_params_block_type_info, and adding the block handlers
there so that the v4l2-isp core walks the blocks and calls them.

If the core ends up walking the blocks, I think the copy belongs in
that walker: copy the buffer once, validate the copy, and call the
handlers on the copy. The drivers would then not need to do anything
for it.

So my questions are:

- Are you planning a v2, and is it going in that direction?
- If so, should I wait for it and base my series on it?
- If not, is it fine if I rebase v1 myself and build on top of it?

[1] https://lore.kernel.org/r/20261104-v4l2-isp-resume-v1-0-06aeb8cf2940@ideasonboard.com

Thanks,
Hyeonjun
