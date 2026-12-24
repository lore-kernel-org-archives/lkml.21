Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=117.135.210.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798078804;
	b=BCkxKwd9uZEIjReBg0w/RjaLsOlvn4D528kiKyqx53r9xRsAOT3RjVyF1Jn3eyQ1q8KR
	 AtKwf9UsZd3euQhOhi9sIRrc0ENm94uqu3OXY2KPZvzYDB6J4eQjvFtEshpo88QwE69/s
	 UxNhadlnDiliGcBFZqyiy0+c1g4p5kSeR8w82bVfqSXs7+rHdNG9D/LqiAwW9VIxTUa4S
	 zRAl0VWZp5MaTNdts1B1yiOL+yOgN6XHAMvnmGOWFVdtpje080unRRjkgJgmAlUIWN9Vf
	 WUhkxl8bMM0Ycqs8UCzUzGT1wFpnJ9I3Tg/Ts+wPY8PIRTKazg12QDCISunpK9fhSAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798078804;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-CM-TRANSID:X-Coremail-Antispam:X-CM-SenderInfo;
	bh=HnAm9gHWnAuBxTOY5mIRpxdZvNoscOBYTth5ThMvUec=;
	b=ERkLNMku0HDjv4Cg47pk5tafZcJrQ5Pq5NyYp9N8T3vlV6I0LIfsLIlTmwbDp3pYnWq+
	 lFoYQRiXzz4L1Z9Tp4J/Rp6/l90uXcGg7PrMXx3EtQyw16NqXp+q3wGcex+VZ+SlsqJIn
	 JGnP6MFiIP/sty2SzLwcCSk6b9vq2JByYiATD329QK5Vwm0dTSD7NTBjio1TauSJUlzn7
	 CnYNWeXFCRrMLDi2rZVYeVM0VAtJ7xRbNwvb/VQAFEmcj13+PejDw5q3ajYGGSiCzZwI6
	 FNKarhS/I2puC5/FvbIZckq1h7gxeST6kKaWnHj+Tla6emRnW0XBtrC1flBowcY+AkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eFF66oGV;
	arc=none smtp.remote-ip=117.135.210.5
Received: from m16.mail.163.com (m16.mail.163.com [117.135.210.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3DB5606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 02:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3DB5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=eFF66oGV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-Id:MIME-Version; bh=Hn
	Am9gHWnAuBxTOY5mIRpxdZvNoscOBYTth5ThMvUec=; b=eFF66oGVHvCZarZKTI
	UZTwxBf5SEwVL5LAj8uJp96z0KOrEe6fk2IMLY4E6q/WwBDixGKOvYVzfDm8lvBa
	1l8RHrPzwsYQ8e8wBFgDoOmihsDb6Uao5v+0eruxB7layp+FDXzaS8ezVG5SckTI
	d8ZH3gueq2BJDsw1LSadyIGmc=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-3 (Coremail) with SMTP id _____wDnjy85gSxrevh2Qg--.6861S2;
	Thu, 24 Dec 2026 10:19:37 +0800 (CST)
From: oushixiong1025@163.com
To: Alex Deucher <alexander.deucher@amd.com>
Cc: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Mukul Joshi <mukul.joshi@amd.com>,
	Peter Colberg <pcolberg@redhat.com>,
	Pierre-Eric Pelloux-Prayer <pierre-eric.pelloux-prayer@amd.com>,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Shixiong Ou <oushixiong@kylinos.cn>
Subject: [PATCH] drm/amdgpu: Respect P2P when pinning buffers for vmap
Date: Thu, 24 Dec 2026 10:19:36 +0800
Message-Id: <20261224021936.111869-1-oushixiong1025@163.com>
X-Mailer: git-send-email 2.25.1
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
X-CM-TRANSID:_____wDnjy85gSxrevh2Qg--.6861S2
X-Coremail-Antispam: 1Uf129KBjvJXoWxWF4kCr1fJFWxZFyftr13urg_yoW5Ar1kpF
	WSqw13Gryjqry2qry3Ca4vq390ya1fXFy8GF47Jw1S9F15Xrn8XFy5JF1a9F9I9F429w40
	qF9rK3y3AF1qvaDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x07jYfO7UUUUU=
X-CM-SenderInfo: xrxvxxx0lr0wirqskqqrwthudrp/xtbC4hlUY2ssgTlXlQAA3x

From: Shixiong Ou <oushixiong@kylinos.cn>

amdgpu_dma_buf_vmap() pins the exported buffer with
AMDGPU_GEM_DOMAIN_GTT | AMDGPU_GEM_DOMAIN_VRAM, leaving the choice to
amdgpu_bo_pin(), which narrows the domain to bo->allowed_domains.

That ignores attach->peer2peer, which amdgpu_dma_buf_pin() already
honours: a buffer exported to an importer that cannot do P2P ends up
in VRAM. Such an importer only ever reads the buffer through the CPU,
and a VRAM-resident buffer is reachable through the PCIe BAR alone.
That is slow, and reading it back does not reliably return the current
contents: on an AST2500, ast sees zeroes for roughly a 2 MiB span of
the Xorg scanout buffer and scans out black bands where the desktop
should be.

Select the domain the same way amdgpu_dma_buf_pin() does instead.
Attachments that support P2P keep VRAM, everything else falls back to
system memory.

Tested with an AST2500 attached to a Radeon R7 340: ast imports and
vmap's the Xorg scanout buffer, which now lives in GTT and no longer
shows black bands.

Fixes: 08fb45446ebf ("drm/amdgpu: Pin buffers while vmap'ing exported dma-buf objects")
Signed-off-by: Shixiong Ou <oushixiong@kylinos.cn>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c | 20 ++++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
index bbe518757907..42c51a7ef83b 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_dma_buf.c
@@ -362,14 +362,26 @@ static int amdgpu_dma_buf_vmap(struct dma_buf *dma_buf, struct iosys_map *map)
 {
 	struct drm_gem_object *obj = dma_buf->priv;
 	struct amdgpu_bo *bo = gem_to_amdgpu_bo(obj);
+	struct dma_buf_attachment *attach;
+	u32 domains = bo->allowed_domains;
 	int ret;
 
 	/*
-	 * Pin to keep buffer in place while it's vmap'ed. The actual
-	 * domain is not that important as long as it's mapable. Using
-	 * GTT and VRAM should be compatible with most use cases.
+	 * The buffer has to stay in place until vunmap() completes, so pin
+	 * it. Pick the domain the same way amdgpu_dma_buf_pin() does: an
+	 * attachment that cannot do P2P only ever reads the buffer through
+	 * the CPU, and a VRAM-resident buffer is reachable through the PCIe
+	 * BAR alone. That is slow and, on some bridges, does not even
+	 * return the current contents of the buffer.
 	 */
-	ret = amdgpu_bo_pin(bo, AMDGPU_GEM_DOMAIN_GTT | AMDGPU_GEM_DOMAIN_VRAM);
+	list_for_each_entry(attach, &dma_buf->attachments, node)
+		if (!attach->peer2peer)
+			domains &= ~AMDGPU_GEM_DOMAIN_VRAM;
+
+	if (!domains)
+		domains = AMDGPU_GEM_DOMAIN_GTT;
+
+	ret = amdgpu_bo_pin(bo, domains);
 	if (ret)
 		return ret;
 	ret = drm_gem_dmabuf_vmap(dma_buf, map);
-- 
2.25.1

No virus found
		Checked by Hillstone Network AntiVirus

