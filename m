Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795909239;
	b=FtRzKb620dv8s4o9bAFn/p0X3gVhSo5qE96//kFKq2LSyGn5MvuCRdanlePtfLWw/em4
	 fmYfi8cAb+nV5OnivyZ/yw1enpZqMTxoNmmB2VmgJg53sAIAwd2X9xWqSP9NRNuIAYMQv
	 Ey92mQ/FRuKmxm8bKpxcEXFEyHXt0lqvVRrv9vQLXgofsNnNfiTCwJUjTjU3DydHV57EA
	 EthJ1qIXO0l8/F6Sm9gftWqSpRelIdXTQeQrAh8Xogi49vrOdYbPIBMcelLEm5eD/OTtO
	 WBNxe9UicOFi8UgbH1Ig/KoSl6hTQ9uqYE94AGAXUhHPg4Voute9HbVi3E8pIQWIKiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795909239;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tozmZWON6cgObLbO6nPgjdbm2DM5AvOKdtD63Bd5pe8=;
	b=Iiy8r4TlzhvM3GiqVO2ES7Zfpq8t5JTySyQVObgoBYrh9E10UeH01Tc8nv8d8oKqoJaj
	 tW1Me/5KO1CMYkLmBGbMalSlqjHm1lDxWBLF+RTHXqzgFyJV74yIoDtL8DLpBFrbhjMFU
	 rsN4Dh4O449tj679CA9nQJj2fR4fwGuNDJUz3Ai6U/2Rf5RTpG3s0fbkyC/i63slPabOG
	 D0nbgCWqn2vO0JVtg39vjy0ECQOAniN8xckI70GdEnIVdZ8+qGqNjPMW5DkFlTmCSv6cN
	 GBw2um/6w/vTc3enlAFxHZHL5OMXMw9GOz6IpYfK2OAoc+c6OUixHuOzX91WBui8TjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TfFpAi8P;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D14A5606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 23:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D14A5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TfFpAi8P
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c4d28f75d62so1510711066b.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 15:40:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795909237; x=1796514037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=tozmZWON6cgObLbO6nPgjdbm2DM5AvOKdtD63Bd5pe8=;
        b=TfFpAi8P7F0jdTjSV2HO7zN0AnYnqYLV/k6YIYBSTw8gwbCaWw6DFDmWqFtlcpUW5m
         v7kjnC4QNCNU0ef6uCe8rwE4sKSL39Ov7wey7FLBpgsBZT684BfQWYjsHwtdjviLu8u3
         T9RT+jwcyQJB45Zc5AqqDAwbPSOYlMvPccqlaK2HT+OUpxOBWAhq1Pqlk+tCUAaVNlzn
         9RzLf4wKdfRMkPnx7DOk/v2fOYpd6QzrSFVVsnUvraQ64LORW3MiTzOXduneqiBaLtYr
         oMqJeAhbrhyIkfrhejhiiIWzbdzdbACyEGmrUfm/44Gbtn4ytarIfCDmxdoWabRIVdwa
         t7Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795909237; x=1796514037;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tozmZWON6cgObLbO6nPgjdbm2DM5AvOKdtD63Bd5pe8=;
        b=XVH9yky8BWGMSk3JskyL6B5wIWiQF5VPPbmNaLmPebW6qeLZi4aWlpvQCOz5B3N3cb
         gplQe1MR5iDjRXRirlRD72NTxcfYVRgvc/aY72OmlfJtonEMJDQPWebheL7H/UTdnUFG
         adqLtDthkQU/StjU1WALoY8vOA4jyOrvZMQys2LQTm+0uPZn4Zf6DmUAPR/kQ817I26r
         je6fELHdk814tQbCpMQ3BdUqO9x42ibDGsppm2QqSZGl0d/iWBASLUlYOkoBiPP2N8Hg
         BSif5DY+9Cy7OnyV65nBzXYkaTCniuPorGgakuIDI5wzZPQQYeDi3RvgV4VNFzG1zRYB
         WC+w==
X-Forwarded-Encrypted: i=1; AL+hErHDkzw1Q5Nd5AWcWmnVuYn/uJ1Tsmrc16A6LJhzjhsIgEctLAQCkFTQx228hYR1JApZAyI+x5X8WL/u3z8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bINoCl8j/uxNyhX788zaaY2yvNqGcTkUEFwhgF3BiwFXp4F2C
	345JDdMJniQLLa5FjQDwuVtqFdqgkza1r3fHvXr2olak55CUyQQtqGgGEAIzUUpeiw==
