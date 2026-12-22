Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797977741;
	b=j7JRaHk78LkZVBN/yFuEFel0PrXtemz5KN1zfdN3lMUHK7MTNwglUrZri8aPwnOFhkqP
	 SRzBv5bEKWcvkjNBLBpFzTv/qWoo9xtup96OBiyijb+ies5waimlQT8vebZFDOqO29X0f
	 T4l40Mpbvk+KYvqitY2l4vjdJqVInw0W6Hbwex61k7Mo94wgGbXMOsOfUOuJYHH28UYCL
	 7TB1Z7nSKwgN3T4DXcpxAa0AwTs/iSmif31M+GgDQYXq2lmAhXKd4oZy/02ZxkfDLQkS1
	 Xh93iEOKJ13hWPSeB9gl7EiAorJNawwcIxBAEmE1QLi8W91KCdJF4L3hOeKkKxCgIFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797977741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E+JVnhs+Gol2yOXIqmk/vkobim1M9F1pDY9OouoETzE=;
	b=O0SiFTbkXboPDy3VesmaMg1vBo9pr7cAA33HcyuNhE8UtFj7aFayKFSAcBEalqoOVtVM
	 UDtNF8DZ98SDRGFlBvQ19dvdMbJPjcsD8ycnumexEALeah5gLFkpTWxk6TnjtbDDM/xaB
	 neJy8c27hwQkUsf8/5IDnUTI9hp3ow3VU0P2KlJoNPC2mZhz4Yjw/8WKPu4ywgL/B2jpP
	 CnEzrpc5YgpTmsA0NeJ1hdS/V4nMMKgOj0L5Q5rCbeWuS9zqNe/HsWHSMsE90jN2Zrn1e
	 HxzdCsMIMSUx7tYUNnLh2bYQBvUucmaHwdtqOcIvsDXdoIlIBJdtj+DuLEoN1cpY3xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sPGICqq7;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B02A9606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:15:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B02A9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=sPGICqq7
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c59fa9b695aso36668166b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:15:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797977739; x=1798582539; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=E+JVnhs+Gol2yOXIqmk/vkobim1M9F1pDY9OouoETzE=;
        b=sPGICqq7DfJBDE9QSvGVcuCSyqCNoqhIZL/BLx68m/RIKlqSPGF1I56hWuOlujqxAW
         Wc07b4E4GtjbewnrBiB+y44AfI0P2aCjP5C6xp7BArBLVzRf2sftemiYrK7WF37Nz4/v
         RN7lwHjZ80AF8xQP0AhtxbhV3hcd86Ex4WwkBd/naoHTVH7vMo/6L6IDodTfIc0UUxXo
         pUBRcrhnDEyQIgSMRjkzKrXSesWRdsBb3bc9I9R/ynytNw4dSLnA4JIboKfRBarLQN/7
         1b26ltCSgprPH1gNcqKzXANHdGJl0rNxv/hb8mpoe1zidUJf3cgnlr0XLRk3W8Ft/Ys7
         thzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797977739; x=1798582539;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E+JVnhs+Gol2yOXIqmk/vkobim1M9F1pDY9OouoETzE=;
        b=rMY6lPng16gcsNS3W8qzA9tflaAYsP2T2j1X7RJ52fbXOrsWqi2ZnasE2++LNeMGsK
         ckiCVM//6vFj/8/2r6D5AgDpJxRg9ebGcfqwcfNH2DYf53pMxuIAq2/ybkrV9svw0gGJ
         MBknmfxV6mJcKqYKi+vw2OBuaeXMNqmOzhciwVfibgHGqW0kt1X2oBsBIbXpHISP/wSS
         K4QE2V/UeAk3+GTSPWej7aqIiGJRAuKBIm7DhNFov7AO79r/zVnkX+JQ+2HtVpYf1St/
         vgyXXdQVtXkyclsCDuDQfTn3o1FF/8Xi/BoeQJ3RU/tUcU4cKTjXQRq7hu3PUvUyp1Ej
         TjrA==
X-Forwarded-Encrypted: i=1; AL+hErFrHjZ1UcLVDPj0zFvFMNibAImNBHfyRMDxOyBWQEcxgNzj7kuyLn6AHGbJ1hxcE2FSP3g18APveXKyTEY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeUNxunoEnDbZJek7fvFGFcjmDcdQrraL0JXJjOkJ6PNxR6w5+
	TI7kKCzBmR6JUBEz1hOFV3tdWeFtBSrObkLEZDPzbodUCvrja8aLzn0ytJkvuBReSQ==
