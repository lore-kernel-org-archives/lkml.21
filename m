Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513473;
	b=u9IA0CTnXMd701MAf6JjUDRKQCOmQHmoXRPA9uz5qEg4T1XMzO5DPbEcMsKIkYXDljCy
	 M/x4+U97/ojvAy+eWmtm+BGmI4zD1CVFu2iIHIcfaVMrhb5gndEP/Fw51xd5Fk/YbJSTQ
	 obHeq22YTEnzrRhxJXryG4n1OODeCi8OM2veAh0xefBEa+XBG2V8WUwNvvJdt2O8rq5Jc
	 g34viksDGEEfBRs8uPUwzNngCliHyVsJ9A6f+kxDcnIKCPoHW/PWQGjOmS4ayqWN+Lh3y
	 y0Zt4WmIIZ2uKlWq5PnD8hU+AgyzNfNr/CflcKuz8fh4LEmzlTSkIQ/a5Fi1gXx6e4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513473;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lvbGgRlZfwk/vr+aqH/To8G/8PTLGqy+c9iqJb4vuPA=;
	b=z8nUzbMCymr53dCouitb8PmJdakOIV3GrSys8XR7QXtZ20MeTKk0h+FTjBajaaUiRj49
	 kEb4PnivEOwRfNgm+oOVidEO+N2kTWATol4w9tiDZ1DzHekA02HGR3rlA4fnUXGydN4On
	 k6kufMUDc/3imSw+FkWRc13xSnf/uiPy2LEi4bMKXsyYUvlDjK84eU/s6jVNyS0+901kZ
	 usqXYFI5qywrSPlriIPCMe53kmFXumTVEzMw05tp+Qu7HwYPhIWVBItB99O91fekqAGoB
	 82JwX7k54NMFU6bI5xR3AHr6BYQiDmgUTsP34U58mqsmsUEgaGYQpNs0n8tRV3DPACg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b="V/zmu1Hi";
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=d09E0rL2;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A03F4606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 23:31:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A03F4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=V/zmu1Hi;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=d09E0rL2
DKIM2-Signature: i=1; m=1; t=1796513472; d=talkjune.com; mf=PGIxYXVqeTRn
	b294ZXRmYXBjbnB5a3QyN2t2NnlkZ3hpaGRsamxjamVpYnJ4M3RlYXl0NGFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:IyW5wuMY81DkTZFznHp166wKrhFNd8hR2KwIbwOU/iXUabucmfGx
	uz8mL39svDGOz1CgyCLsVNinvIJ7ZkI3isv8rwXIDZvmtv0CcPwGE7NbZtoQwY+4RlnucqQ2
	K2IPtnNBfT+ifiQeF4wYiO8f6OtA8IE2nWN+3JDJ9dJjj2TP+J5q7H41RPxB+jAVOOBBfqDv
	yhyhqHsPjGXR2XnOXDFiiI0yEUEstxe39gv+Kyq6MNAE1/nLG3Xw2pYLN5tajRjrTNiBZzWV
	+tNGRVNqYcwx3Yh+8eIlz6rPHOTOJVB1UlD9T1jLN9akuuRFm+9d4UHf+vu7hQ3a9dRBeQE1
	SQ==;
