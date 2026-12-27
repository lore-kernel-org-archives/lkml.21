Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798352891;
	b=yePjQ5oLwvtwZ9FhZZiE3kiYbDt/4LXpDttMbMot3gX7uttqxnMEwfgh+xF+UmrXTSUs
	 zeXJ5FWoThO2CMSSYr38ZF6EYDtPcWkwtHGu/Fcci0d0r9BsDrUiBJOzjYjEHHHRX7TEJ
	 YGXDHRMw310HnNeLitWWqAHAT5rnhzD96cQZE0HEXYyPuf2NlVhZomyJPnH5viODvKAE0
	 kHo+VEKT2m8CQUS+Q1k6nnfwVm78Bsl0WZQwFG8/evNwo+lU1q99tdwCnuP4mvw2gGNwO
	 04j4gW2YSD06SaEA8YwPgYkJ5PlrPOdeUdkKDPsQ8r0JJeLxqjrs959O5a+v1ghyxyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798352891;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y7BKlJjzwCCK0TXNFNwgbfHySPSHn178xZ5fO4j4be8=;
	b=hJFGTnZ82gKb/8sqnDy7UxY0tCAwNBydiV5GFhgRCIsxf/s552q+tFdvd/PGfb5Wzv24
	 tcfODRmDB3XxRgyG3E3CeJF/wALKQFvg84J4eWld2vBgWBItenSThR+XoRRlK6+hbLY3P
	 862wgILyWTw2AKjysGHjFTPSwnnYlMY/fwUZ79RYZlF6Wlv0UUOr16o+xWsz6EM2hNPPh
	 4y+to0+VCmZKdbEyLHb9M3HLHVVhIuUajVEj0tB+ZwhWB23VZsZ5Lz5upCpOLAQkt9DFI
	 zhrWfshJlKDrb0+jyTg21xoCBPhZqHdFKXEfnyYmbqLWR5RzXXEOqR389if2KNX8r9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="MRdM/R1w";
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC069606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:28:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC069606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MRdM/R1w
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38b7ca71453so2032451eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:28:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798352890; x=1798957690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=y7BKlJjzwCCK0TXNFNwgbfHySPSHn178xZ5fO4j4be8=;
        b=MRdM/R1w+K/WbKl+Zmf0mGQdRrKNwtNViDPcwJO5N/Dsn15JAWnNQ0VbKUOhsiAz0W
         8FLj3yy9hw3YfQzwuhE/j6i0m0kiXr8TU8+E+izfQ7KOTXoz7bFDjBpjORBdclyMFdII
         vKbbRvNurgSz6WPHTWsaiahxVTS1fGiBFTfnsA0L2C1RURUjbIjmc3FpKJQpdiff1B41
         j2EM9YGbAsLJowef4RdlzQLcEB2UM9EiQZ8X0MrgZsuqiYM6VNwpRUbv8e59fWQFA2N1
         e7RbKp1x7r0H4lwRffvHyltoLHnoHA+HfAnYPLfviWOFjT0zOwel+lMdzeT1MluKMn6C
         4hOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798352890; x=1798957690;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y7BKlJjzwCCK0TXNFNwgbfHySPSHn178xZ5fO4j4be8=;
        b=01MGk6PVGKzHusi/PwSJPAlVgU0HshOMpMV+b0jXboxa29HjGN6vyROg7wp+7Kg7RY
         EiuOqzP/HlY4oj8Os6V90hGfvjczZogXTIRk4qEqEIeEXicsynuTy+Lsqr5tUBVGScE+
         wpRsPgxqxtYcIjx4FLX5T/FDfFcz6N0zNfWpxbkzxLahgkB7oUXI24z5moMtlqUwfpYu
         OulHTjXPONCSdLwLJWVoU4pBqdpUNVt/M7JtyGsH9kz8TVFKT02oLyygWcoT0KDY8WBP
         YsEQlVleqtLETd57uNfjqGLd6MLiZ9L/symaBwO5ak/lNawSTXaXLphQGwcLy5XkfMQq
         ZJVw==
