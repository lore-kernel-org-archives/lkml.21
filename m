Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002967;
	b=UEktdLfNd3Fgr8jQOBC4mpaVdIXurXtjoyRDQ4StQmXtGowNpgLgtVw64p05xCx0oWF0
	 RI/5qvI0CBVdQy+EE81xDrcNkIoWjL4PxI8wk74NAAIA61kflQk5OJLYvRuPjWIEZ7ujL
	 pUG3M7Q1wmNcbCfKt7yN0294nmw8ID0DuEnyQpUjmG1FKLGgaXZIPQ0eroGjcdNN2I6sh
	 o80AVBaEkeHidNYEmC3/AfiXh+u3m0V+vA5gDp1UfX/AeaJCc1LQOoKxhU/kv7vOiGBza
	 mMvkRF3xnsNUh4PNyswlPNVZGUoScAPri/UGTZ/8ldU9GBt3L1xl+tevNmJV1KfAncQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=7ysBYnh3rSVMIjW2Hnkyz+1pJG8OYROA4rF+I6RNLJY=;
	b=YVx1hCpbduLzvT21PR6FyXZbu4HUKvdmjyX8a2GpGf4NqyKbULF+GIhkyYvJwE1cTwyi
	 qkdKQH/g1QNGC3xwuKH6TPLhr93M2v1MjPGzVKcpMSq6Y9tZ5caYoAiyVZo8UZh7vmmU0
	 3ePfxK2QWicPAYHiVrjZC4zwl5tZloqf5upSXu0MOWojU4VlYN9rrpKgQhP6MZ/DG3bnW
	 dVD/ozZxVvtir4QvavvXLMRJQY7gqV/KUdbzh5BMUc+uMFFY8a/AEOFvQ0JVlFjikKrix
	 fgIoEx8C2SUD3n5c3CAg+5WQz2y3BBGKlbWlngxCJvrjGlR6Vaw27nI6H0u1k75FKjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ii+vrtLW;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BA0606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:29:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25BA0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ii+vrtLW
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2ed3df47bc7so3883455ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:29:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002966; x=1797607766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=7ysBYnh3rSVMIjW2Hnkyz+1pJG8OYROA4rF+I6RNLJY=;
        b=ii+vrtLW9G+xjmQJ/oOgzcUb/STLZMq7Eis4lMEjZmLGNjCjN46KL4p0jwpd6nDZkd
         XQyAOYxzgXGJJonH7yeX02ROTPGa0REbMVR1Z+xjcTwOkvU38tO6YeFmtMjownm3dpum
         JixgqRm7Jt+4bLfH/G2jHWSoDKmvV4njO6JK7A0b5YTeVbZBoc6SoeX4Vct6OXbyvnoh
         cGpPGcE7YkCtGvuEE2pNoXUT++AW3RNvWsLfYTfmIItkB7WOgX+03jynsIi/XWLId68E
         DiQ1ub8DvW/M4lnr4cDfq9kmqdH08zyNa/dwLzkqFK4fzN8FNMYpvqKSaVoi1OFmFu1K
         mrYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002966; x=1797607766;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7ysBYnh3rSVMIjW2Hnkyz+1pJG8OYROA4rF+I6RNLJY=;
        b=XqAmL0fM+oNJ31f2TvIFch6khIOtLsf3XXCZgMsgkWuMYNg9Ijg2eLG7bLZ/NN/FlY
         Ng+yw+mekI7oKrn9ZEj0Tl410Y80j4/F1e6J7vwXwdRjZ+IfOO3muNbiJnL8hpQJhGOG
         m8Kpqn7xG779f6DZGf7i7eG5rqnBfAbigB3i4QL8US72Dsd6+HXObbEQADbJowluYzH0
         L3gp7Z/IZ3Yp5eg7wdm4x5LNc8UwEYqTKFRBcZ5kb/d89PRsNhugPBtmpTekded2/Dkz
         zybPi5Jzt9c1l6QbZEe+QGmDr7nKfKtmNKfOnfqQFeaGcSCPN5LDvoDfi/viJ2rnYA6C
         TyTw==
X-Forwarded-Encrypted: i=1; AL+hErG4DjccvY9ia9NbTG6/R9mDOGl/4tRa155O3pQM4CB+WHu1GdNCssm0na2fPgPCzY+B1CmwBaEXnXgBSU4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE5E+b3BShieY5kqj17BVV9L+s5IyJkjJATwYIAGNO3ROUwnem5
	cXKkhSZkdAkwf1rzHb+dNtoFWQH6xluHFa/K1Sn+wVMSOONHnVuyUJOe
