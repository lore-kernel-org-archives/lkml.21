Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797448287;
	b=soVklaFFR5cqVaS0kjABv+JtNZ2oBG0RRbXf2PCAmUtkpQyV0oqNo5UBBV0xsWQAaSXq
	 C1pEk82s9fkboqzUbKJ201MAerLT72sff6Wa2lNcFhVKcFlIriNu3c/P8QoWj4rIs1Gwv
	 1Ej6+tVYmI8mifomhULi5wdy1FhAcl9WSR+iiw3AfcNnd81Imvkq7oxl0aF1zdUyRUtD1
	 rqknM6p+CxjIWa0H2LVMnu8nIDnD8tB/FpiVD0sJFfYis3f5dsn2dRQSXRy0i6K2g67sb
	 s25lk7prigGct08luFsZYYrBvz/hJ89xzbBSC2mvoKVHWhO12v7aYq1nsUJhCLJ7ZOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797448287;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=WYA3OSJ6YLveMsfrftr6suysjsB+KfLUSRoo6U61yPk=;
	b=zPq/B+8rqX4EP8A5oFTLChhUCf8nlr+JHzybt2/6ay/29/wV/cTcMeJFuEN+uJLrxY2T
	 dxyS9CdCFY2YfNiAuPWBZVkJixR4P4yJJaDXyKnR04pP73bw8v159KONiWyhOMNrngwT1
	 1z0f3lvK/hSyYODUz6jsuk/ae6ipUPEkpIUlWlUjCtdkntehnHf8Xa3muI6dcThnZXnUI
	 yIPgfMkWjpQvuX05yGT5Zc5Z/3O3gIigBCf4sCbdzBPjAUHToUK67Jb9J6H9vU3beIdj3
	 scI2vUQIPVvykPrDMHalhHSPM2XDqh+fwYYcBowJ7xkSMEpfD/qqkdGPIsUg8Qy9Mdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KaMuz2qV;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A00606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:11:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1A00606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KaMuz2qV
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f037bc348dso17309705ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:11:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797448285; x=1798053085; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WYA3OSJ6YLveMsfrftr6suysjsB+KfLUSRoo6U61yPk=;
        b=KaMuz2qV2tGLiZz8eHcH4v4uwmE0b2/KmHtnsc5cvQC8MdLOTHZuL6Iqx8X+Xp3K4E
         vx1mTilrgqJ/kopvhx+qNPhhEtEZodjAbrA5xEV3FeWgrGbgDY50j3xzLsGqQUfe8/+b
         eFJUx2axHP0Ju9M92JjD4M3jJdDoqdYHo2bE4Us/68J5BW0FSfc60VtLEXPRuwiWjYEd
         GothAYa4vjokJQtFqLv9Y6QyoSgDAQmn7LFaSNvMHChE9wUINriPA6stareQqPi54B/l
         e6OeUbBfg49j2QI878qGM/DqozXeH3h1PADj1KQtJ2P/RXLi+7Gc8F9zROwDAdzNOc1Y
         8pEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797448285; x=1798053085;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WYA3OSJ6YLveMsfrftr6suysjsB+KfLUSRoo6U61yPk=;
        b=CM6ZMG2vefLcAJG95xdD9v8iStnsoxImp0czCS8ZYK/+JczX9ihwLoo6hZRB5448WM
         EvFXTDBKk5r8Ke/CAnutex6eBRc8DTtWHwFNhOIJiFmRp+LatmTuD8RFPtlSyHlW3xMN
         YFGPe5axTHlPTmk979o5qx+KyYmiR03XHC8pWIhmTBSLvhCfJtSZ6M/VdSOpWFcRQ825
         gHvUvtKLgE28LcwbT2CtzYKfaGYNJ2qEyGbQSgtxrc+ySPUwk+9Bbd2F8Prdz4nBJpo/
         PEOQnQPuMTC/ZXzLmLN2+YgRcraiT1bC+xoE13jALVDUrDk0JI4nsRY627MLCzzRy46w
         pSjg==
X-Forwarded-Encrypted: i=1; AL+hErFfhIGiS6sL0G44kFRsZSQaHXQ8XGvMDVt7C30aIVjHTChfu4PI2HNEuWY1vQxw6Hc+qN8olQT5WgqUjYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1BVdCWqHEj9LXhE0r0kcNFy2Cv35Cy8pjP4deRbj1cIlDoRfb
	Sh3K2bFVX0UGCkAyMrB2mgHU7OIe6lp6Kab3PvQCtBpdglsFye1tER4=
