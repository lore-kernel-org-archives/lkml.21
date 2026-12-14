Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.68
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241573;
	b=HP4mjunDkXUvVkUATQpImDsLPknSe7+0h3VyxZg+OU8t+PILK854Q5eTKdC7e0548kVe
	 e0eIz/1BWZQd0gQyrnUXnKmBcxaW9gV8g6WOPtG3jX4G/16v3Li1TAx6R+ODMgv5RZSVi
	 6qh5qgavWtEZBI+T9oa7ZctewqTAGTkRSNGoeIUflcr0kP+EOp2J+TAjPg7M/DSo+iA7G
	 EgQv+G45UjqEGovSqvuUzg4nyJ34lPq1SzcyDbFwo0M3mxi95jaGlftaBVz2aV2E9NX4X
	 0oYHnn6818RF1HbFjPHsmpACwS+1IOYDZPU8ofWdx5gY2SRWCvEYVb25DGaGYDLbq9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241573;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bRlNUzYEeRA7631P+VHbbcHPHurgyx8e/Ai05a1P+Uo=;
	b=ZcOvxOokdcmqge814+HQwt2km015NtSGfA1u2H7HGxRiQxN5th0knE/GTofJa1QwyiYd
	 bJHQNHlvZl1lk1XwURtgKE3ySPKR9kDoR8CSnVlvxkjNs0P02ukvCRgf1Bv2ccxsec9Jh
	 NTnDH9EHukU0w/om5PpsMQqZQH7afHuXxV7eJ0xhgtjiA4QoxHDD7D+eMn9Q7BeCINkaR
	 M/vrFAhfYbUp+JvBJ/YW6twGEu6IqkeRyTkE/iLLMV2jd1r8Gk1aDtodeAMO0m530ocHM
	 gE1FRN7Gdlfn35OxV1gr7Qpfmd+gDMN8q4WZzXmv3nUysxQU/S70RXpjKnnJUklLalQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=d88tkCLo;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=VjNV01rZ;
	arc=none smtp.remote-ip=104.30.0.68
Received: from a-gi.cloudflare-email.net (a-gi.cloudflare-email.net [104.30.0.68])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63AF8606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:46:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63AF8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=d88tkCLo;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=VjNV01rZ
DKIM2-Signature: i=1; m=1; t=1797241572; d=talkjune.com; mf=PGIxYXVrYnZu
	Y25tN25hZmxyaDd5NjJnbXFoY2piYjZpYXdmamhkamlpN28zbjdrZ3hnNHFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:e0iR/69C4vZfp+00OvJ5uTiQaxc3WvNlHWaRRyCh382rQ8Qgrf8i
	Jo7Bjw2VUcPx7GwEQ6L+I0zBZ5wlsjk0PtqSNjX/fPZOOICzERMU3vufSY/fHyXHFCtmuDI1
	7qjoimwv0FfkWUbWpVp39QC+ir9kJBG1MEbDLm8hgpbnAGnlX38IiUCCrqkPVIWEPfA7OYl6
	dAcELsTEp4YowBYo1Mwj8DUktZaD9HpAbTj02J/sYupaUY512aZ51dwMz6iUE0l5DtJmQgN0
	9LiwEpkqvJHC64JS15aFdeI1UpjSVUvYUtIZQFsI1Ger08uwyzAjrdQBYKS2hWMmIZ3pOX6m
	QA==;
Message-Instance: m=1; h=sha256:kOSeLBRlOUGTdpUeE2VsdT1eDzvyiRVQaA9msNeP
	Nh0=:MKqSKbi3Er4CzbGVQKQrDNbEaVsOD6bc6zaVsgKQbpg=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797241572; x=1797846372; bh=
	bRlNUzYEeRA7631P+VHbbcHPHurgyx8e/Ai05a1P+Uo=; b=d88tkCLoZvwg7KSyWxLofXwDb5h
	4O2WYhNYkq09ZZrxjmY9cGugLqe+UW8fiHZF5czNulWH8fnDxZ9OIKtFHHLcM4Xnff3JSSJhAww
	kqboJCJgpq3pAXbFXAeCPq/TZsmxVYC/grcT2aEi9Fw3e1uhNOrbrX0FOM0gqk4PoY9p78RdHQ8
	T+K6bVAgWwXc/IFclkd2Ap9JVCPcWLnMe3jU0Gv/m2mDh8T1awqodX5PCCpnLAAfAgGIGblMlK7
	vXvxo9bbrj1opBMM63jwIFsuX6mr8uUmQwrk9ZKDGTk0KR7rJeSXAV0GBaZVSgrzTyGZkX9+Sh/
	YKx4XsbcQ8kmLeg==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797241572; x=1797846372; bh=
	bRlNUzYEeRA7631P+VHbbcHPHurgyx8e/Ai05a1P+Uo=; b=VjNV01rZVxpPauCDDWfNUjnoTn6
	zpCBTliwF0HXr54qjdxgBszQPtMDpEaa8lKknMQa8PzxEwjg7//LrYkeQWt5kyNsXBDTOdKBu3V
	GZRwKi1z8BY4/5hLvNvoM3G7AxhN7ZDD9UbE9pevwgWMMwK0aPyLCmmhquoriq1Qtqsrz5eth8Q
	1zAP/ALFkbOibSlBrtMAzDLv7Eg6n7C/uhbIe7KGLwjHCphLx/wVdABwV+e0L46ZJltFVmE2mar
	IFPeaJ1M+E9XOFQUj2NbsdfotvX8Ofo+eHjoZ/7+IajM8TDcO9qmk1osWPWfG9jVbH/PyPFuqaD
	6dTH6+4ss0NHnKg==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <5wiAYhQI4wcsaq88Uvod6tTkosnaTt7BGnb9@talkjune.com>
Date: Mon, 14 Dec 2026 09:46:09 +0000
Subject: [PATCH v4 3/5] RDMA/rtrs-srv: zero the chunks when allocating them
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
index 20c6ba1549..ba8bbe0d65 100644
--- a/drivers/infiniband/ulp/rtrs/rtrs-srv.c
+++ b/drivers/infiniband/ulp/rtrs/rtrs-srv.c
@@ -1493,7 +1493,7 @@ static struct rtrs_srv_sess *get_or_create_srv(struct=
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


