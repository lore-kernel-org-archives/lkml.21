Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795912236;
	b=JeggU/1x461nMEckF/2ekbMSDMx4o+RSZwiSNux9kFJpKl3gErJmyFOfMTYAV1DxhTws
	 DhbwSjdJW1BrO/93OJNohcrm7441uYAfc4Wj4DSJZAsym6vbEIdmHIS84BJzv++UqppRE
	 Xwoyd+PT8giclXCtz3oyYnttwNr317xtKXDj95ykzEAEuTP76zQFVrDLCDT/MxyUNpsB4
	 Ouhjfi42nCZe5AlzxIGld9FyVVxnvthyCM9jahzyMFqg2ZhLN+YZBKZkrSC35jnm5mhzU
	 u+Uh3u3LGzcEs92xNb8Z6J5KAdjveMYy2gdCNaeCzP+Nfkzm6GWcanaqP0JJiLc99Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795912236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H5hzf07fzRxdmTX8qCI7flP9cuqxWjZR4lCpkO8ZEqY=;
	b=DZwjdREyCMUfU7JCQjeUX70AinmMTpPXFKacQLomJ+GE1PghU3abZg+E1Aj0SW9XZ9ju
	 vSUvT7uE0hTF6VT0sRWMXnvYwnWpDnOyqjmXrT0/X4oEbo/Emy03mvEXyvLexyFCq5Ell
	 On97ohoxu5Z7/O0GqeK5TPIJxKnXpYhUo0/Hh5ZgMOq6Y4iM4zwUazS6JTeGrbDcJXqst
	 eOmdNFTq0rFVxYw1IoCO/n7of/xe0txb1VlPc3whYTXrahYmBHn4NQEkov33IDNy6T4Fy
	 MqysJWfhVsxS2uzprAflX4Tl6M56mzYe1H0NFBG8Y49ekSMF04rb96zmWVbuvQ1rZ6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=o7ikquPz;
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB157606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 00:30:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB157606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=o7ikquPz
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c51d158acc6so320490066b.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 16:30:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795912233; x=1796517033; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=H5hzf07fzRxdmTX8qCI7flP9cuqxWjZR4lCpkO8ZEqY=;
        b=o7ikquPzfYKRiQkvwh9taQ74SMN3FQ8xWH7Hf4tgRpJcnhiSSs92QO9oXTve4w4SSv
         WubAAg5ck3HI5h44/Cc4y2mJ3BcUuxB9C6nCXF3SSp4sqMjBjgTIWOBuPxSZccc/8kLC
         KCAG36MblqCet/bZCT0W9I8vSdvwMosprfv5WKNZvYOZuqcPdw7hqJaMvGiJQkXzJWGR
         FyYnlMLKIDeDDX81yp3A/xVBSaNfPaDx7DNXq1yPY75oBcQMIMqC2QeA8yl7HYXbdk1z
         RBFtpSA6e4O8aQgR7hzdwzRjCFHRCMysU0DY7PnQWu+SfOoLdUW8r6WEyC91OtMBhbwQ
         zUxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795912233; x=1796517033;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H5hzf07fzRxdmTX8qCI7flP9cuqxWjZR4lCpkO8ZEqY=;
        b=sk/YyUuhFoaJlM6K66mGeW6EwHVDuxUIvsW1fOF5cK/HyYZtLLdk8/M4otiHv2ZQdZ
         cyLOsnj6OBlfQXy5PchzZFmdYENPNMqe4QTllHFX7xBFNVvUuEL+q7ZmZoPXp8xES0Ws
         J9DUOF5ZVttsArlzPpLFFlGjYo5aCW9CO9bgJlXuV80Lvzlv3kW/z0NgJRgX+UJZ8VMS
         AF9OxvnRXB9y6cuCjCuYQXqRWgwPYQHGYMVGeTpZ667ER5jO0z3t+z3ebtI4uGcWfYju
         8pdp8sQWM9fvaDgEOHuXKIc017rcLbXZ+KwMh5OY0sD7qwLlTPSvc6P1F+hnRiIxrd4C
         auQQ==
X-Forwarded-Encrypted: i=1; AL+hErHxHRmGvBT+cP/MldTvbGqDoOCrcE6duX6KXqXMSFUhdnlDTiZcDllTJN3EfS7nrXgcLZ4HmYTlkmiubow=@vger.kernel.org
X-Gm-Message-State: APuU4Z/srnzgMU23dU8ECQkfPwQXsFCW1w3vUsvwpHSlz5IuFdb5aVaq
	EtbAwlGktoMbqWYRdJZI7nk43sLbh7rRp9KLyR5XWrSFXZ2eFaEgQk2SgF8fIjxtnQ==
