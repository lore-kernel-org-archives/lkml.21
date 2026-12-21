Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797848208;
	b=FG1zMbHC1roCyqGCetQnIj5KRKfpt4bHvtFEN3BmEIn1ubiC7+X3RlW6Uws5eGBWDSU4
	 IUlqEoBQTR1/sb2fqX3VZByrLCbNT06D0gf6M1jyn5Vn0mRDvObXpwFGVtbsWuO+2J1KF
	 kQqeharlt89pR764bize0BI/4d6hMXgBTI9aod4Q5rtgj/vN+qXbSOrKbMvKKUhzJ/w3A
	 mZjLQLbiu12Xh6BNwJuvRwV1kvyVfd9Bhidv5hbWPayY8cT6t1VexbSy/7X3BgNu1Iszt
	 jh3dkX5GXOxVM2+KneOKTGcIPEaz0Q025EFjt2NmjDAjireoaXLPrZEj8lIcp6Q7rvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797848208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wmprdgaAM4e8KgXPcAdfU7QGzG+HjVKpn/LNftc2XTI=;
	b=m9yacthllrc32Va//pPO/2lYTaGXvrZAWcXPPdALrHyq3H2kioauj5+2UWfrLvBPrRTT
	 zYQsSw+FIiah2XWT/t21uEsd22+Q1zyYdL1hjzvx0aQtwx8ejwviBEFeNEHdJowpsPNJn
	 WbaYCGWZ+sh/XesCvt2LSlHeTCcyHHG89FVH4QVLzohHIhjg+BXXVpAYywp3ZwPXkL5DO
	 vne0Z9xwL4/z0iIt1M7mdScr3U0PULnHz+YWgXtFiNE7aDyNWJjdBaTXQWw6p63klCP//
	 R5aaMK131yuAuMW1TpfCg9M534U83i/KNDnmRv6gmCvZ5yNyxg/S3bHpEUxp+igkg9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyowcB0C;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BC81606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:16:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BC81606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zyowcB0C
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f7244a79e1so1553475ad.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:16:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797848208; x=1798453008; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wmprdgaAM4e8KgXPcAdfU7QGzG+HjVKpn/LNftc2XTI=;
        b=zyowcB0Cq1kWCBcnBSJ/nA99HO0vMatHJ2GwDgG0KjJX9N46PKEd2HSZF1Pnh277BC
         rVYNe3VFp13lPmqHDLKJ7UoafGRRHu2q+F3pdAs6+/H+nZu6we4EpC2Bx7gC2fH63wIU
         CrUqv1AOm3+fSEvbNqj2medNUCtnNe/JVVRsZa0wZjvOVMnFVb9iNEEG28QlhFc+ezaq
         uh7HOs/f7eav6COSeGBKogIyOFSKH5soL+F359Ssl1UsWeul/o3atyheafaPCjkH2opg
         /WGdShtCslqn7+WC///WhXN2u2+RtEDECEWAoM0wDWpamX68ocQONfQrYk1NJ+i8bEgw
         vJTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797848208; x=1798453008;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wmprdgaAM4e8KgXPcAdfU7QGzG+HjVKpn/LNftc2XTI=;
        b=wNwSRXMH2hULNf55D+gLUfW/dzL+yx5MBZqKxnWa5Sm3lL/0U2UnaFgjsRvncgcxnw
         CWwQPnHJLwq9NIrnBwnfxzqY8acY5S8V4lXZ0Ca9giUUN67/ypya/T5ckycswW3bgsue
         Ry1rFpWY+K/aAhLB8D7dkZjHcxvMXMbY4TqZPYMjBa7lRR7HOVkEqjzgSe4Eofkxclt4
         9QZkn6/5vq2IVLNrmdpe13/kM6rMbTHGiwR1CI3wjjrnnQX3STc0NsJV7s1f4i+ggZZX
         auWwwuLavUz0lPOIn/Ydnjo32eHSL2He+n15P1fZn9afRSxcltPwVE1b1Xk4BcFNgcfr
         gnmg==
X-Forwarded-Encrypted: i=1; AL+hErETQ9yArNkHYjK6ACVODaYsTsYd0XtdaClrk6eX7OwGMAuvdkpD/BEtd7UpYVwiCgMO4pTRNrX3WV7k5Ko=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdARFAgNxQsQv64KPKhlmmt+OXdTeiJwk4PrWbMhRD5nLQKCbA
	bu5bbljxPdBAluyF+siOGkEu/hOjI2C6jG8HCfhVvYzvmMQlLnr30F8N
