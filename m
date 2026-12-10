Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887079;
	b=Vjsik5r6n99w0PB/Zyo7TH9Xxt/jaHK4RkL8xqoTPq0WcN1w+ZeL53Uv7UKxa/DcfPj0
	 ytBaDp9VKAwNyZC7FQx71rnUqw7ANPJ3rlfflW65ktKk+jtQ+ktnkOOgpOX/xMq/7iS3S
	 Jqx7ZwfwHP22JVgz5G86YvYTJmET+g64p3Eh//lqTgNPyRf+Bv6VWIgI7Qx7NOmNfs4Ev
	 2InbowgL0wHhMngWQNkjc/dz6NFhz0fSFAJF67RJayeX39D1LcOqS0Ngb9VA92vqJnMiT
	 yKQ971kfajrm4GJ7DqohjC39148tJZF9lnCJdZt8Eeh8y+hmyTH/QEnLHkS7zR14TuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887079;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=QlEdKsTl86sp2ofL2EOhCI9RWH2HGVC6x4W7tXuyTcw=;
	b=yCxK5Ogl3R/ANQUoy5LqdkFQJm3KwK9KchRFtMY4AuIFXpjAqOuK+f/gJRUqMkqgt+SO
	 ESqihAOiW8O8+lVttS0SObgrRr53LdpZIHwehuA1wDYSMxOgxQdxab3ZMMxYhaUJxJGf8
	 AUNoawbwO9mr7HfJuMmMmSQku5Hl+Zf8GmdNQK5rYEi1i8nqfRxVvWjMH4sbaK7gcP60T
	 1ZcxhtOnu/4mF+zqLFs8MYpa6OELHIYD8jLL2FN5KEo2BvdFYeJbCthJgbg8pWomUxoz3
	 8gncS1WGDEmG2FBsHG0NtftklC6tYeb6s0xWlSM6jEcaqYKRd7OiOI6AtTL1CpIZGYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b="Fb+0Fl/H";
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=VIqFy1eF;
	arc=none smtp.remote-ip=104.30.0.68
Received: from a-gi.cloudflare-email.net (a-gi.cloudflare-email.net [104.30.0.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFDE606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:17:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BFDE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Fb+0Fl/H;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=VIqFy1eF
DKIM2-Signature: i=1; m=1; t=1796887078; d=talkjune.com; mf=PGIxYXVqNWE0
	Yjd2b3plcWZ6cmozbnJlc2U3dGtrN2lleHh2NmphNnhuMmNsM2h6dTM1dmFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:hn+3gHEvjZS4COFT+ZxYE8byHfmWW2BptpdDacJcmCAPQWiLFQaw
	P8sWMnImtwRTW+HFMd+GbAewSCj64gnTYdjKJeHocdDxlK663CqBN3vXEkESn++/HBakhbWK
	euMfhWmgM2j0Y73r47zcPtPcz+8LPr7rQIwHR40CPzZUtMCAXt/dyZ/qwaDuRG2PPHy/3+e3
	L9FATATv7uVlzS6rIRh6RPMNXf6mDZv4JTxXmr/0pFmANLoBqlTVVbNh5m6xFS1AxaUVlZrm
	+UoNeKw2FGaWHPe5Rrolr2aXwI2Y+c6bnP9Wdx4NO3aqFfYoB04Mn54owNRlEoaJb6Aq5wY/
	pA==;
Message-Instance: m=1; h=sha256:AhYaA7fK7BoAkiuhG91cBoLKshfThAl5SEmIJ/ie
	jYI=:vTvNO2c33/ekb3alaH9HNpkFVOmaSUtsAQOeBJE17IU=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796887078; x=1797491878; bh=
	QlEdKsTl86sp2ofL2EOhCI9RWH2HGVC6x4W7tXuyTcw=; b=Fb+0Fl/HqtmwiD83/CAgWdO4Eoc
	vVTCHFbDI/MtZNG/8aEELWUG1bwWFCEMhIg03bUhon/NUvOo2KSGEAaH++Kj/RJrFcGLRVniIMi
	IfFxal3Svr4+WLrWKI5aic2Z4pu8Ml1DMo5KXjyu3K7pKcf6jW4I1An5VOvqc8YRB3eZ3WJuafj
	6jgc/TjSGXR22cohFxieoCdJpNUX0ygLx+K6fssMy8geoHlIy0wFVxEFrYvAWYzUkwfU++iL/dC
	cp2ylT5iYXHIEmIkqDTMi1IMD5fIUDh5X1WLtryGx+e/DAu64hu/GId3paLO1BX+jsS01UMtyWY
	cpy+kpxQvSd1E2Q==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796887078; x=1797491878; bh=
	QlEdKsTl86sp2ofL2EOhCI9RWH2HGVC6x4W7tXuyTcw=; b=VIqFy1eFksI+y4/4bJziNMYqUQj
	ujZv94NMV7p2/7a7zyejIETWp2DOrCdlYcLLy2HrdDm2aTfblcf6/Wgacyw9tVenzXp+FKaHZut
	POEETrqi/2KXmqyRKdI8mNf2VwWEmbelCZd4cm4nVDw7NVKrOyQ1FRrpKuGoSqjt9zu862kTvQx
	Q8z4SDotJelDPlJbfN62yoFsvXyB1XmAlMecn7VNPCMhO0lgD7+UAX5K9+olUUwVOPaAD+x4lK/
	WYz6C/KlMScEWbBS8dyrG/u82sEzu3N/0x60gi5GYzydyqH4NXyzk++92CErWA4pN12/PkSIgSI
	tLBJrmZ2gz2a8BA==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <bBIhbVa2SOF1oNzJTcjFDNNiYrVL2YdFN7gl@talkjune.com>
Date: Thu, 10 Dec 2026 07:17:48 +0000
Subject: [PATCH 1/3] RDMA/rtrs-srv: check that an I/O request header fits in
 its chunk
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <ADQwIcKbGOIdusHYunhWcRwvX5hHsbq2Nj8H@talkjune.com>
References: <ADQwIcKbGOIdusHYunhWcRwvX5hHsbq2Nj8H@talkjune.com>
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
rtrs_msg_rdma_read, and for a READ with one descriptor rdma_write_sg()
and send_io_resp_imm() later read the 16-byte desc[0] behind it. All of
these reads can run past the end of srv->chunks[msg_id] into the page
that follows it, and a descriptor read from there supplies the remote
address, rkey and length of the RDMA write, or the rkey of the
SEND_WITH_INV, that the server sends back to the client.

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
with rkey 0xdeadbeef, values the test had put in the next page. With
this patch both requests are rejected.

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
index 5314599d2..43d926305 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1060,6 +1060,12 @@ static void process_read(struct rtrs_srv_con *con,
 			    "Processing read request failed, invalid message\n");
 		return;
 	}
+	if (struct_size(msg, desc, le16_to_cpu(msg->sg_cnt)) >
+	    max_chunk_size - off) {
+		rtrs_err_rl(s,
+			    "Processing read request failed, descriptor does not fit in the chu=
nk\n");
+		return;
+	}
 	usr_len =3D le16_to_cpu(msg->usr_len);
 	if (usr_len > off) {
 		pr_debug("rtrs-srv: Invalid usr_len %zu > off %u\n", usr_len, off);
@@ -1169,9 +1175,13 @@ static void process_io_req(struct rtrs_srv_con *con,=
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
@@ -1183,6 +1193,10 @@ static void process_io_req(struct rtrs_srv_con *con,=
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
@@ -1290,7 +1304,8 @@ static void rtrs_srv_rdma_done(struct ib_cq *cq, stru=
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


