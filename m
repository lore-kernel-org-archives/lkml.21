Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105858;
	b=bFRhKmSepg+jukp2VLNNf4RnjM5TLB7CsTsNI9692H+T9waekE3f2ky3/bVyDDObgbXC
	 9a2LLSQkcSc2ws9sHId3Jx7x9nOmFNJbfMwP03uJ9dnf7tjCLDfsHwm56B8MpkAo2hQk7
	 tvrTOawd46XWJHtoCUkRbTbpmPFxKFxlKvNOsCQUhvzDOwS6+MoHlQeiXxLLjDIQ69gMI
	 915ldY5U+8CQ78NAmER7NOQSJHo6zeNkMQMCaraJ5Wl0GKygKVfZ6ywWgETMj7WLVWjq7
	 amZuPTdptKVpOsSIZdpg9U8jgPNKWDlGOgEKanZf7LwIN5LJWPx0LXuXeUcvZk0zeJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105858;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lMhS0fNjKmx+ZeLGQXyGPfFafWL28hNOY1LamehMrtU=;
	b=Vu8VC7Y//FdlTP0XO6mGnlup7oOLYy19sSD2dX20KWJ6RoEGsWwodR95FdnkxK+LcgyH
	 9gFiYKdqWbXv+DtETYmSwBW0+R365wLGsF1xJGoTz+8urQjLsRsrtxYDQdYC/j3bTIyoh
	 NxGxDyCOX8ura9gcQMXmOeomNDck6rCvz+uuD1X/tHgEhFhH08dbkBYDK/cPB+FcqNlPC
	 W8EZAsCCZZhwelWX1mgvdPA4ThwOKBPL3N3AREZ5Vbsl+YL9zouVP2XhGieXfc+h+A+km
	 wkTne/6o1P2lEutZT84RozQAexvhQARd7xj/398zNsnCyAbkgsXRYVRThv2Ey0esxtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=Q8cPKWT5;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=iMA9DhI2;
	arc=none smtp.remote-ip=104.30.16.91
Received: from bg-jb.cloudflare-smtp.net (bg-jb.cloudflare-smtp.net [104.30.16.91])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7100606A33A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:50:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7100606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=Q8cPKWT5;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=iMA9DhI2
DKIM2-Signature: i=1; m=1; t=1798105856; d=exposition.systems; mf=PGIxYXVr
	bHVvb2Y3NzV2cGJ3cGJ4YXdzZmpidHBjc3l1NzRibXFidzZ3NW1wZWNqaW14ZnFAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5v
	cmc+; s=cf-bounce:rsa-sha256:YGCjBcQ/hbXQe+FflUDrcwDaO9V7VwJHBpWs9xeojI8l
	rt+VvYhbCldvsRsE/sTUkOyR4dF8DuU1e/pR/2OiEeNff2EhkU7/eocuDkcM/ZIJi/kkGBgZ
	fj03jLmpJx356p2srSg/ozFsnGdICYaYMF4Gt7vV18iEGtWqr7wqOdaOlBh93xtKlIs0inGx
	H2+pKvnFcZCkRkTBFDWCtnRt0tSge2BcaRSpbfKCuQINV4gLkQD8xoCsyytkaDqepi+Sywc/
	OplUNh917fWJPIoiuEGO0nKixQP/aKmJmLeMEPX/GQ6BbQNBglsHu87iXRYbQMP3qSdo1qom
	k0iyn5StdQ==;
