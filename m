Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241734;
	b=PZa4PVwvH5oB2WBrvMiYT9VuQ7zdkNhMVzjiQ946TNp17SxhwGz2bOIFCNEnKpv6igNW
	 WNE6Wz0U2jilePI1/DFJANmCIO5trqRXJOPsVB2aqOU3waqCF7zRw4tiHND1M6tSe9YPo
	 YocceJHycQ66oWNP6mrKYy65licGKloowhoukZb3ultCgpWS6hj+z45k4kNRZPeNPL5ia
	 iKl0G2y6xh/7bgWw+hi+u2/K+m8UkQ7yHZbr7glLLzFDd1Zioy1hBhXQxYdEQp8pGBbB2
	 7dGLxmoMjbKAViSpQO9RbKM8dJRkotiUBE1je3xqLXxWP9Qy0o/UyAJm9k9jb6D4sfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241734;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=s7bNT3KgS57JAFKS2nUCJ0+k26zqQkPrDmPimj3nuw8=;
	b=HDNDI/3eqcF5zRzcTubtzJWojzZvNCaHN2WEtfr6XDxPd4KupIQcYTE7hL5TW/+pEI3k
	 fryNoZzGMvmWroQ1Wat+lC4IkpxKPiI26SQi1TFX8RoqqwhP1XOj3TS/cGy5gvrLoJlHr
	 PP31OSeJsLz4pUJaL6CeNpgVrr68L8XM4LUq2PjXzbrJ6xaa+1tmEwKKri86Qxgdv1uqX
	 dsM9+bzBtAV4t5v+vOPUPxzFptLeqtkL8r3YX1TqEVRyOQ+lM64t6lz9IeG3EsBpXTIWH
	 ze2FdEDA124w7XXGtX2fWBcyVBgsInSPZtwvSCk6pPHh3svtCG+sFF+fOpG69uy8JLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=atLC38yM;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=HTK12GAf;
	arc=none smtp.remote-ip=104.30.0.68
