Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828251;
	b=sAu1XslWJ2T6X0zrtILm1ut0axIJ9Hz2ocPHmg/y+3CStrPgnHOgMJQ+kXru9MWeREvQ
	 o59aC4tE/nI/9Jl39UyERV23+d6nqU3CeBWdgTfFqfgcwHY9Cew+OWQ1TRxPB00XJO/q3
	 XQM9+0O5j19PK6Z5dp86TV9U/llRxunk/4HUDLcx6WJ3I7p+SkCKFhq+TpIV8LXK7JOHK
	 e4B2FFh90Ot/X8FrGKosjNDDo94MhvgHOYXbvyKE6mi/fRhsXw99WjfQkr1G253D1m9tV
	 wsXEGyRR/JI90MQfH5dI/1rcbdHBCt+Nr6f2DXiIR4qmWEl+ltzaNXWXVLSG9Huc1Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828251;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iaBMZauC6ilBThBIFPbxCgWagXWKyiOVTJYVDrggDPo=;
	b=NjEWmOqufb79sksqEKDxAa4hjGoSLPGkXl0kag/+PGZu3qJ5XPS4Wn446orZHiCnO44I
	 CrVtgsHoG6Qm70SBU2QMp/pKL4qCHkmumjl5JPiNe67Hg/sxcsP88l9jEI8uHvBJkKK9f
	 QynnS5Qp3BDnfNXcDJeMZfOIv9BIPQWRcLMj3nPSvSN2x+YImhXW92AQO+Qt1ZFHj+n7m
	 VMHaZC1O08hNDmIOU9rBgwn2HSMq9XcCGdfQ3BxTNje+UOkERU1m/legnE7D5z7fAcK6f
	 F1GR2h6JQjEuDmZZQ/cca/292/JOjZoOKNFJ4kBQtFzhXe9C0Pn8JzpK0T7VsNHQANA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0QGDd9v;
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B632606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:44:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B632606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N0QGDd9v
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38ac3fbf066so41748eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:44:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797828250; x=1798433050; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iaBMZauC6ilBThBIFPbxCgWagXWKyiOVTJYVDrggDPo=;
        b=N0QGDd9vEQ3h0hWh/ffCYYM3oP2QdtNDBl6aX8HVGK7lWgPlnMAnk1izsTzmFgzfQG
         EQdVxPsfh/XF4xm5+dicFW2xXG+LonWCGFI0tAP22Gd9BfwRWuver41v7++e8Zzf994A
         7uHUTtCRS/oBrG+oTOjKlzYzlqY3vWCih64Pf//K3ZKgfQ4cyJif3X0dfHxEuTUjxWcS
         J8PAD+71iUL9bOuGZKznyZgONqqd8fzahSKUvzaBqAHU/roQxLNdDzElSw7PsZcQtPSe
         6GouUidpVOoCKgfaKb8LYekrjoJNf2NkPG5t95K51TK/xd57jWlFH0tHaG/AyktzXBFI
         pbXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797828250; x=1798433050;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iaBMZauC6ilBThBIFPbxCgWagXWKyiOVTJYVDrggDPo=;
        b=B3jhorLHZqhE383nVGSe96xvaeIPPc6D9RRAB4SNyjwtyn0kCNR0V+BIi6Zv3a+N5T
         WDm66XyDN12JCSFSAhb2aNGEgKZ3lcPLbchTu43gyWkKizWRccbE1rgTD8LU4OC4AQ2k
         UhM+IBq8opdyrmVXA+QfHD2ikXAdKTe/PKcwjUSpjZqowu/fmBWnwQn7QGfd1rgC/m/i
         18yJIA2Oume70bsFEPQS1XF7GizPntdBrEXR3HYCr2JBkeOTekm5pIDCRk22r6WEZc2P
         QPF2n7lceOiMi9CWdv9LY+Rnor446KnXM39nooyFkxAWJqX0CSKf2RHXXrev6q0mJp2j
         OAUw==
X-Forwarded-Encrypted: i=1; AL+hErGaBCWl6G/PEDHZQjCRMIXIhaSx0ucYrhvtR30IrmSDCJW+8OrbrhW7dCzt8o0dwswsLk2tvtPg8baqyrs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFO2qtUZkjHVkvN4LG7u+BH4NBJdb2an5N9kj1mtTGBgOlx1+Z1
	baUvT2bpvJubMClZOv5G+SvwxusXOe92C9kZBdn71a/6JNUNiRWt5UL1
X-Gm-Gg: AZFdTZe9n1MOCpxi9u24tFZtsgYdu37LGv7GHDKvjE0/kpm1sCMmCMg77rh3Lgkm5he
	pJMcaAkV4BymkF7Shqyk33U1WUtG8xp6bRHR1fUoPdypEHRmvedFGCrjzS0Y/czHj4R50gunE5i
	gmOKEfZlc/PF1zW2yMMkiriU3lDK+WTyklXPdAepUrKTDE5rE3ENk1aPENqqj2MTzuFHPJamOMi
	ulQ1I2puGwyYx3diar82CDM4UFeXjVyHfr5ELO8VsSvU6LjMOG0BUVmtTf8nn5Hph95Ol2lAOnT
	5e0hiV0t2pnYuzoHR5b+r38enuq5Kzturl479uf8iMFGo0wxj8r3yoHJatwG3an7BpNGsBUMahm
	/rG6i6ruAD2sPRi1d8zA8LT5bK954FyQaHyr6jXIAezaAC60H7Y5apRAGUzLEHj6bf8UiUGCjqs
	p9IMiuL/L2FuVS2YUThAfxNaYK9UG6pCn5CMWcag4dvyA787G0dI1ASVINIeP3OdP1tytfAjMji
	jvSGHJSbYZx83TUHtTTBMQ4i3bEHQhvDmrt/vFDWkPUiDXI00FhSRVu5rHF96RswGgHHptvDgTt
	zvoHLzljPweDGZqI0+KTx4CRfH63BTZyuDj53Y1jGi7HGg==
X-Received: by 2002:a05:693c:a793:20b0:38a:5f28:e6ad with SMTP id 5a478bee46e88-38a99f9712fmr8359759eec.1.1797828250170;
        Sun, 20 Dec 2026 20:44:10 -0800 (PST)
Received: from [127.0.0.1] ([204.152.208.132])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm20884439eec.11.2026.12.20.20.44.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 20:44:09 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Qiang Yu <yuq825@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org,
 lima@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH v4 0/2] drm/lima: fix crashes and overflow in error task dump
Date: Mon, 21 Dec 2026 12:44:04 +0800
Message-ID: <20261221044404.1858030-1-wirsbf@gmail.com>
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

Compile-tested drivers/gpu/drm/lima/ (x86_64 gcc and arm clang, W=1);
not tested on Mali hardware.

Li Sheng (2):
  drm/lima: fix NULL entity dereference in error task dump
  drm/lima: fix integer overflow in error task dump

 drivers/gpu/drm/lima/lima_ctx.c   |  4 ----
 drivers/gpu/drm/lima/lima_ctx.h   |  5 -----
 drivers/gpu/drm/lima/lima_sched.c | 24 ++++++++++--------------
 drivers/gpu/drm/lima/lima_vm.c    |  4 ++++
 drivers/gpu/drm/lima/lima_vm.h    |  5 +++++
 5 files changed, 19 insertions(+), 23 deletions(-)


base-commit: 55a36ac33a2cf0f64477c5d51d10a70b7a7e39df
-- 
2.56.1