X-Gm-Gg: AZFdTZdGnQb44E/YrrEFX1uucBsCaQb9M4kafRZQp96Nyo9s8x5FLfvwdNzjiNtaDH1
	RugBTH7p49T5oD3TVKYuFGnJRgwqBeQ0D31WzxF1YjpRJxQbbpfNcwfJRSZ5fkHGGq57YRKqkzo
	ffE0fGoKzczlzjEEluIQ63PnwgV8UerJVQ+zRbV683E8HlJOQJCXPvH+DSBN20G7gE8AwZD2EW8
	Wbw7IUB87o9O0gcCAf1CtC2aV4U9dQ6qf17XjkWGnS7qVCvLkpr3VTT6F0EJkuJLRbHe4GJrSZa
	NqmRYpHUj+Ysffqln12xBHL0wV3r65PhuQDO4UAD/ZL6Kkatrf+HOR/NqEAiM6nyRJhmHRwCKDy
	XbAdy2yoxSfUzbdDrE7NasLsGmlRP2ALEi/AX06BbBdwBYb/wctU1NB4x/bKDPEsNIkwg1qQf+Y
	EOCWIZBlcI0Cx3XUiJYhDc7+ZQrFwiF9LfU7JfLm6Min+zMiWru18POHxkyyxRvujKQmzbuwlH4
	5cvcBxwOP3fXwTQ8ld9IQQKfYxCQNW8B4scXQd+ShSPTmAbeKK4tJ/PDaTohm6i5UITlnEd5G3L
	ji8ybyjzOR+7+Cate0VgiA83zO+sGK9c4VkSwdnmzRJNKL+eO38lz9aI8KU7VNXNX0TdsgjpPIe
	edPQ0MN8qupngp5a9Lq/x+VGWiUYjidPio8xX+ll7ddA+ST10sWs+xhvoEjPzzYioB/S/EFbkve
	RDSQKJne4Jl5n9SvXUrFy4/WB2Srp+eWjL8w2qO1snAnZfLHxqlBwCVIk4bQtxGlUAlfpoBKKzb
	w6QN9HkdTCAehqR9GQifJp638X18O87VI/0dKXTcLVuAXDWApQE/f1j0t48TZFBXAWJhLJLyH1l
	Nj2nYu7F83JBrSLXiLllB7o/l7Oz4nttc47X1ZRoPSMb6UNGworu
X-Received: by 2002:a17:907:f496:b0:c52:4eb6:3a76 with SMTP id a640c23a62f3a-c59ea7f8751mr241297766b.24.1797977739045;
        Tue, 22 Dec 2026 14:15:39 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f33b6sm280320566b.46.2026.12.22.14.15.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:15:37 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v5 0/6] wifi: mac80211: airtime estimate fixes, and the TID of 802.3 RX frames
Date: Tue, 22 Dec 2026 23:15:29 +0100
Message-ID: <20261222221535.3685834-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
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

Patches 1 to 3 fix the airtime estimate that airtime fairness and AQL use:

- Patch 1: mt76x0, mt76x2 and mt7603 count the RX airtime of an A-MPDU
  longer than 4 ms modulo 4096 us, so the station gets more than its
  share of the airtime.
- Patch 2: a VO frame that mt76 or ath10k sends at an HT or later rate
  is charged at most half of its PHY overhead.
- Patch 3: on an MLD vif of an mt7996 or mt7925 card without 2.4 GHz,
  every frame is charged 4 us.

Patches 4 to 6 count frames received in 802.3 format on their TID in the
RX MSDU counters of the station. Until now all of them count on TID 0.
Patch 4 takes the TID from skb->priority, which mt76 already sets;
patches 5 and 6 set it in ath11k and ath12k.

The hosted Sashiko reviews of v1 and v2 found the bugs of patches 1 and
3, an LLM review (Claude) the one of patch 2. The one of patch 4 was
found reading the 802.3 receive path.

A KUnit test of the airtime and 802.3 RX code (not part of this series)
fails 9 of its 12 cases on wireless-next and passes all of them with the
series, in 3 runs each. It also passes, in one run, with the series on
top of "wifi: mac80211: unify frame queueing" v3, where the patches
apply as they are.

Changes in v5:
- Drop v4 patch 5, TSO and SG for encap offload. The hosted Sashiko
  review of v4 found bugs in it, and it has no user in this series.
  It belongs with the ath11k patches that use it, on top of "unify
  frame queueing".
- Drop v4 patch 3, which clamps the AQL estimate before narrowing it to
  16 bits. Without TSO no regular data frame has an estimate that long.
  It goes with the TSO patch.
- Rebased onto wireless-next 73726e7bf8e6.

v4: https://lore.kernel.org/all/20261219001911.4120896-1-julius@bairaktaris.de/
v3: https://lore.kernel.org/all/20261206213433.2093409-1-julius@bairaktaris.de/
v2: https://lore.kernel.org/all/20261128160335.1815537-1-julius@bairaktaris.de/
v1: https://lore.kernel.org/all/20261122134228.956044-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (6):
  wifi: mac80211: compute the airtime estimate in 64 bits
  wifi: mac80211: use the ampdu argument of
    ieee80211_calc_expected_tx_airtime()
  wifi: mac80211: need the band only for a legacy rate in the AQL
    estimate
  wifi: mac80211: take the TID of an 802.3 frame from the driver
  wifi: ath11k: pass the TID of a received 802.3 frame to mac80211
  wifi: ath12k: pass the TID of a received 802.3 frame to mac80211

 drivers/net/wireless/ath/ath11k/dp_rx.c       | 14 ++++-
 drivers/net/wireless/ath/ath11k/hw.c          | 25 +++++++++
 drivers/net/wireless/ath/ath11k/hw.h          |  1 +
 drivers/net/wireless/ath/ath12k/dp_rx.c       |  4 ++
 drivers/net/wireless/ath/ath12k/hal.h         |  1 +
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  8 +++
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  9 +++
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  9 +++
 include/net/mac80211.h                        |  4 +-
 net/mac80211/airtime.c                        | 56 +++++++++++++------
 net/mac80211/rx.c                             |  2 +
 11 files changed, 114 insertions(+), 19 deletions(-)


base-commit: 73726e7bf8e67ff0c71e4034a23d16afb6412304
-- 
2.53.0

