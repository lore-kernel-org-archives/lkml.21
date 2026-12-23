Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798028489;
	b=CDQvYPpFN3EKUH6tbNJmxlUmN011AHrpkePSDa3fsXW6aXVWa588xj6Sz1wKxB+emRgF
	 KgixugmtEwUn9i3aDAHlVpdX7Hus5NRj8OdblWX0FiBJbqSFi+11IAXPFrPrHmvpleEyA
	 zcXRKfs0yDYPR8qs1KHdOQAxKI43ESzZkM95a8UrWCwyyFjumKPhtF/CC9kNrTby26GZG
	 nAjMsEnT/64HAvu+pzhx0eD+3ZpP7nCE0mNtn5WDf6LOEJpf8/TbJIG7jWa1hz0vTkMXA
	 Q84fcB5bZGACobhb4PvH7JMBrhJ0vBHaI9KMaN7ooDzzX7EirVrfs2fSyFENyXPYbbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798028489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=qn+luHf0YDmWW9Ytcb2pupTaIC7UNTKeIYQyFb1016U=;
	b=fo7ytHUg8dISIgov7oKHHGT9WqOhMnDlrVV+K9RVS5eWVjIAJ2DTK9GJjMT3D+tY99n/
	 1oUA47No7UoZUw7aj1rbD75D6y0DRHWOW89I43DSLHIUupaTF4qIDmHBepH4oll94bncm
	 TRsH+Q8Ls1tciqbgu8UROaCWUYFtXaJnPVo+XbZszhzm3p2a3vOfduCFPtI/VOkaC2Jcz
	 AVJ3MQ3GIDuyk0fmcPR6RJYIJDaxjPHTjdHqEA5yyyFjQe5Pi/3/RLXAULeqbu1mcfh5J
	 OPmqotxqq0B3RgIcUNxrAkvHaZiHA9qyvpSm9q3pEa+P5xFTrxGV/MTLg6kZITj0Wrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vvdMHtT2;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 785D060A2622
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:21:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 785D060A2622
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=vvdMHtT2
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c56c8410f28so362729766b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 04:21:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1798028488; x=1798633288; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qn+luHf0YDmWW9Ytcb2pupTaIC7UNTKeIYQyFb1016U=;
        b=vvdMHtT2vXU+/sIwUctZhPrm7nGFK8IAFFBPumP0C0QIpukodDPf03nKzz5uRLymoV
         efZNQTX9m+X3RAtBo84S/jROghn9TwFrk9PcgryWg0J+aIl+Gpj1cDIE9DsYEaGpt2zm
         ToNpRB7yf0AFv+QnWI9UZpOLH8wwXrUdKEH6htyF663ABR7iDZ1Ir5/81UYTtdrzVYCU
         mNhfyDDugGacAj0JnoeQd+3tQpKqJaKGd9Slg4sjz37kb3G/UhenoKwiIlcmYLG9jyMN
         kvqXHzP2iqCG8qj/FD+NWaFjE4+PrTo8b9xSxHkM1dnxfK1HeqCaCdenEuyxGUkc1ExE
         X12Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798028488; x=1798633288;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qn+luHf0YDmWW9Ytcb2pupTaIC7UNTKeIYQyFb1016U=;
        b=qXi5Lz0cj32oCCgjpcNJXmnrOr8Jvw5hyl1C/nAE9P2NsE8I+ZbaJoh39ynLeyifOO
         5C9UtlNsvdrvt83JD/rQiBWl03vYZHDvD2sQ90ezJgapJDMYNyP5GCdSHmrzckFTqvv6
         Si0yfURXyya+UV9ZCNk+GR3PWfF+p2ut9kVjMfbJLIThw/pIY/sQym8QdawXJ2wGu+MB
         /D2/yI5N2CxFEJ3wUwINtlK/NyBEwYzim8mGpRsD7JXPyzzKJwcZVdh0N5xVuTOwiQi4
         q8sOs+pM+ggb9KIADaM/cF/sHqO46jcpquj0xkfwoxaqMNqSKbakFM0GFfZ+v4x/Y26W
         eVDg==
X-Forwarded-Encrypted: i=1; AL+hErGWIMVKP3kRy9Q7VIpY898s75cDd6cmOpMoaOJ0vTAVLKlH8jxCm2iG2StB0z8wD7NjZpDPwyoUFxKA6pQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFxkfFOTfGwwgYDZcECwuMXDJbIaJWMukIxSuWdRP2gS1ZrBC2e
	Re/OnvLFiRmZmh/aKHRjt9GWoIBwZO6Yj3zjtdkg9lDK3cwvlyO5pgpRmQmj9m9YnQ==
