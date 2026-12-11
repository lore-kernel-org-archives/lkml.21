Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981988;
	b=WLT7APAKERX1usQwoRE4JnC3MVm/B6XEk4z6OM0WuXVPBys9nEGaFzjfdpFXVowIm3l8
	 /utMxcBqOIckuFbdzDjYjqjtj9sCClayEampui8vXmE3IN2mM8r/ChxiOAt54e5k/Jt3Z
	 nPMtH2uQWC7RcKRGjh2YmFrJAXsa7KpELx9vhYA7c7oHINnRiIT1k1gdaQvGjizFIlbY7
	 x/kRIFrhaCcVb4vlYb+zLuYkAImHapGRGG6KyoFFcbE+WKc9Gbg1ZdUP+jWT1dXHmXlC4
	 Z2pvUDj+K6dm2nPs3h9Wr6Fme//ReYVrFa6CcpVMojQ5ZYAQWbIMkFv56GYLl9/6ujg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981988;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Lx1vxdmVzuFwBQSiR6JEGV9FexZtlaG7oj8I8jhTyvk=;
	b=ed/i9ehy73XEWLVHsoBtb0kShGizoVMGbvhXEDciI6vEx1p+gEopHYj3sN36xbYEA3zW
	 A8Nwn55xVAy55DpLSUMNufX7vSPpJB/Y0Un1x/vbvFCwLfncSUKZMvmJFEn9A7X2zUtFm
	 q5KKYJZqbLDyEsvvNJQir+VLctEeqFBQJ+36tSZhYycAoRFGjl61zV7nZemEcjWkWr2YO
	 EkxFUfyKkNR5xBqFJu6E2GaQMCVKLk7ohQkXsYPzsRZdU0oSoa1UPPItQQ97op9WSPV6y
	 LbsNQ49cOZZzgTG7edkK8WXOkGFsfCfYG2dq7oKCrdU5kC2LndE3vtmW0K0nig4OfhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=PPHbufWh;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b="h1i+YhL/";
	arc=none smtp.remote-ip=104.30.0.68
Received: from a-gi.cloudflare-email.net (a-gi.cloudflare-email.net [104.30.0.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 659E8606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 09:39:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 659E8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=PPHbufWh;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=h1i+YhL/
DKIM2-Signature: i=1; m=1; t=1796981987; d=talkjune.com; mf=PGIxYXVqNnBo
	dWMybGEzb2d1aWR4bGdxM2pweDd6NTVhY2dkdTNid2Izb2l1YjZ5em81aXFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:EqL4ufPoItYYW4yfKpdfVDyS1gjiVxgBm3qPCEWEBNmjQnoGu6/I
	AAa2eGl58RWVD6wD1NYRc1NTFfPhoeFsMxe5ukOgtn5pkNt05T+hqsNa6E1rkPzEmiPP8fZR
	NafDubnf6KvR6/GBmDXPaFza4HCYSVSDbnrDWuyNjioHbrMKrcZ2MY4nV4B45DjPnAq5Z+h9
	1uvfhJpAdsEKv5Yo5EEUOt7kfTJ3TRXxBRvlpJqMviOX2Nzax2BV6MeNfqmLt9PXQyO7WEFb
	J8V0f8isdTyH7BsiDdb8cCHcz8+V1w9pbBZk8XWP6IEWZQN+usWIhzDenx6txqb/kAkFg9h5
	/Q==;
Message-Instance: m=1; h=sha256:R6Zca+2wb3SBEcDabrWfpJjIrouZXyQePK3enU0a
	kVE=:lkZlKEDEMfz6bAHMT5OkcDvn4qcRyCNCMQnJoWH3AOE=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796981987; x=1797586787; bh=
	Lx1vxdmVzuFwBQSiR6JEGV9FexZtlaG7oj8I8jhTyvk=; b=PPHbufWhXiWxodel7w7haqJbPBC
	xqBNSvpmwFywYTcrE+gF7baXZ4968Rb4HtpJQE8nBOzTMIMzvAhY+WRc7Dz/P2hfry3hQp/uE1k
	X3kLsz7lGufHyuMW5fo0REOEhKHYJOgFFpcw1Ye0MqxTPrV4d0qYoTohCNG/xNLnxmTth0yjBUc
	f2DXNMeZT0rdMgl8gKw1GdxgP9Qp3mZw2X6lUucL9ayUBSWKqdM2xPfT6JE4DeVTIaWGbOXQCED
	voCWlAtsBrcafeHZdDNECTVnkaI3pxw9T/DEfr8yxBircnGGW6/rJklq8M7mppWC21W3IhMdBi/
	998VxgQslLOHX8Q==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796981987; x=1797586787; bh=
	Lx1vxdmVzuFwBQSiR6JEGV9FexZtlaG7oj8I8jhTyvk=; b=h1i+YhL/bcK9mpHNP9j6ck+yIZg
	piNyyl2lEn0u8D+YrVPnbWpuHUvprKH1bMPDJYTzSxy31dgWzOY7JlwQBNrkrLErE/sLsRRzvWM
	dL2YcuTqqlb12cH9KGwgf9Mf4/nvMRQbxXcw/Zmj+ZfJ/zVK/uoTARZVXlQgQGyB+W8P64SFI0r
	QgVo8Dqjx62X1hiQV0W+WtZ2fstcWgtzIoz1huxZXz2RmkMlPinKxL4+6Xmwdnhl6/T51XlqrQ9
	Inyco/ivBDsMgjeAiw/IW1WBHDwHwysEuveAgNra4jxeOS61Mb8vYemEIqJWHor4QWX51wfhG+d
	EDaYgtWXrFxNdoQ==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <BTmlMatr7Tz0CB9etjux0P7CuAlQtiNocWpr@talkjune.com>
Date: Fri, 11 Dec 2026 09:39:44 +0000
Subject: [PATCH v3 3/5] RDMA/rtrs-srv: zero the chunks when allocating them
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
References: <gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@talkjune.com>
In-Reply-To: <gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@talkjune.com>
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
index 46d3d53169..e4c7bb101b 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1487,7 +1487,7 @@ static struct rtrs_srv_sess *get_or_create_srv(struct=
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


