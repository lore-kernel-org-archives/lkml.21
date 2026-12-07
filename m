Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612537;
	b=hlBhwAGepWHa1yHf54uuEOspfhluBeZsQtSjUClYefzNi3hVRESmjHA5zvIDT1dgTLbg
	 LBu7eNcH+DQc79N9KgTj3CoHF5OYEbdNdtrqLJ5u0TdTmqxSUEb7GJJ2HmSx5Uw1xbH0c
	 CebwdxsZVmaP9rOlQbSaLUKuUEYwnQ23MS8+TcKu87iEkpzDwSHZQRiJhwOLlxSSuL9Yd
	 IJMevqq2N3FgPRCT4pd23bGxyHJBfyB1cZHVoclOOhyEtx3EFP6KrVI4IOl7Dymq2dIO/
	 imMDOCIyXW34r81fhm6w4FgVVuc/3i5KRd5tdUTlZVmg3O5V35QihN9ogtVsIYJps+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=W/AruWAD0A12HXb1BxXUJeME5dAW95w//NfiqQVgAeM=;
	b=VjMOKWjhUoC+WRDNLkiYpXPAxykHkTTzXsKH6Zzeau560isQLdaJMB5kUg0QRHv5pZiH
	 INPNX0Xaon3Uct8WySUFkPlKpaIPv0vHaGNl6p5aNFcbVylY/+UF8JWjET4VLgZMrIg5V
	 J+7pT7E5LbFZOglQ68S6n6jh8PKaa0LoTJ6bdkqITxJu+8Ov+4+YlyWPLTbmnqwS+jcXz
	 7xTOxbEGaVCm2ZLTZgLQsToDea96ENcHwOp2N5x+G7kr6bVy5pO3foHqtA8cNB35xbLns
	 W2ClDkzdwpqQlpH6YjN4MqKPtD7fJJZ7ofGnfep5wwJYFlq8RaxztMP0lLrDXBQkURg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=IYoSyme7;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B651606A322
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 03:02:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B651606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=IYoSyme7
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5552e47aa3so74292666b.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 19:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796612535; x=1797217335; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=W/AruWAD0A12HXb1BxXUJeME5dAW95w//NfiqQVgAeM=;
        b=IYoSyme7ZC11hQyJ80kIkye9obDU07g4eLMnjxTorLrDLxvKf+RU+0tdCBQJi9TSs1
         rB6IbaonGK/pFB1x7DjfuTz51bZUdB9hDFIwdfp1FcK/Lrz3+Iqhe6t8ZN0V5ekK60v7
         tlFbTB6fw30O32Lc3e/TnqiDcCF4sL811nLuDmleCZjF1ZBDcYvfuRq8xTc5WNlE9JSS
         Ar3ds7qXEegMgNrzqzMZ6LIEtQJOEjAorEl8yTRLBB9glMVhnu7C3GYyjzUbwKlQMHr9
         TT8Nuditj1zdOSYiQTWr1yyue6mZo+2zqQu9neniv/IuC9awTbDpnAXAqRDntJ36Zq11
         XTvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796612535; x=1797217335;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=W/AruWAD0A12HXb1BxXUJeME5dAW95w//NfiqQVgAeM=;
        b=WxFzfM0V1Aokb421pB2kTMxdP+MbKCXCtTiAlM6R9XyZAyGIl8Aqs0q89sPqjA+dH4
         MIo2yT1vG5EMfd7Nd3rE9D99KE3hgRDhZSiOIblE7EDkI1dZZihdPkUx9lZ4+P1uALFv
         hAdFV/8fF2QAAtmEbilFtQMVloiAyJIP/b8ASXc8C6uF2SvMIltQNgAiYlrNZQoy6qSd
         h6T2CfuoP7C40c3OspF75NWPXcu9wqYb82cmQ60vkZMeaKM0Us2i04Rh9inLHirvsBT8
         OfgIUpX5agbOTAQTplcvK4oERvrMoZ059XuRygzRB9qPpN0BXVsgb7nQSJCJtgMQu6AO
         mpXw==
