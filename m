Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981850;
	b=r28lvW47sQ/2JMYSjWikf9yeFxUg3lEJvslrRlO+UB3Grrvw2n8f/kV18IP6lpGNngns
	 us+yHQfqlSfjaxNvkrQcWymWpm5S/O18tuutg5/h6uJqr2eO1GfQasnO/Mb9LAiAwo6W9
	 /QzxVD0lA809RidqM8gHPjWI6XWuaWUxiKygf/CHqKopEV7m9EH1NPgCrP7NvYYCEZVDt
	 ILwYvzhDH6iMz7sbsfnMsGWUwFom5xVbn2X0L3FhbATBcRTBJgTIPOm9fzac+4HRclQUx
	 nbrpMPd6t0r+aqQxTCPjNpk5ycWbHe7sKrTABm5W1CZZ6ROabRyQe4+FU/CMX2wFGNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981850;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=0x4Wmz6pnJFOOc07SXfer7wtsRiMdNCkn/u9qMB1vhY=;
	b=n1M6DgndB0P3ih1BcOCu2gk0qQIpqhzzBhm9twtUIl3St06z9Xz1DZRluiuRDM6tkiBA
	 hla95Qbv+IL1CjWfvae5xpwdgRUyc41OfYxEUMJ/O2baqrDQ7lvYIBHJ7m+b17/w2Bm7j
	 95DqzqKHavQu+AZQgKei3kzs5rUSrJayOte4YIWXvV5be87LMikuMKMm+pijyvXs3ByNs
	 06Mm6/NGgzFIXpcA6n4rLZgIpRSsBGi2wfCkDTItHjA8Ek1wB5X8te1ZR5sfbhAOPrBWW
	 An4clkGKIK/1hZlOLxd0mUBkzCpncWbjXhyY+rMoxErlYR1Ji3XAME1WFusyf31l+7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=fXPbijyr;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=O34vQtpM;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF114606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:37:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF114606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=fXPbijyr;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=O34vQtpM
DKIM2-Signature: i=1; m=1; t=1796981849; d=talkjune.com; mf=PGIxYXVqNmJ3
	NW1lNnB1c3hjdGVybTJvNWVvaGg2cmt5aXhxc3M3NjRoNGVlbXZxMnRmeXFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:QHV0qjCG4C+16zKOibW858/k1/Gnq8VYcmqKtxzcdPw3SDDSGzTl
	NCvfTjcheY+QPyupRxkAqPmojGdxB275JBRmDlZ/pXi7SYvxtGP6JyI54aqLmhgNMxbi/QT9
	G7oTTzFt9LvdKM+j8fMkndX1a6H+i7vaADRTR0LuBrc3JkhahK0vml9DCXl3pD0Y5Qeshmcv
	gfdQzoBlDCQrzkW99GKjB248Z+2ykuuxtPFEYuu+4CvyEWvZzoWaF3T6lAMzhvfM42yaSBqB
	j7gr7OQU/ShVYknl+Pycag2r+XS0efurLdr7012xDg+LXWjbtLJuhN13nJaXivP1gv/GbmKl
	YA==;
Message-Instance: m=1; h=sha256:ae3M9T2wQnxxYfYMcByjISk2GnL0RwADx/zNK2Es
	mgw=:y28m4mkjohS+D6h508v+9qDRRIO91QFcb0NKtbGr0LI=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796981849; x=1797586649; bh=
	0x4Wmz6pnJFOOc07SXfer7wtsRiMdNCkn/u9qMB1vhY=; b=fXPbijyrQ5DKxwBoaqVdGGrqsfZ
	olB/mjY7EGu3zQyGzSSE3py9VVvW5pK44n9SFTHXz4KEwkkNSMajl6CkCBLR9AVNg3kE/IpHW1e
	OeA+o1HIDk+Mfb7JOg8MR3JGyFs4ZurIfW5EZlfCqFjoLDcOO4ev8F2ZHA9pwj36TIJT8mEG0HJ
	HiU76l/Tr/u5n19Gx/0dz++WJ/1WpRw87UDaBnapRebPmaDupztWMvt1WfWIQyt6y+x7+4GJtvl
	hWin01MvB6xYVBoTprY3sHLsScgHDk4M2HBYTBaqVXozfOEBb6zVF52ku1SWT5BRPsuPBusDUGh
	FdEzy5diT6oZflw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796981849; x=1797586649; bh=
	0x4Wmz6pnJFOOc07SXfer7wtsRiMdNCkn/u9qMB1vhY=; b=O34vQtpM5MCAhwzsLj/ZhuqopJI
	G2PKI7Yi9pzuc5HfNG2tr7P1DoqfJQFibfj4uGZdtZVyfnUx7GyuwiePUjEIX1bKTVFxfVwuv3A
	NJA1QIIAhSGSiI41RJ6ezSri6Tnd3tsgYouLP6gfcRgU4H+8TmOou2cxdrgPxUNrOYm31K/A6Pg
	OBuEIJsLVG7eU4c9pJHSZDxgxbR46MBHGhctryPe0JiSKNPV0mFyya5uRET8Fxck4Dg2Yda50ca
	/87wj1vaorANXut9ACRARn0HmCNTzVJQgWv/JmyCfXb4tvJwk2MBqnJlLQ066qLJRSPHFQiNwz/
	QdtN/edV1mf2JMg==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <LcMJD6ZeWGuc53TkhYVHdx0kJUtZ8fHmVxXH@talkjune.com>
