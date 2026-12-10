Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=194.36.144.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796935985;
	b=ADWjW/thI/TtkUa39bH3kU9E3Iy2XcXdRax3pv6ibFNv/jB5DhMremeO2iE/5VN8EXhg
	 lsnIUx+vbNgj7Hgyq7LRfhZuppygYR84h0X0s5eRhNzd5VOszcFDvMKg7Kjs/attzOwnC
	 nk0k3ttZghsbYYzjBmHCnB4w5oGan9GnUahL7cKzi9lClMpkEkJgQhz7+W7D/EDtWZL2w
	 xzS2vHFH9sm9lPdoh0v/Rb3yVd05X9ZkY2xTk6Y0weSwG8bjz+rbdg5oaWshBci+990fx
	 8nNccAce7Di395Mx+Pht2UDGlCSrBN5ML91VEOCghCCiF2zon6cgBZJketcB/SeC7Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796935985;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=wAbKFFY0aRFjxprmPNUBn32OTwc2wjivtHLsCOibTsI=;
	b=iRtYGtSoBcXWvKlNzP+E5XYPo5Sz8I4hSvL99J78sfJlCgoSNod9tImUw/dpXWz06qBO
	 N0neJ5ODclG3XOTos1MT6JvkeKINx8V6MBoZVB7y7yDWOY0He8VI/96NFZJpp4UxRST2g
	 oGEpzH3MpMgfY9eg8xMizb26uLzm0F3/7h8MONS0a0A9awBFWrpvGqUUTyqJgcn4KP6e6
	 207fPfC14SBcTDA2y4m9/aI86xDZ+LpYc7lD+9jCqhVbABhbzHXgN/KGyrPLC/wT7aq2m
	 1BJhoiwMzawcTaUrncCzMKBCKI3h8uZsYmpNqg5rosR4wCTv3tSGLYqJ/wwP+9wF24A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yoxcu.de;
	spf=pass smtp.mailfrom=yoxcu.de;
	dkim=pass header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=wnQ+gmyZ;
	arc=none smtp.remote-ip=194.36.144.171
Received: from morty.yoxcu.de (morty.yoxcu.de [194.36.144.171])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D9A0606A31A;
	Thu, 10 Dec 2026 20:53:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D9A0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yoxcu.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=yoxcu.de header.i=@yoxcu.de header.a=rsa-sha256 header.s=dkim header.b=wnQ+gmyZ
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CF2641D87B39;
	Thu, 10 Dec 2026 21:53:00 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yoxcu.de; s=dkim;
	t=1796935982; h=from:subject:date:message-id:to:cc:mime-version:
	 content-transfer-encoding; bh=wAbKFFY0aRFjxprmPNUBn32OTwc2wjivtHLsCOibTsI=;
	b=wnQ+gmyZPMGOvkBJhfwQj4Kqq93oF6tsnWRzyhqr7QbkWcaJxG466pTIPQZ9NQHyk9T8i6
	DuTaCbAXzcBT57SODMp2ihGVX9LrY51kSZDIsyVbgzrMHaZO74UbLQtsRaZ8DYZUdh6Hpw
	TDPa7fp49F83+OBEfKtMsCYbC23jAVyH/zwkfkIoW318CF/w34AqthVlwz5nofcIRrK3dm
	Y1bgGqLgqFZXpBVNS12QGmDS573zMHGDvRgaEHlYf+fvTsmw9jOtcKbX6Zj9dDa7UkCKOg
	bI+C/9/HNe30I1vZmTZ3JBDcQs81RMfb/w3kfn30RBMd+C7AAYOnht9+2Fx08A==
From: Michael Auer <mick@yoxcu.de>
To: Jeff Johnson <jjohnson@kernel.org>,
	Loic Poulain <loic.poulain@oss.qualcomm.com>
Cc: Shunsuke Nagashima <shunsuke@nagashi.ma>,
	linux-wireless@vger.kernel.org,
	ath10k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Michael Auer <mick@yoxcu.de>
Subject: [PATCH ath-next 0/2] wifi: ath10k: WCN3990 station disconnect fixes
Date: Thu, 10 Dec 2026 21:52:49 +0100
Message-ID: <20261210205251.1753951-1-mick@yoxcu.de>
X-Mailer: git-send-email 2.55.0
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
X-Last-TLS-Session-Version: TLSv1.3

On WCN3990, every station disconnect stalls for 3 s on the key
removal, and afterwards the WLAN firmware keeps the modem awake until
the next association. On a OnePlus 6 the phone then draws 100-270 mA
in suspend instead of about 20 mA.

The series applies on top of Shunsuke Nagashima's "wifi: ath10k:
WCN3990 station fixes for failed connections" v2 [1]. Patch 2 extends
his patch 2 (VDEV_DOWN after VDEV_STOP for a station vdev that never
came up) to every station vdev, so it replaces his was_up flag.

Patch 1 completes the key installation on the WMI-TLV event, so the
key removal no longer times out. Patch 2 brings a station vdev down
after the stop instead of before it, as Qualcomm's own driver does.

Tested on a OnePlus 6 (sdm845, firmware WLAN.HL.2.0.c8-00050) with [1]
and this series backported to an sdm845-mainline 7.1-rc1 based kernel:
normal disconnects take the vdev down once after the stop, without the
key removal timeout. Aborted connection attempts still get the down from
[1], Wi-Fi reconnects normally and the firmware did not crash. 20
minutes of suspend after a disconnect: modem asleep 81 %, 18-20 mA. The
same WMI command order has been in daily use on this phone since
October. On ath-next the series was build tested (W=1, arm64 and
x86_64). I could not test other chips.

Tool use: the analysis, the code and the commit messages were
written with an LLM coding assistant (Claude Code). I reviewed all
of it and tested it on my phone as described above.

[1] https://lore.kernel.org/linux-wireless/20261209-ath10k-series-v1-send-v2-0-d46cc978b62e@nagashi.ma/

Michael Auer (2):
  wifi: ath10k: wmi-tlv: complete key installation on the WMI event
  wifi: ath10k: stop a station vdev before taking it down

 drivers/net/wireless/ath/ath10k/core.h    |  2 --
 drivers/net/wireless/ath/ath10k/mac.c     | 35 +++++++++--------------
 drivers/net/wireless/ath/ath10k/wmi-tlv.c |  1 +
 3 files changed, 15 insertions(+), 23 deletions(-)


base-commit: 3a63af4482e09a10b0084e6b0d974f3767247e61
prerequisite-patch-id: 4dfd342fc7ee55af8144dc34edc276ef8a683b1f
prerequisite-patch-id: 5ff7af6db7261bc57a77ad1de5498360d0e6acef
-- 
2.43.0

