Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798033271;
	b=arckp6Ncs2Cp2xybg/Th7mdqgzOAS+bS/bhYlvBb5qqMWpW/Fc72Pmfvc/MNQHOAj4DU
	 Z7gmPUPUvPln8t5HOluw/uoSJZeHWxl/wT+Y64zbl1qGVBBlWwUaXScxNLTSz7Y2fWi8T
	 YW5dGYJLuTwBOiPYowrpcNBL6+3Iok1NivcW49YKTPDEIfJePmY8mkf97udEHTD/b9cVD
	 m+w4lZGBqUrBECZXYucYXd6iXouvrn82EqVJvgrdc2kFkd/LmJMuFBupDbjmfUrd3VYQ+
	 MyGd099QvptHwb46QKFbdtZKfE7XDjRXrgg7VM3cElvbQg3KQggwQVrGd4gzW0JRVRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798033271;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=s0RSrTdrIaLMnDHJFNiSJgUkUsya2ceW5HvSe7AcVZQ=;
	b=2fbqIAUjcGQx1g9op6wt/3OgcrdK7fstEicHWwcTf7Fy6LiAP0zKdvpgzVcEmhahYYQr
	 X2zhFeka3veI7d1mVjuWfv7ruETJEbwLoYBcw5DfnXtdR+sqIx/mCZxWWpUHgFGI7T+Uj
	 Qo/AIrt+y28AG8UASKeGVPeaSAagtwFxWIYkL5qqvleYlNWJO2DgZyvL1a2omXzm8u3oq
	 uk+Eg9JLfaY9jCzPRMTXKhB7i27GXVWHpaQV3Xx/zTVNOE2L2eT0anLaJnzJdRLOCKhqo
	 DxMoWEbDWCgWbuUGYV+2F2zFfBeiZKLtgIIMdfDL9z9MyE2tqIKW5L+z1oDwBJEaaCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qk9MM5Ws;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCF5606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 13:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDCF5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=qk9MM5Ws
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6c2a323e1cbso3555466a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 05:41:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798033269; x=1798638069; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=s0RSrTdrIaLMnDHJFNiSJgUkUsya2ceW5HvSe7AcVZQ=;
        b=qk9MM5Ws4VAFHyZPVb8/jFoI0LRyPLpsBYFbuvDw3sd4WxpCrVNHN+nVvmFV6Weox1
         rJQlkWJEjVwq0i2P16lJGPTNxpH/4XmeGJGM8Mq0MPUpHe2gm9u//y0IsiUOhinRjFKl
         0CpH1K5B3TYruvRqnJrmX3bhtjOnwuDccpCGw6kKyQi1ExQzTJB+lHVCzjIl7AdyR2YU
         fOXUvYaopr7nUv7QabRzM0+kkCauH4U7lMoqjvL1fmiZgNQ5E1nzjQPvwk1KaqOavIiP
         F3uI5mPCUe9EUeWhZB7kS4rwYgZ78lPfBNow28V1Q71Mx2a5TWlj+BWSwqoSKmKkIVY/
         UEQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798033269; x=1798638069;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=s0RSrTdrIaLMnDHJFNiSJgUkUsya2ceW5HvSe7AcVZQ=;
        b=Xd7YuIurBdPE0LOkintbgTWQa0xS0td6m6fTOUB2har1TKJqDBSgC0UwiewUrPdrXO
         o6JPBB3jWhjfcOVH3IeHZCbXZnDdIZ6lJYLS84QKq38kWgCFUQXECzjeCiafUnVAQ59N
         GXVWzQvxIuESNpIqBwlg+AQCsveelWZ1G9M04pcySGoSnGzmonkqXNIKrGAD9J2LvaSY
         brcgNPMy+8bD4HnAIPmKxBIr5q5MOOhpr7iD25ZjRRHSFOBRMPtztZg9+j+pxvt9siED
         nMLVn+0+mPz5Nyt9AQj3xZ4OmPip/aaSTK4LOVHQ8NFdTcpFl1NRFIqUHrAzNvdh5dWv
         bJRw==
X-Forwarded-Encrypted: i=1; AL+hErEUsJbG9xoNzOYH8GXEraWWi5GW8JsKK1xOrSx92Ilntp7f1rZ7mUFIQZvurzWUtI988S1HqSvVrI84DMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFIfsikeDwUwm6Fqdg2jB7L4/gS/OMnR9amRerIhypMBZKx7Hxk
	3zZibrBmmrDpby9XgyXjOffZT9PA95Pt9zi5jtV93wVGl4L+RfmG1zA8csdiVdY/Bw==
