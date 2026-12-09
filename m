Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828002;
	b=yBMEW0RPXwQgGwHMn828SCnWT7V5TPyTfVAMRty6N4B6d5DjLTX8Ln9lYZHYJj6rpaX0
	 HZV50LXdyMAN7BGEZ01T4Q+glPK+YdANNmQGfWRoooCX8e9SuXElhzRbYlgz3VRFSUHI2
	 MCssC1SgBzspQ6x4hYY3R6i5DBSEmo+s0nJRbBdd518zuePu1rNlgVqg20CURpRI1FOrF
	 aM2DA74vpu+Wape3M+0W/m/+xclJoF4t5PK4OfjiIJrW0d/CsvhVkfybHLKnr0t6woku2
	 UWlnT3fMcyk8mb8L/DaLblYN9moSUbMxn+kYDRPr/JcWM5b8RTghTPpL5J42MV4mpNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828002;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=X2wY4uA64IO3qKnBA5U3NEx6F7DAnmoO0CW9AVyT+W0=;
	b=ykORvMGeLDTc6NZR/mBtIu+74H71crUtIB4RfmccAm3FrnhkvXMGhpBw9uQIB0HDaKyV
	 QeeCjPCIwGbB4lu4cZA0Ai03MhAkfbORK7M8slxsb7Fq2ga/eSKtVf7HVmp7lu1JANawt
	 eC1WKu1vqFWHZNZS31NUYui4PGQ+9tsYm3ccxgCcHKZghi6xO+xIMddPF8C+g2WqRIt3Z
	 t1OPNKA+qhpMkhM4KtFnu9jYmItWrlq4m2rV6iOAZMCSTIY2PE6PsZIbxLAvmJSUHN714
	 3XqEg1ZmJmNJnnHk6/nk4+kuyRPInV3OKxioyy6CaOoUUIOy2JYUXJbecI+oC+SbcUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGZApv+F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MP3nXyYL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C27E60A6F4B
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:53:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C27E60A6F4B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VGZApv+F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MP3nXyYL
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASln63088596
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:53:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=X2wY4uA64IO3qKnBA5U3NE
	x6F7DAnmoO0CW9AVyT+W0=; b=VGZApv+FCyHZjkC2sq1N3Kvm1DdGWnPMoJ92ek
	a/D1V27k6KZMFZMlYFqc6rUxdMbaP28GP8KKQRYUKLNVRgp3xYb4/dTUWRemam2Y
	3fEz90+yGS4EAiYBEo3CVgq9voKpV/4uSF2YldDWFzmz0oL/BawkUt3opnd0USyU
	c3rjoUnDPUeWuTnwL23QY8lbwr4cAjiiqjS5zgb7BX0kmm4RI1TrOXJ1tCNsQOmY
	Ok2wYQceHIyU2bgwyYBpyuQ5wUAF2xJtmIvycCVRQUMYR2y8tnO5Itj49ELxVjK4
	L9dRp/cvcWtMv75AKmBK+1tM18t92kzC6yjpn/tCklkvMo9A==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173t48q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:53:21 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d846fd50aso25873331cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:53:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828000; x=1797432800; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=X2wY4uA64IO3qKnBA5U3NEx6F7DAnmoO0CW9AVyT+W0=;
        b=MP3nXyYLVvXpZwnDo5O99fhmTwXL8Fwgt1kkU1v2wmW+8d/rmkhyhMXiGsc2a3qR7t
         kYHY0pFsRuDat7DO7h7o3foqWjVyXD/7bRZIwLq79Okcw+ojF4wmReYWo9By0FSaNBuZ
         E9YfUa4ZQlymEoAUOTKRdD1IebSEtRj6L4Jbt880geAuQ+HrbJf1Q3ZZG39rGl4bZVk/
         TAiyr+s7mJ+o8lSZmyPZRXW4e+etsMzsnoEMfh8vvu4NRdx498xWN8sUI94wqbzSmd1i
         8nm5dK2p/KaS35lPby2XhmYyyqdL06S3gPB2nRdG4vVnzc8hfhbzV1o/rGCeNERwoiiB
         25bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828000; x=1797432800;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X2wY4uA64IO3qKnBA5U3NEx6F7DAnmoO0CW9AVyT+W0=;
        b=c46hTxNmhLNy9Q60yxuATmPBrKo/6mmQbXdGqjYQnewOu9V53gjs4fXlqrUVZtl2gu
         8/+Eons0PFA5WVz0K9ueAjBD4WEG1WCu3M5Q+cLqa9px9ZW/yuhSf56RqQJIK27R8ykn
         /8Zpy6lL7RvSp6ViWpAyJWatFtf4ON08H9i2Yof0Ew8TdPBapiUan2NaZFgsTrhKUu1+
         lFE1DKzrIAMWbxi4zRNfgAVNUA4tZCMlQAKPIN31/e7GmO8M9O19F4fSPLLSa7d5DAfu
         nRM0lPVid7bQBWnKXZNM47JLD+bGoa8VS7hpEhaBcZIB3poQIpu37W5YztoHnA8wqh9r
         +YJA==
