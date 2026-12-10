Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796886919;
	b=3ScqcTHAtMjEF08MwhdstlFJ+UFsGyMklUgatSnoM4HlE+NAngJktfCqv3zHmd7mtUSy
	 7ltEAyzhM4OmMVPnWAaqvr7XCQjxik1pyNKkaRtlyFEJjT4r1llyq6f1uKML8OEO1Lmku
	 lduxToLHW9GJQ5GfTRdzH4kR5MgxmzvZYxRtScbB/XP+BSoVKmj4HbI1HaUmXB3fW7Uf9
	 INcSrbGHQZXZapWrfgU9tbUxLAD9TwT8QcOlBblXsnrHs+c8teI+fb/TAg0KWbXobyUYd
	 IZl//4Abz+pLVy2C0ao2btNC3kBTDHAzCK5Zgo00s2OUjtS5FNBF0A4ev+4ko+TRG7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796886919;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QEPlCVIFD5VLFHLKu8l9h2F8/psOT8XgN/VT2bA0Vi8=;
	b=C7QROi0OsSPoLe6Iynm9EIV+W09zmV3vvIn29hD7iFQVCKt/qq8xdbNF5B2BgnTsLTIi
	 AuL4ttSbMjmFknyWkGqLkirTT5nnjOeMAHdm7/pucStk6eRwgSFpI3o3lkOeFovlgHM2t
	 N0J49HFWLKnoDTvum5KyiB4RYIeXPkBXCp9+VaEb+zMuFCB21noolm/eFdI5U6OUofdMR
	 Ymu7THjBoVWj4X8mT/rUD7Tj1QAHZ/h2CrbLvnkG+PCbY/kNKJczejOyK4lwgGXQyJKDg
	 XiBVg+zGwNoC7vA8IIIKcpfgEQyX85NruSlfd9Ostv/3ZfMoVqIwTBlgaGsuMOC50yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Jl7a94e0;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=hZdxSvTx;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31807606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:15:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31807606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Jl7a94e0;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=hZdxSvTx
DKIM2-Signature: i=1; m=1; t=1796886919; d=talkjune.com; mf=PGIxYXVqNTd0
	b2pxcTZuenF0Y3V2ZWN5aXBicWRhM3JpeGh2cXdiZ2hqcHBsdDU2c2Nma2FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:dYmowwhuL6mN0TKhq0KxigjuKAP30AvDbqmNo2UZJE51MnaO5iHw
	930uYICTn8R3eLM3sO/3XKlS6QjD6c3vNOCS0WLTpFfeLWLpXLk6f58eZ2z5CRLUBWYTcaaz
	fTZ3Dq1ZWhibpweadxzofsvLRC3ddS07B7N5Qv0c8Yd39+viOPjToDtTguRBN9UYtLJPjkqP
	xgT0WxFRXCq2iMy/88khPoJ2LegA6RdCIJOoHGcnCg8U5XglZ3K8LqfmknWL02pmY6jubMtk
	Z7Nx15QNdJOMEvPqjvXTtSu+r0ZWKt1ezVsi6Y7pz2mRxkIIQS1QFjZTHrpsHZOMAzHlPwar
	6Q==;
Message-Instance: m=1; h=sha256:D/ml0T2bSQs4gqNgemk7xE7YlZ40exWvvlxlWfZJ
	XQ0=:1cueyQCvvU4taKiK9Eslc46yGEQxEXFxlOoPgdes99c=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796886919; x=1797491719; bh=
	QEPlCVIFD5VLFHLKu8l9h2F8/psOT8XgN/VT2bA0Vi8=; b=Jl7a94e0rHz7s35scA5fcFGT6C3
	88hWzzaszCAuUkLf3h74qiK7zreDPXQ8xfDya3mlf3CrSkPFFks8qPLehG8mBkrq7rF0J+4+T18
	lyPYSXBoqYAyF6lJqdGJAfQb4SXKKt0uUBQ1tEI3MHMK0PtTC7I+mS4dvjdrvm9aLF6UNiGWD9h
	VX2p4T5lQNhad2/Re7eLeoO7SQ6r1dsaGm5avx5Ze+UO9qUf1/vEWajzXJn9vBs2eISSj0uYHW8
	83m0fwuy/CzO+0SxlQI9+eXcR1nLz8N9b4MBmtUlw5ocrsHvHyyvglJvPeP03yGH8/2w++8DLe2
	TohuFUmOff+J/OQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796886919; x=1797491719; bh=
	QEPlCVIFD5VLFHLKu8l9h2F8/psOT8XgN/VT2bA0Vi8=; b=hZdxSvTxAKiMObuTRFnvm6YmKYg
	kAFsj0ONPoSs2I1T/jL+Oa65bf27kUSeJHFRaEBy4MY29WzPfqNch0XRbXU/SPvA3Z/ncR3wxil
	L/sEF8qtMH8UxnNUYG7Uy0Oewb++QVfPgxHVnUGjIbJeydV/wF/3iycrVnIqzsF6XVxe11N0BCN
	yKMHSUtx4Xvym0gYMG5iSVhZ3bz4PRZjp4uAIkUM7yT7kNRKKiN2NzJJBZA5NCWKS9cHP2gpVG8
	wNC5/VLM4SOLfqSDcmcs4qRkwUE/VlfNgjzYCN9HVS2IanWcycdz4A7wz9LtGC7fgD3D/LrfVrm
	AKfMHbWBlW3UpDA==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <ADQwIcKbGOIdusHYunhWcRwvX5hHsbq2Nj8H@talkjune.com>
