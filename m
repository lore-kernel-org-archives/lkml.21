Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796982279;
	b=LP3fybVuEMbs/gouC3LsOnPHs1bYv14cfuSL+WkAjwmMp5WVgyQ8/yMgBF+4OBGciqOQ
	 w09d3u6zPtAjzk79KHWQUVMxt0eV9uiHWHbD5YLyq/eTxG7let8bYc45saVA7YUij3OtD
	 BlZ3R1hKyWPu70wAG/lDZBMuRvwqwUCdLn7Lku9152uYC9RbUqy8OgcPD+xXg/m4E8STE
	 Aszs7wu/j5hwY8A+Uvwdt45UTtyuKRRLy99zrIL/fLY9/kGf6EGnYGjBRK/xOpX6QgexD
	 6IJvv2YoepNuQAFPHoq0+OuIp8CWouLYHF3MDynyG2qpR264XQyNTMpuXQBn+o7kyBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796982279;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=oqFT0rAdMmJjW4shrwRXDxBHsW2TYfHS/D5ikCBvL4o=;
	b=xZELfYk/8Qcybnvu9lyWTnz+s2myKijBACXMvpQYqEsNv2VYYy7CmUvMI7d2AuMkx8SZ
	 h+2iWI4eTWJen28bcqPxpuDdIYFLUExsdiG+S3thVX+1sNcGWcQjW5ThE9T1wXRYN5not
	 3Sh0IVJsfda9kR5D1WBJcrf5BhE+Xg2KuP2xPUjIGhJOK796Htvgao9aUZpF2qzrI0Gzt
	 jZcbNOpkubnEN9D7kS3NyHSTcVsdXIN4cT2PeHqpAgpSbrap+HroP+ISOed+lsBK+0vP+
	 ONyY7wZrrJS1acJNFS1vDiXsf+pYcX3tCSGOa3sEs5OYuDorMfUkS0ZEXN/6pawiI1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Qp3cnMdI;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=Eew63rhT;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23A1F606A6B2
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23A1F606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Qp3cnMdI;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=Eew63rhT
DKIM2-Signature: i=1; m=1; t=1796982270; d=talkjune.com; mf=PGIxYXVqNjMy
	Z2VqanFvdmpyZnpyemZiNG5uZW1rbGh5cTZ0d2ZodnVkNWNvaHB3Mng0N2FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:Ko0/LZlE85XhMzhMcv/MCW/zjIi119M9a4Hjd48SBxnyxnPeVFlx
	Lew+K14++C6RaS4B4IjI2TxRg9O030wtKek9ALhF6+GlvD7blRtS36e/xDtnAZz7XNPrn4rx
	nooR8GgBNQRaiCevTQr4Z0JsaTxeME1SsFVoAd0mZhLEqrxaEEtAZkwFHeQJMoRy0mVeKDsj
	uFxLvcedssjwTh6aymSfpCKeq0SkkA3cERUIayCSI3YzNHMjFi2DGQeE8sEjSc11X291ppKU
	xmT4f20D8074a2miPAjYsmPMlktMLNtJfzbi7KdpLQm7KxGq0AoIakTdFo8jbyZCteh3MYIR
	wA==;
Message-Instance: m=1; h=sha256:V8/+YoxJ524idNuf8ksl70ONFCox2a5y5xxJ7faJ
	hUc=:Dng3vBSHltiuCNAY3TJFTqlDxj8q3zABYZxVa1pa7yg=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796982270; x=1797587070; bh=
	oqFT0rAdMmJjW4shrwRXDxBHsW2TYfHS/D5ikCBvL4o=; b=Qp3cnMdIi/+WehihsJFTnhy1Mxu
	0/Z9V/NeJKRBDO4yw7PFFxijmNnwjY9e5CpPgbscE9CqpdxCejRWfvSOvgquUIzIEEWH1UpLhp/
	DdWtO1p4+jXY4jOOa1FC2B9qHrRhb5i3QvorFkAx+io2G8G3koY0LYWpC5s4y0rXxc+6imLZLjW
	V2sRhCTDs9PwhtQanHQFqhiQzhU7XWRenVHgBYZfDQGlb5KlWqB9caEO29qA6UcJI3NjQpMk5bt
	TToHRWl6t6pqwtaSxs1IJSJOdkUkKR8DWT2cCkO2vyxeFPqNtBiuiHSvXBSH8O/Dcxx94HIXy+B
	rLhCxrQbRNzMFhA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796982270; x=1797587070; bh=
	oqFT0rAdMmJjW4shrwRXDxBHsW2TYfHS/D5ikCBvL4o=; b=Eew63rhTAj3VY9qRn4KvVFWlcF8
	dawjo0jUCrZ2y2NBmOnDVwLFgSJ++2wHl3o6GcHa5u4G/7RqX5TLR0QpGmOT1bv//637KX2sS6v
	3fXvdPpIqgQ0yeSr0tHblC0eYmubYY7RVGzEVVQOtU/yTL7YNpGHxHakeF0xFG2ErDWmg7bFmtz
	5E0vhia07MybIm9+lpeXSbOEkrAsFQz9ht4oCUTszCTsUpoTutNxnODwH67yyZfBxtL1AHKBfZT
	c7E3ZIRgmt/iqx62xeiNoKCB3tHn6FGtpePFSGm9YzbyjXdcW7cx+UvDQriFvHiIzRyZfc7XmS4
	+3bspE4Uy1BRGmQ==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <AsDlfqoKXJ04NI07cQ1cBpkv1OwSVRh6FYkE@talkjune.com>
Date: Fri, 11 Dec 2026 09:44:28 +0000
Subject: [PATCH v3 5/5] RDMA/rtrs-srv: read the message type and usr_len of
 a request once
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

Read both with READ_ONCE(), like process_read() reads the fields of a
READ header since the first patch of this series.

This is hardening: I have no test that fails without it. Built with W=3D1
and run with the KUnit tests of this series on x86_64, which do not
change the chunk between the two reads.

Found and written with an LLM coding assistant.

Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 drivers/infiniband/ulp/rtrs/rtrs-srv.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/ul=
p/rtrs/rtrs-srv.c
index 0980682cfa..b48bbd80e2 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1141,7 +1141,7 @@ static void process_write(struct rtrs_srv_con *con,
 			     rtrs_srv_state_str(srv_path->state));
 		return;
 	}
-	usr_len =3D le16_to_cpu(req->usr_len);
+	usr_len =3D le16_to_cpu(READ_ONCE(req->usr_len));
 	if (usr_len > off) {
 		pr_debug("rtrs-srv: Invalid usr_len %zu > off %u\n", usr_len, off);
 		return;
@@ -1189,7 +1189,7 @@ static void process_io_req(struct rtrs_srv_con *con, =
void *msg,
 				   srv_path->dma_addr[id],
 				   max_chunk_size, DMA_BIDIRECTIONAL);
 	hdr =3D msg;
-	type =3D le16_to_cpu(hdr->type);
+	type =3D le16_to_cpu(READ_ONCE(hdr->type));
=20
 	switch (type) {
 	case RTRS_MSG_WRITE:
--=20
2.53.0


