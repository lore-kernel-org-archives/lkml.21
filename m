Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976502;
	b=Le8KhmZNgE2uN67Zl/HVdBHWqr0047yjVt1ZkOn8tojWi+m8JuWDu0sAZAbyZnXHqqBQ
	 ua86ul5CXT3JlNpIN9We9DSxQiWqZDhAVEoul+T1qachNJk9mxD1D5UoPAytDISre2c/n
	 mg56pLiV858OaA0Z1sT9npjoozJcYUFN34Y9+nbuiHxve0EayJdHeXErbdqgqnqmAhzuw
	 5+4GAGDfSo3LqiRSTWoedH1dFfu1/Zn0nJwAYu5JiEDaw0Xp1tVaZccMPrNyu7w+glF+0
	 Tav2QvEyrqnil3a8l1pyKojJXU4b1uLXfbdEdzYHvQYnoZmo4CdF9tRaI/C+jPfPUEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976502;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3v68SKmqq/GZVJ2D+sCGRXSNuAzPsbN5WmdOfLdXEsM=;
	b=4HAtK7RDmHrOye1sEJURM1zmNps9ZD+u4CmQ0buzbGCK2+/HwZUC/y+fr6MezBDvFdYi
	 bJZ3bsU9oEzj5bxJ95ZyYmLxfqXY77rRz7IhdyHy7Y529bheVVhL0BRv6sdngJfHdRl/V
	 sPHi8Uo30C8PaZsCz1W8SgbUoks7DsslauCmIIQdgacvmDNSO/cYi4uqOTKrA9YWXm++2
	 8XVqqnARH+mhz31d2jD+mtUGKPMNfQAkxZzmv+ct4tT4a9/5ZJfXGsgX0jvFMfR/tWEvQ
	 cQXR/1Y0tfYIYtl+lotjyKn3vfS17LNUFUIcZVtk+LINBYuiihFwitgVA4caje5z2tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NyiL9hhw;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30A34606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30A34606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=NyiL9hhw
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bcbb79c939so1526432a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797976500; x=1798581300; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3v68SKmqq/GZVJ2D+sCGRXSNuAzPsbN5WmdOfLdXEsM=;
        b=NyiL9hhwsZFvkVyPpcn4pdPPMlUCzZCEZYFOktKNliJ8hk1ISgwGByWWZWF6bbAC0b
         eStCHkvbxvsVhKP33VJu/je1dB753wQFHZ3b9xac0bJkaeSU4EAkD87e3DNQsMpg4KmX
         TcYYScSfGWrUEtmhRDTGV+JrCwfOzJno4WzsfLV8gzAcobSSXnBMtApXpoZE4Ms7YgGo
         Fq1/A70VyMr/NA6k6ZNwsBzkbIjX5G7Zp2OfbefCZ/fDOVW59ZIFYaZkukKr/9v8m4HW
         icJeSpqUeGva92b5IDrWAwZJbOKXjP31T/pCTPJDVGJhfTCWNey8Aq2W9fAII4UYNARt
         U1Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797976500; x=1798581300;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3v68SKmqq/GZVJ2D+sCGRXSNuAzPsbN5WmdOfLdXEsM=;
        b=adStzITrUkloqj5eJxFrf1tMI9D8wMeYzwQJSdRtdOgGw+KFazHRBG3sGrE5l6t0Uy
         m2qUhXzyxI0QPFpmlJItnb05ypke2kEprsSk1iCujYHbZwyhB7pgW+wzSnT/qE9OwSqV
         eiI73RhTjnNSrFrA3djfKME7FQJYDUmFwFJKJNaJRtGCiT4KkEGtRGKcj5qTzOSZApFF
         8ydNJHd5xVOYUPODEuTpZMeKMFApM33DpDQe2J20qvNUuIyQl/TJol1GKVZmrW7UQmfH
         oiXXTsuMipl4lS36l3WdksCpelaW3Z5hs4X87+okNTCfnX+rTfKjdOJ+7rMgzHWib249
         3c0A==
X-Forwarded-Encrypted: i=1; AL+hErFW0cmU5EYKW+Ni+ZDK7M8ovcyqgeanwHuXzPAL9SWktSMUmZSfJ1b4oSo8EOEerWFQWk5qnVSeAfkJPDs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEfjqI5qKjNKDxEu55YvoD6uwxw9D36ObleG0Aq9QskO/ECkjMl
	WQAGPHmH7JGi6tTaEbnkGv7SAwVUTisJnnmfd2qI750VO6+UVzprSCYEnkef1ZjBhw==
