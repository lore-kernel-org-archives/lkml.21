Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796472608;
	b=aUmVdd8wlvUQREwGVMiIU8i2RV3jJvQJQ1NGOk2q3qW03YyLnxi+k30G01X7xEwDuL8u
	 A3cNrud9X1oZuvnT7xSUbzbPfLUyb5HHjn/WinjKENRijWxNDjgi9fDREFsmwfiqegbni
	 Dpu4VZrLPoE9j0KVc04KkAtZc4AlsHpO23LWBVjijqHQbYia20xBtEZCgb9QUhNH/JbUL
	 gaSTe6mOgF2bTIInbGBPqdLyWlT6NhemmEFBzaWQj3M7HNDMk9OKHi3+YTj6aCRQ8xAlr
	 7fLvadZMN7BzgK8KXwVlVQCcSvnRgiRIpLnD4LfPaLGzTvr1ZGKDQ5RwhzdwHm3+hWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796472608;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Message-Id:References:To:X-Mailer;
	bh=iCoF6M02GPQJzSAHva1aA0Vxt0I9oIGEKtfmWDfU6Tk=;
	b=bmc38lKaBrmDEdfr28g7kNh1LOCVkehw6JR78Bp/9beLe9dA/KRBTIUQu4eTGLVGKUhp
	 /EyjJUo0bKtcty5KQKsA9G4Ui4r2+qBEFxddUuy5MUngzIltEoVCvgiqqe7mF+c3wtZzm
	 CJzZ6q6IOlKYWZhtlx4bu1yOVreZoi3aMTgykAAt8D3Wdf82KfPzu3H8DJ282cldbheee
	 3rkqV65C166CJRL8MT/eJ/rY3i/0gBkdLS/0lTn5hdbOoRlnw3eYRgOUqfezdgGWC6Yot
	 hQE+lft/gwriNxnl04QYqqxBtPgQlVS9N0p1w/7S1qWbIScn3srFYQ4p46EyIKx88rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=isrI5jE6;
	arc=none smtp.remote-ip=91.218.175.34
Received: from mta0.migadu.com (out-34.mta0.migadu.com [91.218.175.34])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C4F8606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 12:10:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C4F8606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=isrI5jE6
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=aZYpaGfwr4jBFRbyoiQFeYid3FUiLdv5jOPvOri0fXA=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796472605; v=1; x=1797077405;
 b=isrI5jE6FV5e9NLLAXggHV3EZRc2UmydXqH1WJbIlCXKK4ayvMcAy5Iw9LRu09skKRFrMCFu
 3sFwxwlnNNbdhsFrEEY17F7HeNvslB14MiA3VjewHQ/vmABzh/bQtlMM7O76eytgiUst72MZQgz
 MfgrC1xjqjM3pcCPHoFsA7UM=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 05dfa2127caee6a9;
	Sat, 05 Dec 2026 12:10:03 +0000
X-Mizu-Trace-ID: 05dfa2127caee6a9
X-Migadu-Flow: FLOW_OUT
Content-Type: multipart/signed;
	boundary="Apple-Mail=_63EF7D8D-FEE8-44DA-9FCA-AEDDE326B285";
	protocol="application/pgp-signature";
	micalg=pgp-sha512
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH 0/2] media: solo6x10: Fix encoder and MMIO error cleanup
From: Ben Collins <ben.collins@linux.dev>
In-Reply-To: <20261205082057.3036190-1-202300460064@mail.sdu.edu.cn>
Date: Sat, 5 Dec 2026 07:09:46 -0500
Cc: maintainers@bluecherrydvr.com,
 ismael@iodev.co.uk,
 mchehab@kernel.org,
 gregkh@suse.de,
 linux-media@vger.kernel.org,
 linux-kernel@vger.kernel.org,
 phasta@kernel.org,
 hverkuil@kernel.org
