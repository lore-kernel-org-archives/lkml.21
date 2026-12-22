Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971613;
	b=fJgSkYWN8CE8Cdgd0SNyjvflxyRmHkKiGpAMzFBg/nQgWr41ZuZ9xGIqp/OlwA/Rz37I
	 TmOQEMoMf8mjtnOFkBrQHVWi+18OcYjDIa5waSSILFnwPQP40dENbPSnOUHbwKbSQVEvT
	 58PzO4V5b06xzZFnshU6CbT0EBvClG8OBrXgOqqfCTFeFmXMUP1bgcd1TIiQzGNwEq6zC
	 690bCK/KWAetmUSIgBbetUohNa4OiI7aGbVCI2xLULLAuWbpo01x5ocM5oL22QhXJx/SB
	 12pBnglYjo/ZGMtheoihGvW1LfhhgfLKQrpzhbU7kgqWsUTHLkF4j9lsRn4byd8UUag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971613;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jiE9kkleV/bI2kjxUAGwqBTiySG4v3IJhxRdiSaTPIs=;
	b=Q8LNzKKVHkjWyhScoiB5nc6EdmYMVCvRrU5TbvV9EHZ+VXM1EX9cVbwf+HjwWqf9nSR7
	 X80P5HzCtYidwbvSj8PVlQ7BgvCwQdoFQhZjNa0wJ7vIBVE44wgbaze18TuElIp2/CzAp
	 SQVYmYKDwCBvQKFBuC87BHNkCNVj3bcfyrAwdxEI9V+g2f93SUm0fWpozmHKsvNpDzTT4
	 kaHMq7a3qFCTRQ0AyWtNIwfIdmqI2xsqDKUYD5DLUZtA0lm2hNCfUHFz4IoK9MfuOmYtH
	 /8FvAZPSkFDlyqi30v8G8yvv4NI0Wqt+kG/8kHAq7Y6xkbuyWVhrxnc52T3TUaw5Qpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aQZwvFac;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22CAF606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:33:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22CAF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=aQZwvFac
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c598e30a5a8so179569166b.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797971611; x=1798576411; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=jiE9kkleV/bI2kjxUAGwqBTiySG4v3IJhxRdiSaTPIs=;
        b=aQZwvFacixsfc1N6KSCWlrCrWPnOKiO1rSzDYKV0oDkna1ZoHuSxShXDP6fqcJ89zg
         1Nt9ka00CR0MNt9haH3RWqzmhAvKAgE/tKLKSjpVsAgyu+BPGqwqORbaLMosvtrwkvXE
         vp9fTBLaBo5TxjBrfnSRPaFJZc7vzYxy2H7XkdXGa1o7HnK5addg5p6zL0hOS2rRYCxM
         vNAHCPG76GaASE46oee/7egr2U2gIG0QIOeoi58QYIz2Hgj9NB0nKw/7tN4V+FsskV0k
         mTHJ3Lht4yi0YhsmQSweBq9l9Xdrxnj5tsPQX0U+dzETxu2+Z8hJz6w83kWt/9zfQAE7
         6JNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797971611; x=1798576411;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jiE9kkleV/bI2kjxUAGwqBTiySG4v3IJhxRdiSaTPIs=;
        b=j7C4JjXOXs2qa5Bd+sWLRWVI/j5Vp2EDze/8In/1l1BfkZBY2gFeA+p94X14Mzx8S4
         Xz+3ONCQbVirsyBFLbiORpUcYS7kUAhVCESY9/V0OUwie5JwhFkOZi2Jn2QCPN/+LnmT
         s0yP54899ho6epJdh95ptIX4XeoRNNHnFRjBuqzfxjk7RGARnoK5jB0octsMm3AFpkbn
         k1qPYpM4oshbl7NgE/KVzTrAJZnCsKXW4dUa6hBB3qDMvb4CMeF448Hv/FU4d4EmZrEm
         Dhgi6qYxDhFFD70TC6uzS6//dfpV6R9CGyPVXw0iNYKOcRejO0/yduhcQYUCmEke/Um7
         8Zog==
X-Forwarded-Encrypted: i=1; AL+hErEo8bnH7DFT/FGQwh76zIULvOg9jrsYVB3ykr2csxGjDZaQKD/UqgQCO5s9H+5i02vVSi/u7UPhq7z3Fgo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEUH8+Qit6wXzT6ABPg+IZH3G6t7UyffQjq3Pb93wnS6aElAjqn
	rgsXwKWsvZnYVIyQXETZrdgbuZ5pPpCKExQcKH7oX8fqP1PkSIU1TdaY4mFz+EP82g==
