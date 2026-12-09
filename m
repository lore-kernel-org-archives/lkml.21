Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.0.203
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796799790;
	b=ROx5Jn8UeiB3lAWL+DBditMgqhvLY+KCAKyYiCyM9iwFMEsVaMjPua4FA6f5Gq6OQe+F
	 C4tHHdSCTE/kdII1+VXCelYNHL3XRmmSf87GliRI99yp0UmlN4QePO1i9D8Y0GQtFIVdX
	 ijv+gTEuLQPrlDk4j1maAV36zndKiVctSpepn/cZQka3oZY99a/aY81L6LfJiyq/oOHaO
	 X1MlosRGsvGXnJ7Qvyy+D184Ah7c8e0/eYbCmT7eE6Z/sa+QnPs5Wb+t9l1MOyUAhaQyD
	 svtbqclUtDHEqVvJpdf4l69ZmBVg1vvFTZGTFpCEABLgbDfJDMEa8D1VK5b9Ti0uY2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796799790;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=T2zjoiZKES+VlZ/2jy8bGKNhU8KEVUOtioRPN8CPWGw=;
	b=L+2WHLlWKdHbJGjrwI76zttNxyGfE1T07j9kOKJd4LtvnDjfisgwkKwQalcIrAcTiZYH
	 csLRLpfegKzTbuRzWD2slX8dHfp4nXYsNy3lznElEcatbhMMLLAIGBWD3CAd3lGmrilCS
	 7bGC2T/YftZfWBf3NTUYHgJj82+U0wAcLp2R+C9GeqIRyxf/ZGXHQzyrriM1RVcgA/goD
	 5plpxK0ofqzCDe3r0oopucI86uxrHtsu31MJ4OlLEWydh5NjFpaJ5VW6cQ3+mpqJtCYYy
	 Y/HeqA6HYziL4VcpldRT5ikIc3Z2x1u5OAb86Y5t2eW1ut1/gydz3WFHzHThntRIjSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b="Y6F1X/dR";
	dkim=pass header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=NcHbVrnh;
	arc=none smtp.remote-ip=104.30.0.203
Received: from a-cad.cloudflare-email.net (a-cad.cloudflare-email.net [104.30.0.203])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6586606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 07:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6586606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=Y6F1X/dR;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-email.net header.i=@cloudflare-email.net header.a=rsa-sha256 header.s=cf2024-1 header.b=NcHbVrnh
DKIM2-Signature: i=1; m=1; t=1796799789; d=talkjune.com; mf=PGIxYXVqNGpu
	cHZzaXVqZzNvM2g0N3ZqY3VheXM2d3BhaDd6bXJxenVkY2drY3p1dWo3cmFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:RgrZgyoPYGpj6KcYgrOvDEWlGTaDQzZEoKD2YAHSZmeP1d4s9Zs9
	kb48e5zamyMyjEf3xMGWc6aIIkGnX6HvvrTJfEN/6I3ZAemgjsnk0jaGvIfa8BsSBxCf6xga
	scZhCtvDiSy08UwDp+E5+9a7viH1fXJbXiLnoSN3gytsqe7153CA2E4cEc37W5RCRoEVYpfQ
	s9iFgYnKW+5C1c/hOp30SjrEeOo81hr9x/f/xLJDZMZzWeFmWDIrVlEllMhMnGcjxIbrvRqQ
	Sk9WWPqfpMpFNoLq+ewSvO5Sl31lBwLmWHEJkxj4RoQwaI2BzimUgPOlIHKZc/eGhzOttSYP
	LQ==;
