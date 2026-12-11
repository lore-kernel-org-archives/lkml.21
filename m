Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006803;
	b=n07NbOGSaiEXiKxoYyK81RA/tXRzTgpxp3NHEe4iQIf6UT/8eTtFDpkVehfYGMBPuoJl
	 asc+nOUyVVlwVY1w3PGXHlnfp4TSYIwXguuq31lv9Bgr1Sv3szcubRaMjzSvur3Lc/lxJ
	 F7YxExQEImxCcSX4PC/tGCr0PEond4WEQ3bMIS2QRCg+apuPUGwzcgNZa32DWX7NTjmZu
	 eOjf+lWuhO6vlnthTY/JvTc5F0QVj2FVxrVDwa66IOjTsrCb+vnb0XKgSdt11yEvTzDmW
	 t3/DgtWbH3QXNMEm3rQziIzZrYQe8F0rXGOhuNwtrQjzCAbDRJEB1vAS/vYukcmgpOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=NLOaYuC3pBKQ1SqXoyZr8ioAz07dQfx5UGUYeRMknzw=;
	b=Ljq60w7aNvkrWfmUmcRBwASQvh4LZJ8qDOBva4Qf/ODy0HCVPA7UCH4nqBuu9wQ7/33G
	 Y/5YSqPYyAU7GxQZDKm1ouQ4YDOZq53Lg3JFMXuk4m8ZFHQ1c64gpcPi2KD+D+BkpPP1Z
	 nnL89Qo7V4NP35x7lAyu9A5e5PNay+zx/7cl3s4TEHiK861meVTeBaVT7q5urYpRO1RKX
	 D3d2njjXSDih2M/Jfdx/AAvQv7V9f+YCBpMeMFW0YQAaOZNfTQon1Voy0pfuEqdIqYoSE
	 G58NiUHSMbnSzKcWFiMbcqAGYLSa1+6F4WMKF8beeyX+hHaizanjshD/bLT5Y2PC+ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=O3oMBGKT;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CC62606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:33:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CC62606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=O3oMBGKT
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f03f3631b2so5576785ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:33:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797006802; x=1797611602; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NLOaYuC3pBKQ1SqXoyZr8ioAz07dQfx5UGUYeRMknzw=;
        b=O3oMBGKTuzJHURj9JA2nhahlKiFfgDVlLCcqU6dapOSxyDkQMYeUOZtwDgwWEHxpIY
         ALH3PxfKn/p1go3xvxLSS55ZaGpXWpC4zwRZhi6rjgSH7WFy7dIBkRDqweCzwtSCsoDN
         bOpQRIahTWTqKX18MDqOx7/OWnHtYneQXKjmVlPl6/Jk7tuUyUS2b9zRs960jU62+UST
         S2qS1RP3xTvZVCtSVKcCpIIEx81q22/WrTHohK+dqWc4uHnOq7jJJ159jR7Dd6Fd3YaB
         QqVocZTG4CM+enqcS/fPf8wMxVVecJs+c/zwquVS6mLFn+n73Cgeu0PgusslI1ud+kjW
         Jzsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006802; x=1797611602;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NLOaYuC3pBKQ1SqXoyZr8ioAz07dQfx5UGUYeRMknzw=;
        b=SrSddSQfJQpv4wAzWbm3ThKVLu+WYiIImeEUyUIsuWl8Dazm11K6LgE+WwGlaD9eLO
         dox4x2PWoIyZUSYxlN9v56cRSzE+qWadBQhoIxghlNuwtEMaTD+7+yzW8bC7NkXr3TQk
         T3VTf1fV1HA4jMr/PuGtEG0pfgJz8CzrhMuAqxb9eU0miVn4oe7Imnscm6Q2+XnMON1D
         r8dmYfS55RpjX+GrBR2oo+EAMpuzXbgca83TJSFenX8CDa60S/0WmCY3g3Om1jeQNyhB
         G11q+eo2hx9uxNMKlJMoz+Xhmy6ka97kk/1MwKUUR5w1+VoE/bEEXM1QuQg6jHzO5vnW
         SloQ==
X-Forwarded-Encrypted: i=1; AL+hErFarOemENypkqpLXlLpitHohnBtua4dluHeqOHDbOf6WpyxIjO7OrmGToN/QAeTmscpl1p+Dczc+JizUx4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFgl3nMb6yHWHpt1yWn3EuvmIsNhrVHcItla5Ro7PXhJutqj4Po
	1J6BmANuIAnt0cWXd/1z+3wwVAVatyu7nfdd/RaooKs9YRiv4AgU1fFEI0f1+o70F30=
