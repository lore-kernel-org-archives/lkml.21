Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258693;
	b=Z6AkG5ziogMYzZIs943u3cm3Z/DnpK7ugnQnEjWJOxDgdlyKxTHo0I+FCc3+Z+tMHPrF
	 vKgGyISXq+bD5iJPct4La4gBPqf5sNGUjW5Sk0oe7d/SnZgwXvKXEpSMkRKcmDOJAxhww
	 tdXyrNvESN4nr8A54qiiKedeYgeim3H7sdxYG3qQY0M7lPMSfZ8N4eA8TYXOBxzhqTyt6
	 gC94p3mIgY12Tz74lAHm9fyQFTsbGxyy8pKaDRjYHPGFD5ikyRy8zFu5XwAzPsJo4F2I1
	 vOZArDyrIhL98FMwr6Rl33uirWOX0M7Wixn8Pmus8ddO67tqi3E1vMUNZSJkiMv/Q4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258693;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=Wp7QFIyQ8Od06xG5yS+bTtbreD4J+S8I471kTHJpl5U=;
	b=z7sR+csghvawbQGZM/qP8hj7cH5rN2FfIFC9wGUoZYDKpzlJHuVgTqMXnL96Pa/exA+m
	 dMLhysniQlg68no9F80IGz2MPoAoT6qQZblE6bcH5QuPPwa5U+NsB+r0ByqICquT85xaO
	 aQOKugb0XTpVC2RiMkfjoeKQ30+OCRqanLiSFiPAT5xz0fr9hnmeBGWuBsMRQuVFRhstm
	 YRG7KaaR+G2XjJkRwLRAEtDse4ldf5b1128Nyg26pwgeMlKb2D7lqYteJCcZ0r1FVs/sc
	 xBq2zc5OSjkhoN4eh5hGYdfONJkzkFiudSGPgvSWDw7fW9dIsZB9jmr7z0AuZZZnK/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhUdFkOz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABE2D606A334
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:31:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HhUdFkOz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FE8D1F01564;
	Mon, 14 Dec 2026 14:31:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258693;
	bh=Wp7QFIyQ8Od06xG5yS+bTtbreD4J+S8I471kTHJpl5U=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=HhUdFkOzhKFYrdlDgf+chpFPAAueePzydvlU7xpiBRrXD5IkOBNTEC5umwlAvV+Sw
	 6P04+QDyyUICvq92jpeE2IH6/0IMf8eFboDs1zgq6GljiCtidws4XSvM3yF+xW70gH
	 9NDq/Kw4jsMFtK0r6YhRbmfYvpIK1wOTSuFPMsCKoananGqGrQhTaGqKbB1oKPFcxY
	 Dy/KCu+gYBrgDxuwgMWDoclXFRoUcfKhW6vjcfKQ7SYst2iChPUPuIR9S0/g3ym1QG
	 KaJ140Ivx2bhy9fvo/uiLB2DXxrKra1RyLWzPwhKsUD9DviY/mZyAXxKKDs1vXSMVT
	 POjkxF9pAOJqw==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id DD3D7780043;
	Mon, 14 Dec 2026 09:31:32 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 09:31:32 -0500
X-ME-Sender: <xms:xP0faynmksZLGVg43J5sqdEibVj_ThvuExSjuqrSva9z1A2wlpKbYQ>
    <xme:xP0fa0qprx4JJqxQFVh_CiZN28-r80hfJInGbwaz6xb9pP8f4iF9-j8LpYFIrXcLE
    z7PZCEVgu4Yo59JHULoWyYQfmqAVWS95vTBkUK0ca6LJspxvP-8_pPG>
X-ME-Proxy-Cause: dmFkZTFPbYd+Kx5AOPbLin1ONSzNWQuxjzTfcLRRRYJYw4XAEtisrCSvq//oAl/WZMXxM6
    QxuWb3hfUJvXk07yItW4cDzqsPEXru3TTi88Zgk09WZIzVi9HZjaNjYsfng/0LRfa67WeP
    UQvgZatJv/4oIzqNZPUVZrki9NIDbkz6fCD5JBUzn5+K476JWtnAPUXJVA0NlGaP8BjzMK
    jXOmvlAddcz6iaj8M8who+4zDGZ54/meZCZRkDA3LEQY4wsVO+89TRKf2633lNID0oAHXl
    kuJKKgM5ohuZD/jOP+znrSshdKBaGWyxmIPU8GJcqaVjDLdcdnK7TluSdhFlYyUfoDk3II
    lGJLOT7qBsku+OwIw/BvlnskAfd2VP30cKc5Y/isRgL+o9W7qIN6LN+qx4fDYxO7qQFsiw
    t4FKuf1fxEHyWng8SrPHoWSrhzRbWrk+bshzOtBK2cF7wdgi4+RPqb2UzDNYKlfHg2cJEP
    METsoRt/LvWjuEiDHv2BN/EuNyrj1uS3Ujpc2mTALu7IJGDVn1ij5c7CgpRzUiisewvYLf
    5tGJgk6Jq38qqvR6ZTWQOp8lqErPuTTEvVUr7og1J29aO2tMWF5Kh2xWHr9Nosc17P3XV/
    KeGUQnRFYx9qlRAMrvFJzuLb4ifsYlNnlY44QES6DS+/AlH1V3NiTrY5XnUA
X-ME-Proxy: <xmx:xP0fa63tv93MF7XsNX1eU_HuW5mpUbY3m83Dh7wlk_HrDEfcv4_zPA>
    <xmx:xP0fa9hWXw2hBbrlYq8XDHCdZ_c8TUA3DoEspd1rr-AwT7r-ttyJTw>
    <xmx:xP0fazkGxYGHOvKsNgxSfpTp17bFJmSNY-MHJQbsDLjxpixhbU8RIw>
    <xmx:xP0fazbD0uZOnsfBU9KBcnZ8IYU_0fgKqKpXjW9NWCv_k79TTLXCrw>
    <xmx:xP0fa-HajeDPchCKA4HvI2d0xJQuILQPPjwo75CiTh2aeejSxrjOe0zg>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id B5CC6F6008B; Mon, 14 Dec 2026 09:31:32 -0500 (EST)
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
Date: Mon, 14 Dec 2026 09:31:12 -0500
From: "Chris Mason" <mason@kernel.org>
To: "Keith Busch" <kbusch@kernel.org>, "Sagi Grimberg" <sagi@grimberg.me>,
 "Christoph Hellwig" <hch@lst.de>, "Jens Axboe" <axboe@kernel.dk>,
 linux-nvme@lists.infradead.org
Cc: "David Hildenbrand" <david@kernel.org>, "Josef Bacik" <josef@bacik.io>,
 "Hannes Reinecke" <hare@kernel.org>, linux-kernel@vger.kernel.org
Message-Id: <20261214113736.31744-3-mason@kernel.org>
In-Reply-To: <20261214113736.31744-1-mason@kernel.org>
References: <20261214113736.31744-1-mason@kernel.org>
Subject: [PATCH v2 2/3] nvme-tcp: don't splice the header of a PDU with data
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
The data itself is still spliced.

Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
Reviewed-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Hannes Reinecke <hare@kernel.org>
Signed-off-by: Chris Mason <mason@kernel.org>
---
 drivers/nvme/host/tcp.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/drivers/nvme/host/tcp.c b/drivers/nvme/host/tcp.c
index 0d5b75b992bcee..4db4b8040c5270 100644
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