X-Gm-Gg: AZFdTZepib6fiQ7rjmVF46sPszC7n3dnZrRFubugeTsHdX4c3R3GcASAWYIizidDj2T
	sGoh/sYFXvBtR+r7C4F7BvIjq2Bq6gVcaoTrOaWTBoQ2aOO5CTz3pYUpAyfDxLC8Eo777P3fGQQ
	sBs36+l42K0AtcJS0MUONr6v0T+pFHvwKPAwXP6FYp+23WcOj4Klz7wHbnbpwKCNWgzIDmCoc8D
	So43njtn5gXaTfjLLgy8J6T38Fql1E4S9ZtnsRsDVhqZp51jtKKS1m8BY/V+AzOQSNjZi5Xd545
	3rBSIJRHdlwl1/zuwWLqE1Vqe/WrUtvV7EcRHD0qVFtg+xK30pmCNu3GY1q2Ep3F57CMkATsI6d
	z0kwI3rJLpWiRcFuiXYqWn2J8HqDi1qwj+7Orctje9+0JmRKqj3/beu8DsNgi7mX7yxUdP2waA5
	6RucwGYwYcvzlyOtJ2OsaXw7xTtxpYFX02uUvAdYCr8YPH778ypxAEcCKYVgB7+Aq7+luvsONb1
	VgehlNFl5MNzdyMFzAs+giwCOV3FaepNMww70Ik6WGsF0uCOXBpYbRO0OjsvH81Z3AcijkupNdQ
	khQ018RjylSeT+93o/GtcptIkn8XSUuqLBbGyv6VSh9HlDRULADdCjRPPPi9rCKBSNCx+8pCYJE
	9dHM9EDSTlaegfzxG6w2gT0DpfsbwNWRk/ax36V/dag8BRRso+KgRVKrkS8Ggt5jU07rlSSjuNE
	U/xzo/FAgV5CK3PnMRlRVblE+HHboJiGI2ZakRUVd0JIR1IiCKC0A3CfwGjJy3iXQwpjugaxTxT
	2dpbhFRb6X3/Shh7Zp23IgjqbZEYE8YjMNiBLy9BvkmtkFayUT3Jth9+3g16DvnIIM6zOUhNF3K
	GbWd3EUSUGzjiGCS0zzt1BbrWo6S4aE=
X-Received: by 2002:a05:6402:234f:b0:6c0:88dc:ff72 with SMTP id 4fb4d7f45d1cf-6d2fff8efc1mr2252029a12.26.1797976500582;
        Tue, 22 Dec 2026 13:55:00 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([207.22.62.70])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm2051375a12.16.2026.12.22.13.54.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 13:55:00 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: Jeff Johnson <jjohnson@kernel.org>
Cc: ath11k@lists.infradead.org,
	linux-wireless@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Florian Maurer <fmaurer@disroot.org>,
	Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
	Vasanthakumar Thiagarajan <vasanthakumar.thiagarajan@oss.qualcomm.com>,
	Rameshkumar Sundaram <rameshkumar.sundaram@oss.qualcomm.com>,
	P Praneesh <praneesh.p@oss.qualcomm.com>,
	Kalle Valo <kvalo@kernel.org>,
	Muhammad Usama Anjum <usama.anjum@arm.com>,
	John Crispin <john@phrozen.org>,
	Sriram R <sriram.ramachandran@oss.qualcomm.com>,
	Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
	Karthikeyan Periyasamy <karthikeyan.periyasamy@oss.qualcomm.com>,
	Rosen Penev <rosenp@gmail.com>,
	Jiale Yao <yaojiale02@163.com>,
	Manikanta Pubbisetty <quic_mpubbise@quicinc.com>,
	Pradeep Kumar Chitrapu <quic_pradeepc@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>,
	Muna Sinada <quic_msinada@quicinc.com>,
	Shashidhar Lakkavalli <slakkavalli@datto.com>,
	Julius Bairaktaris <julius@bairaktaris.de>
Subject: [PATCH ath-next v5 00/15] wifi: ath11k: firmware crash recovery fixes
Date: Tue, 22 Dec 2026 22:54:42 +0100
Message-ID: <20261222215457.2646267-1-julius@bairaktaris.de>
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

Firmware crash recovery on IPQ8074 resets a waitqueue under a sleeping
WMI sender (1/15), frees radios and ring memory still in use when it
fails (2/15, 3/15), sends on rings it has not rebuilt yet (4/15), and
lets cfg80211 commands crash the restarting firmware again (5/15).

6/15 to 8/15 are Florian Maurer's AHB recovery fixes [1]. 9/15 to 11/15
fix error and teardown paths of the QMI service and the AHB probe that
12/15 relies on. 12/15 stops the restart work of an earlier crash before
remoteproc takes WCSS down: a crash while that work sets up the rings
ends in an asynchronous SError. 13/15 keeps the thermal cooling devices
across a recovery, and 14/15 sends the throttle state to the restarted
firmware. 15/15 does for ath11k_core_reset(), which PCI devices use to
recover, what 12/15 does for AHB. 14/15 and 15/15 are new and were found
by an LLM review (Claude) of the code.

