Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.97
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796450008;
	b=usOP+am6EPy8HWyzymuzg2ikMkHkUGvaTWCE0WirVicTBKFd1IsG+qwLpoFqBhvgY4sv
	 qxleKKv/KDM/V5cAear0swCfAcuBOmlYgYnOQevN9KsgXwF6bK7cDZq2A6HAJqHS8JaRE
	 ScvGNorbJI8mx+gMbH6gf9xUhEkyDX0fZ39kmijFsNNEMEzzDQi9kmdrMho5TSk9g7KZw
	 MFpHdhltWYWwQsdsJtb/hvsVG5ozpDkDl6aBH4tPJ/vkOdrMtwt2zC7H+JGkysHYAVcsJ
	 Tqex4EtwyqmHC9onuhaGPr0BY+cakR+/Oua9/IBSHUDPk3BJO6d9B+9hNygtn1u3TNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796450008;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:References:
	 In-Reply-To:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yc2osLRmfl8OvXiU39n88e36NkreMJNNk1c8u2o+XRU=;
	b=P07QD/3FfEqKaVB6sMZlv1QH9HvG2eu0S7aBT8EXSZgSV1zJoaRDFsMDVx2Ut4QZtodM
	 BYE+zwRCM1QSGkZu9HVrZxpuA9+Oc0paV44c6Sa61dAAcNkU9RF5O5wmwok2sngPEIOxQ
	 uKLpPHN0s2FRad4GmRbXpgiTCRUhDDUoaCgyq4zJEq1tpDIjZlWuoyhkepVKO60tZ+59c
	 a2gFrPNrZXBCJc/ulAzSNoN4NYXIt2cq5QPcdIKhrb5SZ38C8DynYrPS3/PpBQlRdllpv
	 1KEOMOuSNYWJNOBaSS0hUxD/yb2NihDXAt3u+K+ciyisV6oaS8eZLeBh9tt2hFHsSaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=talkjune.com;
	spf=pass smtp.mailfrom=cf-bounce.talkjune.com;
	dkim=pass header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=RX3ObXvS;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=OuIxfFlv;
	arc=none smtp.remote-ip=104.30.16.97
Received: from bg-jh.cloudflare-smtp.net (bg-jh.cloudflare-smtp.net [104.30.16.97])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E59EE606A32D
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 05:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E59EE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=talkjune.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.talkjune.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=talkjune.com header.i=@talkjune.com header.a=rsa-sha256 header.s=cf-bounce header.b=RX3ObXvS;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=OuIxfFlv
DKIM2-Signature: i=1; m=1; t=1796450008; d=talkjune.com; mf=PGIxYXVqeXFx
	bG1xdnplYzcyZndwNXgyaHhoZTJjMnJhdmc1YjZpY3ZmM2NyZXpxaDJweHFAY2YtYm91bmNl
	LnRhbGtqdW5lLmNvbT4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+; s=
	cf-bounce:rsa-sha256:hNwX96OnxUaNYM8M3apjs1vP5b6p/Z2MLsfPng6yYUeAvURrgbcm
	by6FaqK38cClO49zoEyTKBy+FknKLZfAmusb9arGakWLnlAJW4FMr0XYcJNzoKhJm2AvkXx2
	W1xz1J5b64I+wJo+WuFCm8dfrv0C/nWjE4zBoSzGKRCo6hPnbdzgO/WnpBma/cDw6Fy7xYZM
	6EyTTmT08vHUdSJVLfO/7+GZRdcNSqwkI5ZcOYmMX7hPHuM0XKtdgKaC/1bQO+KzCQx0WZXc
	1oQd1UNu8zBZ0FAkczgMZkt3ABO2yl2GzEit8pdeGC7Ck8OIDiPDGe/04dnDVqq55gnxEGN9
	0Q==;
Message-Instance: m=1; h=sha256:G3/dW0OrwRABR+jQD8gsftB6ss+Dmvz1PgomPIVE
	JqA=:s5UWxxh4DJmYaNH4RC6HOEqr7oxdgIp+jkPkGNEC5dY=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=talkjune.com; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796450008; x=1797054808; bh=
	yc2osLRmfl8OvXiU39n88e36NkreMJNNk1c8u2o+XRU=; b=RX3ObXvSmWMqsQyvdVb9FROlHYc
	YafRSZ0DPAhceqLmKR+vK0OwSCDtwOUY4GHCC0L3AAYvj3tQnv4Rr3oKRZ9JkwuGWY5mEkHQsE5
	vDXcP5DsJRvOjCvl1PQBISBM7rl7ZLqZKe7z/JxHWGlOpzXSPVDyRK7ARiAnkS4Bn4lqAl06bIj
	9gjfA7C9uZdlaPf81KKU03QwtyH+WGBqObHVgJlyPdTtXHTf3z9E0pVBPM1U/ZyN+bpSMbf1CJP
	/Ao1N7E1slNh46sSfwniXH5G8oqoGuiizX2JKCpf+BBBepU+eMCPiKQte9VbpTmxu2vpI9xLVDN
	hlc3AdTMikA6cTQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=In-Reply-To:References:To:Subject:Date:From:Feedback-ID:from:reply-to:cc
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1796450008; x=1797054808; bh=
	yc2osLRmfl8OvXiU39n88e36NkreMJNNk1c8u2o+XRU=; b=OuIxfFlvmuDXnXYDgUCIXrRfI9+
	QusEdqT1wfsfPxm5gGWtTYqya8e1S25R2vP8GijPtuHD+kyoHr9NcisBdkUunINkOXc8wptC+sb
	88aI23GXHzn8eRPhSEUwFPJGwGmIKQTCtMX+ilykpnIjawLMLjtMt/yV8Aeg1j0FCee6wTb520q
	EBiiErADEBhEI9ilUQuQPUdGiKL8kjXw+gfeyF2+dILhIZxptVEYlomty79SHrmUunlYwpb2ldM
	Rp2JvQC0E8Wo/QwqgZOUz5stcdQ1nvbDB/v76kSu+Qnv/ZsjaEp5Tj1WTO/fjNSmC6g4TcjiQ8l
	sNJsEuudSeuL25w==;
Feedback-ID: talkjune.com:5:5:Cloudflare
From: "Mar Dominguez" <mar@talkjune.com>
Message-ID: <gYJRk7zBmEizQaGZgsTqn6wKUdo0Hjm6x7xA@talkjune.com>
Date: Sat, 05 Dec 2026 05:53:24 +0000
Subject: [PATCH 2/3] coda: bound the pioctl output in venus_pioctl()
To: "Jan Harkes" <jaharkes@cs.cmu.edu>, coda@cs.cmu.edu, codalist@coda.cs.cmu.edu, "Christian
 Brauner" <brauner@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>, linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
References: <4tunabGBgBhPxJPJjae4oObi5JWoQRidatkh@talkjune.com>
In-Reply-To: <4tunabGBgBhPxJPJjae4oObi5JWoQRidatkh@talkjune.com>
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

venus_pioctl() checks the OUT data Venus returned with

	if (outsize < (long)outp->coda_ioctl.data + outp->coda_ioctl.len)

in signed arithmetic. A negative data offset passes it, and so does a
large one whose sum with len wraps negative. copy_to_user() then copies
len bytes from that offset relative to the reply buffer, which can be
any kernel address, to the caller's buffer.

Check the offset and length as unsigned values against the size of the
reply, as venus_readlink() now does.

Found and written with an LLM coding assistant.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Signed-off-by: Mar Dominguez <mar@talkjune.com>
---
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


