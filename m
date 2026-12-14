Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258697;
	b=FmX6RFzFF7py9L6AnHIWLH4iFx9++Nak4Eg22Rod9+t/6Xj2I0JUNBBC+MZnExpzvK6d
	 r4o7Sik515vSh2ffDso6NFVlpZk/bO75ZM+SrIHE/VEVH9KSnc9t9XivaSsk8R+boMzqQ
	 9dZ6tZqqAyyxpEXRSg0eODtjt0AUKOhTJue32TY6OcU8CY4JW7/A+rcedSob5LZ6a/seS
	 5Wq7xHiyHs7LicsdXXSZo1V+n1iLZ3sSVFtqETB0Knezpb7TxLBoYDX+JBFZuQ6Uvom45
	 6Cy23Be1pAebALNuBhYLw3eyrCKBlUmraw17XIGFOyPWfQ3zwnhdNb6CyTMQQWW0xag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258697;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=dtr5veaC1qB/lyROZxwtmke5zDj3HVz29Uq9afu8bB4=;
	b=SEzykNlmhlz6OBjnvPU4JQKTPRyvHPRXqNLo/InjGxHVoxJiuxuygp034uBQMz+DoZ8E
	 dqB1cVgMGETJB5hyArRLHaEcStrfD6bZWUjKC1TMSM9gBO1qaCPy+kmTjxBX3r/ugZ0TL
	 JpizpMiwwDL+TNwOlw5jSPdtgACH/trmJhaRAkONqViVopB/fRUBGRagTixvLhB2hTj+Q
	 1E+bD1FvyHPyxAhsbY5r8fz//waRjF300ySqQYLOKrUpvODm4MyQ+qaFDWsxHZUFoJuyQ
	 6jM+qAdycmvWUBzYXtmnrKKaDMUGHtjby8Skfq36yQp2M5I7N15RteVSrSngdDsrLQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihAgczGv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E871606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:31:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihAgczGv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8C7141F01568;
	Mon, 14 Dec 2026 14:31:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258696;
	bh=dtr5veaC1qB/lyROZxwtmke5zDj3HVz29Uq9afu8bB4=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ihAgczGvLmpuGZqEpEhGuEMgLhsBRuUepH8sO6wgAuBmBp0VoqFpqQbBOtMnWu6sv
	 C5t0WcFfHjz38aqh4TfuRq5A/rNdidQiygMHGAGnb9sRHGCtZ6+40SCXiS4tqtVtan
	 j3yEJ430Au6pIhhbqrVIuyAefef6AmwVtDrdA5tWegeiY2+N3j7eSGRTS6iq6sIE03
	 LBxkeujzLDxoxPyXiFJS87ukxaUy62H4UObR1FiYYcEWH+70Xgq4j32/fPxG5gaHtz
	 i745+hZa/uvH8njgVWSmm26UEQIVEbFNRF5qOWS2SVXC3jrtYyJbr2827hTUTuo4lE
	 EWqqQ4Z6EgoZg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 2A7FD780043;
	Mon, 14 Dec 2026 09:31:36 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 09:31:36 -0500
X-ME-Sender: <xms:yP0fawPcSeWOPC02pZ_bRoTl3V5DswwBdJsetfZRdRypHZy4jOe_aA>
    <xme:yP0faxwzcETQhxxFBPTRMKWn1EOipkLQ6IWbP66Ocnmw7SYCqK8UbOnFQCUTXCX6e
    tUdLt5F1TDUeuInSSiHm0rSRXARH2BYuX8KQw3GEy1QA7KP1kmCCtLb5Q>