X-Gm-Gg: AZFdTZf+WxY/1lLPVEqHlwv/bSBnuyOL2r3QNmMvezjgmS360Au8dJO43Kv5UH8mcNv
	Tt6SWlH9bNRmzIecKZvT6rAvUUPh9BXrgDxI3IUJC7cQQhcrnrfjZbxQg6Tf4220L68pyXUdLc2
	W8jLa5ORwMe9w4cpOHzs7XvotPnZGoiY6jKRB+Is66U5DlAuV/fFF4IVa4G5SULKyQsxVgVnwir
	Y6Yd/IRrmxiaZFpZe9NmqaqcW11tRV7jcttC34j5hQAqaRLGc/MHvDrQLuTnzHN9bgF2og37gBQ
	Oj5SzpsXXqd1kfA5jeT9y19dpuHnaqH8l0MybPuUc2w0O0pHWbJj6HvfCnGRW8JPH92A0ywW4kt
	oowxa32yMprKWEHqJplYlEhSE/zSNp0h/UmopfspMiT21Cz7hDNCgC0YxpcmElob5SFQxcLKDsh
	AHfgrZ8DHAfToibr9BSOCa5aQpmCnAXE+WSNv2fsuy9rhi0rDJ71URW0j06jlvA5CKvFg5E4FbN
	E4ln2R3BXlnxRkOE0EK3+Tmfv2GpZcfa/i8jsoTAXUnzqzsqwA7NdZ76zzLC4eqH4pkEf6iEJlh
	u+XXIjiIjusSC64v4wJWFvpPKLcYvASXbpJViIwml0jSvbXkFY0IKHVG3tXToNWLbVeApksRiqT
	jRJO0/dqYtWkBPaiXkTmsXgry98qtTRGvWHcDsEAUq22m32bzhg==
X-Received: by 2002:a17:902:f642:b0:2ef:e0a1:1015 with SMTP id d9443c01a7336-2f47b8fad23mr29654995ad.27.1797006802006;
        Fri, 11 Dec 2026 08:33:22 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a4c51sm21905405ad.54.2026.12.11.08.33.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:33:21 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Philipp Reisner <philipp.reisner@linbit.com>, 
 Lars Ellenberg <lars.ellenberg@linbit.com>, 
 =?utf-8?q?Christoph_B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Cc: drbd-dev@lists.linux.dev, linux-block@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Weiming Shi <bestswngs@gmail.com>, 
 stable@vger.kernel.org, co+4618907cccdeffa@bugs.sh, 
 Yehyeong Lee <yhlee@isslab.korea.ac.kr>, Bin Luo <luob87709@gmail.com>, 
 Wentao Liang <vulab@iscas.ac.cn>, Linmao Li <lilinmao@kylinos.cn>
In-Reply-To: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
References: <20261211-b4-drbd-7-5-1-v1-0-653c98cc796f@linbit.com>
Subject: Re: [PATCH 0/5] DRBD fixes for 7.5
Message-Id: <179700680085.189222.14980572971283168980.b4-ty@b4>
Date: Fri, 11 Dec 2026 09:33:20 -0700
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
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.15.2


On Fri, 11 Dec 2026 15:46:50 +0100, Christoph Böhmwalder wrote:
> here are some old DRBD fixes from the list that were never reviewed
> and/or applied, collected into a single series.
> They fix the in-tree (8.4) driver and are based on for-7.5/block.
> 
> These will conflict with the DRBD 9 series currently in for-next.
> In each case the resolution is to take the for-next version.
> The next revision of the DRBD 9 series will be based on a tree
> that contains these patches, so the conflicts will go away then.
> 
> [...]

Applied, thanks!

[1/5] drbd: keep discarded packet size unsigned
      commit: 1346a42179b6a5528a42d34ca2c349d17a62b551
[2/5] drbd: reject an out-of-range offset when decoding a compressed bitmap
      commit: 7bed91d545126720275f931e53f120bafb9a3ac3
[3/5] drbd: shut down remaining device timers on teardown
      commit: 35e2aa7cb7d12a2c9db96c6366d980382eb50d81
[4/5] drbd: Fix double put_ldev in receive_SyncParam on fifo_alloc failure
      commit: d15d537e88fd5d6e1fda9d5c3acc9174c12480d9
[5/5] drbd: reject out-of-range sizes when draining data
      commit: ac7f407c599c188600caccd98ea2c22233bfd7b0

Best regards,
-- 
Jens Axboe



