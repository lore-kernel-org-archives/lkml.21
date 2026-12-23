Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009427;
	b=cOa+Sb00yCB/aqa5ysH9Xo6C++wQgQK4cYQyhNsARR/bzMmgEDCpbjyTyVV3cFJq6N0S
	 98RtoIN+Gyv1mBqtf8fo6/lwFPl/hecmzqSSqwJYG+70Gd3usawd6zNHxhviAsEo/iD1W
	 1ftIiJJHPMMIZRDkNLFQ6JvVFEBnRA6lLPdyeweyMZ015FfcPx+BweSUEDtwouuzNzzHk
	 /UkHvxpGmzAy893JEbE3PFmVqOke+8TwboeD+FIFEFjw/uCmzqTnekHrzwOH0dYdQNTU3
	 YcbmXKI7f1C8NTuVbV/zdovnI1HyFxxbeOY2nHATJwubPobQg35gEu3R59UEs6B62VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009427;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=DEpsZHT7c+NIZ1hBxXXBK/7x2PPXvMbaygrxbsJsogs=;
	b=GyqGt1OPH9XRBwTr2ioPMm0F2TcDXKqqGbm4u5vK4w+LImh6QZeHWLd8iqw7JCwD0zRs
	 V8cTEXFdNqTh1oJUAtVIgTeYCswHK+nbDaVTXhD3HCue5TmgcJyutiMEJtc9rlmRxEOA4
	 cJxnnrKTwdLmsRM+Tv3iJ2NyX2s7Zfpfpx8p7RrBMp8EmGNNUqD65R4vYTMpypqUDS6d5
	 udHUyg6kkWB0VoQ7knVECn5wL8eR1gtxDAJIO8QZmQypMTVCbr0Q8IG+rs71Q6diqpLy0
	 j7mX989U/dxP6F3EN7b9JntExjkCAwNKDX5wkn8enZDjKbna8HxsNaGxonICrhD5MfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Mp/lE9Ht";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OiTE7qiP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4197F606A697
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:03:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4197F606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Mp/lE9Ht;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OiTE7qiP
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41O851646396
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:03:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=DEpsZHT7c+NIZ1hBxXXBK/7x2PPXvMbaygr
	xbsJsogs=; b=Mp/lE9HteLV1h+/BPXFYXBgtqWDLJCtbwz8hzqZ5Mh4RHpufX1h
	whxB5FenkwEqQ6SdBeLlMFzc1ORzOKosrdce2frHp2o5QLB9nawVqusXim3Wi0Rd
	piFfAniFiCjTkuHtyy5k0FVtZYIUTcf5cnmQO9Kd4X0DMEA69eekNuGoY/H9zg1T
	ROVbuqLb/oml+CUo01DLUrPgQHssDHd2fFD4tBdvEYJ4j5HTIZ3//0WCtZ7z4rUC
	cFFCQ9mho6ykbfDvFW/8Ar+JTg6SgDcVXsg1rtTCtcz6oOEmg/PU8vkyt0+Pif1E
	uT1sSTTeiHdGYhswtJFGEY1phchQybgcJqQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww40j6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:03:45 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f55dc6138cso15917595ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009424; x=1798614224; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DEpsZHT7c+NIZ1hBxXXBK/7x2PPXvMbaygrxbsJsogs=;
        b=OiTE7qiPKKzJSugQ+IaNLLFw4DUDXEI5IV85ei3J7BsfESl3b8xkTnzfWiJUhIbCIN
         fv5J/GSHS61b0HyZ0k7escw0eL0Wunyx32JhdO/9LEl96HXzPMAZYpa1Z6fbkeKUyKtJ
         tMGef31lBHPxVI2FsiGarN7ECpZ1WUf4O411kKkfM1pMhe1Ws7PgJDuuxGe0vD7hgukB
         pAX5qVws0dZfUFHyIOeqzus3yKnPg2EvZuFmpxdMjcvhJX/SdalFQn7eKZUqNK51Xbmv
         VVVZw82e0OFaxlUySHEqNQp/jVKyPCNWqzanpM+tWPl4tkKAMttoPuNPdxGSXue6Kx+q
         /s0g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009424; x=1798614224;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DEpsZHT7c+NIZ1hBxXXBK/7x2PPXvMbaygrxbsJsogs=;
        b=JVMN4hgHGEi6X+lKMqP2vCKb4mobTEVB9H6r/FSul01g/3SRrppGUiqHxSm6mE2BLq
         vsnliQixQZByApgfGY0RlwR1KlgSAtNTBK11dEQ12EjY8S8kmBs9GpXYY+tccLDAnjdc
         GSF6y6bxwwAj/EZZXgzNLQjY8vgVgC/dY4HqAOSTF9sUllSkld90x93GYeUx3e+1LCAf
         9w40cf/eehzDpXxsUX4jkjmhBwOSaFWyrDZR7QgjBJn0tjiEKButXQjwXCGCM3mgZbN8
         5BAoxQ5PcS/9lU61lkoAPdEZ6OUy2RY4W0ZggKMTVESIUXmH3mpgeF9IS8phPSQHsPxX
         3OnQ==