X-Gm-Gg: AZFdTZcmbHnBhNv9DUhZ4yay4/6f3YsqLEQOxsZb09+Omvgqkgghim6skUBYQp3LDVe
	syLvs2BPV5jLvwDJkIZ/K/srqF09tuAGFpRXMmsvUGI7JV2KtCDRI1/dnyjbUWQa7YsY16No/Ow
	qmUlNsnVhYtSKRP+Bl8zrgu0gEnG1iDF4/w0ycAadjI8bCQQ5wCr9F6g4eKzSfp16mz5m3h/cbB
	/NPaE5VvCfxr4Az6RXgP8LyIdKSTCdsuLrovyJ20mHKxqXYAa6TX4f98D1iC+jw7zZN0po8XRAW
	7InBoSSGcgK4ciGUDAn1NfqarHj8uJGLTG0KL6nN30Dtp/Ag2ldhscP/HCAPC62IKnjVhs+FG6w
	CBirmAazo1KKjvv7gx2k4fOB3U8YEbx9uJ6JzkeZcUTENGMGGblgS7YOa0EZ3t36OcObUrBJY/B
	AdZGx4EOU8ZJrj8DHwKrmweErDd47bBaw3spBniQn0xYyZ5PsdMxj1AWe6cWFUoJrzP7zkK1MBL
	qOLuAzsjqKRWl9xirj8a7RaN2UJd6Y6BvGS60+Mi5s9IzIEYv5SsXoNOvlH1v4ZzjEIcYPplZja
	kakdIG80rN6bT1dGxuc9TmmYaG2fzAeTzk/oZMA++BdVIolP2VE7YLFtCTM1otvnwu7mjad4oly
	dtYP0xZMgKDgCGW/6mST1Ecd6Pkt9QdSRrB8CENpL7/NnA7IpDjk36hAQLKDfHYzDGAALGdH62G
	6/O8XgIzhYCXP9n5w/hOSowoiarbfjU9m95YcLeoROkXHTrHcrU+xLN/lr0JuF+37bjqJQKalhI
	wXfLZemGHcIsjEqTuXh4UZO/ngMEW4xKGHxRcUQDuYKy8J/AOJF7lVXKRJCwIGcxg0EN4ffdbzS
	N74sq9w6AJjiGA4=
X-Received: by 2002:a17:907:a890:b0:c51:24a3:fdcd with SMTP id a640c23a62f3a-c513aace71fmr2419203666b.17.1795909237082;
        Sat, 28 Nov 2026 15:40:37 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([185.152.145.248])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afec08asm1011946966b.73.2026.11.28.15.40.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 15:40:36 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	tamizh.raja@oss.qualcomm.com,
	jtornosm@redhat.com,
	baochen.qiang@oss.qualcomm.com,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	sriram.ramachandran@oss.qualcomm.com,
	yaojiale02@163.com,
	quic_pradeepc@quicinc.com,
	quic_msinada@quicinc.com,
	quic_vnaralas@quicinc.com,
	slakkavalli@datto.com,
	kvalo@kernel.org,
	sven@narfation.org,
	john@phrozen.org,
	toke@toke.dk,
	Christopher Griffin <christophergriffin05@gmail.com>
Subject: [PATCH ath-next v7 00/10] wifi: ath11k: airtime queue limits, airtime fairness and a driver TXQ scheduler
Date: Sun, 29 Nov 2026 00:40:29 +0100
Message-ID: <20261128234039.2255455-1-julius@bairaktaris.de>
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

ath11k sets neither NL80211_EXT_FEATURE_AQL nor
NL80211_EXT_FEATURE_AIRTIME_FAIRNESS, so a saturated download queues
every frame in the hardware TX rings, where there is no AQM. This series
sets both, registers tx and rx airtime, and runs the TXQ scheduler from
the driver and from tx completion.

IPQ8074 AP, TCP download from a wired host to one 1x1 VHT80 station,
default limits, 20 s, three interleaved runs per arm, measured on v5:

                        Mbit/s              sender RTT mean ms
  auto rate  without    92.9, 94.4, 94.3    111, 232, 231
             with       93.7, 88.0, 93.6    124,  51, 167
  VHT MCS 0  without    21.4, 22.3, 22.6    587, 550, 526
             with       22.9, 22.2, 22.3     44,  42,  43

The v6 changes to 5/10 (the share of a multi-user PPDU) and 9/10 (ending
a round on a full MSDU idr) do not act with one single-user station
below the idr limit, so the table stands. On v6, a routed TCP download
to one HE160 station at 883 to 923 Mbit/s logged no "failed to transmit
frame", six runs with aql_enable set to 0 in debugfs and six with it set
to 1 (IPQ8074 hw2.0, WLAN.HK.2.9.0.1-02146).

On v5, airtime weights are accepted but leave a 2x2 HE160 station at 45
to 49% of the airtime against a 1x1 VHT80 station at 1:1, 4:1 and 1:4,
because the firmware serves every station with frames queued in turn.
Ending the round at 256 MSDUs in flight, as Toke suggested, gives the
HE160 station 65 to 80% at 4:1, but at 1:1 its aggregates shrink from
258 to 100 MSDUs (one run) and the two-station throughput drops by a
third, so the series leaves it out.

