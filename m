Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725135;
	b=K0GYNh+pCmO7dQ0G3rlOUhd9WsgLd7Jg0dSuEDAdYkykWJIZejJaqlYlEDGjoXp9RdsI
	 CEojhllRWpS1KjwiZBH4RiNYtk6nlH+h4PvbaBBaTbTwHcMQzv6MHQiaH6GMK3SN+5r5L
	 HvlgNUgqyjxrb4vy+BXczCvDUWmStKEwRCKamxjMM5kLz3QtOOTu49jJefHXOws67Lebk
	 +sdBph0nxayUrt/kUQEha4Z9RvImF9jo0YArF1/4vgLTsJbWYcCQ1QUY7cDpM/yUl+Ler
	 UQFp6/KJg1N0wFKGuZWS13dowziwpIAlBbvfJ5OCZe5YcxhGkPTUcFpEDg8sCE7ettg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725135;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=TrlZbi4IK4VkaOInilQ8zAoXh+EYIxYJHVWyhX6UD2E=;
	b=GL+pgvp1bn0nFNXA8w0gh6sGCfmBEn2cjvJtKwZ6nI3E+mZNbU40vXf/3AdDaazHaBe1
	 LPYOF35TdVv0PlwKP+K3rSfn7c3F8KiH99mgS4WQxbBuGh7lDWTFmv0t7naL97SQPl/8J
	 gWwe5ZZbbFyYJ17nSptABroVYacd06UepBflxorzp/w94duZQdQW3RCItTGRXcCPld2Is
	 LrjU4EKENQxoPq433vOZlpL0I2tbllvd7AMvcKFoTuebKrYmp6dmIDwArd7XOMTiqe0SV
	 FDT505MrlTVuEo+e2cbLUAR+8FnoduMTTRInTJsiGDj0MO2iEFSSNsBqmI1kpPTnSGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b="FQx/FVo6";
	arc=none smtp.remote-ip=45.254.49.197
