Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796592878;
	b=l54hvY91NOi3EMcxL6jCyV38ftc6kbzJPvoxWu5UABhT5SlvVdbVYgvIBYswzb8XW2hn
	 CoYzGuTShhcIbfNlpSIi+LjQson2bMDKTrNEVgq59UfMEVB1Fg8Nz/gkIXEXF/46JuJnv
	 9k4ZhbwTkBXL1tEHt/+FFf3uaMjXPLUJHSGovwn+4+JeoAR6pRl26+Vsco4heHBNWZq6o
	 lhhQZely7jV+RsPqUpUKpgapMPrOyhaFO/fW4tvCx9JrSNFSV7X84KF+IjlnDggQ593Z2
	 hEUuGG5HSUsUHPunxV2g6o7qNhW7tNXprgFRibUYLcbTEfglelNjlYXapw6rDxUEwaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796592878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q8KD9p4S3XxzDZB4blH53UHRYg5hEOF+XAdDEbVG378=;
	b=gpmkk9ZkpIWliGovPl9uznjo99kIR6rUiM8qkrz9qGhCLUsUsMoNu6kvvn40YH2Nwq1p
	 NaT9Vl7w5NdzrNbaWRmxhku4PLDGfIaosiCG+zHexFxI92DBlvwb+m0hUCb6l1G6gtJN5
	 tI9Dvv6c1jsGEvhP7KgNAwzYTJeEoRlziihuZ9sBiWHd945ETmZpAf62MrAn0m32jEv7q
	 EDvQ+YU895MQ68tfH7c3LiHIGywIxNXC6UkXkKVUrJOQEIK6FlYtfc5RNlEcoxcrJu++p
	 7Eh2iW/MDKdIWO7p4Sz/D0MemuWsAKAZCHK1LGvRLZHi9nNk23jWdvfbeu09zHQg9PA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yzdppR6u;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548AF606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 21:34:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 548AF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=yzdppR6u
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so3354352a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 13:34:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796592876; x=1797197676; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q8KD9p4S3XxzDZB4blH53UHRYg5hEOF+XAdDEbVG378=;
        b=yzdppR6u6kAdU513yW3aey4Ml71+KQodzwiiNbZIt+f3FfewbifgGnjihz/3ZuFFew
         C7qInnqcgP2s9Ve0F8wiMQ3Ib63Li1V2A5w+q4mVPPgBmAEZY02sQCp+HJeG2oaVV4WV
         pyoyO8AVt2Dxg1zJUp8P1sl2lx6yguNzg5UP6f2or1txwyqF3/ycQFyONPTJESNo7zOM
         4gY4ksdTnDqODSN42LORbHYsnGlnhCwpsQ53UNxHDzHqBd2cFLUU1Qjbs5a8QXP+UUoF
         biNfVE9RzIRrEuhTwj/5/uCHYM/8vu1yND08hzweYDjCvLVSw0XUBPji6BUnlkBMxhqu
         mA8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796592876; x=1797197676;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q8KD9p4S3XxzDZB4blH53UHRYg5hEOF+XAdDEbVG378=;
        b=dSy6bSdOcvMuCw9qgcIhKiDqSV+kAfvPxGr7go2PhArCzgrFOOSDhHA5r3QpBqUbzo
         6AfAHwC04qVVV2y86ryzsfXaLrcDhCvGuTqTC4PswYFRA34Ae1S6m9BglN5pz3sAO41N
         /WkAwkk5iCWkRap1ss5AA9hR2qbAfN8m2xdKXndXlB8JyJFJM+pvoRMllx2xunQqEpIM
         0LF8WRWBEKstxxZ3CuqRV88odRMkm0V6yLo8yxYgZXWzItqA02fqNKi7IqcJ2FJfXhBl
         w4TZ3i15hlIhS1awBu8VRIZaXhfICnDppwNmPGoq0SM470YyQzwyup7/CVcxj8kuT3ce
         bOuA==
X-Forwarded-Encrypted: i=1; AL+hErE0huyAmRqnl0BgEP8wctiifAB4EOAa0JLcNc7/ISR2wwqX3D9nHLokfo5OR1av4aWfteEdqKihCEXlRJ8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEasiwX081RDe8rH1XKsbJq2aacPmNrsthRcX3wEUmhfLf4iwG+
	uQ0JedLhcCngb9KcBtYYaF+4gYB7ijumu9xALdHGjyw3zvAniFgueaMlinUiAMXoug==
