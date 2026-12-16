Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398846;
	b=o8JDMKk1CciQK9yj2rgbGVirLUSCOlRcEScWgxnF7fqQ74YzYphm5+6ar+k6FRWJCfIG
	 a57yDuUMfSXWWMQbfPySoYwePa8tHD58lF4hBlBt8Din+PYIyrxPkSNSyvteV6f2u+k8t
	 i9psGjHDQZDD2RgSo8yizOMoE++lMMWILEHvXzaJwl9C6/GqgA431orvZ2yW75PJdJ8vY
	 fJakqIpG47Tt6w8Eer0uV8SqUxl1BK5uL0UdckvYIqv87JjDkqLIRk7msjq/ropO0AAnM
	 IVncMQzsnzIFndi47HqSbEoXt/sMF97CPMWaBMBiQnukg3QIDkaF8WVhGAiNdAgqBxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DEpsZHT7c+NIZ1hBxXXBK/7x2PPXvMbaygrxbsJsogs=;
	b=lvHznKIDNNEognbACA2J6GWThkch2Iz1bZkLXMXjwpxSRt66T2mj6BLuZ8y8bJE5i6x1
	 Sx0TQnGN3rYsfPLSlD4fFG0M+mrf7cU6BMtdr1/HKqB6elMwR8AHINgvU96+J6HOwFwUh
	 SUZyJrRk6yYeBCuqLKwAillFYBZ3r88PzgzpIlwddHl36WCMqFe17aGle+lVoXDqV4VVF
	 ct0ck+dBJ6O96qDS5WIv2q0U6LZWzDG107EDUUeDbE8w3Lk2uV1UQ2jk4EAJRewB9dDCT
	 tA/rauTDeNBebhIDdSs35towLCubIUO2YUYCJb2vIi+8LWd3pmgULqmMhrZ4IX0pLeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GnYIoKgN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gj3FdkYD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCC9B606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCC9B606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GnYIoKgN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gj3FdkYD
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bCkc1744404
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=DEpsZHT7c+NIZ1hBxXXBK/7x2PPXvMbaygr
	xbsJsogs=; b=GnYIoKgN+IKnwybV308dJtDC4izhyOs5rEAo5l0cPLRootS9MDh
	MKI0JiqsaLiv5H/ZW9mJZqlggBsxRaqJDkcAZ1wOZgH4KSXZKHaDQXK3RubraUjC
	ek+GrSOpciBfu76uL2Vb8Df1rQia/csJAG2fZ2EIu6ur8CQKMIj7LOlcT9Qo+o0O
	aLcGA9sd7fO1+9gI4mwdVU9O1MkFLxzW5/TlWajRAdCOGPhptIFvHoEKEoZQOuL2
	gHHOyy9LCMJLVqg87iu8AjFhLjGBhOOeFSkhjSJ9pmVHU3D8kOhrmXXX8+Ow0PQZ
	P3TmpyjDoAUYd47wR198fIqEY0N5U7zKrXg==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbcft0ww-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:24 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cdebc913d7cso748485a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:27:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398844; x=1798003644; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DEpsZHT7c+NIZ1hBxXXBK/7x2PPXvMbaygrxbsJsogs=;
        b=Gj3FdkYDak2KfDE/AXqaV5dIJOmZXceBL8kkbeSp5G29rrsqx/FRNwhrWDD5NqqVfJ
         URVP1MGj/2BL4juoqwhzZQtgZcIyLH93ONqhl6m8nuMg3k1zrDAZ8mwZnONmSIY4izVn
         VmXvnStZq9iYEFtqZ+WardDbCX1F9fIUYL9Q4+9M2Pc0K5SLQTwlRWCqponQLmAJvKfk
         MGKvsjgV4D8u/AVqEUY81UMG8d6xzEAUEonHBJ43uWRGWXZzNx0FOCL/gaci9yulPhz9
         Vrz+Go8Rzds2HvWCNoNTnwuSdG0lrBhS4cxLCGnhYOQv4vkTqqfqBK/CAlY8aj9rGZJ6
         jwCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398844; x=1798003644;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DEpsZHT7c+NIZ1hBxXXBK/7x2PPXvMbaygrxbsJsogs=;
        b=nQamY/WwlyRqunO4LVph2B9Vs2GIotFWHsrC8Dq/MICph/s0bboL6kPjkfrZ1rt5LC
         ji31N0iOH/4wO/VPDHCzj09mMrz1ZA9KTI1ag96Zt54DVI4MWMhuSBI5UZVTufAb4Cp5
         2u9aYNMk2PJViIsYbHNYmi4PhsXDaklyvnti254k8KrWMhLTyRLNsTmn5wPwNK9/mTAr
         jwWcL7PktQl+53LwXDKpy4QOL+Nn8tBUJsX07kbjn8Sv8i4SKyCitkvZpIUSQOgkBkf2
         1bU8nDXt9sjdWn6NMLDfk3KRm4kNOgmQ4IwcCAtz1T30ctUu40uhrB2t3E/ThJ3c0OzB
         VCsA==
