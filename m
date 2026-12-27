Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798364999;
	b=WGo807pK3rO8KvAVjFS9I7IZU2dg69awVfAUUfVnNi4hIYWnC2HKk54FA5r8cEZ2xhRQ
	 kUZ6zX3NDVrbJnxcrQtqisUENBgY0xLLAZPK/PCaOlHm1zXlYJzmjQkOnt/krvCn2n3TX
	 Bt4u8OkUti82tSlnu9Xloy+/8KvEWIHTOR5ZfcggpRRo4yCJHsvV+5xnCofNo5/WMV+mb
	 3JIKsRWJ6lTJZT5RpwGOrjJivqMHaW/9hF+m+T9SyZMNLFBYM/ZFFZCS91uoBjpewGvGX
	 Fyi9aO8dLxLBS4vcN6/9mZkTFaWFV2Ge8gfzlj8iVou4+54ZyrKEAe3uWk9FFbVcx8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798364999;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qmIM79tuSgVlwzJgsgxPbTI/jyLPzelAoPOuVmw9Fkk=;
	b=C7VIGCIFFjPW9qSiMq5ZP1gHjkgEERDWBe/BKrxZQirAgktvQEcXGqCVEkiRciFHH0+m
	 d8XEJWZGSLa94ozX8sz+SGPGrR7lmkqvdtKi6Q64Igqhy9onvMrRkHwQLt4dCpU1AzVal
	 Ebt6QE3ZPrZze7ewAvFgoRCJfTdIlXiVKcPSCYYI5ccWIS4SEyNMuieWWlGkZ+WUNgX8J
	 PDh1p/vJ5OXY4SBsHgIGneToefOt0CzN5A42Gj7JWSyXRRKd/P3tZ1ulxNMZtQDRl4n09
	 Rhka1gCNPfcR1r2HASKERkgDDXq3Spb6a3Zf9UIT4dHo95tIXFiXmdEWYnqsX4wYP0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TxFvqtf8;
	arc=none smtp.remote-ip=74.125.229.136
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E578D606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:49:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E578D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TxFvqtf8
Received: by mail-dl2-f8.google.com with SMTP id a92af1059eb24-1d77971d06dso68754c88.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798364998; x=1798969798; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qmIM79tuSgVlwzJgsgxPbTI/jyLPzelAoPOuVmw9Fkk=;
        b=TxFvqtf8LUu5YtdKUNlHhTpkbZUehG5jPCbPaZBv2KNgFVfnVGeNjPV0FES1Q7kA7i
         ZGtvOGne7ufKziAogWWaoJPvxVSztZ4EUogZwfAHVkXjWgMtdGB3qZUiJfrfEf8VpPTw
         598K3MP0QCasXn+rBXmArDCFqSg5HF66t2uyGnO/7dfUPF46ZgGYVbcYVAkVvr9v3ht9
         vgYEmzgct4TWFmYDux9tUujIrYOFIm4g4TvvpZBeI+HRVDe6qvIFbdP2u3sOKlJBJt0V
         krSHnoDE1memP8LhEdyljVEOXEMuW6ndzCkij/NafyRpSwjRQcx1LJ7ZtTbRmprciIBz
         hQxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798364998; x=1798969798;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qmIM79tuSgVlwzJgsgxPbTI/jyLPzelAoPOuVmw9Fkk=;
        b=CU/OHs+6TqKupB2NCg8XmkSakmmqwkLSX8YUkEOxSIThtlq9nfazgZBcyaQDG+HStv
         dey/CP2Zsc3a46veCv4AsdxkLt/SnZ/iUSWW9FTEE8y42OuL3OgKCA+iHEIu4WfKqWv9
         APLZgpgJGXNwmelVwBiVxan8G/L4HA7zKUSSwTw1AfPOM7zYwOgwfiQmgRqBr5DdgKkj
         LCuKqaAHAjbBmXyyK9Trzn+RM+StK+Ej9NeG87BbUQg+DpW965yIqPty9EVYRwne6Q5h
         aPA/fgdr2flHq3dpUdl3CsemWOp7a5o0pJmVYc/hE929NmXlumjShKguMNP5pAyFvvEr
         Vkgw==