X-Forwarded-Encrypted: i=1; AL+hErF7SLuu/Ox29AA7TNUmihVamZfDrzvdnNiGCZZ9aCSYdnlsDNxIoPRcfk5ls/DCn7D07QG95NI/r5Cogms=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdvHaX3M7uAVPgp5IWjlpSe2DwO5M6i4VTFkjSqdO2N6I6yTm6
	Xpzr13vhXD0VtJnsgJ9cr7ZcEiyN53t2QKbsRomW8fn0LitdLxONJ/B2
X-Gm-Gg: AZFdTZc2emAX5P7iiHBYFAVCC0zz6HFY+9TBVXqOCXyxlKyQr6jBdoHDJNGHzWrcs7A
	MFGedtYMuXmpLVSOnGtIoiv+MbsJR4Q0fAQP46R1EsrEgepa6vc/IzpoP9iLVdcsm7ibJ5MGQ6B
	OM1EfE7z+V7p26z8YvQ4HT2b9CVCJrLNKfU4dIJxfv8rioRJ51vDelgfITqAC7GQgwc41C+SMoD
	gO4MWeyNmO9crJxf3Rs1fRzPdZG93rER+ce1Pg5fTiXueQ7FUz35TJyS0ryNxdZCMXm6d9P+Vyf
	Uu3POb43OGAq0h3Y6HYp0HhFd5GBIU7i5U8eo/KBxeJkjshbcPeRFdWyZaQ8td1NVLtnMX9Sa71
	J2iDlWxJ3muBLLseFtAPT1F+BMiz2aWUwh1bavvbw3IY7D6v3snEpWVUYEaQeM0C6QD2G8qZiZR
	V3xt3Odjd8doRq9ngP0AEjdN8cA/TgvpB6MQ80h+k4iKC+oPhJoQYuSQ3JvH2J5gNco1JXvAGzT
	ghYZ8khRdqYcwKVIgq/dSruE90017KERX69/yztD3ILjRWiw7Xm7gP/PVYs/+IYLdVKaWUrTZAW
	Wa57AOZDHrIhAbC4cWZbPJ6LMOhKwkd6Vvdf7+nMl7pr6eHCOJ+WuqVNIHN7ksujEzMSdkAHLi3
	ReKbWI8DAj+g=
X-Received: by 2002:a05:7300:bb04:b0:376:6530:248f with SMTP id 5a478bee46e88-38b278d5298mr23823573eec.24.1798352889795;
        Sat, 26 Dec 2026 22:28:09 -0800 (PST)
Received: from navy ([38.114.93.92])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c886csm76556822c88.10.2026.12.26.22.28.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:28:09 -0800 (PST)
From: fl <navyi0206@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	hverkuil@xs4all.nl,
	linux-kernel@vger.kernel.org,
	stable@kernel.org
Subject: [PATCH v2] media: vivid: round the height down in the selection/crop path
Date: Sun, 27 Dec 2026 14:28:04 +0800
Message-ID: <20261227062804.1903-1-navyi0206@gmail.com>
X-Mailer: git-send-email 2.53.0.windows.3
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

The capture buffer size is derived from fmt_cap_rect.height by a truncating
division by the vertical subsampling factor:

	sizes[p] = (tpg_g_line_width(&dev->tpg, p) * h) /
		   dev->fmt_cap->vdownsampling[p] +
		   dev->fmt_cap->data_offset[p];

