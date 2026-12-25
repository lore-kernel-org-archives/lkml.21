Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196584;
	b=fY2K85vtFCMoRvpVxF+lEjQnaLUxrMQqO7BeI8YTIh7V9yA2ESR0TAIWz+2oUI3JHc27
	 Zh+03ythP4zV/rvYPk7YDkZBeMKJ/mRDsZqmXkTTjZbeX1JU/nv0hqJmPY8/Jr29rXs+V
	 tLpXH9yI+NFP6i/pJxFnNSG3tqvqLCprOV9+hVUde7hsEgamJzxU7gF3Jbp2X9lz2rohE
	 l4ZI/FTsxWISyUShVpss9Miovv0Gz6p74ReNom9suSdEdji9/5+nEz3fAP6tJQgw2EVzo
	 SWh/DsYLrmRW+8YbKoRJv5osrdqfxr4fan5d/ti79HaJ5FBxYMc0fP22m+89ixarcQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196584;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=bTsPvJ7Bt1yp6bAEeO570tGEgCh+uuIGmuMoT/2UNik=;
	b=fsA6XIspch2n29dJ6G7Np5FfhoFNQCUqCNEua168lnXADtv87MwCBro+D9JFDAGyhD6n
	 bc8TED5ZPrihJOe7aUroCDIEMuNxLYVM8hGPjywz7SHdfdS1z5hI7X6VRvHcwDXxY2OAx
	 uKMmD8A1fIYVo+kLfq3BcrQs2fHGrXJ2pV81tPrkMCl1HIvMxKlse1aQlAjTzuCGyd85K
	 7pC84xpXR9zQ1A8WwSVvv2eQkybU8Dkacc/uaHVrhCxWW6d/yZwFCj6+tVbLyb/0D7DBA
	 mnCc/TkQOR3SGUh0BdA5tuKLgkQV0e8qDkXdNg8op+6zPdSiKUdbO/jGbPevhLFGENQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=IIGwWj4s;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=fdhN5v6z;
	arc=none smtp.remote-ip=104.30.16.84