X-Forwarded-Encrypted: i=1; AL+hErHBBgXJhkcid6IV068xnGsnFvXsLmsrpWqJw+eoXmq9YhPFVtHTISG5Q3Ug2PGCGrgTK52rThjn28udb0Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoeUSTFH8F1NSx8wc1sNJpYzCPIMLnd5F3NAfmvxAwsXlQ7PUf
	0Z1oRV+jfQrDPrRvCpKESiLXpACUJzqZdHd/5FHpEFlABSP4rEEgZMvh26aO70nIfx4chp3wZp7
	o88agY/rJl2Oh/LSGXyo/EDfb2xCHf87/CG93MT9NYd56tLNEqELhvvoavjqJtj9vvOk=
X-Gm-Gg: AZFdTZfWtxuxTU4WBRCShzwwOX3Zoc4wBEL1X6WCXMI9wticp4bIW/I8qDiCNEfpXv2
	xtmhKouFv9bfYeEtu7O8UIFH9d0kq7HlJfjIDcg3lI99P9jvTlLW8qZgn52lisHx3Qs/Ge9untz
	mjiKjLTpbAbVgaUdUrXZmT8myYsNeXjewy0+GqelUkhB+G+mqUI/DUqYVDL47vMZlagCgwnGY7G
	zRV5Nybo3P5RAN4JBlanl87dVWzLQQIq/1gHX6h7s7Zhx3Koqr7YDrdoMuGXGCf8FqPAsjxGO64
	Lua5MGzlkpMWadqZTLeivssgnPpuemgOzQYfw5VjKxkY6cgNtR1f7lAtwAjfYj9fR1e+XCvkD0l
	eL/ZYeWZjW8FNFvBwB7LofyB9dON1gq66/Xl2dXoHcpENUmIdY29aZg15jFJW+q9B8PP9qlc3sR
	3HEI3Uhh/6mAzh1TsqFqEKoXnK1pwaX2m6Wa5YO5oq462GExs=
X-Received: by 2002:a17:903:b4e:b0:2e9:6333:fba8 with SMTP id d9443c01a7336-2f772151cb0mr28972755ad.16.1798009423892;
        Tue, 22 Dec 2026 23:03:43 -0800 (PST)
X-Received: by 2002:a17:903:b4e:b0:2e9:6333:fba8 with SMTP id d9443c01a7336-2f772151cb0mr28972585ad.16.1798009423281;
        Tue, 22 Dec 2026 23:03:43 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:42 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 0/7] wifi: cfg80211/mac80211/ath11k: enable DFS + non-DFS dual-channel AP concurrency
Date: Wed, 23 Dec 2026 15:03:32 +0800
Message-Id: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2b7251 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=1e3UPj_5lS8DZDHHNV8A:9
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: 43d7cRoepPsUImAXCMNt3dg57-4ozrsg
X-Proofpoint-ORIG-GUID: 43d7cRoepPsUImAXCMNt3dg57-4ozrsg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX6hA1fGCjKSQ4
 O67tqu+vPnI7YAJ9fEHb/L8pM8eCyk448ifB9G49OYRM7V4dyecF6yP8nlQ3j1VXz5yjzVUkhAT
 AKq/vygMC3i6bHt/t9oQ2SjX+b3VFcs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX5TaXHnKN0cdy
 b4wy8HQ+UmWwRRDbDTmUc5EvPGCRjhcUGVDwA3RzPeom5mU+rimX6hknbl6mbVWbAupU0KfTJHy
 Bh6SBe3a+6r/7rM1kf5Ka68jAqXVnfDQD9l9shiNCNAvDV3mnOQ8KUO+skC0DInJWCCeWpIP+Po
 UMhBVQPOokGrxeYGOzWbkDqtWGchOgVYsQYxJ71ndR6HlyhETdOSA0OH99um5W+7EdFprLNH9b/
 q3spR6FHYuepRjZBmaHDIN0jpYg1QIPUu5tyUgkeVUsB0ci2jlo3Ps3pEdJtFkuIrRvORxTDCbE
 VHc6/q3giFDXIBM/eN1Jeutzf1pf0kbgNdQjB5GT6Rum4vq5gtCBsYT7rLjRQ5PLl68zmR8kR7M
 uO00WXciURNWM5Vv5+gKMyxYl659X3O2wSmJqLd8QCB4qWfDYEvG0uyoPyAkAqtmsC+nyeKo46a
 EcS6/deMjai2PZD6zgg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230025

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