X-Forwarded-Encrypted: i=1; AL+hErHoPkyr0Ipr1QGKsv8riq+PsGM1Vv18IdMEANrJv1noyW8XW0olrxH2/V+KdBgXmNXr4uqtDwgmPVYiubQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9YsjcrlK8C/UBTCEAjfh15xg9JuVEL8XNI/WJ730JHAqPsITSc
	V/MVwm/lJUlINP1z3nl7eSsy2XpqEUhtx/Z8sfPn/bDFX4jeYoelVH1XjEzlDgyfmFCuFZK4MQh
	kUGQIhvGA+rtywlenao6p6hDWakKYVhuL/WooHlV2//QP0ifYn+M0qd/YQvLQKUbg6aI=
X-Gm-Gg: AZFdTZfSN7XTYuXGwJzVfpJWniWhiAc4sIXL8wHve1yLDF4K875Y40QNRmG3+BJNX2X
	HLyhkDwo1tjjX3908NFxgKcwJUN5qO7eoFy7iVOcwilMMrKBGEM0jUIREmdF9bjl8SM9a4Lhnj5
	T14aepnZyAtylPZXVggGcQLT7D7K1TCX2h1dLp4vm836BoLBmwRw3bqBFh4QgwrY8nMcpv9uiNg
	+R6T24ITJvXm55tSkZsSpdzaD910iY6gDO5XyVmxf8Wxe1OUE58UIlFpobA0e5xkx0hoP5/oqJ6
	v7I8dOL+N5DBoizESG7cdY2bO3JFgPhW6sSAsram80xL7s6+COpzNyvriJDpAnZIlOatcH/2R3T
	0+A5cohiGsIfCVdNWfSgrz8cOP7dqfAJkh8DOq/ehcmcmUsUz/yt7DQS8VoM7BZevjMS3yRtb9L
	CoB1/XQbB2CK25cGsFRc+HLTESFB4SnH1NfIHzm0y4b9L1Dek6dr2RMph42ekoezlo0wXw4A9ir
	LEnNtvv0wKtCFYjwMTn2qNrhp6v
X-Received: by 2002:a05:622a:58c5:b0:536:747c:3e9e with SMTP id d75a77b69052e-55e7da92cbdmr34309411cf.69.1796828000108;
        Wed, 09 Dec 2026 06:53:20 -0800 (PST)
X-Received: by 2002:a05:622a:58c5:b0:536:747c:3e9e with SMTP id d75a77b69052e-55e7da92cbdmr34309001cf.69.1796827999400;
        Wed, 09 Dec 2026 06:53:19 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm39616375e9.15.2026.12.09.06.53.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:18 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Subject: [PATCH v8 0/8] i2c: qcom-cci: Runtime capability detection and
 improved read/write
Date: Wed, 09 Dec 2026 15:53:14 +0100
Message-Id: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFprGWsC/3XQTWrDMBAF4KsErasgjf6z6j1KF7I0bgRNnFiJa
 Qm+eycuVF7UIARv0PcE82AVx4KVHXYPNuJUahnOFPzLjqVjPH8gL5kyAwFWBAg8pcLL6cJ9F5X
 XSoSggdHry4h9+Vqa3t5/84jXOxXe2vBY6m0Yv5ffJvmcLsVSCP1XPEkuOIDLElKnPYTXodb99
 R4/03A67eliz6oJVlyqxoG49U4psJ3WUW1wtea2cUXcIDpMEqOMcoPrxqVoW5k0cZ2TFsHkLAx
 scLPiSjRuiGeIyQfZQ5fsBreNw3p1lniH2TpjQrI2bnC35q5xR9xF6MEZOr7/h8/z/AMcsUgyN
 AIAAA==
X-Change-ID: 20260929-cci-imp-8ba384309942
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: h4mLWFrpV7dbjQ5sIfzs2zS4B0TBb3Yg
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b196b61 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=HxIa07aWBeFBWw3B_pcA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX432JblqZR+eE
 uoIRXZPjLAh+2rDEPmsRu8tA0n8UXNDProt3tj/RcfIyCfcX8KW0XWTZy1zSQBfKdGN9zLP/8fJ
 Oge1wV4NXX7odLMj4CZcWg49axUWg/8=