X-Gm-Gg: AZFdTZd4EOzxhBg4f3C51pAz8tk5Vad0yTrzvxd+F8nAHz7qiXdFIAefa2SbtX5uzML
	Dw73eoumPWyu2f2tJzt1HYZNPM2drKsjbZFr2MTQ1PgryGz3oL9fL48HNXFBFu1w4CynXihNmMs
	fj4WZpnX9TYCh60xh/7G5GMCbP9EHAbqWypaCaahoBGhIU8jf95FmJS7mSavTtXICtqtsOQ1L5W
	uLcwy4AJzVRzPFxKoLCbQvcCFNDuKNKbq4K3mE7IAibA7rjuh+GttKyzxIuTTNdzNGQ6/MJQCpa
	rya3RYDr8MZ+zO8s670F2ZB5NckKEKss9MsGqn2DNzGVQm4l6FXMBpsw2VBrIUrRYvu2+9IcGrU
	R7NqrO1Xf8jId9pjbVPxd0+5NBuQDB+5PWqdk59SeVS3u48WouI4yjI3uJqBi4k/l6UNQy0SPaI
	ozcAuUOiKgdKpya1BU6zSsLbrJyvXfpEcqRB6xFxF4UM9k6pnZ4cr0ucn1PMSvAlurDB8ksmuDX
	pdZatYmZmlMQW9NIBiQiga8CztbxpK9nk4Oh7QSdHPwnsUqj58AAoFKmrNSgRpliDPbJ083+Whq
	Q4+Anw0wfe0vrvN8fdsLZY4qZiu2vtZtQxSCfIos9Uv91L/7YmBrJviubossP0cJdTp1rrqUjwG
	LwB1EJ4TNUZOk4EbQbXnQ1Ycg6YC6MM7fgKr1VAQek4mWnWxbpuclMHzbP1m+7m5a+h/3HdIZlL
	/Bawq5bQs+hJXYtfYDIg4i5yBxUm/q6JQVFu/CrgpiU/PPSggauXnNaLNtz91mMI1f0jnbAmy32
	75tdwH4E4hQkY6B0pPzShPYqF7e2+veaC2LjFZnHLp9qIBu+71INyPxGW1+oZ8F5W7rDM08n+DB
	vlD5XwWUjmLW5/Ljp9RhfGaJw4zfoTYFwZWxQqLQUwfaeiIk/HqEUQNgijJmJ3Di
X-Received: by 2002:a05:6402:249b:b0:6b7:8591:4824 with SMTP id 4fb4d7f45d1cf-6bcc1e1be15mr3922654a12.37.1796592874841;
        Sun, 06 Dec 2026 13:34:34 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbeb41a9sm2862046a12.5.2026.12.06.13.34.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:34:34 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org,
	Jeff Johnson <jjohnson@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Felix Fietkau <nbd@nbd.name>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@toke.dk>,
	=?UTF-8?q?Toke=20H=C3=B8iland-J=C3=B8rgensen?= <toke@redhat.com>,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH wireless-next v3 0/8] wifi: mac80211: TSO and SG for encap offload, and the TID of 802.3 RX frames
Date: Sun,  6 Dec 2026 22:34:25 +0100
Message-ID: <20261206213433.2093409-1-julius@bairaktaris.de>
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

Patch 5 lets a driver offer TSO and scatter-gather on the netdevs that
send with 802.3 encap offload, without offering them on the 802.11
path. ath11k uses it in a series for ath-next that lets the TCL segment
TCP batches, which depends on this patch. Patches 1 to 4 fix the AQL
airtime estimate, which patch 5 uses to segment a GSO frame for a slow
station.

Patches 6 to 8 count frames received in 802.3 format on their TID: the
802.3 receive path counted all of them on TID 0. Patch 6 adds the field,
7 and 8 fill it in ath11k and ath12k.

What the fixes for released code change:

- Patch 1: a station that sends at a low rate to an mt76x0, mt76x2 or
  mt7603 radio, which compute RX airtime over a whole A-MPDU, is
  charged a fraction of its airtime and gets more than its share under
  airtime fairness. Found by the hosted Sashiko review of v1.