X-ME-Proxy-Cause: dmFkZTEL/WzLe1RYKVEW4rH3vnIePOUgOc6iDROT3LdLxHyxFSkEoyDYTV/dAWOZ5LBglW
    KcOezz1cXxq7Udjg9lXQgKco2aoUBLmD/V44PLR0ehBqksAkcbPvA6nQVhdpHVykzMp02W
    CHg3KklvcSURN04L0TY6fyyIA8JxPU7A/MV4rc6hZSgmWd5rImGirjgSDjIeb9FLG02QF8
    wfcX01GV6ss3uu/PCqpS18ILVnSFbkF2zCq//D0bhsUFYDtOpRPai0oCFoqKNUV5IAlBVN
    dWEGqomHklvND4FY0Uq4JsVd44RhNLYvzkPtZbxVEFL2aMb6TdoAjSaIHE7hHHb1cuOtP1
    6sKagZHb34ZaJ+qFZQEIpiDx0YAyNcBYPeblcZg9QmYgK+QMMb97daiVOXdugfRT4g6hTE
    TE5CEF1uyM+JRyifp099Yf41lBVGmIZC4FUSozs7/4mkFbvoi6SQX+9AEi7orwI55P+whl
    6De/RF9brjMRBosXCrW91wRuMya2xiDH/mwB0Qlnq53Ul/8CwhVYfRGdKl+mIZAETfso0d
    J07oDno7FQKGmJuFQ9PUjfwOEKnz7Rg5Ztum9PisbGiKTrQg007y1m4cfgwZSvioQoNN4w
    ts1z01OuKY/nS9JSWeuPB24Eb7iAdYi1rH0DYu83Z+eE3fW161qKBnScwLiw
X-ME-Proxy: <xmx:yP0fa-djGjE-DsZGHfB3rZ1Dp0kBclgvXnUpnqDVyWUPRtiCzDm6eg>
    <xmx:yP0fa4rJkxre94uNAIZvyjAYWrD7qN1WR3TzEncqgJj-S_M-0x_qQw>
    <xmx:yP0fawPIPVgdajY2ZT5BEh0a8qykn8bGOES5-eR6rHAy0afmEsy2oQ>
    <xmx:yP0fazjCkIgVDS4P6lYwfmnqnMRnotkvsHJu7xS4rkwsl1cZhJGVTQ>
    <xmx:yP0fa7s6Z0NUAoS7awM4w_rWPtr8cmNZNPyrDoxfjqG45l2ojGm3DKiN>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 00A72F6008B; Mon, 14 Dec 2026 09:31:35 -0500 (EST)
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
X-ThreadId: ApGF2MyXXhkF
Date: Mon, 14 Dec 2026 09:31:15 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org
Cc: "David Hildenbrand" <david@kernel.org>, "Josef Bacik" <josef@bacik.io>,
 "Hannes Reinecke" <hare@kernel.org>, linux-kernel@vger.kernel.org
Message-Id: <20261214113736.31744-4-mason@kernel.org>
In-Reply-To: <20261214113736.31744-1-mason@kernel.org>
References: <20261214113736.31744-1-mason@kernel.org>
Subject: [PATCH v2 3/3] nvme-tcp: stop sending after a truncated PDU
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
Notes:
    v1->v2: use WRITE_ONCE() for wr_enabled, and merge two if statements.

 drivers/nvme/host/tcp.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 4db4b8040c5270..647e29d8faadf7 100644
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
+		    !(READ_ONCE(queue->sock->sk->sk_shutdown) & SEND_SHUTDOWN)) {
+			WRITE_ONCE(queue->wr_enabled, false);
+			nvme_tcp_error_recovery(&queue->ctrl->ctrl);
+		}
 		nvme_tcp_fail_request(queue->request);
 		nvme_tcp_done_send_req(queue);
 	}
@@ -2368,6 +2387,7 @@ static int nvme_tcp_start_queue(struct nvme_ctrl *nctrl, int idx)
 	int ret;
 
 	queue->rd_enabled = true;
+	WRITE_ONCE(queue->wr_enabled, true);
 	nvme_tcp_init_recv_ctx(queue);
 	nvme_tcp_setup_sock_ops(queue);
 
@@ -3182,6 +3202,15 @@ static blk_status_t nvme_tcp_queue_rq(struct blk_mq_hw_ctx *hctx,
 	bool queue_ready = test_bit(NVME_TCP_Q_LIVE, &queue->flags);
 	blk_status_t ret;
 
+	/*
+	 * If nothing more can be sent, I/O waits for the next connection. But a
+	 * reset can be waiting for passthrough commands or for a namespace
+	 * removal, so let those requests fail in nvme_tcp_try_send() instead.
+	 */
+	if (!READ_ONCE(queue->wr_enabled) && !blk_rq_is_passthrough(rq) &&
+	    !test_bit(NVME_NS_REMOVING, &ns->flags))
+		queue_ready = false;
+
 	if (!nvme_check_ready(&queue->ctrl->ctrl, rq, queue_ready))
 		return nvme_fail_nonready_command(&queue->ctrl->ctrl, rq);
 
