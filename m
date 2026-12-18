Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591131;
	b=E/sA1bSCH+ZlvN3eEC8GR2ITdI0tD8GTLjTqVtiwVBX3n39XMy88CHq/hF76ZbE3vxEy
	 Mz28HDp29gu6RRadvmw7w4h/iav6Cpo407aiBcMqbC1GAB8+Y3E2lXpFmGT4QvctSLTK/
	 yddU7RkfAKUCqAjQr9XL71Amlj9nhRlAYKJp2PrBzmkNoWwN6ho7kXYoAiQhhVhzn7bIX
	 t72egNSZTstJzwW+KW3ciWj26JjtUUCHQO5EDTyd3ke1Le9EEiFoov9calyrp+lsoO/Fi
	 7SgUYZVTVOC1vHYkKHo+uDB6wYiSbqKxZj5DABFTJIZmb/M/AVONHKXHpl3O6AjLjOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cn5rUH/LqEYR2KCJXDoJWBOdHFISKEsWG/FrBt6pVFs=;
	b=STjBfNGQgEvzRsM7hcQR+n+HuPd77MYbTXiQw/W/N5zXrOGDNpR2BYgSVsQ1dTch866i
	 L3+JIx1m9ymGtgE7fCPHEIe1Mynbd/C9toiq+mpAHFIcMUJTAvGNQunWp9t69YC8QHlFm
	 vx0uVtqD1yeUNYqbN9Pe3G/+ArNStS7y2195jjGyAoy3TE8jPyN76ZDzrSNh65K3QFRKn
	 AmMm5GCPgbIGwhg83f/7p8QFoWHOX+Abwq8dGLvDoH0B+ggMbaBqM2dgAkmHPkRfOtW/2
	 SuYvtjBAmp1TJhmCkpnd7e1f6P4QggGk77k185i0VK+oYJjUvbz1gvZwoiNycVrcwpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="TGr/ioEt";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD53B606A68B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:52:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD53B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TGr/ioEt
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so13549715e9.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797591129; x=1798195929; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cn5rUH/LqEYR2KCJXDoJWBOdHFISKEsWG/FrBt6pVFs=;
        b=TGr/ioEtln7/HpGuxEjl2qjA0fVAeZm+DiroEL9FoNG3z+iDPwCLHyG/G6F6wkGCh4
         VMVqLd38YPCTIAnRyfM84Em36EWkT+kKh6WIH75+SUGf0EuGmEpz3nQds7mQEIaGcZLA
         g1/T2syMT6731sv9+ZQh0sb5OaMng6C/iotX0UKzYC+EYNuzvg3hGnhgv5ErwAKd/3bX
         6Xr2dXJT2JMiNHSa4TuPn5v/2Vug3Pr0jJ0W2n5zgXhwtcI5y1Kog82vLmhl+3RtrakQ
         aY+qUJFWzx5X5tF7zkb1Jp/YNzNCBqHvY2oGfgywbFsUqv02pe1WYV4I0+xOdSV/QfqA
         VXOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591129; x=1798195929;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cn5rUH/LqEYR2KCJXDoJWBOdHFISKEsWG/FrBt6pVFs=;
        b=hr2s6Dot9Gv20dq7LQz0Mo0tREXViy44+t+K5R/TGUiB1EplCgmA3Ny0S3u2bgCedg
         ByDD61BVFNSnAVKkIcdqRaXBjeo0eogjm+Z/+cLsYcq8rzx8nitjeW8ewhojGO12Rkd4
         Czm+8W5ireXQm24cu3BqKrKQ61HoVCdrIAtzzLIRNUCVaQhuZOB6PDHt5d2Bt4OgcoRk
         g2lua3Dnu5BkqBwSf1e8BYblvnGYByZ81mQCmt6wI1OTxFe8W3CIVt8G4Aq0Zexc43CI
         Mrkqb/Vtq0UZhqpKewqy4fKVK7rZAI1n92MPuaXrIYckB6PXnpBS9s/+Z++hssAIwf37
         O7+A==
X-Forwarded-Encrypted: i=1; AL+hErGZFQ0U+Yb7DgkHZO200VQfg+xSBEgSqN5PcyuY8rb5/2xZS44OaIMPnl0QYDDuxYfxqyvdShWOMmZwDIo=@vger.kernel.org
X-Gm-Message-State: AB4q+uH07E6lBsi12JGdP72XqF5bKJVUKBHrbcTZFQZxL5DhO1CY7mvO
	oXNy8SqMd/rJXS+8uHYsPmH4bNZ7tZ289vqHWcGeNr2ABo892KKa7cpo
