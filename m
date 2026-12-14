Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.229
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241148;
	b=Rk3K5+oT+1yKZS5hTpo255f3xw8L/Kl/US2y5Z63b9DsoFQF8mPas4zCxK05dETBGfQW
	 HzuliGrkxNqWrcvS/Ka0ipF26u6jSMBSCS7bQs5k3A7Y4PRKiXes34z9YTwku7OcDeQ4+
	 8fL6Dq9lUegEBtUFkC6qYoP4Yq9DlTneT6nF6GWNxy7YcMwvOGnEefpDeZ/eUUBThP/bD
	 L61KkPalFpMmjWIEhgd3jgEsBPH3MFkVAF8DxbOKYEuyxkd7eyYTuMppo1UMFZdAGYKRs
	 nbfRDFuT45Q4doYsFXpiLC6duS+M5b+kShuVk6pehMZ6IJuw1p0vDn1Ik6BUGmoQrEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241148;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4N0PmC6NkN2yOKt5zblDkIcR562R+GUpvtqQffcwDYo=;
	b=fRahsclYm4GcyLNt+Xg/3XuXdBHQ/rRada34TkTey2ksgbbqgsBubgIAzwEeuNY1V5q5
	 NUn/ItJbzl4vYe/ZWWVCo6nDRrb/TaH59urNU2IBFi+uyPy5FBVPpJuSnCj3KyFGix0LG
	 KZRJZsdqTehz0+swxL3yrUTv7knLvsK3xXxaThbp0YP5rl/IybClEZJDKCpYVthOy95eB
	 r9mdwhF9jIfccCoowdxz+kItNcKWsUrUWZm95+Un+NhLrxN056WobnHQY/sQwEeKroxtz
	 AzbJ6+O6+RR+FW2daesYBJGG5xC4uq87if8y2Ws1CiCQ0v5oa8qXTZrB/eYM4o2a+dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=OtBMt5DS;
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=bexIax8u;
	arc=none smtp.remote-ip=104.30.0.229
Received: from a-ccj.cloudflare-email.net (a-ccj.cloudflare-email.net [104.30.0.229])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64226606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64226606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=OtBMt5DS;
	dkim=pass (2048-bit key) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=bexIax8u
DKIM2-Signature: i=1; m=1; t=1797241146; d=talkjune.com; mf=PGIxYXVrYmRp
	Y2l3bHM2cmNvYm5sbW15emJlbWx6dXRxdTJzbmJ1bW1hN3RsdHF5eW43YXFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:Q2s+tQFwpIkLnLOC38ou5WDNBjSNdydL1O7Ztli3afDvdsxAVkkK
	NuOLdNAQkbiQcOKg+INYUjxN2ljrcWy+NYhedSKqu9WRZ6UTRAdsWt3wi2gTAKdjavXD1gra
	JP19ZtpwsnX26xqDRaAATHLK/44vx3y4oBC4YEJUV4fxBFIYh84X/weMLXS8llFSlz0iDvZR
	ZwubDhyrFcNCh/XNSDs3Rkmp7wFPCz6gGnDQxR48XZv5akTM1SG2Km0PDmPCn4G2MyLZO/nk
	Azsjc19jAjSFED5jsMZfq5/53rqt/aZIBCdaHmV4lw85pqGQbFVmsZhX/T07gtk9ezouVtc1
	LQ==;
