Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628477;
	b=rJRoGIWoMaerAqav7MCobIfOx29tABiqmlHB21kcYGavpxM2B/gX4XxdQhDOEN5kGB2B
	 UbgfJpaOcAhb0jynP8FUPEu9wy1x4uZ3c3RUd5XXra+3PRl4sqdks0t7lKbqMVluXonRY
	 g0+4vD9zeXM8N9tTsW9y99uaok6YMXEpFZaLrJqL0sWtrdiWgCZdvXMFWxmwH+bUNZr9a
	 V9GIsFqYb7GvChuAN4HoLXyfR+Nf54qw5x97Y+xGcPIveOb6CWpY17U7EYNvCmqnUbFAr
	 4KqBi8XnJ6gkqUnb81f+mRxE40SXeiSSSSfyGzJvbWyEKF5ibqyCFsXCNg1nwZbwDKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YNWFMwjKRmeO9iE38LOxSEXfXqBVWatANDl2CWBcrxc=;
	b=NcP98fqVLgUG5feaHSwPStVQC3ezzgFvMtGj8iLkAip4I4SWO6poMJnTQKz/dy1vODzE
	 FK3bgDZdtDp3dWgtWGRm3ZVtngj64Akl8pZq4OI5+nVHI33p/AjKLiaR1I9ZMAVOaUDPb
	 mhWgWaHP+BUwA/wF7Iyu1tKSe9itx1by/Gp57vRAz48b0GnPdDPCXKb9Gy3I+eF0cqcI7
	 ycxOK0x+PsQD4+9Lc1cexkIzQolu9nVcn8zmd4qSWO6y3sw8NeQORfhT64ht8S3pa93xA
	 LM6GdgFMtccQmhrFCqIkZmrFvSJesnsw7dvrmip4PBtCNFkBxq8HEtAXknZuadknoBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rG8zhwnL;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47742606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 07:27:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47742606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=rG8zhwnL
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c5273da69b9so347814666b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 23:27:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796628475; x=1797233275; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YNWFMwjKRmeO9iE38LOxSEXfXqBVWatANDl2CWBcrxc=;
        b=rG8zhwnLm5YY27VxpYEKgKR/lrJgtAsNSmFnS6tF2rMHp7qrc6FNCgdNtj5in52ucB
         XXbvx/Nr5HQnIta3IbEBs2F6HV1EMJaZ1Eaxd1Uzn6YaL/nrl7YDd9m6qLbqWUUQaAqf
         2wuMY5QKX5YVC/EqW5qItNxM1V47mOi89dv4vBzkbScU2e67UmNIlaV4x9Rkec3TtwwI
         s6bIKxM/ksxs5ftYKilaxScKmewJGm/wfiij8y0398lx6eAGIPiqQI3b0G4vcpSpEECB
         ZtGaCA7npeatMxmlNOKZJGZn96qq3F4kqqMXWcYIWnRvzRr6l4KX0ZzT85KB+FO1+Qmn
         LWkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796628475; x=1797233275;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YNWFMwjKRmeO9iE38LOxSEXfXqBVWatANDl2CWBcrxc=;
        b=Oa0O9aVJldr7wTWXUbsUPDzF5Zt4Z+ikPd5qU76x1Pf6vbsEW5P/Bnuv8UvXp2k2MX
         oDmLdtVbUUsmyjNaK+UYBXCO+KJHgZm6VENnhRtuYTTWfmxEYu1eQ3zyzLViAIf/U9tO
         THLxijWNF/dz6bn9pWJMJpft8zYSifYpTrm2aPQoRjuhdi7DNZVA1R957BnN37LcX2Bj
         LIMGzGGqWZiIg5OD8toHll5WSD5Q2A6UQGzNK7QPnXSE9g8HREoaw9+is1+DXzdlj1OV
         ioIsmDILKEfBJnwvOEQEqAxyNUtAENROxUvitOvCgtYgKARzJtE9K+zLtO1k/UtmvDHl
         JCgg==
