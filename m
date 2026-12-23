Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797994856;
	b=Qaw2B6Znvx5d0VRt5Mxxfe6kHVyu52yMQun+5pReFe0389GrV6C6O3tupr4/G+TaRoKd
	 RgywbhUqsMcdeGxGVwV2UmAx7Tp0Z+Ve6heyMCHiym+oQ+ZTXvjNUQ/V3gOtpZlcRJeG0
	 E0vaNE6H29D2UW8HAd2NsDa7hICkAKgO5PRz/SeTiZmuIcN5oqfmveyGwYG7EmuayXaj1
	 j7jnVx9U1GSRQgrSEpi7jNC0UnYH7TRk4MRUiPk7sq5EnZ2QR/T5LGRb5RxMyXt+46U/P
	 nDNEbEfzYlXWjyhKyG9h9BLYq7V99PgDRiiY0Zlg9oBDPZ6baThH1zk+bQIIMwRsGLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797994856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ORRtqb0kuKy/vrq6J//1ZzlkchhRQy2rZENTUmc1b5o=;
	b=YDoZGsdug3eOoG+BsmtzgKc7gQUH9Z6aYaPq33rTqLKe1yr7McJ0/TK2VeKUw0L9mR4P
	 Fea2qgzx6Wc9Ce+cOnTS+qqlEQ046Rk8Cp4iREI1j5UI9pA2kqs3JkTWZ2JV2KalCfrj+
	 kKIfnVeO7pAAiK4ar37rTmv9uf7s+ewPUsVwJKWBmNeVfj66WBoBLr02+MCkOf68/a7J0
	 sr3OLX8qkgT/l9/hPFKnaieJsu9c6dQvMce7zlT45vsBVl61bv1c34gBw9ZrqMqP6ujo3
	 9Wyn6WbiWXDAPvEWvpoJ+OmBkwhyC5tgmuapZjcSf/PwyIkX6vbJ0ifAo/fatN2praQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="G6jfmY/h";
	arc=none smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC4A6606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC4A6606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=G6jfmY/h
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c50aaad19fbso170665866b.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797994854; x=1798599654; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ORRtqb0kuKy/vrq6J//1ZzlkchhRQy2rZENTUmc1b5o=;
        b=G6jfmY/h+96j19Nv1Z5HBT6WUo0H689lAQeAs1hd71jsoOrdywiEpw8+zpwUgZlCev
         0uecnu1ZaQLLlu0GmybNy1VjzaC0P1H6+Avm+5gQyg/M96B+5recieKtpdZFLjeJzyYi
         yooG01NQplthuBIELNUS/J3XDvLbWi9EYcX8Vxlv6pmfW6DTk2GQQ6w6TJjbz7PfldrE
         i857UYnnayWU0Gk+pvTuGdRhYUM9J7ARp94rMEeq2tKPOOJsWTt6WDXu/l4cs9bQOFYL
         fqSVpBtM+Lo/NqxYMRYHHLMVijz0Vb4WEORWNpLFdtWV9WK0L3dvPs4A5p44saqgFdd3
         R2lA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797994854; x=1798599654;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ORRtqb0kuKy/vrq6J//1ZzlkchhRQy2rZENTUmc1b5o=;
        b=JMTSDpWWQe+u1k+OJarUyTb00Lmcb5lZ+P2Dw+gPgFyw6CbQ/mv2NqsCbQVcebi6PB
         AgLZyl29CMKzixZDlM7lcUgZ51JXcHXx7/vg8jX6QqW7bk057UblKXhE0pOPOGsh6/Ib
         Ah2cj9tHEcD0TxdS5+VCpX+pC4FXNhvILWVaQwfLlHzRKgQZeM20mS1YRk0+QjahtAOJ
         M0DDpOQyx7Qy2NzZXuowsWFNztC9ZUEOXhZj501smJHnYlBmeD3o4lN+N7zOiOQLR88e
         CfDGt/KgrqwruF4WU10X1vc0JhCVgBdeMm3Q+z3nHtV3XnVFEzGIXtNtXDNClwAhF8pi
         eZMQ==