X-Forwarded-Encrypted: i=1; AL+hErEgHosp8+Hea+B6MA08nZshVR3hshR6OUYs0XYOk8L2rRCk2YNfdBriMxIWGyF4TYsLppZrQKjXHSv2Ewo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGBVtWVUXgAtrX5DkCaFSGykJlsjXDfu4D8Enr1jUZLEp3TW6qe
	utn4ju+v/K++3qpWQnDy7RuVWNCYX9FpFdP9uR9ynsogHmcbOoYoaNRY6NlKEAGar9kfGAl9Jc3
	eBRpbXfocur0wGkAE18+EA4Hb8kX/5fysXsIVk5WHuv51OpRDt3QYU2raQzF8ABCKMH0=
X-Gm-Gg: AZFdTZeTmuWywOk2nf9aEPM1+bSFcNheeIhzuOKK1GGjkTMwaJ8CYu0TuR2NbCyrCWa
	PlLy92nrX6tsfe2CDXovb2IrFu9uPTcr1uBavNSBaFp0RxlJDZ7VmIk3TVuP8funQnt39N07Y4K
	jiMdTYiOLZi8Int1GbAv6m5vROD80lJzk+Xi+5jT50gHGiTaSBAQXb5OhPioxZk7jTIO0xly+BY
	Scity+4kCuH2Iafk3CiL7CdbT5FCWXqGB5sbwXAdOzi3jDwFK5yxXMoBQfGqjn6yVVupzSeWl71
	jpZ8xU5Hfl8uim4RbEEUnd8Is6GPU7ROxMO9ItyKzPDUO52wPxgky9W6plbHeTIjRmSjBRWuZ10
	viQRwsbLloMzLxkQNhklBpZ2CaaGBaY8i/YoTaYrMCFC+lJhva7bd+93FEZgsxU5hRoB/J9wdiX
	H/SIbBA2GLgzudO4B8FrCErwKx8S+Hwqf3RXFtEchA/90hm9c=
X-Received: by 2002:a05:6a20:e212:b0:423:e406:8b0d with SMTP id adf61e73a8af0-4282fb07689mr1412239637.16.1797398843564;
        Tue, 15 Dec 2026 21:27:23 -0800 (PST)
X-Received: by 2002:a05:6a20:e212:b0:423:e406:8b0d with SMTP id adf61e73a8af0-4282fb07689mr1412219637.16.1797398842903;
        Tue, 15 Dec 2026 21:27:22 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:22 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 0/7] wifi: cfg80211/mac80211/ath11k: enable DFS + non-DFS dual-channel AP concurrency
Date: Wed, 16 Dec 2026 13:27:11 +0800
Message-Id: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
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
X-Authority-Analysis: v=2.4 cv=C9Z8WgP+ c=1 sm=1 tr=0 ts=6b22213c cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=1e3UPj_5lS8DZDHHNV8A:9
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: gO3vRdpL0ZcJD1a1_dNfFuKgLBvMVbm6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX9rQo5e2jZi3d
 MmUQPGZAOG911zlQYb9tJI7DpKrzGaMvs5dJgTliAewFINOoxNx6xDLAU6RoAKzWNHsYIx23kq8
 xEUurYlO0l/DCYoXY9A/LFCb1DonS7OiFvmWUJY8jnSKHAtCr/11DD3II9HW+V4/SUIZIYoJjSm
 1kV7rhBFfCmktv9EOtccsMAxvX9QyacttNqKiKt4dDUac0bl/ySDDNHWPNiSpwdxJfv0j/2lhqt
 8U2vim37YSEixJE8wEqu8n6oYuIP/r69JpJWvS2MqG1taLgkjheJF3nqIisxGvxlP7JceDT5BW8
 dSIu3p9b7+I8DPoLyZpPdmX9J68FHc9NqGp+I9/tbrlTN0ILZfL/aIRhCJm9R9VcbEiQHTzE3+V
 7msc/oVLYfg/qTiwDZp514ecbMQln90GGLWNEDJwnnKPFPkcQJCS100XlUDNBGWVtL2U1frnaml
 J56/b63mH1v6KV9/90A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX3VCFfg0mkPHn
 xxgcMysT1+MFK/ElD/tL3Jp6/jt2NCzm5b9ANSvYwVIva2eig+U3krJyZ35rBlx8fpQwu7L5sJy
 kO4R90T1RTAaJCKFEfeN1F6w984ShxU=
