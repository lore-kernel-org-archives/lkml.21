Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736568;
	b=SKBLnPEiY0VwtHBeKFgZJkH5kPLnAD+x+UbwqRCy08Pt5hWAvBYDEVBbT+3WuT89q59t
	 cwNsN6gptC9CgoRiTh1c0Ifcbxo9KEreZXoB5X1KJfJ9glliXqQBKwPnxxTxrA9Nv63HZ
	 i1IXl66SHeVOUd5+F+f+9CskRjwDBK1q46803xQ4n4NRGmLmY1o0N2bskv0+mXeETpZ+5
	 QYUEigUPkepyj+HEnb63SiYoNSiZLYd9+wl/23cIaysVUybd9JRNaY/wLUQVOC+Qjx+w3
	 9lsjH7Lcgf+Zh0vfkoISJPopTQ3WMjVBuO+GOg88yNdxzDzAHS+pS14A/KlT46sIuag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736568;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=BU5i0Yao81HyoN5ahXobpJYkU1CgEDLxM8kWGSUnspw=;
	b=g6EkXsjAsH4reuFvFu/RmWuBl1z0d5Hn0HesRqU0LugW5TwcLcq5YmOcnbeCb0BIPs3F
	 D6ou7tnokfIy42LF6khNfRZs6u9OMoP7/5HomWQxy9jBNRrEZ9jmL4lGSFjmMIAPGWJmV
	 cQEj7xP38Q25+vZgEB7AQ/p/bycLgRjCdXHPSbBX1UEQ9IqIj9HrTWLZVbOymu8h5YPSO
	 flUq7ihOEn2MYSjCBp2f9ep3pEyBuQ6d0h+HW5Kc1WO5u88l3KaLHoOhPdCN5st77Vm35
	 QMK6R5r4uhm9Z8zbeRY828c/H5ZHYtsnpSlQiJh4npHRqjWJmoXvn2CniOC0+yeUxGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=fo+c1JkO;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD56606A31D;
	Tue,  8 Dec 2026 13:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCD56606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=fo+c1JkO
Received: from localhost.localdomain (unknown [120.234.36.158])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702b4362e;
	Tue, 8 Dec 2026 21:29:16 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Johan Hovold <johan@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH v2 1/4] misc: fastrpc: reject zero-size and PAGE_ALIGN-overflow buffer allocations
Date: Tue,  8 Dec 2026 21:29:04 +0800
Message-ID: <20261208132907.25686-2-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208132907.25686-1-hujt25@mail2.sysu.edu.cn>
References: <20261208132907.25686-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa255d81eec03a1kunmcb9b9216115d
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZGENIVh9KTxoZQ0oeHxlCGFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUtVSUhPVUhNVUpOQ1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=fo+c1JkO9YLLAxHj6g5P/NfADqMiWhF3BAFbDmZTIoVa6b7vWrzNDYog82GtalJSFotPdKsNSJ27LQcHVt/xDLr7B5pM9zE4kWAn2OXlX+yWnXb0UdtuUfXIOSBUxIO/LBI12LxjDPWl7fwnNAuFBd9R3OKrgJIO9WddqQy/3eg=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=BU5i0Yao81HyoN5ahXobpJYkU1CgEDLxM8kWGSUnspw=;
	h=date:mime-version:subject:message-id:from;

__fastrpc_buf_alloc() passes a user-controlled u64 size straight into
dma_alloc_coherent() without checking for zero or PAGE_ALIGN()
wraparound (and on 32-bit builds, truncation to size_t). Callers such
as fastrpc_req_mmap() (FASTRPC_IOCTL_MMAP) and fastrpc_dmabuf_alloc()
(FASTRPC_IOCTL_ALLOC_DMA_BUFF) forward unvalidated user sizes directly
into this path.

On IOMMU-backed FastRPC devices, dma_alloc_coherent(dev, 0, ...) or a
size that wraps PAGE_ALIGN() to 0 enters __iommu_dma_alloc_noncontiguous()
with count == 0, causing __iommu_dma_alloc_pages() to return
ZERO_SIZE_PTR (0x10) and triggering a deterministic kernel NULL pointer
dereference in sg_alloc_append_table_from_pages().

Validate that size is non-zero and will not overflow PAGE_ALIGN() or
size_t in __fastrpc_buf_alloc(), returning -EINVAL otherwise.

Fixes: c68cfb718c8f ("misc: fastrpc: Add support for context Invoke method")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/misc/fastrpc.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index adc6f85..fb25cb0 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -8,6 +8,7 @@
 #include <linux/dma-mapping.h>
 #include <linux/dma-resv.h>
 #include <linux/idr.h>
+#include <linux/limits.h>
 #include <linux/list.h>
 #include <linux/miscdevice.h>
 #include <linux/module.h>
@@ -480,6 +481,9 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
 {
 	struct fastrpc_buf *buf;
 
+	if (!size || size > SIZE_MAX - PAGE_SIZE + 1)
+		return -EINVAL;
+
 	buf = kzalloc_obj(*buf);
 	if (!buf)
 		return -ENOMEM;
-- 
2.34.1

