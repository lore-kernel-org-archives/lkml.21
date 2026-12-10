Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931811;
	b=Nc+ugej/1Ky+eZaj/7kif3IFJBCT6tPMASpExm6qOjB51smeSKON6eVjsplGDuYT//oC
	 D6FW/MjUvwY4uViT2IqPMkXDlYMmlXUJc1PAGr926uF9zpvBxxBbnkEsg1W1bYD2WgYFY
	 SJT50xP+5Tqx2ZJgRTqUHAjPiP+kmn4EjOspTpYyFnMThlNVK66asUUeFBQ97TCW+EbTL
	 6vUEaWVUq2v2QF3bQ51LnBAANnXT2gA4D5vPGSnlgidaVhbzp/sxhOh4sthO2drUSOonL
	 qHk3HYWHDGVn8/jhQ95i8ZNSYY10fgAIODarOhFoWUoC2pleL0w9RYiiihSyt7c1CMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931811;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=rZXMu/A6wntMGf8Ku9NO9arofaj0WbFARdKBwgI/Y+E=;
	b=sIJiWPFqfDX6gE7IVncsBkHWKQNbBpZq8EpyiYZI0DH8qJxJ6Fyvps1nmtj4ZIZMFPtZ
	 QAkKtRLg/wNAnjDnPondcOpnhHZZbEAQo0OkG2p9iY7NaqhFL+42yR9khT/sXAO1HayIl
	 zpobOCnADHq3MDpKPACNQpKKIFos+Fc5yXPfdx9bIEKOPF3413synRKrca9ykHUR5lIM6
	 Yb4nXQYC+HiU6BWkOENlBbajoPZTXGBQah5OnbXb0LkHIBFdii9Xtzez11dZ4Cum+PZPp
	 dkJpcYfYhhzSeHSicoW8vW8jOpEzFI8YvZy6/t2bs6Y62iLvd/g2LNqJG9GtDBDp1Mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxwZlcki;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99985606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:43:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jxwZlcki
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2D9B11F00A12;
	Thu, 10 Dec 2026 19:43:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796931811;
	bh=rZXMu/A6wntMGf8Ku9NO9arofaj0WbFARdKBwgI/Y+E=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=jxwZlckiki52rJMbU6atjIcf7RkltlGnOzsthe3c0RT3X1eCdrTUr8s3xJxpDXaup
	 FlcK1+DQ22FM9XGqAMzRWWHmpNfriD4m+O8mQesHl9SaJjIYFzKQH3zkPYLwfLxWzj
	 3e3LAUSpsbf1hU4TUfiLwV2nSMvGdAENeehwHDELxM0rue9hxXla5ejLJMR2edc59R
	 m53YCMNgWYb+6pyoGqoCYKQ1amWGG78stzCwCZR/+sxqSEH7LB8vA1hGIQDVogLSHM
	 fJKNriSK2EmxLhjD6Jaq5Q9X8H1h7tCJVibfQZqgkQES9zL1xxWkhe8Fd0aBnYrLD+
	 FOTaXT1wpB85w==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id BB58E780043;
	Thu, 10 Dec 2026 14:43:30 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Thu, 10 Dec 2026 14:43:30 -0500
X-ME-Sender: <xms:4gAbax7ZizT9HPWLG3owxUgXecdfrbgzgY5OoYoaehC0FJILcJv2Jg>
    <xme:4gAba5s50wvCUS4vUIruHhObCxWr1PcHmYBWOigZnCSjs2Hr9xehLT9FX-YQbRCIQ
    eMjIhk0hwZzAHEWYQNVa5E0GDmdMG97Q8yv2RiKFJikj_5lAJsYTkoB>
X-ME-Proxy-Cause: dmFkZTFS4eA0H43rzfcOeNgJ4ZAtdEhJkv4w4S3dlOYsLtETtNNK6EEEcb2+qQl80bCalo
    CX4RaaqA1VNvWRpJfhLcXzTHNigV06U4gBZAXH13UClH7LcqtiO1sOcGvQUyIaEsrY/qOd
    qFCxfseMk7VhAreEc7Lmyf3Zq6Nl9GX6Crtme3oHPz7viQKCkdyzF75AwVYfq6zkbL0kjR
    ocDivq1GLJdoGNpd0mCVnW6Qqh+d4/4FB0dPl0IAT7TkM3H8bV47E8Bars63Y6Vj0rYfb8
    SEyIUxJbmHcmLeOtoLFn7cvmc1VfaveaHLee977uFTK6yHVRRf8vw6NArMeEUaZpbL5IX9
    eF8cSLRqHxaJnExo/CDOx3WU+A3x/wSVl/61yx/szCg6amI8KypeXGIFN3Vv9abE6yYMKJ
    P13bLPThfox0TFYNlFRLcRC0Yub4uTovi58W7cxj5TH4u7Y11jfo8pB2LxW/Ku4CyTMQIX
    YL8/4Lah54rtuvmr1LDtXCsYnVoLbol3bKggXhYzLdzbNkHyUJeR6341zrEmdaUnZZezAF
    QNuqcA/UgCDeYpExyKzIfiG/ki8IdVLlYgu3UUD3v0ZkQjMYo7hueFxH7ZN6jb9DIvcFW+
    DYGnPQLknftyIRx6LFqI73PMGX4OiESzlunAglcyZ5l7ZechX0b4wPQ1op1w
