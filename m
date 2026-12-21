Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797832202;
	b=5kxmGKchYKg7w+VGsdoMQrhssO2Kr+b9XFap4AvAFY6MwkbrfovVF2Qc/JJhqTdp5Ru6
	 oV9XTPch1Lju/taCzk0pWbNu4HjbRkHFoy7azNEWYiMaQUIqMFGzLhhYOiyB9kcmDIu1l
	 QH9Nhmpf6bLOqPZ4y3RmKw3EKkgmlUIi+7ugWcxxyZ75LEHE5hFzxamkYKRmtq43DLL/I
	 023lv+T/rt8yndRyiLi0ETlkrKnlrh55VXvyXv7GTQKIwzuxJpnwNeWPb30jUdvy9N7L8
	 SkBHPeqI0T/S9tyDOyLznGmDwqKph71XhOrbU8QjWYClGJPPTH3WzCihzWW6f4bgCRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797832202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hjStRDQi1QwWM9dHQp7vJ47cxsniNTfuUWNzZCAK+BA=;
	b=m2JuSZkjckLkiBkJT15yxhJ3z9mzcA7JwVk1yfiqQT4xGZwPFL/PbmrRjXa8g5LJDoyG
	 L6ixFX8c51yzNHmShwWRjRgqJXzoQ8lwWfIPMXAmTMPvBnSHfytBdFtMzHbX2MuyydWxl
	 +UvRQbKrb+KwRMnmadAWLg+b+2ez942dE3jg+vFbrRn7mgGbYyLYWbE5WToYtJ3rCJrVs
	 qWGhwep/f0lc+RMyFR7kCbQVk+2LEH4UkwqySwZkEAh80dyJsFORtnvd2DYzQ0dD4sN0K
	 Y5lXZZivy3mLQ9hkOJvP0uKpZ5rGPge92lMYwrSDcuxC4Rnimr9LVSccMFC6UStYLqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PawW0i7I;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F16BC606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:50:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F16BC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PawW0i7I
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so3624748c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 21:50:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797832201; x=1798437001; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hjStRDQi1QwWM9dHQp7vJ47cxsniNTfuUWNzZCAK+BA=;
        b=PawW0i7INOGdlHjnGAy6qd8bvLi5obmOmQLOKoAkj30lhJUH1wDXmUzyg+ZfWOkwDA
         b2jF08SKXwEVayucfYrkC4ZKU4KN32kAfG+jCq5wUH5BaMJ/LJ68UevRM0xDrML/CT46
         RTq9YRUROyj7Vd3+irPgNYrgNzGO6as5PZY+iTkj4I/gmjy3I9Bftr004UHGItMRH+Cq
         dk/pF8DpnO1+xubd0zqZufUIkVr4Y17S/ono0tUa8hnJuOx6MROAflWG+bKotqrxEXIh
         XH/P/07xV/9xqDnxRg6+Q03qa/+pX5Ds9cmkH0SbDlZmC0fGzVdC42+b/xdNgVtwnq1C
         DBeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797832201; x=1798437001;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hjStRDQi1QwWM9dHQp7vJ47cxsniNTfuUWNzZCAK+BA=;
        b=s5annLxk8HGSf9Ocd88E309hpqrQxI7bmg1VF/FYlB2DF7M0QU6IpD8Zv7AgD7Twy4
         H59P0SBvQTl9mGSj57KQ80VBzjNfesYlRUyrUO8BAnBVwvpA6nc4rf8TKHnirKkOM87m
         SoTyluzynAKDR3zTiD35iMjpEuf9z4Li3zu2SClCTKDhE/RtmOC0tspuBRpZKA7TvzYs
         Y+XdV9/C3rBSeZ37u9bWbw4vvu9e7FcdkWnILvo2Iqu/KGWKDOyEQHSPkbFeF7lfA/KN
         MDTvcT4ujL7AqPUFneDhGUiRgETk1j5Cf0HWWAcIvVWPa8RVOd55wUEmmDeDfxSCG1H/
         PsZA==
X-Forwarded-Encrypted: i=1; AL+hErH/kStynGduCtktIFM/OpwBzOSjy6ztMU3hQE9YG0Z+t7xqDfRtdG+NKPoxEmq54SBibENIioxKJmiVniI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFD+j8y/K/mVzT2Fjc7G1qrFK9BgdjCyobAaE2YhfuLQF4DiQGH
	bPjbe/P/2joL1b50H9MktFdOgJMsNN685CSRfnSbGeLZqn9sT9SFVobO
