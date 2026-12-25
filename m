Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.30.16.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798196581;
	b=XOK8nQ+TANSXETWcSEUXOEMmSQUGCvEsTCOWIAfTGlL7pJJ4zr4bkpQ1DUpjF/oT+JhV
	 MWyAfmDKbHHqj/bm1jSUosCt6oqgwpasLpYJ6C857M26o1leYhuKP2FybBLnpbUZetT0C
	 5dJpjjRL9hrf6YUarZwuH8rnSSUtI5ESaq4m8UxTKxONTbRK+2PWHYvj7TIzbQ4yDOKXg
	 BOArAdnklEC9Xf8vt8WKklPLC29lQoF/4yKY4c10cWzzdvboQSWq3IKQsLbLEyOxtYAQT
	 qiMozpwJAAl231YjPMJhCLpj7s3vfNmFLSITguFygo/ep0AwCDrN5AKrpxheKG83Asg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196581;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 DKIM-Signature:Feedback-ID:From:Message-ID:Date:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=gDYtCoR6jP4e3Q0+aBnzBI3IYeYvcBBlhovqQUAlymQ=;
	b=aCX6ujZp2xxZE4kbFiAdCoMetVmTl7vcv3Euiixse7WFNxfrWrNAt3e8ow5yPT8lv7bD
	 uKhdNlhyL9DV2TVnCFxUewgphZTH7vMdwnHcpaocRiSi1PnvMlu+8TxaiDPhK7mFyn2Gx
	 hSMVSOxDtbTy4Q04Z9od2cMIcQWrN4JE9aN5cLhzsruR7aIUunccpA1EoxnCYjYgMMm1O
	 4fVETiLU9kXDbgeOUtPmZY5k7uIEdjsAMRdBKHg3/MvkADyAK/4c+nSkxQTd4F7gI1c5/
	 05mjfEBEVI74RsA32ceUaEV3xylX9ZhES1IiDaOU6FOIw7V6fJOpydZ5FHQhRvRCqpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=exposition.systems;
	spf=pass smtp.mailfrom=cf-bounce.exposition.systems;
	dkim=pass header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=A3xUWPb4;
	dkim=pass header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=F4AWxsui;
	arc=none smtp.remote-ip=104.30.16.84
Received: from bg-ie.cloudflare-smtp.net (bg-ie.cloudflare-smtp.net [104.30.16.84])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17494606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:02:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17494606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=exposition.systems
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cf-bounce.exposition.systems
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=exposition.systems header.i=@exposition.systems header.a=rsa-sha256 header.s=cf-bounce header.b=A3xUWPb4;
	dkim=pass (2048-bit key) header.d=cloudflare-smtp.net header.i=@cloudflare-smtp.net header.a=rsa-sha256 header.s=cf2024-1 header.b=F4AWxsui
DKIM2-Signature: i=1; m=1; t=1798196580; d=exposition.systems; mf=PGIxYXVr
	bW1tbnhqY3pjNWRsa2FoYWZ5N3F1bGxjN2xxdW9zemY0bjQzZDd2ajJsbnFueGFAY2YtYm91
	bmNlLmV4cG9zaXRpb24uc3lzdGVtcz4=; rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5v
	cmc+; s=cf-bounce:rsa-sha256:WVX4qEzn0JN+J7I9X8Pr8Vw1FAWocC8XvBZ7/Olnx4j6
	fv04Gr5hJ6nE9iPqJh51ff87lIImLZlLVcyddnvdt/lRcnNGuW1kPq4frYU+nmhcb4r8IwkU
	T65L/7zXik8ZsmL5MXmteg093LM8t+N6TE6L7U6hyaF9uUn2jtz1HcRBPoljpHz/n4qyhcuB
	9udQZeDpwxbiDPDpfJX0SZWjEqjbLotHyoaBYOAzubYAKKmMnODqi9z2TJt9jB0rJYf1U9u1
	rqeBFdwb4zt9/CbI+PsZjLF1peiN92aRJRvqBSm6wI1XbLHja3bKjfPA1N7UW/BWJxDjHvYh
	9S1CxXc/OQ==;
Message-Instance: m=1; h=sha256:PEib6ikTSqLLIrmXrlh/k3sP/CXo8sNOKfVNuxR4
	Z9E=:RlbnHvFw0vMbU4zvVcEoFgrVXUUq5FqIdkWaxF+0iF4=;
