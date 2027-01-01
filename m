Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798762759;
	b=aItszw7InGpeK8psOc/GAGBc82aan5bETS2uQ5AGk5L9rBO9m1C/L1uN34O9Z18laAPu
	 h95hPiyJDTawaFU40t2y2wEH8tRiLy6R9/lKpYtXGHLXW2Jf9PuazqbT10YI9hmL7vLnk
	 T9XKxHmd3iGh3rPO+oKGFhsjZz330HFV26Ke3Q6n/XLL8piONdWlhfD7yMb57RPk/M0NS
	 AYBhSAI2k4TM0D5pKcKdyWko+RuBsGVo1chZhcQBVapuBz2ZvO1Gk8wufcQR/zXVaygGj
	 awp75Yc/G0FuKyRASIfuxCHXgKAyViPhle9TjoiejmWHiBrcK25TIIBw9zB1HNJccgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798762759;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=Vhdf7/CUwsD0zlHY81bMJpG7wGlbZnhIFqwzubKv2gg=;
	b=RpXHTwuZhRvH+gwNfxeAur89lCc4dj66SVYk93z+1HlTLtz10PZanwNVFQAOYdy4Q+HR
	 l9bSQFB3BL0yeNsIVnA7BcCLj/BNiWXrJ4uenMe0NrJRRAgbekY9BaNvhg/apHqtJq9vz
	 QRZ5bftIv+dm81n/xdcT7MpkEA57hJXiaJ+IVTAebibuKsnAy9Oz29tBxMEGy4mGO+CBj
	 ZZnWo+S+OtNhIIV+faskU7sgMj/MZE4bcQLcxLDsGLKL623yBEyvjEIs4JfE9fN42RFZ8
	 oI4brlix574u85R8Pxl+Gu4A5DdwodblzaubHvgxyXnUODzOaPPqcYya+merdlpbh4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ho7/sIBI";
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDA7A606A683
	for <linux-kernel@vger.kernel.org>; Fri,  1 Jan 2027 00:19:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDA7A606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ho7/sIBI
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so76848975e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 16:19:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798762757; x=1799367557; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Vhdf7/CUwsD0zlHY81bMJpG7wGlbZnhIFqwzubKv2gg=;
        b=Ho7/sIBIAMIcDIiSZK2RTt9IPdTczyIhmx4I2PgH/Fy8Hw4vgVV06T4ZT24aq9oGPc
         u4fmX9emSO7mChVePn9jj3XA3NOqAhHv3+hM4EuLVaQgYBt3iqDj6bhnYxefA3FJQx7k
         ikqYfYWzqHJYMm+gDB1u1a/LrjQ0zWEUQygDURZbvHDL3lC8QXYJLqv27Ue6KSzDdUtu
         QgRkmTcFa8Jn9/lWV78XZnut5wnmC4d54wpGxLzdoUoBX1miW1kQZpAp4NacqE881KAu
         WPuB4fBtn6l+LzE+9e5pJAAW4lz+cLrVyFtP1kGOH/lG//ruwi1pMwqlX7nbzHXg9Q8a
         tLWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798762757; x=1799367557;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Vhdf7/CUwsD0zlHY81bMJpG7wGlbZnhIFqwzubKv2gg=;
        b=nYCHC5CmjXpElZ3oW4YUdrJ5+oR654uTTm0keY836awxmottj1MzM62oRmbVY8fh4D
         AKdeIXYPTPRK6YqhzNXMPRKqverISSSUmJzNaa/zZxp6+RY1eqRALFPR3sSSSnYiTAV5
         W0rWlBUt2wxFoVn3ao+EgxtS1o/NeTele/qtxmJfG3onJG0ZlHfMAvYZQwLbY6H9/o0I
         yORphok4f6jV8GtDaoVIt3/QF5Q4E700EatCtES93S8TATjNyM9pQ/Nebw4UbKNCpvwM
         VgvpsA76/B9DR9pHSfviwPxZRuHmVvRaB/j55HKyB1i1+RZYkyZWxDgBFeH/y44nMQaz
         EVIQ==
X-Forwarded-Encrypted: i=1; AL+hErEIcka7p9ExR+OaUxyyLMYjL+sf4V633PvV7E7+ufHNoIiAmT6QncqC9psjS2lRSkEzVZLmuMCC7SKMhYo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHFVcZaXwBZdqFiAKMbHJag+GsXEGxAU0/H6uGjhWq+aALi5bg2
	x9lV9Ax3neZ1msXk0FvMinsPzuoETcuYpJLmrTAFRDlRE6Ah8amWRQQz
