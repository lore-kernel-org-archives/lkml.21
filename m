Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796887230;
	b=P145xSB1NNEFEYSwpzZ5HhEsQZZ1jUvo4Soq8kv9ZzOhRlMLAGybbGLtHSyaRuzV7Mp0
	 mROMAWeTi68v3vPrFlDDeAg9Cnsgkwq151T849ROIbNDVv+Hr0ym8KeamFHtRNKxcUfKb
	 RTtlh4IfDNYKBJd/0qlx3WMCnfpOl81dDPAxKCS2ghpnW9EIaQSrT8X8FmBJu8a5B8Yov
	 6JU5sC3x+FkbF4uBhaW3BbYLVgEsc9q4iLpXDlvJd0AueKcGHTLXJLdwrZyKuV3p3JihL
	 qSrW4w7Juzcw9tM/YLX1+e0fxFTj0Qj90ALJcurefWBfz255zd3da97nbNWz5712vaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887230;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=moJFpUhyLj880xWc3v2JH8OCg9kGvRB2lLN0sDaxXBQ=;
	b=V2pJtV9cRYhLMdtunXVL4x/T8VE8CACAOi6uGPudRxaGqUON07nhwgtSctjZ6mOLkWde
	 /jkn9E9oSZloBH9Pae8f8v47FOpwC8MCwbu2NN6ymsBI0+gKHGZbru8CjhMO3YpUXPu8b
	 ofZaOlTiJmMOt67rq+5gSV7Iyo4HeAjcfDKefFF5fHTqe59LJymH6MLgsNX89bnyJk+GN
	 YH56d2yRbNLeuYm+bIEVBRfIYVLsl6MjNmVFz3SbQW99mJYOjBX2easvxVqu43v6phEny
	 TRIl79j/hz0PDo9w/mCTXe6vjJJ8ZNG8aoIAIZJHsxAeAbC8Wy4KM1hU6d4HMFu1z7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=X13fNfAX;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=KYo5aj0J;
	arc=none smtp.remote-ip=104.30.0.68
