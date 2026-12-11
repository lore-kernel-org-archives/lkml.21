Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981703;
	b=njBhzwGTfQfi703RSDkaxaah3kU/eaOEgWpLWgmCcT2vIFXcu6x/zYRt6pV/5+WkcikR
	 G3sDhPz+KJm8tMfgThkx1Vbp55GDocASTH6anQYrEyBanpPCaoQiArsbx2mlAuDcB5Zfr
	 IffYlKNF9Z4UdC6wpzxHnkLqsBDKLLB7nrF1Cp7GDpNZj9itoy7oH2ivku8daLFajo+6k
	 ofHNqG68lKZqSZ4E9cDAst4UP03mEBlqBgUMcx/Jo6MiF2B2ObD1C/8nB1twVuKMxzqto
	 yjBlXDa3oy60cnES9G75SPI7T2+Zv85Ojk2SLFPns8Owk2bqwgg/xQ5IXNC3hcYxsdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981703;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=15ySzmBQDhb42JBQoZl9l1/+FWB5tSBbtsDPxmCjE7o=;
	b=tpnnf09bgAR+juMIvD5SjEwYcrh1YFNJjuR8y6ms4zNHu0KJOEhvVHn+Q2m0o+3B40o1
	 wG4YC5AL4pUySOoj7IIQlPd57cNgQ2OyU2ojXXtCpouX9mho7Dh3oN1SM1TPrhXXjjDud
	 XyU570PXBhcf6Ve671LpZSvqh7kWv44fe/jIsm3Omq+DwGEMIcu3LINrXvO/HSx2P1qVF
	 IH2+KfIUqZzBS14xoQ/qsrw9VLdV8mXeB8WFRCcXgbcQ8k1Sr9Udlf8HbdWDBZ4X5nuud
	 qidoXi6IrQpPBN6+/dpBoH0aHQbv50DdAbTV+JEkjS4vFQMBMY7uyRCSKiwa3ujQjig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b="Ydywov/e";
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=YIGBi52o;
	arc=none smtp.remote-ip=104.30.0.68
