Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594212;
	b=4o1wIUqnLUGwgSaVSbawEKaO0551H/a0Mo0FMt+AX1aSsDuw8B5xLixYBet+tjlsdFaW
	 A9fyo+Qf6WQUHU/a850GGnGOcH5zwj2j2w1S2KRZU3XEYIoGKgW6647auuosrRbRWYI5H
	 bhdxEHx2nrTICHvGbTZHWyQaQHnEhG4XUWOufl6sg62csaOOdMcIZz/FCSQgbLu24cAPf
	 6+B1j4tB5Vym78+kGaqMfnwuYl/WHUpR8jvwGpGW6WYRFXxmHsdBsF8ptbS08CMJeUWQn
	 2dki90aj3eUzK6MORL9C000gHqFuHXuqm/QKVPoeOmP5aR0qsFZIToiUH62SMddTkBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VcffigGUFP6/fenyWneqMMzd8JSdquggP/h2mbKRAGI=;
	b=bXgpxlWVxl+93CcP6mVACAzLb/m06kGl9DG2GQsasJ7Yb8+oa3tlShzYKKL46gIqshSm
	 B1dGqj0RCrxc6YWCAaKqV7IlfMl9DpcGf43vf0EaisKLVkM3eNC1MnMxXgksu+GhaE5P4
	 L0u1kg/GIGxFA5WEBwkI8vx8CF9wuhbThlnUeeJdzLEuGYhT9QtlFmUs6u5aule6sFvWS
	 Yt1nTTeph0loabxRrNMHD+EhpZWcYJjVc1eFknpFQ+Tr64ZbpNBrb27rruUBCmA3J7zTa
	 5pubxCEya4WbZypGpwSNti0R0DQccgVCjVtKCWVtYDWE2A7O47ztqnovoA/oO51FreQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yX6qmXQG;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E713606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:56:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E713606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yX6qmXQG
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso6025762eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:56:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796594211; x=1797199011; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VcffigGUFP6/fenyWneqMMzd8JSdquggP/h2mbKRAGI=;
        b=yX6qmXQGavPoLKiDRhzg8Hp4aNJUC5ojfXOwB4h1/YS1+naPPt2EeRrNWRH9kIW2E0
         tmEc4+oXF0L62Ebd8EypWxv7zv1qFjYSyQlbRCU3HI+SAOFS7Y/yFfU62QmhuYep8wN1
         2Jzlk6D2syMaDhQU8vYV6xHED5zIs3sGKKBndvrICu5pEDln+80oOZ0/bYuILEr1RQvD
         DNDXC+i6I56ag4aeSSVdV4/LW8/RXeWtWLzTmXgZZS+DR3PjW5AGg4u97YDULclwlsrv
         b0to9m8iRTyIQIkW/VPLphbGkzrZ8K07g1cDDiMkozgVZNWgcC18VmmEEEO2Dj4WpPfQ
         eBNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796594211; x=1797199011;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VcffigGUFP6/fenyWneqMMzd8JSdquggP/h2mbKRAGI=;
        b=ieUGz2aoo/YogYzU+VqkaJylSyav40NN2I26I70Nf7hIFU4u9eCu7bf6V9KMiBWGLr
         6z288smeRIwTJ6cqcgIa125sZ3P1Nl6utLP7ErPo901r1XcuL93UVQMoQboLG359wD12
         BMRX+2JKrYAof93GTXwI4V7FwMxSUrwWhjGSaaxBwO9FQ/QcU2p8o1ShulrBWbjS1PcK
         wepLPGie+yTseffjZsObdGZOfNWMi6w7ObKUmVpFDdF47rZ938e1ralmmq8tlZvgpzVd
         0M+84qG9oCLBI5owATFT1q9HvW5olqqTY1VlyM1h7udJYYfItUrMFAbrZ9d9Tz4GiUJs
         Xklg==
