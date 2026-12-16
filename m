Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398862;
	b=odLNSGF0IwMzWWc60Jbbi5rj3Ty+0VHhXSL1ZHOujQn4/QLP2CgSwE4xbswORr3nCa1Z
	 G8fJ4yW/zd7v9/BMgXodttwB7017gBPAcsx5S0bmK2aiV7tgi1NFudQ1WUUoNhdgqEIPP
	 +0pfi3UKseloERTrN/BSnCqfnBuWpI9jZlYpAdlxinZrn+23ph3FaKsXwxVPCMhD/dO2v
	 oBcdQploZyY0n9U8AQvVO/KEhRuDIIw8uh64iJ9Oi5loZAIZMqyc+2ZQJT5K3mivFVxWn
	 gQoTdxynmKI6K7C/jmd6nZBSGt6w/Tk3LuJ8+QjMmfIwZZLITLZCC72o+SnlBr9zEDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398862;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=;
	b=P/lrw+vdkBSKNSe6V+QkUN/RrHpIIHAQlykljqAThLglx4XOlvacO5FHhTvaq6zUn5s6
	 K2mYtc6D9xX/h/DARtSD93jcw58EvYSYzDvmUqPxH3x3l6UZmF2HS4AkKxqy5Ynd7T6/Z
	 Jh4WhI9vrrRRH1TbX81MitWqGyFfYB1JgMFoQQ+hb7Lu9vf0hxOAMCHVyzt2wpQcfklu1
	 32MFkKiAkWogeUudXaR3Yq9j6bbJxEbpA/aCk6dYrkf1tYtPLC4ac0Vch5Cz7LT5VX/Bb
	 HMWv+x01WnWgWp2Yx3Yux4YJPucRJtlKEYqFNcinJZ6dkbs3n2s5pTfjfllWlM3Pn2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcF0MYKJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YH7OBFlY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BB6260A260D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BB6260A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hcF0MYKJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YH7OBFlY
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bJNk1573657
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=8CHLIkVANRm
	7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=; b=hcF0MYKJCO3beqToUiQX9KkKwGV
	pY7PjbIx8vuKZg6uXBna5zcxuMgxY/Gy1SBl7awvEKHPMrHWKmpq5mY6LM2SbnMV
	8na8Ne5b93uoTceoSDY02E9OnezLHv8fQ/R4rJeeA40ZGczZCd6hlNnnvo4A3zZQ
	l3y4fY0m8kzwe+UtOaHzk9FD1npYKOgrRkYE0GrvlENK2YTXqH3a++vsubru9sRK
	VzSv1xt1uBH54d78ynCiN9zOERZk8A1N3FRIjm59tG2fCX7DUr6K23QmWkHW0fpC
	aJUot5//R6LeA58/8NVeFTaOwyHz4Cp3AMtmKfaXH6hikL64EzyQFTDvf5g==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk7w8u2c4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:41 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so1068195a12.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398860; x=1798003660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=;
        b=YH7OBFlYd4BD9chpx40EfOfvv2qX9JmwtPk+Fg7Jjpu1hWN+pN1FNecnFyKGbS98Bd
         Bt9V/pQxRpKNaGvTHsllLsS3ux1L3QpgGDIJvRrr7Q0BBxrzkkLpH+7Ep9ScL9/hVfz1
         f/aV0AzajIHiQ9CugMJ/FE3JNebXshpFSOl694C9yYFs3JLTQp/fJLAis9/1DM1Mv/5c
         v471XUQ1FN9TqhdRzEWADEHkc4o9DKSOFNo8LhGQoUES4eA+AgLtv4o4k3j6JJ8r6mV8
         aZRopyJ/QFaCw2Gue89gQ4f3xlVPRR3cPaMq+H8ZQntlAH7aLMc9aCWblB8PpcQG06c6
         lVMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398860; x=1798003660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8CHLIkVANRm7pgh3m2sJZkv7+pGFajK8OrANyr4Ajlc=;
        b=a6dMlceZXGpYh3Vxhe/h8mYaXUrkSjZcMsCYuy6mWMMVZkZd6VmOW5uDBV6wLV+YJG
         zjLSKqwlhB/C6JJoboJ+ETsyMdXv0z3L5xp6MptDaJMQmzdBNYjnxj6gOk2v73cDILiE
         tdal1kL0TCXpcBq+f/+m4oo/wBgU6a462z4Zngb4nUuGstUkbRLs1yrq8kRo/fFHTKjZ
         30evtYvg9VvCD9spoQPgGOBwGlFYBQXP2Xk61/fzs8YyO5MY75l7pnVz40aESIpFEEEE
         AllKmm2kA2PKQzKppw1cPXQoqzMJqwejF78rjNqCWhLW0VE6OkVhHd/4/4glnDJOUz+K
         XM6Q==
X-Forwarded-Encrypted: i=1; AL+hErHuSQL6neJuDd4BSSoUoXIS1EyYGmM/IAwXOX7a59/CgSZK0yiiG2NyDYlx5tLswJHKzmpFLc68ru80zdY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAaIkDC+dnyNCJJrUDKwAkn1wm6CSFuGyhi+5F5mbnZ6rmGH8P
	+iWxg9/4xt4q5DDYZION8ApmMdZxxNuenPiUIzU5TLh5WRBu6Xmxjc4b/lpzqWLRUEqe8bn/dO1
	Ow95+LH4gYFTPktoO8T6uuxuYoTgM9H2gOGST7mt2GlmPPpJEHxemFA1En0gtkUbdyYU=
