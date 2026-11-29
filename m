Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795963347;
	b=5qLqkUpS1/aKHoRvHH7HKJizt1TxhpXy03ktgc1xGa3W+ZoOb2SZhkcHYC65+/xna3eW
	 mfL4c+u+FBpGMOxslRIMR//IvA0hZOc7d0EDwTm3ttldRjZ6YiYObY9qZEHo3khH4TdQw
	 uZ9JEXenVe8WUC2W2k9++4wnlqBoiv+HEEhKiNo/KrQmOWIb/uQE3CqhWRyW9ZFU6U83J
	 EYvttbvRfJC4EyXrr2bAPG98rjOzYzFnWjbIzAVQkrE8wgLlfoy+pAw6qnODVIItkNe2g
	 fIacZygzRr0LcQmKZa2HenMnhuFKAs58gYqd78aNCE3U2zSjGO7nfJsqqWgxdrprAgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795963347;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=9f/z2yhiNf3PZqMCIdvc8gYTMMvS7ON0gZsoZrq1iq4=;
	b=qH9HWxzNmvQlU3zYg95EVNHeF8Xy2tGKlxJb6KkVD4IGwnU4jrsrlVsekhUTMylXcRh2
	 cVlaYl+WgiKzzy1xK0ser1pkJu7zEyiSWNHEfR/nxDAyZzs0rxED5WJtvSlKQ0gpciLLm
	 GLhAtyyrdd/rP3OXk9rdlYv7c2VwolHoEvnkd3X54EKeTdVzn0s4LHnPd+G7ggcRgl7mn
	 ZxfnZBhHNsP0EUy/+ZOtGPz4xnJVtUBBtIHPLHlSVeoA8H7U7q1z6fX3srf23yh++LLrJ
	 ftv3UEtSSJ0HYiD6KHGu7fJlgPTfZfaTpTEBL1IM3SD9mazQmRQec4w+xMWbY5Uu/rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wTUJSa22;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FF7606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:42:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90FF7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=wTUJSa22
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c4203bbb1e9so1597658966b.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:42:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1795963345; x=1796568145; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9f/z2yhiNf3PZqMCIdvc8gYTMMvS7ON0gZsoZrq1iq4=;
        b=wTUJSa22jZzWZPJOCRsqpnjGhRb8m3rkDxyCpmakpcy/lSoxviA0k+9okWoadDn2OJ
         eZ/cMvFUC83D0gUN7RmVZpdX7u8k9G8PSMTjppxm8FembK3ZZMqwxQ3THSNd9DL90pXs
         sBUVxjk1Sw2GKbX4VxBd7TTTM//gn7YZmTGFKA4r5aRoyJ0ND1SRy3btMnmOe6Y1cIjc
         5EQX0qWUf3Fn9sIAyVLdGKW4ykbwk2M8AKkpUvS7wc1v6oHLhPX6gcqPnimBN7iz/L5C
         YQYVuQ4/vLggtaXGhLuPp2KsK7o8QI2SkLp+40GJaNVLhCr22kZRsTo7QFMtOqgvKAZm
         8EWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795963345; x=1796568145;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9f/z2yhiNf3PZqMCIdvc8gYTMMvS7ON0gZsoZrq1iq4=;
        b=kLuZXhSlnXOQ8BTXts6+F0oo/blFUvi/6XiJ/pP57o0KhxHRgyAkmlmx++uOMAvcKi
         bpN904iaf+Lb6xDEBhxAMUvmAzPqCOiTLxp7bfbxKtEKEfOP3XdYWnFwIROAFL9wLBSh
         I1J5UJ6TLuLxRz0g0kEYHt1kamWf7WOv/u5LY3ysf/yGJ0JhgGh5NZpDh8ikyWxKnygt
         kq0p/RtkOfI94Ujo5+qqfeanF0p5qxlrTtsfpkTFooxuMa1BEPVpDZDtZPa7nyrzUdka
         fncPtrg1pJRtsf82zoRPLdoUSFnPcSfOy7jQ50VjGsXgygyKJO7djA9LFZE6/68meShq
         DZmw==
X-Forwarded-Encrypted: i=1; AL+hErFqZ6f3h8gQbMu5T30RBiiLopcKxfB+zSxWm1hAee7y6ooWupfWE+UaMRaJm5kgZm0oHFAa5tUHvmMXYcM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YNNtt1lonllavAZRSs179cBzfLdMN0WvaaFs9IqRYbHdXGyK9
	CM3w/22RgWF//KLUWdOuPFu+JXEIDoHhgX0PKIGX+dSdWUdQk5V+NGFnJCYbyf/lgw==
