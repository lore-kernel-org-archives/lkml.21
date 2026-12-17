Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797551143;
	b=yf+IGFYUcAoGtIgX9lrr82ALQrXwM1Mk0Vzrh9rQzHl/O+WG17AZp9etogCthuCHavgL
	 JOCnJo/oubwrDBlzXu3vRUTuexpGdiI+qIwkqhS4R5LxnmbLCUfQOZIYCDZ/R2Jx1h5sf
	 K3Ujj3vHi0aQYo3E8OUzGiVtmAC0hhDh1oja3/DC++7pgrzVsTnJKE8wiSYTmWg6DQGn4
	 s5m+LHAuuF2e5PRbs1qcqZ+vPn1is8UqlRc5jCLEXIJvkdzH7khjlVor79Zni4Q4uTI/G
	 tXmAvaw4gvtCg63w4izaWO1V8w19STbegvOm64/wOl9zqxlYPQL2dSh360t407CmT6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797551143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=OF8/0qc+SeQqsqU1lCSX3URD0Hw+b61NetdAj9dMbbU=;
	b=fnL2aAy6MtfjPKlme5ECKGHA5qQKaqvMal1d3msxb++vu1pwr0CJYoMpjxpb1CGuPrzG
	 PeP+bZoqgDGEyxGa4+b+HhguBR/r2vWk1I+19aeJsQKkm6lLM7yEExuDwtfffZPS5Zd0L
	 jf7ng3ysXe6bStDziQffTsPn+cJGnU5XYmxsJGehy9h30wcT6r/sF4dpI+0qe8KRyrohf
	 JtR3KtH5TB1Pq1FY/ZZZEa6+PdTjdsFB7MkjVF+eLq4EfgtIz9L6ow/T9WR8QIJLhRqZa
	 KBQhIMv/BeElRZ0FvBKgCRAkKdkd9okLeNqD/xGOp6zigpZ/H2ybsNwykT5ShRk8t8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--cmllamas.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ov86CEAu;
	arc=none smtp.remote-ip=74.125.82.72
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16328606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 23:45:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 16328606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--cmllamas.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Ov86CEAu
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5fdc87860so1560783c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797551142; x=1798155942; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OF8/0qc+SeQqsqU1lCSX3URD0Hw+b61NetdAj9dMbbU=;
        b=Ov86CEAuCSxqR4EI1PrDX6y6Ee5uyH/PoXnrP78/VfF22qVz0UoPU3ZAopHhRqRHma
         Iqrm2RQYUUGL/sJSGSMYQSmErk+hmOGZtGSUR0/5FqY/OzhS7UY3vnsu/4UlbtGQdlLh
         FdIXx508/11lyuZ3+cv7fNuJ5hhltGkzSy1ZmkqnCX3nztAthtwVuk3XfVDtn9ovqxRI
         GfWDaTKlvSH4aQFY8gw/sN8pg79kV9OZx8/Xj4w/BCxUaNOQT+2LDezvuwmfFjzwUViY
         Vc2jdSMlGGrxJJnc8RijHOX8Rzw0gFkPrRavC+i+9SR21Z+aBp38mwHWh3dN/ivjw8qH
         NgjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797551142; x=1798155942;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OF8/0qc+SeQqsqU1lCSX3URD0Hw+b61NetdAj9dMbbU=;
        b=qUY1sYoyG2Mao4Zr29tuiBb39KX8f9CVaNpe99gPiFXZxA8OCP7G3vb5d7ZxFUOsZy
         WXSaE3Cd+w+4zpERsBPVCd/oQdDHNzd5av4UCrpaDBygpw4cwXZg56uNptk9TVBC3LyF
         5q+zfp3uEtAlOEsIRF/scKse1nLzXVC7SosUEpVDIlOe7IFinaNDpi7WfmHPYGgiapxS
         zr3VohK+w7daj4DyJR1fnLIbb9UlcPLzaygr0QzJKnonTJdQlpUgjxtHsewWqPgb92PQ
         HVdX95MdJ/28b04K+GnDI7XsoRFJDTp/Z6ZZn+Oks4LPPKgHcQrJj9WOrujfVgnc8Bn9
         x8Mg==
