Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798032396;
	b=avqun3yAWeblJ+3Ng7dV/DllRLz/tJAqHCd8Klis/q/1oRDBmN60iRkXLXTLDpGECX3U
	 6HUbpgErgEv/WnZg1tZPad5qkMA5FX+Z1AVbuL/JITNd9P0J+6j0KL6pE6iHB76ogGi1d
	 ffvfga4lAYXwkyZoTzEVReADlDMbdlLQzMAsat2ctuIzImoDshs8dcgWX2G58VilXI7tM
	 pyAVe93wnMXLTeUwX3lekgKQQ4ylkRCmxu4FDNrwM5uJtOsWXoIEE3ahfz1gZnLy2/bwZ
	 lasQj20uSm5B4f14s/G1alZXewbLrxWGyBX4RXlIv862Ddc1GgpoGSrRR+jZOjz0Ntw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798032396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lTfpgCfnwSPuyUyfC3rhMGa8hp7K9HaXMr1TR8HMt5g=;
	b=5fwhvPlXB9w3ZeoTbGOZDfTN53gLmAUtsZTZa/R0Gifppeo5dHT0DB+bzTYT9uTF4+VP
	 uF7xGqdluYsdYZ8MwPf8mBeyUx8kCcR9wYGOUVTkuLgTlPcFjRN3zZ7K9mfQK5WGA2or+
	 SVkyK4AKou+AeMUjfoXv1LAiDqWMscBY/13cmScenxpXrVsIWvjqFvCbdThIN++aaAwtg
	 HmsDdbsKpTKumlx2oTyCo7J0nWkUAhC3Yzlx3FQ9+FmZs68iyyfU11MZRCQQT8ur7tdW6
	 m1kDovBsuM7qrZqGALhE6pRAUQAS2NPxoE9fip8yd+aXNKD4KtE5WhctgXajWfGsBlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pTCK3tXx;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 536B3606A336
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:26:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 536B3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=pTCK3tXx
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c567aacc198so297935666b.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798032395; x=1798637195; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=lTfpgCfnwSPuyUyfC3rhMGa8hp7K9HaXMr1TR8HMt5g=;
        b=pTCK3tXxBwZtSHfbJIO9y0j7TYQUl5/T2oztNVLYiMpFhw0kOiJDPzPIniE3rvnpCi
         kUVgyhc8cQ79iKipltdyYz31PphfZrc344W9oahlYep/eZxMHw1HnnkyjfjAjzc577FY
         V3+kpfrYeYGm2sLTK4G3p5QjWQhSi1WO6ssgkfbhO1K7TvikqTYWtQzWIaANaG6td6Wr
         tL0yfGbcSMomWiJ39pIwE7R8+0pk5hiCcdPobgEDHFv3Vk/Yxm/Idh7njD+QT0Z63+m3
         LcPhWksbA3a7Pm9ha7zl1oZ2Jmxcmnrp+qotvFjlZSvwfCuQUuHMnf800v+ttJ45EEuI
         zi1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798032395; x=1798637195;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lTfpgCfnwSPuyUyfC3rhMGa8hp7K9HaXMr1TR8HMt5g=;
        b=lWVSVIoUHyQXIjgia0+3Z26GFuxhSWLvtRB4ycO9UWOXlrtbuDomM5gStjAg+GQ6Cp
         U5hKLaSI+iWHe9/AtJpN60JBQrnVHaDfZ40MKU9qTUo+NMy/PsXHJa4srLyjkRfySYkR
         LwA1p+fPWgTvy3ludIMuYMTBLpW6pkA31FO7Qp7iu7NkEsPvqd6+7Fg6Sblz/6fEUjXl
         s0WgJyGUJx35N5QRmyxWllL3F40ryP+dw2MJDaYZOq1LlzbESl6ERLDfALesbyJemZSa
         CAp9j/p/oMDvKVcXeYvwyiCCsP5l8hZKAJQp01W3eNpnTG0yMEiA6PKbbJv4dwNStE/K
         rWpA==