X-Gm-Gg: AZFdTZe/WITEB2aRFUBHfW/rsnjhpI4sLCMWV518E77wbMDYHUJfQgERvCM9IZQhCKe
	oQJPRKxW+FJdtN7lmHcFlV4bLemOydR+g3s47LOt4LrfqEC+ywjUlzainnVua9GOW3KQrxzXUAk
	r4ic4Y4MeeBPh6FVhVAAKqSk72pB0WXD+1epzRp7BhiRofxb7MvI3z0VFwIuF8NUsIQ3DrM5xuy
	L9gkjEgsq5n/Eq4SWTc7xDPucq6BGAqbOQakZouhbCeuY6y1C4K2lZRS2VE2O8nJAfELlBa7XOz
	GIarTZUYx+etAGh5ffcG0P7ZjWNAyuL2P7DMQTDyWV92zhhhr/oaHYyUJ0VSJLmIsd+ylxBZi5k
	9yu5OnSkfH9qth3FMck2obzKPWRjHhxzt0F3zJoWFicNuhZA/pmEQulW5lFQpuz+iEMRE/JcGUP
	2IBJfBtjqPWLxVqLYYuUt9gNdwVQTnbEhQnlajWu8aTRqOuVo=
X-Received: by 2002:a05:6a21:6104:b0:3de:5abb:ac8e with SMTP id adf61e73a8af0-42860bb9af7mr1190295637.69.1797398859722;
        Tue, 15 Dec 2026 21:27:39 -0800 (PST)
X-Received: by 2002:a05:6a21:6104:b0:3de:5abb:ac8e with SMTP id adf61e73a8af0-42860bb9af7mr1190278637.69.1797398859138;
        Tue, 15 Dec 2026 21:27:39 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:38 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 7/7] wifi: ath11k: advertise DFS widths and opt in 2-channel AP combo
Date: Wed, 16 Dec 2026 13:27:18 +0800
Message-Id: <20261216052718.796129-8-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
References: <20261216052718.796129-1-hangtian.zhu@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=DvfDa2/+ c=1 sm=1 tr=0 ts=6b22214d cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=uVTqhnFW3QojRcGe5QoA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-GUID: lIgIKXRqoWAfdUJQBtzYXe_6fK45OU0L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX6Cpl3wkEZplj
 d1vT2xaRfNPrcE2r+kGGHUNBNxQWbOxj1jl+F4cRuHx//ae2ZqmmvSZMlZsVZFWCeWx/KaGofih
 eIxaH1GE6zlrt65/NyZP8E3t8i2+dwQ=
X-Proofpoint-ORIG-GUID: lIgIKXRqoWAfdUJQBtzYXe_6fK45OU0L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX0Y8VysehbgIb
 ARD8WFEcDEB3hCtt3fRLQa8G357uPMXM0Umw3DBJzBsvv9ze4N3zIsWBRVAKMrXucUopM7hOAVG
 fMHLBi+BN0CfzGby4YVfQluHy/gTxFq/SteFBkgSb0T9GmfZ+fhY+NjR8+c5GWhWxdIR9zoWfi0
 85z+9x9bTLGhtYfNgN1heqCNAdX3HsURugmS9D8l2KcrqKV9RrNhXqwlqGBPlarApRaJQQZTWRR
 jitHxzRpgKXOidQhc/i7UZXPPUBHLLi9SuY7ralZhR0OGJ3JhCB1BmkV40E+FwEkkeY8lKpqnYt
 K9a4pTkmWZKOmt1zVhWrOSggPhVSzeo0bc+mp+WOk4PWqPTdmfRdMdV0eepJrb6pJ8/LUhdHMg4
 hYI+kt+UUB/aOdCmVHwF0n8Y+T4RjyZKMLa6q2ASrIMxrgVaw/tZNUVa6WX3UZUWkWHN+eZXQpV
 ow6XD6AVQa7gXhJ19iw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0
 malwarescore=0 priorityscore=1501 adultscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612160021

ath11k already exposes a two-channel AP interface combination on
hardware supporting dual concurrent stations. Per-channel CAC filtering,
channel-context radar routing and one-DFS-AP validation allow one DFS AP
to coexist with an AP on a different non-DFS channel.

Advertise radar_detect_widths for this combination and set
radar_detect_chan_limit_override so cfg80211/mac80211 registration
validation accepts the explicit opt-in.

Reuse radar_detect_widths from the single-channel combination to keep
the advertised DFS widths consistent without maintaining separate masks.

This opt-in applies to variants with support_dual_stations enabled:
qca6390 hw2.0, wcn6855 hw2.0, wcn6855 hw2.1, qca2066 hw2.1, and
qca6698aq hw2.1.

Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 drivers/net/wireless/ath/ath11k/mac.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/ath/ath11k/mac.c b/drivers/net/wireless/ath/ath11k/mac.c
index 293f89e48e2a..7338fdc157dd 100644
--- a/drivers/net/wireless/ath/ath11k/mac.c
+++ b/drivers/net/wireless/ath/ath11k/mac.c
@@ -10566,6 +10566,14 @@ static int ath11k_mac_setup_iface_combinations(struct ath11k *ar)
 		combinations[1].beacon_int_min_gcd = 100;
 		combinations[1].max_interfaces = ab->hw_params.num_vdevs;
 		combinations[1].num_different_channels = 2;
+		combinations[1].radar_detect_widths = combinations[0].radar_detect_widths;
+		/*
+		 * Opt in to DFS-capable multi-channel ifcomb validation.
+		 * This combo supports one DFS AP + one non-DFS AP concurrency;
+		 * runtime CAC/radar enforcement handles the single-detector
+		 * limitation.
+		 */
+		combinations[1].radar_detect_chan_limit_override = true;
 	}
 
 	if (p2p) {
-- 
2.25.1

