Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196585;
	b=nNCnOE7nh73EM4UMHneTe0UKchsMqZupLJJWtNZnpCfhk9TYFz09VintzWqPhMj8xxOD
	 TPbDHYq/378LeE3+c4as1O+GV+jehLWxRNKl2Gm25baKoe4ZSuI5ssa2PhgXC5Ev7WxT+
	 Q8AQaL7wmULOe3IFd4Lj8/culXODqZrsnp8vbdN6tKlUCIAjHTSPW5NrybP39dCVbed+y
	 NtAcc7CqJ+TOCK8d9KhrKbgr2gF6kOWI06YLKbkQrovuRfRWrNXVJTDwgD30Z+0J6ciBN
	 +zIXjC51C51qY2ntE7yrjA7h3OjPkWBZ6Iglc5ik03HhwgwWfDlvw3pjoN+4ykKSbPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196585;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ypoLUISW4QdAxl2DzDbTfLWdGvJ3mEI5CU43oDdwhnw=;
	b=Ui1ytImiHKeVG1ApGmQe3aKFF22doG37s49r5BE6EOxj5LdNfyhChG46nvbnjOe48XzJ
	 jJYHUta54iXRCDTm7FU/SEDcedgLnQgIQpXMLVyzVZ3Z7aXVR5Mj1wROQq40ClE+1aZPJ
	 peDlJ9bM6NfAIvuVe9aSqeAZYPODMbw0kesuq76RJDogaNCegnzzfIuhYjRYEzqsbA/eQ
	 oxlWZmqx1ZiALDP8qPYtkl5aKfobl7CLG/JS6+MuruDeNTELM65GDqkPt/dXn7Xnwlo9C
	 yu15sLTAqkRMtHjyQANOuW+YVPTB/haj/fC3Beenl0trrIPdoRqR9BUArYF5a/Yep/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=gAku+Axo;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b="N/j6Yx5k";
	arc=none smtp.remote-ip=104.30.16.101
