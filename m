Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796513790;
	b=N0rgGxmDh5gQnEIY108t8JmyFX1P9NRp0d1Ps0BsBLLkWYtmL9Coh1i4wDnYkd1Vw9EX
	 IP7vBlahODj+39ug/GX6ix1GurP0tLFt1elYW9DtXvJz8OHI9xFOWYSDpFsTqsj0YbuVL
	 Ir5jK4MvWGkaAWPs37ztrpkobL4u8hUg9lBEPSHcGDnL8r/rDH3y246zloj1EIgR5Y6VT
	 Z7e0yk+X2VOKpFCbn73rUkvEq1G6sWIsmSNGjDFHnRF1dTjW3rxr51rbcjrHHzpt8A1tX
	 EfOZvFqNn1MUuCOQAXLx7HM3TOZ+kd5D/Xf3lSWS2IaFI3so7qe3po6VTFZNHDXKeoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796513790;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=pi54GJ24BZh+tuNb1ZnRN0eQtNNDxG2iT5zIFUtDBIo=;
	b=QkSGIp31QmIl8uSHIp37btUHx0F//+BxH8Z+SI5Fyb3TZxaDcI1jgBZ1CG6Bma83dxme
	 9Cgj+hol0kvIJp0t6j1cfOH1d9lkLNRSxlkFItzA6J+HtOXjjh6Z0T+Ap8m44n9JySniH
	 uVmXv1VCPXykTSq7CeATFRWXeTNO4Pu109g4Liw2HSAtYmk3KkH2vWzmsz+AbB1RX2byM
	 YJEAihuQ5N8/hyhoX+Y3wSA31xr46haCqdxDBDrxuXB9uSpd1AGAujTi0K4H3LYh8pR5P
	 haYL8F3lhlSNNAewWaoUu2VWJ9LtyZagSoHEKT1fQ5/IGYF119n24aHU6IxUJzarriA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=ZvrAhBMZ;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b="KLPV7/3H";
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 140EC606A334
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 23:36:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 140EC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=ZvrAhBMZ;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=KLPV7/3H
DKIM2-Signature: i=1; m=1; t=1796513790; d=talkjune.com; mf=PGIxYXVqeWlj
	cnN3dXI2b2w3ZzJhY2FtM3ZpNGk0NjZtcXl0bmhkcXUzN2M2MmlmdGIzM3FAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:EcUry8whPhIDpHK9LsUDeiObhmImdOJ0ZFh84UOEHUQRI/WpoZ2O
	0NV+KGXO12ZoDeIjDxAek7BNEvTnTkYOg7dxxh6kbVmuxbkIX6ZWaOvTWdadDsBLnk+tSHHO
	rC4b53X+yXM7YpSNUYx1ZdqF7aLM0U+e39hwrBYgdEVvlaVhzqouPEIT7f0nbjpkK5ck6x/j
	IhVJc+dyG6es410aIbFVLZlB+viSzRdxLSpaTNoUaY5vzvuGKgkCF8Dlmq++6bUCbRpfHcnB
	0kpcxglmYbIX0PZd9QEadqmBnorTa6wXjfyPwwBBehWrRwBCLkiCHKQc0QaVPfPrQ/Y8grwt
	2w==;
