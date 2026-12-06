Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588105;
	b=RMUyNlCDB2Pk/fEWoPi/6Z2rFo8VtbpeTTtutpdQVeLKv/7HxCO8WyE0NPHdXSVuRiWU
	 f/oLb0BFrdeu5D3wx4U76nHXD6Q+DTnxM+4LYErDKfKJRPtoc7DGa1n57zyp6KFUjVdrU
	 NnheAQ0yd51XeyRLlY2W++ZzUOQOlGpw2HDkeBxsEiYJL0noJ65xJqiok259yOBDitXT7
	 vE2gRS1SaeKMJMiK1v3H1Edak6K0bnFuKL/2W00h4OGPiiCwZyasRNcyBMICC651aSbHn
	 sEjdnN3nV28qhVJbEpRhSuYJ82spjHjv90c/x6NN6JteQCrGNHAp8A2Kgm6XXXE3J2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=M6IS1OkHggk5ErkYI8jXSClsU9S/OU95n7HpucUgVCo=;
	b=MRuS1zn7VNxPHQ2MsXPQQIFcxUotS47NO9BwDn18NhUmM8hfPQV6G/F/gff2tKiASjyL
	 5qRQmfnHa5fVROAMT6uscRv8SUs4F6ArKu/osWKslrWob/913hwoF3i6tZYOLn6rbj8t5
	 YUc95JUvgIClrCpuoQGc242hscNigprUNgoQ60+1NQEc9Z6SbYzciwlREGIhzFHl+cANF
	 dkJp61FQvtkAEOCGWYEBLW8Xma5pUl8tsJbKAUKIkq2ewIXy3he1EpEtOZcVvduiHhQIR
	 +H2rgJihyA0weQcX3URjcAB1/hui82wdkqq+VqOgfd7pCI2Lw+aGbPHbA3gx/fxWciw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQGSHZCx;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DA1C606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 20:15:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DA1C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PQGSHZCx
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-3282db206d3so2391539eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:15:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796588104; x=1797192904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=M6IS1OkHggk5ErkYI8jXSClsU9S/OU95n7HpucUgVCo=;
        b=PQGSHZCx2CXGq9e/sEMRhabqNgoVJ3WIO47CSRRDQn51owuk5ljQ8RGAEyNi+lagSj
         A3PSYUp5E9da7eJP2EUNGFmSoWuPWv4jQ4UQFJnv2lVNCHy/9N5VfrB06x5UYiHxf9wv
         0wdXMcmr5Pl31i7Lk5UzAiBHwNE6T04haqrvZP54BHo2NpA/DKgabnOHGQbZh6mwpc02
         8bZD/wonaHEUl7g/WMJzmNjKpU+zw0GMVZcj8KgzundtZNg7m5Fhs4RlNl/YjRnSd7X6
         27gN25+g2mmZOJTS7dFqhM9fNY04sInPQn7yUuPbmXVf09UXiF1UyQjK7fbajhsUKfDu
         rTRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588104; x=1797192904;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M6IS1OkHggk5ErkYI8jXSClsU9S/OU95n7HpucUgVCo=;
        b=qnp4QPFSrAKTrdjHnDnFg3gilPLkEFy0EfN0K/hbAClBZyHiaYrP2xk0I7BUhYmZEL
         BdECDdw444a/1VBUpotd4Ay3bjYb6K7n+euZJ69ncxw7KpKpl/q6S/u//Z+EpSUUmjpB
         iy/LStmp9fzIVUV2q7qXhU6gCf9lomuCcxEyR6qrvwZDCc7YVhEHpPYRqAwknCY4sYA3
         ctM2DTioO3nsrMHZYlUCj7EHrihEgcN5vwop1GOiwRwHWA+Mb3cw3LYCXADGLbh1rkcB
         G+B2I9VOPXDDVqQo87ivJpxEMtSSLrSjU8+xspHY8veI2HmXxW3rm1M9a/QJmFR4VzR7
         mLyg==
X-Forwarded-Encrypted: i=1; AL+hErGImlyL4Zo23gsfm+2dZNpPu4POKIvNv8qWtuzh0K6KyZO3XXTnRfYRZDUgLxV2jcs28r+k8mZx1p0jV94=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcNVV/iAp8cXmg05xELW3f0YuEVLtLZtaRhsxqhjYZ3MyTM/CS
	K48VYZuhfQ2IBjoQl0Gg6AyQEasUbHbWO2y4XRc6SGJfulnzyrEJ1531