X-Forwarded-Encrypted: i=1; AL+hErHQgn7AdciQHSN3/L4T+X517UovizoEccX1ciAe5R1X9lQYDu4bAYAxHW9JPcfnwoGFFydOgTO7LlL16GE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MraoHXESj01AEWR67N/Uy1hpH+003AnhyZbZ9xr2P+fT6Kiqt
	k+oRtoNFnY0s5nIS55IKVlo3Fao6A9f80/fjaFcF0XlGrLRFU4v17IHe5vOH844+UA==
X-Gm-Gg: AZFdTZfsuWykYbSp2/n/iBz3T4L+XuBcFr2egvaho3FApg55JRIKpAu9N0UEQh8u3V2
	X5tD+eI7tybutHYvIPXZYUEH6e3VyWkpXBupa0g39b21LL90VPkK2/XYSkKruRCLCIZ5wIhkjPL
	qlD7lk013fAUICpqWCMd26d6+VKpo9YtCTJoCI+xJdDgXLyW1SzromUWInDtWfK4b9oJXJPt/6P
	SEHVPeQch18eVO52R8gQAZFYlsbb8QDc4R0uhgQj8LW7J5Pkj9nQU9KKJd2WkLlN8py8DqxjZF8
	DvYwqnMDx5eW81IZ/HwkpasuWuoc0yRmXB3Iplc3YbHHinq/sopt0VYzhrsbB4kQKrC6NcJNlDd
	rDjT5Y09uLNU3wTdH9WuiLKz7NZreGl1wbb/qeIeSTnTIi9hnqbkzCdII/UkQo7UalPelnJyOYD
	/9tzjzzHD2B6iGgcxe8460sfSo1iLPG/Qlohm+ENK04Oohjw8s/wgOb5vEeZnrVlwttqDRsCR4s
	91uQmd8xgmR+K//VA1hF2lI+6ZskArD0OZdABTw1egbKy/uLRU4ux82X4vafEWAuclC2ihtki1S
	TsC3/7pB8CJnSLN/Nef+cnVPv3FtJz/rEamh95ksznlzFEz/3rA+jdCMD2bwM9u+HetQpSs9l53
	6pp6Hsrf8Fgf9sW9OYYzehNydG78UhiA9aeCaWPAPujN+xsfulj0auEFLziqyGhAvYAu5dw8pVl
	uc4Pz9bdNZIBlSaAdAkcY6Bf9HVVePsXz9IfMRaNg2Pee91q2Pp6Ts2xP4Eq2XKz7Fk+naQwakC
	biOeWWUafc1fmuu2t/OUDoW1V5MBppwB/vcCGg1vr4g/zK5BYetKTTcrKm6fJzUhy0kNEz8WKaT
	ID2AgolSuhsW1Cfi8KFQ6HM+ZkNph+jpQSHlKDKXaNk=
X-Received: by 2002:a17:906:8e17:b0:c52:5ee1:f30 with SMTP id a640c23a62f3a-c526252226emr575410666b.48.1796628474611;
        Sun, 06 Dec 2026 23:27:54 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff0c6.dip0.t-ipconnect.de. [84.175.240.198])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm400830366b.6.2026.12.06.23.27.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 23:27:54 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Praneesh P <praneesh.p@oss.qualcomm.com>,
	Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
	Mark Ruvald Pedersen <wabsie@gmail.com>,
	Rosen Penev <rosenp@gmail.com>
Subject: [PATCH ath-next v2 00/10] wifi: ath11k: cut the per-packet cost of the RX path
Date: Mon,  7 Dec 2026 08:27:41 +0100
Message-ID: <20261207072751.1536114-1-julius@bairaktaris.de>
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