X-Forwarded-Encrypted: i=1; AL+hErE21syFYvWSl5tKA529gAneWv7Oxnfjy92f6oc/gTgwZPV8AhBSyf5qyV4ALEUyLUPi2iakC28JSMQ6D8U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+gwhlVqhJC6zHPWv6Ij4IRfanoCVMvh8HYCww24hOkILAtNMgk
	G3czsnXsSUIABPHvQQqOc+VOOG0BctdPFulb0uU/AQUThwV9uecNTdSDRMVzreGJFA==
X-Gm-Gg: AZFdTZew7De6UtH5x9AJLG7qwFyb6vz48rmgGBr8XmWFNb6NEhZt9SQNVAdt1AGK3J7
	EueWInDebIhs3NU9ptBmGZtzJ0RcJWO3YcpQwL5EYlG3WlQ+oPT+weUY1bZ01gOL3fGnmAcuvHp
	0fhf7mqjXs3R0V+yYVKW6VsLez2MJ6E1B+5w2VuxQofQr0fdi7V/QPL+EBXyJvaG3tnfcRWIzQr
	IEUAanBYKpe6wpzvA8r1Hzpg5IrIAtBRZDwf1Le6F87VM/kHpFuuUCLMBeWHB230ecBzPHe51E5
	He8VbAhcp7vJtxOTI1Vrs+nBngH5IXi8f4Kg5mojk97/Jx63KGtK48OdoEWvAgWnj0e7OqzuErF
	JrF1hOtAt+HlTInVanhLqbLSX+27iAXA5eN7g36Tse6ieUYauSvzMlPOqqIYI72QLtmYcllo7Dn
	rNs8RMbwm+CLWcHuN4qxvAdjnw0ViDmCN8TtlnLtMcuYaaPahJ8FP9MQAyh3l9CifDRKuOH7iwO
	4utkZ0kNroG0dRJ0GyQ0vlUUcDtsNpW8nnCY7ysacZc4ef5fPfLy623s8LzVsnZiNpP3mDfftjx
	71nLpvJ0R4ZTAI9YNEfm7ozTR34Qb3CtLWctVWZJaIGxQp20mTboy/xqC5lxz/5Lvd6WA6Mzj5R
	SS+/h+JngjtwexmCSOy92c/czOMDjxagT787l1rULRcq1sN9U4qrHKllcZDKKq1Crjkg+FgXZjc
	RUMrHDkm411eabKUGDxHuQFJ1Ex0qUy4S5y4B4G5lecby89DevQRKAlT5ICPHAwUStzcPh/5KSi
	7pQwc+Gp7sumh6yNTmcUQG9VvN474dPw3FWbbAdwtEp+kXI8Q6jOW5VxfrYmP/Pvor3vELVBNCW
	roUFZmF4wTo=
X-Received: by 2002:a17:906:9f87:b0:c2d:c247:5400 with SMTP id a640c23a62f3a-c52624bf6aemr543365266b.27.1796612534980;
        Sun, 06 Dec 2026 19:02:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b64bf15sm386684666b.75.2026.12.06.19.02.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 19:02:13 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Johannes Berg <johannes@sipsolutions.net>,
	Felix Fietkau <nbd@nbd.name>,
	rameshkumar.sundaram@oss.qualcomm.com,
	vasanthakumar.thiagarajan@oss.qualcomm.com,
	miaoqing.pan@oss.qualcomm.com,
	mr.nuke.me@gmail.com,
	rosenp@gmail.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v3 0/9] wifi: ath11k: hardware TSO and scatter-gather with Ethernet encapsulation
Date: Mon,  7 Dec 2026 04:02:04 +0100
Message-ID: <20261207030213.849855-1-julius@bairaktaris.de>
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

With TSO from this series, a TCP download from an IPQ8074 AP to one
HE160 station takes 15 % of the four CPU cores instead of 21 % (routed)
to 32 % (bridged), at the same throughput of about 930 Mbit/s.

With Ethernet encap, the TCL of IPQ8074 can send a TCP batch from MSDU
extension descriptors: one descriptor per segment lists the shared
headers and the segment's payload, and the TCL writes the IP length, IP
ID, TCP sequence number, flags and checksums into each segment. This
series uses that for TSO and scatter-gather.