X-Gm-Gg: AZFdTZf4ZXjPyxuJo0crZWvRStuSWOOQlfKziZw4R0zUJmwramGhB5byZuiXkLXT0bP
	lXJQgOEGzvLmWy3LzRl6MqS0NAj0j4aS9EkZbcQmSOM7V5IxbTv2CWZo37B/8uvz7Ug/BBGSS2j
	AluB8Ce3PZN0ewMI/w6oW9U2ZHP68RcLH2fIeklVnnX+1aXy3ODyktf1++CBVGJDJDIW9xcVmza
	HORbTpLbGIJrOxbFoPzloO2OlDhGBA1j33kR1n824v6fq0gc5ZgjDtYLn1ScJBp7xeINFibUG1c
	QUmGKzdxCb+m5FBIC9pHzxmtL/iByTjC5xOq4e9v9JdzmHXxZansQvzT/MPZACm6bFLC4onYecD
	4wwthofXouDDLaQ6QjBvpBrEGjYSNchRmrhyTrfDDNtlUO/TySQ5DNU1Ok5NaeqOYLm68b42Mfc
	VqwhknzvrL8LDuoZTACryvpSd2KR9I8hJd0hwcDzungHMr9fnJ6w+WGXfieOzdRqw42JUNCRsuE
	KGMM/cHrRAcBDGaBIXcF6bhEHXqTfWPP08SCsHVLdPRwnKE0oavxSIhEMmuWX1By5Yg/MYjz1HJ
	PbXmsU2+kBkkoWke9yXAWyXu34RMticXq1oOtUW2ETUZZPFzDcOGaglPNjXnPGo23iAEWGWfwNz
	Mdd6YfI8Ow0haLGwJklS7nrQi8YwfTGDfExUAf3ozJYVhcnsXeYeuMv0qUH4Fi1YsSobeWdL9LI
	e8wlj3XnDN0OmYGYc5AUxP54X6T0oA33tknzFnriuW7ViFq6rorycAwTxbu3Q6cAKV4DELNhBO+
	NJA2sCtvDduP6knvDRlq6gXDq8kRj6ngPLRr8Myry4YcjmzaKiFI0s2ljwwow1wnO6Z1Pt1TuHW
	gwJ2g15KaTGt
X-Received: by 2002:a17:906:7fd3:b0:c2e:4292:d268 with SMTP id a640c23a62f3a-c513a5e272emr1895956766b.16.1795963344494;
        Sun, 29 Nov 2026 06:42:24 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([217.26.234.239])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ad01ae8sm1114653966b.9.2026.11.29.06.42.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:42:24 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	Felix Fietkau <nbd@nbd.name>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	Jose Ignacio Tornos Martinez <jtornosm@redhat.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>
Subject: [PATCH ath-next 0/3] wifi: mac80211/ath11k: AQL limits per station from its PPDUs
Date: Sun, 29 Nov 2026 15:42:16 +0100
Message-ID: <20261129144219.1443259-1-julius@bairaktaris.de>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mac80211 gives every station the same AQL limits, 5 ms low and 12 ms
high. On an AP, a station the AP is the bottleneck for then keeps about
12 ms of airtime queued in the firmware, and every frame to it waits
behind that queue. What the firmware needs queued to stay busy depends
on the station: about two of its PPDUs, plus the airtime that waits for
its TX completion to be reaped.

Patch 1 lets a driver set a station's limits in mac80211. Patch 2 keeps
a single low-rate PPDU from setting the rate mac80211 estimates airtime
from, which made AQL charge the frames after it many times their
airtime. Patch 3 has ath11k set each station's limit from the length of
its PPDUs and the charge per air time it measures.

Results on an IPQ8074 AP (firmware WLAN.HK.2.12-01460) with one
station the AP is the bottleneck for, under downlink TCP load: one-way
delay of a UDP probe to the station, 3 interleaved runs each, on
OpenWrt's versions of patches 2 and 3 set to this series' limits:

                   Mbit/s   probe delay median / p99 / p99.9
  default limits    83.8      11.4 / 25.2 / 32.6 ms
  this series       83.7      10.7 / 21.1 / 24.9 ms

p99 was lower in every run (20.6-21.1 ms against 24.3-27.2 ms). The
one-way delay includes the station's own retransmissions.

The series sits on the ath11k AQL series v7 [1] and on its base, José
Ignacio Tornos Martinez's TX flow control v8 1-3 [2]. Patch 1 is for
mac80211; 2 and 3 need it.

I used Claude (Anthropic) to help write these patches.

[1] https://lore.kernel.org/all/20261128234039.2255455-1-julius@bairaktaris.de/
[2] https://lore.kernel.org/all/20261021060725.242681-1-jtornosm@redhat.com/

Julius Bairaktaris (3):
  wifi: mac80211: let a driver set the AQL limits of a station
  wifi: ath11k: keep a lone low-rate PPDU from the rate given to
    mac80211
  wifi: ath11k: set the AQL limits of a station from its PPDUs

 drivers/net/wireless/ath/ath11k/core.h  |  38 +++++++
 drivers/net/wireless/ath/ath11k/dp_rx.c | 127 +++++++++++++++++++++++-
 drivers/net/wireless/ath/ath11k/dp_tx.c |   2 +-
 drivers/net/wireless/ath/ath11k/mac.c   |  47 +++++++++
 drivers/net/wireless/ath/ath11k/mac.h   |   2 +
 include/net/mac80211.h                  |  21 ++++
 net/mac80211/debugfs.c                  |  19 +++-
 net/mac80211/debugfs_sta.c              |   8 +-
 net/mac80211/sta_info.c                 |  37 +++++++
 net/mac80211/sta_info.h                 |   7 ++
 net/mac80211/tx.c                       |   4 +-
 11 files changed, 302 insertions(+), 10 deletions(-)


base-commit: 18d0bedbb5f0538396cb7f763ed9cd1dd69c5b23
prerequisite-message-id: <20261021060725.242681-1-jtornosm@redhat.com>
prerequisite-message-id: <20261128234039.2255455-1-julius@bairaktaris.de>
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
-- 
2.53.0

