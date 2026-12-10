Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891244;
	b=Szfo3VkjC1BFLwfWAie+VE1pwLQ/Z2fhxWMLwut7psPBnUPixG+Hv4JlT94yw8UmKuaD
	 i/EbGQ2pwpq4PZ67rttx2Cms4IhG3SOUsPBqTa0onqDiAcWJ/POf2MjrAnBxdjH4hSRLB
	 TFw8tVGyfsGXERDFzUB0Mxn6bLQnzDuveCKYkdvjEc3UAR1TNnnv8HfNSdCAaK8Po7Ads
	 VVIA/5/oxOxR1wZODJymqHX2UTWm+UP/9vB3Q++mLfvfkTKBDJUjfLJv8z8j9D20Skndu
	 0I2+MnQia0qTv2uDdvS6f/UTCCwjWtyIyKZEPtv3uNUGnjo9mn1cU0RoRRbAYYHua6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891244;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KxgKXGtyj/c8tTO1VCtc5HiQmYbyb/k0sLVbSvu24/Q=;
	b=mVqg8GiKWR0AGqWFFYjUS0KzRUsBLnUr0cQV2UE84O6VJnhmzkcjZwNN0JRBXnpdYq3R
	 fZr6OhH/WAl4mndXJPS7Z3bcSf8eXCeJjoo9Enr1j1UXNx6slqU9NxfzfKSRx3swNvHp3
	 Lpmp1fpEFcyMCO/x1Uq+gzYGjwRJumGL0sKAVVrnZ3rbs4gu/RJDOrMBtoXeIh+rV1v89
	 5CjH7/s2q2IjzHyilHGpEU1jzEwPZECih5M8fa3Ji88+S/YD9xelQ1dcg5zPteNA0GOrc
	 aqhZ7Q+u43mVX3ijugoi+KcavUJS8/pzytHgaobrEzx5P1WpfsIpSrePKEyhn4wpzhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=hB1vSQoq;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=ZRtejpGo;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B112606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:27:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B112606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=hB1vSQoq;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=ZRtejpGo
DKIM2-Signature: i=1; m=1; t=1796891244; d=talkjune.com; mf=PGIxYXVqNWJj
	M2dxdnFyM3J5amFkcHZnNGk2cHp1bmRlYW40YnBscGlyb2d1aG1sbWhtaWFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:hIJQICHn66mTb/NRn0OoaeyXl4PdOXspGFNXEVrCNSAwgLuU1Cir
	pFzgKdJutU25kOzNCKJt+5eImZwlFGjnx8sB2ibUeLPBU9Yu6Heubv5ekcv7/J2SL8Mjfe54
	6yPAgL15eRD4gSbaKwwAmTfx6FdsCOUz7IkMqaNUzAsjiri+kGNIyK7cYPkOwausIkMqff+m
	FEwD8kKBlw6mRIfmWxg1hWJXPOV3Cez7rOtmFl2z2haPf4wam4wMkVGdzorb/iXIohVXUdcR
	ba863PCREpJD/E+BGYfYxYJ5vH12c63XRd2Z6jzvCf5qR1kyjNUm7sGg+jX9hG2tbWSHSTHW
	cQ==;
Message-Instance: m=1; h=sha256:fBkc9Nr8bI5Wrp61mcc1VNFo24LzQU7mA3mnsnVl
	mss=:DRJakoSznvVXcUYtteXHi5uGVij487lh65YIXnJTfZo=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796891244; x=1797496044; bh=
	KxgKXGtyj/c8tTO1VCtc5HiQmYbyb/k0sLVbSvu24/Q=; b=hB1vSQoqPBksSO1DP9ChY81m7Vx
	eaib/Kpq2GToNFZyb3REtRrenOxDm9SxoaBF1qPCGl7wPTKdhItIZr96Yo3eD/4tytvEaqpLSNY
	PEFxvABPSUgNxx9T/baXYOVQyKxDCeVedZ7CnQYx5uwiGQSeW8XKTKDR4AhG6o8rwc7c/CdmyPo
	B7aR7RXD6uSpAOlEnh5iJbHSmtLIoL2/eI/SnmMHriNsKCs/21GogxLuI+9P41mZK90F8j++mlJ
	vgUD2AcZiWih8ibl6jJGGnmVYmDray3uio/SqREiKnwtFdXdkb3LR3alWyC7THUAKD2fRxiXtOv
	6sxtMsgp+oSSn7w==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796891244; x=1797496044; bh=
	KxgKXGtyj/c8tTO1VCtc5HiQmYbyb/k0sLVbSvu24/Q=; b=ZRtejpGoj1rXSqhwiJhTXfdUoH+
	2bmg0W28Dzrr0JpNxmDJadPMiTdh6bTjPB0sEuXw7PbXXfyZxIvsG3L1S1xsFXejmY65n+ugT6o
	/zD5BN+bXrpwMVd8JXhg1nVxqC0rjKm7u4edo3oXgnBjSsft/PR3GfHoJLVpoTQemVKEJYyiVc3
	nfi0WijoQ+qWBBAxE0UavgCiinRWiNPyMlqueSOnUlBNUTaJp3qDrNH8OdMKhoDu88y2cjDiEaF
	42UO1ElsroAP86K7YHPOvUnKh3Kv00pqwIW+F3oDYoyE4qwATOqlGGBD3gDtzu6rx1TnA0eKz0+
	F1j2iJSy0gRtR6w==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <9Qw3fsM4ez7engIHq0t6JPrgM5U6ZDw2QXzI@talkjune.com>
Date: Thu, 10 Dec 2026 08:27:21 +0000
Subject: [PATCH v2 3/4] RDMA/rtrs-srv: zero the chunks when allocating them
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@talkjune.com>
References: <AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@talkjune.com>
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
index 100db932e..6d10bf874 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1484,7 +1484,7 @@ static struct rtrs_srv_sess *get_or_create_srv(struct=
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