Received: from a-gi.cloudflare-email.net (a-gi.cloudflare-email.net [104.30.0.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086FC606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:48:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 086FC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=atLC38yM;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=HTK12GAf
DKIM2-Signature: i=1; m=1; t=1797241733; d=talkjune.com; mf=PGIxYXVrYmM1
	bzJ2bG5tNmI2aHp1M2V4YWxlM3Nyb2h5NGk0cGY1dzRlNnpwZ3d6bDU0Y2FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:akdTGZtJwZM+j/nDluCxmz4pY457vtTRoFgrtpS1AGm4r92VG4Ul
	EcURPx+f0ySp0E3AOU8bl3zi5xj/vg4yQjBVKocZXLBM2QiiunF+maTl8R7DgjQOKmHrU3ZG
	+ZTxzUF7xbO7NzwhNTND76XNuGdaxeveKPSvBjKVJRvJs6WT1JPHyO+tMyUVdeQw8o3uskP8
	Smbtzb3VyxmKK/0dsKSqIeW6AaZowzo83BjeBrPHHBFIXeHfnh/9XakAP9JpEYjYJn364i01
	05bU7ucrAuouA1yl5vo96ihT0R8J1CIH0woALKfuClFv/KLvgfW7ZkoaGJtPyCWmaE/pONPi
	UQ==;
Message-Instance: m=1; h=sha256:tFWrxkbKHov3NJjUbTqlrvqOfCDIjihb+UQ1SZ2F
	5D4=:Yz8QJq784//Aoi/0DuLCMBgaMsbiGHWrdRY+A74Iu9Y=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797241733; x=1797846533; bh=
	s7bNT3KgS57JAFKS2nUCJ0+k26zqQkPrDmPimj3nuw8=; b=atLC38yM1rQqNR/3j/+6Wo9D8mr
	F6mNZ+1fOAWvlxKBiVCbDPcuJagvDhFTKRRDP5FtuOaxbYbWaNS/2uxCEM99o245XQwujj98B+A
	+0mpAB5dYIuOnBDZI3/r0CGhVXMmv298wY7h+ZROky1IRHWhCjimkMU96fi6G/4DYCu33ruEF7N
	07SK21tQVem9vLWvKP8HBOAKIJTbw3hK7WzqtT4+yzGG1iuSUyg0HlHEbulQ/j+7KQySjJg82Jd
	/XlcfQM8JAijnBO67rnX82yEjYpXVGYdN4EJoQ3rVTgAxQZbSCaWMELvuurN6Xw89WrrilWaAAk
	vAsCTem1Qz8r+3w==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797241733; x=1797846533; bh=
	s7bNT3KgS57JAFKS2nUCJ0+k26zqQkPrDmPimj3nuw8=; b=HTK12GAfDSQv7f2WovqFVWkPOAm
	SkD2bNTIK0ALkudW48a5sY1du4mOIajdR7CXVdKKbeQRdVMCm/UEs3fMalBUxk52ybCnbPbxTUS
	Bs8zjOhsfsNua9dDewx8PvVwmaQnGtJQnGALeIqizwwlFRc3J0sjja1AmWWtH0asy3845/a/Zt+
	mSrxE3Ly0lQfrOkP4vcvhZ5cfQZH0DB4h8HIHxROeCmT1s8yLHs7InPGiu8I3qW9oC0wMhZAEJ+
	9SXWD+la4pAuaWSrP1j9hxBnvEmWPM3oKvRt4xIAiO4POGq71LSWxQZLhtKQxtx4JHexxw2XwbH
	7I1V8/aWj7yXvRw==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <nuisk1s7VzNwHiE3VZ2Vk1FpLShzLsYOs47p@talkjune.com>
Date: Mon, 14 Dec 2026 09:48:49 +0000
Subject: [PATCH v4 4/5] RDMA/rtrs-srv: do not send more than the read data
 to the client
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
References: <zmpgofQkCOtOIrcT7sR8l11xAqG8ktqrwjRI@talkjune.com>
In-Reply-To: <zmpgofQkCOtOIrcT7sR8l11xAqG8ktqrwjRI@talkjune.com>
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

process_read() reads data_len =3D off - usr_len bytes into the start of
the chunk, and rdma_write_sg() then writes desc[0].len bytes from the
start of the chunk to the client. desc[0].len is only checked against
max_chunk_size, so a READ that asks for a few bytes but gives a long
descriptor gets back the rest of the chunk as well: its own request
headers and whatever earlier requests of the session left there.

A client sets desc[0].len to the length of the buffer it registered for
the data, which is data_len (rtrs_clt_read_req()). Reject a READ whose
descriptor is longer than the data the server reads for it. The length
checked is the one in the copy of the descriptor that process_read()
keeps, which is the one the answer is built from.

A rejected READ closes the path. That is what already happened to a
descriptor longer than max_chunk_size, which rdma_write_sg() refused and
rtrs_srv_resp_rdma() answered by closing the path; and with
always_invalidate the MR of the chunk has been invalidated by now, so no
answer would follow a bare return.

Tested with a KUnit test (x86_64, stand-in ib_device): a 512-byte READ
with desc[0].len 131072 made the server post an RDMA write of 131072
bytes, 130520 of them a marker the test had left in the chunk before
the request. With this patch the request is rejected and the path is
closed. Not tested on RDMA hardware or with rxe.

Sashiko's AI review of an earlier rtrs-srv patch had already described
this case:

Link: https://sashiko.dev/#/patchset/20260612-master-v1-1-70cde5c6fdc9@gmai=
l.com

Found and written with an LLM coding assistant.

Fixes: 9cb837480424 ("RDMA/rtrs: server: main functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 drivers/infiniband/ulp/rtrs/rtrs-srv.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/ul=
p/rtrs/rtrs-srv.c
index ba8bbe0d65..26657bdfe1 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1086,6 +1086,14 @@ static void process_read(struct rtrs_srv_con *con,
 		pr_debug("rtrs-srv: Invalid usr_len %zu > off %u\n", usr_len, off);
 		return;
 	}
+	data_len =3D off - usr_len;
+	if (sg_cnt && le32_to_cpu(desc.len) > data_len) {
+		rtrs_err_rl(s,
+			    "Processing read request failed, descriptor length %u exceeds data =
length %zu\n",
+			    le32_to_cpu(desc.len), data_len);
+		close_path(srv_path);
+		return;
+	}
 	rtrs_srv_get_ops_ids(srv_path);
 	rtrs_srv_update_rdma_stats(srv_path->stats, off, READ);
 	id =3D srv_path->ops_ids[buf_id];
@@ -1095,7 +1103,6 @@ static void process_read(struct rtrs_srv_con *con,
 	id->sg_cnt	=3D sg_cnt;
 	id->need_inval	=3D need_inval;
 	id->desc	=3D desc;
-	data_len =3D off - usr_len;
 	data =3D page_address(srv->chunks[buf_id]);
 	ret =3D ctx->ops.rdma_ev(srv->priv, id, data, data_len,
 			   data + data_len, usr_len);
--=20
2.53.0


