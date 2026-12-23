Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028479;
	b=W9Ayby9wh092eVhZnyfF6tVrFJRQxzg/S87KvNk39gjdc8l3VnsMMU4fHimSvusf7JPH
	 W4A2pIjizb9puXuSTWE0C19aVwyL+PDOqgvXobzNbBYwCYmfaa5Q0ohb7JccisGu99b0v
	 U9tSu8Ux4Jqj7p6R+vn4zHeZBoBXxRlobZOPdAGm+Vg5+MxU3fljZW71NQblyjpqTb/YF
	 924DrQ/BHteDTUq2k+SDAVpCUV0ywbqgjQIIVc9XKN3ipuVJ945Yk5wJiUSE8RF2IHDW+
	 bTTQVFr33Jesa/Sgy/ZqQDXiQJtFCB3Adg/34Mk8/pM6CZasFaI6DhB/QJHIDoXcdaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028479;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iTcwLGJ6Y7o9uW/pNi2rn3IZAbSTl7ED8SFUHEL4EQQ=;
	b=xmpo9GAb7mylayh5DO6+etZPZ6FLZezw64fZwAC+1sZc8FGiSy9eqczehCRw5nwVZwAR
	 1l30C7/CaJ+hqNtAakN7JLTT6IQyaOe+LDttFcgJjGekSTHbGtweolsV8zXwwTBGF7pSb
	 i2uX/C/a+Ar1tHcoCTXky2aTlH21eJcrwRdGfqzJLfgxWJyY9rLCN07v+rZ5mMgzVKpjw
	 bKpU9QiY9sQbc6mqrWHm9qnNC78+OoRmdYU4m++QejNx3jD2o955xdODF2+5gnTYetUTc
	 aErOddzAoSC0ootwQZomilfVUrFN37KkRfGKeph3gZn/lAcfFc2FWp622OSnShxcWeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ww6qKmSJ;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 743B5606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 743B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=ww6qKmSJ
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c599178442fso275475766b.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028477; x=1798633277; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=iTcwLGJ6Y7o9uW/pNi2rn3IZAbSTl7ED8SFUHEL4EQQ=;
        b=ww6qKmSJ/ol8cNmTYOxafHQ3FTlBgxE13tNy6Uh7oj9G93h1JJ2WHq3I31wJckW9cW
         dPn1W+kx/blzKq+VUvFuQOYQJMO6aJTMpirc8xdfUgiA3LageczdZOClxZyEsGHNAMf7
         QnKYsHZRZSriksS0pHVHMQNui8vg4FhgaPip6s9VhCkMmTJHeN70YW8tY4l+SLwunHEk
         Ej9baU0yT41WJD2IDimLnV7mkb7utrFbZ97U3xT4vAgyKWEXdUmDaGUmrof/M46Jtpo6
         8A7ynqfG3DTjWfA8eJGc/UAQ3r7RmFnxff/Px0vavk3Gk4+ammYQ7nwlO8NiXGUjLben
         5YAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028477; x=1798633277;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iTcwLGJ6Y7o9uW/pNi2rn3IZAbSTl7ED8SFUHEL4EQQ=;
        b=2ErG1hmQ0QJ4AkGSXktKHar6vzcEWJJyTVm0zI1Nlf/pIyOMc/ZoH+LLeRL85rtzUt
         abJzSxUjrLcD98t9lRed/jy5aHCRklFEicweoN13NxWgNQeLFtXuh4rVaAVSpiLJcYzI
         pmo8OncszULEKEw7bvudS6ytmSbT8qwASTSBo21vzN62lmUbNU2ZhvUfsbS+p0tmJ+z3
         nQUpEPWhYwYE8pUYWKeRGia42KNfAUHigRfq+vfMGL/SvnRuH2QKcTXnKNSO3aZ6lI6T
         g42s16J7nB3JzBoqiGlPqz7NHXazbeq4U2esul9TKGeIXlhg5t/92TCHdcHwk1qJYYYJ
         5N5w==
X-Forwarded-Encrypted: i=1; AL+hErGmzFL96+hIcjkx6zwEQ8qylEM2PwcF9OpC2qWqaolZ2wfMLdqc55BuHyG5l3GT3XR95uN7Xr6NZ3lO7RU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVhEL2sYjXk1Ue2p/xfEHfQ2I9SmVU+Fsoh4LCWBEiyyoD0hnT
	BSNOkev+CmVeoj5KqrTDHFA/wQuPrHL1qg/VEr5Ytj5bqhq3L7NrWAcp0BsNh0V5Yw==