X-Gm-Gg: AZFdTZesXjT/Q/cXY1qIWUKc01f4PC2W7MNySIQ13wbG+dYOLOKiuGSHJ3f42CpLW2G
	3s8pj25Lvsil8wTtofQnBkC1akWvro36dg8UP/aDvgOQAS4pi3BVrCdUnZ2qapmV7UgWB3WpkIQ
	Gx5uW9AgrpRjhpgx362kbX4A/EK59ghqYu/w/RfqSgYz0RA6iiLJhBaptL86fRnV1r6bjBzuA/P
	VZ34qV1yw1fCdTB5N0lWFMynFZ3yTQsauEta9qPQN58LpMCIBSGE0GqfCKXImFMMms1aAshXf12
	oUz3WgcSNuMY04Ml8WZyAjsi+lW6YO3+uxZ4pr1nFM19bSoqgUNw8zg+ZSQMoW2gvZVxuAHO6E+
	sIBE3A14Nb4gaQzYtarFXhv/9kSF9FWyB8i4TeV51+qLVSVfEmsRzJtxs3XcNNaKuFE/3GquiLV
	dyVVXpLifrjlex4eulOClN/RtMaFFHCe7peFrMEKNr44rv+qqHAwFHbESOv7EEE+W21r073c7xr
	7Z9GQ8xwDxCrz5SZ8UGUO0G38mIVnrqTl6XY6MvawXB3bMLawlNijudX3l4Rh5re9O1TLI7Gj4s
	gnxqjVGkdMEtlBr0tGnQL4jSwgZoK+qnzed0rPVuFc5vIrnqKLwgrNqKuivvryMlKerAeVwJsKd
	xkidVlzvFwJ2X02OsCIH+e7p0H3/iPeNbG3M=
X-Received: by 2002:a05:701b:4192:10b0:1c4:b62b:d6c4 with SMTP id a92af1059eb24-1c4b64a7abfmr2694702c88.25.1797832200847;
        Sun, 20 Dec 2026 21:50:00 -0800 (PST)
Received: from hyeonjun-ThinkPad-X13-Gen-1.. ([58.103.2.201])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c1601896besm20471470c88.12.2026.12.20.21.49.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 21:50:00 -0800 (PST)
From: Hyeonjun Hong <hyeonjunhong330@gmail.com>
To: Andrzej Pietrasiewicz <andrzejtp2010@gmail.com>,
	Jacek Anaszewski <jacek.anaszewski@gmail.com>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Mauro Carvalho Chehab <mchehab@kernel.org>
Cc: linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	stable@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: s5p-jpeg: Do not read past the source buffer when parsing tables
Date: Mon, 21 Dec 2026 14:49:45 +0900
Message-Id: <20261221054945.67284-1-hyeonjunhong330@gmail.com>
X-Mailer: git-send-email 2.34.1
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

On Exynos5433 the decoder reads the Huffman and quantisation tables and
the SOF0 and SOS headers from the source buffer again in device_run(),
at the positions that s5p_jpeg_parse_hdr() stored when the buffer was
queued. Nothing limits these reads to the buffer:

- s5p_jpeg_parse_hdr() stops as soon as it has seen the SOS marker. If
  the marker is in the last two bytes of the buffer,
  exynos4_jpeg_parse_decode_h_tbl() reads the SOS header length, and
  then up to that many bytes, from behind the buffer.
- The SOF0 length is stored without checking that the segment fits in
  the buffer, and exynos4_jpeg_parse_decode_q_tbl() takes the number of
  components from the buffer again. The buffer is shared with
  userspace, so that number can differ from the one that was checked
  in s5p_jpeg_parse_hdr().

Add a helper that sets up the reader for a part of the source buffer
and limits it to the payload, and use it in the four functions.

Fixes: 6c96dbbc2aa9 ("[media] s5p-jpeg: add support for 5433")
Cc: stable@vger.kernel.org
Signed-off-by: Hyeonjun Hong <hyeonjunhong330@gmail.com>
---
I do not have an Exynos5433 board, so this is not tested on a device.

What I did check:
- A userspace model built from the unchanged function bodies with ASan.
  With the SOS marker in the last two bytes of a 4096 byte buffer, and
  with an SOF0 segment at the end of the buffer whose component count
  is changed after s5p_jpeg_parse_hdr(), it reports a read behind the
  buffer before this patch and none with it. A well-formed header gives
  the same register writes before and after.
- Compile-tested on arm64 with COMPILE_TEST and W=1.

Found and fixed with the help of an LLM (Claude) while reading how media
drivers use the OUTPUT buffers they get from userspace. I went through
the code and the results myself before sending.

 .../platform/samsung/s5p-jpeg/jpeg-core.c     | 52 +++++++++++--------
 1 file changed, 29 insertions(+), 23 deletions(-)

diff --git a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
index fdc9d7e0be66..12edd87ce457 100644
--- a/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
+++ b/drivers/media/platform/samsung/s5p-jpeg/jpeg-core.c
@@ -762,6 +762,22 @@ static int get_byte(struct s5p_jpeg_buffer *buf);
 static int get_word_be(struct s5p_jpeg_buffer *buf, unsigned int *word);
 static void skip(struct s5p_jpeg_buffer *buf, long len);
 