X-Forwarded-Encrypted: i=1; AL+hErGoDDf4RX0DiX3dtFryqB2Ycm3WIOl2KJBBcoE9JeMWaVAl824eGOPLHyUYNidpSE1lXAVsgqHmDpMPgWg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRlR8NWj3WqmS905TC60+MCDryJPephy2QthWOS9xhWKncZbAN
	ad/Dgphjx62X2VA58ZQ6hfNDgqwHIYTi+8Ado1wDCukTRjUIDWJ/SmsWcikPRuYzHw==
X-Gm-Gg: AZFdTZcGXKk8g+EJg9OgvlxQYmDgKLti59yFh8v/uw66RBik/3HEC9BzV0Am9/2Fn6P
	DFKr2kDXZgJaf8yhVxk1Mk+gCtY8+bHpuq/JhuCkSGmIwR2WBqVOYq0D+9ljcnrPaHZZpmLimAz
	BA1hXXN5FeRlaZ4YMDDZk3hK+2S2Ocm10JqU+nc1A393naszSMtxohJUzqG8jlBuUdpB1DrWpLs
	pBckMkeeb2Y3t8910n/j7tkwAl46kzGT38jmIQ43Ha5mth7vLIPtEKIX1ZGQrxzcij0h7fqAL7v
	S9+ZzexL/dSKxyckrOS8FoVSKfdljm5fRrMs6OCatAf8bs8gKwYfcKI2eCxwd/7I8ehQxp61FhJ
	I1yLkIYhafWyO8QAxM99nA/py4lnD2xLEOFpJ+W2hs6BJR1dDwG1OugXAcQfUNjHfGtQDB+DKmE
	7ZxbYiUfCZt4MPi4xcPyz4IjDfkNos1PFKnYbUlPqOTJIBNP/7yc+AhrHv79Fv1Ta0fQuGJQwQi
	CdhBdOKA8IqCqHPG13gNJS9uu8olaxEEa8CTcsOTP0nWDKZclOS3b5pDap/Jf0WsT9O1IWb8jZl
	K3EJZhzc3dsusZGCBHRPpURx3sxzWH6Wc3VYC5fUn4jDzYv78V1lR0TRP0heoQcSuENysV9eE0n
	rMohO1B2y+aNyRhEEnyFLzE7qSNSwq5V5i1wQkyZqEYD6rVUkZjJ35DTLvZKeLf5G6Ia2gFf3Us
	LtJdlUS1fb+lUmZm/kal9Nwb54jyWL/f7R3KvodGce0xjmh/X2iEQDKqY1Pw70lARqAbSm+h9qA
	EBuMBM/WNaQnYk37/t+Aj46Mt2JPSmj3Vt4nIFAEKvKXa3WPnjRubzOp1W6y+bQztFPT8st/BL0
	Bv3DG5/ZbMjMIwD9GIKkDSxaiuiIblso7g==
X-Received: by 2002:a17:907:1ca4:b0:c54:9fc0:dfc9 with SMTP id a640c23a62f3a-c59ea80262fmr298826066b.13.1797994853683;
        Tue, 22 Dec 2026 19:00:53 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a663265sm290831166b.84.2026.12.22.19.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:00:52 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Tamizh Chelvam Raja <tamizh.raja@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	John Crispin <john@phrozen.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Venkateswara Naralasetty <quic_vnaralas@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Sowmiya Sree Elavalagan <quic_ssreeela@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Sven Eckelmann <sven@narfation.org>,
	Gaole Zhang <gaole.zhang@oss.qualcomm.com>
Subject: [PATCH ath-next v5 00/15] wifi: ath11k, ath12k: RX fixes
Date: Wed, 23 Dec 2026 04:00:34 +0100
Message-ID: <cover.1797994596.git.julius@bairaktaris.de>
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

RX fixes for ath11k and ath12k. I found them in a code review with an LLM
(Claude).

1/15 and 2/15: the drivers took a frame with a wrong checksum as good when
the hardware does not look at that checksum. An IPQ8074 access point
answered 50 of 50 ICMP echo requests and 50 of 50 fragmented UDP datagrams
with a wrong checksum, and none with 1/15.