Message-Instance: m=1; h=sha256:/C4oWQYPkAtd1BWjybhpd7DUuN+9UnK2HyLxLgK1
	XXQ=:5pV5fJYFhYw4ARg7nkFtdiRZlHhRFE0puDjKTtnC77o=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797241146; x=1797845946; bh=
	4N0PmC6NkN2yOKt5zblDkIcR562R+GUpvtqQffcwDYo=; b=OtBMt5DSaN/+Bjf4wjHcr1Xgtjb
	rLBOqCiAbGlHaVHXGkZHjMaotSo+D6BXcX/MrARkFsUB9kOdkBSaqZjPjy7FTDguNiGdrfU7Cxf
	nbTaEKdGWYM0IOyYOcODw6nCah2nBRBeWOVFLDOzRk/yAPRUGbivxa/iMDykXZYOUe2KrzRzW9V
	i25+5MkZPAUaDcq0GjuMvj/KQbn27hprzmtZpoqJZCjv2MqvtU65G+6wuu3KHY8312zM6dl9SvB
	8gLn22WFY+ZfS3qLv8Jn7rdfPhdWj0ILCdp459Tpp4uFeA55Qo6IAV3NRxQ7pxNUlenBWd0fexi
	BKsnVXcr3Y6pueg==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1797241146; x=1797845946; bh=
	4N0PmC6NkN2yOKt5zblDkIcR562R+GUpvtqQffcwDYo=; b=bexIax8u7RlHTQbvvuSVV5jicWU
	Gy17286Ie7slG2BPLp5tJ4xvaKkpHsMNI3nTnf1eI+u/Yp2XOJmmDMQCh2jbmMMmOWZGGHt4T94
	arPdj0aJUgYZQY1tmWAWvehwSoUTUlxdZu7/XobC5dK3lKq9u4feyQCe9ykII675TkVami8ygHs
	K/UWT0SedGEAs6ZPRCXYudSULLJkixn6wUTqXIC1TXUwJVxuRlCFOkqstpybmxjaXo/4oXJE9Mh
	tBxXPreqa3rlYNkmeOuZUxeTS4sdHsxB8+TC7kAR1NBGhTTs9XKyulhZtK1TNecOdi/SSdaPiZI
	uS85sotagVEKKCg==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <zmpgofQkCOtOIrcT7sR8l11xAqG8ktqrwjRI@talkjune.com>
Date: Mon, 14 Dec 2026 09:38:55 +0000
Subject: [PATCH v4 0/5] RDMA/rtrs-srv: bound what a client can make the
 server read and send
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
may ask for a reply of any length up to the chunk size, the chunks are
allocated without zeroing, and the READ header is read back from the
chunk, which the client can still write, when the request is answered.
A client can therefore make the server read up to 16 bytes behind a
chunk, and send back the part of a chunk that its request did not write,
which with init_on_alloc=3D0 holds data the pages had before.

Patch 1 makes the server answer a READ from a copy of its header. Patch 2
checks that the request header fits in the chunk. Patch 3 allocates the
chunks zeroed. Patch 4 rejects a READ whose descriptor is longer than the
data read. Patch 5 reads the message type and the usr_len of a WRITE from
the chunk once. With init_on_alloc=3D1 patch 3 changes nothing; patch 4
still stops replies longer than the data read.

Changes in v4 (v3 is
https://lore.kernel.org/linux-rdma/gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@tal=
kjune.com/):
- Thanks to the Sashiko review of v3
  (https://sashiko.dev/#/patchset/gHnUN3E8fESRXieaRIS32bg0oviaKyD8GSyB@talk=
june.com),
  which pointed out that rtrs_srv_rdma_done() does not require the
  peer-supplied offset off to be aligned, so the READ_ONCE() loads on
  msg/req/hdr in patches 1 and 5 emit ldar/ldapr instructions on arm64
  CONFIG_LTO=3Dy kernels that trigger an unhandled kernel alignment fault.
- Patches 1 and 5 replace READ_ONCE() on the unaligned pointers in
  process_read(), process_write() and process_io_req() with memcpy()
  into stack locals followed by barrier(), keeping single-read
  protection while remaining safe for unaligned offsets.
- Patch 2 is rebased on the new patch 1; patches 3 and 4 are unchanged.

Changes in v3 (v2 is
https://lore.kernel.org/linux-rdma/AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@tal=
kjune.com/):
- Thanks to the Sashiko review of v2
  (https://sashiko.dev/#/patchset/AeNKJ93rUEoOmlxAbrw4ZjRHl8Zxomz2sPw7@talk=
june.com),
  which pointed out that process_read() read desc[0] and usr_len from the
  chunk with plain loads, so that the compiler may load them again after
  they have been checked, and that process_write() has the same plain
  load of usr_len.
- Patch 1 reads desc[0].addr, .key and .len and usr_len with READ_ONCE()
  too, like it already did for sg_cnt and the flags, so that patch 4
  checks the length that is later used.