X-Forwarded-Encrypted: i=1; AL+hErGMkKE1TxAs8KAjsyjjsFrZSEdAYWn8HMfG365Y417qjy+Q0rlTbTvK/DaEkvfdVGXewbU2Bucb6T4gdUg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSMLfcdjfdUZO/+69HZ68WI7pH801bU7HEhKV29wJE0SDDs2UM
	5ZUPGDU5+VXv0qwsv1/s/5tgnneYxWfujWCZ3115wBCxNzZ8BR9NfiJU9Udo9BnEmQ==
X-Gm-Gg: AZFdTZf60it4yfiqBEWP4vSlq63tcae0J3IMHGV+galUvmh2E++baZj/Qsh28TrRiP+
	e+gazYnLiZMepn3MMo0J7FAP/jVd3fvL2d7FOgCgtkBExrOyBKx/p33RsYNVidkNzbbSWru3+c6
	I0rxYfMZioJ5BJ3kDmYi8eQ/CdTwh9RwpYWMOdexxV58i0aZNZLPAi+5hGw134Rof0+Xmhuk9qo
	WmBsut3y2VD2Tlsy5YG7fBBXI9rzDNh2/r6gWUSQvH0DqwhfGfgUXcOusJ8Ym7uVEl7QOw8LeBU
	SDpsqGnh0jwHtvHutJD5xzxTdJQaWMPLZal2BszZPIoT2a45wTRXODMGp5dscXIiGhWziMxlqbr
	j1qRS38ETHCg7J9fn9F0jRA00OABF9yPgLqDOVlwoJFSF8Mo/s9KWgEmqaT8LFgmSayc5W9k0aw
	4RU2JJSO81eYhCqduoWL9Wmo1v0v2Hq2PXP266ZXP+fsIoTzEjtzIdPxM/nckSVghELXAOxrysV
	sztwsikcxXdJ2Ti4zMV9k2Y5zmkQoir5a+gX70tySNIfmwKcDmObreQgTpvJwgaKYvlY6GqBT8x
	DXJej1VTKwP1qE0jl4nlQDmGze8+aFlktGrK90qfJo54g4gKlNAyPPTQpf5EGj5UmlRy2QsGjeu
	e2qhU3Wqa47/Az/yWKhCfqN11RJNMThndgZ56cuNqO4cg9prdDHpKrIyWeCUxy2XFF/9PVd2RLu
	gRS3TC4Vo5t1IgmmGF7iup/61YZnMRPvYTG51Qv7o8Ao8eY9e4hJi20y2bK8Q4U0ZqisztjiIv3
	1UmHRweol39Mz2HsMLIc/eRc3kZh9uxvNkp9wvNDNDv29FZ1DbmITxTBEY4iih6D1ozH0UczyJK
	Vh6M3WYcC3UwWgKDFz1PozuWhCTmAoMRvA==
X-Received: by 2002:a17:907:3f9b:b0:c56:8acd:e851 with SMTP id a640c23a62f3a-c59ea5d8ac0mr378622866b.5.1798032394590;
        Wed, 23 Dec 2026 05:26:34 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm334668266b.24.2026.12.23.05.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:26:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Vitor Soares <vitor.soares@toradex.com>,
	Aishwarya R <aishwarya.r@oss.qualcomm.com>,
	Reshma Immaculate Rajkumar <reshma.rajkumar@oss.qualcomm.com>,
	Giuseppe Piscitelli <ooonea@gmail.com>
Subject: [PATCH ath-next v2 00/14] wifi: ath11k, ath12k: TX completion and peer lifetime fixes
Date: Wed, 23 Dec 2026 14:26:19 +0100
Message-ID: <cover.1798032364.git.julius@bairaktaris.de>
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

TX completion and peer lifetime fixes for ath11k, and the ath12k
siblings of four of them, found by an LLM review (Claude) of the code.

1/14 and 12/14: a frame is encapsulated a second time when it goes to
the next TCL ring because the first is full. In ath11k a completion can
also find the frame before it is set up. 5/14, 6/14: a peer is read
after the lock that protects it is dropped. 7/14: a completion that runs
while a station leaves can use the station after mac80211 has freed it.
8/14: a station whose vdev start fails keeps its data path state.
13/14, 14/14: the deauthentication of an AP that is taken down can be
dropped instead of sent.

