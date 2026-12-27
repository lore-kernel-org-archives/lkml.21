Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798351288;
	b=3eV6tsUNNwdRidLu5XRn4Ai2DZ+c2K4VwFVqrnzeIeq9NELLTe7N2/p7htmtGJjc6eSz
	 +iR3HaFp34DlG8pjQKSzj9oUOSE5sNLn0aCmH7kynd16TAAJF7SC4zNxuSso+T1VxjR/9
	 a4K6husTlxgqWsTMW3io4x0Gb3ZVnZgIldsPEfNYII8+h99S8mkmJTH2zsnXZ48yNC5q8
	 onEeGS1p3GBcCFEgf+OYzSfEgDVAK10COBoE9N0kzcM7U6iqrKrHPuS717ZiKdc+vtIE5
	 KQfDqZS+HxpN6RLGCu044CJitoDzM6oUM3zrPKQH7ToREHlrTshFriKf5R8Oxe/j7Cg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351288;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=mDbJYkUs10C9eGIU8UPLf0pDIZRWvC7VvK63O+6a81s=;
	b=gwSVIv3TBBHlGf+UT4tcUlAANj6d5+7AN+PABDePJs0ykWzMmMWv/7Pj/EH9nBxnounZ
	 qHj0Ea31epAOzDZ/O0IeUJggnvAIaOCTbhCX7t/AzHenAwGjh6VMfunRiy4D5RhxwbFTU
	 ievcTKi06vftKdJO8Jv05xpSmamJB5E0D8+VppmKUqPiFgxVpX1L2lNdGCRP94V8uSICT
	 jrit9g4vbe17ktnJOZUGY/gGdGM0bqU10KrqVAwlbropU3ao/HHTXDgnfC7OsCMd/LOFk
	 VOXoiuELHRlB+0VUsYPJc/odtU+B7JtDHg7MhitlONFOr9sco9fJNOoHoAV4mdaSefA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzBls0k1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.137
Received: from mail-yx2-f9.google.com (mail-yx2-f9.google.com [74.125.224.137])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19C07606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19C07606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gzBls0k1
Received: by mail-yx2-f9.google.com with SMTP id 956f58d0204a3-681dfbb1225so1670776d50.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 22:01:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798351287; cv=none;
        d=google.com; s=arc-20260327;
        b=Q3a9aqyRZ82dg9b9PDt2w3yoRjcP2BwkpAWHkwXyrtmWcO6LVw+/oKeZDp9zZmct50
         MU9gsW7vVenHLzjKtVyYTkk74o4FFuAJNsBu+CQsjH9E/hi/3A6iaMwQlS2izZRIPQvB
         y0qBoqqfobU5g/h88Y0evU0T3W/PObRtVl9X92tIdHqdkmVX98DNI6vX0f6YAt3QC4ok
         acAG9W6FdvNHyt8AiYc8kIk9SW2JqypL3X9BCaBtmpVOxzKH4I5EEcx0ROgFbuin9vQ8
         jCbG19IOnIpPama3MH1dUKbzxS8cRffktJQ0w518J7rCnQAIgiXcEiLU4GOtNdFG60tU
         XZPA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mDbJYkUs10C9eGIU8UPLf0pDIZRWvC7VvK63O+6a81s=;
        fh=ZSPdMBzpYl45fYlpmwdtUSs7fqExgv/B0HxAzfzz5DI=;
        b=KpQLNZIOKywQzc9S0LqQIfSwxY48WbKZ7lh9nEMJ6v/r59xOh/qSiH/yYiwkjdSCdj
         5PE38j9sAH0AbLGEudG2j4RBxi4PluUb6AGg97zdvhhDPtTbIMdRT5b0i47XG5QnB7Df
         mNqgT45p8gGTNCkfPiUQD87IpkCNT639IUPMb4MAtenG4dF/QAs9+XLyHnQQfSfFYYuS
         Wk6gshr+YlFPorxVcLkJEQNHEyhm+Rb1aDYMa/RlrvskQ1Zz1Q19UUwgwoKfc0/gm3TY
         V+hx/WDIJRbcQKEcnNn1kXHmWGckd12RYOXf8pb+X7xQe3bvigGkt+aiQdFqg7OfKrx1
         b7NA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351287; x=1798956087; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mDbJYkUs10C9eGIU8UPLf0pDIZRWvC7VvK63O+6a81s=;
        b=gzBls0k1c++lUZF+No4ScsNkAAOZaPS3jhfYS2e9GHI1aJFo9sPA5WbiAFb8fz6KWM
         94ZS6Zbksmtf/AxG44WwJJfXTk9fYi3Ik43qi/RdqVG35E46AOELI94rHesu+0Dr2h9u
         XDBuf6XED3ZEYYaDD5pcok8uXy0OxuIlzqpe2C1bb3XG6tZ+cQApzTOmiz/OrdKIlZ+K
         TmH/ZcEQ89Whw5NTuLqkXwJt2hH86JiWRobKsd5qk8KdTQP+3s0L3wznpi2nqPDIuNo/
         LfqQhnslLCUjN5lKvfEyJhVQHVgnCaQlKqxZ7K+aG546E1TkP5O1GIcU3JCPmFLuK7BD
         0viw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351287; x=1798956087;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mDbJYkUs10C9eGIU8UPLf0pDIZRWvC7VvK63O+6a81s=;
        b=hGPfK6xbkuCfgC9yXS+GBWmo924Vy0fdu923EEWF9oKnl3q6ebFlzwcLPy6z6DG/WB
         g+uDBKo3W4I4yQSByJAKRzOXjB+gbA1MDdFXeKTkGmMEIPZSX3waEpxdcVhdeUgvsLxW
         7Jz/nOTbD37rS+9QIiAg51UbRiorCpR+2lkhtLBcmoT0bM+8TFI2mUUFpclNb4S1b20H
         bQl9BoaIdy7oCc88buFau5Rw+fW1YscCZksv3Z/9rkTcNScDhl9X24aFkTQKNnAh9GXF
         0cHM/0iIQ0UlPjqf+5xqNA6Cw+2wxkkUk0Qg0dcYryO9IqSrFJFV7pfbpWRVf6wRQGvM
         LmXA==