X-Gm-Gg: AZFdTZePQI/VAEGT9nLvzkWa9f6ZYgz2Iv7XnyjY7Wf3OfpBMCv97s8d9usqedxE8ja
	c5zjoBlpskydRbdcqVkx80pkJTfRrj4zbB3KAts7PpiBdhJ7KQTLUavXcsujHzwQMzQCo8KTUPR
	GEzLGEkM2WHRjKL8UlIduokZo6Z5g/4Nb44E3pC7Xf6HpHTwayB7yuQhVOzIp5LD17H401s40cW
	iKLBX6JvXPkgFqPiaUkUMSuiPP3uGPvz4pT2A9HjZug2sBngFBjasn0O2zEuV5qRMVblF7bLe/W
	w7VWa5h2cuhCzrTK5Qrf9TBnqFTlZBWAuon/+27W9JU4JCv6kmX0vfMXU6U3UOMkDAjGLUsAuoK
	1TJA/WDU94CHXQkdIcGKOouhyF2ctfGDWUykL4tPxwE3317t3UfBm7FA9gJxlu4oDwfR6sE4/xn
	HjPa4AafmV/vgUSC7F4EuZr7Cw+57ET+J3QpE8JCFbZioTmodOIkWg42zxTc2CH1+X/tDkMUtv8
	jrxriDEUougysDudm7Grdz2fsrIg2TawM5v75KdoKn8M90/lfs2U1J2ESxn4r2yhP6RZq5SjXwZ
	oe/RI4YG6FrharU1qVDcQDgjhfZqbiTwTt32hwoWZ0X37A0OjdqASY0kwA==
X-Received: by 2002:a05:600c:350e:b0:4bd:b5ad:cc74 with SMTP id 5b1f17b1804b1-4bdcf85c52fmr500969475e9.2.1798762757161;
        Thu, 31 Dec 2026 16:19:17 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm999902205e9.6.2026.12.31.16.19.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 16:19:16 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:19:10 +0300
Subject: [PATCH] drm/vmwgfx: Check the remaining size before reading a
 command header
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-vmwgfx-cmd-header-v1-1-971d4ec1055a@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrB3opFCkVykuzORXR9BKUq0g3
 t3YLr/FezslREOiZ7FTxGrJ3lOGlAVp30wd2EI2uZt7iLsLr+O3azfWMXCPJiCyh4OIqtcKlLs
 5orXt93zVf6fFD9DPNaLjOAGe0h21dQAAAA==
X-Change-ID: 20261231-vmwgfx-cmd-header-be2e11ccbc8e
To: Zack Rusin <zack.rusin@broadcom.com>
Cc: Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762755; l=2854;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=+4Ki9ATZ39XcD93q15v3uvUGhCjRrzzsGG9V2byV5L4=;
 b=u1ZpZf/SOaBoYIzv2BATfaIj1U0Js5v5jgcX2///U+B3K4jjPyVL2dIqeO6ujSlbvQq5Fvsky
 LrN7QUy/RNODtJppHkz4c0uFoMXeW2rz30itzIaRZuXHyNmCirJHiP6
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=

vmw_cmd_check() reads the first u32 of a command, and for 3D commands
the 8-byte SVGA3dCmdHeader, before it knows that many bytes are left in
the batch. The size check only comes after header->size has been read.

Without a command buffer manager (e.g. on a device that lacks
SVGA_CAP_COMMAND_BUFFERS), the batch is copied into the command bounce
buffer, a vmalloc() allocation of cmd_bounce_size bytes. With
command_size equal to cmd_bounce_size (32768 the first time), a batch
whose last command leaves only 4 bytes, e.g. a PRESENT_READBACK with
header.size 32756 followed by one word >= SVGA_3D_CMD_BASE, makes
vmw_cmd_check() read header->size past the end of the allocation, into
the vmalloc guard page. A batch that ends with 1 to 3 bytes reads the
command id itself out of bounds. DRM_IOCTL_VMW_EXECBUF is available on
render nodes, so on such a device any user with access to one can oops
the kernel this way.

Reject the command when fewer than 4 bytes remain, and a 3D command
when fewer than sizeof(SVGA3dCmdHeader) bytes remain.

Fixes: fb1d9738ca05 ("drm/vmwgfx: Add DRM driver for VMware Virtual GPU")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
Based on current mainline (f69035c81d). No reproducer was run and I have
no VMware host without command buffer support to test on. Build-tested
with LLVM=1 W=1 on x86_64.

Zack's 06069d6d65 ("drm/vmwgfx: validate command body sizes before parsing")
covers the per-command body sizes; this is the header read in
vmw_cmd_check() itself, which happens before any of those checks.
---
 drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c b/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
index 435425f1ad..8c70263998 100644
--- a/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_execbuf.c
@@ -3885,11 +3885,20 @@ static int vmw_cmd_check(struct vmw_private *dev_priv,
 	const struct vmw_cmd_entry *entry;
 	bool gb = dev_priv->capabilities & SVGA_CAP_GBOBJECTS;
 
+	if (unlikely(size_remaining < sizeof(uint32_t))) {
+		VMW_DEBUG_USER("Truncated SVGA command.\n");
+		return -EINVAL;
+	}
+
 	cmd_id = ((uint32_t *)buf)[0];
 	/* Handle any none 3D commands */
 	if (unlikely(cmd_id < SVGA_CMD_MAX))
 		return vmw_cmd_check_not_3d(dev_priv, sw_context, buf, size);
 
+	if (unlikely(size_remaining < sizeof(*header))) {
+		VMW_DEBUG_USER("Truncated SVGA3D command header.\n");
+		return -EINVAL;
+	}
 
 	cmd_id = header->id;
 	if (header->size > SVGA_CMD_MAX_DATASIZE) {

---
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
change-id: 20261231-vmwgfx-cmd-header-be2e11ccbc8e

Best regards,
--  
Orkun Emin Sarı <sariorkunemin@gmail.com>