Received: from bg-ie.cloudflare-smtp.net (bg-ie.cloudflare-smtp.net [104.30.16.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A23D606A327
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:03:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A23D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=IIGwWj4s;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=fdhN5v6z
DKIM2-Signature: i=1; m=1; t=1798196583; d=exposition.systems; mf=PGIxYXVr
	bWdkemx6ZHBwZjVwNWx6NmI3NHNqZGQ2bW11dTYydGZrbTR2Zmd4aWF6M2NpbmFAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5v
	cmc+; s=cf-bounce:rsa-sha256:d0CF5ZOGrvb4Wnt+EyKewPUb+BzVi86AAUE5e6n0fPc3
	MLMoFhUSXWCmDy5k4d12FNZS561FgDmx0rcL5vWJF+E1TMbHkQEo/qoPrlyee+FmbARroZWM
	+pulW8cRkLp4mla80A3Gmh4DyRjkJo4uM6+f+LwhmLyy5sulCvAepk11h75Ck8FgMaF4A+Oo
	MZ2MpjRGPEOCK4OGnOfNMABKoPYVfcxJYEYdwKVN1uZatmvAyh9gjmaDFY11k+UOPhn45PSi
	MjE7RyOrKdRCFes1NidLIrFkCdmg7WhTeOlHHmUnwVUzKsb/EvS1g/kG/hx+RZrCLgB3ANzl
	MYCPndZuuQ==;
Message-Instance: m=1; h=sha256:lb29guK58xKxmChVos+u45UpPIOfDq75FG1H3OTO
	6IM=:AoAyLf19bEshKAsSizj6l13xeAB58vBgTaWwgMlxtQs=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798196583; x=1798801383; bh=
	bTsPvJ7Bt1yp6bAEeO570tGEgCh+uuIGmuMoT/2UNik=; b=IIGwWj4sR3U5RhgtKDDBU0ba4uM
	Xe3Km2uD070myX+INxKyN49semYjKLiYPG38rwqanBj0wKhpwi7wKfnRdaE9cNShTW68e845TR6
	2/BIU4gZ01aomRI2T+WDkMakTB42ha/hIwaDFNySOoeiV1FFIufcYJ4PtFG7NCFqED/VerTVVJm
	PzMuV50Auvg+KVpFKEN/1iaWHm9eH7rgntjdnC9jvWXzuP8+qwaZ/243Ndl1MdYN1wPfkNObc7G
	R95Aw9B077UMlNeEbftlf5SEWiIrrI12c1a9xOFXPP/GSdXIMCxWINtk4eIJEwrvPoXqEVv05/X
	pfUcznibVyXCL0w==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798196583; x=1798801383; bh=
	bTsPvJ7Bt1yp6bAEeO570tGEgCh+uuIGmuMoT/2UNik=; b=fdhN5v6zHxDgMdQRzm5flkVbTJq
	mfe8+YT/hVsFsS4Uk2uB2HgSRdsa6CRuo6Bpce7Stk/v/17a7SX7KI4Ig+47/MYLKTwtYbMtKrV
	62m48IPF0dR61si7LmQFNN4I2zBt70zd3FFnM4F8m5FTk2Xw7S7E+DHwGxYvXeZs6MlYzqSj2mH
	yFAT4qCFDctICPjc7YbpqMOWZSwetwFI4OmQNercL5tGsHbPiuBl5zaemrINtl9//o/T1/MCVYm
	pElOQBiB3sEti/y6AgDkaA01BevQsfDkiLcJtWjTNUPe968FP6DdzJqP51XwikAI+PWEWIAfU3X
	0g5WeZlIsJgkrCw==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <rs66bZZiSnI8eDphDKIYiPFFG1SRNmDaKx7F@exposition.systems>
Date: Fri, 25 Dec 2026 11:02:53 +0000
Subject: [PATCH v2 1/2] md/raid5-ppl: fix recovery when the newest PPL is at
 the end of the log
To: song@kernel.org, yukuai@fygo.io
Cc: magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
In-Reply-To: <AjjwrVDW3Sfj49PDiv1mHsCSsYidu1rIwwJO@exposition.systems>
References: <AjjwrVDW3Sfj49PDiv1mHsCSsYidu1rIwwJO@exposition.systems>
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

ppl_load_distributed() gets the end of the log wrong in two ways.

If the newest PPL is the last one that fits, the loop ends through its
while condition and pplhdr_offset already points past that PPL.
ppl_recover() then reads the partial parity from the wrong place, the
checksum does not match and the entry is skipped. If a data disk is also
missing, its data is then reconstructed from stale parity, and reads
return wrong data for blocks that were not being written at the time of
the crash.

The loop also never reads a header in the last 4 KiB of the log. The PPL
of a full stripe write has no partial parity, so it fits there. It is
missed and the PPL before it is taken as the newest. If that is also a
full stripe PPL, the array is marked clean although the parity of the
newest stripe is stale. If not, its partial parity is read from the wrong
place, which normally ends in a resync. Fixing only the offset would lose
that resync, so both need to be fixed together.

Restore the offset after the loop and check the last header as well.

Fixes: 675dc2ccc27c ("raid5-ppl: Recovery support for multiple partial pari=
ty logs")
Cc: stable@vger.kernel.org
Signed-off-by: Scott Moeller <disclosure@exposition.systems>
---
Changes since v1:
- Also check the last header in the log. With v1, a full stripe PPL there
  was missed and the older PPL before it was replayed (Sashiko).

Tested on md-7.5 in QEMU with a 3-disk array and the default 1 MiB PPL,
filled up to its end. The last parity write is dropped with dm-flakey
before a reset.
- Newest PPL has partial parity, array started without one data disk: a
  block on the missing disk reads back wrong before, correct after.
- Last two PPLs are full stripe ones: no resync and mismatch_cnt 8
  before, recovered after.
- Only the last PPL is a full stripe one: resync before, no resync and
  mismatch_cnt 8 with v1, recovered with v2.

Prepared with help from an LLM.

 drivers/md/raid5-ppl.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
index 2e459d4c6..83ebabd88 100644
--- a/drivers/md/raid5-ppl.c
+++ b/drivers/md/raid5-ppl.c
@@ -1082,7 +1082,7 @@ static int ppl_load_distributed(struct ppl_log *log)
 	}
=20
 	/* searching ppl area for latest ppl */
-	while (pplhdr_offset < rdev->ppl.size - (PPL_HEADER_SIZE >> 9)) {
+	while (pplhdr_offset <=3D rdev->ppl.size - (PPL_HEADER_SIZE >> 9)) {
 		if (!sync_page_io(rdev,
 				  rdev->ppl.sector - rdev->data_offset +
 				  pplhdr_offset, PAGE_SIZE, page, REQ_OP_READ,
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