X-Gm-Gg: AZFdTZfKT95UYe3Jn4hoC8AFuf3uxR6Wq4KcoyExEtRqu/c7hoRtxHQvXRJlaXsDoYg
	pDOBfQRDW60CF2GTy/WDES2TaSVWLiEZawrwtaVwkRskg1y11SjOQ2/CVo+am6gxiQsxGgrf+mn
	uakQ2yarLvzAOaCqbR/j/Ocb6QiFhSdMGk4a3Y0FgMOqJ0goChKmdFTQoG1fCfM51K3tEwHZo9+
	YxF+uHeIymLtWThEG5Bukti4mtmbuwiORo5/yoUdkF9wtlTOEqHRCqnCexVxqBFWWSZpz6CbC5V
	oAb91cI+WAqf0a94bCn+WJrlG2OSPaIJM7LbsGdgEKRlRhPFBeY4Q61KaqYx4xfCpHLFJaJ5JIh
	D1Xn17jlkpIzYmdAAS0Qo/qPGZDQGI4IyuEcyCztKwiwV6W8lGmmmuQp5/wQr3SvOQAeUA5O6je
	/abOn0/Kb2nWlwKHdI1V8eFWmYH6IVzJyYmqkjjXeMPJw69UQSSXQoKgX5vfDfCmjbuOTzsgZ6R
	DotTUOJ1SC8cK1MZZlRvL56+9EXYCTHSZQFZ8LX66S7AQA0nhqqESJX5LXKMw+e1brqILUX+OXX
	yrhm37wzBUcJQPELglK4CZ+zt+BY4dpRjcCFGwsohzhj5g==
X-Received: by 2002:a17:90b:1843:b0:3b9:8f5a:9b2a with SMTP id 98e67ed59e1d1-3b9b38958demr8010098a91.1.1797848207610;
        Mon, 21 Dec 2026 02:16:47 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6afba3asm11810922a91.6.2026.12.21.02.16.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:16:47 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, dri-devel@lists.freedesktop.org, lima@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: [PATCH v5 0/2] drm/lima: fix crashes and overflow in error task dump
Date: Mon, 21 Dec 2026 18:16:37 +0800
Message-ID: <20261221101637.2175315-1-wirsbf@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Two fixes for lima_sched_build_error_task_list(): patch 1 stops it from
dereferencing the (NULL) scheduler entity, patch 2 fixes an integer
overflow in the dump size calculation.

Changes in v5:
- Patch 1: initialize vm->pid and vm->pname in lima_drm_driver_open()
  instead of lima_vm_create() so empty_vm created at driver load time is
  not affected (Qiang Yu).
- Patch 2: pick up Reviewed-by from Qiang Yu; no code changes.

Changes in v4:
- Patch 1: move pname and pid from lima_ctx to lima_vm as suggested by
  Qiang Yu, avoiding per-task submission overhead and the
  lima_ctx_create() initialization race.
- Patch 2: use u64 for task_size and mem_size and drop the
  dev->dump.size check (Qiang Yu), keeping a single INT_MAX bound at
  the kvmalloc() call site for arm32 size_t truncation and arm64
  kvmalloc() WARN.

Changes in v3:
- Patch 2: compute the size in u64 and use a single INT_MAX bound
  instead of several check_add_overflow() calls.

Link to v4: https://lore.kernel.org/dri-devel/20261221044404.1858030-1-wirsbf@gmail.com/

Compile-tested drivers/gpu/drm/lima/ (x86_64 gcc and arm clang, W=1);
not tested on Mali hardware.

Li Sheng (2):
  drm/lima: fix NULL entity dereference in error task dump
  drm/lima: fix integer overflow in error task dump

 drivers/gpu/drm/lima/lima_ctx.c   |  4 ----
 drivers/gpu/drm/lima/lima_ctx.h   |  5 -----
 drivers/gpu/drm/lima/lima_drv.c   |  4 ++++
 drivers/gpu/drm/lima/lima_sched.c | 24 ++++++++++--------------
 drivers/gpu/drm/lima/lima_vm.h    |  5 +++++
 5 files changed, 19 insertions(+), 23 deletions(-)


base-commit: 55a36ac33a2cf0f64477c5d51d10a70b7a7e39df
-- 
2.56.1
