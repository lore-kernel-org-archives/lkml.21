Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762095;
	b=y8Po3/7TnZ6sMdVn/WpAhFQ6ergjOf9jLjiXz1nLc1SgZ98m4qR3gnXEbmKlb22ZsVpH
	 Hdcj8bmIzxwhUnB/8gN7xJJJ1ZODHqrif6dDpdsoWxFo2hCOZj5NLrNc0dl6xJ+PRjREd
	 FSFYd8vlvdPh+V6O0gSAISLNme6RVzVlFtHgrm/5iwKB6WMReTJ+F0DFpNMMfNEwYwcNO
	 sIuJ12UhLr9+0m3eemQpZ3hkIXVFtdpV6hZRNfkcXtzVnJ4P63ZdQhPKZyVwnzv++zWI6
	 zEEYTFNzKrOZUFHiiQLR8YeD659ZVyhKcuQuhbZwFrjDtW1p4z6BeZP8CssXAzaGNQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762095;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=D38EFguSWB4L7cfm+b27WwR2gDv6reO2lX926jRub0c=;
	b=HGmxgKxbkMpl09nMfWddgL4FPvjeSD0cYeOnA2cNeJIf5Gct5yR+2HiU0hJRyq8c3OnD
	 qFr4YMmXgAXuYPNA5esFRgG0gQ2o78C91Kjvsw+fcdqHvy0sderxdGf4cFatPznV4s1KM
	 j0EzDz31QDdQYyrKI89S/3IKEHJ5uvrln3U/zBAFi/gajw+q2VqYtaeXiyFVhphMCJhaI
	 WF8+d0tq6aR+NonGStaSn/MruO9tYll+8dV8pj61ClcLjY67kQb27XT17z+PfuHP/RbB+
	 57bXXOA+xNBZPaAbtXdwBPM7R5nZP56y9q+HygoMC3Sws/yvfWSo6sfgSDHdNjk2pmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0sKcP7p;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB323606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:21:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB323606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a0sKcP7p
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce3f16477a0so148777a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 02:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797762094; x=1798366894; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D38EFguSWB4L7cfm+b27WwR2gDv6reO2lX926jRub0c=;
        b=a0sKcP7p8tF6JjNoUJ6NnPxF/bWpjDpHo4q4C5Jbyg63ZN7pL7Iil4DS+flJqUID9I
         fRnlgzV8qhLWiuuaLazBop6phKkdAsBJHTclKss4aAiB2eQb5rxaQgszXF+oL6un415D
         QlSkNbDopcCAy+rSAWWMLMaJkmbbzpTuZJnmee+Jnu9sL9XEqoJprUo/A6FZc8IJmVf8
         yyrpnvE14wSLAtG/QcE8rFdl6KDpoBNnafFoKhsZkxh3dt7+2cOiNXbVWmC4G9eGBeHF
         HhC61XOP2VvDH0TUC3sO1pIc0w3clLJshpnEProinPbga6i3D7RjfzS8jHewGBt83fns
         mNZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797762094; x=1798366894;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D38EFguSWB4L7cfm+b27WwR2gDv6reO2lX926jRub0c=;
        b=fsiXQ+QQrJyiDB0TjDG85GX3t8rNDogsYoQbDI5etF1YDEW6TcuWYss3lKAxgeyaAY
         uRAaAa4cLw7LXCNLhx/N9n3uCteWtAD3vzPeiMeDWU0MwSI9ujgU2APsM7cWBaU7iGkP
         omiGREOFiEFmhEtKHrjYkMmqLsFwRWaChU6Y1F8RM80h334MG0Z5AAvdh+uB9CmG7vh3
         USJop0sSEDR4NmU3Zff1qjELp9UNmO+o2JrfSui9kRPBBkMypcc8SrM8Zi+FTO2rxth2
         RNhpQq/DWtxc13X/PMA7uVlDgRkKLPQB7HrWkcv8oF6yn+6GybDkOpGZBBIsYDMjxJGG
         mzXA==
X-Forwarded-Encrypted: i=1; AL+hErGMmydYziTqfL54cE0JpU4j4DLo8UsoWVoPLpXUX6sn2XU6Xc9SgrqFN4zr2q90UPUIURMk3p4wZrfPGu4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWljxT8Sxh7VlqeqLqz4aNTl0F8Zj3zKNpSphj5MF1Dhe+++Kg
	2pUAcocaGutg4HXrChXMyZc9iHKnpZICSBoUPyP8MEtizj4udEtjTcxK
X-Gm-Gg: AZFdTZedMl/1NOLt5NeDKIXtbANGG6zpdT4jEqI0kb49Q/8GvpVE6SygOOgpBYX4j9Z
	pfYEgzaJR/Z/YWOSuxnayJabrsEub+bRfLUQPDxcmc1hiZu1iJruYQuQkl+Ogi4nL9JVTZYMF78
	CVeoT08OeJbtbPQhZyl2A6BcotJ5sNy6HH4B/NOfFGAtx3dXpcmqKMbYpZSbDJbSaYu+vtopVGV
	iXJJRMJ46l62ChlISwK9kyrjM4sabQP+W0mvcmvPiCWzngVu9HtLoaqBYR6ENB6GFhFvBzFiJQs
	NRRHwW22bHAYEt7Yx0XzJ7rkHR83PKEiYUJWYeY5FuvxMl61wBWXnngADNFgELC+JtP+znFU6Gy
	utGqi5PbJ2xULngxI8pkmZQmp276Xyya1ICwyPM0v7MUhzY5MPod2SMffhLmm0FHqFcsjZyhVPx
	4h4Jq/ZSYbSZG7k7kmfJDJ+f6jOeTvgWOLcTeW4LUZI2z4e/fTLs6qEjkL9unoYljyitMdDvGU+
	EXCluNaP2AGDo9dl2FaQhWJzs4bgommEXRJo0uU4D7tag5mBLKWtRlI8e3857TKscfVt8wcBWDe
	ZPv8HGO9ay1EiyAsdChe//OVY1kwI47KZeNSCfnvLVT9CAU=
X-Received: by 2002:a17:90b:4c86:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3b9b349605dmr5398951a91.1.1797762093834;
        Sun, 20 Dec 2026 02:21:33 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm6485706a91.0.2026.12.20.02.21.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 02:21:33 -0800 (PST)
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
Subject: [PATCH v3 0/2] drm/lima: fix crashes and overflow in error task dump
Date: Sun, 20 Dec 2026 18:21:26 +0800
Message-ID: <20261220102128.1492541-1-wirsbf@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Two fixes for lima_sched_build_error_task_list(): patch 1 stops it from
dereferencing the (NULL) scheduler entity, patch 2 fixes an integer
overflow in the dump size calculation.

Changes in v3:
- Patch 2: compute the size in u64 and use a single INT_MAX bound
  instead of several check_add_overflow() calls.

Compile-tested only (x86_64 gcc and arm clang, W=1); not tested on
Mali hardware.

Li Sheng (2):
  drm/lima: fix NULL entity dereference in error task dump
  drm/lima: fix integer overflow in error task dump

 drivers/gpu/drm/lima/lima_drv.c   |  3 +++
 drivers/gpu/drm/lima/lima_sched.c | 24 ++++++++++++------------
 drivers/gpu/drm/lima/lima_sched.h |  5 +++++
 3 files changed, 20 insertions(+), 12 deletions(-)


base-commit: 55a36ac33a2cf0f64477c5d51d10a70b7a7e39df
-- 
2.56.1

