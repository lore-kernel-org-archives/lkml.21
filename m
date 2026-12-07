Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796635449;
	b=BdsdbIIp4FIpLvE66vzhCfyPds7zwA2A5mwm1xXdMIVeP1tjN9ap786rSaqeQmASCuX/
	 DRko0qA/0gKCl3hf6Hh4IcjAobY6lOYpGiGrURvbZ1boYvgg1odHzwE7NmLOOU6XxwRC9
	 /ucPZqHVrV/W6LvOwvvgX6je2rZgJOqGDiaUSizLryxVDqRrEhYj+UXlqJGfP4AOyNzSx
	 k0+0vFOB/jldUn10QgpumgQqDzt4BJZvje7wXgzT8ZlCvlhWHtT8uHbNLq9BTSt4RtWe1
	 i8LXTkgBSSUHFJH069FZAgGLMu+mYjvmeenVcKwT57rF+clzaw+urmf7LF2MPLLCCSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796635449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EpID1n4rPZ0CmE5V6jDIVxwwxZQDKl+p83p/n2gmicQ=;
	b=XC5bm8WLLEQf3uIdxnUqFN+uokJ8Q/t1WsDMESzxlRkW0Z4KFDWXJ1L7Zypz8JTLyGHk
	 IONKcxI6wgrtZciEBzVfzTBdHMCPFEII8ygILa/iivB1C26bBUI4EznQHK0Ux0/ac+j0x
	 SGghw4mPu15t6ufHKUGReSPdUIdqLon23dFKQt4oh8p5DmypQlCDnXOfEYYmAPRWs1qal
	 7v0MPjPwVQoJGlBjO/F6yigZhKcE/pJk5VuCk6fqg3Q3zTy1BstfXG0fOttTHU2aEopsI
	 YtcknS6rRvMr7GZ6NDCcEGHj3W+ZyXRZS3Uya0gqiaHgiuSoyyib3GL9IvZQG9ugeAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=uWyuC3W7;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2359C606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:24:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2359C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=uWyuC3W7
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6b87a92c17eso3846690a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796635446; x=1797240246; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EpID1n4rPZ0CmE5V6jDIVxwwxZQDKl+p83p/n2gmicQ=;
        b=uWyuC3W7ir5922s+YgOeHGyWWCL8am4SH+IfMst+tiFbBlFH3lQTMAEvCrkBHL7dvg
         XHD0+rgeShiOs2VW8ICsMYPUmIgo8ycVjrhCq68Jz0Ka51ggHdtgEbY7VvXGijfTxL6q
         ACPQxkJNgetIltiEUFZ4pazKlf6aywVrTM4hVwBAlrUsrp2c8WoStJ1nE1Nbq8AXjral
         +je5ZR6t47IliRARjnDQhU8vScaGVco/IWAT3NWUSW0gGh+FXCdPqAxcadBujt+/O0pz
         EXrz8GWSU1uiTty2ROdMEaWnHcM1cAH2+IoHnClCRxchXsZy9y/aq+RsSK1MCRsfViAZ
         vkYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796635446; x=1797240246;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EpID1n4rPZ0CmE5V6jDIVxwwxZQDKl+p83p/n2gmicQ=;
        b=1zRT96ljHAClHyUjeo4Wof+yLGtQf1Qp9PhW5xnebspphu8EPJIlmv4PCQLG4CsKao
         doSwGm7sLq6FelTPWe5LpF+nZbXZ1RfvqrN+PuKjj/ES9dvZhV4Tzgyyi+NjF+Cd3yU2
         /DfeLvGdQeRahO1CVXPTQ/1wndEiWfwtCOt8P40e9irL6PHguqSZYAL6OswVOelh4aax
         u4ZWSaXcqgCLBzh8Mrvql077TcbPQMpcHlJOO1Q1DnmqwNsmPsjthttL5guMtfq1fWEG
         1mqHK1qkgIjOZm7N+owjZ/kPMTxVE0CEjJr58eqzspTYgUusubvlGk4HsSvQAbFqhyf3
         Bj7A==