X-Gm-Gg: AZFdTZfMIId44OI94p6vJ1K3/zazwuWH/IDRsiN4f9qsdXkv4ENdGAMG1AzuLQQlIgl
	q/EieA2owkipScJWORPgi3kpHCyb8e9UBGgukVgKKomzrkNy/MOma3dmqMBRV1/FVr05DhuAZR9
	x57ih8vVvmcThowMq6xINyKbuGO70tOrwFo9RWTiUFVVhXB9WhFACqNsIuHjEV4qw2PNu9rPSXG
	FZaQleBFwV4TumXHH0khR8BU7M/QnzEo3KktehPU+f+XYatK+vQPqy0tDZIx6Al9QB4uRYI1bn3
	FeCWVGV9RMX9nYEI6qGTF7Hvn33aiaZ8rdemKs0e1ZiWl+AM+8PuVz42ss4l4vriPXSjuuLt/AY
	/lu3bYwScfy7Jc775M31nZruht298BvBmj27gAYH3QfPNyyflMsZf71qC0fU6sQGCoVcRE8aVjH
	fFQcAuE2lnDeC5BiRpYxHNTqex6DJRZmy4wVFilx0G/QlbyiIVASXq7437thatAduyFA9G+49Vb
	hSxdPUKRXu0X3bchdXK2p4D329UX4VMrWCTNs584VYdyPv3c+2AHiSSH9JDKcr96GxgDPpcbLNk
	KchVekE4cybgxShvOnXvRLVlBIwIVnqPHXx2vYpbsDZeAbxK3z0xFhJxA6LL5ldVLNsfsmWEoC9
	V0Q==
X-Received: by 2002:a05:600c:4694:b0:4bb:e5d9:d4f with SMTP id 5b1f17b1804b1-4bd9e0cc8camr83730325e9.21.1797591128852;
        Fri, 18 Dec 2026 02:52:08 -0800 (PST)
Received: from ingenieria31.oficinasStQ.local ([79.112.182.70])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5d4cdsm18174524f8f.31.2026.12.18.02.52.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:52:08 -0800 (PST)
From: =?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Ard Biesheuvel <ardb@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Helge Deller <deller@gmx.de>,
	Peter Jones <pjones@redhat.com>
Cc: Francesco Valla <francesco@valla.it>,
	Jani Nikula <jani.nikula@linux.intel.com>,
	Mario Limonciello <mario.limonciello@amd.com>,
	Javier Martinez Canillas <javierm@redhat.com>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Sam Ravnborg <sam@ravnborg.org>,
	Ilias Apalodimas <ilias.apalodimas@linaro.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	dri-devel@lists.freedesktop.org,
	linux-efi@vger.kernel.org,
	linux-fbdev@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-embedded@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v8 3/6] fbdev: efifb: move the BMP headers to <video/bmp.h>
Date: Fri, 18 Dec 2026 11:51:57 +0100
Message-Id: <20261218105200.1179158-4-maximpedraza@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261218105200.1179158-1-maximpedraza@gmail.com>
References: <20261218105200.1179158-1-maximpedraza@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The DRM splash client parses the same BMP headers as efifb. Rather than
keep a second copy of the structures, move them to include/video/bmp.h
with the magic number.

BMP is little endian whatever the CPU, so the header gives the fields
as __le16 and __le32, and efifb now reads them with
get_unaligned_le16() and get_unaligned_le32(). Width and height are
read signed, as the format has them. No change on the little endian
systems EFI runs on.

Suggested-by: Thomas Zimmermann <tzimmermann@suse.de>
Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
Signed-off-by: Màxim Pedraza Padilla <maximpedraza@gmail.com>
---
 drivers/video/fbdev/efifb.c | 49 ++++++++++++++-----------------------
 include/video/bmp.h         | 40 ++++++++++++++++++++++++++++++
 2 files changed, 58 insertions(+), 31 deletions(-)
 create mode 100644 include/video/bmp.h

diff --git a/drivers/video/fbdev/efifb.c b/drivers/video/fbdev/efifb.c
index 3411be06d3e6..fd348a72f780 100644
--- a/drivers/video/fbdev/efifb.c
+++ b/drivers/video/fbdev/efifb.c
@@ -16,32 +16,13 @@
 #include <linux/platform_device.h>
 #include <linux/printk.h>
 #include <linux/sysfb.h>
+#include <linux/unaligned.h>
+#include <video/bmp.h>
 #include <video/vga.h>
 #include <asm/efi.h>
 #include <drm/drm_connector.h>  /* For DRM_MODE_PANEL_ORIENTATION_* */
 #include <drm/drm_panel_quirks.h> /* For drm_get_panel_orientation_quirk */
 
-struct bmp_file_header {
-	u16 id;
-	u32 file_size;
-	u32 reserved;
-	u32 bitmap_offset;
-} __packed;
-
-struct bmp_dib_header {
-	u32 dib_header_size;
-	s32 width;
-	s32 height;
-	u16 planes;
-	u16 bpp;
-	u32 compression;
-	u32 bitmap_size;
-	u32 horz_resolution;
-	u32 vert_resolution;
-	u32 colors_used;
-	u32 colors_important;
-} __packed;
-
 static bool use_bgrt = true;
 static bool request_mem_succeeded = false;
 static u64 mem_flags = EFI_MEMORY_WC | EFI_MEMORY_UC;
