Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575341;
	b=XjaN5ZRZee51VpftdaTq8gjRnWax7/XXNbjg3SmhCxeeHRravzv7L/JBrrcgU0WuAzv2
	 B40+UXnobZ1/wAX7ZSde2c3NSPUNdLzW5UGIICX9LMQA7VA9K1+OGgpC/gmPtQ+AX7g7L
	 i/RmGVERBEVRHnbtAJCRuDOS55qWSVIehxmUCER92jCiEyTdyx/UENZNTsZsZt4PTHKUC
	 DvqQDLwOZ5ddDmvvs4XEtF2/A5PDliYwvxWfdzqx71yf+j0uftVH29i2vzpV7EGqjaAA7
	 zyFu0uUzAPlc88705m9VTofHdD1TbzWyB6uKGwAE9h+cdmXvTpZYUDNbLfEk8UolQKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jyScFJJ6B7hmENjphWDbhcDvooz1GD5CcA6dQ0iDWlQ=;
	b=as3oNfZs+QUTYPRtqcYJ1ZgMiMF/BHN2WFijmfMsyF0AEHJURCLdNwbN3FbHOaJrUi13
	 0XiIZ3JOV70PqZobnC8UTnys3Qv5eMZDFCRn8Wh0/KK4UWCeZriwVnoYQLcssWSGdPHBU
	 m+mWamtHnZypmdAbLqQH/mu3IvNcaqPPYMyULEQf2obvzy/IoBMfONOvdAeA+96Z3rBbg
	 NeA1E4uEnx/QEwpVSvSx2l4fCXwrFfjryvUg+mxmAbiakhb8oxHyWdf9mLzJjcYsplJtq
	 SvegiBffhulRC+0GvM55aNgrLBkZIeqmFdXgDvPsiEyuHlq6NvzDO4vL6Aon4OK6KRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkWFlUdg;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B965606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:42:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B965606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EkWFlUdg
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386ab9ab619so4148899eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:42:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575340; x=1797180140; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jyScFJJ6B7hmENjphWDbhcDvooz1GD5CcA6dQ0iDWlQ=;
        b=EkWFlUdglIg2tZDI4CsAJoVWMcAH9iYAcI8D1zk1xVYK9P6ld4wdeqmV9Jto1OXzqF
         uN6Y6/3rL5+wY8VcluLY3VrqH/hs9l5zJYR9e08dItFzTv25Dln16xbrNwTYaNkmlPfC
         aaPpb3XT3LCRpVeJ7eXhI3DMW7Bwko52+omwAJy+H9GjMKGTpfEVh9ZU7E6cdMQ6pLgq
         w4T5Ww30aaPgQC4UMsmL7kSEqjcEoaFpUuTrkljvNxiLT4FIYfMAllxGOLOsmRPrzFrF
         LfbjGVS8LgiXDAKq4VKlwYBp0OIF8nqrZO2COOnQ65OmAxT6fGJohXv7yeYgncbuXwbA
         uWUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575340; x=1797180140;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jyScFJJ6B7hmENjphWDbhcDvooz1GD5CcA6dQ0iDWlQ=;
        b=sUtNSCiLADCnP8ZoOgyXID3b2Sa30b0yx7C6DMzIfBjkzWyl+HnUD2y5HquzqRlmDX
         o9vsqGk82MnISybQ16i69lQUmeqVbljG5v/OkAleyiomxsXsx0vCgWppuKwFtAi8ZNdg
         c9fTbBh1JWKGDQ/D465yzCDHQSitaGhzDey5CoYvEZrDVgoX42KSeoySLi5vXhTQFfrp
         ZKNnHLA7TuqYOQ6IREV8IV9Zxlcw8E+uwrhv/aFvnVXPa5siATLfZv9qXE7N3mNcRbSs
         rWfjddUuwcWB578eDaJ8HtPbo6gfNUfLnDg0ZpkEDgtWSKZYmunBu9DtTkiJPxcBo904
         UtlQ==