Patches 1 to 4 rework the TX path the series builds on: completions
freed and their peers looked up once per run, the TCL ring taken once
per dequeue run, TXQs pushed from BH work after the receive poll, and
the TX buffer ids kept in a table. Patch 5 sends TCP batches and frames
with fragments from extension descriptors, patch 6 offers SG, TSO and
TSO6 through the mac80211 encap features, and patch 7 takes batches of
up to 64 segments, as GRO builds them on a forwarding path. Patches 8
and 9 take work out of each segment's completion.

Only IPQ8074 sets hw_params.tx_tso, the chip this ran on; Qualcomm's
open-source WLAN host driver on CodeLinaro uses one layout of this
descriptor for the whole hardware generation, and each further chip
needs its own run before its flag is set. TSO and SG take effect only in
Ethernet mode, frame_mode=2.

On a Xiaomi AX3600 (IPQ8074, four Cortex-A53, 5 GHz HE160) running
OpenWrt's 7.3 kernel with wireless backports that carry this series,
its prerequisites and further datapath changes of mine, frame_mode=2, one
HE160 station with 4 TCP streams, TSO and SG switched off and on with
ethtool on the AP's netdev, 3 runs per cell, arms interleaved, means:

                        Mbit/s      % of four cores   busiest core %
                       off   on       off    on        off    on
  routed down, IPv4    937   942      21.4   15.6      38.7   27.9
  routed down, IPv6    933   922      21.1   15.3      38.1   24.9
  bridged down, IPv4   938   926      32.1   14.7      50.5   26.8
  bridged down, IPv6   930   921      29.8   14.7      60.0   23.4
  routed up, IPv4      885   883      19.8   21.4      30.4   26.7
  routed up, IPv6      879   887      20.9   20.5      31.0   29.7
  bridged up, IPv4     879   881      21.7   23.0      33.6   31.5
  bridged up, IPv6     873   868      22.7   22.4      30.6   33.2

The CPU share is the time idle-priority loops, one per core, lose
against an idle reference. In every run with TSO on the counter of
batches segmented by the TCL rose, and with it off it stayed flat. In
the upload cells the AP sends only ACKs; they are the control and stay
within the run-to-run spread.

Latency under a routed 8-stream download at 943-947 Mbit/s, a 10 ms
UDP probe across the Wi-Fi hop, rise over idle (3 runs each): median
0.6 ms with and without TSO, p99 2.8 and 2.9 ms. p99.9 was 5.2 and
5.8 ms in two runs with TSO and 48.8 ms in the third, which had one
episode of failed transmissions at a lower rate; without TSO it was
5.2 to 13.1 ms.

This depends on Jose Ignacio Tornos Martinez's TX flow control series
[1], patches 1-3, on v7 of my airtime queue limits series [2], and on
v3 of my mac80211 series [3], whose patch 5 adds the encap features
patch 6 sets; base-commit and prerequisites below.

I used Claude (Anthropic) to help write these patches.

Changes in v3:
 - rebased onto ath-next 68963d5cbe90 and mac80211 v3 [3]; no code
   change. mac80211 v3 accepts only TCP segmentation offloads in the
   encap features, segments a GSO frame without a station under AQL
   (ath11k sets no IEEE80211_OFFLOAD_ENCAP_MCAST, so none reaches it),
   and segments a frame only when netif_needs_gso() says so.
 - cover: TSO and SG on and off with ethtool on the AP's netdev,
   3 runs per cell
 - v2: https://lore.kernel.org/all/20261129003035.214349-1-julius@bairaktaris.de/

Changes in v2:
 - rebased onto ath-next 18d0bedbb5f0, airtime queue limits v7 [2] and
   mac80211 v2; v1 sat on a mac80211 patch that returned the airtime
   of a freed encap frame, which is withdrawn, and patch 2 of [2] does
   that in the driver instead
 - patch 5: the frames it drops (a batch that cannot be segmented in
   software, a software segment ath11k_dp_tx() refuses, a frame with
   fragments that cannot be made linear) go back to mac80211 through
   ath11k_dp_tx_drop() with their station, as the other dropped encap
   frames do with [2]; ieee80211_free_txskb() kept their airtime
   charge with the station. Found while rebasing onto [2].
 - patch 6: commit message: mac80211 v2 sets the encap features on every
   netdev and takes them away from frames sent without encap, and the
   AQL segmentation applies because [2] enables AQL
 - patches 4 and 5: commit message paragraphs moved above the trailers
 - v1: https://lore.kernel.org/all/20261122181213.1016590-1-julius@bairaktaris.de/