Date: Fri, 11 Dec 2026 09:37:27 +0000
Subject: [PATCH v3 2/5] RDMA/rtrs-srv: check that an I/O request header fits
 in its chunk
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@talkjune.com>
References: <gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@talkjune.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

rtrs_srv_rdma_done() takes the offset of an I/O request header in the
chunk from the immediate data sent by the client and only checks it
against the chunk size:

	if (msg_id >=3D srv->queue_depth || off >=3D max_chunk_size)

so the header may start in the last byte of the chunk. From there
process_io_req() reads the 2-byte message type, process_write() the
4-byte struct rtrs_msg_rdma_write and process_read() the 8-byte struct
rtrs_msg_rdma_read, and for a READ with one descriptor process_read()
copies the 16-byte desc[0] behind it. All of these reads can run past
the end of srv->chunks[msg_id] into the page that follows it, and a
descriptor read from there supplies the remote address, rkey and length
of the RDMA write, or the rkey of the SEND_WITH_INV, that the server
sends back to the client.

Check that the message type fits at the offset in rtrs_srv_rdma_done(),
that the header of that type fits in process_io_req(), and that the
descriptor of a READ fits in process_read(), each before anything of it
is read. A request that fails a check closes the path: with
always_invalidate the MR of the chunk is already invalidated by the time
process_read() runs, so no answer would follow.

A KUnit test with a stand-in ib_device (x86_64, KASAN, the page after
the chunk poisoned, hence "use-after-free") sends a request whose type
starts in the last byte of the chunk (the kt_* frames are the test's):

  BUG: KASAN: use-after-free in process_io_req+0xc8/0x830
  Read of size 2 at addr ffff88800261ffff by task kunit_try_catch/46

  Call Trace:
   <TASK>
   dump_stack_lvl+0x3f/0x50
   print_report+0xcd/0x620
   kasan_report+0xd9/0x110
   process_io_req+0xc8/0x830
   kt_post_send+0x287/0x2f0
   rtrs_srv_rdma_done+0x2a8/0x650
   kt_send_io_req.constprop.0+0xbe/0x140
   kt_hdr_tail_kasan+0x18c/0x280
   kunit_try_run_case+0x129/0x290
   kunit_generic_run_threadfn_adapter+0x3e/0x60
   kthread+0x1a5/0x1f0
   ret_from_fork+0x264/0x3a0
   ret_from_fork_asm+0x19/0x30
   </TASK>

With the header of a READ 8 bytes before the end of the chunk, the
RDMA write the server posts goes to remote address 0xffff888012345678
with rkey 0xdeadbeef, values the test had put in the next page. With this
patch both requests are rejected and the path is closed.

Not tested on RDMA hardware or with rxe, and only on x86_64.

Sashiko's AI reviews of two earlier rtrs-srv patches had already
pointed out that nothing checks that the header fits in the chunk:

Link: https://sashiko.dev/#/patchset/20260608134802.5019-1-aurelien@hackers=
.camp
Link: https://sashiko.dev/#/patchset/20260617-rtrs-srv-usr-len-underflow-v1=
-1-942e6414150a@gmail.com

Found and written with an LLM coding assistant.

Fixes: 9cb837480424 ("RDMA/rtrs: server: main functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 drivers/infiniband/ulp/rtrs/rtrs-srv.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/ul=
p/rtrs/rtrs-srv.c
index 8fdd1ec300..46d3d53169 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1064,6 +1064,12 @@ static void process_read(struct rtrs_srv_con *con,
 			    "Processing read request failed, invalid message\n");
 		return;
 	}
+	if (struct_size(msg, desc, sg_cnt) > max_chunk_size - off) {
+		rtrs_err_rl(s,
+			    "Processing read request failed, descriptor does not fit in the chu=
nk\n");
+		close_path(srv_path);
+		return;
+	}
 	if (sg_cnt) {
 		desc.addr =3D READ_ONCE(msg->desc[0].addr);
 		desc.key =3D READ_ONCE(msg->desc[0].key);
@@ -1180,9 +1186,13 @@ static void process_io_req(struct rtrs_srv_con *con,=
 void *msg,
=20
 	switch (type) {
 	case RTRS_MSG_WRITE:
+		if (max_chunk_size - off < sizeof(struct rtrs_msg_rdma_write))
+			goto err_size;
 		process_write(con, msg, id, off);
 		break;
 	case RTRS_MSG_READ:
+		if (max_chunk_size - off < sizeof(struct rtrs_msg_rdma_read))
+			goto err_size;
 		process_read(con, msg, id, off);
 		break;
 	default:
@@ -1194,6 +1204,10 @@ static void process_io_req(struct rtrs_srv_con *con,=
 void *msg,
=20
 	return;
=20
+err_size:
+	rtrs_err(s,
+		 "Processing I/O request failed, message type 0x%02x does not fit at off=
set %u\n",
+		 type, off);
 err:
 	close_path(srv_path);
 }
@@ -1301,7 +1315,8 @@ static void rtrs_srv_rdma_done(struct ib_cq *cq, stru=
ct ib_wc *wc)
=20
 			msg_id =3D imm_payload >> srv_path->mem_bits;
 			off =3D imm_payload & ((1 << srv_path->mem_bits) - 1);
-			if (msg_id >=3D srv->queue_depth || off >=3D max_chunk_size) {
+			if (msg_id >=3D srv->queue_depth ||
+			    off > max_chunk_size - sizeof(struct rtrs_msg_rdma_hdr)) {
 				rtrs_err(s, "Wrong msg_id %u, off %u\n",
 					  msg_id, off);
 				close_path(srv_path);
--=20
2.53.0