- New patch 5 does the same for usr_len in process_write() and for the
  message type in process_io_req(). It is hardening and has no test that
  fails without it, so it has no Fixes: and no Cc: stable.
- Patch 2 is rebased on the new patch 1; patches 3 and 4 are unchanged.

Changes in v2 (v1 is
https://lore.kernel.org/linux-rdma/ADQwIcKbGOIdusHYunhWcRwvX5hHsbq2Nj8H@tal=
kjune.com/):
- Thanks to the Sashiko review of v1
  (https://sashiko.dev/#/patchset/ADQwIcKbGOIdusHYunhWcRwvX5hHsbq2Nj8H@talk=
june.com),
  which found two problems in it.
- The checks in v1 patches 1 and 3 looked at the READ header in the
  chunk, but the answer was built from the chunk again, and the client
  can write the chunk while the I/O is in flight (through the MR that
  another path of the session has on the same chunks; with
  always_invalidate=3DN through any path). It could set sg_cnt to 1 after
  the check and make rdma_write_sg() read a descriptor behind the chunk,
  or grow desc[0].len after the check. New patch 1 copies sg_cnt, the
  invalidate flag and desc[0] into struct rtrs_srv_op when the request is
  accepted and removes rd_msg; the checks of patches 2 and 4 look at the
  copy.
- The two new rejections in process_read() did not close the path. With
  always_invalidate that left the MR of the chunk invalidated with no
  answer coming, and a descriptor longer than max_chunk_size used to
  close the path through rdma_write_sg(). They close the path now, like
  the check in process_io_req(). The older returns in process_read() for
  sg_cnt > 1 and usr_len > off still do not; I left them alone as they
  are not part of this fix, and can change them too if you prefer.
- v1 patch 2 is unchanged and is now patch 3.

Sashiko's AI reviews of other people's June patches already described
the original defects, and I found no fix posted since. The unzeroed
chunks and the long descriptor are in its review of Zhenhao Wan's
"RDMA/rtrs-srv: Bound RDMA-Write length to chunk size in rdma_write_sg"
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
(2813277c2da4); rtrs-srv.c is the same in mainline (07aa4b02beee).
Before the series the tests fail with KASAN reports for the header
reads, an RDMA write built from the next page, a 131072-byte reply to a
512-byte READ and chunks full of old data. v1 still fails the two new
tests that rewrite the header of a request in flight (a KASAN report in
rdma_write_sg(), and a 131072-byte reply) and the checks that the path
is closed after a rejected request; with v4 all 12 tests pass, and
valid requests at the end of a chunk still work. The single-read
memcpy() + barrier() changes (patch 5 and part of patch 1) are not
covered by a test that fails without them. The tests write the chunk from t=
he stand-in for the I/O
instead of through a second path. I have not tested with two real paths,
on RDMA hardware or with rxe, or on other architectures. The tests are
not part of the series; I can send them.

The IONOS "Misc patches for RTRS" series (Patchwork 1219713,
not-applicable) also changes process_read() and rdma_write_sg(). Its 8/9,
"Snapshot the READ request header instead of reusing it", is the same
idea as patch 1 here, and I used its field names for struct rtrs_srv_op.
If that series goes in first, patch 1 is only needed for its single-read
copies of the header, which would go into that snapshot, and patches 2
and 4 need a small rebase on it (they conflict in process_read()), which
I can send. Patches 3 and 5 apply on top of its 4/9 and 8/9 as they are.

Found and written with an LLM coding assistant.

Mar Dominguez (5):
  RDMA/rtrs-srv: answer a READ from a copy of its request header
  RDMA/rtrs-srv: check that an I/O request header fits in its chunk
  RDMA/rtrs-srv: zero the chunks when allocating them
  RDMA/rtrs-srv: do not send more than the read data to the client
  RDMA/rtrs-srv: read the message type and usr_len of a request once

 drivers/infiniband/ulp/rtrs/rtrs-srv.c | 101 +++++++++++++++++++------
 drivers/infiniband/ulp/rtrs/rtrs-srv.h |  10 ++-
 2 files changed, 86 insertions(+), 25 deletions(-)


base-commit: 2813277c2da4f8fd3d25520aa4d6191512b21f72
--=20
2.53.0


