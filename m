Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796575456;
	b=Q4qnK1WqYuxkGKzIMojUyQrTn5xOLASerZzvq2Nt9oWKSfOs/3SJVfxpx5RifznoHSpu
	 cErWiG9IYCcFD8dCAvFQS/TN0hdSlNSNbfmR5DJU9NkM32pMOJZ6Y1CUIc8AJ5yqgLVDv
	 TcndGYpSWZeWOdxLYWGpBca9LntMwvcIJVGjU4QJDbDiLccU/1V6XljsS0acEj9Jv9Cfi
	 e6Nl+VQarGMoGHiPfa0ypIIP7VIXkwZbRBvvecYCQ7YtBwiCx4KsRlJh9oyByXaC35+Lu
	 GB2SEg1efAGcr0x0T6PYiUnUWRKOiTtyLo3uXjjuoF/iMD058/qSxbK4DMxaRt0Qs7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796575456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Oc+/0V0XBIVw83S+dKB+0GyriSApOebWlmcVwMDyuWI=;
	b=2JDf8jghoSuBuFc0h6bsLz6VlDcHHwaOjYxCJxjagJFcoBKlRdxfMc7slv+nyARrMBZa
	 jRR75/kR2T3N7kmZjbC7zynRzbJ4OKXWjp4Sxkwbh8xQNFU6L4zKblg7L/tdQg2Phmmfn
	 hTXEYVR3HVvnvCT7UHxRX7kqtyULinPeZShgcApf8Yh20s1I4SpEru9yLZ4e25y76fEDB
	 fVme6bvrjpv0Z+GEVVeyprzFjon3WKAG8tfOfY988tkIhywrBQVD05g6E1IHzWzg1Wxcx
	 g0Y8qSkukT/hIQnqcT/CfglyAvIdw7zCQrgxJe07YBSWCSU9cD4wmZz3kc5CYCrMzlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=A1wF7vzi;
	arc=none smtp.remote-ip=209.85.208.48
