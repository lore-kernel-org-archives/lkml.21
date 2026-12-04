Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382763;
	b=SX0WE5VPZdtuGMDkJalaYyNHWG2E2BPN1OtPpovwLmwXsKV3UF1sfFXIUnoeO/RJ8asO
	 WGNQrSfJVqdDqoXioSoK2X0/kuHm2mpCWdeS1W6i40fm5c8hTw6wHKrOKR4kXppemewhc
	 B/9BDA3a+aSJ1UtzFrMvkaRhFdupGaoU06PkMknw8UWx+ozDlSCnpJr7bWUeHBKqc8jgq
	 npmcdHwIt4GsgWcF110vPSYeQGDY4Fee82aKvnzQaGFS+3tXRZDZD+Pd1wOBTsaecQPLV
	 38Yy96keFgiKPSfgt9xDfx4JiBonPaoN+DMg9qF2+WAFJ6zlVS2siu9BTvDLiqKFGGw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=5/DbMzwvV/S0fZeQukuAd8uCjBGQfwGjL/xR2cmcGDg=;
	b=CiuwCT/hIk9ODak5nh9JaWgrsniWGYhd2//ex2h8+aaiTHziTzYREGyup/lCUHx+7oLx
	 371uwFLp8ICpC83BvsLuhrspkHyYxKzYKgSZx+MIRPR9fxHt0PDIkmYnCQNUUfJAM4pYT
	 AamJRgyUXEJv5+EUIHQFn2NHJXBtR7HaQiQQmU3QgXrorKFvJkPnlxDvA8T27XlPfIKAe
	 jLpti98m707jbbzUT9gj1hpk4/fXu9F/r7Bzfgl51Ujhq/OAAXP7mdqcNDs39/cP3aDSR
	 V4rlVP5s7H6QmaT6L7z9ej3L3anCwn7exAh+od8fHClwWjg+2cI39GH5KOKw/1ON3Cw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hO58iloo;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AEFF606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AEFF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hO58iloo
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71b2566b798so45645eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:12:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796382762; cv=none;
        d=google.com; s=arc-20260327;
        b=Y4aQ/bmq6Fq28MFNb75ZXEnfV65asnyHx/t76GE6jiSigTZkU9Dilwe+B7rAoZZHod
         zl+21zG705ZSbpDG7ygyKLp4y3zpDA26rAXoOfqJG7jtResS0FKJAgR7nBojavb51x5C
         TLxACtjxuug0XcZStY3oNZ8KS3THJ3ATz1g4a3Fr9aq69tk+oGTTnWS2ZM2Qml2vNYJ1
         GERyqh9KWkATTUZY/Pcf2LYb82XmLThdIxBYBh/Px+G9TlbB0iPVzguaj+aoEEP/6ZhT
         bEMI7SpjOk2vvxoIZ1m6ZGQPu2d7nhlzWDcFrLqFCIlMD0G5owSqJO0nKbtDom8X9uFZ
         LZLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=5/DbMzwvV/S0fZeQukuAd8uCjBGQfwGjL/xR2cmcGDg=;
        fh=lBq2oq0jIYisuMODKtS0+sr2GAmAOql+TJvPGgb4xW4=;
        b=cfxLc3re58yDJfP2GKFkoKE7Hn3iDB30iFjnLxklTKdulqCgPKxKiY8ZbMmmnCr9k0
         1ixORx3MnmcasxkwbXr77m73W+af/qfgaJou7dtx0xjGDnSehPih2mHBSl2QqaJDepUI
         4hY1fhjYSEOGTWName8JbuHU7fqn6ohGviKdFvFcDVi8/2poRLPPSxtx0p3O0V5xhaz1
         KkhhLEIHsVvHJPKJWAIhsRTEZ7qQpSd0VPSpBaRE/xAPW9/+xfz7rpzffnDawlp7IB8o
         H+MYP1GeccEhaOfDmoxFRE7B4IJ+zCJ/9fmu85u3pGA2EfUNz+fVSI6P/61gg+TmOOze
         bMog==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796382762; x=1796987562; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5/DbMzwvV/S0fZeQukuAd8uCjBGQfwGjL/xR2cmcGDg=;
        b=hO58ilooftLKOU/gxs/D9L2t954GzqaabyZIadcTtZLK2NypwbMm2nWbDRdy4ABDPn
         w9UQryKKePnFJImuMvE8YgR2H1yzwIMITv+gizFGk9ULBrJZ9u0MVgyWTniuMGhoiX+q
         zpafx/b4lAAhypozDr/KbLORNuQQPGUPvEyy20+czQIAiNFLLTdiSRWHdyiG2RbMfBp+
         p9pfmrr+XYXGCWfc2tMLM5aGRpD67CKctlTkLRQte3IWqVTnVTxu/5L4uMW/7gp/aEpV
         2eAJ97n95ntdh101LwIHM0zK5QZrYjQshurKGp+IYwDyFMtQXvc6UyPEBuLtFhc7eAVe
         zXkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796382762; x=1796987562;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5/DbMzwvV/S0fZeQukuAd8uCjBGQfwGjL/xR2cmcGDg=;
        b=2pDsvr2k3isGaJMDSIMmKoLjyutiCDjt0nsV/yltY5Ejip1XV//96ZoW8GM+RjRgeD
         XbW3KQaX2F+hTHsgHOUtUON864oGW6r9nv5cDSGqtnOxR/HWyzr62sJNl/Q/UomqB/mF
         m9C1dLElZQBVwOepck8O2Aooz/naAFC37KVVrLu3thHgc6o/HwLS7HJHrqkGcpezCFos
         7mo8jxv9HiCJPqajQd5Lfiludir21cOFqBaxxNa/1D9HXZfSykr5+bO1YnasoZbIP3HF
         TsIA7BbNPcjnCIEdf+0Y1y4jFoYJBHmSylOtyDW9NeavOG6VHQrWZ45zjm3q88cr6WY9
         GY5A==
