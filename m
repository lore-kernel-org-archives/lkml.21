Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634453;
	b=l/EL1/LKT1brmmKNa1+5jSIzdydAeQMgfR8NS0daI7rxOg85NtjW1Avr7JMaI1xxaTmZ
	 9VW3NkgnmfjORPa3diFDCnTsKHM+JQNmWjnbc+dkARrE89f0WOJUYeJCJCk2KDyLG3vRu
	 0a65Yytifq9h07JUNdVTh5mgmOZ57b15VYvQCY7W1xaJsAHUrN8KFptXmOFzzkOSwcgjz
	 180WK3Di24qxEqZ5R0g0DJ8rB/RRpnNdA54PRhwUODqP1qeAiq+PorLpqcgcLJa+5cx4k
	 cXpe6ogEeI+DDLhCf1v0JN13mSKW6C5T67xfMRAWNPmPCnDkb4UiIv7xCGvpf0pcHiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VKlkcZPVlX3Xk155OckgBRPZOzL8nlAy7Rs4DF/RGhw=;
	b=YDZAjNN4pZM/9JxFZd5honbVSUYWvHHc2kHiuptTkdJsFDljPM7YGq4iE+NU9sN5qTgW
	 15LzLLiraA7NytNcCoK/HZpjRAkZ8AkMLvG25vKuEVtQUKZAaQnPJ4o1+qVtXxzKLqAjp
	 gQJkhIhs4LShLZevYgpS9y/iDIEuNq01gSkgNnBFpQLBGIrSrhE4PL1c7gaynzNejxotb
	 /2EDWtffII0OB3wNRK1VwHEVJVTZQLMITBSzicAgS0kPxp1qDtvkoWVNTj40JPzquj5hH
	 /jQ/WYzNYsFtpc+e/P1ByjBQoIeqf93NhHCMMdokc3VsSltsOZRhpKK0wRaeQ/eF2kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIuWHuXe;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD16F606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:54:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD16F606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIuWHuXe
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4ec2f1f8ebcso1578202f8f.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:54:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797634451; x=1798239251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VKlkcZPVlX3Xk155OckgBRPZOzL8nlAy7Rs4DF/RGhw=;
        b=lIuWHuXeSHbT1uiYGFxAKCNhAKTQQ61WbrcVQ039CNTQAMRdYYc+dTUAok9OdxChwn
         jIug8gy5fkn7mjf9dkzhq44Q3AwbyGC9PTSyVuHn4ZsOiX/O4M/QwLvjX5VNcDXtpQuS
         OYptTiMD+mP0OQPCJZGw/fXes3nsT+BqVt/+o6YAyl7YdCn+D6whiM3XNgZxaX141EUQ
         U8iJZ9jDfUI6zexNZaB/Oil/TTOiiuqE1ZzIgZdXrX183CT2A2ONkTY1dp6n5luBi5C9
         hyKeHXqCk2QrL1XpNhXn78Z+O85w6TwMXW3kd15DD8LsaaSws/wpHm6zlX+DX2tiDC63
         QrrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797634451; x=1798239251;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VKlkcZPVlX3Xk155OckgBRPZOzL8nlAy7Rs4DF/RGhw=;
        b=nxqFeGZ7bBPSeTlaB+xl2nXG3iAs0N/5xJXKRGghYN7o3T7mfTwfzGMW/09i9pFa4W
         0MO9nFHubK0uSVBiwt7Efrd6qugMsnXXp8TYhh1uLBM8AgXBfLMOBbSheC8IIFMvkbGy
         uPQRYPP4XO68Fcp0e4GwpvP07u2RGKv0TRCjUr20pOwjcW/6xMLP6Mb9GJ8h2cB2vCoR
         F1aJ0ZQ5GXWIOcPEifQWDilPK/wVWsPup60n7ADfvWihX8LV+uKzvUvRP6irU+iIbnpK
         yC0Rs5CbKyTAE1HxEr5XCDWrEMGuawqrxZUMSF1cxeqhFOd0zK4AfWo/0O45L7GqO6q2
         jLPA==
X-Forwarded-Encrypted: i=1; AL+hErH6wkXIvywGca5OOVK5AtlqkNkXkASCVIj5lUXFzQKpXPyRygTP9z+0G5bm4NtCi9W1jHDBTi6YRQZgrZE=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7WPJcBzae8Fu1viydw2SahTz9WoF80U+ZFiUSarVBjo3vxml+
	6yEKa5tKLHJ6O7Oc9FoT0QqapUrZoErYGYFCCQG/Y5jMor57o6zuS6uZ
