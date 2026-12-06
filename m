Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796572973;
	b=nZKfGMWWN1Kki1uigOZG06mwaxFSbbCFWGP0/qQJ1JF1WoM7y2ggYdpTFwr8sBWwdIou
	 3wenE24nQ3iIvmxWEuEPMK59XSWIlnVvOb0/egIe1u6rhF8LTn/SrgJ4TpH11WjYPLk5v
	 w0x4dD3ZkUtiTkoNHomHq6ZFGHMyIYSCvHkbR8I9x6hf1xxEL4iNuGqrMhVXFj0yVlTpT
	 cE4wuyO4JkSkjVQ6H0mtck4XdFsj8bvuwV7Aepj0I8GxwHeuFhsc8+dJEinmxk/k+dC63
	 LkWT82SOHw1pI7jC64BRYNWZS8DC9XGoNOw8TUZhb/8uvFBc4FunSy+zqG+uy33kRGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796572973;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vW0wclv7ONqMNyauQv5CdPrC+OqbH2TYr5VPJGm0uWI=;
	b=pu8P1CtzBaVQriUyZOyyvBnwnLwkp95wZJ21YuDTamCCvFpuNHFNZ6ua7zabL+Oowy8U
	 th1UeTYelVIZgMnt0FfgYNiy/xhWY1Q5hY4EC/K7f0EK4g7aZUiGDQc/9LIPG1SI/Jhlv
	 zuLahLvxjfwSD+8CruG1L9P0N10tN00xLmBPGgqNrKDoSXn+AmezsSdJCkyHrl9L740EA
	 ES5CkDHx21LeiE4+HmsQFat+zuvtdrnloLRBOMjazyrZ+I3Os67a8Tto2/+djCoHJqaeb
	 LFZume50dPxVJax8qzQrZNkYu3HpIXtdjH6BAUVVQQh9pkLhlgqbR22wlraufqLF/5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8xXr1TJ;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1AB7D606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:02:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1AB7D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y8xXr1TJ
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3282db206d3so2159430eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:02:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796572972; x=1797177772; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vW0wclv7ONqMNyauQv5CdPrC+OqbH2TYr5VPJGm0uWI=;
        b=Y8xXr1TJ2Q2SztYzYT6kiYum3UyPI9CKen1adwsUsjIWC00WBJNobiGZudGkSXAg/h
         eb+UbeIXMSw6+k+9+rH1RJTnoqrxFVJnVWluGtaO+eqiwHwZyNV8l6NATDel1wz8h7/r
         4gvOyx15Rd8jOkIJDkhbEtEp+KCN16uWG14bZPPy7w3M8Zd7LUXOvIdqDqarVrtwJ6IL
         cqNmusDSrUkL/90kRiG9pG0yXM6b+8QQGuD/fCtRHxYIwlvjv/iLhFFC9ebARyq58Tnf
         GkXxcFWsXeZ3suaoyO+AAc5/fVP92M7tUysrgmsq4hr2SErkge5v498ZBqOAl7zddJFn
         BfYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796572972; x=1797177772;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vW0wclv7ONqMNyauQv5CdPrC+OqbH2TYr5VPJGm0uWI=;
        b=spXpzOzcMG7ttfKwfo6uSnjNEdjXjhrbjUVEKZw3J3Q7mhfKW88pPSPJcrIASaDyaz
         S3nZBdOZGHD4nbaBnYHgQ1pbYuQHN/LJlG0asCoqUxkjTrDw7QG6EUTCU5ye0FN0xgRO
         us14nQIJi64ph+TRnv+pIs0cbvPYNr2N+pwWFcGcIFZ1t/GRxlUCWlFLrqTRl2s3UQIc
         fUR1K9XtmDGymx8qwbYC/CBI3cFZdqhBVDci4YMkUQ1/BQwK2ReSn33lHnmTtEHfOZZZ
         vAd276qOP93Byli0O+UZCh9KhcmKmbFqjPU42+DmuS9LfcmlKwVSTLCgHhKAy1NW91Sr
         T8TA==
X-Forwarded-Encrypted: i=1; AL+hErGApnh9fRXnO7iYpoOUobUh2X7Y3zOAUqV0D3CTIucX0twCDl1yfZ6Dcs8UKwHVcj8zNlvrlqIHNMcX5Ec=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8U6M0wNumatuuMUeyS9JqWWNtc+QTwVM9kpZms2eXvLMIa+3P
	oZJZgnhhnwLfv36FUyVjrWn/oBFQ4GrG2Mtlbzsct4sy3NwwF0SAAfho
X-Gm-Gg: AZFdTZcri2yVMvSwhCiPt0fs2wbKUybaepkzMuwr2v3nhTeAW4MfJJGSoc3e68DhTs8
	ECCXLDo1S0JoU1wNSmJiEKdc4w+sa/t/QhV6hkQLEY9fY9yw97VJDW+F3lM5r8pW2NzDl9DQeuN
	QkDg5rmv4fM3JPgPxjzzFgXfFpd0dVPxWq6jtQfbp6Qcz6P1HkM612aKKGpcIdhxTMIOxGADwo0
	7JTiK+SANnLM4I/gmAVcBczEddChko/715yuBKMrNzqLcm9e1j3Hh9mou8qn1gr3rXqPmhBwXND
	zH3XVF2cW6q/QL3bjLo08ICAKXOg6trR/NQCjUxD//JdM+GlZ/6TtaTbmmvW4icyScK36HAiRxE
	ZDHpS2XM8WWC8TXb/VyeCXBztgi5IAO0sYK5Gx1ngLpWK0c2m/BnlYVc8ZbozghX87bgexkUVzd
	IyWtViAvK4FuJ0Hcrqu4Qcb64JK32nvBgwcLCQiF0Yyq6otiiazw/LvvpN62xuOLfvw+VU/ejru
	vRMT9uwkAKrhec/zqPXeWpFovKIiyFYET+2ixA2fG1j5ClK0PKWtZ57YzfitIdy+3ReMSONXk2D
	IiQJKP/mubmhFoCU36yv//hi+r6eujaM16Lb/Nc=
X-Received: by 2002:a05:693c:63d4:b0:386:e392:5031 with SMTP id 5a478bee46e88-387520db8fcmr7824597eec.14.1796572972065;
        Sun, 06 Dec 2026 08:02:52 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm35775940eec.3.2026.12.06.08.02.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:02:51 -0800 (PST)
From: Munique Feitoza <muniquefeitoz4@gmail.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	nouveau@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v3 0/2] drm/nouveau/dispnv50: read back inherited firmware head mode timings
Date: Sun,  6 Dec 2026 13:02:43 -0300
Message-ID: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
References: <20261206083134.6503-1-muniquefeitoz4@gmail.com>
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

Changes in v3:
- Widen hz to 64 bits and mask/apply ADJ1000DIV1001 in gf119/gv100.
- Drop spurious WARN_ON(1) on valid non-18/24/30-bit PIXEL_DEPTH encodings.
- Install the reconstructed mode via drm_atomic_set_mode_for_crtc() so mode_blob is created.
- Fix u16 wraparound/bounds checks and skip re-reading already-active cloned heads.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 66 ++++++++++++++++++-
 drivers/gpu/drm/nouveau/include/nvif/head.h   | 13 ++++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h | 17 +++++
 drivers/gpu/drm/nouveau/nvif/head.c           | 24 +++++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  1 -
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  6 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  6 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  2 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  | 25 +++++++
 9 files changed, 151 insertions(+), 9 deletions(-)

-- 
2.56.1

