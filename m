Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931807;
	b=swFNDiCZri14iu34QNo17pGwp4kNTNr/oulYOZxSXYS7unec8Edf3KDnBG/vpE3CFjyL
	 dKregyFnstSg4YaKFuOrO6dRaXhYYJxzTdEmQOHGnX2Eq/QbVPAPZD8AkXWH0pHilTlG7
	 reji2srgytfqwYhRtbffvG1Gatx/LrmZnWu2ftFI10Kz1OiEpmzYMZzoUTkIdk0ExoWWs
	 l+2W7sJGqUFA5t8etlzjb6CuAR/YwGyqGt7JkAa0H5uzuP79DFjhIMXtV3GmGTeWmkJIs
	 uNdT+f3pJRsbZNGIWJ563l2ROx4Eko6k3cqRVnRrlp4fG8g7dhVLpokSlfCVbyMD59g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931807;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=/a+PAXtYdGKY7clM+ZJktmmfxupnhZvO0e7b4KQx/6U=;
	b=YNEvIXjynjMfxmqJWLeq2HYVc0wQN1/RGwhqtNf8RMB52/ojE89vbtA6hCIIN8fntt7S
	 JFO9dEdSIKxVCDpDlQ3Y2+kRiSnZsy10++0aC5H4+cHXOK7IC+IvT6t4ZyzzVamjEQXyL
	 MZ5gjhEQU0K50zlyluofgxR1xwQdbI2bPf/AMhNjPr7S1oMtVZWEhyUhLMa66X2Ca9TCe
	 RmhN8Sqs2M6nBgWJ2EZqVoB6QVnO242gK3mcbkPgwEaEL8rklzXgw4ac7Q2wB1ueNjirV
	 lmN3+okpj2j46Mm40mqnHWPN1O+ncHN88DMLUnl4qzW/F+CqVjaRTCr8jg3D3vjjjfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbwXlJIu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8909A606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KbwXlJIu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 097A71F00A10;
	Thu, 10 Dec 2026 19:43:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931807;
	bh=/a+PAXtYdGKY7clM+ZJktmmfxupnhZvO0e7b4KQx/6U=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=KbwXlJIuvxAyO8UnOFT+btCRlNgUIICc8LQpFkpj0mZzJzxSxLunXwh0DkFjxbypW
	 fjUtY2mSX4LcuBo5KKYyDxUqXB9IEid4q/31/3TQQAmPaqq8yI99iFzSgy+rK+HmbN
	 hCk0nMNEPHvKxBqPAuE2TG8hrdSzP/97FKu6kAHXGLiTGTsv5JwdteaFjsBeBT88qK
	 7Me7eycMdhqA1LQ4tX6wJQtuprtESL9OVmq7m2QAO7RMKcm87fY+HYF4XcwPOGF3Qx
	 RiqpdX03B9I07/JZozXnSl3qjxjWFYLXyambLuGcVOJRKYmUKf7MrlLiHgGGzaBjWc
	 E3oSIUJbCarqQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 95648780043;
	Thu, 10 Dec 2026 14:43:26 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 14:43:26 -0500
X-ME-Sender: <xms:3gAbawf_Bd423ImuCFnm7mqwhrqgGgHRzscnVCvJqj52yOQps7AKlg>
    <xme:3gAba9CzsPNnhrkQXZx818Lst71Y7LavnX6CwgwD6tm_vMZkLhi2H0eAUPNEjQtk_
    eBjnCYBQ3h6WGLGiwFccHK6PUb0My7FeSIbh0gH0a_DRo2i4kBvimP8>
