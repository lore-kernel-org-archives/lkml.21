Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796816060;
	b=cd5FEP265pLQAe8Vw+6ld+CpTzGwqya5h8n2NlV4xVbIPzYk+7w7QZDzntVf2MMiFda4
	 6B6xhAQVYco0uqtC9H4nINrVRPG3nQ/mFQ8NaWBu7I+rlkdtBgAogLDLsE3JPKom6akWz
	 IjKz4C/3fqw6R0sbfy0ZlouRBGFsepustGdgUycIER3ft5FiEtLGEa4v8X+fmgwFXEfkR
	 OLwt66eqHYph+CXQOVFcsyp9kDGStlSE07bYvKj+TkkwxoGgNRAT4tcXgIeLQwjlLFjU4
	 BTBzdyJ2WF24+MuUMEj//Rpg4Q8kTDdeUwYUZGKKqsGmatJBdWaxi7f2YlRKeuDfJ8w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796816060;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=xxt5h+LI4nlrktON/Hm6x5E0OfYUVoj6oIOhr1po0w4=;
	b=YCO+5EKtoLmRrfzFSb6LJ8Q8HlXVi4LMKBbFhdb7jTJlOjXfvCQEiyhmSK83al/5Z/kv
	 gX5e6pdppxYuVxp44ty+hsOKfHxq3PbtOqSepuckCTtxf9xQDK5d6xcwCqLL1Ep6kLf7k
	 d2eCYp9sqcvJXE3ipvQtNE0Es+a6NBOa78hNnTSkaYMBgo5FYPneZq3wUlkJ2fJyyd/OV
	 /9m6Fn9ZDua1FmL5dWkrnAh1Rw4gky8yyFLpKxpumwipLV9+HGkUXhIrQxoHmUX4J1mXH
	 OCqpTNDLw6vwngyWcl2JteLaAkT5ZnhiK93wwghkbsC64JYFDB6wPKL4bxRJyeswV3Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RA4C4+5F;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC281606A335;
	Wed,  9 Dec 2026 11:34:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RA4C4+5F
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796816060;
	b=eYdNxC5nkgvcTHLzYoq4EZDcAq9ec6Wz4Svc3iOieO320oDbrYc1be2GV3UIg2qaApXP
	 tHSLZBRnNjbzphkgJ/nRBRql3DGTfk0Uq/kbeLXt21A2gNvn9q2hLaOeUA3HoycSwGye6
	 xE9oafNo2LvnzKbUfG1VceHicHYXEPADwQ4I3OPfegAdJRmAeEehmyHbOeSyqOD20S8ou
	 1vRyHDtYtTCdkRcSeAs/nEawsrZDCJjhZh4NhuFn7lCz7VLGWR9BGdD6MR2V+Lor6ZOlc
	 UQ+NYNcaTn4BnbV9iHmdq9Fb7hY8qaDp3aySsTYsFXnSug7zQGdHhNGbATt3sN1Vz4w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796816060;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=xxt5h+LI4nlrktON/Hm6x5E0OfYUVoj6oIOhr1po0w4=;
	b=M+Qrs2S8qGkIwoTrB5PMmb1r5rWPYw4dVFQ2WtjAZSgKtsBBMMYm0ubWIivAVscvjtPj
	 F+yU6GSby65DEwrxyvH6S3xbhFnZZYhEKF+b1kSRjoQd0KRYCWtJvBypZFrpxaYwOoHtQ
	 6HCQy73DOQz26rkZHG6OXYigCixmpr6006VAIjujyXvjmR1Or3yfOGYSKphZ7O1cYBq5a
	 RY95T4RJfHyDZLifGPp1rjuai1XKchdY0l1NXXLrSylEGDwuE3tFQmkqoV7mD6B2mj8k+
	 zecGQUTGPZV3jFwe2/uUfUxrBsB6uMNiI20x0gOT0rpHf2KxoHpd3fHBXgm4qukfbXQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CD0961F0092B;
	Wed,  9 Dec 2026 11:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796816060;
	bh=xxt5h+LI4nlrktON/Hm6x5E0OfYUVoj6oIOhr1po0w4=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=RA4C4+5FP5aZMi0abrTh0OUYREbBKiaE22IDyN5V7xu30BFQYFQyySScfpHzyoVm5
	 kFgXEc34c6aNLUECmiI9h7kc4CMGl7YKAhhSOjv7yPcVBa70TV+zRUzM4hV80wmovG
	 Gkn8ZcLQJF3xD+eajmzTVf0+fDW1I+cJKbQysiBiY3Z9ZJXpknSrA09CGduDTmcT++
	 ljy8m7Ql/cpxA1qya+/37DPPPo2UmGodHaKOtrlElMPK+HK5p20F9Ys883dIYZU44U
	 PZXC+uYTEpyqVI/1eehz0mrcR8vgCH8m/3Sd2du6eH62hRwc3Q0GpW9JlmD5ToN0Jd
	 /J1FrnptZR5GQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 5C17751896;
	Wed,  9 Dec 2026 11:34:19 +0000 (UTC)
From: Shunsuke Nagashima via B4 Relay <devnull+shunsuke.nagashi.ma@kernel.org>
Subject: [PATCH ath-next v2 0/2] wifi: ath10k: WCN3990 station fixes for
 failed connections