On a Xiaomi AX3600 (IPQ8074) access point with one HE160 station sending
TCP at 833-862 Mbit/s, this series lowers the share of the four CPU
cores the traffic takes from 33.0 to 27.6 % bridged and from 33.7 to
27.6 % routed over IPv4, and from 32.8 to 27.7 % bridged over IPv6
(3 runs per cell). Routed over IPv6 (31.2 to 27.9 %) and where the
station receives, the change is within the spread between runs.

The ath11k RX path spends a part of its time per received frame on work
that the hardware or a cheaper structure already provides: an allocation,
a DMA map and unmap and an IDR walk per buffer, a peer lookup done twice,
a cache invalidation per ring entry and per full buffer, bottom-half
toggles inside a region that already has them off, PPDU stats TLVs nobody
parses, and a flow hash computed again in software. This series removes
these one at a time:

1-2 give the refill ring a page_pool and replace the buffer IDR with a
    table of ids;
3   asks the firmware only for the PPDU stats TLVs the driver parses;
4   sets the skb hash from the receive engine's Toeplitz hash;
5-6 sync the new entries of a cached ring once per head read and
    prefetch the buffers of the entries ahead (cached rings only, that is
    IPQ8074, IPQ6018, QCN9074 and IPQ5018);
7   looks the peer of an MSDU up once;
8   drops a nested bottom-half disable in the reap and refill loops;
9   invalidates only the part of a page pool buffer the device wrote;
10  takes the buffer table lock once per chunk of refill buffers.

None of them changes interrupt placement or adds work on another CPU;
each takes work away from the CPU that already handles the frame.

Setup: Xiaomi AX3600 (IPQ8074 hw2.0, firmware
WLAN.HK.2.9.0.1-02146-QCAHKSWPL_SILICONZ-1) running OpenWrt's wireless
backports with the RX fixes, against the same build without this
series; one HE160 station, TCP, 3 runs per cell, v1 of the series. "up"
is the station sending. The CPU share is the time idle-priority
spinners lose on each core, with its standard deviation over the runs;
the busiest core is the mean over the runs of the most loaded core.

                     Mbit/s      CPU % of 4 cores        busiest core %
                     before after before      after       before after
  bridged up   IPv4   857   858  33.0 (1.7)  27.6 (0.9)     48    54
  bridged up   IPv6   846   833  32.8 (1.0)  27.7 (0.2)     49    50
  routed up    IPv4   836   862  33.7 (0.8)  27.6 (0.9)     30    47
  routed up    IPv6   833   842  31.2 (3.0)  27.9 (0.7)     60    61
  bridged down IPv4   899   914  34.6 (2.0)  33.7 (0.5)     82    77
  bridged down IPv6   878   907  34.7 (1.8)  33.3 (2.2)     66    66
  routed down  IPv4   910   937  30.5 (0.4)  29.6 (1.3)     68    74
  routed down  IPv6   897   909  28.8 (1.3)  29.7 (0.8)     56    61

In the bridged uploads and the routed IPv4 upload the drop is several
times the spread between runs; in the routed IPv6 upload and in the
downloads, where the change is between -1.4 and +0.8 points, it is
within it. Switching pktlog (lite and full) and the extended TX stats
on and off, adding and removing a monitor interface on both radios, and
unloading and reloading the modules left traffic and dmesg clean.

The profile shares in the commit messages come from perf on the same
access point, one station at 850-900 Mbit/s TCP, one run each, with
OpenWrt's version of these patches.

The series applies on top of the RX fixes v4 [1]: 1/10 and 9/10 build
on the ath11k_dp_rx_unmap_buf() its 10/14 adds, and 4/10 uses the MSDU
start accessor of its 1/14.

Changes in v2:
- Rebased on ath-next 68963d5cbe90 and the RX fixes v4 (v1 was on their
  v1). 1/10 and 9/10 add the page pool case to the unmap helper of the
  RX fixes, so a reinjected frame that is not from the pool keeps the
  DMA_BIDIRECTIONAL mapping they give it.
