Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023740;
	b=NK9+eNqupYtsQDitqd4A+lqkpWzYZgmyjMNwzsLUVDC1xcRMwS6PSbccAoTHmXE8PzcU
	 E30hZ1sgznjetghLuQ7iqo2um2EoosBSNrmtJKoTsJcWs/ah/yEOyf248hNojZ1dzk6YE
	 HkljVDC5uoFEiWJmS3QrkVNYyDdAzFXuAj9mxu6Vqe2hlnV9lUV1kLOTKfx7in9BSXefD
	 r1kMOGKoRQ/6zL1+7hFb/mbFn2drNKoUDqC05Aq23cRN/jsAJYO+tYp+tw+1VfwcBciiy
	 P4+9jqrPb8dcPOTYVqQFYsdG/LozOCdfAlrdlWGpz8DgUnO4/YN0tC4KPZPicfeCIYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gUt07cD3hFGLuU4nIej70WZineX6NCKl45nXXQnVeFg=;
	b=o7Lpa6arhKIsiFFMajzDgjaVZNr05LLnGOIT757aKdDSlrCUXfQfayCh0/Pfg3TJj4km
	 qWO57WHoAn/uaP1rw7z8FIHZqejnb1diywqkQp5gAQd8YuDyftU4a9vMpr80wVg5Zfr2Y
	 otG5qQiQKmBYDucQJOuWHDZ8N8RZPDvX6VGoAzz3sjVkUAJuDPVSvITSiJNHQL2qKv6Up
	 NlnYIFwQY8Bdm/VK0d2Y6ETK+e4fIALjHxNPu8sE18Vu/TzcaznS0OjJ+rS7F42NyrD+m
	 8hPKb4yB1HK7BOKfNXwXkjPyro4Xjz8goJAJO0dncy5IqoM4V1o8MX8UEpirQuHGgNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAisffG0;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219B4606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:28:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 219B4606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KAisffG0
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f03920c477so85431315ad.2
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:28:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796023739; x=1796628539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gUt07cD3hFGLuU4nIej70WZineX6NCKl45nXXQnVeFg=;
        b=KAisffG0elKyXUUtMfg5xoKdE98q4iMYAEnKQLRx6AQPW1fIl1f288Aasf5g/o2XSi
         YM2QxxCCoRNGknCCoXoR3r4Buib3ZCGeCP2e1XrzeO+qj/7guxejGZZeEXvWraSJOyTw
         zEomi9z0MU2LAf/7of/P74mazzAG8Upyg1dhyYfR4alwSRQMf7O6MzJtiWA8N2KprOJD
         vwdpK69QjZr75blQ6R+BGN4eyJcaPzRqe/rgCKOpWBsdICjotkRTS5odVAgh4wRI0PBM
         GPH+lT+rMR1ePg8ErksEl3wrKhT6KjE/pzsMILmRAGYXHlLN1GPAWMqc4UbUgf/aFbNG
         qjAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796023739; x=1796628539;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gUt07cD3hFGLuU4nIej70WZineX6NCKl45nXXQnVeFg=;
        b=JFh9l4lBlfnt/+lWgyoPW0lMS7GcwwVbbjs1+xFPriNiquvufzWj8vLPkY9FtWa+69
         bkNRaUVly0s9AkIQa6JZ4iKTGeuKIR1cZNOBymIJepl3hhfT7ff6c8+J0bZ/VoEQx5nM
         MMcD0KtRgTShLtRtexSrm7jXXyh1RqY46dxOMp428jrcSx210+MGBVHuQhBn7tXU+Jjk
         K58CXFQIY9cPY/A04Q+OQz/YktZwSOHaVoeXOGiHgvzA9QHMJ5u2mw+B2x0ENBya8fT6
         Dj5/vA5Tly9lLw2MLQlNi1euOzwI3ADf6HZ4coiZfWPaPT5Um7fk5O8uRRwY7Y6qkJeC
         0HWg==
