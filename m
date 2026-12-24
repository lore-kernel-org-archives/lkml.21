Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105857;
	b=HtSGwmet68KjmUknaKgffs6K/h2YgnpYUNrldDK/UovYVRcteKT21xAztEd91A+uxkS3
	 4ztzOafH1PP6Z9Oegy2uqHP8nORAlSCwe7AWtOtahy6oOWJVw6aPhnw4AamjwgdBbLeao
	 /sWHIDM7OKMWPMS173UyX1xoi/Mk40RhoO6Bdh/iaQ4Ujr56BFGOBrJYDyqpn5J+JuSq7
	 jzVvxq8l2XaCYK127NWg+Z7Ik+a0lM+NzT+9s8zYuF46FquJDERcLyik3gHA4V1sTVECz
	 YcTJRMIjYd8A3nO2U1tE+F1i6UTbgOHplBzTD3+/MMg3KP7Cd3TB35Fc0jeCgXymrug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105857;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8B0cmy3pnscissXBOrTLEToJY6bxoQyJDfgZnAnIvBA=;
	b=vZ/4QlK02wGJZxLFygnU6eaEjUKoSBMDl1THUbil/aTykVRddoTfdFAe/HUSKAzcU3vg
	 RTtdTv9ZzOlu6lFHea+tKcnLJXvahjeyuNQhknoKCNyixC9AJwb7dLpf0h+OhgT88uMS5
	 CZwA6QKi1iCzY+bMy3SKjzK0EXei6ZPqgo6OnYL6Pasjg6PJ3sK6wuF2AvdRB+ANUdlU9
	 6U+HiTk2TrgwwsMvxzuHwAnjJSlrHROEF0oAC3j6yXTb2nJw1g5cR60DZv/R+jz9m5uQ0
	 jMRg+75YgvroEZKISxf10ZPs+RJvvpUyEFzhpMcAUP5ybFoeXK9Rc7o4ACekoODn1TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=CfF981du;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=bpBkv1eq;
	arc=none smtp.remote-ip=104.30.16.91