X-ME-Proxy: <xmx:4gAba1J4TbF_NsqTEyuDdEhqcnrF5Ts4HakP8AFM3lY9ed5YHRpKCg>
    <xmx:4gAbaxmdTzHdEHetPiwXSs7pTEvEsv33rEwW9ja3nmXgV2AFsI8tOA>
    <xmx:4gAba-ZVHdDEEZ8ugi1i7BBAekRtrcKXdMyin7VGo0JUeSYyIyNh2w>
    <xmx:4gAba98dfhPa1rpH3ZwD3KMnS0hYV1KxXRQ9eWxt_IT87T7Fe8mk9A>
    <xmx:4gAba9ZKw_qUhAmSjax_OoJgkZHaNOHYFFi1tcsF4ywJ07hZj8eriwBc>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 8BE5FF60088; Thu, 10 Dec 2026 14:43:30 -0500 (EST)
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
Date: Thu, 10 Dec 2026 14:43:10 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org
Cc: "David Hildenbrand" <david@kernel.org>, "Josef Bacik" <josef@bacik.io>,
 "Hannes Reinecke" <hare@kernel.org>, linux-kernel@vger.kernel.org
Message-Id: <20261210192717.31744-4-mason@kernel.org>
In-Reply-To: <20261210192717.31744-1-mason@kernel.org>
References: <20261210192717.31744-1-mason@kernel.org>
Subject: [PATCH 3/3] nvme-tcp: stop sending after a truncated PDU
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

nvme-tcp corrupts data on disk if a send fails in the middle of a PDU.

A send can fail while the connection is still up, e.g. if kTLS can't
allocate a record. nvme_tcp_try_send() then moves on to the next
request, which the controller treats as the rest of the truncated PDU:

    nvme_tcp_try_send()             /* write */
      nvme_tcp_try_send_data_pdu()  /* announces 64 KB of data */
      nvme_tcp_try_send_data()      /* fails after 16 KB */
      nvme_tcp_fail_request()
    nvme_tcp_try_send()             /* next request */
      nvme_tcp_try_send_cmd_pdu()   /* stored as the write's data */

The fix used here is to stop sending on that connection and start error
recovery. Do the same if an H2CData PDU fails before its first byte,
because the controller keeps waiting for that data.

New I/O waits for the next connection, so that it doesn't use up its
retries. Error recovery can't start while the controller is connecting.
If I/O is waiting then, the connect attempt fails after the I/O timeout,
as if the controller had stopped responding. That delay is new for an
unsent H2CData PDU. If no I/O is waiting, the next request on that queue
fails and starts recovery.

Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 drivers/nvme/host/tcp.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 4db4b8040c527..97a26a762b47d 100644
--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -163,6 +163,7 @@ struct nvme_tcp_queue {
 	struct nvme_tcp_ctrl	*ctrl;
 	unsigned long		flags;
 	bool			rd_enabled;
+	bool			wr_enabled;
 
 	bool			hdr_digest;
 	bool			data_digest;
@@ -1424,6 +1425,14 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue *queue)
 	}
 	req = queue->request;
 
+	if (unlikely(!queue->wr_enabled)) {
+		/* recovery can't start while connecting, so try again */
+		nvme_tcp_error_recovery(&queue->ctrl->ctrl);
+		nvme_tcp_fail_request(req);
+		nvme_tcp_done_send_req(queue);
+		return -EPIPE;
+	}
+
 	noreclaim_flag = memalloc_noreclaim_save();
 	if (req->state == NVME_TCP_SEND_CMD_PDU) {
 		ret = nvme_tcp_try_send_cmd_pdu(req);
@@ -1453,6 +1462,16 @@ static int nvme_tcp_try_send(struct nvme_tcp_queue *queue)
 	} else if (ret < 0) {
 		dev_err(queue->ctrl->ctrl.device,
 			"failed to send request %d\n", ret);
+		/*
+		 * If part of the request was sent, the controller waits for the
+		 * rest and may take whatever follows for it, so send nothing
+		 * more. On a closed connection, nothing can follow.
+		 */
+		if ((req->offset || req->state != NVME_TCP_SEND_CMD_PDU) &&
+		    !(READ_ONCE(queue->sock->sk->sk_shutdown) & SEND_SHUTDOWN))
+			queue->wr_enabled = false;
+		if (!queue->wr_enabled)
+			nvme_tcp_error_recovery(&queue->ctrl->ctrl);
 		nvme_tcp_fail_request(queue->request);
 		nvme_tcp_done_send_req(queue);
 	}
@@ -2368,6 +2387,7 @@ static int nvme_tcp_start_queue(struct nvme_ctrl *nctrl, int idx)
 	int ret;
 
 	queue->rd_enabled = true;
+	queue->wr_enabled = true;
 	nvme_tcp_init_recv_ctx(queue);
 	nvme_tcp_setup_sock_ops(queue);
 
@@ -3182,6 +3202,15 @@ static blk_status_t nvme_tcp_queue_rq(struct blk_mq_hw_ctx *hctx,
 	bool queue_ready = test_bit(NVME_TCP_Q_LIVE, &queue->flags);
 	blk_status_t ret;
 
+	/*
+	 * If nothing more can be sent, I/O waits for the next connection. The
+	 * rest fails in nvme_tcp_try_send(): a reset can wait for commands, and
+	 * connecting for the I/O of a namespace that is being removed.
+	 */
+	if (!READ_ONCE(queue->wr_enabled) && !blk_rq_is_passthrough(rq) &&
+	    !test_bit(NVME_NS_REMOVING, &ns->flags))
+		queue_ready = false;
+
 	if (!nvme_check_ready(&queue->ctrl->ctrl, rq, queue_ready))
 		return nvme_fail_nonready_command(&queue->ctrl->ctrl, rq);
 