X-Gm-Gg: AZFdTZczfIybeAS1UQipgqlxTwuSLtjwt4xCfaLDACtj6JZ9/nA+9edxBPKolJWdyrI
	Q44jfi+Jj20G+67+B+KbnO9q2ZRLIgWjiMifDeeGY0+OzI0Gq5eEaL8EUO8WbR0DufICtN462UM
	4rDqAzNkPqAPbfcc3OoZ7VlfAwBsSz4PyCFx3oqyI/zWmpw/JCvM5y+M1gNwMTMqF8zLm1Q762r
	Nh04xVowOj79V0jtAiFBYYll8CG8teq1Qr5ye0AV1pA3MfG5YIsw4qceikafVFtyE611gOkLXMI
	W6orC4445tWSpi30YYUds+x9drMtUOpKlM+xjvSXzrWbXQo5auHjthpw4nII/qUjhi4Vrsj2PmF
	2dpIvpT473NN8xBTRSsQfg/Vfd6SKGCmjCfaNiDyzdK/LvF1hSi5hhNGwrpqChmJRdMUCgEbO6y
	tePitFkYZ29VWRkE3U65+ygXElK1K0PEbpeemr6CdlwCpfL+G5DKJdXGd+8PcMNUBXpqPKQpPG+
	xZpgx3zze1VeGNXVTH6SDasqky3bsEkzR3Zq1GpVmLMMmX13MUhUAM2rvdhCevTgceXEOLmVy5r
	mf2lEcuIBjeeyI6fMPc98+sTcMYG1kFcwtj5y4bxUnWyX3rE3UUH/6bvERAzzi5R3LBo96imY4J
	oH3NTir7Jrj2TIrWXZ/jJVIpWW4jZDXmH0Tm6qjfnf3FG0iCpf6lOGjrhWGTr5BC0d8ebsFZxrJ
	jjuJoKgqVr1vbqNe016coHi7MC61nHlgkHALYAUtNjNiw8P6DKp9z67GLNW/QlfkdHplR6ejxag
	bFu+XU3dtI1gXY9c4jb47+W/8qh4okbQQszHH94l+naFmeKNVPZ2a8BWxCrQimrP/zIcPSuRvpR
	a5RfSe0e3q4l
X-Received: by 2002:a17:906:2707:b0:c51:2064:1958 with SMTP id a640c23a62f3a-c513a39efe6mr2091113866b.2.1795912233228;
        Sat, 28 Nov 2026 16:30:33 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb1ca4ff7bsm5891713a12.8.2026.11.28.16.30.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 16:30:32 -0800 (PST)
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
	quic_vnaralas@quicinc.com,
	yaojiale02@163.com
Subject: [PATCH ath-next v2 0/9] wifi: ath11k: hardware TSO and scatter-gather with Ethernet encapsulation
Date: Sun, 29 Nov 2026 01:30:26 +0100
Message-ID: <20261129003035.214349-1-julius@bairaktaris.de>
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

This depends on Jose Ignacio Tornos Martinez's TX flow control series
[1], patches 1-3, on v7 of my airtime queue limits series [2], and on
v2 of my mac80211 series [3], whose patch 4 adds the encap features
patch 6 sets; base-commit and prerequisites below.

v1 was tested on a Xiaomi AX3600 (IPQ8074 hw2.0, firmware
WLAN.HK.2.12-01460) as an AP with Ethernet encap, on OpenWrt's 6.18
kernel with wireless backports 7.2 and further ath11k receive changes,
with routed and bridged TCP over IPv4 and IPv6 to one HE160 station, 3
runs per cell. Over a full run of the eight cells the TCL segmented
2,609,390 batches of 14,450,235 segments, and none was segmented in
software. Forwarded UDP saw no loss, and the kernel log stayed clean.

I used Claude (Anthropic) to help write these patches.

Changes in v2:
 - rebased onto ath-next 18d0bedbb5f0, airtime queue limits v7 [2] and
   mac80211 v2 [3]; v1 sat on a mac80211 patch that returned the airtime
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
[3] https://lore.kernel.org/all/20261128160335.1815537-1-julius@bairaktaris.de/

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


base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
prerequisite-message-id: <20261021060725.242681-1-jtornosm@redhat.com>
prerequisite-message-id: <20261128234039.2255455-1-julius@bairaktaris.de>
prerequisite-message-id: <20261128160335.1815537-1-julius@bairaktaris.de>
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
prerequisite-patch-id: 8d56af8bc8c0fc1828bf58ef3f7960e448f95463
prerequisite-patch-id: 66bc7e41834694d916ce81abb35483d65edb7005
prerequisite-patch-id: fbf304f07f5939251fd931109bdc54f3990e12d5
prerequisite-patch-id: 74e497d16ff6eb7011fae616dc937b6bf8ee1687
-- 
2.53.0