X-Forwarded-Encrypted: i=1; AL+hErEKJoVVD5prQ34C0XchB8Uxm+zUjncxolqI+OE8/0tBGyXj5u6tcPqthQsSWppiLRSVUANIqyMOxr7TswQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdicQd05HsnpBv7gjkNHfrX0uglz54GUZL/KCUtwg0TjkVb+lv
	Yb8HZs3OdHAc4PkGkKP1dJWi4e9QPL0R09LJc9BOlRZl8kc0JYVfKl4urgQ8/K0cSw==
X-Gm-Gg: AZFdTZcb8tEplOa71h8n94FIOSgST2Eoe12kvNJ2k8YVb0JNclmz56m9gUzu0KH5jPC
	BWhzOr6whQcuJvavAeB7k798dw8d7aFEDua6yh3kcUAii46vDdM3By3DlkYqTFF4M52Rjh5As9m
	UsagWv9ZQym0oFUCvXeV9rfIRVT5KN9ZFpc50z77q6WsQPpQRWABKWM/BV2wweLSuKoBajLvK5P
	MvVF96rnDRNelV2ZsVytuX/yU8+APg5SiUcbGB3wk7SsOqO0/NYXPGpZYaxTxsVbjlAfZ7tOTda
	Izfakdo0MwCbwM+osVo0Js8n0SLXBEuwSM7qE1F9ysbSQ4xsvZtMeFJ1QA2VoLpxA4vZlDLDKNy
	weV7JFTDXYIZ79HQEK1T4OwW0fWrf2+lIXmsC7TTOSTuw5WV3rqOyOlnnWdDi1+XVKYNtsT0cJr
	hn95An9DNsxQwqw8hgCZKyqMYvfIMNOYURmPXpZ79RTVEFNQ4DwIXB6xsSj6ipY4/ZsGsMuDP5a
	1n0OHtUrCjyNbwuVI16FswFol77yNkmlwbRTTVj8FhYfLzySBVcVHTc0GUaSn10KXYVRziwiQac
	eGqY5FiY2qCWdjX39moWvFGfoUVZ5UpyFdpu6s5qwKsYNyonQ3wW3DwKrLvZsFjJ+FfLvU4Vu0C
	0GVWzk9gbT2wBlBypmKPU6tT0kPgPSH/Azfqzu+UIB1ozEXmm1z7UQLAcnxot5i+LSWDqTjG91/
	d/YDl4HQd7dDrSlQqukGyzmZLYuTW/NNn3+WUvevGZUPAwH3jNlKcu7ck5tsnSjqWx4XlNHvdlf
	tyTJ6RR3RklsYos43gFs0F+t/eS5e8eIXKQqfdjU+MOw+gTRKctgHCGj8GNX5K7E+JubRSs3p5/
	Void+y3eJkxA42ZuWQs1t8QnKRFRX0BC
X-Received: by 2002:a05:6402:5486:b0:6b9:c43e:19df with SMTP id 4fb4d7f45d1cf-6bcc1f46cd8mr5560791a12.41.1796635446497;
        Mon, 07 Dec 2026 01:24:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.220.22])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbfba586sm2949125a12.15.2026.12.07.01.24.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:24:05 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Johannes Berg <johannes@sipsolutions.net>
Cc: ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Felix Fietkau <nbd@nbd.name>,
	Lachlan Hodges <lachlan.hodges@morsemicro.com>,
	Lee Jones <lee@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next v2 0/3] wifi: ath11k: merge the TCP segments of a station in the REO reap
Date: Mon,  7 Dec 2026 10:24:01 +0100
Message-ID: <20261207092404.3302929-1-julius@bairaktaris.de>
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

With this series, a TCP upload of one HE160 station through an IPQ8074
access point takes 14-16 % of the four CPU cores instead of 19-23 %, at
the same throughput of about 890 Mbit/s.