Message-Id: <333429A8-4A83-4B5D-A6D6-BC652824A202@linux.dev>
References: <20261205082057.3036190-1-202300460064@mail.sdu.edu.cn>
To: Tian Xuechen <202300460064@mail.sdu.edu.cn>
X-Mailer: Apple Mail (2.3901.200.71.1.16)


--Apple-Mail=_63EF7D8D-FEE8-44DA-9FCA-AEDDE326B285
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;
	charset=utf-8


> On Dec 5, 2026, at 3:20=E2=80=AFAM, Tian Xuechen =
<202300460064@mail.sdu.edu.cn> wrote:
>=20
> Fix two error unwinds in solo6x10. Clear the encoder slots during
> initialization rollback and clear the MMIO pointer if mapping fails.
>=20
> Built solo6x10-v4l2-enc.o and solo6x10-core.o with x86_64 =
allmodconfig,
> GCC 11.4.0 and W=3D1. No runtime tests were performed.
>=20
>=20
> Tian Xuechen (2):
>  media: solo6x10: Fix potential double free on encoder init failure
>  media: solo6x10: Fix potential invalid access after mapping failure
>=20
> drivers/media/pci/solo6x10/solo6x10-core.c     | 4 +++-
> drivers/media/pci/solo6x10/solo6x10-v4l2-enc.c | 5 ++++-
> 2 files changed, 7 insertions(+), 2 deletions(-)
>=20
>=20
> base-commit: 24a19b953e2a3d0ea5a8c4951a0ab8f32720c907
>=20

For both:

Signed-off-by: Ben Collins <bcollins@kernel.org>=

--Apple-Mail=_63EF7D8D-FEE8-44DA-9FCA-AEDDE326B285
Content-Transfer-Encoding: 7bit
Content-Disposition: attachment;
	filename=signature.asc
Content-Type: application/pgp-signature;
	name=signature.asc
Content-Description: Message signed with OpenPGP

-----BEGIN PGP SIGNATURE-----

iQJPBAEBCgA5FiEEPsl1mBZylhoRORc6XVpXxyQrIs8FAmsT/wobFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMCwzAAoJEF1aV8ckKyLPocUP/2YqzvgEoWGR3ocPJu5j
x+1XdrXwtDpxNvETBZejKSNYieCrUXX45MQHcwIZYavG0jJkp2UuBEWu/osGzD4m
vshh+N3Egn55jCRhE3L3rNbH24YC1mRHHTWluhHLsGRZuPjkIK48JOrNhSwYvxZC
uSP86esQCy5xQRqt3GKP9Lp7jRh8ioiPIylRqbavHA3d9zrum9UgYRh+zhgOUsMY
hPU+XXiR7uXvVs/nfDu6NK0/5EcUfmmkoQkoWFFlspMjYA7z0af9BoDS94BtGMZw
x9EYS98FofMS1/N/Fb3Or7KLYDiwcp77iPMk2tCcRF9w0uvco8wuCEecN/V2fmG4
hgc8xNcByv/GSHYhLhy9wnWISKZcMYyq14oX62M71uS3412yNFaJwl/hY8OqNK3+
/KWFii06Nqw72HJai6fEI7GVemL+zngG+gTWZ0Zf14n87/T7A2MERwcd8oU8dt/0
VjDI6wDeoPGGElNFe9ezHZGh4d3QSwZqvdR/y6kLDX0XZkzwi6QE5b2OPGfU2BR3
U+OkrOMSVhXQPOrULY72DnBqHt1mi4+W2NjPnQGCVKhZ6RS1KN5WZnicGvHBNfHD
GTKypXWQhapTnFbmqMp36FW8Sc78Ffq7CY+gVNlOkQ7T8mp1UyOQmJyPL11k/t1H
0HzTiSQgAxibGnPzColVpce2
=NnO3
-----END PGP SIGNATURE-----

--Apple-Mail=_63EF7D8D-FEE8-44DA-9FCA-AEDDE326B285--