X-ME-Proxy-Cause: dmFkZTEbJ0r9cnzdxgfu2c7dJSNffX/07htzr2V+s7IS5tFcRMWXhJP0sp8i9WI5dZt0nE
    fp5/rc/VhY21deS6sccG/YOn8v4gnE6nGmIYEu9rWD8BBHQwReJIx8GE+ROWwe9m0VP6sa
    /rcoFMJyNuIQ9EChACop/zEEuEyDwgrtriq7UusnjWFrDbMQ5QNSgL2U/s0zXzHjZa2usD
    GOIJLBRYLnW4xbuGU/qgNvA+rdjCniiNrSmUVZGCinBCG1XRN5wjbpKQnFhPt4fDXjsill
    PHQr7UoYFWYnvy1awz23paIKbuR9WvKUw9+R3wNzbCb7OMb/8fh/upLC1TESCic3QqDace
    wpBirhLNDn7vvvb7tTdPIERnMkbzVhNIG4lwrItpPWvdFi2rxIBCKzUSmXHrWWEIexhnwC
    PaXdnsz1GAo1aNSIZ8WBu7RPHvKHiAzLxom5m2wT+1ZqqULmQZUKZc78jIbI8k9WytiBqK
    ecJ6XgLCeTjP2vq4WrPG1p3U2IEUFEsU6lT6I4GjEoTRLfQSrSctUzK7iPmLzbranLWguX
    AlgzaOaCrTfXEpqC5W4gPme952UWkIz+a7jzluefyuajA17iun1Cr0/IEQi+sOBD9Sy4xh
    0e+aIplDHEbq9Zco/QL8gqw+1vNZlDaeoxgK82aUgDbKmpuRopMKVxRY+iHg
X-ME-Proxy: <xmx:3gAba6uCzhdbz3MewfnHHWRm0jw_aZcilUHWatXgr9Pvm-uQgLaKDw>
    <xmx:3gAba_76mH39udz-vj9zUdRrRRKCBaIR9O6favOgr8LA1zdGtEh6ng>
    <xmx:3gAba2cO0loLZEpwynHt1jLsy9qgKE4fkvWPlUaCBLR1p3mlRF34Tg>
    <xmx:3gAba8ySIHXeXFfjXuttFYHQ4YQA1EmCMZ4uwfFXStbIPaha9kMq7Q>
    <xmx:3gAba78BeNLvy_t_VcRKk_XCwaJyo_NuSYb8GjzP3P0z3gMWNONLboSS>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 4FE67F60088; Thu, 10 Dec 2026 14:43:26 -0500 (EST)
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
Date: Thu, 10 Dec 2026 14:43:05 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org
Cc: "David Hildenbrand" <david@kernel.org>, "Josef Bacik" <josef@bacik.io>,
 "Hannes Reinecke" <hare@kernel.org>, linux-kernel@vger.kernel.org
Message-Id: <20261210192717.31744-3-mason@kernel.org>
In-Reply-To: <20261210192717.31744-1-mason@kernel.org>
References: <20261210192717.31744-1-mason@kernel.org>
Subject: [PATCH 2/3] nvme-tcp: don't splice the header of a PDU with data
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

nvme-tcp sends a corrupted PDU header if sending the PDU's data fails.

The header is spliced, so TCP sends it straight from req->pdu. But if
sending the data fails, the request gets reused, which overwrites the
header before TCP has sent it:

    nvme_tcp_try_send()             /* 8 KB write */
      nvme_tcp_try_send_cmd_pdu()   /* TCP references req->pdu */
      nvme_tcp_try_send_data()      /* fails after 4 KB */
      nvme_tcp_fail_request()
    nvme_tcp_queue_rq()             /* reuses the request for a read */
      nvme_tcp_setup_cmd_pdu()      /* overwrites req->pdu */

The controller then parses the write's data as PDUs.

The fix used here is to let TCP copy the header if data follows it.

Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 drivers/nvme/host/tcp.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 0d5b75b992bce..4db4b8040c527 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -1315,6 +1315,13 @@ static int nvme_tcp_try_send_cmd_pdu(struct nvme_tcp_request *req)
 	else
 		msg.msg_flags |= MSG_EOR;
 
+	/*
+	 * If the data can't be sent, another command reuses this memory while
+	 * TCP may still hold the header, so let TCP copy it.
+	 */
+	if (inline_data)
+		msg.msg_flags &= ~MSG_SPLICE_PAGES;
+
 	if (queue->hdr_digest && !req->offset)
 		nvme_tcp_set_hdgst(pdu, sizeof(*pdu));
 
@@ -1353,9 +1360,6 @@ static int nvme_tcp_try_send_data_pdu(struct nvme_tcp_request *req)
 	if (queue->hdr_digest && !req->offset)
 		nvme_tcp_set_hdgst(pdu, sizeof(*pdu));
 
-	if (!req->h2cdata_left)
-		msg.msg_flags |= MSG_SPLICE_PAGES;
-
 	bvec_set_virt(&bvec, (void *)pdu + req->offset, len);
 	iov_iter_bvec(&msg.msg_iter, ITER_SOURCE, &bvec, 1, len);
 	ret = sock_sendmsg(queue->sock, &msg);

