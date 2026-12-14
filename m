Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241850;
	b=sX0kqqzl2f54rYvKTjZyOi74JeLcRDrMhgZcDxLjbVZBSvdVEBDsqMxV4tAzEuLoxB9m
	 t7oWpX52UQ4EECJw3lJWDXjbyUT5GW6oQzysxv6473tLirEHVftBWlin7zhQwv7rZBLge
	 64Rnt9i6gxrP3jOxio+dopHMM6AJAvQw2HPIPC+7KK6mm1hqdtDVhFKz9ImEHxYOPFiSi
	 FCliAwaoTszSiC8PfrDF5G+bPMECP3Sf/1Wy2TPwXftrdA6tMbh0p3PjVdPZ/baQvWKZk
	 g0R+6Xxyb9w5Ij6pzp989+WKGzQPYmt7DGTlF6zNfdB9TQgFoJHBg7TdBMjbBz2UYoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241850;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=cM/6Oioh/bzet+gtV4pe3zJ7ST8hdXSHUV4xhPRMmm0=;
	b=q7nOxH3nqiKzkKabdw99q0Jxfo1nNOY6UdVIgNVYfQaVhzUFul/GhGR0Mf8RGp2GPmOr
	 ED7jtYwT5+S4evvdR2J55BFfbhlmpr6dwf9knQZ+jgQW7qWEnieXv96Nhx1PonGVD22lw
	 LGDvqjwsVB48HY3+9THBCjkQIRZ7zVLwf6Xa4NhN8YO8Pt7LmBkWDcAM2p0KUW0ei0aQT
	 jAp9SFLmID5M2EPoJu1D3QQVx1feWwwqLOtbstMMmnzMxjYnxcw0dXqXayAfqGP2uk3vC
	 T9reJM8xRXuLtfz/vRNoXUGQC60tlVm+DiBlHpbdmBiiWloNDpyJezhjoRDgjhf3E9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=LJvKu8DE;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=Z+LHA0i8;
	arc=none smtp.remote-ip=104.30.0.229