X-Forwarded-Encrypted: i=1; AL+hErFq/rEEWKPW3dyKvS2cFAm7o8qOLAASDQ2LqoqVplJ8bcsYp/LSC1zMQTqcLXONdIKKeIBOkf+/1vRAGIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGyOjak62vrW9MIxssuiZA1NVfvnAVU9iJkw1t6FdNRg/6qxtX
	nCYCalos/6bNhkafTdgdelr1Yor5EcOIaQKonzSeA+RkpOWAnrBYoQ5vvulKUi1fiS3S/wlM
X-Gm-Gg: AZFdTZe+tKFiGYhgubHDXchRlBTWDXurGjr+5b3rKcHPAkyI9y3brp7DBZkedI5eUnU
	RaAhqCsE11Nt+uAosPhl0Q0J6OASc8t/rvd8NUPRPi+OqJSFGrZ/ePqe8rp6DbUZnd0yjxEKe12
	0PY2OpmXa0kZkm0Il7snmfhaIyHTimMTIvod+ZyyZBUh6/vFPLYBs1mA6b3Sf7qWkWPvcrmL21y
	pCHjQ75N+dvmxp+MnQWR97JrIZ1wY/FbpXwGQNTEXMKkvQoXczvLustxnbkuFgm85V3t252NCMB
	Og9o/5sEZESD6tbHnlfxU882oBt2Bt/jblH7u3qM2QNaoW2zxLltTCKvF74fJP41XBX2Q20PYwK
	Vaxt3RtaHTD+DpTS1MWcs/3HXZNI1/8zQYnLBPaPbxQQxpztpt9Rp9weU2ziAH3oeHUX1GtM9rf
	N87cKK5GecLlTTzSQriab0VoSANK39htM888HDycYk3gmnOKj6UEmDpfF6vHXdNAUXLj9Y7eT+0
	oKZGC+atWNsSpWqibUDjvRM5nUgIumlRrmtOdfD+UvJL9srGadfYmq9/YTePLxuittAvFa0ksD/
	FBuSYF+qoWcuQ8uR4H8+xtmQDxZr9pTYNCQnyw9q2OSK2bjvBI/BuGrJ8ZBwXRFixWl2x+V2sdG
	qba2Wk9ygkOk=
X-Received: by 2002:a05:7300:d507:b0:38a:7bfd:91 with SMTP id 5a478bee46e88-38b182a904amr25049417eec.13.1798364997760;
        Sun, 27 Dec 2026 01:49:57 -0800 (PST)
Received: from navy ([38.114.93.92])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2cc2384esm25109497eec.9.2026.12.27.01.49.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:49:57 -0800 (PST)
From: fl <navyi0206@gmail.com>
To: linux-media@vger.kernel.org
Cc: mchehab@kernel.org,
	hverkuil@xs4all.nl,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] media: vivid: round the height down in the selection/crop path
Date: Sun, 27 Dec 2026 17:49:51 +0800
Message-ID: <20261227094951.976-1-navyi0206@gmail.com>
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
Commit a2ec28dd2a88 ("media: vivid: round the height down to the vertical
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

The media-ci review of that commit already flagged this as a pre-existing
issue ("dev->fmt_cap_rect.height can still be mutated to an odd value via
VIDIOC_S_SELECTION"); it is the fix for CVE-2026-139027, so this is a
bypass of that fix.

Tested on v7.4-rc6: the reproducer above triggers the KASAN splat in 3/3
cold-boot runs on the unpatched kernel.  With this patch the C reproducer
runs twice, G_FMT reports 320x16 instead of 320x17 after the S_CROP call,
and no KASAN report is produced.

Fixes: ddcaee9dd4c0 ("[media] vivid: add support for single buffer planar formats")
Cc: stable@vger.kernel.org
Signed-off-by: fl <navyi0206@gmail.com>
---
Changes in v3:
- Fix the commit reference hash length and rewrap a long line as reported
  by checkpatch.
- Use stable@vger.kernel.org in Cc as reported by the media-ci patchstyle
  check. No code changes.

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