- 4/10: a raw A-MSDU gets no skb hash; mac80211 splits it into
  subframes that all keep the hash of the first.
- 7/10: a frame whose peer is still looked up at delivery prints the
  peer address the RX fixes copy under base_lock.
- Tested-on: separated from the other tags by a blank line.
- The cover gives the throughput and the busiest core beside the CPU
  share.
- v1: https://lore.kernel.org/all/20261123134137.718575-1-julius@bairaktaris.de/

[1] https://lore.kernel.org/all/20261206164412.2654357-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (10):
  wifi: ath11k: use page_pool for the RX refill ring
  wifi: ath11k: replace the RX buffer IDR with a table
  wifi: ath11k: request only the PPDU stats TLVs it reads
  wifi: ath11k: set the skb hash of a received frame from the hardware
  wifi: ath11k: sync a cached ring's new entries once per head read
  wifi: ath11k: prefetch the buffers of the REO entries ahead of their
    reap
  wifi: ath11k: look the peer of a received MSDU up once
  wifi: ath11k: take the refill buffer lock without a second BH disable
  wifi: ath11k: hand the CPU only the part of a REO buffer the device
    wrote
  wifi: ath11k: give the refill buffers their ids a chunk at a time

 drivers/net/wireless/ath/ath11k/Kconfig   |   1 +
 drivers/net/wireless/ath/ath11k/core.h    |   5 +
 drivers/net/wireless/ath/ath11k/debugfs.c |  15 +-
 drivers/net/wireless/ath/ath11k/debugfs.h |  10 +
 drivers/net/wireless/ath/ath11k/dp.c      |   9 +-
 drivers/net/wireless/ath/ath11k/dp.h      |  27 +-
 drivers/net/wireless/ath/ath11k/dp_rx.c   | 696 +++++++++++++++++-----
 drivers/net/wireless/ath/ath11k/dp_tx.c   |  34 ++
 drivers/net/wireless/ath/ath11k/dp_tx.h   |   1 +
 drivers/net/wireless/ath/ath11k/hal.c     | 107 +++-
 drivers/net/wireless/ath/ath11k/hal.h     |   1 +
 drivers/net/wireless/ath/ath11k/hw.c      |  22 +
 drivers/net/wireless/ath/ath11k/hw.h      |   1 +
 drivers/net/wireless/ath/ath11k/mac.c     |  13 +-
 14 files changed, 766 insertions(+), 176 deletions(-)


base-commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c
prerequisite-message-id: <20261206164412.2654357-1-julius@bairaktaris.de>
prerequisite-patch-id: 21ab29f0989b7b696f3249c22eb8c0688608669e
prerequisite-patch-id: c00277bceaceb4635989c9ca8e29030d688a80ad
prerequisite-patch-id: cf0b8ff1ac6cef681433247e4b937a3e23af78a3
prerequisite-patch-id: 03c89df01745ac9a80653431261f9a003dbca7db
prerequisite-patch-id: cb48c0eddbe0c2fe176e8edc94c6bc40be3c48a9
prerequisite-patch-id: 1956ec85ad80b68868538070fc0e89c29603467a
prerequisite-patch-id: f42da84d3740aaf6d1e490a4bb465247c32a024e
prerequisite-patch-id: 8e025a3032f0f606c4d7864df6e79137f31bd741
prerequisite-patch-id: 87d5ac5b971f3c7eac74a39945aa37b3bed45f16
prerequisite-patch-id: 6f014f21bf3935dbe84c7a7d129dd0f978890efa
prerequisite-patch-id: 8b58653105e7642479e1b273adabe3c6699e3405
prerequisite-patch-id: 8592fc793d8ab4d60e7477eccd3c79fd698dc04b
prerequisite-patch-id: 524c3597692a3a0bb863003cab62595deb371d93
prerequisite-patch-id: 1ec92bd0990b88a343af3dd3235086063c0654ea
-- 
2.53.0