X-Proofpoint-ORIG-GUID: h4mLWFrpV7dbjQ5sIfzs2zS4B0TBb3Yg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX/nk7uJs5TUXN
 tD0iPLOnTIr3HXl30bkSWRXScJC+10LbKxz3+PRm9l1pjq/dznNBlyNFXe3uAJzsziRb1Of846s
 1xJ2JRF5BMY05BGglRx3d13H1tyV3qrp2tK3qkVOOcR/cMqFRfh/REgUEmJ2SBQ7W9h0PHHa+3s
 CWnyer3MwowNsO5rRQPuvdA/mAU2ywDAGGxJu3lMKVqXNO9WdrAadX/iYNVmOgLZVuyCZ/Dj2rG
 gB5xEI351HnxZuRnj+bG5sPzOPc+BJaiFxDc/n5p8M2btum1Azthy3KwpMsbwcEodqxeS2b9DXn
 9ELNWO5VLFrFiYuZlbwt53YOGAWGPsKDxCTK1Cgz8AzdP/aHFsFipfpYIOUhwTawe0Z6YpzOZV6
 aI0l1si6GIWh2FYYVodi88LLXMNy/TB8XUYiw0NR7xU3x2WJq34HcUZN//pHtmVCmsElVHn6xSg
 wrdiN+mChGMK5n6tulw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090056

Improves the Qualcomm CCI I2C driver read/write in different ways:

- Capabilities (queue sizes, max transfer lengths, supported I2C mode)
  are currently hardcoded per DT compatible string in a handful of
  cci_data instances. Replace the static per-compatible structs with a
  single version-sorted capability catalog resolved at runtime from
  CCI_HW_VERSION.

- The driver only supported single-command writes, capped at 11 bytes
  regardless of how much space the command queue actually has. Factor
  out the write-command queueing into a reusable helper and then add
  burst-write support, chunking longer writes across the whole queue
  instead of a single command's payload.

- The FIFO read path hardcoded a fixed 12-byte limit unrelated to the
  actual per-revision FIFO size, with a special-cased drain loop.
  Simplify the FIFO read/drain loop and derive the read-side limits
  from each revision's FIFO size.

- Add burst-read support using threshold interrupts, allowing reads of
  arbitrary size by draining the FIFO incrementally during the transfer.

Also add overflow and underflow IRQ reporting, as queue/fifo limits are
now derived from the hardware capabilities and exercised more
aggressively.

Unbounded writes, which refill the command queue while the transfer is
still in flight and so lift the queue-depth limit on the write side,
build on this series and will be posted separately.

Reads up to 4 KiB and writes up to the full command queue depth (451
bytes on this part) were exercised on an imx219 behind CCI v1.8
(128-word queue, 400 kHz).

Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
Changes in v8:
- New patch: release the interrupt in the probe error unwind, before the
  clocks are disabled, so cci_isr() cannot touch unclocked registers
  (Sashiko)
- Build the write command in a byte buffer rather than in host-endian
  words, iowrite32_rep() does not swap, so the command header has to sit
  in the first byte (Sashiko)
- Read limits: drop the unsubstantiated two-reserved-bytes rule, the
  payload is only prefixed by the slave ID echo. Allow 255 bytes on the
  revisions whose 64-word read FIFO is documented and leave the older
  ones at their current limit (Sashiko)
- Burst read: on error, wait for the halt/reset sequence to complete
  before returning. RST_DONE_ACK is reported as a read-done event for
  the masters in error only, so it ends their transfer without
  disturbing a healthy one (Sashiko, Konrad on v3)
- Burst read: mask the threshold interrupt before clearing it, so no new
  event can be latched after the clear (Sashiko)
- Fix the commit messages that described changes not present in the
  patches (Sashiko)
- Link to v7: https://lore.kernel.org/r/20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com

Changes in v7:
- Burst read: always wait for RD_DONE before returning, so a delayed
  RD_DONE cannot complete the next transfer early (Konrad on v3, Sashiko)
- Burst read: drop the per-master rst_done flag added in v5,
  RST_DONE_ACK is core-wide and cannot track a per-master reset
  (Sashiko)
- Burst read: fix the shared IRQ state handling, sample status/rd_done
  under irq_lock with a barrier before draining the FIFO, clear the
  per-transfer state after the queue validation, and zero CCI_IRQ_CLEAR_0
  before strobing the global clear command (Sashiko)
- Signal each master at most once per interrupt and only after its state
  has been updated, and take irq_lock for the CCI_IRQ_MASK_1 write in
  cci_init() (Sashiko)
- Link to v6: https://lore.kernel.org/r/20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com

Changes in v6:
- Rebase onto i2c/i2c-next, the patches themselves are unchanged. v5 was
  generated on top of two local runtime PM fixes that were not posted,
  so its base-commit could not be resolved and 3/7 did not apply (Konrad)