2/14: the MAC id of a TX completion indexes ab->pdevs[] without a bound
check; the radio is taken from the frame instead. 3/14 and 10/14: an
entry that is not the completion of a TX frame is taken for the
completion of the frame its cookie names. 4/14 and 11/14: the TX buffer
of an HTT completion with an unknown status is leaked. 9/14: a peer
unmap event for a peer the host has not deleted frees the peer while it
is still in use. These six and the early completion of 1/14 need values
from the hardware or firmware that no released firmware is known to
deliver.

I ran dp_tx.c, peer.c and mac.c of ath11k and wifi7/dp_tx.c of ath12k in
KUnit tests with KASAN and lockdep, on rings, firmware events and a
station teardown made up by the tests: 20 of the 30 tests fail without
the series, all pass with it.

7/14 was 9/15 of "wifi: ath11k/ath12k: reset and teardown fixes" v2 [1]
and replaces it. 1/14 moves the lines that "wifi: ath11k: dump TX data
before DMA mapping" [2] has as its context; whichever is applied second
needs that adjusted.

I used Claude (Anthropic) to help write these patches.

Changes in v2:
- 1/14: new, set the frame up before it enters the TX IDR (hosted
  Sashiko).
- 3/14, 10/14: also skip the entries the WBM marks with its internal
  error bit (hosted Sashiko).
- 5/14: new, read the station under base_lock (hosted Sashiko).
- 6/14: new, the same in two WMI events.
- 7/14: replaces v1 4/8 "wait for the data path before a station is
  freed", which waited for a grace period per station (hosted Sashiko).
- 9/14: mark the peers the host uses instead of looking them up in the
  hash tables: a band change takes a peer out of these while it is still
  in use, and two peers can share an id for a moment (hosted Sashiko).
- 10/14: count the release source in one place, for every entry (hosted
  Sashiko).
- 12/14: new, the retry of 1/14 in ath12k.
- 13/14, 14/14: new.

v1: https://lore.kernel.org/r/20261218115251.1475297-1-julius@bairaktaris.de

[1] https://lore.kernel.org/r/20261219055956.3803827-10-julius@bairaktaris.de
[2] https://lore.kernel.org/r/20261130103746.1072617-2-ooonea@gmail.com

Julius Bairaktaris (14):
  wifi: ath11k: set up a TX frame before a completion can find it
  wifi: ath11k: take the radio of a TX completion from the frame
  wifi: ath11k: skip a TX completion entry the TQM or firmware did not
    release
  wifi: ath11k: free the TX buffer of an unknown HTT completion status
  wifi: ath11k: read the station of an HTT TX completion under base_lock
  wifi: ath11k: do not read a peer after dropping its lock
  wifi: ath11k: clear a station's peer before mac80211's grace period
  wifi: ath11k: clean up the data path of a station whose vdev start
    fails
  wifi: ath11k: keep a peer the host has not deleted on a peer unmap
  wifi: ath12k: skip a TX completion entry the TQM or firmware did not
    release
  wifi: ath12k: free the TX buffer of an unknown HTT completion status
  wifi: ath12k: encapsulate a TX frame once when a TCL ring is full
  wifi: ath11k: send the queued management frames of a removed interface
  wifi: ath12k: send the queued management frames of a removed interface

 drivers/net/wireless/ath/ath11k/dp_tx.c       | 115 +++++++++---------
 drivers/net/wireless/ath/ath11k/mac.c         |  25 +++-
 drivers/net/wireless/ath/ath11k/peer.c        |  27 ++--
 drivers/net/wireless/ath/ath11k/peer.h        |   5 +
 drivers/net/wireless/ath/ath11k/wmi.c         |   4 +-
 drivers/net/wireless/ath/ath12k/mac.c         |   1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_tx.c |  65 ++++------
 7 files changed, 132 insertions(+), 110 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

