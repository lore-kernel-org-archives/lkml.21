Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533364;
	b=BrKPBOrmXIbVeL+VmqNIg6c7bF7g7VA/0yOQzXPXSc053eCi02WYLOf8VcJ4mCIJ5K7u
	 n3vAVgULU3wJmoPf4HHINwYm6jXSsnVqJU7xBAvEWx2pb3L74OnRmV42LsvBbrDm7q9Vp
	 9RBEHzjYv8febNkvEAngkRwYtOR8LtDF4/Bqk2lVM9ugevpgwOokLtWjzAWwm6lHyU4PO
	 ICxtEljOnAWVJo58NEYWFoXAtTIiU2+zWHUSahOZc3EIzXnHatbTEw2uLPZDHvlor1hCE
	 E3aeMoaU79ztibLBkN4megVkwpCgpp+4+FCdXq8qpDzLT2Gp7WuAmhpqmQlWrBV7KyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533364;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=r7D+CdJrv9iH5fnwqZ9ihKlhM01xiRDErAGaJmSC7XY=;
	b=vW4fkGBh8lk1g0RtnjGxtTqf5MeVEuTrUIdsv6TIwcAjYjQ7PKlm58SViYd+DdHSCWUl
	 EpJppRpP20b4CpQoW9Y8HmUejTNq/RxRozY+LYvTzJfK85UYNk+fGusuVGPUEprIL7oxC
	 cJ1jeoswNwrHgEoaTaUWlgFlMm3vAxnxe0Tv5hK1iIMCtv7lwc1qAxckNeKyZvdOr6bim
	 hvzVqTmysQ/6VzSVsbugdmpT8Dh+2lRukYmNhXwAHiB7RvgInHSVsh0vxdGR8roXYCEq/
	 vcWDCk0dubPpN4D+o6ozjL+Sq/4U+8lnaaQD4n72mZZv81VyV5UOgsR9v3MJkA0c55g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=HBoDuAv+;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6BF606B785;
	Thu, 17 Dec 2026 18:49:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A6BF606B785
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=HBoDuAv+
Received: from localhost.localdomain (unknown [121.15.210.154])
	by smtp.qiye.163.com (Hmail) with ESMTP id 715572baf;
	Fri, 18 Dec 2026 02:49:18 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Arnd Bergmann <arnd@arndb.de>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Johan Hovold <johan@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH v3 1/4] misc: fastrpc: reject zero-size and PAGE_ALIGN-overflow buffer allocations
Date: Fri, 18 Dec 2026 02:49:13 +0800
Message-ID: <20261217184916.26987-2-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261217184916.26987-1-hujt25@mail2.sysu.edu.cn>
References: <20261217184916.26987-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa28556584d03a1kunm278146ac9e0b
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDTkJNVhkZSU0YGEoaSksfSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUpVSk5VSUpLVUpOT1lXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=HBoDuAv+MbFNZOMTmpLOJ+14cnw3EAnmITORrHKl8k1AIMf0pjU+Vztj+KJFRrEFIDs8erRx9Y//uEucLJVX3Fc7h2yqy0ALqVjglfbtLMmQ1pQRYVyagqvshbMxPzhh8ad4pxDCypTgWJfOYsYoB9qM9yss7mqZM41cjidaZwY=; s=default; c=relaxed/relaxed; d=mail2.sysu.edu.cn; v=1;
	bh=r7D+CdJrv9iH5fnwqZ9ihKlhM01xiRDErAGaJmSC7XY=;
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
index 283521a70..633af3156 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -9,6 +9,7 @@
 #include <linux/dma-resv.h>
 #include <linux/idr.h>
 #include <linux/iommu.h>
+#include <linux/limits.h>
 #include <linux/list.h>
 #include <linux/miscdevice.h>
 #include <linux/module.h>
@@ -496,6 +497,9 @@ static int __fastrpc_buf_alloc(struct fastrpc_user *fl, struct device *dev,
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