- Link to v5: https://lore.kernel.org/r/20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com

Changes in v5:
- Detect the hardware capabilities before requesting the interrupt,
  cci_isr() dereferences cci->data and can run as soon as the handler is
  registered (Sashiko)
- Burst write: give a transfer its own 500 ms timeout, the fixed 100 ms
  budget is shorter than the ~337 ms of wire time a maximum-size burst
  needs at 100 kHz (Sashiko)
- Burst read: strobe CCI_IRQ_GLOBAL_CLEAR_CMD after staging the clear of
  a stale threshold event, the clear never took effect without it
  (Sashiko)
- Burst read: extend the spinlock to the whole interrupt acknowledge
  sequence, which both masters share, and mask the one-shot threshold
  from the handler itself rather than from a second clear and strobe
  (Sashiko)
- Burst read: ignore the status bits that latched while masked (Sashiko)
- Burst read: latch the fifo depth on the first init only, re-deriving
  the threshold from the register on every runtime resume kept halving
  it (Sashiko)
- Burst read: do not wait when the fifo already holds words, a threshold
  crossed while the previous round was draining is discarded by the
  re-arm and would otherwise stall until the fifo fills up (Sashiko)
- Burst read: wait for an in-flight reset on the error exit, so a
  pending RST_DONE_ACK cannot complete the following transfer (Sashiko)
- Burst read: bound the drain loop by the remaining word count as well
  (Sashiko)
- Link to v4: https://lore.kernel.org/r/20261109-cci-imp-v4-0-4dc4095dd052@oss.qualcomm.com

Changes in v4:
- Reject an oversized write with -EINVAL instead of -EOPNOTSUPP (Konrad)
- Burst read: terminate the drain loop on RD_DONE instead of on the
  expected byte count, so the transfer is never left in flight when the
  last bytes arrive on a threshold interrupt (Konrad)
- Burst read: restore the short-read sanity check that was dropped,
  now comparing bytes read against bytes expected so it covers the
  threshold and the legacy path alike (Konrad)
- Burst read: disable the RD_THRESHOLD interrupt on the error exits as
  well, not only on completion (Konrad)
- Burst read: bound the fifo drain loop by the expected word count, so
  a bogus hardware fifo level cannot turn it into an unbounded loop
- Link to v3: https://lore.kernel.org/r/20261016-cci-imp-v3-0-5ee7ec1ea1a1@oss.qualcomm.com

Changes in v3:
- Reject a write longer than the advertised limit with an error rather
  than ignoring it. (Bryan)
- Build the command words with FIELD_PREP() instead of open-coded
  shifts, which also documents the per-opcode field widths (Konrad)
- Actually program CCI_IRQ_MASK_1, the RD_PAUSE bits were being ORed
  into the value written to CCI_IRQ_MASK_0 and so never took effect
- Clear the per-transfer status on entry and stop reinitialising the
  completion in the read drain loop, as RD_DONE can fire while the
  fifo is being drained
- Link to v2: https://lore.kernel.org/r/20261013-cci-imp-v2-0-6873326b44a3@oss.qualcomm.com

Changes in v2:
- Split the HALT_ACK reset fix out into its own patch (Andi)
- Fix a typo in the "Detect capabilities from CCI_HW_VERSION" commit
  message (Andi)
- Use GENMASK()/FIELD_GET() to decode the CCI_HW_VERSION fields (Konrad)
- Derive the number of masters from the DT i2c-bus subnodes instead of
  encoding it per compatible string (Konrad)
- Add burst read support via RD_THRESHOLD/RD_PAUSE IRQs
- Link to v1: https://lore.kernel.org/r/20261004-cci-imp-v1-0-227d12cb4829@oss.qualcomm.com

---
Loic Poulain (8):
      i2c: qcom-cci: Free the interrupt before disabling the clocks on probe error
      i2c: qcom-cci: Factor out write command queue programming
      i2c: qcom-cci: Handle and report queue overflow/underflow interrupts
      i2c: qcom-cci: Detect capabilities from CCI_HW_VERSION at runtime
      i2c: qcom-cci: Add burst write support
      i2c: qcom-cci: Extend i2c read limits based on CCI revision
      i2c: qcom-cci: Add burst read support
      i2c: qcom-cci: Build command words with FIELD_PREP()

 drivers/i2c/busses/i2c-qcom-cci.c | 560 ++++++++++++++++++++++++++++++--------
 1 file changed, 446 insertions(+), 114 deletions(-)
---
base-commit: 289279370eae1cc84a77c2fd508482b09f17b480
change-id: 20260929-cci-imp-8ba384309942

Best regards,
-- 
Loic Poulain <loic.poulain@oss.qualcomm.com>

