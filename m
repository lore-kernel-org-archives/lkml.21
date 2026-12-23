Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798007865;
	b=jLeMcGZlwjr0N95iKWIth+xQC89zpKWv6+X7qceP8dAHuQpoTDZbcv6HQb+Nq1c8AyHc
	 p47IMr+5gR6NzeJVsn0l29uyOtYpzGiBglbeapfg7H3b9mbs38Z0iA492efR27PLSJ7kT
	 BD9mKwoaWscT2uwh4TnHK2AxYlrTQndfhuZ6lJJbr2pIiQOG5+JYfQGdAFDo1ykVnyrnY
	 aZ0IMvuWzdPhE95+v34IPnU9BHT7ivNSQw+TtNVDTA9Y1ZBmI8IXdMR/AHV4w/OOvNH3W
	 v93y1mEgJuWVdFStCZ+4ClRhXIzMoB7s/T2B+OJRg8WAZntp8wjFFrbE/Px4cRO36Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798007865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EBgY8V/Pnbj7TicE/BBjmqLr6K4v4ljyDq3bYFV8msQ=;
	b=NCwI+BPRNOHHMUFpVr+BQgxnkn2OfDGIYUQJ1Bodb+w8BkG4xSMWf1DooFhxFulOsl8B
	 ytWFw0vw106fJV3nvO4uYxwDF8K88rb/sykH23NJGWOR+/FjaWxpllT38aylEtwnxbq9y
	 ku7AhYFfoxrzUBus7XuHb4XXoi1pIKIcCm+7+7rtU0Itzkdcsuf3YNRJw0Sm5GdmsONwr
	 sFvudpylC1QBxlbpIxehaht6gYC1X2D9p21X+p9BHyUfWHJ5+h1ItRxypO6ApatQ7htM4
	 pNPphEsGPfE4440rUzfAogrqMI6DI3vCY/CQppJ0+UlFgugJ2U8yNWSExKxgq9aXe8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mOlK9MeO;
	arc=none smtp.remote-ip=209.85.208.42