X-Forwarded-Encrypted: i=1; AL+hErHx/K3L9IIgBkPWS/VYDapgOT6sPzNlS60qI86iRtUllkrrhI6D/YA+aYPsrfkicE38gKbFQFAu5e4e4HQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHynFTFL6wqNhlGrHpp37k5M8hQeX/+vyqzB0ks8jEWVpJ9I5E
	Nu9PF7WmrqAyYU2sYnosRYmdaxdwuBOxJfYVOrSjDVBlyYBzTuvXRV9Aejqxc7G8N5LM8sv3+zG
	qSaYBUm77yrqIC9QjUoeuru5PFJQlu4s=
X-Gm-Gg: AZFdTZfIaFk8RD8nosb3Df+1395qfTNb19+KunEOtQbeKPGTCJZF0Pe9Ce5vGNLkAkA
	xIzU2oUOh+CU64P4RA1i76e/qG5D6ITycZhtTSJPh2Pp0ixM+GzMCabJJjqDElXmfWFZ2VTfdaJ
	eZv4bgGg2WCQSqNxVNdwidJBn/+qFsW6Qfb9HPWrroy1wKRsNaOsw8Lm7mULaMDESO8r4KtuO2L
	N3yBESKvjq0CSVi8jDBcW1s2d4gGFGT7NKuGHXLZqMCw5fPlSU1yaU3wOmHeK5KJ76ISU8N/7oZ
	N2AFrrlJUue1VJPatNMtpiDAiwMtV+6Y1X1m1dJIAoyvcNCwchz6XZx4cnAKeRn02l5hZabrQLW
	gJs4VtJVY96/t/Ig9n4XNrKr7AxTN+3awarvRdfvxs6p8/06v/A1/JIA1Vz5C3wrYtUmL+kcHrB
	wTa3baj4lO3u89q1hI
X-Received: by 2002:a05:690e:138e:b0:681:ee41:e7a3 with SMTP id
 956f58d0204a3-6820ebb4527mr5029788d50.92.1798351286991; Sat, 26 Dec 2026
 22:01:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: 1 1 <navyi0206@gmail.com>
Date: Sun, 27 Dec 2026 14:01:15 +0800
X-Gm-Features: Aa3M54rW59GjwJsr24ZN2IztX6WRyuUgmw6OFXFa_M2I1le2Nol6FgmqYd4SzyQ
Message-ID: <CABk0K2k+0snjH-f0JAB87dWZkmWSZj26OpMuaiWgqKYMDFh+tQ@mail.gmail.com>
Subject: [PATCH] media: vivid: round the height down in the selection/crop path
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org, hverkuil@xs4all.nl, linux-kernel@vger.kernel.org, 
	stable@kernel.org
Content-Type: text/plain; charset="UTF-8"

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
The buggy address belongs to a 2-page vmalloc region starting at
0xffffc9000206e000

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

Fixes: ddcaee9dd4c0 ("[media] vivid: add support for single buffer
planar formats")
Cc: stable@kernel.org
Signed-off-by: fulei <navyi0206@gmail.com>
---
 .../media/test-drivers/vivid/vivid-vid-cap.c    | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/media/test-drivers/vivid/vivid-vid-cap.c
b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
index 147af0f9b07..fc94f113441 100644
--- a/drivers/media/test-drivers/vivid/vivid-vid-cap.c
+++ b/drivers/media/test-drivers/vivid/vivid-vid-cap.c
@@ -931,6 +931,8 @@ int vivid_vid_cap_s_selection(struct file *file,
void *priv, struct v4l2_selecti
  struct vivid_dev *dev = video_drvdata(file);
  struct v4l2_rect *crop = &dev->crop_cap;
  struct v4l2_rect *compose = &dev->compose_cap;
+ unsigned int vdiv = 1;
+ unsigned int p;
  unsigned factor = V4L2_FIELD_HAS_T_OR_B(dev->field_cap) ? 2 : 1;
  int ret;

@@ -1054,6 +1056,21 @@ int vivid_vid_cap_s_selection(struct file
*file, void *priv, struct v4l2_selecti
  return -EINVAL;
  }

+ /*
+ * The chroma planes of vertically subsampled formats hold
+ * height / vdownsampling lines.  The buffer size calculation
+ * truncates the height while the test pattern generator emits
+ * DIV_ROUND_UP() chroma lines, so an odd height writes one line
+ * past the end of the buffer.  Round the height down to the
+ * subsampling factor, like vivid_try_fmt_vid_cap() does.
+ */
+ for (p = 0; p < dev->fmt_cap->planes; p++)
+ vdiv = max(vdiv, dev->fmt_cap->vdownsampling[p]);
+ dev->fmt_cap_rect.height = rounddown(dev->fmt_cap_rect.height, vdiv);
+ dev->compose_cap.height = rounddown(dev->compose_cap.height, vdiv);
+ v4l2_rect_map_inside(&dev->compose_cap, &dev->fmt_cap_rect);
+ tpg_s_buf_height(&dev->tpg, dev->fmt_cap_rect.height);
+
  tpg_s_crop_compose(&dev->tpg, crop, compose);
  return 0;
 }
--
2.34.1