[1] https://lore.kernel.org/all/20261021060725.242681-1-jtornosm@redhat.com/
[2] https://lore.kernel.org/all/20261128234039.2255455-1-julius@bairaktaris.de/
[3] https://lore.kernel.org/all/20261206213433.2093409-1-julius@bairaktaris.de/

Julius Bairaktaris (9):
  wifi: ath11k: batch TX completion frees and peer lookups
  wifi: ath11k: fill the TCL ring once per dequeue run
  wifi: ath11k: push TXQs from BH work
  wifi: ath11k: replace the TX buffer IDR with a table
  wifi: ath11k: let the TCL segment TCP batches
  wifi: ath11k: offer scatter-gather and TSO with Ethernet encap
  wifi: ath11k: take TCP batches as long as GRO builds them
  wifi: ath11k: give an extension descriptor the number of its buffer id
  wifi: ath11k: count the segments of a TX batch without an atomic

 drivers/net/wireless/ath/ath11k/core.c     |   1 +
 drivers/net/wireless/ath/ath11k/core.h     |  22 +
 drivers/net/wireless/ath/ath11k/debugfs.c  |   7 +
 drivers/net/wireless/ath/ath11k/dp.c       |  30 +-
 drivers/net/wireless/ath/ath11k/dp.h       |  54 +-
 drivers/net/wireless/ath/ath11k/dp_tx.c    | 981 +++++++++++++++++++--
 drivers/net/wireless/ath/ath11k/dp_tx.h    |  16 +-
 drivers/net/wireless/ath/ath11k/hal_desc.h |  46 +
 drivers/net/wireless/ath/ath11k/hw.h       |   1 +
 drivers/net/wireless/ath/ath11k/mac.c      | 157 +++-
 10 files changed, 1167 insertions(+), 148 deletions(-)


base-commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c
prerequisite-message-id: <20261021060725.242681-1-jtornosm@redhat.com>
prerequisite-message-id: <20261128234039.2255455-1-julius@bairaktaris.de>
prerequisite-message-id: <20261206213433.2093409-1-julius@bairaktaris.de>
prerequisite-patch-id: ff44eb6f1d673e75bc013e3ffc870d7d30252c17
prerequisite-patch-id: 2cde5e2a788f79e4b8c858a60ec11cd120b1b97e
prerequisite-patch-id: c86d3c9047c851f45b5d46398850c9d810d82258
prerequisite-patch-id: c3c9a2d5971c3e294bbef307df3befb0ff6678fd
prerequisite-patch-id: 46edfde76690d68785bc79ce81641524dcfffb4b
prerequisite-patch-id: 013f4003b682991301e1f6e4c381b30ba7ef38c7
prerequisite-patch-id: a3d4787acbb5c0739313b5f098bfb19add947ba7
prerequisite-patch-id: 0118167889d6928ea3b7922b59cd92c629d8ee1a
prerequisite-patch-id: f04db5549c465332f7abd795b0b3ed0984ca3444
prerequisite-patch-id: e4fd4524faccfc5c605a649903acb239d6b0a1dd
prerequisite-patch-id: 46dda0c1aa2552cbd23ab02fc8478d76bc8c8e99
prerequisite-patch-id: 2119096a59fa9de3cb57d63d6175874715068121
prerequisite-patch-id: 9532ca6465e7ec842bfb9e1e515acfa1cc49e860
prerequisite-patch-id: 0be0cf33cd3fa94f694f568603c1c59a433add1b
prerequisite-patch-id: fdbf9387c4946c9c2ebcf955674e07650fcd2291
prerequisite-patch-id: 827f1fc874ddd87e0d3bd762edfad197dadf1789
prerequisite-patch-id: e311dba3c3c6fcebf476270766af12752e88cb40
prerequisite-patch-id: 12dc7502adbe30b731f86554bc3d6ae2d7093e70
prerequisite-patch-id: 66bc7e41834694d916ce81abb35483d65edb7005
prerequisite-patch-id: fbf304f07f5939251fd931109bdc54f3990e12d5
prerequisite-patch-id: 74e497d16ff6eb7011fae616dc937b6bf8ee1687
-- 
2.53.0