Message-Instance: m=1; h=sha256:mMzcp9OoLeRI8J6dL5N1w6cvhAbWC5Juyhb1GW5Y
	Y/A=:QHnZzG2QrCaDt8UvExSDeVBxsJ1tFHY7kncJ6Jt0psM=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798105856; x=1798710656; bh=
	lMhS0fNjKmx+ZeLGQXyGPfFafWL28hNOY1LamehMrtU=; b=Q8cPKWT5Hy0FVbPRKjv0sUgaQrM
	YLABk8/ouxBCLDQ3M+GIODPCqQRCN1yJUgzYaIGIeCuCpiK7ivf5eYh9HLob+wCkiDYWUpkmAWT
	aSU8IkYmA8yIr+92wCx4VIwtAPU0vni9ciBTmAhZJJZYrHUteCnoNDFFwkJ16jQklnQwCZiH5BA
	kNOi2DSwSfyUb02E2eDa+wRhEmPdbczzYpIgQb6AA70rzVxn0ng6lTXWdEjzLKAizMK7vQKFhmv
	obTMc1Fdq1LdyFLaQbx29ZK2Zy3D94Yel4Dd4EGM33aCxdvMQCNZHQUB3OfwyceO5c4JxJ2PiCO
	BZG2tFSM6H3uwvA==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798105856; x=1798710656; bh=
	lMhS0fNjKmx+ZeLGQXyGPfFafWL28hNOY1LamehMrtU=; b=iMA9DhI2Bwrh4Nm9tkvAkWUFJAK
	aAggFFLWpAiZFgbxuEiXv8//QfzhFSVDUxjE5Xq3nGG0FEzqy4yVHJfPhoskv1HEjqK9fqcE+in
	5ZD/H+vtWbtX6KLhIJ8hzkMimN0S5TrSLWhTHHJzx/co17rIz/OQwzEfNa+VH/DeJgeEH2HsDol
	v3QX5GdnG+aPssDnVuBxpCwgFOMixGaGJftM5vNzCuQe73CZme3732VT4t7ocEjRORHHXXg+Nbo
	l36I19clYzN2b+sdJxW3qYRr7F/kEgJBgEzm/2jZ26DMzbMeuLLfRjaFF6QJeAkkT0xq1E/iGsx
	wsZhlQyYPTLlcfg==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <QvQPEQoQrHhQqnvYDtqlWwxPVWyVZ3a037iT@exposition.systems>
Date: Thu, 24 Dec 2026 09:50:47 +0000
Subject: [PATCH 1/3] md/raid5-ppl: fix recovery when the newest PPL ends the
 log
To: song@kernel.org, yukuai@fygo.io
Cc: magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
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

ppl_load_distributed() stops at the first header that is invalid or older
than the previous one, and then restores pplhdr_offset to the newest
valid header.

If the newest PPL is the last one that fits in the log, the loop ends
through its while condition instead, and pplhdr_offset already points
past that PPL. ppl_recover() then reads the partial parity from the wrong
place, the checksum does not match and the entry is skipped.

If a data disk is also missing, its data is then reconstructed from stale
parity, and reads return wrong data for blocks that were not being
written at the time of the crash.

Restore the offset in this case too.

Fixes: 675dc2ccc27c ("raid5-ppl: Recovery support for multiple partial pari=
ty logs")
Cc: stable@vger.kernel.org
Signed-off-by: Scott Moeller <disclosure@exposition.systems>
---
Reproduced on md-7.5 in QEMU: a 3-disk array with the default 1 MiB PPL,
filled so that the last PPL ends the log. The parity write of the last
stripe is dropped with dm-flakey before a reset, and the array is then
started without one data disk. Without this patch, a block on the missing
disk reads back wrong. With it, the entry is recovered and the block is
correct.

Prepared with help from an LLM.

 drivers/md/raid5-ppl.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
index 2e459d4c6..c9bd1e1c9 100644
--- a/drivers/md/raid5-ppl.c
+++ b/drivers/md/raid5-ppl.c
@@ -1146,6 +1146,9 @@ static int ppl_load_distributed(struct ppl_log *log)
 		pplhdr_offset +=3D PPL_HEADER_SIZE >> 9;
 	}
=20
+	if (pplhdr && pplhdr =3D=3D prev_pplhdr)
+		pplhdr_offset =3D prev_pplhdr_offset;
+
 	/* no valid ppl found */
 	if (!pplhdr)
 		ppl_conf->mismatch_count++;

