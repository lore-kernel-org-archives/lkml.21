Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.36.144.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796823309;
	b=X8AfdXCV7lk3xi/pd+N7JzZJPOzVUVnIV1qGeURvGbAfRr/P3n7zDM2lw9yWeHcHNLCB
	 cbREvpyRpItfZt5U9rBbXuFvXzzxHB7NhQY7N6GAkZ4jpdzZAcXJ9xT3fTx6L9GPynylt
	 FCu19fw40zqFajK9aVRCUY53ZYl7zVK5wPlrbUdTiVSrBD+R7QfK9EJnvO1nx1vfuNT1S
	 EESJqP/dnkupqKRbaS0fzhhzN1FOJAxfYlZ6/mIlcARBhWGLB0uXghLPueq3aS5aUyogR
	 qa+MFAtIJVIwZZGtp3Ero5J11hNx+5RYSlz7W2Yx4vaOYzOnFgjYge0bg55WHmoY0dQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796823309;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=ayv1vEDkBJRjxzUv1MwLs+WMZLqKAiBJ63ZTvtZUAVQ=;
	b=AHlG8vlYiebGhOzlAcVlWnUFjHBm0LmNxVC1HeVIPopQkBRu0xBeLh2HHgzColsWGN+i
	 sCWrkhZ7+fH4UXg6netXyE/Yd7ikGJEINWrEFte5oGaMQgWyrt2y1mp6vSabIdO+rKw3r
	 7zQLVKO7SeudeNJ8GnlM0fpsqfP/o6iSjhaLiUY7MuBg4LP1cCQDEHN91OrNKKjPlMwgJ
	 /XPhmXNDvogHvXOdOmjGuWKf0cZaiZLvdQ9qw01DurdhnYgi9HXIN5KflT2umMXTxSB11
	 oTGPC1oPG6U4Fshv3NMBxG7rGAuBD1UNI7fRE2eEgoAZSMYUlN6ZNfzKmhaOJEJNL2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yoxcu.de;
	spf=pass smtp.mailfrom=yoxcu.de;
	dkim=pass header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b="Q4S/wATy";
	arc=none smtp.remote-ip=194.36.144.171
Received: from morty.yoxcu.de (morty.yoxcu.de [194.36.144.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A070E606A31D;
	Wed,  9 Dec 2026 13:35:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A070E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=Q4S/wATy
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 54F0A1D87B3F;
	Wed, 09 Dec 2026 14:34:58 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1796823300; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=ayv1vEDkBJRjxzUv1MwLs+WMZLqKAiBJ63ZTvtZUAVQ=;
	b=Q4S/wATyWrWSmrHYTQHeSK4QZXEElV4zdNS4pAKLh107mvvFJQbd+5jZoK5OKVgowv2xPa
	hoO9Qesv1gd8gHQuLy+4r1StYNXyBO1RyaTh9uJw0vvQVe2ftmmTbxGGH8HAr78TAMM+yx
	Ecm0HzqSiVKRk7bb0eE01zyeaOzTEJFat7YA58CaNJ1WuOeJr7pPZAyseP239iE65t0/8i
	zteu0+z1iGh4J9pbZQbVHyyu/2zhn9z38Kdqiv7yhw+GnRK+LQKeMUcgSC0Vhs5BABWB2O
	HRv/nVT9t4XfRHVCDonpGHc7ZV/4oFz4h3o3vFfe0m9hrhdG9LxsJyIO+HGh6A==
From: Michael Auer <mick@yoxcu.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Michael Auer <mick@yoxcu.de>
Subject: [PATCH v3 0/3] wifi: ath10k: Fix WoW wakeups on WCN3990
Date: Wed,  9 Dec 2026 14:34:45 +0100
Message-ID: <20261209133448.1144601-1-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

With WoWLAN enabled, WCN3990 firmware wakes the host on action frames
right after every WoW entry, so the system hardly stays suspended. And
when the firmware does wake the host for a real reason, user space
cannot see that it was a network wakeup.

Patch 1 adds the missing wake reasons, so the debug log names the
action frame wakeups. Patch 2 sets the action frame wakeup filter that
Qualcomm's own host drivers set. Patch 3 reports WoW wakeups to the PM
core.

All are in daily use on a OnePlus 6 (sdm845) since late September,
with an sdm845-mainline 7.1-rc1 based kernel. On ath-next they were
only build tested (W=1). I could not test QCA6174 or QCA9377.
qcacld-2.0, the vendor driver for QCA6174, sends the same command, so
I expect their firmware to know it.

Tool use: the analysis, the code and the commit messages were
written with an LLM coding assistant (Claude Code). I reviewed all
of it and tested it on my phone as described above.

Changes in v3 (review by Loic Poulain):
- Patch 1: new. The wake reasons and the reason number in the debug
  message, split out of the filter patch (v2 1/2).
- Patch 2: build the category map and the spectrum management ignore
  bitmap from the WLAN_CATEGORY_* and WLAN_ACTION_SPCT_* values in
  include/linux/ieee80211.h. The values are unchanged (checked at
  build time), so I did not test again on the phone.
- Patch 3: unchanged (v2 2/2).

Changes in v2:
- Patch 3 (then 2/2): report the wakeup before completing
  wow.wakeup_completed, so the system resume cannot finish before the
  report (found by the sashiko review of v1). Tested again on the
  OnePlus 6.

v2: https://lore.kernel.org/linux-wireless/20261121140135.709615-1-mick@yoxcu.de/
v1: https://lore.kernel.org/linux-wireless/20261120202652.344435-1-mick@yoxcu.de/

Michael Auer (3):
  wifi: ath10k: add WoW wake reasons 28 to 38
  wifi: ath10k: configure the WoW action frame wakeup filter
  wifi: ath10k: report WoW wakeups to the PM core

 drivers/net/wireless/ath/ath10k/wmi-ops.h | 19 +++++++++
 drivers/net/wireless/ath/ath10k/wmi-tlv.c | 47 +++++++++++++++++++++++
 drivers/net/wireless/ath/ath10k/wmi-tlv.h | 41 ++++++++++++++++++++
 drivers/net/wireless/ath/ath10k/wmi.c     | 17 +++++---
 drivers/net/wireless/ath/ath10k/wmi.h     | 23 +++++++++++
 drivers/net/wireless/ath/ath10k/wow.c     | 10 +++++
 6 files changed, 152 insertions(+), 5 deletions(-)


base-commit: 3a63af4482e09a10b0084e6b0d974f3767247e61
-- 
2.43.0