X-Forwarded-Encrypted: i=1; AL+hErE6Uba3Bvw3i03L6dr36P8umKCf/IpmdInSolO/wfyzaIatvyq/MiN6QJySVLuoEwzGqVKcuGpbamzjuZM=@vger.kernel.org
X-Gm-Message-State: APuU4Z92PJBc8TMYIK9x9uIcmPoqdmR/crbcT7PiQ2DsQzN0nSKGmztM
	ZX8tu3I2SE306HfUI97Bb591xP+soqfbJhXazVI7y9A5Pad7DMVdIszT
X-Gm-Gg: AZFdTZc3B1Ka0nTcQLSuMBN75Da7K8jJ2MnL0Ep6OP4qKD6NRG+9qSXEVEmDdgLzKPs
	4+aBpojndU36bwbN/O4W+CpalSNWOmtgbsKjeli18g4Ctro738rRL21hbJgqgc5rT+TUO5JdxX5
	A2uJ3MpeQrpisL66uQ/ED3QBaF5Y5MAHF2M9I5jqJS6HKVVbbDBmUYjYoyndkwtyIBSN7moW8/K
	lsKoptqg4Jsvo70WApODtJn8epOzV3wQB1xf/zCT0Tf1jqQbaTIkqhP3P1361gRpEAGG9EMfvcN
	wmbCNRg82i2gSyS1fqdb8INbL/76Jt+vP76Z60ZLNEWYNM0wES7kOJEoCyubKtkxHYGA8fgmrF0
	O2WJ+O0qqPwQRW8i+2lWPdLs6Ne2H3bhQRfR9cQxUfzddrSS1HI17JyFCzD73L1Jkdm1IwtsRVJ
	SsRAKu1J+zcwx9nd2jWZPNeip/OVOabvZEo6Fo93vFS4t7CVOnGGY39/5ueYdZNG1+Z/kNNNvzZ
	24sRcYfk8A/lGcCLncn60jVY4Qt7MNSKlfrFEI/qfBsu5dJpcPpXfgCW26AoNstNEJjbMWnLIuR
	eS87jxWOrqpiuZGIk771Nq3AWsBMP7Y=
X-Received: by 2002:a17:90b:2e49:b0:3b4:625:3d2f with SMTP id 98e67ed59e1d1-3b41cb212bfmr29506454a91.55.1796023739379;
        Sun, 29 Nov 2026 23:28:59 -0800 (PST)
Received: from n37-098-250 ([121.30.148.187])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4dfbe54a2sm31757437a91.17.2026.11.29.23.28.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 23:28:58 -0800 (PST)
From: Diangang Li <diangangli@gmail.com>
To: axboe@kernel.dk,
	asml.silence@gmail.com
Cc: io-uring@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Diangang Li <lidiangang@bytedance.com>
Subject: [PATCH 1/2] io_uring/dma-buf: release the I/O context before the target file
Date: Mon, 30 Nov 2026 15:28:36 +0800
Message-Id: <20261130072837.4191677-1-diangangli@gmail.com>
X-Mailer: git-send-email 2.39.5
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

From: Diangang Li <lidiangang@bytedance.com>

io_release_dmabuf() drops the target file before destroying the I/O
context. If the final file release runs via delayed_fput_work, it can
drop the importer's module reference before the ->unmap() and ->release()
callbacks have completed.

Release the context first so the target file pins the module throughout
teardown.

Fixes: 62e4bf5b25d4 ("io_uring/rsrc: add dmabuf backed registered buffers")
Assisted-by: LLM
Signed-off-by: Diangang Li <lidiangang@bytedance.com>
---
 io_uring/dma-buf.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/io_uring/dma-buf.c b/io_uring/dma-buf.c
index 61825d59e384..255767cdb1ca 100644
--- a/io_uring/dma-buf.c
+++ b/io_uring/dma-buf.c
@@ -4,8 +4,9 @@ static inline void io_release_dmabuf(void *priv)
 {
 	struct io_buf_dma *bd = priv;
 
-	fput(bd->target_file);
+	/* the open target file keeps the importer's module loaded */
 	dma_buf_io_ctx_release(bd->ctx);
+	fput(bd->target_file);
 	kfree(bd);
 }
 
-- 
2.39.5