@@ -145,9 +126,10 @@ static bool efifb_bgrt_sanity_check(const struct screen_info *si, u32 bmp_width)
 
 static void efifb_show_boot_graphics(struct fb_info *info, const struct screen_info *si)
 {
-	u32 bmp_width, bmp_height, bmp_pitch, dst_x, y, src_y;
+	u32 bmp_width, bmp_height, bmp_pitch, bitmap_offset, dst_x, y, src_y;
 	struct bmp_file_header *file_header;
 	struct bmp_dib_header *dib_header;
+	s32 width, height;
 	void *bgrt_image = NULL;
 	u8 *dst = info->screen_base;
 
@@ -186,20 +168,25 @@ static void efifb_show_boot_graphics(struct fb_info *info, const struct screen_i
 		goto error;
 
 	file_header = bgrt_image;
-	if (file_header->id != 0x4d42 || file_header->reserved != 0)
+	if (get_unaligned_le16(&file_header->id) != BMP_FILE_MAGIC_ID ||
+	    get_unaligned_le32(&file_header->reserved) != 0)
 		goto error;
+	bitmap_offset = get_unaligned_le32(&file_header->bitmap_offset);
 
 	dib_header = bgrt_image + sizeof(*file_header);
-	if (dib_header->dib_header_size != 40 || dib_header->width < 0 ||
-	    dib_header->planes != 1 || dib_header->bpp != 24 ||
-	    dib_header->compression != 0)
+	width = get_unaligned_le32(&dib_header->width);
+	height = get_unaligned_le32(&dib_header->height);
+	if (get_unaligned_le32(&dib_header->dib_header_size) != 40 ||
+	    width < 0 || get_unaligned_le16(&dib_header->planes) != 1 ||
+	    get_unaligned_le16(&dib_header->bpp) != 24 ||
+	    get_unaligned_le32(&dib_header->compression) != 0)
 		goto error;
 
-	bmp_width = dib_header->width;
-	bmp_height = abs(dib_header->height);
+	bmp_width = width;
+	bmp_height = abs(height);
 	bmp_pitch = round_up(3 * bmp_width, 4);
 
-	if ((file_header->bitmap_offset + bmp_pitch * bmp_height) >
+	if ((bitmap_offset + bmp_pitch * bmp_height) >
 				bgrt_image_size)
 		goto error;
 
@@ -222,12 +209,12 @@ static void efifb_show_boot_graphics(struct fb_info *info, const struct screen_i
 
 		src_y = y - bgrt_tab.image_offset_y;
 		/* Positive header height means upside down row order */
-		if (dib_header->height > 0)
+		if (height > 0)
 			src_y = (bmp_height - 1) - src_y;
 
 		memset(dst, 0, bgrt_tab.image_offset_x * 4);
 		dst_x = bgrt_tab.image_offset_x;
-		efifb_copy_bmp(bgrt_image + file_header->bitmap_offset +
+		efifb_copy_bmp(bgrt_image + bitmap_offset +
 					    src_y * bmp_pitch,
 			       (u32 *)dst + dst_x, bmp_width, si);
 		dst_x += bmp_width;
diff --git a/include/video/bmp.h b/include/video/bmp.h
new file mode 100644
index 000000000000..8e97ded98dfb
--- /dev/null
+++ b/include/video/bmp.h
@@ -0,0 +1,40 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+#ifndef _VIDEO_BMP_H
+#define _VIDEO_BMP_H
+
+#include <linux/types.h>
+
+/* "BM", the first two bytes of a BMP file */
+#define BMP_FILE_MAGIC_ID 0x4d42
+
+/*
+ * The headers at the start of a BMP file. Every field is little endian,
+ * whatever the CPU, and the headers need not be aligned in memory: read them
+ * with get_unaligned_le16() and get_unaligned_le32().
+ */
+struct bmp_file_header {
+	__le16 id;
+	__le32 file_size;
+	__le32 reserved;
+	__le32 bitmap_offset;
+} __packed;
+
+/*
+ * BITMAPINFOHEADER. Width and height are signed: a negative width is
+ * invalid, and a negative height means the rows go top to bottom.
+ */
+struct bmp_dib_header {
+	__le32 dib_header_size;
+	__le32 width;
+	__le32 height;
+	__le16 planes;
+	__le16 bpp;
+	__le32 compression;
+	__le32 bitmap_size;
+	__le32 horz_resolution;
+	__le32 vert_resolution;
+	__le32 colors_used;
+	__le32 colors_important;
+} __packed;
+
+#endif /* _VIDEO_BMP_H */
-- 
2.39.5