X-Gm-Gg: AZFdTZe+ck0/cuVOwHtmg9XC6GIO1e5y84sK04RZg2k3OSoQjF9F8Vjz5Zn1zHpEtcd
	SkczeMbMUmD/mcgPn41naCT0QhDUahYUwxlOzsdLsnEbfz2oB6O+kLgJS/R6ArxeAs+s4pJXhzy
	RsRNdL805CP1xU4eSVMmWpB9U4vS56zjpKXo5HESiejAVW89XRxeuHgW5JSAMTdJHhY1LUziyrE
	TkApmIG90EW9/Fkqw/3T1cq8cKEx26JsPt8BqjcghCSoZr4BaFzKrTd31lbQmAdYF+MXsbqITbc
	myJChJBrxBAPjZeGDJVb6TAp8JVPVn7d3rAL2mqX6N8tjail3Kxfs/JzTcGUvCvLeh7ZR88k/0X
	KnVsqe7FR2O5oNTANhnbuXPpCe5PJXMTKeiESTRHmrlwWe1m2OwkSXA5JH/pTiTkFNyyb9AyBqb
	3EABRNIthOk2Qww2KhoC+Fj3Xp57rQtFTmJF2wxC70u6qMC/YHFqdDLrPI3OpM1bhtwyKqmkik9
	D7prEn1dyT8EHrx++rw3IxKF34qMkTL4AAJOx0wjrkUbt47HRdGh3/kk/J7TTc/uO8hmnvx/BkJ
	BYpRmNEQXwC//CxXN76ijEzmADU0uE0grl9TiMJOVknNju+Yo/jXauH4CbM=
X-Received: by 2002:a05:7300:188b:b0:387:2030:3894 with SMTP id 5a478bee46e88-38752198ff5mr12962933eec.35.1796588104163;
        Sun, 06 Dec 2026 12:15:04 -0800 (PST)
Received: from archlinux ([2804:3bf0:fe29:9971:51dd:8f81:692c:925a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm37576780eec.19.2026.12.06.12.15.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 12:15:03 -0800 (PST)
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
Subject: [PATCH v6 0/2] drm/nouveau/dispnv50: read back inherited firmware head mode timings
Date: Sun,  6 Dec 2026 17:14:55 -0300
Message-ID: <20261206201457.19052-1-muniquefeitoz4@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261206180008.3847-1-muniquefeitoz4@gmail.com>
References: <20261206180008.3847-1-muniquefeitoz4@gmail.com>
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

Changes in v6:
- Apply ADJ1000DIV1001 only to custom pixel clocks before nvkm_head_clk_hz().
- Decode all valid PIXEL_DEPTH encodings and track depth_valid/sync_valid in nvif_head_state so PIXEL_DEPTH_DEFAULT and pre-GF119 sync polarity are not misclassified.
- Iterate core->disp->disp->head_mask in corec37d_init()/corec57d_init() instead of hardcoding 4 heads.
- Drop nvif_outp_release() on readback error to avoid disrupting other live ORs or GSP-RM DP state.

Munique Feitoza (2):
  drm/nouveau/nvif: add NVIF_HEAD_V0_STATE method for head timing
    readback
  drm/nouveau/dispnv50: read back hardware mode timings on probe

 drivers/gpu/drm/nouveau/dispnv50/corec37d.c   |  16 +-
 drivers/gpu/drm/nouveau/dispnv50/corec57d.c   |  17 ++-
 drivers/gpu/drm/nouveau/dispnv50/disp.c       | 142 +++++++++++++++++-
 drivers/gpu/drm/nouveau/dispnv50/head.c       |   2 +-
 drivers/gpu/drm/nouveau/dispnv50/head.h       |   2 +
 drivers/gpu/drm/nouveau/include/nvif/head.h   |  18 +++
 drivers/gpu/drm/nouveau/include/nvif/if0013.h |  22 +++
 drivers/gpu/drm/nouveau/nvif/head.c           |  29 ++++
 .../gpu/drm/nouveau/nvkm/engine/disp/gb202.c  |  40 +++--
 .../gpu/drm/nouveau/nvkm/engine/disp/gf119.c  |  48 +++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/gv100.c  |  35 ++++-
 .../gpu/drm/nouveau/nvkm/engine/disp/head.h   |  33 +++-
 .../gpu/drm/nouveau/nvkm/engine/disp/nv50.c   |  17 ++-
 .../gpu/drm/nouveau/nvkm/engine/disp/uhead.c  |  30 ++++
 14 files changed, 416 insertions(+), 35 deletions(-)

-- 
2.56.1