3/15: with frame_mode=2 a station can send under any source address. An
ath10k station in 4-address mode sent 200 broadcasts with a forged
source, and all 200 reached the bridge of the IPQ8074 access point. With
3/15, 0 of 32 did.

4/15 to 6/15: flags of one MSDU stayed set for the next one of the same
reap.

7/15 to 9/15: RX buffers and link descriptors leaked. 8/15 and 9/15 need
a fragment behind an entry with an error, or one that is received during
a CAC.

10/15 to 15/15: missing checks of what the descriptors say (10/15, 11/15,
13/15, 15/15), a wrong DMA direction, and a debug message that reads a
freed peer. I know of no firmware that delivers the descriptors the four
checks are for.

I tested 3/15 and 8/15 to 10/15 with KUnit tests around the driver's own
dp_rx.c, in QEMU with KASAN and lockdep. The cases for these bugs fail on
v4 and pass on v5.

I used Claude (Anthropic) to help write these patches.

Changes in v5:
- 3/15: v4 also dropped the 4-address frames from which hostapd learns
  that a station wants WDS, and such a station could stay without its
  interface. They go to mac80211 now.
- 3/15: compare the address after base_lock is dropped, and access
  use_4addr_set with READ_ONCE() and WRITE_ONCE() (Sashiko).
- 8/15, 9/15: new. 10/15 returns the link descriptor too (Sashiko).
- 13/15: corrected the message, 14/15: corrected the Fixes tag (Sashiko).
- v4 14/14 (monitor reap timer) is gone, Gaole Zhang has posted a fix:
  https://lore.kernel.org/r/20261216093803.696747-1-gaole.zhang@oss.qualcomm.com
- Shorter commit messages, rebased.
- v4: https://lore.kernel.org/r/20261206164412.2654357-1-julius@bairaktaris.de
- v2: https://lore.kernel.org/r/20261128172220.922376-1-julius@bairaktaris.de
- v1: https://lore.kernel.org/r/20261122210525.2076058-1-julius@bairaktaris.de

Julius Bairaktaris (15):
  wifi: ath11k: only trust the RX checksum of a frame the hardware
    checked
  wifi: ath12k: only trust the RX checksum of a frame the hardware
    checked
  wifi: ath11k: drop decapped frames with a source other than the
    station
  wifi: ath11k: clear the crypto flags of the receive status for each
    MSDU
  wifi: ath12k: clear the crypto flags of the receive status for each
    MSDU
  wifi: ath12k: clear RX_FLAG_8023 of the receive status for each MSDU
  wifi: ath11k: refill the RX buffers of a reap that completed no MSDU
  wifi: ath11k: decide for each REO exception entry whether it is
    dropped
  wifi: ath11k: return the link descriptor of a dropped RX fragment
  wifi: ath11k: check the pdev id of an RX buffer cookie
  wifi: ath11k: free the rest of an MSDU whose length ends early
  wifi: ath11k: fix the DMA direction of a reinjected RX buffer
  wifi: ath11k: check the RX error codes before counting them
  wifi: ath11k: copy the peer address for the RX debug message
  wifi: ath11k: drop a raw MPDU that comes in several MSDUs

 drivers/net/wireless/ath/ath11k/core.h        |   2 +
 drivers/net/wireless/ath/ath11k/dp_rx.c       | 367 +++++++++++++-----
 drivers/net/wireless/ath/ath11k/dp_tx.c       |   2 +-
 drivers/net/wireless/ath/ath11k/hal_rx.c      |   3 +-
 drivers/net/wireless/ath/ath11k/hw.c          |  22 ++
 drivers/net/wireless/ath/ath11k/hw.h          |   1 +
 drivers/net/wireless/ath/ath11k/mac.c         |   2 +-
 drivers/net/wireless/ath/ath12k/hal.h         |   1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  10 +-
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  11 +
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  12 +
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  12 +
 12 files changed, 333 insertions(+), 112 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

