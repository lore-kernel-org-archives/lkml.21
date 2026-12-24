Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.101
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798105857;
	b=h1zki4Q0ROAm5vXvK+NCuRifkofmCRsOnwP+bs652T6m3ogkcDtwZ7E+Dc+KoDiD8NA8
	 flPJXdqbjnLOwDNWhFCe0PhDtIwbnOVAQl7Gj4j6eaPNsIa/ACUYPtfSsPzQWgjvJC0HH
	 Ir+FIHwoGZwi0pkpjCSX/6VNMsLCqIW8+GZwVI7NXt2r2aeE2xKbQEPkv8XaeRqvFGclW
	 heJIS2E32QQ1ommWwXJQF5i196HB2+fPmhG52yeePBn+5IkLXRmSiraT5R3RdH89L9reX
	 HPzqYqgkoPzdeY2Ge64ChgAB7/OabnHDcNetG1gt5ApcHSXjG1Wd2UA1OlNvQPmI/Eg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105857;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gNjI9/91+T5LBKX4sKlK1ZTBza+nEBFayACPevxnP4U=;
	b=Coh0ty+f5vQ/KV9qkiVdqpqlulWIIyk+XU47qNybflV+WtZpR3o2iNt+Mk2LRyUU+st4
	 5wLXrmgrvFiJcd8bIWm7nMsnufupRlHT1Cm8sHcIRt5Qh9iV/76qefub3RcKAJJSE2UrX
	 9EiHOKbvJwS/diqoWUxNdQpF/gr7P4g2lDP35f5V2BbtEuEbXEcqGTiRzXFvTAg3rqLxm
	 7A3pBu/fN1c0B+cyb9o0Gjy7k0/15RpqjVkSdvIdY4P2ebVfWAEs2+zOHcB0HEBbI/2ud
	 Qnl4yk0Ha/yO03WFsL7tN3DN1St3b6QSITj+A/eC9i/JQoiiTX18EcMT6Ob4I/PUFPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=AwyGcHTL;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b="UHs/396f";
	arc=none smtp.remote-ip=104.30.16.101
Received: from bg-bab.cloudflare-smtp.net (bg-bab.cloudflare-smtp.net [104.30.16.101])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9877606A321
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9877606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=AwyGcHTL;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=UHs/396f
DKIM2-Signature: i=1; m=1; t=1798105856; d=exposition.systems; mf=PGIxYXVr
	bDN6NTR0aDZ1NHoyYm5pbTNpbzR2ZXZ5MnpheXhsZm0zbnBjcWY2eTV6N3ZuNWFAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5v
	cmc+; s=cf-bounce:rsa-sha256:VuZUMc5YOiVk3xFN5j/RvrSi0Iq/+6e60zVz0nIFUzPt
	YkoRlfd5qK0ksj1M5NLW4T8a2EEVzxSFPaUxlZQTdEnH5OMztKR4waPgLidD8laCmQklkG90
	SG7iBIpEYRjvw6r+99/3yhI/PQqeEwxdMsQZnJ2A19Zf3tw47+q5DHezh2AEDwQYSleUf3xe
	9qx6+bsJE1Qw/xzEvfJw4y4wizazLMSE01a1uXDHOy9NIITb0Fmh8Ux6+zFN+aPq1XG7vNiJ
	9Xo+CKSqC5acB6dguho66nYclHM+cJUCWSUqQKoVQUY3pl8aQ5cq8btYhicU1zqkCBOdqSyN
	k4MlmnVkMA==;
Message-Instance: m=1; h=sha256:Vr7Pl9ymBm07bgfwUpDiYMG3JjMYL0mugAxe4yb0
	/Q0=:JDq3tkvlZLvY0QjnCqL9nMihGJ/lNYYJLU4ofi0yvrY=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798105856; x=1798710656; bh=
	gNjI9/91+T5LBKX4sKlK1ZTBza+nEBFayACPevxnP4U=; b=AwyGcHTLA6n+a/3qMKAGbKQRqc2
	jwkIvRD7iyPCw7NY5QQrtwtuy6oYx+Z+CoHQ6p/osgxiccXyk5b7BwDpJ4xWpL3kjAjIhya8Tbd
	tpRs/28VoMjohzZjPIusHOC4TVg8aqC3f9IHqIGkyteMDSsgruKZPeZt/F3bMowkvmCYln3/BDe
	YOHAHm8TL0Li5Bto8yVavxNus51ThcgPYTU59cNP0I/HgsuCTrUzuN/AvJMJfNrIgOEtg1aKd15
	wt6UfJVMX2+T7ILRJxDUk/14ACfTguKKH+J4ALfA+3/MKTH/Plh8OpePTuzDfXVc+RkB840c3vf
	qEXkdfPZg9RVrlQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=References:In-Reply-To:Cc:To:Subject:Date:From:Feedback-ID:from:reply-to
	:resent-date:resent-from:resent-to:resent-cc:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798105856; x=1798710656; bh=
	gNjI9/91+T5LBKX4sKlK1ZTBza+nEBFayACPevxnP4U=; b=UHs/396fWg2mwpenRIgz6ZpR9h4
	DCL5zuISocRuMjDgK80xyc0HwF0wnHTj6sCE52vI+Ue/kPSPcaJmxVECGsuBfUB0H2xPpRdo7cW
	NGVSSl8wqklZdtbVigNgYIPF+Wh8hywNfhti6jAlR3PUxjmMidtFzVvLvKD1cIETcvd9ZMxV/2S
	HaTPE+zSte5Z6SL1eiAB2YgleGqEWOSL230GWkUJPBtraCw1Mwl3+Apc8hFTA5Nc/koWfGY6zL7
	2r6/u8WPBjn6GnsMRCgZRJ3ptvznrC31/E41Tk/2gJ0rKz1zFR7CWWVI/4BUN/HOIMs29dXzDyn
	bFsOZGgazLTBI2g==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <1qwEloS3Rx5wjpZcMUa4EVw8u0vcrlzyf34p@exposition.systems>
Date: Thu, 24 Dec 2026 09:50:52 +0000
Subject: [PATCH 3/3] md/raid5-ppl: check entries_count when loading a PPL
 header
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

entries_count is read from disk and used as a loop limit without a check.
A header with a valid checksum and a count above PPL_HDR_MAX_ENTRIES
makes ppl_load_distributed() read past the header page. KASAN reports
an invalid read, followed by an oops.

md never writes such a header, so this needs crafted metadata.

Treat it like a header with a bad checksum.

Fixes: 4536bf9ba2d0 ("raid5-ppl: load and recover the log")
Signed-off-by: Scott Moeller <disclosure@exposition.systems>
---
Tested on md-7.5 in QEMU with KASAN and an edited header. With this patch
the header is ignored and the array starts and resyncs.

Prepared with help from an LLM.

 drivers/md/raid5-ppl.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/md/raid5-ppl.c b/drivers/md/raid5-ppl.c
index 9dc3e5ee8..4638141a5 100644
--- a/drivers/md/raid5-ppl.c
+++ b/drivers/md/raid5-ppl.c
@@ -1131,6 +1131,15 @@ static int ppl_load_distributed(struct ppl_log *log)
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
 		if (prev_pplhdr && le64_to_cpu(prev_pplhdr->generation) >
 		    le64_to_cpu(pplhdr->generation)) {
 			/* previous was newest */