X-Forwarded-Encrypted: i=1; AL+hErHvCSAGLalx9q6vc3nLZ9vjZty8PvSPxvjMtMnYEisnSp1S/+vKOu3ewyd/aRYFk1i6iABvSo1bRRmo9dg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGIEewl0qzIhtpIvveVWQ9vzZE2aNX0pt+DKpYpWeLnIKlUKYM3
	tBwotpNGrdvzplGwdJUoKVGxrsANztRpu3xspcg6p2Rox1pwgf9qX4tZ
X-Gm-Gg: AZFdTZekUEWBy5V9yDhn9TcmWSaXRqvN9C+sS7dpQQfitjSW6o50iPbNjbMNUgAriRg
	WrfOv0tW4qUTdOXzx20EHFKtuJyIDtFfiljxax7fpQVZPCvs3FJiOEGH2rE0nh+L4RXvc+Wwo44
	5D+1sOfC2GeDNJeTQCU4HH4PDi2c5/cI7RB/XyFQsSAXMVKnAMGVXOL1K6KLvlw0Mr6TOWT+/GI
	vNf6cWGGWTYDCmt3nGdNVzXQGgAdgoXudUiqjtiLzMC3EvgHKqTCA5xPuQY7e3Ipo4P03oprhnb
	Br+/48isNU6wp/PgeQ1Y2c24SUeGY5gBTT+Y2VNKqe+d+HWLcRFB6HPGFMiHMd/uKP1clwoziK7
	OVmHy8lWJyHih1RuGfl50PtGE73ZlfSyXgHS2ST8ylcqffzY9N5MFFHXxdjvfeOUsn7A47uAlJv
	mxfY74ociSwN6XotTrNoyv0uAKczhkYEUTorZdzrNhFI1gcuOjuPY1+j0rvkEMDdqmABBW5/dDw
	lEiXXlthqEsiNMqP+C2rIkhUkibHshUFTJDvTmWEWGLwbYJyPwxxTCrmU6dAgI3puUuJSC4qCud
	XnsOZU1sRIp/445VJgoDl+CnvBEdDU77hJCTBA==
X-Received: by 2002:a05:693c:83da:20b0:385:cbc5:7eeb with SMTP id 5a478bee46e88-387520dc6a0mr7719806eec.15.1796575339429;
        Sun, 06 Dec 2026 08:42:19 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387522491dasm34069654eec.28.2026.12.06.08.42.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:42:19 -0800 (PST)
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
	kunit-dev@googlegroups.com,
	linux-kernel@vger.kernel.org,
	Munique Feitoza <muniquefeitoz4@gmail.com>
Subject: [PATCH v4 0/2] drm/nouveau: add initial KUnit test suite
Date: Sun,  6 Dec 2026 13:42:03 -0300
Message-ID: <20261206164205.172896-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206162110.136454-1-muniquefeitoz4@gmail.com>
References: <20261206162110.136454-1-muniquefeitoz4@gmail.com>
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

Changes in v4:
- Prefix test modules as nouveau_*_kunit and use underscores in KUnit suite names per Documentation/dev-tools/kunit/style.rst.

Munique Feitoza (2):
  drm/nouveau: add KUnit tests for dispnv50 head helpers
  drm/nouveau: add KUnit tests for gt215_pll_calc()

 drivers/gpu/drm/nouveau/Kbuild                |   1 +
 drivers/gpu/drm/nouveau/Kconfig               |  11 +
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   7 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |  10 +
 .../drm/nouveau/nvkm/subdev/clk/pllgt215.c    |   2 +
 drivers/gpu/drm/nouveau/tests/Makefile        |  12 +
 .../gpu/drm/nouveau/tests/nv50_head_test.c    | 260 ++++++++++++++++++
 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c | 124 +++++++++
 8 files changed, 425 insertions(+), 2 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/tests/Makefile
 create mode 100644 drivers/gpu/drm/nouveau/tests/nv50_head_test.c
 create mode 100644 drivers/gpu/drm/nouveau/tests/nvkm_pll_test.c

-- 
2.56.1