X-Gm-Gg: AZFdTZcUFVgKsc8vdKDWk9v3xklrjM8TNY6haG7PMqu14D71u+WxSsIaNKkieoNUB49
	oJR53/zQgn59Xjeo5euMW0JL1lR4YVtT53w0/TwW87LahKyQa/MErsf+WnGMHZifsYMNvfsaPVN
	x6qJWCkggGctma7SuIsB/B0yk1oUuL3FW7q2P9SAeTMcuKdVzqG2G2CH43KvQA/kDeq/Rzy/6AF
	EVUsW9JPhJXjHgsSLpx7IM9P6yG1ACHpUQD2vu5MEA2LXwt9FfphZ0mWKTClaCLGGouxfA9xEVL
	83XNb3LS8+sjjWxndVEW88OOxV3IR5/u6DQdbYRNMrXapVVkXbmyzaEz1MgmSoEpJo7kHSx3nnk
	HRRkKSxLXR3CBG7uXwn207PZ485O8qCL8N2TiugkkOMnPj7XIOhZBIFE5+V7xeDCtQObBdNTqSG
	Z8yy8m3uibbRbHb5zx9Poi7YfY9AgsFkUifoQRXN/zU6F6mKroBFy2FTGHdSi4CaLYUK5zI6fSD
	8TNifC+asO8V4aRwMhnGp3Pns+S9T3JJGEzQaFkzqvFFrx94TlR5Yp+WzACc6Gj2xvyBL7vasH/
	wv6g/UclWTVkLWDr1MOxBLFO+5Ox2sRREyQ20A5ASVmAWQXNUO46V1zLFRD9xdWvPOGhtajjSCs
	WP+tQWUPrspMoTY7cDRKoyd+08w1rHWhp4V0/nthzQRowxzI7wlUeUOtR3wKEtCFUJGihAM8TNk
	lN/OvWGf6Z+MWSw1t0aI2Qee12kFloqv+tKAV5HqF/aSD/I+WbImXxclpPHJU8vQKIAuaDgCTwC
	qi3dgz6HeF2zjA9N1Ktk3z28QelbZyZ9UiXD+7OLyhm61FSIzEedJQAqgKbEji+tWh5/HP4og1o
	fyyJQQqa1GeCL9poT9abcgObCJk4yB2LZA==
X-Received: by 2002:a17:907:dab:b0:c55:e789:18a8 with SMTP id a640c23a62f3a-c59ea819a46mr369996166b.26.1798028476677;
        Wed, 23 Dec 2026 04:21:16 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5c9b6asm330889566b.24.2026.12.23.04.21.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:16 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Maharaja Kennadyrajan <maharaja.kennadyrajan@oss.qualcomm.com>,
	Aditya Kumar Singh <aditya.kumar.singh@oss.qualcomm.com>,
	Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
	Christopher Griffin <christophergriffin05@gmail.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 0/7] wifi: ath11k, ath12k: channel switch, radar and cooling device fixes
Date: Wed, 23 Dec 2026 13:21:08 +0100
Message-ID: <cover.1798010044.git.julius@bairaktaris.de>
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

1/7 and 2/7: a radar hit that the firmware reports during a channel switch
is lost, and the AP can stay on a channel with radar.

3/7 and 4/7: without hwmon only the first radio gets a cooling device in
ath11k, and none in ath12k.

5/7: after a channel switch ath11k sends the beacon of the countdown on the
new channel. 6/7 and 7/7 fix two cases in which ath12k, which already waits
for the new beacon, leaves a vdev down.

I found these bugs in a code review with an LLM (Claude).

On IPQ8074 hw2.0 with WLAN.HK.2.12-01460, an access point that goes from
channel 36 to 44 sends five beacons with the countdown on 36, and none of
the beacons on 44 has it.

Two posted series touch the same code. Hangtian Zhu's 4/7 [1] gives the
radar event to one channel context, 1/7 does so by its frequency and after
the switch. Christopher Griffin's patch [2] sets the group keys after the
vdev is up, which 5/7 moves to ath11k_mac_vdev_up_after_switch().

[1] https://lore.kernel.org/r/20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com
[2] https://lore.kernel.org/r/20261129-b4-ath11k-csa-group-keys-v1-1-63fbdb792656@gmail.com

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (7):
  wifi: ath11k: report radar hits during a channel switch
  wifi: ath12k: report radar hits during a channel switch
  wifi: ath11k: register the cooling device of every radio without hwmon
  wifi: ath12k: register the cooling devices without hwmon
  wifi: ath11k: do not send the old beacon on the new channel after a
    CSA
  wifi: ath12k: bring up the non-transmitting vdevs after a CSA
  wifi: ath12k: keep the vdev up when the width changes during a CSA

 drivers/net/wireless/ath/ath11k/core.h    |  15 ++
 drivers/net/wireless/ath/ath11k/mac.c     | 161 ++++++++++++++++++++--
 drivers/net/wireless/ath/ath11k/mac.h     |   1 +
 drivers/net/wireless/ath/ath11k/thermal.c |   2 +-
 drivers/net/wireless/ath/ath11k/wmi.c     |   2 +-
 drivers/net/wireless/ath/ath12k/core.h    |  13 ++
 drivers/net/wireless/ath/ath12k/mac.c     | 121 ++++++++++++++--
 drivers/net/wireless/ath/ath12k/mac.h     |   1 +
 drivers/net/wireless/ath/ath12k/thermal.c |  15 +-
 drivers/net/wireless/ath/ath12k/wmi.c     |  12 +-
 10 files changed, 302 insertions(+), 41 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

