Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797287055;
	b=vIg7DznSJTEJLlKvNNYGxMHJOktlvS4bU+1SfG5mFB4k6q3hZYPPwoijIxni9PI2zDdU
	 lLkr57j4sxvtWrupA/+uFUXArwfdGlrk+j6DnSiuPNSv4/wKqkLN/og9YwtXncpiWMuvl
	 IRHHJHRl0VaX31D8BM7ZTJK3GUhaZVxz2V2BXO6T35TgLOv8GCYaj9jkxUfLZU+3yG5YP
	 30O4z2rmOF4Wh1dkU3KYqN6ak3P6svTpDamlt77Q4+I2uyIrcELbBno0sBsAd0o2nKQUK
	 bEgiG0V2SgO2iQ2fZ0If6/vX9xs1R5gbkmFccfRSoFkQtWHHLMXAlBh+nhVqTsnWcYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797287055;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Y7eN572wZTpQ40frZBlOmjkwwhx/pEfMqdlS23zyI2A=;
	b=cfzccvemsXupzkKGSYQcPkkhkVnDt8tNG3uaQjRpth+F5U7TtMU/lNo2SSJHWD7UuAmP
	 7Qc8I8H8Mlb5B3nyopP/Gj/cjBkh2OE8HTsjtNxD3LFdhT58EnRWQ0gVnl0+wyFc4/sZD
	 kfydYvJnX8PCweBlTnFwHKx+HmOLQC0/ixeXkJEi2KxKOPH4+bQ64nys+wttXqAos8ZGx
	 nVLO7JBeJPJa3JnOLPaIszxzkQ2E4H+23vspxGs4QLBpmnA6QAeLqFNnB0TFp9Nv4mg4l
	 yf1Wei211OiQm4cLMBq5roxJBL9kQdBYBRruCk58Dn8zcoyVZ8Ig3EK0rbgV3h/aNvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4kyevkh;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01447606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:24:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01447606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K4kyevkh
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so1310405e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:24:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797287053; x=1797891853; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y7eN572wZTpQ40frZBlOmjkwwhx/pEfMqdlS23zyI2A=;
        b=K4kyevkhtNZgXUitLKSsRHmuQIgzFLOE0WyykuoACaToF5BD0DhYrYALoVrXm3iwQR
         9jXrsNG0O/YXtvFIptXrKy4/hAjSrDlpoIq5C3g+RaJ3p9XkVUSLJLttkV0b/8rcjhsK
         wdbKzfCn5PUlk2wQNnOUJrr+LjANEReCphb4b0tMm5MjhI1P3d7Y2T6jCOb9nXvwEUPS
         PjjxS2rip3wgnXdycLFiS9BNHc6gv4pD143d+vw/SMMkrtte5tpbhUqVQzhUYukI0dvu
         LfI7oi+DmII9/Pqzw9VO6V9trV8L2JLB8+CKrOnOjvi/vr5eVWXZNj95J/9uO3GCNQI8
         4mLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797287053; x=1797891853;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y7eN572wZTpQ40frZBlOmjkwwhx/pEfMqdlS23zyI2A=;
        b=yQWntS/ixLPny2UmdHlEXOL4rk9lS+NaPgUzSSsoi6sTa6PrshaQsFUrxPgogfRhcr
         SuQECj8oLa1hXtCaY6hDxUjH3K11GiXXlHS+dre+WU0z6QNE1QzvNfDVhpbVqe+P0ABu
         tESqyjR8qLbnkP/JI0CzIVFMf2kiOiP7ExbYjFe1HRrMFPeaWW0x521oP07wkyyM9bX9
         o41Dbfd7spjc5EfvVNbu/8+ja3HJuTfc7wUWLWnPzh+miD8eUaYQ3lbs8yIu2/T0oXdM
         e8v8Qla8RZYXHzsm3Gzq+HVCePcMdTSYLAmHJJGAsktluQRWKRMRbcokuFoy0LXEO5ei
         BnEA==
X-Gm-Message-State: APuU4Z/eJeZimLk1oog5hzvduRmQA2DQfFsO7kjaULeKEagdXnvESfhC
	DR8Q/uX/Pdw4EKsFzdAAG8Xqdsl+foYLEnm2xN0b4vbmK9oEu8O+VFnL96zBn2qPP7U=