X-Forwarded-Encrypted: i=1; AL+hErFOBeGudJ0+jWDlhSXuzydj8pj+0OoB+Wu4mphY3z4tPBQuQQzN/j9VFAL4IKZdsYzI3UhnxoVTFsi/tts=@vger.kernel.org
X-Gm-Message-State: APuU4Z9fQIvcWaHUWKC+jfhz/m35IgS2915TAeB8TZQE7aMkdT9Z5ScL
	FWRpNEpHgSQ3ZBXayDf9Epkq3SMj//oxwMSM1erP+xdgirVY+ZDIXhXZ41QcHIdd098Yp7EbH16
	huMpU7gP9P5cYuuPMX79AYpTyHjivYXo=
X-Gm-Gg: AZFdTZe+EWm2bx11mmqPDuCCRhDHXspdn+LYlVXy0UPuksXX2aTHeZHmCBaVCwcMq8o
	kUnA2L3PS8aEteXXC5Ab2cTRj1sTgfIPn8CPY/CbaYIBGg6Fmgd1RxBn0udsSOZ4ZvIvhtarPIs
	7HXfTK5E6FG/smj8JVAKw92CSNCpEba4kMaf79werDrQSL1rmwdDTpFpeDDcdM9G0axLvWWGQba
	qw5jCW22niUsnUKZj/C74VC1NieyUR4GoJKTE44FAXgdAH99xoN0RIvMXZQSclKzBZUtrYpaD3K
	WqGUz41qaQp+D2oAdmXeqtqz8f42pgvi0IsGvBfJfGbH+VWP+mfyCAewAtngdwWP/dD+AKpbsYK
	Y0pCA8hNaJoTLGuOu5BLFo0Ll17FSYQzZQJ2kHn5lckwJ1xrvqgqRMIVKzR4bZQRMd85lznbJJT
	8h+lL9EeXsmicHZxl/sRMupjykgIfTEbN8cNdAYH2osTTfvoXtSmVq
X-Received: by 2002:a05:6820:350c:10b0:71b:825e:86d6 with SMTP id
 006d021491bc7-71bf208f1b6mr886796eaf.75.1796382762111; Fri, 04 Dec 2026
 03:12:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261112135839.6451-1-dennylin0707@gmail.com> <CAGEkeHcvJnuSFhsUkKMFMQNsA=Q4-Zq3G6XmDwtca0VcK7zi0Q@mail.gmail.com>
In-Reply-To: <CAGEkeHcvJnuSFhsUkKMFMQNsA=Q4-Zq3G6XmDwtca0VcK7zi0Q@mail.gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 03:12:30 -0800
X-Gm-Features: Aa3M54oICowm3dSNsXKbMGdTebSajTA4dRMEuMcz6dOX-qAOt101mQKpA3z467w
Message-ID: <CAGEkeHeazM1+NdjcxVJHJAZ0=2CUyniEyW2=jn1nMgn+Q3J6qw@mail.gmail.com>
Subject: Re: [PATCH v2] ubifs: account for short copies in ubifs_write_end
To: richard@nod.at
Cc: chengzhihao1@huawei.com, lin.nan@h3c.com, linux-mtd@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Thu, Nov 12, 2026 at 5:58 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> ubifs_write_end() updates i_size and ui_size to pos + len even when
> fewer bytes were copied. A one-byte write at EOF from an unreadable
> buffer can fail with EFAULT while extending the file by one byte.
> Partial writes can also extend the file past the last byte copied.

Gentle ping. This has Zhihao's Reviewed-by and still applies to
next-20261203.

Could this be picked up?

Thanks,
Hungyu