On a Xiaomi AX3600 (IPQ8074, four Cortex-A53, 5 GHz HE160) running
OpenWrt's 7.3 kernel with wireless backports that carry this series,
its prerequisites and further datapath changes of mine, frame_mode=2,
one HE160 station with 4 TCP streams, the merge switched off and on at
runtime by a test-only module parameter, 3 runs per cell, arms
interleaved, means:

                        Mbit/s      % of four cores   busiest core %
                       off   on       off    on        off    on
  routed up, IPv4      891   888      19.0   13.7      51.0   31.4
  routed up, IPv6      891   891      21.9   14.8      29.4   21.3
  bridged up, IPv4     889   900      22.5   15.3      50.8   37.9
  bridged up, IPv6     883   881      23.1   16.3      36.7   24.2

The CPU share is the time idle-priority loops, one per core, lose
against an idle reference. In downloads, where the AP receives only
ACKs, the merge changes nothing within the run-to-run spread. The
busiest core depends on how many REO rings the hardware hashes a run's
streams to; runs that drew the same number of rings show the same drop.
The Ethernet driver on this board sends a merged frame that GRO has
grown past its descriptor limit as several TSO frames; with that driver
cutting such frames in software instead, the merge saved nothing.
With Ethernet rx decap, ath11k hands every MSDU of a REO reap to
ieee80211_rx_napi() on its own. mac80211 runs its 802.3 receive path for
it (station and fast_rx lookup, station and netdev counters, control port
check, internal forward lookup) and passes it to napi_gro_receive(), where
TCP GRO on the netdev parses it again and adds it to the aggregate it is
building. A TCP upload of one station at 850 Mbit/s is about 70,000
frames a second through both.

3/3 merges the consecutive segments of one TCP stream of one station and
TID of a reap in the driver, as GRO on the netdev would, and hands the
run to mac80211 as one GSO frame.

Why in the driver: routing a TCP upload of one HE160 station at
852 Mbit/s on the AX3600 without the merge, a CPU profile (one run) has
the GRO functions (dev_gro_receive(), tcp_gro_receive(),
inet_gro_receive(), tcp4_gro_receive() and their helpers) at 7.9 % of all
samples and the mac80211 802.3 receive path at 5.2 %. With the merge, in
a profile of the same upload at 814 Mbit/s (one run, with further
datapath changes of mine on OpenWrt), GRO is at 1.0 %, the mac80211
receive path at 1.4 %, and the merge functions themselves at 2.7 %. The
driver already has what a merge needs per MSDU (the station, TID and
receive status of each frame, in ring order) before mac80211 sees the
frame, so joining a segment is one header comparison. Making each GRO
step cheaper instead, as the RX cost series [1] does for the peer lookup
and the flow hash, leaves the 13 % of the per-MSDU passes in place.

What stays per MSDU: every frame still passes ath11k_dp_rx_process_msdu()
and ath11k_dp_rx_h_mpdu() before it can join, so the run is built only
from frames that would take the 802.3 path on their own. A frame joins
only with a receive status identical to the run's (so the decryption and
PN-validated flags are those of every segment), with no FCS or MIC
error, unicast, not EAPOL (those take the 802.11 path), not of a
4-address station, in one buffer, with a TCP checksum the hardware
verified, and with the Ethernet header of the run, so the source address
mac80211 checks is the one of every segment. ath11k has no decap offload
on mesh interfaces, so mesh is not merged. A frame that does not join
ends the run before it is handled, so order is kept and nothing is held
across reaps.

Counters: 1/3 makes ieee80211_rx_8023() count a TCP GSO frame as its
gso_segs packets, fragments and MSDUs and add the headers of the merged
segments to the byte counts, for the station and the netdev. It also
fixes the internal forward of such a frame to another station, which
today sets ETH_P_802_3 and the network header on the MAC header, so
validate_xmit_skb() fails to segment it and drops it. 2/3 exports the
netdev a station's 802.3 frames reach (its AP_VLAN netdev if it has
one), so the driver can decide as GRO there would: no merge with GRO off
or an XDP program, a frame list with rx-gro-list unless a local socket
takes the stream, else a frame with fragments, up to the netdev's GRO
size.

