Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.8
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798637224;
	b=fEsUG1MWAjt6yP4o9D4iBKEDqm6nSTz7WRo5M+WWYCUxb2CDnkzI09PLwe3JtSSkBcOn
	 v/oIhqJKSUTCNHXu2DtP1ECD9Lq6JFW+7SuXCQVtFg+lamhdYFIjmd43I4ncfFTN9mfpG
	 8GMsPbjOEJbbLEDq/SyhzUKxBdJi1mk4WD9KNlJmidaRNbsRCFgjAruq6EwuqyLIn9QmW
	 412ny1K8m/XE8RYie7nKKNqHBXe6/5248Hy9x9P3QvNTWfPvj3Q5UL0i29VIHCnxx6jQG
	 rnD1d0iyM/FiSIfE4ZOfZ/dXYFm7N0HWB/l6Dr+4TzcIUwQqrXNmRGzsub118yJftSA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637224;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xJu3Hvcr//7mGDzt/LRsOsSyA2z806ZveSZ6Bilu1Z0=;
	b=DaaIYerkqibBYl/XApdS35y1T1cG6qFs/r1vBHHh/MR/7mvwsfy04/CulVirp/GhkjKQ
	 VeWt67Pmx+4u61YEF/Y7P6XPcsDUvqTuwuwS4C9sHAmdXc43Pdco6ghwcN1MmeoV3GE/8
	 Q4Tjq26wS3UUWA++LLviRz7eMU2n92Eywlxtp5xth+debkO3t+CZifr6DsIHwB7ihaBl7
	 cdPiQ7VexdEAOwVmDR+6pYLNaA98k1fuSf+kgNWmt8HF6nsSO2MrmNweXB+2R7DC3w6dL
	 fAor1ggbYkmC8OOKLsk/xA3DAgdbsNOdEW2H2loSLbC+hFAKxxf7Bta8N2P9K6Vr0rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QHV4Xhxv;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B07B606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 13:27:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B07B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QHV4Xhxv
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38741546de9so2901883eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 05:27:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798637223; cv=none;
        d=google.com; s=arc-20260327;
        b=CuIuIZmS/w3TviQi42czg6nuzuk8XpMvCGrCQD+ifZLhpz/xnqKnfDq2CwupkTGots
         pNAG7+tfehWwO9spht4VBosFZxEgo37nHuYECTxe032Y2lJ/7JIrb/0DDx7dJY0l9gxC
         592X8M1yqYZsqXif5WDIu0CiOimYKFPOb2QZy+mMglcZHIxQXkpX6h/HG7ndwBLSVdfw
         uIQ1jOBB0ioShCdctNfHmT1WOZsVrkc9brpwNZf8yNUzpxR+vj3kjzWJ+7mfxvAKnPyW
         5vhpkoYUBZRLNYI6VvtgFlOfXNsUbrYtwfrMVFy0VcMWfvPVfBwJ3mP0WYth0QkDU+8J
         om0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xJu3Hvcr//7mGDzt/LRsOsSyA2z806ZveSZ6Bilu1Z0=;
        fh=r8QkHX6VtujgEtsz+1+5055kpM7os/c8dnMBl4m8ebs=;
        b=XNDdFlxffISc58x5VbV0nzmn+ra8vWkyesgP4DCR4uGgj77ZSktU4L56s5CfyS0fKJ
         6J/DCEBx6hNKjeBnBJN+okPd4pztHmrFW5o5H3jjGyMvMnG+fNCE4f00roZ/3tm+De+c
         /r7OXjz9cHENvOzAmQcuiE9J25n6vSXbdpgz+9T3/59DXz5jkROzVc7h4Y/Mj3J1NxQe
         VxXbfsgANS6w45xxmC8S9PBc3ZqkRbSOOMUuoC71LP3siZVdcGDsN5WfTRtEAb7GppG7
         mYysLE33akrIRgvcLdKFhrev4l6OPXSGVtcbXWNohGDkTGj7GybKLdrWETPBWpb+BcPS
         1yzA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798637223; x=1799242023; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xJu3Hvcr//7mGDzt/LRsOsSyA2z806ZveSZ6Bilu1Z0=;
        b=QHV4XhxvlzSHwTA1ovkRBlaxVCwPEKF+F0VSnNQEY1rm6EktAs7ZUKsBBa+rxBwBtw
         vBwMnpoYN6wecskTWI5ap3lZr8DnNhqZE5FURLG1u06ZCQ/hkzBrMSLESRHCIo3ntBuG
         Cme6Wtp4fPfhTZLlSCZgbMB8Sb6i7PpqMkOVcE1KYGA98J2e0/gfEyf9D30o7KHB5DQE
         58GE3clQFdLjjN2gGpAnAJCSuvxHaPE8XAvShhGMwbZXneTKYXlpJabdEq1q+d5ZMwL6
         TDNE1l74dM7zxDB9sW1u9qNNRYAc3zA3wytMjUYGtDpCxYrn7wT0G63WItVONyatFb3V
         8/nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798637223; x=1799242023;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xJu3Hvcr//7mGDzt/LRsOsSyA2z806ZveSZ6Bilu1Z0=;
        b=yrfKW4UKs0qAeAucl+HE1SawaKhbPHxluOcvBCnxj+4sPMdGBsE3xqExT6LjKayLz0
         JdmVsKycGlekITHZ7LgFtJsIR/F9RrOawApzNDe6KuIrL/U6NdHp0s2z+DpSj/SX8COj
         sM3Iok5enfFaqmZzZ1MaDK5o1zNk76A6Zep7JycvpDb2ics7Wzg/v2y7IG6KLu2gRvV+
         w/tsGWlp35pB7p5U9tLapOQHoCiazJfLF/1NgtTra7C2KW04ZqA7pWh3tdS+3Gt/KsNP
         G2QcrhN0ogeR8zFZqReRNU2G1HVrWbi/kiaRJmARwp3A7asbBALcLmAsXOJNosRJCtNH
         ysrw==