X-Gm-Gg: AZFdTZequ9CKrOAX+nJbnusBQ861+8w9C8Wjan7FxHvWXagwPphE5LgEoU7kQUhpYpk
	w+LXaX3xYFAjn3k82tubE37FbX9sdGqI9bsXrqMhoOu6Bwk9j4AXTVzQkK4rKHgdS0eIP/AMoEC
	6iWeJ8NRi3qwc3g44LDYWWryPlA1mESnvEHTtAAM+R3viGtkFkPe52go7WuUgkPOebGZRSVAV2l
	4/ADmHMlAvZTrvk8NlS6dnrRAIlXA4UBD7cUIriSYABa43tVsYdd2WvpvJ0dQxZaRL4zdTFys2V
	Xx8sq8l74RVtVK0UMrFqdspqiZy9cCtMlMo9jju7+lKpXXvmE+P7w27uUl2lXXApakug2wmZIVg
	DFf73fySxwD9lZbNyoy3O84X3mx6uNDYaLF3odsFCLHFw7YioTxmdBeict+WpXpClb5PLipSqId
	ebR2+anlMvEeyfc8FlmbrgvzAKi3MWoim8mca/a7eS3KzWAHMwmuJXxLpteXBR3y/4w7MPXy5UY
	Psb0JHRXNOg7Y0J8tZFhW7epzhZ68YrqeUWY7t+6B6mtx5oUozDPQ2ZDEhVbYA7jI3eq/Ol1AAn
	TVkQIhTdFKoSSEzHTzJq78UAwhoSYHU7tBziJixHgJ/g7Qpgo5R30EinsvcEKaRfP4sxuksS4DQ
	rnknQUiPK7LmzwQQWWmKV53bXK2Vf/nSY2R4=
X-Received: by 2002:a17:902:f645:b0:2ed:edf:4e7b with SMTP id d9443c01a7336-2f51ff8d21fmr36677525ad.38.1797448285063;
        Wed, 16 Dec 2026 11:11:25 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm55784375ad.9.2026.12.16.11.11.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 11:11:24 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/exynos: g2d: fix GEM object leak on repeated buffer register
Date: Thu, 17 Dec 2026 03:11:17 +0800
Message-ID: <rc-300c-20261202-vc-245-ee4c8ef8d715@gmail.com>
X-Mailer: git-send-email 2.50.1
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

g2d_check_reg_offset() lets a cmdlist set the same buffer register,
e.g. G2D_PAT_BASE_ADDR, more than once. g2d_map_cmdlist_gem() takes a
GEM reference for each entry but stores it in buf_info->obj[reg_type],
so each repeat overwrites the reference stored before it, and
g2d_unmap_cmdlist_gem() puts only the one stored last. The overwritten
objects keep their reference and are never freed, even after their
handles and the DRM file are closed. Any user who can open the render
node can repeat this with DRM_IOCTL_EXYNOS_G2D_SET_CMDLIST and leak GEM
buffers without bound. The Sashiko AI review bot reported this leak in
July 2026, in reply to Pengpeng Hou's patch that bounds cmd_buf_nr by
MAX_REG_TYPE_NR; that bound alone still accepts repeated entries.

Reject a buffer register that is already set in the same cmdlist,
before any reference is taken. The kernel appends the only
G2D_BITBLT_START after all buffer entries, so a repeated buffer
register has no use. This also limits the buffer entries to
MAX_REG_TYPE_NR, which keeps buf_info->reg_types[] in bounds.

Fixes: 9963cb6ef9e6 ("drm/exynos: Deal with g2d buffer info more efficiently")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20260722040832.80135-1-pengpeng@iscas.ac.cn/
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_DRM=y CONFIG_DRM_EXYNOS=y CONFIG_DRM_EXYNOS_G2D=y (object only, no new warnings).
Not runtime-tested.
Trigger: any process that can open the Exynos DRM render node (kernel built with CONFIG_DRM_EXYNOS_G2D=y, on a board whose G2D is bound, e.g. Exynos4412) calls DRM_IOCTL_EXYNOS_G2D_SET_CMDLIST with the same buffer register twice, e.g. two G2D_PAT_BASE_ADDR entries.
Found by our LLM-integrated static analysis tool under development.

 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a41342a..df7081597260 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1026,6 +1026,7 @@ static int g2d_check_reg_offset(struct g2d_data *g2d,
 				int nr, bool for_addr)
 {
 	struct g2d_cmdlist *cmdlist = node->cmdlist;
+	unsigned long buf_mask = 0;
 	int reg_offset;
 	int index;
 	int i;
@@ -1056,6 +1057,11 @@ static int g2d_check_reg_offset(struct g2d_data *g2d,
 
 			reg_type = g2d_get_reg_type(g2d, reg_offset);
 
+			/* each buffer register can be set only once */
+			if (buf_mask & BIT(reg_type))
+				goto err;
+			buf_mask |= BIT(reg_type);
+
 			/* check userptr buffer type. */
 			if ((cmdlist->data[index] & ~0x7fffffff) >> 31) {
 				buf_info->types[reg_type] = BUF_TYPE_USERPTR;

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