Received: from a-gi.cloudflare-email.net (a-gi.cloudflare-email.net [104.30.0.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7346C606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7346C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=X13fNfAX;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=KYo5aj0J
DKIM2-Signature: i=1; m=1; t=1796887229; d=talkjune.com; mf=PGIxYXVqNXpt
	b2k3ZWp1cHk3cXg0dmE3aGx2bG92N3Vtb2Iydjd1Nnlhd250cXNzcjJqcXFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:ZwifnfHQ+G3meNwsiZatDeSv89tyUDcsS9/cMO+H9UOPSgNWn+kL
	8mAGtqYsZAjn/g7Nlne3JsbTAZqhAKuLpA2UInbL6BKnrDoCfvBVyGwJEUzsZVYNLNXG7onn
	VvqyrLQATTaRUSbtBSF0MvIzrdowquTc0eKMsHezuidqtXEXwPZVn9NLLQvSGwmOX8GySCoq
	rzFxs6XwA1eEXNiuL83pfsxI2+G2LPM9bFZYdeHMRS8XapVuievSxhzh/HHx2btzDNc84JMf
	VMfeFTK/94yx/UL7pNDAdSmnZNHNk+ZH7vbpPJVHEdH9VIII2rly3tnkzDZBbhhLmDV9+YhH
	VA==;
Message-Instance: m=1; h=sha256:t+zdkzJBkozXVNlPB562vJANMe5rSEVzebfMfT+e
	rXk=:Y5cHcOiZNZaT4N7A+PeQJFynqPCJ9i5avRT8Cl4WQ0U=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796887229; x=1797492029; bh=
	moJFpUhyLj880xWc3v2JH8OCg9kGvRB2lLN0sDaxXBQ=; b=X13fNfAXedu1gilKci2TOX4WJYY
	KQWe/n+BARsCTVHQTkfOIjviYYzZxXhUGAQSxVvxCVTuI34TgdgcIGgA/QejMZ4Oy6FoiYtewp6
	Wpo2SpybnEzQ79UvPiwjyGm2TJAJjpW5FpdCSYTosor20QK9yB7M2WCPvJe+g6+trwaLsw01trE
	+v9h+HIug1+LqxMqTtr7T29+BuYbc4oVLXG9nRkYvEDbankLGSXpPDzCkzDXh1r5QmhgCzH+ucW
	s7J9mWFt3jF+3haIbHbwOd39+buWkOEyuQ6cHnGWpD+F3XDwnuBVm0PszJaUs/I3oDSSBDeNt/v
	3Q+2/o32oAZgBIw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796887229; x=1797492029; bh=
	moJFpUhyLj880xWc3v2JH8OCg9kGvRB2lLN0sDaxXBQ=; b=KYo5aj0J0mrElh6Eq+iMRCO7o5H
	7MNUo/OXdJv+X82Koy3cB2mEV6UWMIT6NGxfZTg4IbpUOZt6HtCSQeHEDvCS2Yc/s0pdHcm7SBl
	xZNhg5j89vdqQ0pDsE3yCp+573NzbqOymxdzQnh+XAtbJzWPKm5VUCjFMcEGVcikMuRGMepqQ8a
	tExusP9aNkGHGji3vlf8HxMNI0JzHoFA/ibEPVtogBvuuhv72uw97H3m/YTBITHqUc6zgtL49vM
	o2sPVcswciNXWS1Cd7m9mYnEvPGfU5/NsCDYwtqF7lV73yCg4YD/lcy9R5SMQVYEqT19M1TVTDc
	PrlsdFsn1NX/KZQ==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <771Ys0B0jZxnmVaoywbMosp9IrBJ51pHVx9v@talkjune.com>
Date: Thu, 10 Dec 2026 07:20:26 +0000
Subject: [PATCH 2/3] RDMA/rtrs-srv: zero the chunks when allocating them
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
References: <ADQwIcKbGOIdusHYunhWcRwvX5hHsbq2Nj8H@talkjune.com>
In-Reply-To: <ADQwIcKbGOIdusHYunhWcRwvX5hHsbq2Nj8H@talkjune.com>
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

get_or_create_srv() allocates the chunks of a new session with
alloc_pages(GFP_KERNEL), so they start out with whatever the previous
owners of those pages left in them. A client writes only the part of a
chunk that holds its request, but rdma_write_sg() answers a READ with
desc[0].len bytes from the start of the chunk, and that length comes
from the client: up to max_chunk_size bytes of a chunk the session has
not written yet can be sent to the client.

Allocate the chunks zeroed, so that a chunk only ever holds data of its
own session. This costs one memset per chunk when the session is
created, 64 MiB with the default queue depth and chunk size. Kernels
booted with init_on_alloc=3D1 already get zeroed pages, but that is not
the default.

Tested with a KUnit test that frees pages filled with a marker and then
calls get_or_create_srv() (x86_64, stand-in ib_device, init_on_alloc=3D0):
both chunks of the new session held 131072 bytes of the marker before
the patch and none after it. Not tested on RDMA hardware or with rxe.

Sashiko's AI review of an earlier rtrs-srv patch had already asked
whether the unzeroed chunks leak to the client through desc[0].len:

Link: https://sashiko.dev/#/patchset/20260612-master-v1-1-70cde5c6fdc9@gmai=
l.com

Found and written with an LLM coding assistant.

Fixes: 9cb837480424 ("RDMA/rtrs: server: main functionality")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
 drivers/infiniband/ulp/rtrs/rtrs-srv.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/infiniband/ulp/rtrs/rtrs-srv.c b/drivers/infiniband/ul=
p/rtrs/rtrs-srv.c
index 43d926305..096c619f1 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1476,7 +1476,7 @@ static struct rtrs_srv_sess *get_or_create_srv(struct=
 rtrs_srv_ctx *ctx,
 		goto err_free_srv;
=20
 	for (i =3D 0; i < srv->queue_depth; i++) {
-		srv->chunks[i] =3D alloc_pages(GFP_KERNEL,
+		srv->chunks[i] =3D alloc_pages(GFP_KERNEL | __GFP_ZERO,
 					     get_order(max_chunk_size));
 		if (!srv->chunks[i])
 			goto err_free_chunks;
--=20
2.53.0