+/*
+ * Set up @buf to read @size bytes at @offset of the source buffer, without
+ * going past its payload.
+ */
+static void exynos4_jpeg_buffer_init(struct s5p_jpeg_buffer *buf,
+				     struct vb2_buffer *vb,
+				     unsigned long offset, unsigned long size)
+{
+	unsigned long payload = vb2_get_plane_payload(vb, 0);
+
+	offset = min(offset, payload);
+	buf->size = min(size, payload - offset);
+	buf->data = (unsigned long)vb2_plane_vaddr(vb, 0) + offset;
+	buf->curr = 0;
+}
+
 static void exynos4_jpeg_parse_decode_h_tbl(struct s5p_jpeg_ctx *ctx)
 {
 	struct s5p_jpeg *jpeg = ctx->jpeg;
@@ -770,21 +786,15 @@ static void exynos4_jpeg_parse_decode_h_tbl(struct s5p_jpeg_ctx *ctx)
 	unsigned int word;
 	int c, x, components;
 
-	jpeg_buffer.size = 2; /* Ls */
-	jpeg_buffer.data =
-		(unsigned long)vb2_plane_vaddr(&vb->vb2_buf, 0) + ctx->out_q.sos + 2;
-	jpeg_buffer.curr = 0;
+	/* Ls */
+	exynos4_jpeg_buffer_init(&jpeg_buffer, &vb->vb2_buf,
+				 ctx->out_q.sos + 2, 2);
 
 	if (get_word_be(&jpeg_buffer, &word))
 		return;
 
-	if (word < 2)
-		jpeg_buffer.size = 0;
-	else
-		jpeg_buffer.size = (long)word - 2;
-
-	jpeg_buffer.data += 2;
-	jpeg_buffer.curr = 0;
+	exynos4_jpeg_buffer_init(&jpeg_buffer, &vb->vb2_buf,
+				 ctx->out_q.sos + 4, word < 2 ? 0 : word - 2);
 
 	components = get_byte(&jpeg_buffer);
 	if (components == -1)
@@ -811,10 +821,9 @@ static void exynos4_jpeg_parse_huff_tbl(struct s5p_jpeg_ctx *ctx)
 	int c, i, n, j;
 
 	for (j = 0; j < ctx->out_q.dht.n; ++j) {
-		jpeg_buffer.size = ctx->out_q.dht.len[j];
-		jpeg_buffer.data = (unsigned long)vb2_plane_vaddr(&vb->vb2_buf, 0) +
-				   ctx->out_q.dht.marker[j];
-		jpeg_buffer.curr = 0;
+		exynos4_jpeg_buffer_init(&jpeg_buffer, &vb->vb2_buf,
+					 ctx->out_q.dht.marker[j],
+					 ctx->out_q.dht.len[j]);
 
 		word = 0;
 		while (jpeg_buffer.curr < jpeg_buffer.size) {
@@ -868,10 +877,8 @@ static void exynos4_jpeg_parse_decode_q_tbl(struct s5p_jpeg_ctx *ctx)
 	struct s5p_jpeg_buffer jpeg_buffer;
 	int c, x, components;
 
-	jpeg_buffer.size = ctx->out_q.sof_len;
-	jpeg_buffer.data =
-		(unsigned long)vb2_plane_vaddr(&vb->vb2_buf, 0) + ctx->out_q.sof;
-	jpeg_buffer.curr = 0;
+	exynos4_jpeg_buffer_init(&jpeg_buffer, &vb->vb2_buf, ctx->out_q.sof,
+				 ctx->out_q.sof_len);
 
 	skip(&jpeg_buffer, 5); /* P, Y, X */
 	components = get_byte(&jpeg_buffer);
@@ -901,10 +908,9 @@ static void exynos4_jpeg_parse_q_tbl(struct s5p_jpeg_ctx *ctx)
 	int c, i, j;
 
 	for (j = 0; j < ctx->out_q.dqt.n; ++j) {
-		jpeg_buffer.size = ctx->out_q.dqt.len[j];
-		jpeg_buffer.data = (unsigned long)vb2_plane_vaddr(&vb->vb2_buf, 0) +
-				   ctx->out_q.dqt.marker[j];
-		jpeg_buffer.curr = 0;
+		exynos4_jpeg_buffer_init(&jpeg_buffer, &vb->vb2_buf,
+					 ctx->out_q.dqt.marker[j],
+					 ctx->out_q.dqt.len[j]);
 
 		word = 0;
 		while (jpeg_buffer.size - jpeg_buffer.curr >= 65) {

base-commit: fe39b5f0500489dd8ee38ba4ad149ce3d081f4fa
-- 
2.34.1