ath12k has the same per-MSDU path and would get the same change; it
also looks the peer up twice per MSDU (in ath12k_wifi7_dp_rx_h_mpdu()
and ath12k_dp_rx_deliver_msdu()).

The same changes ran on the AX3600 with OpenWrt's wireless backports,
together with further datapath changes of mine, with frame_mode=2
(firmware WLAN.HK.2.12-01460). Over a run of routed and bridged TCP up-
and download, IPv4 and IPv6, with one HE160 station, the driver merged
14,640,275 segments into 1,359,382 frames (10.8 per frame), and the
kernel log stayed clean. Station to station on one radio, the stream
that mac80211 forwards internally ran at 3.8 / 4.3 Mbit/s with the merge
before the forward fix in 1/3, and at 83.4 / 99.0 Mbit/s with it,
against 81.6 / 99.5 Mbit/s without the merge (one run each; the second
station's link is the limit).

1/3 and 2/3 are mac80211 changes that 3/3 needs. The merge acts only
with Ethernet decap (frame_mode=2); with the native Wi-Fi default
nothing changes. The series applies on top of the RX cost series v2
[1], whose page_pool RX buffers the fragment form takes over and whose
single peer lookup gives the station of each frame; [1] applies on the
RX fixes v4 [2], whose RX checksum fix the merge relies on.

Changes since the RFC:
- Posted as [PATCH]; rebased on the RX cost v2 [1] and the RX fixes v4
  [2]. No code change.
- RFC: https://lore.kernel.org/all/20261123135010.721107-1-julius@bairaktaris.de/

[1] https://lore.kernel.org/all/20261207072751.1536114-1-julius@bairaktaris.de/
[2] https://lore.kernel.org/all/20261206164412.2654357-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (3):
  wifi: mac80211: count the segments of a received GSO frame
  wifi: mac80211: tell a driver the netdev a station's 802.3 frames
    reach
  wifi: ath11k: merge the TCP segments of a station in a REO reap

 drivers/net/wireless/ath/ath11k/core.h    |   3 +
 drivers/net/wireless/ath/ath11k/debugfs.c |   4 +
 drivers/net/wireless/ath/ath11k/dp_rx.c   | 444 +++++++++++++++++++++-
 include/net/mac80211.h                    |  17 +
 net/mac80211/rx.c                         |  70 +++-
 5 files changed, 530 insertions(+), 8 deletions(-)


base-commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c
prerequisite-message-id: <20261206164412.2654357-1-julius@bairaktaris.de>
prerequisite-message-id: <20261207072751.1536114-1-julius@bairaktaris.de>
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
prerequisite-patch-id: a8f0c4f3d95af4a0f74021de667d990b933c2e47
prerequisite-patch-id: 366a33d498e7e3a61aa2e0d084c9d032ce74bf42
prerequisite-patch-id: 09d8e8e4d5db48209df13c50b0bceadc913f1b36
prerequisite-patch-id: f2ed35c1a67f6b3381cabdc1ce5017876d9f56f5
prerequisite-patch-id: 7cbac21c92659e4da6c3e708271517b65d7a5272
prerequisite-patch-id: b726e675b899139a7217693fddc2b0a45c200a7f
prerequisite-patch-id: bef15e4aeeead97887cce3c2335fd627ebeeb759
prerequisite-patch-id: 3c91f5a15759a501c8482a497a8e129d63815856
prerequisite-patch-id: 0bb4e6c8b31fdb7c2ea51a3fded54956590c4e5e
prerequisite-patch-id: 5d75f6dfac0bc5ccb54a9e2fdcd0583381c158eb
-- 
2.53.0