X-Gm-Gg: AZFdTZeNd/oshCSaSoRawrsA1IwNsxCOAqJQMG7NVjE+mxqBw2urret1ewOk4olcjx4
	A6N/pI92mxXc/SDoFZ/unhNZUY/YA6jmQk2EAREvdHqxG+fUdQuvRnGgbhWouJ16z+M92MxDBTL
	EE0rZCHNR9a8XrS2mimR6q0+ul16fE68AHJtxtPsl+JFvZpWLnDXOuoaZbHTy8S35L0xvVAcqfk
	LDF7EQIY7nEoTdjI/6J6T+LjoybIXpvuYJFwfkMvR2OFYkhaTz5gZnC2OoXwwY0uEJpNX3xS+US
	9fu4S1KWDNyKhb9PqyIfrg5EBb8RFnK6gDeGNPuUQsRzOsVECDNhYDcan9v5qkxfBLcfHFYP5rt
	HY0yYPZZHoKRgtUFhDs2PA7msZwtWRhf5VeARamx2xLGom8CUhW0w0kSAC/5qHrwzIpNQYZWBE2
	5z/GEn6HVUkyEr+wFnYpaAjOk4za1FMg69QDZ05bSuzrkCNP3s5byQ8f7FacdBgbFrvJ5RYa3FT
	RMrig3whceQkr+SeP1c4GpDrlV9nmXbndPBGb17Nzex90ltOUk1uoFUKwHFIqueTBxWShp33y/y
	/mk6rt5ucbhtX3C9NG7OE31+1TEY5CBVD1bREmALZKhRJWFFVzo5TxcuPlkWyu+uVKQasKyrVgz
	LcpCge1t7+0sKhmGYQSI11PPP0M9SyamU4bI4a3LtYlzKJCw03B6Xhim8mevZ83UOZAKpQliUvZ
	gi1vDypj4/LuAL+9yZoGgUFMBQcYVjYLyBKroxWeFZgeOLWZua5yYvq+LRQXvgcxcbBhrNI6BDP
	Gj3HtNVY+iZeQNlTXO1cUH9zmlwzdrlZ7+NCji1Va6SzWP/UF6yfg1+BtfuN+BxkZEhIqNflKgh
	+z2VbjjGcFUMeJDeaMgu62vFQEVtXqkBUQ==
X-Received: by 2002:a05:6402:444b:b0:6b7:f00e:5e56 with SMTP id 4fb4d7f45d1cf-6d2fce4bbfamr3413303a12.1.1798033269187;
        Wed, 23 Dec 2026 05:41:09 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d1c41a565bsm2169518a12.21.2026.12.23.05.41.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 05:41:08 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Sven Eckelmann <sven@narfation.org>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	John Crispin <john@phrozen.org>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Wei Zhang <wei.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next 00/12] wifi: ath11k, ath12k: keep settings over a firmware restart
Date: Wed, 23 Dec 2026 14:40:54 +0100
Message-ID: <cover.1798033252.git.julius@bairaktaris.de>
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

After a firmware restart mac80211 adds the interfaces and stations again,
but does not repeat every setting it passed on before. ath11k and ath12k
lose these without a word to userspace: the TX power of the radio, the TX
power limit of a station, the rate mask of an interface, the 4-address
mode of a station, the BSS color, spatial reuse and TWT of a BSS, and the
SAR table. 1/12 to 10/12 send them again. The 4-address mode is for
ath12k here, the ath11k fix is part of my AP_VLAN series [1].

11/12 and 12/12 keep TWT on when a second interface of the radio does not
use it. They are here because 8/12 and 9/12 send TWT again for every
interface.

I found these bugs in a code review with an LLM (Claude).

Tested on an IPQ8074 hw2.0 AP with WLAN.HK.2.12-01460. With the TX power
of both radios set to 25 dBm, the firmware reports 30 dBm after a firmware
assert without 1/12 and 25 dBm with it, in three asserts each.

A 4-address station on an unencrypted BSS stays associated over a firmware
assert, and 20 Mbit/s of UDP to a host behind it go on without loss.

  TX power limit   signal at the station   after the restart
  none             -14 dBm
  5 dBm            -24 dBm                 -23 to -28 dBm

The rate stays within the mask (VHT-MCS 0 to 7) as well.

[1] https://lore.kernel.org/r/cover.1797994692.git.julius@bairaktaris.de

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (12):
  wifi: ath11k: keep the TX power over a restart
  wifi: ath12k: keep the TX power over a restart
  wifi: ath11k: keep the TX power limit of a station over a restart
  wifi: ath12k: keep the TX power limit of a station over a restart
  wifi: ath11k: keep the rate mask over a restart
  wifi: ath12k: keep the rate mask over a restart
  wifi: ath12k: keep the 4-address mode of a station over a restart
  wifi: ath11k: keep the HE settings of a BSS over a restart
  wifi: ath12k: keep the HE settings of a BSS over a restart
  wifi: ath11k: keep the SAR table over a restart
  wifi: ath11k: keep TWT on while an interface of the radio uses it
  wifi: ath12k: keep TWT on while an interface of the radio uses it

 drivers/net/wireless/ath/ath11k/core.h |   9 ++
 drivers/net/wireless/ath/ath11k/mac.c  | 188 ++++++++++++++++++-------
 drivers/net/wireless/ath/ath12k/core.h |  12 +-
 drivers/net/wireless/ath/ath12k/mac.c  | 144 +++++++++++++------
 4 files changed, 258 insertions(+), 95 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