X-Gm-Gg: AZFdTZccUByKbnfE4Fsrh58swxFTwDbK/G+AckxFFRUi11GrZOZLmY0rV5JII8Ow+3W
	c8laXCc9F6rVN9rPZsUxt42GvYRce4FoN9IMt7RAPCThn64BqqIQB0Da5Z0medy9WM+DSr9cUmt
	Q0+sJBYKuqFccu06XaJqVLI/ktt4WkWOZgLgfDdX1WoC5xvMNys1qn/1CIfn5NUzfPdJxJLFFY/
	A0Kr1mYi4H2Fea//k+yS7dEXgi5uRDaF90RJ42So/lyjSEhvHwy93ku9Ol2GFSXdrIO5BSflLZq
	WXKh3mt6EEXUk2/b9F6FwGsKCi7hUTj/hTCSNWgp6fVuYUY+saCuWrLRioNvmBcOH5BQ+hYsi6T
	lLRfmErzM8iXxoHKmNnwPb/cNevP/rRBWiAZys38KKyRrAgeXZrdd89cSojZC5KCkx8jRTqsX+w
	kQoPBwFZ0gJrwDnCARc9TXcjYu5KvZUGxsNFyFg1K9FCMZ8bp+sKamBIwdvzV4LL5+/IKiwYs2y
	FZDXNbaGuTDjWcbzYuAcZMY60JnwIskAnLeXzw96stgHB39IJ837MNlq7htTYatLLfUh7SWiPKK
	VgEgI3Ib9jIXGk5B+k4kwufv0A==
X-Received: by 2002:a17:902:d2c2:b0:2ef:d8ce:83e6 with SMTP id d9443c01a7336-2f47b4caec2mr52412965ad.0.1797002966250;
        Fri, 11 Dec 2026 07:29:26 -0800 (PST)
Received: from WirsDesktop ([159.226.94.124])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9a1d23sm21109695ad.43.2026.12.11.07.29.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 07:29:25 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Konstantin Sinyuk <ksinyuk@kernel.org>,
	Koby Elbaz <elbaz.koby@gmail.com>
Cc: Oded Gabbay <ogabbay@kernel.org>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Li Sheng <wirsbf@gmail.com>
Subject: [PATCH] accel/habanalabs: reject oversized VMA in hl_hw_block_mmap()
Date: Fri, 11 Dec 2026 23:29:21 +0800
Message-ID: <20261211152921.3704854-1-wirsbf@gmail.com>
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

hl_hw_block_mmap() truncates both vma->vm_pgoff (up to 33 bits after
HL_MMAP_OFFSET_VALUE_GET()) and (vma->vm_end - vma->vm_start) when
assigning them to u32 block_id and block_size. On 64-bit kernels, a
MAP_SHARED mmap() request of size (1ULL << 32) + hw_block_size passes
the exact-size check in gaudi2_block_mmap(), which passes the truncated
u32 block_size to remap_pfn_range() (mapping PTEs only for the first
block_size bytes) while establishing an oversized VMA spanning
(1ULL << 32) + hw_block_size with vma->vm_private_data = lnode and
lnode->mapped_size = block_size.

A subsequent partial munmap() calls hw_block_vm_close(), where
lnode->mapped_size - (vma->vm_end - vma->vm_start) becomes <= 0,
freeing lnode and dropping a context reference via hl_ctx_put() while
the remaining split VMA still retains vma->vm_private_data pointing to
the freed lnode, leading to a slab use-after-free, double list_del(),
and ctx reference underflow when closed.

Reject vma->vm_pgoff > U32_MAX and (vma->vm_end - vma->vm_start) > U32_MAX
with -EINVAL before modifying vma->vm_pgoff or truncating to u32.

Fixes: d00697fbe13c ("habanalabs: add new mem ioctl op for mapping hw blocks")
Cc: stable@vger.kernel.org
Signed-off-by: Li Sheng <wirsbf@gmail.com>
---
 drivers/accel/habanalabs/common/memory.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/accel/habanalabs/common/memory.c b/drivers/accel/habanalabs/common/memory.c
index 361cff577..e6b77f454 100644
--- a/drivers/accel/habanalabs/common/memory.c
+++ b/drivers/accel/habanalabs/common/memory.c
@@ -1462,9 +1462,14 @@ int hl_hw_block_mmap(struct hl_fpriv *hpriv, struct vm_area_struct *vma)
 	struct hl_vm_hw_block_list_node *lnode;
 	struct hl_device *hdev = hpriv->hdev;
 	struct hl_ctx *ctx = hpriv->ctx;
+	unsigned long vma_size;
 	u32 block_id, block_size;
 	int rc;
 
+	vma_size = vma->vm_end - vma->vm_start;
+	if (vma->vm_pgoff > U32_MAX || vma_size > U32_MAX)
+		return -EINVAL;
+
 	/* We use the page offset to hold the block id and thus we need to clear
 	 * it before doing the mmap itself
 	 */
@@ -1472,7 +1477,7 @@ int hl_hw_block_mmap(struct hl_fpriv *hpriv, struct vm_area_struct *vma)
 	vma->vm_pgoff = 0;
 
 	/* Driver only allows mapping of a complete HW block */
-	block_size = vma->vm_end - vma->vm_start;
+	block_size = vma_size;
 
 	if (!access_ok((void __user *) (uintptr_t) vma->vm_start, block_size)) {
 		dev_err(hdev->dev,
-- 
2.56.1