Message-Instance: m=1; h=sha256:GQo5s4hruZvFc5ouBpyapVSUD/dF7UN5VXzk1kWE
	5mU=:8wzSHgsjlmeKtRZ1rZeRuE0LXeRWpCGrtQO5NcK1jb4=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796513472; x=1797118272; bh=
	lvbGgRlZfwk/vr+aqH/To8G/8PTLGqy+c9iqJb4vuPA=; b=V/zmu1HiAQGtH72PNcDYixTReRn
	GiaCtzfNfKfkjWHD06GPc/D5yPKGyMm8aPpLSHKuxvU8SFpSrcceEQQc2hmnip23arUuP75GLHS
	gQ/vzINIZjwxuCtlarMlWFBixVVVGXD/VOBEbvlFxJhnWVXyx+ZKrZN7Gz7Z3O+jtQWgBJMqkbF
	mzww+gtG7fOP5KJfkEu29VoiesawkD37yzQK9Hqs0ufaDQfJerE0KWEnpj52edmLph3fWcBtGMU
	3SEe0Z1S5NpEf0tK4oeIx9VUfhCX3I/eyqOUsGF6Isg+prY1z/Z5YIyMjGMXjJFCMbYErEyy+Ez
	cWjKn/m7Dz5Dxzw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=To:Subject:Date:From:Feedback-ID:from:reply-to:cc:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796513472; x=1797118272; bh=
	lvbGgRlZfwk/vr+aqH/To8G/8PTLGqy+c9iqJb4vuPA=; b=d09E0rL2iSpvwJnBGevHECOBBSz
	QyIYsIhAUmLjdHuPrvzELZ0eU5jtNbDCWYTmB781pt+T2NcA0E/3sC6oUS2wZHT3UDjlYZOsEB7
	UZk8/NaSPFi/ry29wIeWvSN9O7qc3aalDeWINNyRURgYh4ynln2cUkkkipSYdKiRFgIHywMuiyQ
	fmuEuk98QgA87PErXBTbVtGmioB88UDOonzcZoVzGLQlHRSUNia8jWKPhYL/57z8tOuAl4hYsms
	jx05n8y2rJ+ZOuR3CdTpKVtdjwdhoawXZR2OjUIFvXuXsSIKn1fmFOm1ToS6djS1aQ4B55HuP3q
	08KT/9Vq4xuc96g==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <tfLBlXSsENrGOxG5HdN3biVX0fkwN2YcNSzr@talkjune.com>
Date: Sat, 05 Dec 2026 23:31:09 +0000
Subject: [PATCH v2 0/3] coda: check and serialize Venus replies
To: "Jan Harkes" <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu, codalist@coda.cs.cmu.edu, "Christian
 Brauner" <brauner@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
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

Three changes for the Coda upcall path.

Patches 1 and 2 add defensive bounds checks on the symlink target in
venus_readlink() and the pioctl output in venus_pioctl() against the
size of the reply from Venus, instead of using the offset and length
in the reply as given.

Patch 3 fixes a race in coda_psdev_write() by holding vc_mutex until
the reply has been copied, any CODA_OPEN_BY_FD file lookup has
finished, the request is marked done, and the waiter has been woken.
Until now a waiter interrupted by a signal after the request was
unlinked from vc_processing and before CODA_REQ_WRITE was set could
call list_del() a second time (causing an oops, or a use-after-free
when list debugging is enabled with BUG_ON_DATA_CORRUPTION=3Dn).

Tested on x86_64 with KASAN under QEMU using a minimal stand-in Venus
that sends the malformed replies and, for patch 3, interrupts the
waiting process while the reply is copied: KASAN and list-debug reports
before, none after.  Not tested with the real Venus userspace, on other
architectures or on a kernel without KASAN.  A reproducer is available
privately on request.

Found and written with an LLM coding assistant.

---
Changes in v2:
- Patches 1 and 2: Reframed as defensive hardening against a buggy or
  short reply from Venus; dropped security wording, Fixes, and
  stable-backport tags (per Jan Harkes).
- Patch 3: Corrected the commit description to reflect the actual
  signal-interrupt trigger between unlink and CODA_REQ_WRITE, dropped
  the inaccurate timeout/post-CODA_REQ_WRITE wording, and noted the
  vc_mutex/mmap_lock lockdep relationship with copy_from_user() (per
  Jan Harkes).
- Rebased onto current mainline (0fbf78feb38a); no code changes from v1.

v1: https://lore.kernel.org/linux-fsdevel/4tunabGBgBhPxJPJjae4oObi5JWoQRida=
tkh@talkjune.com/

Mar Dominguez (3):
  coda: bound the symlink target in venus_readlink()
  coda: bound the pioctl output in venus_pioctl()
  coda: hold vc_mutex while completing a Venus reply

 fs/coda/psdev.c  | 21 +++++++++++++++------
 fs/coda/upcall.c | 23 +++++++++++++++++++----
 2 files changed, 34 insertions(+), 10 deletions(-)


base-commit: 0fbf78feb38a18c9eb49f67ad3d3095d11c46295
--=20
2.53.0