X-Gm-Gg: AZFdTZcAJuNfq4ITMcr34pK6X2fFCBeVWJK3geCacAFx79nbQuCthrkFWO0QqMjyj1I
	eZLM9oBJP0/ks9hm7uig6ad8eCoEtITQw7rgEt2Xn/3OKI2IrOzg6v+T3B4F19JcOLBz7am4oxO
	6Mdht6u0EIcNhDPa2h6WA6DIH3m8Y5YOQMHqAS9iQXPmb2XpBB/xFBVfeFJBzMxEcTLlfXpP5BH
	AfIkiIId3S2rxci9Dso36b/0tFdwzazgOwx6a5zw/U4pLgoI1E2OesJng3tA+FFUkXoUrHzfgnO
	FcWZ31utgSjOlAwS+7eLE7v2pqp5MdmOA0Dg8jATJnndpWI10d7dF0Lfnf3N3W6ugapsXv84mDP
	X0VaxtwBRvnP1f16YuLuMRKOmgfZ2uggHIZoE1C1NHVx6Tg2GGHuX68W/SeZnxjf76BT4rXyy6q
	ximD3QJStzPx3u5dnnimV6v29TlQUDMTMbijKv83CPa5MH52I5LgPKqrB5bdoDUbJVobDehu0Nn
	PBUxy8C93374BHkpGWneBHZLD+UGnjx+Dam69WpkK+ytL1amrwSBZT7ITj/eG16C9PoLQVM+yO/
	lGUqjtiQ3rSJqNGAswNrjCFYve9G4y6WaMkRbJ1dcgvnJs6XfCL1vAO5du6Lojejqvp44j/WoR5
	HagX+GIZ2N2CAqKQ69FFWGu1SeftoOtNtAb5JWzn/849biDTPam9TO1gnhyg8EmwlNkX1EzHKwG
	yMmSfiaX606Yh+TlHbJP9cbu5goixSvi+Jx9K5LERYUz8uAXGEONFcswsBqN9I1ZfgXyjocKJe+
	uqc0qUD91xPzyhTFHwW2hava5vGhkah5iY59lcpidnuYFXyPjlZTmvQN6+hXR6UZY8cKVBGrX5Z
	VlgNzNn50oqt8zABb+Sv7gv1o/KmJV0=
X-Received: by 2002:a17:907:72d6:b0:c55:92bb:2368 with SMTP id a640c23a62f3a-c59ea5e3040mr248291966b.1.1797971611465;
        Tue, 22 Dec 2026 12:33:31 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm272450066b.52.2026.12.22.12.33.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:33:30 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Semih Baskan <strst.gs@gmail.com>,
	John Crispin <john@phrozen.org>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>
Subject: [PATCH ath-next v2 0/3] wifi: ath11k: select the hardware mode
Date: Tue, 22 Dec 2026 21:33:24 +0100
Message-ID: <20261222203328.2715260-1-julius@bairaktaris.de>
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

ath11k always takes the highest priority hardware mode the firmware
advertises. On the Zyxel NBG7815 (IPQ8074) that is DBS+SBS: three
radios, with the eight 5 GHz chains split between two radios and no
160 MHz. With the board data OpenWrt ships for it, the firmware also
advertises DBS, which gives one 5 GHz radio with all eight chains and
160 MHz, the layout Zyxel specifies for the board. ath11k has no way to
ask for it.

1/3 adds the range check on the firmware's mode IDs that ath12k has.
2/3 drops the regulatory events the firmware sends for phys outside the
selected mode; with DBS on the NBG7815 the event for phy 2 hit the
WARN_ON() in ath11k_reg_handle_chan_list() on every firmware start.
3/3 selects the mode from a table keyed by hardware revision and machine
compatible, with one entry for the NBG7815. The firmware advertises both
modes there and both run, so the list does not tell which one the board
is built for. default_dbs_hw_mode_index does not either: it is 0 there
and on an AX3600. Qualcomm's qcacld-3.0 uses it as a hardware mode ID,
and ID 0 is SINGLE, which neither firmware advertises.

Semih Baskan tested the table on an NBG7815 on OpenWrt's ath11k (Linux
6.18 with backports 7.2): two radios, the 5 GHz one with eight chains
and a 160 MHz AP. A KUnit test on ath-next that feeds
ath11k_wmi_tlv_hw_mode_caps() the NBG7815's modes (0x12) under its
machine compatible gets DBS with 3/3 and DBS+SBS without it; an
unlisted board with the same modes keeps DBS+SBS, and a board that
advertises only DBS keeps DBS.

I used Claude (Anthropic) to help write these patches.

Changes in v2:
- 3/3: replace the hw_mode module parameter with a table keyed by
  hardware revision and machine compatible (Jeff Johnson); the
  Tested-by of v1 is dropped with it
- 1/3, 2/3: code unchanged, rebased onto ath-next 6c17058df513; 2/3 says
  that the events come when the firmware starts
- v1: https://lore.kernel.org/all/20261027075544.19144-1-julius@bairaktaris.de/


Julius Bairaktaris (2):
  wifi: ath11k: skip unknown hardware modes
  wifi: ath11k: select the hardware mode by machine compatible

Semih Baskan (1):
  wifi: ath11k: ignore regulatory info of phys outside the hw mode

 drivers/net/wireless/ath/ath11k/core.c | 30 ++++++++++++++++++++++++++
 drivers/net/wireless/ath/ath11k/core.h |  2 ++
 drivers/net/wireless/ath/ath11k/reg.c  | 14 +++++++++++-
 drivers/net/wireless/ath/ath11k/wmi.c  | 28 ++++++++++++++++++------
 4 files changed, 67 insertions(+), 7 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

