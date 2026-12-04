Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796425652;
	b=lqa7FNHbiY1zScpVqh4LZvmgh1ki5QjUr0qvLVkAtrJ7M70AdpAF+fMzC96JLPE90n15
	 FtKNEQBUKSdNVp7xWQYdShvncKqvH5piGCKN36S92ITfGvZ0sTCM6hW2wkrRtL7skoTFO
	 PWIhWjp4GxE89+s+4GnmWYy3d5EYPA0TYt18WdgPMPav+KMIt8RcH/Ttz8UqBHMp9ZKd6
	 oBfazWp2z3NQc6geD+KFQVsEKKKU+3vHRfeK5Z0cXTiuhCIu1Sh8WZvyn21VmmTooCpNa
	 CvVwTwDhWc/XCjQ46NZUCKAps7SjehwPn72o1chgKFF2iicSjzg9Vu/6Ww2tdmgZh9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796425652;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:To:Cc:X-Mailer;
	bh=z6i4PJwFvom3O4u0ouWefSH/Xv/YyT3FNAaMVzzQ87w=;
	b=ZrrBu2zhR2bzzBSJ2TgK930sMcQkPc8He1Biq94ZCwJK3KfZTowvtf/KmcqjPp03mI67
	 S7imGbsw0dWHgGbLBNItC1IretgWEvNm2OycqX7gw0GZ0we7vAd/IW7oJKR45F6pFheUR
	 +Hgxv9oUWkQ6HGLux5i5YdNqqyaxh3+q0Dzfv+1xl3OSG6jqrrjMxXfVny/41Kz+XWE0M
	 Bzj8Xii6WpaBVpffjtTTfVGob9DBWnjpSjChjFqF5hl7XDRKfRwAe9hmwYc52Uk4osE59
	 A77dMltAQSdtApo/UtAs3NduYOGldgnKzy703javnLTvJn/Dc6Hq7TlGL1E0KsidHFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=OQp496TH;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IPsHuA1E;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AB3D606A691
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 23:07:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB3D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=OQp496TH;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=IPsHuA1E
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 23F0E7A0079
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:07:30 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Fri, 04 Dec 2026 18:07:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1796425649; x=1796512049; bh=z6
	i4PJwFvom3O4u0ouWefSH/Xv/YyT3FNAaMVzzQ87w=; b=OQp496TH2ODBODNg4z
	/5RZ9FntX6J8cWlLVgrGEZgYPr63RRS/u/zKx299+QWl/+oSRhb+mUHas2RoZNPC
	KMg3r8gvtSbzUCaCFgBNCmiLDA0x74sjGz+rXjOV4g2eryfWsng3grBoXl8FTCYH
	278RpjWjZ/+3pFEWVD0DX3OlcZRI2lVu2hlvB2jmF09Ba1hDlEURS1QBRWvy0d/n
	l/Pja98Ia7aJ/HNpeLZul9H03k1BzwbYHKBK5ZQWhRNqTJCoYZOd59lyRfYszNw5
	n9au0d6xhF36NerpQpCjirkzodc3l7gXCniQABhvmUg1xekZFSzsHKAEXGrtcrTB
	FO5g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796425649; x=1796512049; bh=z6i4PJwFvom3O4u0ouWefSH/Xv/Y
	yT3FNAaMVzzQ87w=; b=IPsHuA1ELND5zuFWXNZpdqMOpHH5DBZpecuYnojF2Sj2
	xpGMsAc62DALon70aUsTHnpc2mD7RKbPY/3FySpLOWpDb07eGNrjLLOpBVGMdwwX
	RaPX9BM78rxyOAKrzjS5HfcxQqnjREteuuI0lNYZX4QFiY0Q2EpLepGls4PUOgAB
	ukAnf7m6byPPjtOlYevE2p845jneatOy8bNKZEJxAqPK7DQDcRPMWSV2W+f702Y1
	XbzsZd0/nWadUgVdyLqIusYfC1j4l3sP0toGTIPR0fBaQSY1JRRcuWFl8Dv+pl86
	qTRVz8M+l4fZGFRIARF8Me9GRvH4sk/ewEVHBG1rDg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796425649; d=fastmail.com;
	mf=PGp1YW5sdUBmYXN0bWFpbC5jb20+;
	rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:J9FUGcwKE98KPg2WqM+rqarMMSbCQxwKfiKtIvJkmTjYE96
	14zKj/L1ccnTyGIVJYZkMoCfBVJf2RAVN1QzGyVzCYJ4rOiI6OdA5RZJdeFTntsW
	TU96hUTL9JOYt1bw3HR5QPdMUpYjhcVRyBgE4G7fTaCxl0Zbt/HViHlzKNvCKEdY
	/nQryf4dPvbjGVJTZ5emB3H2QUEWrK0f2VwA1N4VXeZoeJwqzxUgV3St+umL2+uq
	jKdupRMcvSVxOByrq4sVAJwFMxAt9Pnin0gGuzfMzFMJjPAjG8yHzwdin1kt4V2D
	irqVGpHiaXMk8WMjC+BaD8zR6tCA5FoQ3K2Eysg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:cOsBWnyHjtfG4hA6h5/tRErS21X4cnj+FbYMcS8qD4c=:sCv9mKkguRKDun0puupdeSRIDKCycx7r5aNZdEHxv6A=;