X-Forwarded-Encrypted: i=1; AL+hErH50QSCLadR8lnhtes/028ipBBWBv90uRRsqYivr+827ZkvlkZpG75+N7ZvLdCMXll1l1an2SYTCoqwFrg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH4XPFn7lFpReSL58osb16jukJ0rE3J3zwNKIhJlc4SUzDkURO+
	I9TVQSu6Nsg1LBNKxSK/DeM1FV4OHV7fWNcsQOmr/8zrI3nrnnGB9t9o+Ps1L8MHShOpx6P6TvJ
	ge+wCQXeir2tsq1QmXlT7aCoI8zk5244=
X-Gm-Gg: AZFdTZfwMahPkyc4MqVmU8um1fbPytsHdz1Vmv87PEelmZYfq8086OIE4cC99FqeA7z
	hEWcj7KD2c83EcjhxrgFLjSJYcj2xUcAaqO8i2x6poTJ/8OeVbZPA4nq5gWKTmlVwmDoyAE9QSQ
	rmh6LPGlWDPMUkN8UtZPRsPWAABnm2yk3NxIVcMnT9jBVuEL3XwRu4Vqn0xtafzwnvBpYjOzW8N
	8WsraC0G+zPM7C7lqslNjLoSJF6dmgv+MRwRR4q+JhKTQgJAB8AdYCcjIzeyRPI2PFjxuUZvbNr
	XRy0DkdPMqWBqAy/EKrsoA96UyvxlA8GHNw1Yk3XWMKD8EvT7fLEtFO8IUCepNY7DejGj6LpF89
	vp9SjItm53BeAd9gfaSqMFhWZjCSk6Gz+sJrnC2dBAucH+NqnFQLY5bamHE5aplFtSp0NNZ9ZQg
	GkS+wV
X-Received: by 2002:a05:7300:5b83:b0:38a:43f3:f05a with SMTP id
 5a478bee46e88-38b278826acmr36311665eec.13.1798637223071; Wed, 30 Dec 2026
 05:27:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261225121931.2460982-1-holyting07@gmail.com>
 <20261225121931.2460982-2-holyting07@gmail.com> <20261227101532.349085-1-nzzhao.sigma@gmail.com>
 <CAMB6_Zicbd0NRKabLe21xme29tGntepXuwDqqiCCrEzyDLHJzA@mail.gmail.com>
In-Reply-To: <CAMB6_Zicbd0NRKabLe21xme29tGntepXuwDqqiCCrEzyDLHJzA@mail.gmail.com>
From: Nanzhe Zhao <nzzhao.sigma@gmail.com>
Date: Wed, 30 Dec 2026 21:26:51 +0800
X-Gm-Features: Aa3M54p-id3oDOXWunar5m1yqAqFJ7AKixfQPtubMjpR8ZgK3nsNTy91DpT_cfU
Message-ID: <CAMLCH1FmuYT-hz=_rxqsK-A8Nbrv3VcL4LZZjsxQRRvBPUPJxA@mail.gmail.com>
Subject: Re: [PATCH 2/2] f2fs: update blocks in place while direct I/O is
 using them
To: =?UTF-8?B?7J206rK97J6s?= <holyting07@gmail.com>
Cc: Jaegeuk Kim <jaegeuk@kernel.org>, Chao Yu <chao@kernel.org>, 
	linux-f2fs-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Kyungjae:

>> /* no dirty, no writeback tag */

> The dirty tag is still set here. folio_clear_dirty_for_io() clears
> the folio's dirty flag but leaves the xarray tag in place. So the
> range writeback can still find the folio and wait for its lock.

Oh my god, I missed that. Thanks for pointing it out.