while tpg_fill_plane_buffer() emits DIV_ROUND_UP() chroma lines.
Commit a2ec28dd2a8 ("media: vivid: round the height down to the vertical
subsampling factor") fixed this for the TRY_FMT/S_FMT path, but the
selection/crop path can still make the height odd.

vivid_vid_cap_s_selection() computes min_rect.height from
s->r.height / MAX_ZOOM (4) and raises fmt_cap_rect.height to it.  A crop
height of 68 therefore results in fmt_cap_rect.height = 17.  For NV12 the
buffer is allocated for 16 chroma lines (8160 bytes in total) while the TPG
writes 9 chroma lines of 320 bytes (8320 bytes in total).

Reproducer on vivid-000 (single planar, NV12):

	ioctl(fd, VIDIOC_S_INPUT, 3 /* HDMI */);
	ioctl(fd, VIDIOC_S_FMT, 320x16 NV12);
	ioctl(fd, VIDIOC_S_CROP, { 0, 0, 320, 68 });
	poll(fd, ...);

triggers:

	BUG: KASAN: vmalloc-out-of-bounds in tpg_fill_plane_pattern+0x5c4/0x13f0
	Write of size 320 at addr ffffc9000206ff40 by task vivid-000-vid-c/5189
	The buggy address belongs to a 2-page vmalloc region starting at 0xffffc9000206e000

The same path is reachable via VIDIOC_S_SELECTION with
V4L2_SEL_TGT_CROP.

Round fmt_cap_rect.height and compose_cap.height down to the vertical
subsampling factor at the end of vivid_vid_cap_s_selection(), before
updating the TPG, matching what vivid_try_fmt_vid_cap() does.

The media-ci review of a2ec28dd2a8 already flagged this as a pre-existing
issue ("dev->fmt_cap_rect.height can still be mutated to an odd value via
VIDIOC_S_SELECTION"); a2ec28dd2a8 is the fix for CVE-2026-139027, so this is
a bypass of that fix.

Tested on v7.4-rc6: the reproducer above triggers the KASAN splat in 3/3
cold-boot runs on the unpatched kernel.  With this patch the C reproducer
runs twice, G_FMT reports 320x16 instead of 320x17 after the S_CROP call,
and no KASAN report is produced.

Fixes: ddcaee9dd4c0 ("[media] vivid: add support for single buffer planar formats")
Cc: stable@kernel.org
Signed-off-by: fl <navyi0206@gmail.com>
---
Changes in v2:
- Resend via git send-email: v1 was line-wrapped and had tabs converted by
  the webmail client, so it could not be applied.

 .../media/test-drivers/vivid/vivid-vid-cap.c    | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/media/test-drivers/vivid/vivid-vid-cap.c b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
index 147af0f9b07..fc94f113441 100644
--- a/drivers/media/test-drivers/vivid/vivid-vid-cap.c
+++ b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
@@ -931,6 +931,8 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 	struct vivid_dev *dev = video_drvdata(file);
 	struct v4l2_rect *crop = &dev->crop_cap;
 	struct v4l2_rect *compose = &dev->compose_cap;
+	unsigned int vdiv = 1;
+	unsigned int p;
 	unsigned factor = V4L2_FIELD_HAS_T_OR_B(dev->field_cap) ? 2 : 1;
 	int ret;
 
@@ -1054,6 +1056,21 @@ int vivid_vid_cap_s_selection(struct file *file, void *priv, struct v4l2_selecti
 		return -EINVAL;
 	}
 
+	/*
+	 * The chroma planes of vertically subsampled formats hold
+	 * height / vdownsampling lines.  The buffer size calculation
+	 * truncates the height while the test pattern generator emits
+	 * DIV_ROUND_UP() chroma lines, so an odd height writes one line
+	 * past the end of the buffer.  Round the height down to the
+	 * subsampling factor, like vivid_try_fmt_vid_cap() does.
+	 */
+	for (p = 0; p < dev->fmt_cap->planes; p++)
+		vdiv = max(vdiv, dev->fmt_cap->vdownsampling[p]);
+	dev->fmt_cap_rect.height = rounddown(dev->fmt_cap_rect.height, vdiv);
+	dev->compose_cap.height = rounddown(dev->compose_cap.height, vdiv);
+	v4l2_rect_map_inside(&dev->compose_cap, &dev->fmt_cap_rect);
+	tpg_s_buf_height(&dev->tpg, dev->fmt_cap_rect.height);
+
 	tpg_s_crop_compose(&dev->tpg, crop, compose);
 	return 0;
 }
-- 
2.34.1