Received: from bg-bab.cloudflare-smtp.net (bg-bab.cloudflare-smtp.net [104.30.16.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5074606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5074606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=gAku+Axo;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=N/j6Yx5k
DKIM2-Signature: i=1; m=1; t=1798196585; d=exposition.systems; mf=PGIxYXVr
	bXRhMjRpZHpjZ2ttZ2Y3emRnaXU3M3F5b29lZXZwbjRncnoyeWI2c2h1em1nbGFAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5v
	cmc+; s=cf-bounce:rsa-sha256:R3XK5R77aI0NrMb8HBDOLbfuXEd8QZBuXvLp33IOt4af
	5cnPi9SWUapgBiYqsRdgFOQTcHYebszz0Ceb80Z15RgGdVMC2UBmNE99qgQ2s0Bn9V9Mneji
	oCwszS5Qq8IHctb1S8djs2bkx16FT0E9RQiwezh9itcPuhmQSJuYdZoTnCHc9Z+u5SkCbhZc
	4pJ3Rx9WhcsFwy4dhV42FXv3sUo1CJS/7zbTMQoGPbTgn16hQWTGa6LDLi1rNznnhVimcYgP
	Zi4pw9a8vfRl55hrXe1Gi/LbIc7j4j4W/H0Qhse++A2WULN5Rdb59npHMQamz+0T5ewoKf68
	KOCGm2zGgQ==;
Message-Instance: m=1; h=sha256:LD/wZHb5YJeElni+eEZfXAL86+3c+TXF+MEAmfeE
	cmo=:mKCoRuno7k1fVToGyRpMVUpOLnAqbXS8yJKQzxqErJs=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798196585; x=1798801385; bh=
	ypoLUISW4QdAxl2DzDbTfLWdGvJ3mEI5CU43oDdwhnw=; b=gAku+Axo/lAOxsiyu0S6Dzfk59B
	ugwbOtbOrv4r6zA4JHi77l+a1zJfMgJ5xZmQ4twd7jK5ai1CxiPXXdRTHzFFXx8ePaW96+n4HqH
	0/e4esx9JNs6v8TXazOHoRoraerOjbr0Y6zCGW3zDqvrqANXmUNKi9hm9FfEsgaTjVwMmroxseC
	gIFC7PGg7PtKu9rJV615F80xPjdUqzNkxgduH2X52nrJZpuUBOV4JtRLOE2jVxnf0ytxVLMYC7F
	LVspC2Plp1lvb0VrFBr4WNIczDx/Kv1JuQ3bYdn04WmiI9pynFpKGy6cBRACa8DeLaumWXis0U3
	N+394Um0T9Me1sQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798196585; x=1798801385; bh=
	ypoLUISW4QdAxl2DzDbTfLWdGvJ3mEI5CU43oDdwhnw=; b=N/j6Yx5kDbgokJkf7n7rcN7luvZ
	ybJw60CXcPR7F4dzzabmXonBWLEOIT5pG7RFuHoH/+fzgWWlKbLs0EyLPri43kwM1t+tyRqyUGD
	BleBM8UTRjJo9za7iGAML6V6dbnyHzYCZvtgK6naRrLzadYH1cwD1XQWSnGo8gIdkuuW2m3BLnB
	+r1Ecn6z0i9FWf1tpDqcqIVAACCGFtnhpyXlOwyqNQCDoW7t184Ofua1i5GwFLEZxjM+bBAjYZC
	EirYEVFknJZpqRUKp/M77mem3RqA3fvyCt/Jmr9+z3VgOLpbT171bqiMesK3Fp11dEgXcktHPYb
	SK8uLc7QNsUD88w==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <9OQo7Vr1knH1J7q3FjT5WnJ5MVtLBI25lz1x@exposition.systems>
Date: Fri, 25 Dec 2026 11:02:56 +0000
Subject: [PATCH v2 2/2] md/raid5-ppl: check entries_count when loading a PPL
 header
To: song@kernel.org, yukuai@fygo.io
Cc: magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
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

entries_count is read from disk and used as a loop limit without a check.
A header with a valid checksum and a count above PPL_HDR_MAX_ENTRIES
makes ppl_load_distributed() read past the header page. KASAN reports
an invalid read, followed by an oops.

md never writes such a header, so this needs crafted metadata.

Treat it like a header with a bad checksum.

Fixes: 4536bf9ba2d0 ("raid5-ppl: load and recover the log")
Signed-off-by: Scott Moeller <disclosure@exposition.systems>
---
Changes since v1:
- Was patch 3/3.
- Check before the signature is used. With external metadata, v1 kept the
  signature of the rejected header and the array did not start (Sashiko).

Tested on md-7.5 in QEMU with a crafted header on the last disk, with 1.2
metadata and with an external metadata array set up through sysfs. Both
oops before and start after. With external metadata and the bad header on
the first disk, the array still does not start, because no signature is
set for that disk. From the code, a bad checksum there does the same.

Prepared with help from an LLM.

 drivers/md/raid5-ppl.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
index 83ebabd88..c507759aa 100644
--- a/drivers/md/raid5-ppl.c
+++ b/drivers/md/raid5-ppl.c
@@ -1109,6 +1109,15 @@ static int ppl_load_distributed(struct ppl_log *log)
 			break;
 		}
=20
+		if (le32_to_cpu(pplhdr->entries_count) > PPL_HDR_MAX_ENTRIES) {
+			pr_debug("%s: invalid ppl entries_count: %u (offset: %llu)\n",
+				 __func__, le32_to_cpu(pplhdr->entries_count),
+				 (unsigned long long)pplhdr_offset);
+			pplhdr =3D prev_pplhdr;
+			pplhdr_offset =3D prev_pplhdr_offset;
+			break;
+		}
+
 		signature =3D le32_to_cpu(pplhdr->signature);
=20
 		if (mddev->external) {