Received: from a-ccj.cloudflare-email.net (a-ccj.cloudflare-email.net [104.30.0.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7DF606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:50:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D7DF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=LJvKu8DE;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=Z+LHA0i8
DKIM2-Signature: i=1; m=1; t=1797241848; d=talkjune.com; mf=PGIxYXVrYm5q
	b3U1Y2Eya3MyaDZ5aTRhcHZpN2djZ2phaDRzazdnYTRhc3ByNTRyaTM1MmFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:AyODhsQPPureiX9J+HFIAACytY5JLAJSqWxRWfwe9n4jsZmrHzlI
	Z+7Eo2Rd53vJ1qJ0esNOeQacau/yPz9t67UIjqtLQCkPfhmCTd9AIi6vpT9wPC0k/umPo6u2
	FIdlCjquXDmphXTsB9Of4TYxKcEUK8QZe0HHHZ5tH2K21ADZo5S1jmmnTznsw80oXCySdqQr
	6mGui4rphyEpw69FuPevigzCiMk+MwWNobtPqTDlwRD3Z1G3hMXqz+1Vws1vYY3P+3rxPfMX
	MNCymyn4FXd+NB/FLZyTw/cUhQSxvotL+jUEvErExO6iCHi3CM+w+gc9loCqtBS8c4XY0ran
	8Q==;
Message-Instance: m=1; h=sha256:BDyf6bgzktqaxfriaX2WPep5g1doQt21ugfueVdw
	6l4=:kCK+w1qztLzWN4QA/CuI/8UfUJFCocXZpL1zQnOSugw=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797241848; x=1797846648; bh=
	cM/6Oioh/bzet+gtV4pe3zJ7ST8hdXSHUV4xhPRMmm0=; b=LJvKu8DE3D5maH43R/4b9Aro3+H
	rulmsLfaCjDnw8v1ik0Arz0sx+K/eC02ES5OcdBbbpt8dWZLLeNvdD0HtrNU233W3lVgXoFyrYC
	HT5ycR3Q0C76tbNM+2tiFldA3W/wBt4yCX5IE2S8cHd7GsGfU954+W6NNKv1Cd0lYaEL9DSXrE6
	6QssmzyMZZf+RoV6/aqp01u8GcKOdIRg/Qm8C2LBkTnNI61pYsfJP0dPIA4FFBZOVZALxrhaP3w
	wJ6OXPmxaanNaleh0Bf+HyYezOwigh6KUR1lCKN76W0N2Mri1+Vek0lq35c3c/NimVp1Wk6/WIy
	K73g5tx7ruqJEQg==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797241848; x=1797846648; bh=
	cM/6Oioh/bzet+gtV4pe3zJ7ST8hdXSHUV4xhPRMmm0=; b=Z+LHA0i8GV+sEZBFj1CvMKpABdz
	jIx5rlgJlGMyRf/SWLtn1lOKn/inj6dwloJ3IKijmQABQYHNR0tdJaxZqOC/tCweh0lAoKxJMAu
	hker4+2Eyhlo0wk/YxhoQD87e5/UJuCCJl958BwcO8TOUB3raq4z9cW34pR3ObnARrrA1g00fcG
	d31UsVcmGsu5f7KN6yMQndBN0iDmuI9PSvEuefc0TT+RBVJX2dMgTGOAH3Q2L3VqlhVSnLEE3DD
	50xBv5nHxaMLjM50yrh9mROe0AvTAEJrmFzuCMbYzCy9FVwiyuV87Rmkw+3rdtByPRuxwF1Dy53
	KsP/SpJIuJMrlkw==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <cfXwurAaPaXpDqb5k20jVu77yD8mZKcTwI6o@talkjune.com>
Date: Mon, 14 Dec 2026 09:50:43 +0000
Subject: [PATCH v4 5/5] RDMA/rtrs-srv: read the message type and usr_len of
 a request once
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <zmpgofQkCOtOIrcT7sR8l11xAqG8ktqrwjRI@talkjune.com>
References: <zmpgofQkCOtOIrcT7sR8l11xAqG8ktqrwjRI@talkjune.com>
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

process_write() reads usr_len from the header of a WRITE in the chunk,
checks it against off, and then uses it again for data_len =3D off -
usr_len and for the pointer to the user data it passes to the user
module. process_io_req() reads the message type from the chunk and then
picks the handler, the length check for that handler, and the text of
the error message from it.

The chunk stays writable by the client while the request is processed
(every path of a session registers the same srv->chunks in an MR of its
own that allows remote writes, and with always_invalidate=3DN no MR is
invalidated), so these are not values the server can assume to stay the
same. As plain loads, the compiler may load them from the chunk again
instead of keeping them in a register, and a usr_len or type that has
changed since it was checked defeats the check: usr_len > off would then
make data_len wrap around and the user module would get a data pointer
and length outside the chunk.

Copy both out of the chunk into stack locals once with memcpy() followed
by barrier(), avoiding READ_ONCE() on the unaligned peer-controlled
offset (which can fault on arm64 CONFIG_LTO=3Dy), like process_read() does
for the READ header since the first patch of this series.

This is hardening: I have no test that fails without it. Built with W=3D1
and run with the KUnit tests of this series on x86_64, which do not
change the chunk between the two reads.

Found and written with an LLM coding assistant.

Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 drivers/infiniband/ulp/rtrs/rtrs-srv.c | 22 ++++++++++++++++++----
 1 file changed, 18 insertions(+), 4 deletions(-)

diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/ul=
p/rtrs/rtrs-srv.c
index 26657bdfe1..7bda17b7b9 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1138,6 +1138,7 @@ static void process_write(struct rtrs_srv_con *con,
 	struct rtrs_srv_op *id;
=20
 	size_t data_len, usr_len;
+	__le16 raw_usr_len;
 	void *data;
 	int ret;
=20
@@ -1147,7 +1148,14 @@ static void process_write(struct rtrs_srv_con *con,
 			     rtrs_srv_state_str(srv_path->state));
 		return;
 	}
-	usr_len =3D le16_to_cpu(req->usr_len);
+	/*
+	 * Copy usr_len out of the client-writable chunk once; off may be
+	 * unaligned, so avoid READ_ONCE() on req directly.
+	 */
+	memcpy(&raw_usr_len, &req->usr_len, sizeof(raw_usr_len));
+	/* Keep the compiler from reloading usr_len from the chunk. */
+	barrier();
+	usr_len =3D le16_to_cpu(raw_usr_len);
 	if (usr_len > off) {
 		pr_debug("rtrs-srv: Invalid usr_len %zu > off %u\n", usr_len, off);
 		return;
@@ -1188,14 +1196,20 @@ static void process_io_req(struct rtrs_srv_con *con=
, void *msg,
 {
 	struct rtrs_path *s =3D con->c.path;
 	struct rtrs_srv_path *srv_path =3D to_srv_path(s);
-	struct rtrs_msg_rdma_hdr *hdr;
+	struct rtrs_msg_rdma_hdr hdr;
 	unsigned int type;
=20
 	ib_dma_sync_single_for_cpu(srv_path->s.dev->ib_dev,
 				   srv_path->dma_addr[id],
 				   max_chunk_size, DMA_BIDIRECTIONAL);
-	hdr =3D msg;
-	type =3D le16_to_cpu(hdr->type);
+	/*
+	 * Copy the header out of the client-writable chunk once; off may be
+	 * unaligned, so avoid READ_ONCE() on msg directly.
+	 */
+	memcpy(&hdr, msg, sizeof(hdr));
+	/* Keep the compiler from reloading type from the chunk. */
+	barrier();
+	type =3D le16_to_cpu(hdr.type);
=20
 	switch (type) {
 	case RTRS_MSG_WRITE:
--=20
2.53.0