X-Proofpoint-ORIG-GUID: gO3vRdpL0ZcJD1a1_dNfFuKgLBvMVbm6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160021

Hi all,

This series enables concurrent AP operation with one AP on a DFS
channel and another AP on a different non-DFS channel. The changes span
cfg80211, mac80211, and ath11k, targeting WCN6855 dual-channel operation.
Existing AP operation sharing a single DFS channel context is preserved.

Current problem

Two restrictions prevent DFS + non-DFS dual-channel AP operation:

1. cfg80211/mac80211 registration checks reject interface combinations
   with radar_detect_widths and num_different_channels > 1.
2. ath11k drops all RX traffic during CAC, blocking data and management
   traffic for the concurrent non-DFS AP.

The radio-wide CAC guard also prevents TX-power queries for the non-DFS
AP while the DFS AP performs CAC. Radar notifications affect all channel
contexts rather than only the interfaces using the affected channel.

What this series does in cfg80211/mac80211

1. Add radar_detect_chan_limit_override as an explicit per-combination
   opt-in. Drivers without the opt-in retain the existing registration
   restrictions.

What this series does in ath11k

1. Factor RX descriptor frequency parsing out of the PPDU status path
   so CAC filtering and RX status use the same frequency interpretation.
   Also fix the 6 GHz rx_channel fallback frequency.

2. Track CAC ownership by AP and retain its operating channel, so an
   unrelated interface cannot clear another AP's CAC state. On devices
   with support_dual_stations enabled, suppress traffic on the CAC
   channel while allowing traffic for the concurrent non-DFS AP.
   Drop packets conservatively when their frequency cannot be resolved,
   and preserve all-RX suppression on devices without this capability.

   Apply the same rule to data and management traffic, including error
   receive paths and multi-buffer packets. Deliver radar notifications
   to the interfaces sharing the radar-enabled channel context, with
   the global notification retained as a fallback.

   Allow TX-power queries for non-CAC vifs on devices with
   support_dual_stations enabled. Keep queries blocked for the CAC vif
   and preserve the radio-wide guard on other devices. The firmware
   power measurement remains pdev-wide.

3. Permit DFS APs to share one operating channel context, but reject
   configurations requiring radar detection on distinct DFS chandefs.
   Check the complete proposed configuration before channel changes,
   including APs that are not switching.

   Avoid temporarily activating conflicting DFS channels during
   handovers and shared-channel bandwidth updates. Report failures
   instead of a successful channel switch when an update cannot be
   completed. Advertise DFS support on the two-channel AP combination
   with the same widths as the single-channel combination.

Scope

Enabled by this series:
  DFS + non-DFS AP operation on different channels.

Preserved:
  Multiple DFS APs sharing one effective channel context. Validation
  uses the driver-visible operating chandef, not individual BSS width
  requests; compatible requests can share a mac80211 channel context.

Not supported:
  Concurrent AP operation on distinct DFS chandefs.

Patch order

Patches 1/2 introduce the cfg80211/mac80211 opt-in. Patch 3 prepares RX
frequency parsing. Patch 4 adds per-vif CAC ownership and channel-context
radar handling. Patch 5 scopes RX suppression and TX-power queries.
Patch 6 handles AP concurrency and DFS channel changes. Patch 7
advertises the two-channel DFS combination last.

Merge strategy

It is expected the first two patches will merge via the wireless-next
tree, and subsequent to that, the last five patches will merge via the
ath-next tree.

Thanks for reviewing.

Hangtian Zhu

Hangtian Zhu (7):
  wifi: cfg80211: gate DFS multi-channel combinations by opt-in
  wifi: mac80211: gate DFS multi-channel combinations by opt-in
  wifi: ath11k: factor RX frequency parsing and fix 6 GHz fallback
  wifi: ath11k: track CAC per-vif and scope radar event by chanctx
  wifi: ath11k: drop CAC RX traffic only on the CAC channel
  wifi: ath11k: reject a second DFS AP on a different chandef
  wifi: ath11k: advertise DFS widths and opt in 2-channel AP combo

 drivers/net/wireless/ath/ath11k/core.c  |  17 ++
 drivers/net/wireless/ath/ath11k/core.h  |   8 +
 drivers/net/wireless/ath/ath11k/dp_rx.c | 190 ++++++++++++-----
 drivers/net/wireless/ath/ath11k/mac.c   | 272 +++++++++++++++++++++---
 drivers/net/wireless/ath/ath11k/wmi.c   |  46 +++-
 include/net/cfg80211.h                  |   8 +
 net/mac80211/main.c                     |   8 +-
 net/wireless/core.c                     |  10 +-
 8 files changed, 469 insertions(+), 90 deletions(-)


base-commit: 1983b40acfcb3c3464b291c85977290a785bcfdc
-- 
2.25.1