Received: from a-gi.cloudflare-email.net (a-gi.cloudflare-email.net [104.30.0.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB7A9606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:35:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB7A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Ydywov/e;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=YIGBi52o
DKIM2-Signature: i=1; m=1; t=1796981702; d=talkjune.com; mf=PGIxYXVqNmw3
	YW9rc3JzZ2JqdXhwZ3U2eTJ1MmVvb2tha242aXVtemw0M3BlcTRqMmNjc2FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:H6a7RTrDQs4l+1+LIm2NKCcnhxoZjoQqqW2pc5SpBBR7ChUXyxmc
	zO28/PMoNPM45FoZPXxHMDfIOAp2d0C8OwSaLw5Gyuec20X6l8Lw84DWoMSygDDo/HGjMlId
	7jPWiF7MceHhE9MbLmV3TG9o0pzAQSn40bXCtLzeH/2TI3CXJ473EPVUooqsXb3tYTOr7SlP
	NVMzJuFK2ImkNQrW4gpcvIY7UdsXvP2WeAOegQ9JL9cowZL8VyDNTx85ws9AGAgvCc/wr59w
	qd1YIcpfujvM6BVKa9JdtoE6ojhJ8cPLm/kbOo4gMnlOgBXTy8sS7+osplEhGZ6IHyNNsaft
	Sw==;
Message-Instance: m=1; h=sha256:+FFRBlTQC42YolTlkuoZkzv9WhWVvqHvci018WMD
	Vc8=:obUIAeJb4BnX6YHeUuRpKeUa0ausTp+sPFlEONRKAEM=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796981702; x=1797586502; bh=
	15ySzmBQDhb42JBQoZl9l1/+FWB5tSBbtsDPxmCjE7o=; b=Ydywov/eGOCYEPgWQOad6Z9zy92
	5X/ToiL9LofAjr0gBSWbdML2xtGyjAJKIDMOE0bDUDlEfy5zmbQv/zDgXjSlwjAFpcSgxz+VGAK
	rdCjpcGXtPJnD1xjssqy92PsJZj4+BfaulTrfD7OKg7vScA9AKyvrORwRGdQzMxoObTGjCb2Vvc
	qYyykA+0pOWATgvpnhwa0m0FhFGBwAxtzbA8PScyCH+Y995FDHQ45Xde5zy0QmnE0mZUqziz313
	QpmWRzkAg13561vfS4CB92RDolIyHuKUYwl4rlKrJa9obwxLQcanRYI5XDkDtIvINioxof1+OO1
	YsSc4FLv5S9SFsQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796981702; x=1797586502; bh=
	15ySzmBQDhb42JBQoZl9l1/+FWB5tSBbtsDPxmCjE7o=; b=YIGBi52ojvRDaUM+mTaLRwDepE6
	2lkzLj53axfLaTnFp/B82XMNRSnlJorn9AVHcalebfKN0+xJtDIzh+dA2pM/pYu7GSmc9pmTYYR
	qbWxzFhBJLCFFwVZupUGzrhjKxJu9Ba5SM+G3o6elQICL7kzmp0MoOaLHYgjJ8LiDdQOeBC0wsy
	5gnVQ8Wk11LSBlnnyPUdrzlxJ4PXjYDRwqXio0IprPDayQ6XJALDwmmufZEpkNzB/6Q4/7e5LJs
	4mYs0lETJkv36TOyEW7R7+bnPyRtH34GqF/XOylBiq78B0sSnl9kQlml21ewyZ90TxRAFX54snq
	zCf5yzQNNrRl1EA==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <dO37JApqgQNwJXVuMAcBbHyxTs6frWJbeI1c@talkjune.com>
Date: Fri, 11 Dec 2026 09:34:59 +0000
Subject: [PATCH v3 1/5] RDMA/rtrs-srv: answer a READ from a copy of its
 request header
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

process_read() checks the READ request header in srv->chunks[buf_id],
stores a pointer to it in id->rd_msg and passes the request on. When the
I/O is done, rtrs_srv_resp_rdma(), rdma_write_sg() and send_io_resp_imm()
read sg_cnt, the invalidate flag and desc[0] through that pointer again.

The client can write to the chunk in the meantime. Every path of a
session registers the same srv->chunks in an MR of its own that allows
remote writes, rtrs_srv_rdma_done() invalidates only the MR of the path
the request arrived on, and with always_invalidate=3DN no MR is
invalidated at all. A response can therefore be built from a header that
is not the one that was checked, and a check of the header in the chunk
can be bypassed by changing the header after it.

Copy sg_cnt, the invalidate flag and, for sg_cnt =3D=3D 1, desc[0] into
struct rtrs_srv_op when the request is accepted, and use only the copy
from then on. rd_msg is not needed any more and is removed. Every field
is read from the chunk once, with READ_ONCE(), so that the compiler
cannot load it again after it has been checked, and so is usr_len, which
the same function checks and then subtracts from off. sg_cnt is now
compared after le16_to_cpu(); before, the raw value was compared with 0
and 1, which only differs on big-endian.

A KUnit test with a stand-in ib_device (x86_64, KASAN, the page after the
chunk poisoned, hence "use-after-free") accepts a READ with sg_cnt 0
whose header ends at the end of the chunk, sets sg_cnt to 1 in the chunk
while the I/O is in flight, as a write through the MR of another path
would, and then answers the request. Before this patch (the kt_* frames
are the test's):

  BUG: KASAN: use-after-free in rdma_write_sg+0x1cb/0x7f0
  Read of size 4 at addr ffff8880026e000c by task kunit_try_catch/56

  Call Trace:
   <TASK>
   dump_stack_lvl+0x3f/0x50
   print_report+0xcd/0x620
   kasan_report+0xd9/0x110
   rdma_write_sg+0x1cb/0x7f0
   rtrs_srv_resp_rdma+0x201/0x380
   kt_send_io_req.constprop.0+0x12a/0x140
   kt_read_sg_cnt_flip+0x157/0x570
   kunit_try_run_case+0x129/0x290
   kunit_generic_run_threadfn_adapter+0x3e/0x60
   kthread+0x1a5/0x1f0
   ret_from_fork+0x264/0x3a0
   ret_from_fork_asm+0x19/0x30
   </TASK>

A second test accepts a valid 512-byte READ and grows desc[0].len to
131072 in the chunk while the I/O is in flight: the server posted an RDMA
write of 131072 bytes, 130520 of them bytes the request had not written.
With this patch the server answers with the header it accepted, and both
tests pass. The tests write the chunk from the stand-in for the I/O. Not
tested with two real paths, on RDMA hardware or with rxe, and only on
x86_64.

Found and written with an LLM coding assistant.

Fixes: 9cb837480424 ("RDMA/rtrs: server: main functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 drivers/infiniband/ulp/rtrs/rtrs-srv.c | 45 ++++++++++++++++----------
 drivers/infiniband/ulp/rtrs/rtrs-srv.h | 10 +++++-
 2 files changed, 37 insertions(+), 18 deletions(-)

diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/ul=
p/rtrs/rtrs-srv.c
index 5314599d29..8fdd1ec300 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -210,8 +210,8 @@ static int rdma_write_sg(struct rtrs_srv_op *id)
 	struct ib_sge *plist;
 	struct ib_sge list;
=20
-	sg_cnt =3D le16_to_cpu(id->rd_msg->sg_cnt);
-	need_inval =3D le16_to_cpu(id->rd_msg->flags) & RTRS_MSG_NEED_INVAL_F;
+	sg_cnt =3D id->sg_cnt;
+	need_inval =3D id->need_inval;
 	if (sg_cnt !=3D 1)
 		return -EINVAL;
=20
@@ -220,7 +220,7 @@ static int rdma_write_sg(struct rtrs_srv_op *id)
 	wr		=3D &id->tx_wr;
 	plist		=3D &id->tx_sg;
 	plist->addr	=3D dma_addr + offset;
-	plist->length	=3D le32_to_cpu(id->rd_msg->desc[0].len);
+	plist->length	=3D le32_to_cpu(id->desc.len);
=20
 	/* WR will fail with length error
 	 * if this is 0
@@ -236,8 +236,8 @@ static int rdma_write_sg(struct rtrs_srv_op *id)
=20
 	wr->wr.sg_list	=3D plist;
 	wr->wr.num_sge	=3D 1;
-	wr->remote_addr	=3D le64_to_cpu(id->rd_msg->desc[0].addr);
-	wr->rkey	=3D le32_to_cpu(id->rd_msg->desc[0].key);
+	wr->remote_addr	=3D le64_to_cpu(id->desc.addr);
+	wr->rkey	=3D le32_to_cpu(id->desc.key);
=20
 	wr->wr.opcode =3D IB_WR_RDMA_WRITE;
 	wr->wr.wr_cqe   =3D &io_comp_cqe;
@@ -347,15 +347,10 @@ static int send_io_resp_imm(struct rtrs_srv_con *con,=
 struct rtrs_srv_op *id,
 	int err;
=20
 	if (id->dir =3D=3D READ) {
-		struct rtrs_msg_rdma_read *rd_msg =3D id->rd_msg;
-		size_t sg_cnt;
-
-		need_inval =3D le16_to_cpu(rd_msg->flags) &
-				RTRS_MSG_NEED_INVAL_F;
-		sg_cnt =3D le16_to_cpu(rd_msg->sg_cnt);
+		need_inval =3D id->need_inval;
=20
 		if (need_inval) {
-			if (sg_cnt) {
+			if (id->sg_cnt) {
 				inv_wr.wr_cqe   =3D &io_comp_cqe;
 				inv_wr.sg_list =3D NULL;
 				inv_wr.num_sge =3D 0;
@@ -363,7 +358,7 @@ static int send_io_resp_imm(struct rtrs_srv_con *con, s=
truct rtrs_srv_op *id,
 				inv_wr.send_flags =3D 0;
 				/* Only one key is actually used */
 				inv_wr.ex.invalidate_rkey =3D
-					le32_to_cpu(rd_msg->desc[0].key);
+					le32_to_cpu(id->desc.key);
 			} else {
 				WARN_ON_ONCE(1);
 				need_inval =3D false;
@@ -512,7 +507,7 @@ bool rtrs_srv_resp_rdma(struct rtrs_srv_op *id, int sta=
tus)
 		return false;
 	}
=20
-	if (status || id->dir =3D=3D WRITE || !id->rd_msg->sg_cnt)
+	if (status || id->dir =3D=3D WRITE || !id->sg_cnt)
 		err =3D send_io_resp_imm(con, id, status);
 	else
 		err =3D rdma_write_sg(id);
@@ -1044,8 +1039,11 @@ static void process_read(struct rtrs_srv_con *con,
 	struct rtrs_srv_sess *srv =3D srv_path->srv;
 	struct rtrs_srv_ctx *ctx =3D srv->ctx;
 	struct rtrs_srv_op *id;
+	struct rtrs_sg_desc desc =3D {};
=20
 	size_t usr_len, data_len;
+	bool need_inval;
+	u16 sg_cnt;
 	void *data;
 	int ret;
=20
@@ -1055,12 +1053,23 @@ static void process_read(struct rtrs_srv_con *con,
 			     rtrs_srv_state_str(srv_path->state));
 		return;
 	}
-	if (msg->sg_cnt !=3D 1 && msg->sg_cnt !=3D 0) {
+	/*
+	 * The client can rewrite the chunk until we have answered, so read
+	 * each field of the header once and work on that copy from here on.
+	 */
+	sg_cnt =3D le16_to_cpu(READ_ONCE(msg->sg_cnt));
+	need_inval =3D le16_to_cpu(READ_ONCE(msg->flags)) & RTRS_MSG_NEED_INVAL_F;
+	if (sg_cnt > 1) {
 		rtrs_err_rl(s,
 			    "Processing read request failed, invalid message\n");
 		return;
 	}
-	usr_len =3D le16_to_cpu(msg->usr_len);
+	if (sg_cnt) {
+		desc.addr =3D READ_ONCE(msg->desc[0].addr);
+		desc.key =3D READ_ONCE(msg->desc[0].key);
+		desc.len =3D READ_ONCE(msg->desc[0].len);
+	}
+	usr_len =3D le16_to_cpu(READ_ONCE(msg->usr_len));
 	if (usr_len > off) {
 		pr_debug("rtrs-srv: Invalid usr_len %zu > off %u\n", usr_len, off);
 		return;
@@ -1071,7 +1080,9 @@ static void process_read(struct rtrs_srv_con *con,
 	id->con		=3D con;
 	id->dir		=3D READ;
 	id->msg_id	=3D buf_id;
-	id->rd_msg	=3D msg;
+	id->sg_cnt	=3D sg_cnt;
+	id->need_inval	=3D need_inval;
+	id->desc	=3D desc;
 	data_len =3D off - usr_len;
 	data =3D page_address(srv->chunks[buf_id]);
 	ret =3D ctx->ops.rdma_ev(srv->priv, id, data, data_len,
diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.h b/drivers/infiniband/ul=
p/rtrs/rtrs-srv.h
index 3d36876527..a6c9ba26ee 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.h
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.h
@@ -52,7 +52,15 @@ struct rtrs_srv_op {
 	struct rtrs_srv_con		*con;
 	u32				msg_id;
 	u8				dir;
-	struct rtrs_msg_rdma_read	*rd_msg;
+	/*
+	 * Snapshot of the READ request header, taken in process_read() after
+	 * it has been checked.  The chunk it came from stays writable by the
+	 * client while the I/O runs, so the completion path must use this copy
+	 * and never read srv->chunks[msg_id] back.
+	 */
+	bool				need_inval;
+	u16				sg_cnt;
+	struct rtrs_sg_desc		desc;
 	struct ib_rdma_wr		tx_wr;
 	struct ib_sge			tx_sg;
 	struct list_head		wait_list;
--=20
2.53.0