- Patch 2: every VO frame an AQL driver (mt76, ath10k) sends at an HT
  or later rate is charged less than its airtime, so the VO queue holds
  more than the AQL limit. Found by an LLM review (Claude).
- Patch 3: an estimate of 65536 us or more is charged modulo 65536 us.
  Without patch 5 that takes an A-MSDU of about 8 KB to a station whose
  last rate is 1 Mbit/s. Found by an LLM review (Claude).
- Patch 4: on an MLD vif, AQL estimates with band 0. On a wiphy without
  2.4 GHz a station whose rate the driver reports only as rate_info is
  charged 4 us per frame, and on one with 2.4 GHz a legacy rate index
  is looked up in the 2.4 GHz table. Found by the hosted Sashiko review
  of v2.
- Patch 6: the per-TID RX MSDU counters of a station count every 802.3
  frame on TID 0. Found reading the 802.3 receive path.

None of them touches memory safety.

Tests, on x86_64:
- A KUnit test of airtime.c and of the encap TX path (not part of this
  series), 3 runs each of wireless-next, v2 and v3. wireless-next fails
  8 of its 10 cases (2 more need the fields of patch 5). v2 fails 5 of
  12: an MLD vif on a 5 GHz-only wiphy is charged 4 us for 1500 bytes
  at HE80 MCS7 and at 6 Mbit/s, where a vif on a 5 GHz channel is
  charged 35 us and 2086 us; a TSO frame the features accept still has
  its gso_segs rewritten by tcp_gso_segment(); with AQL a GSO frame
  without a station is not segmented; and GSO_UDP_L4 is accepted in
  encap_netdev_features. v3 passes all 12.
- mac80211_hwsim in QEMU with a local change that sets encap offload
  and encap_netdev_features (not part of this series): a netdev created
  as station, changed to mesh point and joined to a mesh, TCP for 5 s.
  No GSO frame reaches its ndo_start_xmit and nothing warns, in 2 of 2
  runs. A P2P client netdev has TSO and SG.
- W=1 builds of each patch for x86_64 (gcc) and arm64 (clang 21), with
  no warnings.

Changes in v3:
- New patch 4. Found by the hosted Sashiko review of v2.
- Patch 5 (v2 4/7): segment in ieee80211_tx_skb_fixup() only when
  netif_needs_gso() says so. Found by the hosted Sashiko review of v2.
  With AQL, segment a GSO frame without a station (group addressed),
  and accept only TCP segmentation in encap_netdev_features. Found by
  an LLM review (Claude).
- Rebased onto wireless-next 59b2054f5e1d.
Details below the --- of each patch.

v2: https://lore.kernel.org/all/20261128160335.1815537-1-julius@bairaktaris.de/
v1: https://lore.kernel.org/all/20261122134228.956044-1-julius@bairaktaris.de/

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (8):
  wifi: mac80211: compute the airtime estimate in 64 bits
  wifi: mac80211: use the ampdu argument of
    ieee80211_calc_expected_tx_airtime()
  wifi: mac80211: clamp the AQL airtime estimate before narrowing it
  wifi: mac80211: need the band only for a legacy rate in the AQL
    estimate
  wifi: mac80211: advertise TSO and SG for encap offloaded frames
  wifi: mac80211: take the TID of an 802.3 frame from the driver
  wifi: ath11k: pass the TID of a received 802.3 frame to mac80211
  wifi: ath12k: pass the TID of a received 802.3 frame to mac80211

 drivers/net/wireless/ath/ath11k/dp_rx.c       | 14 +++-
 drivers/net/wireless/ath/ath11k/hw.c          | 25 +++++++
 drivers/net/wireless/ath/ath11k/hw.h          |  1 +
 drivers/net/wireless/ath/ath12k/dp_rx.c       |  2 +
 drivers/net/wireless/ath/ath12k/hal.h         |  1 +
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  8 ++
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  9 +++
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  9 +++
 include/net/mac80211.h                        | 25 ++++++-
 net/mac80211/airtime.c                        | 61 +++++++++++-----
 net/mac80211/iface.c                          | 28 +++++++
 net/mac80211/main.c                           |  8 +-
 net/mac80211/rx.c                             |  3 +
 net/mac80211/tx.c                             | 73 ++++++++++++++++++-
 14 files changed, 243 insertions(+), 24 deletions(-)


base-commit: 59b2054f5e1d7f845a07df1504977a05a0c34e8a
-- 
2.53.0

