Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796590409;
	b=kRJZxIDLtFutbmU1GpVcm0WUa3M7+Xr4sOj7e1u28NC1Hgciey4SqX8A1hNdN9P2Ic3S
	 z3Zucl9fJhrqvNDpy81k9VinoVFYlXTT+OTAtL4gCW4jP1L+x9MCXJO0840guZIz+fV+/
	 gcKm0Xd6gNh+BGYplrZVyn3jvsOoXXTqA4cLYV9wlupiQwyPQtavw4yay45YoLMInRQIL
	 knSdgMBh6Wsm1ZZQluapgB60I7fDdPduarI+TmBsWHRzz0ExZ4MtMYGS9DjNDHbVPIJPb
	 eS4aGsFcxK6HASuMPeNeEz68Ou4EXSSDwkPvEtRLtpR5ZQZNEzJVk+gmsxuBtLlJQlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796590409;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=utOPq/oDXAxPnThXNVSZWUP1Fd0b/arecz3lw2d7TH0=;
	b=ddEEM8rQHVZise3SPusoTBfqCqy2ZYThsNT6ZXv4VPa6NCuv8ykB+7BH9QcUj31LyvOP
	 C+L642QYkWMo46ojEAXp13veL6isD43jMF9mBtlg4kikt8oXrG9M6MX3oSwmgyciartRL
	 EdhKlrSUgJFQHsr+ffzw5JFl2dD8UGNl0P+bahJJBsaBSJK/Y+Ao9Ap9efYiukcyyqv9a
	 rKfH7EnuCUPASO38GfJB6T9517R3SFwHP645TZk6a2c66TNFnePS6jwDal8eXVr0qtQSq
	 wF2DU7ByFAvlY5sRCB68xdGISHFNF6lvdTPw/nu8pRSCbe9VORvrmzvsENMD+Hmf7Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMMz+PDG;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0476B606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 20:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0476B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WMMz+PDG
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso5957484eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796590408; x=1797195208; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=utOPq/oDXAxPnThXNVSZWUP1Fd0b/arecz3lw2d7TH0=;
        b=WMMz+PDGbGOLbY8NhkoQmLfc6eZlIExdmvpE2qZcJ+gx04OfYkurQ5dwLsDTLu4YaA
         U2ljAmvbXUaDliKECYyFYBEej3zdyu3P15Pi/BMuOrqOYs6bHOeE4ri5USoQu1uaeQg7
         9w1nRvNPdGnjUHw9bASu+/gLd4qoA3d+cMt3jdF+Lb1ZPD7pUs0uxNaaMjgRJ0u0qo4w
         1cKLZOy0aOOEoOA0KjrcMi6D4FY/tGlcH4wRX/HjOjqmrbMVlEtzvn5fKj0Rm2sjuNw1
         igb2hl54JTRUHYw7+P1Z/IqVJPpTq80TCOh06pWJBpNVjNuJjq/e6MzzWUJP/THLaFQI
         YIPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796590408; x=1797195208;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=utOPq/oDXAxPnThXNVSZWUP1Fd0b/arecz3lw2d7TH0=;
        b=NsPD0dH3r578mFKSC+dVgJ5L36ZOOWMaf6jd0ZXsYhu5DeTSAEmaUjN5UPf2NjTT00
         qjNSYbnaH6adSGH0DtkLmvs19HLzYulGBwuCX/xYi4hbYpApUw7ZUobbRsaeXhYxjucJ
         jA8ZAeixPA1bPUJTwQS4Fv/IQdMp0BaAIZPNHsakGPIlYLKAtILSpwmlIOR6QFdWYMsV
         RyyuZNd+ynOsgOEnU4TP194urx09NXJtwRQymsrXT0ONkYhKPrVoABlQaIWSA5yd8+tv
         4YckyeLvzlXhxLk/IQJt5QRNPGtot1w4O29EQ6hWQSuK/wAg0Rt5ta3ZCnUAh7RrQ6mH
         p9vQ==
X-Forwarded-Encrypted: i=1; AL+hErEG8+pzZplANYt+2CCwHOXBZ4DP6oKooGDKNAEq8MlQll/61cop6oYLVSfRWPlu2X+OZQ7AGfZv6pa0Mu0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGygrYQZrk4WCYEyN7GLXknkCUqBbK0UIoKKqQv0bFDVFUqDYCI
	fX4aHyICdX3zn6jDjFlATbUXWkc2zT1S1rK7SgUOhnNqKtwRF9EcHrHQ
X-Gm-Gg: AZFdTZdv4Ps6Z66dzZEOydpPBNhPJUum+umuC6baw03NdgMapvo4IQeM5FRZR6tEb1v
	RwqxjCdC9ApQyCaf7PlCadTLOw8Ftf4S/IEHv+Vx7sAK5+4EBD77Dj1MWbtIVEOM92b+HC+O9+X
	KdvSdytXqTaaFrEDpkPTfNnhJGo3Bp/pc/HndJLEpD44VHvk13FgkJeYC77j6NOcl45ZVL27oax
	MCAambYIqmtfCjwu8tGvwEocvIopx6LsoNUSuZizLrB9udMcicCorjsuQiL2G3forg3/f6rPR+f
	JSHbSiOa3N6Ow7LFt3IGdDKe5mXjnvTwM6ZiO9AxN76ZfQ1Cocfev5PG6x9caCgwM+TYGj61/4l
	Hj4QBy/BxckByYmF3CVrdDqPFUU2lEiKqvH7yMUgx7T9E1n0cYPTfo/mNpH8SbegLXikCWPdhTL
	gLLaA3gpcCXQ3RJy8jx3zKWJNeAwftqRwqUN0a08n6zy/C6mBr2Ccx/+WmznQig7TsvTBsVRYlw
	gbMoDxn/BBaPsJfGlF9tTTpsCIDOvP38jnpSa6VLZgzcvbtY/bBYlmpCXJGy/SCVjOPREBIYU9v
	N/WJMGeG1J1rI93IBQyki2ApHaYddvNzBD5r/w==
X-Received: by 2002:a05:693c:88c9:20b0:386:a0c0:5e59 with SMTP id 5a478bee46e88-38752127c2dmr9534787eec.20.1796590408005;
        Sun, 06 Dec 2026 12:53:28 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875221a4a3sm33911809eec.24.2026.12.06.12.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:53:27 -0800 (PST)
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
Subject: [PATCH v7 0/2] drm/nouveau/dispnv50: read back inherited firmware head mode timings
Date: Sun,  6 Dec 2026 17:53:20 -0300
Message-ID: <20261206205322.6106-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206201457.19052-1-muniquefeitoz4@gmail.com>
References: <20261206201457.19052-1-muniquefeitoz4@gmail.com>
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

Changes in v7:
- Decode PIXEL_DEPTH encodings above 30 bpp in gv100_head_state() and gb202_head_state().
- Avoid double writes to state->or.depth_valid across gf119/gv100/gb202_head_state().
- Update commit message and comment in nv50_display_read_hw_or_state() regarding error handling and pre-GF119 sync polarity.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 +-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 146 +++++++++++++++++-
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  18 +++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  22 +++
 drivers/gpu/drm/nouveau/nvif/head.c           |  29 ++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  67 ++++++--
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  60 +++++--
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  56 +++++--
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  33 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  17 +-
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  30 ++++
 14 files changed, 468 insertions(+), 47 deletions(-)

-- 
2.56.1