Message-Instance: m=1; h=sha256:4XOqrpRYny+onDs3nGqY9QPZWFRYoVmi45Y7EpW9
	d8k=:cx6+wzshgVf1NwYZr5YZb9eheOM3zPNuW/51h/rLRss=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796799789; x=1797404589; bh=
	T2zjoiZKES+VlZ/2jy8bGKNhU8KEVUOtioRPN8CPWGw=; b=Y6F1X/dRJt0S37BCTJzFGVY6v7g
	2CjbFpSajJcPAEHgA+4PPXH0QRUNmturP09dKbrjH/njbpU6rmtFJNkaOfLk7gNKpK+u2NsXKj+
	baGAE2IrmZslghepuFrpeWL6jUEPi5IcGoen/bX1gJDroLLm5DaiRGWxwJeG8umCkuRL/MchEgu
	d3EMiQa48OQMY+b9JvTTJzkCTdDRmcy+Gsjue95v0F7NkE3H4syHUlTHRcv0dNif6CDJQfMlMc+
	EnRF/ffcaj7SRGnC/hKoPHYwN9ViBcSU8Kep6ZRcLYxZruQr9ibKFH00O3IrsGTCHu0JK5Ovq68
	dqleWRym75fvGLw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-email.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796799789; x=1797404589; bh=
	T2zjoiZKES+VlZ/2jy8bGKNhU8KEVUOtioRPN8CPWGw=; b=NcHbVrnhswoKGdqaMGyNBDPE7YR
	xKuK+xIcSqaXWip/5rIYVl8htQGsYAnknswS1yiDPI9Mrg1EwVNs8CCEcKcVy/jEjuGdZH87tTg
	bbl5Eac4QVB7qENoXmJj3ytf4lRX5D3ComDPBJA4wlgs10cBE4X9HciXuZIkTfpLT7I006MKpBc
	hlIeWAJ8VIsvUK6kBOoPpKg5WaTrQjKzQnn4HZJ15yVPDTqe9mY/ekMpvu6+Iz1eIvlleHULYAl
	s7Nq85V6Q9b152ot7TyuhbCwNPDiua8KZgAJ8vcxyLEukFZe7zFlhKIuDI2wqXxe+qdOYufWIse
	xcWyhxpHuqlqc9g==;
Feedback-ID: talkjune.com:5:3:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <Alq1u0x0JkKRdSo2A6gzNMd0RPQozVJCBL3X@talkjune.com>
Date: Wed, 09 Dec 2026 07:03:00 +0000
Subject: [PATCH 0/2] dlm: check the lengths of recovery status messages
To: "Alexander Aring" <aahringo@redhat.com>, "David Teigland" <teigland@redhat.com>, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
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

Two length checks in the DLM recovery code, for the status messages the
nodes exchange when a lockspace is recovered.

Patch 1: the DLM_RCOM_STATUS_REPLY of the low nodeid carries rf_num_slots,
a 16-bit count, and dlm_slots_copy_in() walks that many entries without
comparing the count to the length of the message. The reply is copied
into ls_recover_buf (4096 bytes, room for 251 slots), so a reply that
claims more slots than it carries reads past the message, and one that
claims more than 251 reads past the buffer, up to about 1 MiB with
65535. If an entry there holds a member's nodeid, the 16 bits after it
become that member's slot. The patch rejects such a reply.

Patch 2: receive_rcom_status() reads rs_flags of a DLM_RCOM_STATUS
request from a node with slot support without checking that the request
carries the 16-byte struct rcom_status, which is four bytes past a
48-byte message. This one is minor: on a node the bytes are whatever
follows the message in the receive buffer, and they only decide whether
the reply carries slots. It is in the series because it is the same kind
of check.

Both need a message from a cluster node, patch 1 from the low nodeid.

Tested with KUnit tests on UML with KASAN (mainline 007722b8211f; member.c
and rcom.c are the same on dlm/next). The tests build status messages
the way a peer sends them, in buffers of exactly h_length bytes, pass
them to dlm_receive_rcom() and then call dlm_slots_copy_in() as
dlm_recover_members_wait() does. Without the series a reply that claims
252 slots gives a KASAN slab-out-of-bounds read at offset 4096 of
ls_recover_buf, a reply that claims one slot more than it carries is
accepted, and a 48-byte status request from a node with slot support
gives a KASAN report in receive_rcom_status(). With the series these are
rejected, and replies that carry their slots (up to the 251 that fill
the buffer), 64-byte status requests and 48-byte requests from nodes
without slot support behave as before. I have not tested on a running
cluster, or with gfs2. The tests are not part of the series; I can send
them.

xuehaolin's "[PATCH v3] dlm: fix out-of-bounds read triggered by short
rcom messages"
(https://lore.kernel.org/gfs2/20261207020409.1423117-1-xuehaolin@uniontech.=
com/)
rejects rcom messages shorter than struct dlm_rcom (48 bytes). Patch 2
is about the 48 to 63 byte status requests that check lets through, and
patch 1 is in a different place; both apply on top of that v3.

Found and written with an LLM coding assistant.

Mar Dominguez (2):
  dlm: check the slot count of a status reply against its length
  dlm: check the length of a status request before reading its flags

 fs/dlm/member.c | 13 +++++++++++++
 fs/dlm/rcom.c   |  6 ++++++
 2 files changed, 19 insertions(+)


base-commit: 2096d60cea2b494e82e5cdace108b61392307ff9
--=20
2.53.0


