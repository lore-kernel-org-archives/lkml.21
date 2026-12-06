Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575286;
	b=x4wBqmb3pcoDQPfNgPLgvWErVIu+Du6ykS2d5k0k8Smw13k/KIpDQvD/UqayHdYxqD8P
	 5tJ9VWoo9zzAvqQH+GF1yH/B7noqr3kHg0M2CX6dH+wQu+JfupHf40g6uC5L3lWrnyE5K
	 A9FUCxr0txoVAW5Mh7iUP2cQWHXkBQRU+vXF0qnU8pFlOlsWkOwGIMtNy8YyWSnEK0Q7/
	 UEs/kV2vLAm3NnA6VHMVDmKg95TBbhW5O8hkHHmo8Uasde/YfHwt1vqFnd9D5k+qDbgJn
	 4VManvvm2+ZI8Cqd77sEuvNLWnx+rBI3SPLRTio7JnG2oL7rKPeEPzHVRIxHFwaDlgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575286;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UHUU0a/RoHbeew1V8qb6ujCyds9Pr/7u60hF2ezgH/M=;
	b=VpgbYyfyyi7e2FJ26V07ffn8fseCtzgLKmeCBiNcwTxwSmremc6j4QbNPPvsacfmCs7r
	 +wY61ch37V9PqhV3KTwrrP4Z+vOBIwivt6k4hUaGGrkxmV0Dd0bsZsg2of/pXSx42WVA4
	 sQrMISMw2QAdUW0xesZbvTPxwzZDoExsPFIzXEPH/xJ8bS7eW7/sFUXRPsFXElnUDCVq2
	 ZSuk0Zsf8kvUhR95VpaAfMTobfsLM7OgiHCE1cOci3c2+xr3gZeMRUTIsczcEOe47CR/V
	 n7xdDxlNspZokTfJjlJpKAModfDZbhkkxOakHJWapdlv/+a96RJCRFNK9brmlV1WZmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGnIzMx5;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49F34606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:41:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49F34606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGnIzMx5
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-170135e43c7so6577029c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796575285; x=1797180085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UHUU0a/RoHbeew1V8qb6ujCyds9Pr/7u60hF2ezgH/M=;
        b=fGnIzMx5lI5PScfqVJPDWWPNSrhFrLr0R52xfYOAv7mhh9iryXFIadmwiodYcsfuGt
         E0akl0g/9XTve7YOFw0yRsVhqQyw3DRbAe4b7FFekd4/DHViAGfo5t+AvEfltfDoEsfO
         xrmMspRy/ipL9ogaPj0PBJRGW4hTTdxc6qD8ime+b3eoeEdSwoIoVf+0bntwOLKHzI4F
         D7J44bt9pdufzlBlNNvFwlgEZbucb+XbCFkvkj/0WNIMBrgCd9E491ZzTAqaMmCpksQF
         vDYRfw1vtDT5xsG4OjIttY30wiKsVz8o9mcW3jYUIh+Gt+rYMUJaeUxpAhtF60Xp2qif
         qzsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575285; x=1797180085;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UHUU0a/RoHbeew1V8qb6ujCyds9Pr/7u60hF2ezgH/M=;
        b=swrzXaAAsgH8MAdE16o5WdfnryPzgCmlznQuKFWpEeGadoH4yjzgvHTjZ9lTPuzNEK
         dfyL/Z63sOwSxYPT4gV8jLeyqGlZJgVAHVU59VWlrG78xDkZ/yjW+QunKLiUXxXrdxsT
         yNPV2hjICeytWFt0MZo4tCBBwU9/i4PwianbvkGrrgU+glGHOPVTl7lxA0Rq+gZ1e/xo
         F9kVxZxyugi/Ins/MuZ7yPk2hDaDPCp0YRASUdncOjv5B5GhpBFmxn7i7CyCR+jK8SmM
         A6m/r4wWOBxmP/Gy8o5YRnXovEWgbsTuxaC42WgW7R1LlTlDrR1EL4U8vIzu0b8PUXGn
         UaQg==
X-Forwarded-Encrypted: i=1; AL+hErEFK7EJmYdHxBSsZcjGg/tJp0J7zR8AoR/U0jq7eQ1rq/NkBJ4VdOCmzDfj/qsaOSDYUqaiVQrEVYzLu54=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/zqbPA9db5CH21/kUl7/+YKWn/n8tfWXiGSrp5AgEkliFB5vz
	P7wfaFAC74ho3tM3GNxESnLVOaGWEZ0EfEd12z3IIhJTarYSy9Hj4rMn
X-Gm-Gg: AZFdTZejFlojuGCREMp82s4MRmkQq1Td+E06GT+GGf0w+xmYNzJSIn8HV90om2L8CC3
	hs0C1i8KrgBDggF3wbV6HY+q59rgZ6+qDXAv0jI1n2mIZB22fXGn/Sj23G3gqTui4Rc8b++TFl6
	ZBmjc1f6jAC4gMgBGwL1BE8Uz6ZXLEP+g/1kWR4qbLE2lyNYqtShyAceJPieQlXia9bWm20sevJ
	nu0u7XaNkKyTUZWmfNcU1PuF6Tge5eNtEoGkdSLqltdg17EQ04JdExSJusjzKXwawXcO6wL13/V
	LGt7r6+yarSVnoUuXOBZ9lKlGJ84WB59ONYMr7UJkG7RZncNkkNO9jmVAlYakBIUG0tDdWD0XzK
	3h7Q8jjRU4omdY8i0FplM4nmI1fMybe7cBwGkp4UABkE73Tc4P0xLnz4+bZ0Ni3thNvkjmGJm8t
	uytOeaF/FF97UOJZGIH18byt28qKo+qzZoPR8lhTnAAMBFb4Px1CAGwD6wTYitVXIAfh7mi7Rxp
	FU8TiowGR/2EQtpKovtL5EZCnhzUcHSNHSAeP0QthV+jdidcdyMuxweYyKrMDGTCdIZ6glr3Eu8
	HAIScS/cR8MvCct8X1axuBL3tEHLTB+4xQvTaQ==
X-Received: by 2002:a05:701b:4306:10b0:1b5:39a3:75e5 with SMTP id a92af1059eb24-1b5d7112b9fmr6905783c88.33.1796575285098;
        Sun, 06 Dec 2026 08:41:25 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6451976sm25245799c88.10.2026.12.06.08.41.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:41:24 -0800 (PST)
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
Subject: [PATCH v4 0/2] drm/nouveau/dispnv50: read back inherited firmware head mode timings
Date: Sun,  6 Dec 2026 13:41:14 -0300
Message-ID: <20261206164116.172555-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
References: <20261206160245.108965-1-muniquefeitoz4@gmail.com>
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
- Use div_u64() for head->asy.hz / 1000 divisions in nv50.c (32-bit builds).
- Read 35-bit pixel clock, ADJ1000DIV1001, and interlaced state in gb202/nv50/gf119/gv100_head_state() without in-place RMW races.
- Populate armh->mode, armh->view, and armh->or.bpc on readback, handle interlaced modes, validate timestamping bounds, and abort enabling CRTC if readback fails.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 100 +++++++++++++++++-
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   1 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  14 +++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  18 ++++
 drivers/gpu/drm/nouveau/nvif/head.c           |  25 +++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  16 +--
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  11 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  11 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |   3 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  27 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  26 +++++
 12 files changed, 233 insertions(+), 21 deletions(-)

-- 
2.56.1

