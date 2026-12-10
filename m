Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931804;
	b=i6rMYZwSl085B2ZywhUkmrODzRXCJk6kaTfa+lzj/UQkFvJmlOazZRcPLhNHQAVzy4yL
	 /dZTFxfyu0lGEMHVn/HzKy/paC76kMxfxcojUjSJ88ILwSz4XyQuDr9vDZXlQphB0uW8x
	 AtB86vViT8rFtuSsAOeC8AMvY/ex5TjO5DleM458oNlpg7xm3K07RbQ5hxCdsuV//vqjs
	 1fsd4xZBKnyFg2zjschT/zvD5zYZHNplngvO8EnAFPZF76bKOg7xA1Aq3Vfh7YVnl+21f
	 YU18GCi1FAPuyhskCh8sxZH8KvIAjv0cSTN0Imp/w5nowL4QVRQeeQLyBNpFxZFo3Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931804;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=pIEiA+JeZf7aAhmgRPeujPyL8+W9/d4jJD0Gcqd9of0=;
	b=bWfHlh4vRHhcB86KzfkeJShdarigTVgN/JzsoweO6BM5w2AaGnGRLCg+/k8yP1MrxPfu
	 Bm5pY/SoZj6ClZkmkjGSPOzBRS2wOx+8I6XxkosWT73EbTDnUbXagcvlMxJtq3eCk4+hz
	 TfRCfCA+CaUr05cVdpzO4GIZHdjU7TiY+ifxdJVUds0DPIW1L89Jur5cp1oP/W2iql4zT
	 l/m2Kk5Uns1GlwkhCBUIiUakzjfdooqVQd1feOofMtllEUiRmZA46uDQSJSVdef8XU+TW
	 cLqOKLkRLUBQgM0Z4SBrRnBhDXnHUJ5g7oV1zPuxlaQzFpkCLyyk0pM9pbo8qQH8iqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+RPT3RN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609A8606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:43:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P+RPT3RN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C3E661F00A07;
	Thu, 10 Dec 2026 19:43:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931804;
	bh=pIEiA+JeZf7aAhmgRPeujPyL8+W9/d4jJD0Gcqd9of0=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=P+RPT3RNoyOvXesH+O1U4O0V85ICqm55prl5WeD/Sn+TfaywXlnCJx4MF5rtSoF4F
	 eowOV52VAKKZXw7UsyQnAdTLR4coS8qc7b78Af9Fu3jZXwC9iShDRY1C3VhdVNxacW
	 EXzUQ+aivA90rfr92hvAb5pxnXsY1Y1b6/qbO4mkmHoJZc7hx/+Q2yAm9QWleWZdgZ
	 KGOsYhcUY+SriCNpicO4fZQi5KJ6h7SgZG4c8tiuZyBB5Dl+759V9gQIUziYjuaFBm
	 CfxIsFRiXnQYNPf0xzgWGKJLj2Md05cJNOFGWJfifPu32oeXHOLdHXelg0qpgqLXhw
	 dfloxgiGGsl2w==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 5EBD1780043;
	Thu, 10 Dec 2026 14:43:23 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 14:43:23 -0500
X-ME-Sender: <xms:2wAba7_39hZAJPtTk-t6vHNAEzv5ztZXU_fL3-hfco2LbKO7DfJG4g>
    <xme:2wAbayjqX4tdtUwvIWc1jwloD0dQzITkYCPhpUJKv_JeHU-_xPNQlyZ2jVpCCKIGW
    XPSv8TRYvvr0p5CC4qKd-oxbeftxAw__qyTvkdztE0IT8yWjCDaja4R>