DKIM-Signature: v=1; a=rsa-sha256; s=cf-bounce; d=exposition.systems; c=relaxed/relaxed;
	h=Cc:To:Subject:Date:From:Feedback-ID:from:reply-to:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798196580; x=1798801380; bh=
	gDYtCoR6jP4e3Q0+aBnzBI3IYeYvcBBlhovqQUAlymQ=; b=A3xUWPb44KOPmF1RPyPXB6DqAaO
	JtVSTyzySMxQ3SNkEf0Bq4zYeIOqksLaFV4ra9tdhtR2KUNJeyCSheTStKN4ZHTqi8SnF4SKVZD
	2are+wjInQcO8avQWCPzHbyYZx6BAPQJGq90oMFmJ1jqw/xhpnZAt4vP19nYAmMC6uw5TDZaLyC
	ILL7+dat24i5UIpXc2Hfp4XUvoDVWdG+fkYUFDo6XJeBGV0zeXKJ4iIWVtwq9dRrH6PHMWeqC0x
	qHeA4UREfPqNAxo5B6SxA4JI1OgC37JF3V/KTFyYN2ZyP/EAGJ8FLr2v07qR0153z49VjWxskDT
	1OzKRIKWtc8ZVUQ==;
DKIM-Signature: v=1; a=rsa-sha256; s=cf2024-1; d=cloudflare-smtp.net; c=relaxed/relaxed;
	h=Cc:To:Subject:Date:From:Feedback-ID:from:reply-to:resent-date
	:resent-from:resent-to:resent-cc:in-reply-to:references:list-id:list-help
	:list-unsubscribe:list-unsubscribe-post:list-subscribe:list-post
	:list-owner:list-archive:otp-token:otp-token; t=1798196580; x=1798801380; bh=
	gDYtCoR6jP4e3Q0+aBnzBI3IYeYvcBBlhovqQUAlymQ=; b=F4AWxsuiyLA038g4ognYzyc8a2t
	es8OsUgZNNM8T0AowSw/hCAt3YoGyY3UFRuxUyx1zhZMi4p8Qod9JDJmcLen5h1mcV0rY9omPah
	Potb0WHKv49O75J6rKRlxxcwjfBkE0TVTeqW1yRu38KWB+LUgKNTE0lRzmD4hZtq4nBmFeBt5Rm
	sGSj4XD5Sk7du5apmOlqc0dYFovRnZCHzmgLJ8B+lPQLSpXilYwfQ2E6tvGVmAgvf6lv0rvLGeV
	Y5yqkza93bPrvwg9wcrpTJ9VLypo1ClVkCp9lz3p6ybVEE9IgPE70lTJBkCaBQqO6bPLiRpc2I6
	oXWlfx3jCAY2f7A==;
Feedback-ID: exposition.systems:5:5:Cloudflare
From: "Scott Moeller" <disclosure@exposition.systems>
Message-ID: <AjjwrVDW3Sfj49PDiv1mHsCSsYidu1rIwwJO@exposition.systems>
Date: Fri, 25 Dec 2026 11:02:50 +0000
Subject: [PATCH v2 0/2] md/raid5-ppl: recovery fixes
To: song@kernel.org, yukuai@fygo.io
Cc: magiclinan@didiglobal.com, nixiao@fygo.io, linux-raid@vger.kernel.org, linux-kernel@vger.kernel.org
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

Two fixes for loading the raid5 partial parity log when an array is
started.

Patch 1 is the important one: after a crash, the newest PPL can be missed.
A degraded array can then return wrong data, or the array can be marked
clean with wrong parity.

Patch 2 is a missing bounds check that needs crafted metadata.

Changes since v1:
- Patch 1: also check the last header in the log. Please don't use the
  v1 patch: it could replay an older PPL and skip a resync that is
  needed.
- Dropped "don't start the array if the old PPLs can't be cleared". It
  stopped arrays with read-only disks from starting, and it only helped
  after a failed write.
- Patch 2 (was 3): check before the signature is used, for external
  metadata.

All three problems in v1 were found by Sashiko, and I reproduced them.

v1: https://lore.kernel.org/linux-raid/PVGPbcZciVcvvw7C07TG8NvsEab6emF1M37W=
@exposition.systems/

Both patches were tested before and after on md-7.5 and on mainline
19ccdec18fd3, on arm64 in QEMU with KASAN and lockdep. I have not tested
real disks, IMSM metadata or the mdadm test suite.

The bugs were found by AI sub-agents (Helium at xhigh effort, in the
Antigravity harness), running the raid5 and PPL code in userspace. The
bug in patch 1 was found there with the Stateright-TL model checker [1].
That model did not cover the last header in the log; it does now, and it
fails with v1 and passes with v2. Claude Opus 5.6 (medium effort, in
Claude Code) helped prepare the patches, ran the kernel tests and drafted
these emails. Reproducers are available to the maintainers on request.

[1] https://github.com/ANRGUSC/stateright-tl

  md/raid5-ppl: fix recovery when the newest PPL is at the end of the log
  md/raid5-ppl: check entries_count when loading a PPL header

 drivers/md/raid5-ppl.c | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

base-commit: e6a5c9f5756f762a884d847f8a38ca8dd7ed7ab4