X-ME-Sender: <xms:sUcTa3cEaui3QsE-Vkb2-WmIBo63mZjYnemQpf7X9AiK1MU2t18_8w>
    <xme:sUcTa-v6ewoHskYPyc0wHy3ubmhhG_A1hCZynta-JNVOg2aywDz5r7DqxIujBWgnS
    8ZwiEM0WvCFEWPMnfE-8YT-ShC3FyEd-mmaqzNG6mWYhHoCmUGsRCUH>
X-ME-Received: <xmr:sUcTawm18im452j22r8Sgi2gmvgMPiu2XIzCIw-sW1r6z4I5Ba3UguIlIXbiJei4D35aLCZNeHIPxfr-drI>
X-ME-Proxy-Cause: dmFkZTGh9M2wTHfsGfz099XVu+RmGbTKeRMkvUmPK1z9lcnf/9vah2uMvkijV/RVYeMRkt
    6MvrHocBBcju/3hXSdrSYFVb6tgyn7katxexbB2RtNxv4GKPxjObYlnUG4uxSE/IWBoqRB
    TzXTxUPDKgaMTEx//PnMu7dXo7oqpLTQaytnDyCJDKCSAUOiC3PBYY91pj7GVbCLVzTEQC
    JFZLRZ2XtjuDnSYVJIxCt6a1JqbdXqUOWAk+VZu3FrznN2j26vlXDTxDamfU4wcySAcANC
    NodTFsc8IhoPNwxI1TYK6G7UB3WezknZuFhRipgbF+M17uM0JMV7JjbCfo2WP3UB/Q9aK2
    8oFyj+Yy0jBqK3kAOtZcOTS7VTe/u6uyG6Ry16kamwlAYwDcMurd0uBZqWpinChBAjfO0I
    nj/YZ8JDh8zJ0CW8HlCWzF6XbI6l1p4Gz9V0SwC1sa4TVH+PozkT6MtMsDFIsHLC4hUXhT
    Ks+TsNxB9+4wBp4f8rMdhG/5CtZ4CLF+928aGTL57NqROrvbltPMswUsPYmZvp/IDtrNvd
    /8aEYiMXQckLpEpCVaPRySnsf2Y1nj1YfC92/zg+19vwVgg60B+y9AQ8tj7LfDLVW9O55E
    Zu7FlH1s7oHvEMe0QEfmDWiyhvmXngYric5v0Nyd4g7jddy2II/v2gp3NaxA