X-ME-Proxy-Cause: dmFkZTGetjftcX4dPB7QtgvqCD6GhJ581dDerFL1/Ln3yY2yiWxEkT0nQ0PdWQNdZuex3r
    4pcX0stWVcLYOuaMamGCNDNvIdTBkwS6Ja+etpfRzDbo5ZLMklHjoPcIG988X+T+8xZd9H
    gMhODrn3cxfgSTlRCzlq1/hwqRbcVB1EvbSdnV3VThyPbHKOHXPERKIvzax7gBDqbQiIfr
    hQBKVHN9Gxd2AeOiL6C2VLjAtKA2KddRpNq7zfmusliA09ECh9oxJIhAde8GhSlvqL8dvd
    cvF3qd5YntD+74Fr6Q8IYqdnw13XMeR4pMiqg5Y0nr5wjMuAYM+u+qs3mdX3FCLx2KzTLn
    nbYWZrV/WSoDwmyj5z6FUWlT6EOMvQ4V/m2sid4L5WpJePH6AMwzT3bT83Zk8kSnl0+DXR
    DpSouusB41Z+SuRGG0bpTx9Hu6zWMU33OSAlTy3vdgu2Fm+aFWrroGarcNX2y2KR4yOqhI
    gM6suIhxYfJquziJTYgCh3kmnWii1ZFQ/sYtO+ZMwDlx5zlL/HfaSHFQoXV1+LHrfEz5lC
    hLJLhbM72XsmXxdBTzh7mvgmeds3QLepv2OE69+8apDAwBxwMKXMuouTEM5M4Rjdsr80iq
    2K7h9lqxTQ2QvQAkgHMpD7F5jwO8QoaqPiZhfm8EGtcU2X3zrMHQjs/8WvRA
X-ME-Proxy: <xmx:2wAba-PXHa7w2msUyqRw5kzk6231gxKqX0HZr3wqkm6Sv0WYr9tAow>
    <xmx:2wAba9aTkONBv6eXMlASwJaN0jwkaoJ8jHDM-s6OJX3DMBi3wdIIUw>
    <xmx:2wAba18ysG_eVCqHYRXnkfsJJbxkSV-43XGSGOGDVhlUhRliNALVnA>
    <xmx:2wAba2SzpiQWE2U1kOVIeIKiKAU3ApDTDdCgQNcSw9BWNoDMsDML_g>
    <xmx:2wAba3dy_OvNQTbg1vNPEyjHsTy3t-VSyzvO70V0PuW7VQzqhDr8tiW0>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 142DFF60088; Thu, 10 Dec 2026 14:43:23 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AjZGq0g2lqTs
Date: Thu, 10 Dec 2026 14:43:02 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org
Cc: "David Hildenbrand" <david@kernel.org>, "Josef Bacik" <josef@bacik.io>,
 "Hannes Reinecke" <hare@kernel.org>, linux-kernel@vger.kernel.org
Message-Id: <20261210192717.31744-2-mason@kernel.org>
In-Reply-To: <20261210192717.31744-1-mason@kernel.org>
References: <20261210192717.31744-1-mason@kernel.org>
Subject: [PATCH 1/3] nvme-tcp: copy data if splicing it fails
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

nvme-tcp corrupts data on disk when writing a page that has reached the
folio refcount limit.

TCP refuses to splice such a page, so nvme-tcp sends the PDU header but
not the data:

    nvme_tcp_try_send()
      nvme_tcp_try_send_cmd_pdu()   /* sends the header */
      nvme_tcp_try_send_data()
        tcp_sendmsg()
          skb_splice_from_iter()    /* -EFAULT */
      nvme_tcp_fail_request()

The controller then treats the next PDU as the data.

The fix used here is to let TCP copy the data if it can't splice it.

Fixes: 7cdb6670b716 ("net: skbuff: limit folio refcount when splicing pages into skbs")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 drivers/nvme/host/tcp.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 8a5040b3cb7ac..0d5b75b992bce 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -1235,6 +1235,7 @@ static int nvme_tcp_try_send_data(struct nvme_tcp_request *req)
 	struct nvme_tcp_queue *queue = req->queue;
 	int req_data_len = req->data_len;
 	u32 h2cdata_left = req->h2cdata_left;
+	bool copy = false;
 
 	while (true) {
 		struct bio_vec bvec;
@@ -1253,12 +1254,17 @@ static int nvme_tcp_try_send_data(struct nvme_tcp_request *req)
 		else
 			msg.msg_flags |= MSG_MORE;
 
-		if (!sendpages_ok(page, len, offset))
+		if (copy || !sendpages_ok(page, len, offset))
 			msg.msg_flags &= ~MSG_SPLICE_PAGES;
 
 		bvec_set_page(&bvec, page, len, offset);
 		iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, &bvec, 1, len);
 		ret = sock_sendmsg(queue->sock, &msg);
+		if (unlikely(ret == -EFAULT && !copy)) {
+			/* TCP can't take a page reference, so copy the data */
+			copy = true;
+			continue;
+		}
 		if (ret <= 0)
 			return ret;
 