X-Gm-Gg: AZFdTZe+fBxMuxgUviatcolDklyHidg7h62dyl2EX1jYWvR3lI+yshe+UDNYL8iZCG4
	kT/zCtj3kytZ+/W8SMd4Pwl3FCuRYCwaYqxpbWxk0JUHwd6hpsGik6dy2V7JeSx9aeavsnhkfht
	BTnhc/rgWATLg1zHSCud+JFDZEc2KbXK6amKL9VGJPBZBgOiBUbEdsuTJRJ+GoQiL/Nw3zkWE4b
	euZf7c/y4I6GvE7MtRLp3IPsYo0ReLOoe+dwyeUtX5AywBI6O6ze2mQvohJ4w4lma/12IW8AyOt
	ygEK1MYl6JR9uL4EEyA/rIgWNPbv203iP2frEa7DmIuvSOjpkP0ymymJpadA7XFedBD/QMKWcVZ
	eIs0a2Xvn3NkAknkxtMEftaKLEnVc6WAHVsIdrPJLGPSKGwXGlM9Qy5tNLZRwe1ZE8e1P0KLW0i
	PnrDcFOZYuwxpgMEd6JSDgoLJpEiFTc+PrISjx8FXGz0RDN0Lo6SStZW6q3jL7IHMCpb3YugYEF
	LfwOb2cYHCDRUhNyrpFudwb5GJ6OESjz1llHZcAUght14dMwjn5uMaG9pJUDaaecyrD9CKSkwFc
	cOTB3wxj/cAQn/zerj9uBIOrcmhzH5Npc8gFTQegZd89rw7KyKC0iuQ4vUjVc+ZZhqgE
X-Received: by 2002:a05:600c:3e12:b0:4bc:9068:fc5b with SMTP id 5b1f17b1804b1-4bda5f4fe9amr71467095e9.17.1797634450854;
        Fri, 18 Dec 2026 14:54:10 -0800 (PST)
Received: from A-WG-LC.cubic.kz (cubic.kz. [92.38.30.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c32805bsm21356291f8f.41.2026.12.18.14.54.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 14:54:10 -0800 (PST)
From: ALEXANDR USTINOV <alexandr.v.ustinov@gmail.com>
To: Mehdi Djait <mehdi.djait@linux.intel.com>,
	Michael Riesch <michael.riesch@collabora.com>
Cc: Mauro Carvalho Chehab <mchehab@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] media: rockchip: rkcif: set dummy buffer UV address for single-plane formats
Date: Sat, 19 Dec 2026 03:52:37 +0500
Message-ID: <20261218225356.592164-1-alexandr.v.ustinov@gmail.com>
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

rkcif_stream_init_buffers() derives the addresses of the additional
planes of the dummy buffer by looping over pix->num_planes. For
single-plane formats (NV12, NV16, NV21, NV61: num_planes == 1, but
cplanes == 2) the loop body never runs, so
dummy.buffer.buff_addr[RKCIF_PLANE_UV] is not written.
rkcif_stream_prepare_buffer() handles this case for regular buffers by
deriving the extra planes from fmt->cplanes; the dummy buffer does not.

struct rkcif_stream lives as long as the device, so the stale value is
whatever an earlier session left there. After a session with a
multi-planar format (e.g. NV12M) it is the UV address of that session's
dummy buffer, which was freed in rkcif_stream_return_all_buffers().
When a later single-plane session runs out of buffers and queues the
dummy buffer, the hardware writes the chroma plane of the frame into
that freed memory. Before any multi-planar session the value is 0 and
chroma goes to DMA address 0.

Seen on RK3188 (DVP, out-of-tree SoC support on top of this driver,
mainline stream code unchanged): one NV12M session followed by an NV16
1920x1080 capture with v4l2-ctl overwrote ~1.2 MiB of page cache with
chroma data (a contiguous physical range inside CMA), resulting in
segfaults of unrelated binaries and a crash of PID 1. Reproduced three
times out of three; with this patch the same sequence is clean.

Compute the plane count like rkcif_stream_prepare_buffer() does and
clear the dummy addresses before deriving them.

Fixes: 501802e2ad51 ("media: rockchip: rkcif: add abstraction for dma blocks")
Cc: stable@vger.kernel.org
Signed-off-by: ALEXANDR USTINOV <alexandr.v.ustinov@gmail.com>
---
 drivers/media/platform/rockchip/rkcif/rkcif-stream.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
--- a/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
+++ b/drivers/media/platform/rockchip/rkcif/rkcif-stream.c
@@ -105,6 +105,17 @@
 static int rkcif_stream_init_buffers(struct rkcif_stream *stream)
 {
 	struct v4l2_pix_format_mplane *pix = &stream->pix;
+	const struct rkcif_output_fmt *fmt;
+	unsigned int planes;
+
+	/*
+	 * Single-plane formats still use separate Y and UV planes in hardware:
+	 * derive the UV address as rkcif_stream_prepare_buffer() does.
+	 */
+	fmt = rkcif_stream_find_output_fmt(stream, true, pix->pixelformat);
+	planes = pix->num_planes == 1 ? fmt->cplanes : pix->num_planes;
+	memset(stream->dummy.buffer.buff_addr, 0,
+	       sizeof(stream->dummy.buffer.buff_addr));
 
 	stream->dummy.size = pix->num_planes * pix->plane_fmt[0].sizeimage;
 	stream->dummy.vaddr =
@@ -114,7 +125,7 @@
 	if (!stream->dummy.vaddr)
 		return -ENOMEM;
 
-	for (unsigned int i = 1; i < pix->num_planes; i++)
+	for (unsigned int i = 1; i < planes; i++)
 		stream->dummy.buffer.buff_addr[i] =
 			stream->dummy.buffer.buff_addr[i - 1] +
 			pix->plane_fmt[i - 1].bytesperline * pix->height;