2/10 is new. With the AQL flag set by 3/10, mac80211 charges each frame's
airtime to its station; ath11k freed a dropped encap offloaded frame
with ieee80211_free_txskb(), which finds the station only from an
802.11 header, so the charge stayed with the station. v6 carried a
mac80211 patch for this [2]; Felix asked for the driver to pass the
station instead [3], and 2/10 does that. A station hits this when
ath11k_dp_tx() refuses its frames ("failed to transmit frame"), as on a
full MSDU idr or while a firmware crash is flushed: once the leaked
charge reaches the 12000 us high limit, its queue gets no frame until
it reassociates. Mainline is not affected, since only this series sets
the AQL flag. Found by an LLM review of the tx status paths.

The series is based on "wifi: ath11k/ath12k: implement TX flow control"
v8 [1], patches 1-3, which is not in ath-next yet; it applies after them.

I used Claude (Anthropic) to help write these patches.

Changes in v7:
 - new patch 2: return a dropped encap frame to mac80211 with its
   station through ieee80211_tx_status_ext(), replacing the mac80211
   patch [2], as Felix Fietkau asked [3]
 - patch 1: commit message names patch 2 for the charge of an encap
   frame
 - rebased onto ath-next 18d0bedbb5f0
 - v6: https://lore.kernel.org/all/20261122181145.1015729-1-julius@bairaktaris.de/

Changes in v6 (v6 patch numbers):
 - patch 1: return the frames in flight to mac80211 on firmware recovery
 - patch 2: report the tx completion rate on single pdev chips, which
   stayed at the 4 us airtime floor
 - patch 4: charge each user of a downlink OFDMA or MU-MIMO PPDU its
   share of the PPDU duration, the duration divided by num_users, not
   the whole duration; reported by Christopher Griffin
 - patch 7: register rx airtime under ab->base_lock; mac80211 frees the
   station without a grace period after the peer drops it
 - patch 8: end a round also when the ring's MSDU idr is full, so no
   frame is dequeued only to be dropped; reported by Christopher Griffin
 - patch 8: end a round only while a frame is pending, and mark the
   access category before reading the pending counts, so a completion
   cannot miss the mark
 - patch 8: drop the management queue from the commit message; ath11k
   has no management TXQ
 - rebased onto ath-next 1983b40acfcb
 - v5: https://lore.kernel.org/all/20261018174904.1757161-1-julius@bairaktaris.de/

[1] https://lore.kernel.org/all/20261021060725.242681-1-jtornosm@redhat.com/
[2] https://lore.kernel.org/all/20261122150541.3117507-1-julius@bairaktaris.de/
[3] https://lore.kernel.org/all/8d674f7c-68db-474f-8cb1-5645542db0ac@nbd.name/

Julius Bairaktaris (10):
  wifi: ath11k: free tx skbs through ieee80211_free_txskb()
  wifi: ath11k: report a dropped frame with its station
  wifi: ath11k: enable airtime queue limits
  wifi: ath11k: report the pending tx MSDU count in soc_dp_stats
  wifi: ath11k: report tx airtime and enable airtime fairness
  wifi: ath11k: schedule TXQs from the driver
  wifi: ath11k: run the TXQ scheduler on tx completion
  wifi: ath11k: charge received airtime to the station deficit
  wifi: ath11k: stop a scheduling round when the hardware is full
  wifi: ath11k: budget the tx completion handler

 drivers/net/wireless/ath/ath11k/core.c    |   1 +
 drivers/net/wireless/ath/ath11k/core.h    |   9 +
 drivers/net/wireless/ath/ath11k/debugfs.c |  10 +
 drivers/net/wireless/ath/ath11k/dp.c      |  11 +-
 drivers/net/wireless/ath/ath11k/dp.h      |   6 +-
 drivers/net/wireless/ath/ath11k/dp_rx.c   |  34 +++-
 drivers/net/wireless/ath/ath11k/dp_tx.c   | 229 ++++++++++++++++++++--
 drivers/net/wireless/ath/ath11k/dp_tx.h   |   7 +-
 drivers/net/wireless/ath/ath11k/mac.c     | 112 +++++++++--
 drivers/net/wireless/ath/ath11k/mac.h     |   1 +
 10 files changed, 383 insertions(+), 37 deletions(-)


base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
prerequisite-message-id: <20261021060725.242681-1-jtornosm@redhat.com>
prerequisite-patch-id: ff44eb6f1d673e75bc013e3ffc870d7d30252c17
prerequisite-patch-id: 2cde5e2a788f79e4b8c858a60ec11cd120b1b97e
prerequisite-patch-id: c86d3c9047c851f45b5d46398850c9d810d82258
-- 
2.53.0