X-Gm-Gg: AZFdTZcqV5SPUCNmGjORY+EPyoZaPf9oHBsmtFXrvkoAxow9lwujrSoPNvpwWFKZK+q
	JsWecfUMDjrlOcu5Ot94O+AtdJRljA5/s9xYRLpPiRTvACW4Pn2ZhquVwxbBiBYNTWu76vHt87G
	ujh14xHCa8qcfwW60LmEwaO60nOMaV+ax357uDnCE2qIAuhFpFULzhCf8KtzVv/hs+hlPLHebvz
	RSI0zhfgGa6d6a98U7A55nr47U1XVBqVTBD1Dk4lf1NWdFF5HB0Hz3Q9uDRLhM+S88EEWFzggaU
	Mt6BdKFB3hJ6AKHPNXPJe2vzluf5XBd0fO9YhsG2FdgpIDTjL0JeusUU5z2Ndym2lNbgiO1POCr
	fIOJsLdxfhRAbqrpYpE9lVUKYqFGjs0GKLrkM9Mh/yRPjM1o/EqQVzcotq2lLoanznjj5b1utLb
	mdPEe0sss+2nBngg7KMg9ThP/J/l29OUzuU16HY+QKZU//xekvrWJ5oTy9DF/uBaXLVJ19dbago
	MpuSGcJ2tqzkGguVKMVZ8R/+ntyj0CdEcV3QBxNYP3EdmZ+tDJP0oHHPIQMT1NwKhjwCx0Mrsae
	/1nxOzSXy1+zFuor96+i2bvIn19s89spjLQAomXqXB91QyY2etZXx1PJG2yVVbZaS3S3QvNwgED
	rFCjMNT0sXfcHqAn04Zjc1murkaCsIDjEeooiDloirVBtc+448Gbz1L9jku6LS+W1X5V3bE2VaE
	S7mQQOEzG9V7lDy5PYa7M6rqb/IOKWnvIo1BxB3egieYOjsUaSJ8LyrGhxCgUjYaHPkvi9iq/DM
	M8IkMA5WqAN+hmxLpvqrFIn53Jp8IdR0LoyaSZ/KkvsH9m0iZ2c023CxPrOMbYtK1JqzbFI6cp/
	CQsod4+5rRek2lCFb+/OG3FfYt1WMuMA9A==
X-Received: by 2002:a17:907:d310:b0:c3e:2224:1b86 with SMTP id a640c23a62f3a-c59ea5d4c59mr387343266b.2.1798028487747;
        Wed, 23 Dec 2026 04:21:27 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([113.30.223.165])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5999fa7f9esm318152866b.0.2026.12.23.04.21.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 04:21:27 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: linux-wireless@vger.kernel.org,
	ath11k@lists.infradead.org,
	ath12k@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Kalle Valo <kvalo@kernel.org>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Kang Yang <kang.yang@oss.qualcomm.com>,
	Aloka Dixit <quic_alokad@quicinc.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>
Subject: [PATCH ath-next 00/11] wifi: ath11k, ath12k: monitor mode fixes and filter flags
Date: Wed, 23 Dec 2026 13:21:15 +0100
Message-ID: <cover.1798009677.git.julius@bairaktaris.de>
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

1/11 to 8/11 are fixes. The users of the monitor status ring overwrite
each other's filter, and the chips that receive a monitor's frames through
the data ring keep the filter of the monitor after it stops. When an AP
switches its channel, the monitor beside it stays on the old one, and the
radio divides its time between the two (7/11, 8/11).

9/11 and 10/11 let the hardware leave out what the flags of a monitor
interface exclude. 11/11 shows a monitor on an ath11k access point the
frames that the firmware sends by itself, such as beacons.

On IPQ8074 hw2.0 with WLAN.HK.2.12-01460, an AP with a monitor that goes
from channel 36 to 44 sends its beacons every 102 ms after the switch, and
every 204.8 ms without 7/11. A monitor without flags captures 87 frames in
the time in which one with otherbss captures 88, control 111, and both
together 347.

I found the bugs in a code review with an LLM (Claude), except the one of
7/11 and 8/11, which I saw in a capture.

I used Claude (Anthropic) to help write these patches.

Julius Bairaktaris (11):
  wifi: ath11k: do not warn about a vdev without an interface
  wifi: ath11k: tell the firmware the real size of the RX buffers in
    monitor mode
  wifi: ath11k: restore the filter of the data ring after monitor mode
  wifi: ath12k: restore the filter of the data ring after monitor mode
  wifi: ath11k: set the filter of the status ring for all its users
    together
  wifi: ath12k: keep the monitor filter when ext_rx_stats is written
  wifi: ath11k: move the monitor to the new channel on a channel switch
  wifi: ath12k: move the monitor to the new channel on a channel switch
  wifi: ath11k: give a monitor only the frames it asked for
  wifi: ath12k: give a monitor only the frames it asked for
  wifi: ath11k: show a monitor the frames of the firmware

 drivers/net/wireless/ath/ath11k/core.h        |   1 -
 drivers/net/wireless/ath/ath11k/debugfs.c     | 133 +++----------
 drivers/net/wireless/ath/ath11k/debugfs.h     |  18 +-
 drivers/net/wireless/ath/ath11k/dp.h          |  17 ++
 drivers/net/wireless/ath/ath11k/dp_rx.c       |  76 ++++++++
 drivers/net/wireless/ath/ath11k/dp_tx.c       | 177 +++++++++++++-----
 drivers/net/wireless/ath/ath11k/dp_tx.h       |   4 +-
 drivers/net/wireless/ath/ath11k/mac.c         |  82 ++++----
 drivers/net/wireless/ath/ath12k/debugfs.c     |   5 +
 drivers/net/wireless/ath/ath12k/dp_htt.c      |  56 ++++--
 drivers/net/wireless/ath/ath12k/mac.c         |  48 +++--
 .../net/wireless/ath/ath12k/wifi7/dp_mon.c    |   7 +
 12 files changed, 378 insertions(+), 246 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