Date: Wed, 09 Dec 2026 20:34:04 +0900
Message-Id: <20261209-ath10k-series-v1-send-v2-0-d46cc978b62e@nagashi.ma>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/4WOTQ6CMBCFr0JmbU1/oAVX3sOwKLTS0VhMWwmGc
 HcLHMDVvJeZ771ZINqANsKlWCDYCSOOPht+KqB32g+WoMkeOOWSUSaJTo7RJzkwMrGsvCFKSca
 bshbCGMjsO9g7znvuDTJCvJ0TtMcmfrqH7dMWu906jGkM3/2Fie3En7Y8KenrUslGdaKq6qvXg
 44Ozy8N7bquPxiDiOPXAAAA
X-Change-ID: 20261016-ath10k-series-v1-send-7761294833dd
To: Jeff Johnson <jjohnson@kernel.org>, 
 Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org, ath10k@lists.infradead.org, 
 linux-kernel@vger.kernel.org, David Heidelberg <david@ixit.cz>, 
 James Prestwood <prestwoj@gmail.com>, Conn O'Griofa <connogriofa@gmail.com>, 
 Tawheed Makhdoomi <_@tawheed.cc>, Michael Auer <mick@yoxcu.de>, 
 Fabricio Akio <fabricioakio@gmail.com>, Orel Fichman <orelmz@gmail.com>, 
 Shunsuke Nagashima <shunsuke@nagashi.ma>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796816058; l=3185;
 i=shunsuke@nagashi.ma; s=20260927; h=from:subject:message-id;
 bh=Em4vJs1b7KrnUypbgQd7f+dyl3eFqze9p59vOUIuIYk=;
 b=a0uRZpTzqcrgEW+ED3Y3cpNZ4qNimQLCkgjFlTMbYJTwhQi8WTSnhLBpUlSu9BPKrzJK9yDXZ
 F+OsYUdhjndD1FTp4dKlWu7djKBTxZM5NpuHfLWHPCjC9XrZCu6hCuC
X-Developer-Key: i=shunsuke@nagashi.ma; a=ed25519;
 pk=5WP8Bzifiy3DFoCeQ1lLy2osPmlNAkq71Un7ly9lbpk=
X-Endpoint-Received: by B4 Relay for shunsuke@nagashi.ma/20260927 with
 auth_id=1069
X-Original-From: Shunsuke Nagashima <shunsuke@nagashi.ma>
Reply-To: shunsuke@nagashi.ma

These two patches fix the station vdev teardown after a connection
attempt that failed before the vdev came up. ath10k stops the vdev but
does not bring it down, and WCN3990 firmware WLAN.HL.2.0.c10-00459 then
holds the Auth frames of the next attempt on that vdev for about 20 s.
Patch 2 sends the down after the stop. Patch 1 makes
ath10k_bss_disassoc() skip its down for a vdev that is not up, so that
the down is not sent while the peer still exists.

My results come from device runs of v1 on a comma four (SDM845, WCN3990
hw1.0 SNOC, WLAN.HL.2.0.c10-00459), on a v7.2-based kernel that also
carries three out-of-tree ath10k patches (MAC address, in-order rx
A-MSDU, SET_KEY wait). Michael Auer tested v1 of both patches on a
OnePlus 6 (WCN3990, WLAN.HL.2.0.c8-00050). v2 has not run on a device:
it is rebased on current ath-next and only build-tested.

AI-assistance disclosure:

I worked on this with Claude (mainly claude-opus-5-5 and
claude-fable-5-1) and Codex (gpt-6-astra). They helped go through the
logs and sniffer captures, draft the code changes and the debug builds,
and write the English of the commit messages and this letter. For v2,
Claude (claude-opus-5-5) also did the rebase onto ath-next and the
build checks. I reviewed the code. All device tests ran on my own comma
four, and the results come from those runs.

---
Changes in v2:
- Dropped v1 patch 1 ("wifi: ath10k: set the PMF peer flag on
  WCN3990"). As Loic suggested, the MFP capability belongs in
  firmware-5.bin, so I sent a qcm2290 firmware-5.bin with the
  mfp-support bit to the ath10k list instead [1]. The other two patches
  do not depend on it. v1 patches 2 and 3 are now patches 1 and 2.
- Rebased on ath-next after commit 0517d60096ee ("wifi: ath10k: reset
  TXBF before taking the vdev down on disassoc"). In patch 1 the TXBF
  reset now comes before the down, as that commit put it, and the down
  is still skipped for a vdev that is not up. The lines the patch adds
  and removes are the same as in v1. Patch 2's code applied unchanged.
- Patch 2: no code change. The commit message no longer calls the PMF
  peer flag change "the first patch of this series". No numbers
  changed.
- Added Michael Auer's Tested-by (given on v1) to both patches. Their
  code is unchanged; patch 1 only got new context.
- Removed the Assisted-by trailers. The AI note is now only in this
  letter and below the "---" line of each patch.
- Link to v1: https://patch.msgid.link/20261016-ath10k-series-v1-send-v1-0-c847697b3558@nagashi.ma

[1] https://lists.infradead.org/pipermail/ath10k/2026-November/017492.html

---
Shunsuke Nagashima (2):
      wifi: ath10k: skip disassociation down for a station vdev that is not up
      wifi: ath10k: bring down a station vdev that never came up

 drivers/net/wireless/ath/ath10k/core.h |  2 ++
 drivers/net/wireless/ath/ath10k/mac.c  | 40 ++++++++++++++++++++++++++++++----
 2 files changed, 38 insertions(+), 4 deletions(-)
---
base-commit: 3a63af4482e09a10b0084e6b0d974f3767247e61
change-id: 20261016-ath10k-series-v1-send-7761294833dd

Best regards,
--  
Shunsuke Nagashima <shunsuke@nagashi.ma>