X-ME-Proxy: <xmx:sUcTa4yERaEeGJhdyZehxPyza_WdlmdqIYkFtzBL9J53Ae8aXq60uw>
    <xmx:sUcTa6N_-A5JXhl75BuL0dvOOrgPzdWo4hQd7HTWgQvf4QjoS6q4Dw>
    <xmx:sUcTa8oLMJ7StbpG88Z0eWQ6il89o5O3Ia0KqMxGBjXExlrTU3UZzg>
    <xmx:sUcTa7HbB9jxGWd-_LSJv8zL-XUL7MaMLWnuivdBPzmf7wsABgBDcA>
    <xmx:sUcTa9rG2ywiPPRsuGLfRCbBdeUidBlAI1XpFRx5gqNaAK7DFtR3rwFw>
Feedback-ID: i80b64ba7:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 18:07:29 -0500 (EST)
From: Juanlu Herrero <juanlu@fastmail.com>
Subject: [PATCH v2 0/2] dma-debug: skip irrelevant buckets for partial
 syncs
Date: Fri, 04 Dec 2026 15:07:17 -0800
Message-Id: <20261204-zcrx-dma-debug-registration-v2-0-d1233d41a58e@fastmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKVHE2sC/32NwQ6CMBBEf4X07JpuIcV48j8Mh5UusImA2SJBC
 f9uxbvHN5l5s5rIKhzNOVuN8ixRxiGBO2Sm7mhoGSQkNs46j9aV8K51gdATBL49W1BuJU5KU9q
 BzZ1DbjyVoTDJ8FBuZNnt1ypxl6qjvvazGb/pz4to/3pnBAvFqSxyJo8+x0tDcepJ7sd67E21b
 dsH4DpA68kAAAA=
To: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Robin Murphy <robin.murphy@arm.com>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org, 
 Juanlu Herrero <juanlu@fastmail.com>
X-Mailer: b4 0.13.0

Skip buckets that cannot contain a partial sync. Use the full lookup for
wrapped ranges or a miss after skipping buckets. Add targeted KUnit tests.

On a ConnectX-7 host with IOMMU translation and DMA-debug enabled,
mean whole-selftest runtimes for 20 runs per kernel and pool size were:

  area pages    before      v2
       65536   3.094 s   2.223 s
      131072   3.136 s   2.372 s

These include setup and teardown; registration syscall medians were
largely unchanged. All 80 runs passed without DMA-debug errors. Thor
runs were inconclusive and reported existing SG segment-size violations.

The benchmark used iou-zcrx -s -i eth0 -q 1 -a <pages> -d, with the -a
selftest option from v1. That networking change is excluded here.

Validation: four KUnit tests with KASAN/lockdep, W=1 and checkpatch.
A/B lookup tests matched the original diagnostics across 1,789 cases.

Codex assisted with implementation, review and validation.

v1: https://lore.kernel.org/r/20261110-zcrx-dma-debug-registration-v1-0-48743ea61631@fastmail.com

Signed-off-by: Juanlu Herrero <juanlu@fastmail.com>
---
Changes in v2:
- Retry the full lookup after a miss if any buckets were skipped.
- Use the full lookup immediately for overflowing sync ranges.
- Add lookup tests for partial syncs, invalid sizes and overflowing ranges.
- Shorten the bound comment.
- Drop the networking selftest change to keep this series in DMA.

---
Juanlu Herrero (2):
      dma-debug: skip irrelevant buckets for partial syncs
      dma-debug: test bucket bounds and sync lookup

 kernel/dma/Kconfig             |  10 ++
 kernel/dma/debug.c             |  60 +++++++++--
 kernel/dma/tests/debug_kunit.c | 223 +++++++++++++++++++++++++++++++++++++++++
 3 files changed, 284 insertions(+), 9 deletions(-)
---
base-commit: 310735e3e4cc57f38c739487b5ecbda7fec57d12
change-id: 20261027-zcrx-dma-debug-registration-03221ef6a7d4

Best regards,
-- 
Juanlu Herrero