X-Forwarded-Encrypted: i=1; AL+hErHD7SN2+AseAtuE6OctjE0pLGSusPqSNHYIhn1IY2RAsN6FVCX+B3P64y8Phhatdm2RT0bTE/YwR1NeRuY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9ZVpcM2pd4rskl5U+ToWP9PlbaY3DsOMnWaOI0jME+UxhArLi
	7F3erSu2wU5SXdMs+mr/AZjwEyWnstaYJl/hz4VLLfnzANTa59g2yzPV+MJQhNEiiRmB/ylZi9d
	d6V8K+xMXN3EVow==
X-Received: from dlbqw30-n1.prod.google.com ([2002:a05:701a:815e:10b0:1bd:8a3e:f72a])
 (user=cmllamas job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:701a:cc9c:10b0:1b6:2f33:5344 with SMTP id a92af1059eb24-1be9a489ee8mr206030c88.30.1797551141910;
 Thu, 17 Dec 2026 15:45:41 -0800 (PST)
Date: Thu, 17 Dec 2026 23:45:36 +0000
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261217234536.2274583-1-cmllamas@google.com>
Subject: [PATCH] dma-buf: system_heap: unmap with DMA_ATTR_CC_SHARED
From: Carlos Llamas <cmllamas@google.com>
To: Sumit Semwal <sumit.semwal@linaro.org>, 
	"=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>, Philipp Stanner <phasta@kernel.org>, 
	Jiri Pirko <jiri@resnulli.us>, Marek Szyprowski <m.szyprowski@samsung.com>, 
	Jason Gunthorpe <jgg@ziepe.ca>, "T.J. Mercier" <tjmercier@google.com>
Cc: kernel-team@android.com, linux-kernel@vger.kernel.org, 
	Carlos Llamas <cmllamas@google.com>, Leon Romanovsky <leon@kernel.org>, 
	Benjamin Gaignard <benjamin.gaignard@collabora.com>, Brian Starkey <Brian.Starkey@arm.com>, 
	John Stultz <jstultz@google.com>, 
	"open list:DMA-BUF HEAPS FRAMEWORK" <linux-media@vger.kernel.org>, 
	"open list:DMA-BUF HEAPS FRAMEWORK" <dri-devel@lists.freedesktop.org>, 
	"moderated list:DMA-BUF HEAPS FRAMEWORK" <linaro-mm-sig@lists.linaro.org>
Content-Type: text/plain; charset="UTF-8"

In system_heap_map_dma_buf() the cc_shared buffers are mapped with flag
DMA_ATTR_CC_SHARED but system_heap_unmap_dma_buf() unmaps these without
attribute flags. The DMA API expects the flags to match as explained in
commit a34bd60bdaeb ("dma-debug: Ensure mappings are created and
released with matching attributes") so pass DMA_ATTR_CC_SHARED to unmap
as well to silence any "device driver frees DMA memory with different
attributes" warnings reported with CONFIG_DMA_API_DEBUG.

Cc: Jiri Pirko <jiri@resnulli.us>
Cc: Leon Romanovsky <leon@kernel.org>
Fixes: 78b30c50a7ac ("dma-buf: heaps: system: add system_cc_shared heap for explicitly shared memory")
Signed-off-by: Carlos Llamas <cmllamas@google.com>
---
 drivers/dma-buf/heaps/system_heap.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/dma-buf/heaps/system_heap.c b/drivers/dma-buf/heaps/system_heap.c
index c8959eadc71d..0690a85625aa 100644
--- a/drivers/dma-buf/heaps/system_heap.c
+++ b/drivers/dma-buf/heaps/system_heap.c
@@ -178,9 +178,11 @@ static void system_heap_unmap_dma_buf(struct dma_buf_attachment *attachment,
 				      enum dma_data_direction direction)
 {
 	struct dma_heap_attachment *a = attachment->priv;
+	unsigned long attrs;
 
 	a->mapped = false;
-	dma_unmap_sgtable(attachment->dev, table, direction, 0);
+	attrs = cc_shared_buffer(a) ? DMA_ATTR_CC_SHARED : 0;
+	dma_unmap_sgtable(attachment->dev, table, direction, attrs);
 }
 
 static int system_heap_dma_buf_begin_cpu_access(struct dma_buf *dmabuf,
-- 
2.98.0.rc1.299.g237ac43ce3-goog