Tested on a Xiaomi AX3600 (IPQ8074 hw2.0, firmware
WLAN.HK.2.12-01460-QCAHKSWPL_SILICONZ-1) with both radios as APs:

- 1/15 to 13/15 on OpenWrt's 6.18 kernel: nine runs, eight of them with
  a second crash at a growing delay after the first. The router kept
  running, both radios came back and the firmware took the next
  simulate_fw_crash command each time. When the second crash came during
  ieee80211_reconfig(), mac80211 warned once in
  ieee80211_reconfig_stations().
- 14/15 on OpenWrt's 7.3 kernel: a cooling state of 80 takes TCP to a
  5 GHz client from 95 to 32 Mbit/s. To a client connected after a
  firmware crash it is 95 Mbit/s without the patch, although cur_state
  still reads 80, and 32 Mbit/s with it. A state set while the radio is
  down gives the same two results. One run each.
- 15/15 on the same kernel, with the reset fixes [2]: ten debugfs
  hw-restarts during the recovery from a firmware crash, eight of them
  74 to 216 ms after the new firmware was up and two within 10 ms after
  the first radio had recovered. Both radios came back each time. In the
  last two mac80211 warned in ieee80211_parse_p2p_noa(), as it does
  without 15/15. On this device the SSR notifier of 12/15 already makes
  the calls that 15/15 adds.

I used Claude (Anthropic) to help write these patches.

Changes in v5 (v4 was not posted):
- 14/15, 15/15: new.
- 1/15 to 13/15: code unchanged, rebased onto ath-next 6c17058df513.
- 6/15: the sentence on the pcic change is dropped from the message, as
  agreed with Florian.
- Christopher Griffin's Tested-by added to 1/15 to 6/15 and 8/15 to
  13/15.
- v3: https://lore.kernel.org/r/20261121230731.1206043-1-julius@bairaktaris.de

[1] https://lore.kernel.org/r/cover.1793531790.git.fmaurer@disroot.org
[2] https://lore.kernel.org/r/20261219055956.3803827-1-julius@bairaktaris.de


Florian Maurer (3):
  wifi: ath11k: don't disable ext IRQs twice
  wifi: ath11k: depend on RPMSG instead of selecting it
  wifi: ath11k: ahb: stop TX before WCSS is reset on a firmware crash

Julius Bairaktaris (12):
  wifi: ath11k: initialise the CE descriptor waitqueue once per device
  wifi: ath11k: keep the radios when a firmware recovery fails
  wifi: ath11k: keep the srng allocations when a firmware recovery fails
  wifi: ath11k: clear CRASH_FLUSH only after recovery rebuilds the rings
  wifi: ath11k: hold back WMI commands while the firmware restarts
  wifi: ath11k: release the QMI handle when the QMI service init fails
  wifi: ath11k: ahb: configure the IRQs before the firmware is booted
  wifi: ath11k: free the queued QMI events when the QMI service is torn
    down
  wifi: ath11k: stop the restart work before WCSS goes down
  wifi: ath11k: keep the cooling device across a firmware recovery
  wifi: ath11k: send the throttle state when a radio starts
  wifi: ath11k: stop the work of the old firmware before a reset

 drivers/net/wireless/ath/ath11k/Kconfig   |   3 +-
 drivers/net/wireless/ath/ath11k/ahb.c     | 135 +++++++-
 drivers/net/wireless/ath/ath11k/ahb.h     |   4 +
 drivers/net/wireless/ath/ath11k/ce.c      |  16 +-
 drivers/net/wireless/ath/ath11k/core.c    | 123 ++++++-
 drivers/net/wireless/ath/ath11k/core.h    |   5 +
 drivers/net/wireless/ath/ath11k/dp_tx.c   |  11 +-
 drivers/net/wireless/ath/ath11k/htc.c     |  22 +-
 drivers/net/wireless/ath/ath11k/hw.h      |   1 +
 drivers/net/wireless/ath/ath11k/mac.c     |   5 +
 drivers/net/wireless/ath/ath11k/pcic.c    |   4 +-
 drivers/net/wireless/ath/ath11k/qmi.c     | 391 ++++++++++++++++++----
 drivers/net/wireless/ath/ath11k/qmi.h     |  38 ++-
 drivers/net/wireless/ath/ath11k/thermal.c |   4 +-
 drivers/net/wireless/ath/ath11k/wmi.c     |  44 ++-
 15 files changed, 689 insertions(+), 117 deletions(-)


base-commit: 6c17058df51333bde765894cdb421862187d8c9d
-- 
2.53.0