Date: Thu, 10 Dec 2026 07:15:10 +0000
Subject: [PATCH 0/3] RDMA/rtrs-srv: bound what a client can make the server
 read and send
To: "Md. Haris Iqbal" <haris.iqbal@ionos.com>, "Jack Wang" <jinpu.wang@ionos.com>, "Jason
 Gunthorpe" <jgg@ziepe.ca>, "Leon Romanovsky" <leon@kernel.org>, linux-rdma@vger.kernel.org, linux-kernel@vger.kernel.org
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

rtrs_srv_rdma_done() accepts any header offset inside a chunk, a READ
may ask for a reply of any length up to the chunk size, and the chunks
are allocated without zeroing. A client can therefore make the server
read up to 16 bytes behind a chunk, and send back the part of a chunk
that its request did not write, which with init_on_alloc=3D0 holds data
the pages had before.

Patch 1 checks that the request header fits in the chunk. Patch 2
allocates the chunks zeroed. Patch 3 rejects a READ whose descriptor is
longer than the data read. With init_on_alloc=3D1 patch 2 changes
nothing; patch 3 still stops replies longer than the data read.

Sashiko's AI reviews of other people's June patches already described
both defects, and I found no fix posted since. The unzeroed chunks and
the long descriptor are in its review of Zhenhao Wan's "RDMA/rtrs-srv:
Bound RDMA-Write length to chunk size in rdma_write_sg"
(https://sashiko.dev/#/patchset/20260612-master-v1-1-70cde5c6fdc9@gmail.com=
),
the header past the end of the chunk in its reviews of Aurelien
Desbrieres' "RDMA/rtrs-srv: Fix integer underflow in process_read and
process_write"
(https://sashiko.dev/#/patchset/20260608134802.5019-1-aurelien@hackers.camp)
and of Zhenhao Wan's usr_len patch
(https://sashiko.dev/#/patchset/20260617-rtrs-srv-usr-len-underflow-v1-1-94=
2e6414150a@gmail.com).

Tested with KUnit tests that include the unmodified rtrs-srv.c and use a
stand-in ib_device (x86_64, KASAN, init_on_alloc=3D0), on rdma for-next
(6e7e8305f4d2); rtrs-srv.c is the same in mainline (007722b8211f). Before
the series the tests fail with KASAN reports for the header reads, an
RDMA write built from the next page, a 131072-byte reply to a 512-byte
READ and chunks full of old data; with it they pass, and valid requests
at the end of a chunk still work. I have not tested on RDMA hardware or
with rxe, or on other architectures. The tests are not part of the
series; I can send them.

Haris Iqbal's "Misc patches for RTRS" series (Patchwork 1219713) also
changes process_read() and rdma_write_sg(). Patches 1 and 2 still apply
on top of its 4/9 and 8/9; patch 3 needs a small rebase there, which I
can send if that series goes in first.

Found and written with an LLM coding assistant.

Mar Dominguez (3):
  RDMA/rtrs-srv: check that an I/O request header fits in its chunk
  RDMA/rtrs-srv: zero the chunks when allocating them
  RDMA/rtrs-srv: do not send more than the read data to the client

 drivers/infiniband/ulp/rtrs/rtrs-srv.c | 28 +++++++++++++++++++++++---
 1 file changed, 25 insertions(+), 3 deletions(-)


base-commit: 6e7e8305f4d2abbb7e6207d1590645c0b0d915f4
--=20
2.53.0