X-Gm-Gg: AZFdTZcyVGgGWUYC8psGq+JR3L0evQTBeeDi6wUDjATR1dXOf/yk5GU9PNGL/Jt7ICO
	ded6cVqsN/VgyeiezsoX9zA/TeunjAioD4lgMXdPYZ/bzpUl5VcLFLdWtCfrdW0yBxTL6KVRqvU
	v6qKjBPa7vkM3FgjhhCTblttKIkZTzwfKgfpOYgWq+q3WpvmiHrRh3RNhdXbMiGIHSCZys2OIQh
	zb1WvBriNvKhPkE3Ka6/0bjez6XKz+4fEFz4GDOiPkrJaoh5vNMVyblEAcWZm8jb4L8F8AYPqAJ
	dROkcgVZ6zSrpcmXxztQ7R8448bmnGwpZKN6mwqXiqvsqZ/7I9aNUxu9dzYLClP2hAkmC15EhNJ
	9vfo7Ch872Idz5SN5/AD/vv3zPKaag4vQasBUJ8NiYOcEFCZ6twqUFAk3HIjeNumnMrkvOEupYj
	zNoKXC9xfwqsyFWWQ5Y8O6TPo4/KuNwR7TokKImFlrmqu7XNzEScHNuXMtNz0Dh67CVEtfAXwfV
	zJcv09XJZ8hVJSy12qY2mXLeG/Uvvs4x8Q41s04Y0FXNY8dd28dyPRzZHRPzHDyFjXPoBXoo1LS
	B12msc5M9LxYCARBWJuLmsRZxJhkRRUgLNMrNVonwemgILyk6Xaaqhq44KxP
X-Received: by 2002:a05:600c:4e93:b0:4bd:868a:337a with SMTP id 5b1f17b1804b1-4bd8b91a00cmr7891125e9.10.1797287053259;
        Mon, 14 Dec 2026 14:24:13 -0800 (PST)
Received: from alienfox ([2a00:f29:260:a91:a2ac:c1db:ffac:4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897ce769sm38855475e9.15.2026.12.14.14.24.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:24:13 -0800 (PST)
From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
To: linux-kernel@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org,
	Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Mary Guillemard <mary@mary.zone>,
	nouveau@lists.freedesktop.org,
	Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
Subject: [PATCH 0/2] drm/nouveau: BAR2 sparse VMM and Hopper+ UFLUSH fixes
Date: Tue, 15 Dec 2026 02:23:16 +0400
Message-ID: <20261214222318.17420-1-mohamedahmedegypt2001@gmail.com>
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

This series addresses two BAR2 issues exposed on GSP-RM GPUs, including
follow up fallout from making the BAR2 io_mapping write-combining on
x86_64:

1. Sparsify BAR2 VMM PTEs on GM200+ MMUs and keep unmapped BAR2 PTEs
   sparse rather than invalid. Now that BAR2 is WC instead of UC-, CPU
   prefetching during FBSR suspend can cross page boundaries into
   unmapped BAR2 pages and trigger GPU wide MMU faults.

2. Implement XAL_EP UFLUSH for Hopper+ as legacy NV_PFLUSH does not exist
   anymore. This is important as r535_bar_flush() falls back to the
   hardware flush path while BAR2 is disabled during resume.

Mohamed Ahmed (2):
  drm/nouveau/mmu: sparsify bootstrapped BAR2 VMM
  drm/nouveau/bar: implement XAL_EP UFLUSH for Hopper and Blackwell

 .../include/nvhw/ref/gh100/pri_nv_xal_ep.h    |  9 ++++
 .../gpu/drm/nouveau/include/nvkm/subdev/bar.h |  2 +
 .../gpu/drm/nouveau/nvkm/engine/device/base.c | 16 +++----
 .../gpu/drm/nouveau/nvkm/subdev/bar/Kbuild    |  1 +
 .../gpu/drm/nouveau/nvkm/subdev/bar/gh100.c   | 45 +++++++++++++++++++
 .../gpu/drm/nouveau/nvkm/subdev/bar/priv.h    |  1 +
 .../drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c |  8 ++--
 drivers/gpu/drm/nouveau/nvkm/subdev/mmu/vmm.c | 14 +++++-
 8 files changed, 84 insertions(+), 12 deletions(-)
 create mode 100644 drivers/gpu/drm/nouveau/nvkm/subdev/bar/gh100.c

-- 
2.56.1