Received: from mail-ed1-f48.google.com (mail-ed1-f48.google.com [209.85.208.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E784606A32F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 16:44:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E784606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=A1wF7vzi
Received: by mail-ed1-f48.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so3184885a12.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 08:44:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796575454; x=1797180254; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oc+/0V0XBIVw83S+dKB+0GyriSApOebWlmcVwMDyuWI=;
        b=A1wF7vziQxigPcOnID86mGuaRulbo8Jzu7I2NWCm0wdhCqJCC8r6sWSbBCuEF282iy
         sc430I18iVn+cC5L7nqL/GhaslafubOUh60qJjctWLgAzkE2/CajwBL0UCSbc6mSsBNt
         GRflbGadwxCL9HWg8sfFYLHi9oWbAQ/sZaBeiAggl6GZzBR0Ka8YNO12c4+8jVEtrEqv
         vGAPPZ+Yilqj4nyHqofrSP01/RbPrnzyE0BpxjNXvFivTjIxmV+nssGo7WkDnNtt0GRp
         tCjpGtVkeOzH9NqDPKX4OgPlo/+MP98iYieNsBf1qmsEmNKFRPVk4fxwhqmdkuK93WTu
         RjkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796575454; x=1797180254;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oc+/0V0XBIVw83S+dKB+0GyriSApOebWlmcVwMDyuWI=;
        b=qOUaVk2QEdWctiGlfGjDIIpSCAMfFJNwzYzla3Zs/8Q/URcPReTSSDNDDAbrXfGhGt
         I33jW0q+J0/NBOtQz9et7yzKFsbDtCA+/y9G/aip07m3TjsiTsIt/XVK5pKGaOu6oj4v
         s0Mlas80eVTrrr+rTmsR4WmjShKAFEOhS+8sLrSrNp+CetsFdlDKXrgAoLc9uG2Q3TU7
         RBc+cWSxmQ2vxvlyrisvSAcERhnwU3z3lT7+a6K1qpFmOnMyklK1uCDH7Kb90rPl4zpE
         ZPUMsmlDVnB+HvQL9eGgU8odxPT15W7EaOKY4w3BiNZgyPz6T4FKKSiAd/8NYxN6opEZ
         9ocQ==
X-Forwarded-Encrypted: i=1; AL+hErFw4csbDYr7xiiQL0a4ww4VIfZpUsg0CMaV3j+M39xtc9s6q4MQZvUX995Pfxko9Rw2Q1FqWaa2Eq+G/KA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2Yn/NFhqGMpOCMoCaX4g7x0kTCADax7GeUsFcA+LoIMtb+V5e
	teFI/P9j+XhDHZP3CinDmVBU/Yo46y3a6sINMPDqAdjt7iWEVvfnn5xkRiFalnePdA==
X-Gm-Gg: AZFdTZeezOSVRIF8qvXn7/3w474GGXGVToeExesfGSYQjNi26GpSqkYc6VM04KhfaZ+
	7SdgDHRVUZeej06H8uL7nEa7/dizBsVy8Soapoi4NqWnkF/TShl7BJSCx4PJWLgUwirFKQ/Ru3K
	Puy3DKO4y1aVCQr8gvSAnW5VxG6NhqiJcOYQJ3UEDLF2rvl44izC2QPmPII9Q+whN2Ren06e+Ss
	gkvhdKPveSDWrJy7ySVwdPFjJSKPoJi2CtqmQQVu3ngL+7b0RZObAjRmgLj+wN0eKc/I+vx9Ikt
	aRumNqJkLuksAmTkqnNkjxolSPw1i/VGvbTMGlO27T+taq1NH7FYEopY5W8JzRn3GqxBurg25KM
	DGmQES5M0UAkXBWHEGkCqc5bvMDUtbhoRguXSd2ZnMyp87AEvyOP71hO/KZEYdh7Eg01ltOsbmd
	YSSM5kRZ/U/ozQCrmXtraRwpncwns0edD9AHz6tUx4EwnBhpKA0hMeYpij2KuI3dl5flw4916cL
	DKADpT7A6qSZDa2+ijHyRAAuGxgP7s1SjOIBu/oBIvbrJk6P1x1e9dCQT7K4d2ZxP6dira/dHQo
	JSXYeNJHWHP+KbxrDK931vT+spMaepmo8CmQwmEb/WUNvwZ1IonB4sr58iKIHQJZfNwEXaKq+aw
	BI+9U9F5zLB2LoZwqkbBJDAvHw8qQauaxv9XlTUl++WmaI5j9VmiKz6fsqdmoeviJtQ4Zghej+3
	0vMSQ9rXbMMdcDbsQsZgN+2Fjo45CLWc6ownvz6+pNuatpO7IHUNGLHXq+MTmv/ApBtBQs63Syz
	icqrsH5jtabMbYaAiORIsmbBPlgu58j6ai4tkZM47d6Wd+4V/kIRPq4XnBUQpJqjJUJSaK4zem2
	9JgkxNRUW7RFik/YgyXi2DN/YbZT2c4Z0USg2CxqGsE=
X-Received: by 2002:aa7:d7ca:0:b0:6bd:2ed4:d0e6 with SMTP id 4fb4d7f45d1cf-6bd2ed4d290mr132572a12.39.1796575454385;
        Sun, 06 Dec 2026 08:44:14 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54aff5b2.dip0.t-ipconnect.de. [84.175.245.178])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbbff5263sm2708639a12.24.2026.12.06.08.44.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:44:13 -0800 (PST)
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
	Bhagavathi Perumal S <quic_bperumal@quicinc.com>,
	Wen Gong <quic_wgong@quicinc.com>,
	Balamurugan Selvarajan <quic_bselvara@quicinc.com>,
	Jouni Malinen <quic_jouni@quicinc.com>,
	Ramya Gnanasekar <quic_rgnanase@quicinc.com>,
	Carl Huang <quic_cjhuang@quicinc.com>,
	Maharaja Kennadyrajan <quic_mkenna@quicinc.com>,
	Govindaraj Saminathan <quic_gsamin@quicinc.com>,
	Sathishkumar Muruganandam <quic_murugana@quicinc.com>
Subject: [PATCH ath-next v4 00/14] wifi: ath11k, ath12k: RX fixes
Date: Sun,  6 Dec 2026 17:43:58 +0100
Message-ID: <20261206164412.2654357-1-julius@bairaktaris.de>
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

RX fixes for ath11k and ath12k. "The hardware" below is an IPQ8074
hw2.0 with firmware WLAN.HK.2.12-01460. All of them were found by an
LLM review (Claude) of the code; 3/14 was then reproduced, and the
result for 1/14 below was measured on the hardware.

1/14, 2/14: the RX checksum is trusted for frames the hardware did not
check (ICMP and ICMPv6, IP fragments, 802.11 fragments). For 1/14, on
the hardware with OpenWrt's ath11k, 50 frames per case: with ath-next's
rule the AP answered 50 of 50 ICMP echo requests and 50 of 50
fragmented UDP datagrams with a wrong checksum; with this series it
answered none and counted 50 checksum errors each.

3/14: with frame_mode=2 (Ethernet decap), a station that turns on
4-address mode on its own side gets data frames with any source address
delivered. An ath10k station sent 200 broadcasts with a forged source,
and all 200 reached the AP's bridge, which learned the forged address
on the Wi-Fi port.

4/14 to 6/14: both drivers keep one receive status for all MSDUs of a
REO reap. A group-addressed MSDU behind a decrypted unicast one skips
mac80211's replay check (4/14, 5/14), and ath12k sends EAPOL and
decrypted group frames after an Ethernet-decapped frame down the 802.3
path (6/14). On the hardware the firmware releases group-addressed
MSDUs through the REO error path, so 4/14 is not reachable there.

7/14 to 14/14 are new in this version, all for ath11k:
- 7/14, 9/14: RX buffers leaked when a reap ends inside an MSDU, and
  when an MSDU's length ends before its last buffer.
- 8/14, 11/14: a pdev id and error codes from the hardware used as
  array indexes without a bound check.
- 10/14: a reinjected fragment buffer is mapped DMA_TO_DEVICE and
  unmapped DMA_FROM_DEVICE.
- 12/14: the peer address read after the lock is dropped, for a debug
  message.
- 13/14: a raw MPDU that comes in several MSDUs is decapped as if it
  were one.
- 14/14: the monitor reap timer is armed without being set up on
  IPQ8074, IPQ6018, QCN9074 and IPQ5018.
8/14, 9/14, 11/14 and 13/14 act on values the firmware or the hardware
supplies; no released firmware is known to deliver the input that
triggers them.

I used Claude (Anthropic) to help write these patches.

Changes in v4:
- 7/14 to 14/14: new (a v3 was not sent).
- 1/14 to 6/14: unchanged; rebased onto ath-next.
- v2: https://lore.kernel.org/r/20261128172220.922376-1-julius@bairaktaris.de
- v1: https://lore.kernel.org/r/20261122210525.2076058-1-julius@bairaktaris.de

Julius Bairaktaris (14):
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
  wifi: ath11k: check the pdev id of an RX buffer cookie
  wifi: ath11k: free the rest of an MSDU whose length ends early
  wifi: ath11k: fix the DMA direction of a reinjected RX buffer
  wifi: ath11k: check the RX error codes before counting them
  wifi: ath11k: copy the peer address for the RX debug message
  wifi: ath11k: drop a raw MPDU that comes in several MSDUs
  wifi: ath11k: set up the monitor reap timer on every target

 drivers/net/wireless/ath/ath11k/dp_rx.c       | 335 +++++++++++++-----
 drivers/net/wireless/ath/ath11k/hal_rx.c      |   3 +-
 drivers/net/wireless/ath/ath11k/hw.c          |  22 ++
 drivers/net/wireless/ath/ath11k/hw.h          |   1 +
 drivers/net/wireless/ath/ath12k/hal.h         |   1 +
 drivers/net/wireless/ath/ath12k/wifi7/dp_rx.c |  17 +-
 .../wireless/ath/ath12k/wifi7/hal_qcc2072.c   |  11 +
 .../wireless/ath/ath12k/wifi7/hal_qcn9274.c   |  12 +
 .../wireless/ath/ath12k/wifi7/hal_wcn7850.c   |  12 +
 9 files changed, 318 insertions(+), 96 deletions(-)


base-commit: 68963d5cbe90d8d8a1d96b298ac86774267fa89c
-- 
2.53.0