Received: from bg-jb.cloudflare-smtp.net (bg-jb.cloudflare-smtp.net [104.30.16.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6636606A339
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6636606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=CfF981du;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=bpBkv1eq
DKIM2-Signature: i=1; m=1; t=1798105856; d=exposition.systems; mf=PGIxYXVr
	bDV1Z21qeGVjdjRvNDZ5Z2Q2enprNWxuY2dpdDZ6cmxxNHQyY2d4YXZseTQ1dHFAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5v
	cmc+; s=cf-bounce:rsa-sha256:Kec6U1WEG1VoIeS/9f7VHNPgsb9l4CsuLTMkfPuRfWjX
	chjiwxtCW5wBqqXhERbMkDnSQ2CMQl+FJbgdkgq8G9GUIXwX3HRCaIDDaGvKan11iG/q9e/+
	O65Ii4Z2f4+GM4HPPktewtJ+/rbi0ot9I+KVP7ynx4Xpdzusr8MPkIgh8mSkUSag2O9uZFps
	H13e2YnzH5sMinVdVw9Ah1EwC4A9M5lwdUqTD2JN63dv/5+DbQqao2CtEd6Hvts5WoUg4yX8
	59NElINMYXlPJcAefo/RQSstJc90BSHvI8/8JB+YQ9mR+S6yH/4bY9VkMKRDN4rmhHL6/3+n
	9YH22poRXA==;
Message-Instance: m=1; h=sha256:ItR+MM0iep5gMghnE1O8eSM462HJU8S+cn9Q7/tn
	RIc=:eMI6+Aq8zL9lfP0K3fJybQPmp0j6RgvX0h/3jXGo36g=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798105856; x=1798710656; bh=
	8B0cmy3pnscissXBOrTLEToJY6bxoQyJDfgZnAnIvBA=; b=CfF981duS/+KK5RnMV4BLiNJY13
	sTsd4tBsgrCz4s3ev4gI0O7kSdJoM3+6e3rsKiMkR7bsb7OBipCMVPfHPtdFm4dcqeWlZ1QHPsM
	fFPC0n+oGNejPbRvJ2kGoyd01w0FQEGQQk+nF8Xrb/RbLzxayMQuGl1QqaFeF+HP4lydmB6Q6jc
	emxB8IK8epQjXQdnaURIKynRfiWSRn9lCLitD/XppHHIJkczkpM2q+o3ROklQQ1UodhEe+8yUCV
	NokanxTIHAIbegJZeTessB9s0JigA6WaJq42ZPfAVmcg7j6nJaDWz8ulKQZuEOxptFsGnynwZQv
	ZyAL2PQEu0/+geA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798105856; x=1798710656; bh=
	8B0cmy3pnscissXBOrTLEToJY6bxoQyJDfgZnAnIvBA=; b=bpBkv1eq/NvtMAx4EEXLMVo1aPD
	G7+mOaWdKthhk2vCPcV0PtbtO0BCq3NsrINOCC0Ud6zopBHZduCuqfwDFPY6kuV/sIGk0+ZfWza
	jfEzYWzmTd2wiwcTIoJ4+19wPxjIU0jSai0PhS93NLNFbYhmVsiSGNI8ZQXB9bqGENK//vb94oW
	xTqMOPgmqxQQ8o59WgXn7AGP5a07qi311FTff1JIwJbGvOMF49G0oyvAioE6b72IITTsGEOapoI
	reWRk3DI6noUl/V/zs6rGhVoULx+v/uEXYs+BlOKDGBHmWxYdK8HPH3CM//Mvd/FB8BRjfcJvyP
	W9dH6E0FKihgqUg==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <zSxzljnPcVdnzkWJ7ZAitNKafG8h0vTa0Cro@exposition.systems>
Date: Thu, 24 Dec 2026 09:50:49 +0000
Subject: [PATCH 2/3] md/raid5-ppl: don't start the array if the old PPLs
 can't be cleared
To: song@kernel.org, yukuai@fygo.io
Cc: magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W@exposition.systems>
References: <PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W@exposition.systems>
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

ppl_write_empty_header() zeroes the log so that old PPLs can't be
mistaken for new ones, but it ignores errors from
blkdev_issue_zeroout().

Generation numbers restart with the array. If old headers are left behind
the first one, the next recovery can take an old PPL for the newest and
apply its partial parity to a stripe that has been written since. The
parity is then wrong, the array is marked clean, and a disk failure loses
an acknowledged write.

Handle the error like a failed write of the empty header.

Fixes: 675dc2ccc27c ("raid5-ppl: Recovery support for multiple partial pari=
ty logs")
Signed-off-by: Scott Moeller <disclosure@exposition.systems>
---
Reproduced on md-7.5 in QEMU with injected errors: dm-flakey fails writes
to the log, except its first 4K, while a dirty array is started. After
one more write and a reset, recovery used an old PPL, a check found a
parity mismatch, and the write was lost once a data disk was failed. With
this patch the array does not start while the errors last. Once they are
gone, it starts and resyncs.

Prepared with help from an LLM.

 drivers/md/raid5-ppl.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
index c9bd1e1c9..9dc3e5ee8 100644
--- a/drivers/md/raid5-ppl.c
+++ b/drivers/md/raid5-ppl.c
@@ -1040,8 +1040,12 @@ static int ppl_write_empty_header(struct ppl_log *lo=
g)
=20
 	pplhdr =3D page_address(page);
 	/* zero out PPL space to avoid collision with old PPLs */
-	blkdev_issue_zeroout(rdev->bdev, rdev->ppl.sector,
-			    log->rdev->ppl.size, GFP_NOIO, 0);
+	ret =3D blkdev_issue_zeroout(rdev->bdev, rdev->ppl.sector,
+				   log->rdev->ppl.size, GFP_NOIO, 0);
+	if (ret) {
+		md_error(rdev->mddev, rdev);
+		goto out;
+	}
 	memset(pplhdr->reserved, 0xff, PPL_HDR_RESERVED);
 	pplhdr->signature =3D cpu_to_le32(log->ppl_conf->signature);
 	pplhdr->checksum =3D cpu_to_le32(~crc32c(~0, pplhdr, PAGE_SIZE));
@@ -1053,6 +1057,7 @@ static int ppl_write_empty_header(struct ppl_log *log)
 		ret =3D -EIO;
 	}
=20
+out:
 	__free_page(page);
 	return ret;
 }