Received: from mail-ed1-f42.google.com (mail-ed1-f42.google.com [209.85.208.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6630606A333
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 06:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6630606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=mOlK9MeO
Received: by mail-ed1-f42.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so1969958a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 22:37:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798007863; x=1798612663; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EBgY8V/Pnbj7TicE/BBjmqLr6K4v4ljyDq3bYFV8msQ=;
        b=mOlK9MeO/6B4BF644oGnkxInjqnKJbYwAg6175PMoW5cgFBLzp79ZO27RF4FTxmdJh
         VFPY4obxLLQEM6/eiBdUdRWl374BOg1Dts/NLM3qVuc3hGoBnnJpWKVNsGnQlTF4GtXR
         DW3CyX07anLrgwq1NOKKWCbSBzxGM4/N3qwG9RhI4by50NSar4Zky1pY9CuyTJN7X33l
         ZHy3JmYELoX2b1ybrdajYXNTSHFiQU/4rV+4MGeSmiOOGWdkDArZ6yIaS7nQD+zAHnrl
         csnsr3RO/Nab7R+dOiSptyX0Lna1bIaBQWVUhE+WzM/PufXu3rqUQNucKR0iSalYBETl
         bfiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798007863; x=1798612663;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EBgY8V/Pnbj7TicE/BBjmqLr6K4v4ljyDq3bYFV8msQ=;
        b=a/HASi/x74QsZ89cSZgyQZ9CzfW7eGycLFssZtNmFSnuXxbcyo//cAeC3HPNvzbT3q
         5TfxCu/SS8hg6CPzINU/s1op4C2n4mMU7SFU1OZhigt+vBez/jvpuci8QLgRF3SL/DlK
         uKJuRkhDRFZX88BQWe1HyHWl0QsfSbdhOZLhrG7VJie4f/PT9tsv/ErzhsetAhs06MXg
         tFDiqECepbVAgzuLpxXa/qqxgCe/E5xs/Cjqe71btT7Bf1jL7aBU9Oe0HuwQFdpbbmed
         RZb9TGoKD/nBgHPD4adB9CoNQsk2sMzHlJ8SF0X2vCPS8cQZkGWLoSiSoQFOLHlC4S2g
         /90Q==
X-Forwarded-Encrypted: i=1; AL+hErFDYMS3KDyKd17oFJxnROZLg+IZD47Z+t7olC+y8ROAJ2zRor1tsHFmbHuGCmleC2OnZsb6YAvMY7XmwKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGauTaMZ5RE2JREykHVgRm+wzh2hYX+NNFPvPN8ofCuZ+17fQU6
	hI5pR/Sx62rh+5rNuDhDMKuwL+zU5fGth036gW1wLYkJH9J4Ho7Q2vZMqPVNj7VSpA==
X-Gm-Gg: AZFdTZeQP8Cg60LmqGQhuy4AzdO2NsbtBHQZ4EcTDOWlExTyBu7AIurHrocedKtXAQT
	eZyYm+v0vBQ8HbucIvk607ZXSLeWpP8IU2O+x/EqKkU5hlTYsak5uM2ewN/Aa440sGaN0oSk0mG
	/jh9Ms2x+EkxNiPr/ENHWi63553gGDtypwy+zJFj9uRzfin35Ui5Fh/QK5UbYjkyflMBdkeqpaN
	2ROGBG8JDTbTrQpgeWJXhTmizWLuk7DqIV7pxP9/rNdix74x6ymiz/0df2vXjG+vJ4VXHttVh/8
	HYaJo7EAHxjkgUOK44woyT/FxbHVnh8/yohciPVfCDqGiv4CKYBa27b1LZJVB27TlAPRjUwKa3d
	e01rPvJcOUoCGZZerUxCKL0aWBGaVeslfce8YTuz7vC1/GBESuGMv1jx2OxGy0Uib4ODtOc8qsG
	X7J8JqnK509dIaX1BMBHEtheJdwO3etG5dOoW2vjDHblOe1A9bD0sBhnZqCdgY2Z/Y8IN8qmq3o
	CA8CMhN/b9hf9MJhj5Xqn4A6ZKAUtxTT9yPRN6zv5yrmfeq7Q+JmdpI5PpyafW8+qom/FdNX2b4
	zHpmTgz80g5RVDxjMN3ljy7oVXwEooYVSa/rO+XCQYB7N2Z3MwqkHOZnn1vBvkn/D5gDTkprWgE
	gRNSqV8doL2wEzWtuPZL/j3ysLJXaKpQLWgeydFVgYGBDvi84HjMgXZAlt4lXkBHwrk3pU58Mpl
	rX+AJNR1CK5arb4RM57NXVWgGPwwUbYZZjhCWrb2FcDe1DztBVi/dx5CjnweWlZhGzCADVGna3w
	mfJhzSW5S19eh7B4QK2jmUFzglItBYppL5JsFalrFt7dgswYh0RkK/7/H70si1gwPSikXZU/F+K
	wM2TEk5qu2IPPEvzNmIbCU762P6rFeKL7g==
X-Received: by 2002:a05:6402:c193:b0:6d4:f0cb:68fe with SMTP id 4fb4d7f45d1cf-6d4f0dab6ddmr195004a12.15.1798007862974;
        Tue, 22 Dec 2026 22:37:42 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d2b6931892sm1447816a12.12.2026.12.22.22.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 22:37:41 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Kalle Valo <kvalo@kernel.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	John Crispin <john@phrozen.org>
Subject: [PATCH ath-next 0/5] wifi: ath11k, ath12k: RX fixes, part 2
Date: Wed, 23 Dec 2026 07:37:34 +0100
Message-ID: <cover.1798007841.git.julius@bairaktaris.de>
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

These are RX fixes for ath11k and ath12k on top of "wifi: ath11k,
ath12k: RX fixes" v5 [1]. I found 1/5 to 3/5 in a code review with an LLM
(Claude), and the TKIP bug while testing AP_VLAN interfaces.

1/5: ath11k reads the RX descriptor from freed memory when an MSDU
does not fit its first buffer.

2/5: ath12k does not return the link descriptor of a fragment it drops,
the ath12k side of 9/15 in [1].

3/5: an EAPOL frame inside an A-MSDU reaches mac80211 with an 802.11
header the sender wrote.

4/5 and 5/5: with frame_mode=2 a TKIP station connects, but none of its
data frames arrive. With 4/5 they do on IPQ8074: 10 of 10 pings from the
station get through, before none did. The frames to such a station have a
bug of their own in this mode, which "wifi: ath11k: give an Ethernet mode
vdev Ethernet frames" fixes in the AP_VLAN series I send next.

[1] https://lore.kernel.org/r/cover.1797994596.git.julius@bairaktaris.de

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (5):
  wifi: ath11k: find the RX descriptor again after growing the MSDU
  wifi: ath12k: return the link descriptor of a dropped RX fragment
  wifi: ath11k: drop an EAPOL frame behind the first MSDU of an A-MSDU
  wifi: ath11k: give mac80211 802.11 frames of a station without decap
    offload
  wifi: ath12k: give mac80211 802.11 frames of a station without decap
    offload

 drivers/net/wireless/ath/ath11k/core.h        |  1 +
 drivers/net/wireless/ath/ath11k/dp_rx.c       | 12 +++++++
 drivers/net/wireless/ath/ath11k/mac.c         | 13 +++++++
 drivers/net/wireless/ath/ath12k/core.h        |  1 +
 drivers/net/wireless/ath/ath12k/dp_rx.c       | 25 ++++++++++++-
 drivers/net/wireless/ath/ath12k/mac.c         | 12 +++++++
 drivers/net/wireless/ath/ath12k/mac.h         |  3 ++
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c | 35 ++++++++++---------
 drivers/net/wireless/ath/ath12k/wifi7/hw.c    |  1 +
 9 files changed, 86 insertions(+), 17 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
prerequisite-message-id: <cover.1797994596.git.julius@bairaktaris.de>
-- 
2.53.0