Received: from mail-m49197.qiye.163.com (mail-m49197.qiye.163.com [45.254.49.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A49606A31D;
	Tue,  8 Dec 2026 10:18:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00A49606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=FQx/FVo6
Received: from localhost.localdomain (unknown [120.234.36.158])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7026d1197;
	Tue, 8 Dec 2026 18:18:51 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Johan Hovold <johan@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 4/4] misc: fastrpc: validate VMA backing and bounds for mapped invoke args
Date: Tue,  8 Dec 2026 18:16:41 +0800
Message-ID: <20261208101641.11732-5-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208101641.11732-1-hujt25@mail2.sysu.edu.cn>
References: <20261208101641.11732-1-hujt25@mail2.sysu.edu.cn>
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
X-HM-Tid: 0aa25529c70a03a1kunmb286684215b796
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGEwaVk4aSUlJTEoeGhgfSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUtVSUhPVUhNVUpOQ1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=FQx/FVo6AZU6UOtqQypj0aTI5yt1rCe4h1MzLLyI+nKScBDIntIgrMKmXRUj+PahLGonDBCh/Ba4HdxEFyHzFBhkkka/5dZoxKR3IfpGE/bh8LsE7M4jYCj76ta3cm3e6RF1iS313VIMPrhX04evAxMKvbQujveLTfpMioAP+M8=; c=relaxed/relaxed; s=default; d=mail2.sysu.edu.cn; v=1;
	bh=TrlZbi4IK4VkaOInilQ8zAoXh+EYIxYJHVWyhX6UD2E=;
	h=date:mime-version:subject:message-id:from;

In fastrpc_get_args(), mapped (dma-buf-backed) invoke arguments add
(ctx->args[i].ptr & PAGE_MASK) - vma->vm_start to
ctx->maps[i]->dma_addr whenever vma_lookup() finds any VMA containing
ctx->args[i].ptr.

vma_lookup() does not verify that the returned VMA actually backs
ctx->maps[i]->buf, does not account for vma->vm_pgoff, and does not
check that the derived offset plus length stays within
ctx->maps[i]->size and the VMA bounds. A caller can allocate a small
dma-buf, map an unrelated large anonymous VMA, and pass a pointer deep
inside that VMA to add an arbitrary offset to the DSP IOVA, causing
out-of-bounds DMA or SMMU context faults. Furthermore,
ctx->args[i].ptr + len - 1 is not checked for u64 overflow, and
cached lookups via fastrpc_map_lookup() do not re-check len against
ctx->maps[i]->size.

Verify that ptr + len - 1 does not overflow, require non-zero pointers
to lie within a VMA backed by ctx->maps[i]->buf->file, account for
vma->vm_pgoff, and bound both the byte offset and length against the
VMA and ctx->maps[i]->size.

Fixes: c68cfb718c8f ("misc: fastrpc: Add support for context Invoke method")
Cc: stable@vger.kernel.org
Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
---
 drivers/misc/fastrpc.c | 56 +++++++++++++++++++++++++++++++++++-------
 1 file changed, 47 insertions(+), 9 deletions(-)

diff --git a/drivers/misc/fastrpc.c b/drivers/misc/fastrpc.c
index 0b57c46..3bae18c 100644
--- a/drivers/misc/fastrpc.c
+++ b/drivers/misc/fastrpc.c
@@ -1172,20 +1172,58 @@ static int fastrpc_get_args(u32 kernel, struct fastrpc_invoke_ctx *ctx)
 
 		if (ctx->maps[i]) {
 			struct vm_area_struct *vma = NULL;
+			u64 end;
 
-			rpra[i].buf.pv = (u64) ctx->args[i].ptr;
+			if (check_add_overflow(ctx->args[i].ptr, len - 1, &end)) {
+				err = -EINVAL;
+				goto bail;
+			}
+
+			rpra[i].buf.pv = (u64)ctx->args[i].ptr;
 			pages[i].addr = ctx->maps[i]->dma_addr;
 
-			mmap_read_lock(current->mm);
-			vma = vma_lookup(current->mm, ctx->args[i].ptr);
-			if (vma)
-				pages[i].addr += (ctx->args[i].ptr & PAGE_MASK) -
-						 vma->vm_start;
-			mmap_read_unlock(current->mm);
+			if (ctx->args[i].ptr) {
+				u64 pgoff_bytes, offset, page_offset;
+
+				mmap_read_lock(current->mm);
+				vma = vma_lookup(current->mm, ctx->args[i].ptr);
+				if (!vma ||
+				    vma->vm_file != ctx->maps[i]->buf->file ||
+				    end >= vma->vm_end ||
+				    vma->vm_pgoff >
+				    (ctx->maps[i]->size >> PAGE_SHIFT)) {
+					mmap_read_unlock(current->mm);
+					err = -EINVAL;
+					goto bail;
+				}
+				pgoff_bytes = (u64)vma->vm_pgoff << PAGE_SHIFT;
+				if (check_add_overflow(pgoff_bytes,
+						       ctx->args[i].ptr -
+						       vma->vm_start,
+						       &offset) ||
+				    check_add_overflow(pgoff_bytes,
+						       (ctx->args[i].ptr & PAGE_MASK) -
+						       vma->vm_start,
+						       &page_offset)) {
+					mmap_read_unlock(current->mm);
+					err = -EINVAL;
+					goto bail;
+				}
+				mmap_read_unlock(current->mm);
+
+				if (offset > ctx->maps[i]->size ||
+				    len > ctx->maps[i]->size - offset) {
+					err = -EINVAL;
+					goto bail;
+				}
+				pages[i].addr += page_offset;
+			} else if (len > ctx->maps[i]->size) {
+				err = -EINVAL;
+				goto bail;
+			}
 
 			pg_start = (ctx->args[i].ptr & PAGE_MASK) >> PAGE_SHIFT;
-			pg_end = ((ctx->args[i].ptr + len - 1) & PAGE_MASK) >>
-				  PAGE_SHIFT;
+			pg_end = (end & PAGE_MASK) >> PAGE_SHIFT;
 			pages[i].size = (pg_end - pg_start + 1) * PAGE_SIZE;
 
 		} else {
-- 
2.34.1