X-Forwarded-Encrypted: i=1; AL+hErHBX66nHYRt1hmve7jhxQxLaUwiEcQv3yj5nWZumS47YpMHPMDLfdz/uq1FvFN6UUUf2ccPdT5borARKfE=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7k0+1lm3j4WrK8fLErgDdn+tIRZ13JfXZPiGOGgVT4cUvSXYl
	jMm7IzRQYHl0AIpV7rJTrrLS+DEdmaO/HtX+j5Fn/gIqwMlc5M2fXBbDf/Yd0kt4
X-Gm-Gg: AZFdTZfBN4rFSAiNya0hvIO7J/ATIfJT8afP3auzT7A20fxZg39jonLekP6upW9NIfB
	mVY0TMJyG0XkApfJkUM937rgp71qHw99uEF+uhQSofjBna2IVAGjXuQr7kevvTNjBv1bk3nP9BK
	5YgJAYfpAsxrDK6mNcRJzYAOFgJ/FTZXU9Osk8VI5vYxD1Uiyedje+0e90ejJCAH8rxLQwCKAph
	3EdR8UdeUlWX8EfbiSyN0BEqiCT4ILu+u49TtCMi0ToxxJ0solVSjGW2fZKmEm4Oup6e20e2DSr
	eZE07WzBCGZu88rIslCDw4MWhr2Ryf9NrENV+maBSif2xTn+EvRXC2JbibLH7o7AkTjMDQgMPo6
	9KT53b8mcqKfEXOapJwQR1W47Lr2E2cJWkUspQy6slRsnNCuDflnzlyHnZl/ck3bsnjMiTmiNyL
	/EzPYxH0NMUpuMgf4cGvQ8m9t4EjAUCDRb/ghJCgWowEiSK0kbyLYE0S2AsojOLT0on/KIs/lF2
	5CpHSMEaOprfFAnyXJyXopHBbcBV0TkEu0gRoRhKNLW4b6iQPbbv9AV6j4Obozd1/9TmKky8VZ0
	gTK/pOli/o71FV8pmSp8KFprGQW+4PX4RKBkEQ==
X-Received: by 2002:a05:7301:4307:b0:386:da66:671f with SMTP id 5a478bee46e88-38752153c05mr8582579eec.28.1796594211195;
        Sun, 06 Dec 2026 13:56:51 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm35642045eec.13.2026.12.06.13.56.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:56:50 -0800 (PST)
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
Subject: [PATCH v8 0/2] drm/nouveau/dispnv50: read back inherited firmware head mode timings
Date: Sun,  6 Dec 2026 18:56:43 -0300
Message-ID: <20261206215645.7569-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206205322.6106-1-muniquefeitoz4@gmail.com>
References: <20261206205322.6106-1-muniquefeitoz4@gmail.com>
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

Changes in v8:
- Split lightweight nvkm_head_func.timing() callbacks so vblank scanoutpos avoids extra BAR0 reads and 64-bit divisions in hardirq.
- Read pre-GF119 sync polarities from DAC/SOR/PIOR state and expose them via nvif_outp_inherit().
- Peek output inheritance before acquiring the IOR and roll back mode_blob on acquire failure.
- Preserve cloned head encoder/connector masks using |=.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 240 ++++++++++++++++--
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  18 ++
 drivers/gpu/drm/nouveau/include/nvif/if0012.h |   4 +
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  22 ++
 drivers/gpu/drm/nouveau/include/nvif/outp.h   |  19 +-
 drivers/gpu/drm/nouveau/nvif/head.c           |  29 +++
 drivers/gpu/drm/nouveau/nvif/outp.c           |  36 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/g94.c    |   3 +
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  78 +++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  71 +++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  69 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  35 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/ior.h    |   3 +
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  43 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/tu102.c  |   1 +
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  35 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uoutp.c  |  13 +-
 21 files changed, 662 insertions(+), 94 deletions(-)

-- 
2.56.1