Message-Instance: m=1; h=sha256:UbOKRrtU5OftTHPcCGUMrqRMPNtRaTALky1W4jgz
	Kos=:jzQ9XndpdWiBSt19d2KixPwyazT3AaQ3DYgppRULX4c=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796513790; x=1797118590; bh=
	pi54GJ24BZh+tuNb1ZnRN0eQtNNDxG2iT5zIFUtDBIo=; b=ZvrAhBMZQLrJFIlcLWpIayFbUnu
	JR/c5GwUgdUIK/kUsvjyplmmIRhGm4/nH4aIURoOwIdBDo9rYzOQXmIB1CxUFW+QxH8flV55d9s
	zG4SLQtrvhQGBOEKtT9UwwVoeTgKStpV8U/TaHdFsfM6JBKoWtcKkFbtZ5W+MihdxL2KrYjtA9q
	Aoorm1AMYEKJ9ZYVVNS5VyiNZvisK08aPjDSRDw7ICyCXmuNb2y3gid83R3exVqRwYJ21AHQRaC
	70Vt8R1Z6yZGbECw/rRTIE1GpSJeP+xZ5i8qpOLVdr/nWsWFsocM6NZXS18xvcVhFRgZPAUeMci
	fSQaUgl5p3oP+sw==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796513790; x=1797118590; bh=
	pi54GJ24BZh+tuNb1ZnRN0eQtNNDxG2iT5zIFUtDBIo=; b=KLPV7/3HgZlv6HjSQAW1u9RCA7Q
	ZrijjNNQqRlHpT4Sc1/jGiNkfI5GNPJIBNV5YmOIy/2GaM5rGzHBauHi/q2XhLiYaR/6NUvjtQy
	HLnRsY4UM/EvM0ahODFipfe2UviH59KkMu8YZlqxRNHm+Wr+oC07bzqWn1KX48pXhjphRSKSWDe
	C/9X2a+PxzZX/Mxckr0tYILuLBu9X2jsUgVu3OBQzYFcnfh5fVgDirzSAcd31hmRCyLNlEKbPJR
	oJI2vP+iNHYHwnvGUj/5Boknfkd90AjTNBoDTjD3cRjwhyn6c4KYMkENvOyfANcWqN2van4OOsd
	46E4GfXr47C66pg==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <PpzYLxzhJf4W4HEHbbFKshOjeQNFeICTXy5m@talkjune.com>
Date: Sat, 05 Dec 2026 23:36:27 +0000
Subject: [PATCH v2 2/3] coda: bound the pioctl output in venus_pioctl()
To: "Jan Harkes" <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu, codalist@coda.cs.cmu.edu, "Christian
 Brauner" <brauner@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <tfLBlXSsENrGOxG5HdN3biVX0fkwN2YcNSzr@talkjune.com>
References: <tfLBlXSsENrGOxG5HdN3biVX0fkwN2YcNSzr@talkjune.com>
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

venus_pioctl() checks the OUT data returned by Venus with

	if (outsize < (long)outp->coda_ioctl.data + outp->coda_ioctl.len)

in signed arithmetic. A malfunctioning Venus returning a negative
offset or an offset whose sum with len wraps signed long bypasses the
check and causes copy_to_user() to read outside the reply buffer.

As defensive hardening against a buggy or short reply from Venus,
check that the reply holds struct coda_ioctl_out and validate the
offset and length as unsigned values against the reply size, as
venus_readlink() now does.

Found and written with an LLM coding assistant.

Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
Changes in v2:
- Reframed as defensive hardening against a buggy or short reply from
  Venus and dropped security wording, Fixes:, and Cc: stable.
- No code changes.

 fs/coda/upcall.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/fs/coda/upcall.c b/fs/coda/upcall.c
index 8cf688a04..d3c60017f 100644
--- a/fs/coda/upcall.c
+++ b/fs/coda/upcall.c
@@ -489,6 +489,7 @@ int venus_pioctl(struct super_block *sb, struct CodaFid=
 *fid,
         union outputArgs *outp; =20
 	int insize, outsize, error;
 	int iocsize;
+	size_t replen, offset;
=20
 	insize =3D VC_MAXMSGSIZE;
 	UPARG(CODA_IOCTL);
@@ -533,7 +534,12 @@ int venus_pioctl(struct super_block *sb, struct CodaFi=
d *fid,
 		goto exit;=20
 	}
=20
-	if (outsize < (long)outp->coda_ioctl.data + outp->coda_ioctl.len) {
+	/* The OUT data must lie within the reply Venus wrote. */
+	replen =3D outsize;
+	offset =3D (unsigned long)outp->coda_ioctl.data;
+	if (replen < sizeof(struct coda_ioctl_out) ||
+	    outp->coda_ioctl.len < 0 || offset > replen ||
+	    outp->coda_ioctl.len > replen - offset) {
 		error =3D -EINVAL;
 		goto exit;
 	}
@@ -545,8 +551,7 @@ int venus_pioctl(struct super_block *sb, struct CodaFid=
 *fid,
         }
=20
 	/* Copy out the OUT buffer. */
-	if (copy_to_user(data->vi.out,
-			 (char *)outp + (long)outp->coda_ioctl.data,
+	if (copy_to_user(data->vi.out, (char *)outp + offset,
 			 outp->coda_ioctl.len)) {
 		error =3D -EFAULT;
 		goto exit;
--=20
2.53.0


