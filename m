Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=101.71.155.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796725010;
	b=Eb8cYJY30SifP1lFgXmDk4xHujHKLKemDMaM9+KSOwhIrgWmyZ+1mfh5t6Ab/eL8Jku2
	 Cn08QsRCAWJvCFz+SZmizpTThz/8RosX/6DVB059SFD0AFbGNNYZCz50DU+HKv6K1UkhI
	 o+eMyGyJPCVw78Q9FgUKBjSXgtflnQamY3RRvnDjhwcIid7ypKDkdlSFSPtxJtIwA7lpT
	 2ClHWGFRYHz0nRMk4zwrPXcL1jUsQIccYm/8vzxwyr+4qtN5Sb7QWr7SmHtF9SqfEbpc+
	 EPTtj7YQWznCUelgbBRK0UXC/wjt8MRc9qOP+npMtmrmTL2LD3P/9XRKZGxjXHtVQSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796725010;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=TlYIQ5/PG+TvRUrF5rO4NqgIK781LUwOaOGuzyTKlEY=;
	b=TGsS7wrMV2IjvYKJD2TiIntE24a1PP2TsxW51i8fT0rxJTGcZOGDD0Ie4XSvGAC0/9gS
	 qAx9Ygs3g+OUkULZUGZasjAckMITJs+Ap/XPBlymHb+rDrjfoxnfsGha1aruuHq58B4Gc
	 q4lRMtgv+FuutfOhIYjv6j9edIYFE8E78DpmvVLs+vDjV77+BsNtqIjAhtKvTYmR2zsj/
	 Jkbly6CUnOGXK2gJSLoPg1+7Snro1cZg2BSor5hJGbbRwSm0fKrPDCCgFV4snhr/HrNmD
	 vGXUh546LwBtsVC1g1Cxbkn57e/uyTkx1jV1FFlaqd5xSFzaPJFejuMEtIUWmRZcPRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail2.sysu.edu.cn;
	spf=pass smtp.mailfrom=mail2.sysu.edu.cn;
	dkim=pass header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=FXSEfEAZ;
	arc=none smtp.remote-ip=101.71.155.101
Received: from mail-m155101.qiye.163.com (mail-m155101.qiye.163.com [101.71.155.101])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DDC8606A31D;
	Tue,  8 Dec 2026 10:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DDC8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail2.sysu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail2.sysu.edu.cn header.i=@mail2.sysu.edu.cn header.a=rsa-sha256 header.s=default header.b=FXSEfEAZ
Received: from localhost.localdomain (unknown [120.234.36.158])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7026be97c;
	Tue, 8 Dec 2026 18:16:44 +0800 (GMT+08:00)
From: Juntao Hu <hujt25@mail2.sysu.edu.cn>
To: Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Johan Hovold <johan@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	Juntao Hu <hujt25@mail2.sysu.edu.cn>
Subject: [PATCH 0/4] misc: fastrpc: fix allocation, overflow, overlap, and VMA bounds bugs
Date: Tue,  8 Dec 2026 18:16:37 +0800
Message-ID: <20261208101641.11732-1-hujt25@mail2.sysu.edu.cn>
X-Mailer: git-send-email 2.54.0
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
X-HM-Tid: 0aa25527d78403a1kunmb286684215b5cb
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUtXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSElJVhhLS08dGBlOTxlLT1YeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlKSUtVSUhPVUhNVUpOQ1lXWRYaDxIVHRRZQVlLVUtVS1VLWQ
	Y+
DKIM-Signature: a=rsa-sha256;
	b=FXSEfEAZIPGmyzaR9Mn2pd5NOz/bsvt2s1BOcKGBSLqCO6+/qqtv8ujO6f0ag2VEsh/5LiTHf0e+f3ItFiVDtzBL3cgAKmGkdezlM33n3eJpFOijgSs82SI5BoexH/SwwP3Ozrekfh0IHBQv1Obj6VlH1kjZl6oAcYm6tcPCdHk=; c=relaxed/relaxed; s=default; d=mail2.sysu.edu.cn; v=1;
	bh=TlYIQ5/PG+TvRUrF5rO4NqgIK781LUwOaOGuzyTKlEY=;
	h=date:mime-version:subject:message-id:from;

This series fixes four input validation and memory safety bugs in
drivers/misc/fastrpc.c affecting FASTRPC_IOCTL_MMAP,
FASTRPC_IOCTL_ALLOC_DMA_BUFF, and FASTRPC_IOCTL_INVOKE:

1. Reject zero-size and PAGE_ALIGN()-overflowing buffer allocations in
   __fastrpc_buf_alloc(), preventing a deterministic NULL pointer
   dereference (ZERO_SIZE_PTR) in sg_alloc_append_table_from_pages()
   on IOMMU-backed devices.
2. Prevent 64-bit integer overflow in fastrpc_get_buff_overlaps() and
   fastrpc_get_payload_size(), reject pkt_size < metalen, widen mlen,
   and fix the silent err=0 return on rlen < mlen, preventing
   undersized payload allocations and out-of-bounds copies.
3. Exclude dma-buf-backed ("mapped") arguments from inline overlap
   offset calculation in fastrpc_get_buff_overlaps(), and bound inline
   copy spans in fastrpc_get_args() and fastrpc_put_args(), preventing
   out-of-bounds kernel writes/reads when mapped and inline arguments
   overlap in user virtual address space.
4. Validate VMA backing (vma->vm_file == ctx->maps[i]->buf->file),
   vma->vm_pgoff, ptr + len - 1 overflow, VMA bounds, and dma-buf size
   bounds for mapped invoke arguments in fastrpc_get_args(), preventing
   arbitrary DSP IOVA offsets derived from unrelated VMAs.

All four patches are independent logical fixes targeting
drivers/misc/fastrpc.c, ordered to apply cleanly without context
conflicts, and each is suitable for stable backporting.

Juntao Hu (4):
  misc: fastrpc: reject zero-size and PAGE_ALIGN-overflow buffer
    allocations
  misc: fastrpc: prevent 64-bit overflow in fastrpc_get_payload_size()
  misc: fastrpc: exclude mapped buffers from inline overlap calculation
  misc: fastrpc: validate VMA backing and bounds for mapped invoke args

 drivers/misc/fastrpc.c | 149 +++++++++++++++++++++++++++++++++++------
 1 file changed, 127 insertions(+), 22 deletions(-)

-- 
2.34.1

