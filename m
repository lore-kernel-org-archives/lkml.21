Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398848;
	b=TQVRzyZPWQ+bFNhNqrzrfCN3LwnuEeYhNlJ8T47uLA1bsthdfKYVnKWW0wUhbSJFJPma
	 N3y9Ow6QudBNNzc/ttB7GO4QjH9+stuv6//4B2wQgPpL5jEUIv43hhcxd5fjy6EGTB5k/
	 q5JFGLLOMpXkboOHIUVWIuwZrDcYkOPHnLBgCq94gbyWMeII/X+hdS+bfTxv9wokl9Nc7
	 jD+2TO849yRkPegNeELiRaoFehQxBPeZAnp0LejciW3GUSznL5ARod4np120WLnpHEiyg
	 Ti5nJRDbGzSBUBt47Ui2L+1QpwxS75fBVwUQvcsfxOL4ljcKkxjveKBxENfHV4J81lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398848;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7VVQKWRvkJKHdneNiuqg6ufKEu7TkyL6SvI7FW+1E58=;
	b=IUmSbFKAC1Gxu5Q4ASlbTetHVWuuGfHbO5uSHJtQXDGpBNPuCfDi72efWpo2xalLNpZO
	 MCLy3fhD/SWoIyvDR8rt5IpfU/zhYtnmlEVacCcnWMB7lJFRuouX2kqqrUlwp7zCSLIYW
	 OQLUa4lcE5DQBb1TcPUj/HLhvFSbW48wfpZL0l3bgaTzmHonw1x24Ig69DTYvuyorYcX8
	 LlRn+cRAnlIXfUI9Wa5ZCT8BMS+AMnlaVbfpTVfbptNZBY9ppCOhddDkL4kyhAaCPH2nX
	 E/noswcq/j9gB+hChIjfvPfo6KggUH7hBh41mp+ap13jD8QIBfiHdTMBadT+Lx5NUmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HYBy8bTE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QujQ728P;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA583606A336
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA583606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HYBy8bTE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QujQ728P
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bDOa2147776
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=7VVQKWRvkJK
	HdneNiuqg6ufKEu7TkyL6SvI7FW+1E58=; b=HYBy8bTEPgtPlIs577/J0e8FqPN
	Qh0sB6KqzVQklh8jkRGLSOoXckVtKU4AcoZcSfqEdePyKmx2a3hdSMtpdgZ20kM0
	iIiRNRFmXGTpv25MeJxqEQ4Wt9F4qVPncMFM7/kTu/OBw+VYI10RyJ0bFSSAstlV
	CiuT/LgO1MTbtl/Bs83aPg/Ohelc5GQCM7eqt62+nrdmBYKD4xRafoxbseseqWKU
	oJ/inUDZXJdvohTBx7sMedfnvo04XFHYTZcWSJy7mPVowZrZCcdIc889Vrx+Y7S2
	IaY3v0kvawQfB6VG6QHSYqrfnhKSF5P/m5wXc3k7VLxqVo+6v3AWOWBFZMQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7s1yt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:27:26 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb91e288d7so1286223a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:27:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398846; x=1798003646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7VVQKWRvkJKHdneNiuqg6ufKEu7TkyL6SvI7FW+1E58=;
        b=QujQ728Pl97tkaV/jJcsUQq6h15Lx+BWLsZZatDxfupaHUG/hua6wOAwn+CeQ0AlGV
         4mLMFt+yo3MR1ErXHrooo4ud+ghCXghARvzcByrnRi+m95Ck2rxqgoyhdC0Jze14/Aef
         b3zK1S7o5ICtw9RChLT/ByVHh6qgi6LABc8SIUCUKSUaArlwikcUEkSRca8Hpe96vaR/
         xJuXJp8JZWjH2AeBUSv03jnfZ7xxJxshoPiKFXcKeaUsS1OIdxQNRntP0jg2tPhFYUSL
         aNeFALdRMCYKy95oWLFP2JjAsn0rB/G/tttPtge372w5lovfYD0C1XSmFoLYx7AK9QMg
         W24Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398846; x=1798003646;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7VVQKWRvkJKHdneNiuqg6ufKEu7TkyL6SvI7FW+1E58=;
        b=N+X0y1Aw52ZiJwad4q+/CyGw5uZYg5lW6GVwyzFHcib8ltrONSozfBBwdITkx/1oCw
         ZxAPtWBcc03mZf05bhRel2Kq9eWYumWJDwMrd3QcPw8tf3TxKgaWFoasYBR/YGJPNgFv
         5D2oqikfFW/dVwALmZoHyJHz7EuRkYc+wyHT5XlPPvsdcVzlJRpMCFvHWSkDO14OULcI
         cxUYGblVLWlZfF/Xr9FUHClL4iwKbjuRrxC0Jz5hF3xco0TxWQhRdun1gP5r5sYMir9H
         nmaTwTkOiElTacrrsOQl5KdqIzoisyCq1+1NgDRqKx3HA9V9eH3930shNogosWT9TTQh
         ARDA==
X-Forwarded-Encrypted: i=1; AL+hErHFPV+4VSAVgKgrO5T7htSoQymua/Lcjcflp6jIIBZObgOobpaaWG8ywziAm8b5fuG0fe1nHd4y9yb4ssE=@vger.kernel.org
X-Gm-Message-State: AB4q+uG9sqloJiqYcWL/tS9E4EbjzARIE8vz4GE8+1Yu/sGS4Iv7RR9j
	BHLBfzxffTTf8JYgP1fDRYCt2nVdcRVGvpHJN9V5zlE5Md7Rz3i/r/KNmqmnWXTKk/fX9wFji4C
	gLcelq2ca+kY5w88/2JDU0l7ZZzgG2G2m53PqqwWb8y2LSf6v12wFDYodczg0r3iCkg/3NqtnNW
	g=
X-Gm-Gg: AZFdTZfp6L7OTlijGnCxmPjZxD6AjWzzM6wY4PSdLlY99XUiUqxY38fr6ecNL6O17pl
	2Lo+oBjAy3ALbcnqiTfFYzjgj6zGa1RjiK+aC45Nr9nrqYef3UqzEchgc5+crnnQ2F+y5NP+Zw9
	WUy2RiSAEU2QCEkkdmrETZ389Elyf4dTo9djCNEut8pRdZ5JmLY8v/BEAcaPkXjlJpnLqFnvnJk
	6wMJb9RGXODZn/V2NHS6vtptXLn/blk7P+q1uhZK8+/SP0BKhOZs00KZBtoAqMK7QaGSt83LvnM
	b7OfSoZzTEqpVkliYqX13BpL/kd9vbznHhdAaIEVMRWowKeHyPw1U4p9pJ3pZw42smyStQiH8rF
	IDVWxFfCZ8k13r7P9mAZY40PcPExew3m28YKsUkXL5+SezTkJRd3iX7iIvb2qcu2bUb4EsEfT4n
	89XSpJ9LvOR8v6FUCfcssM6KpEM+tyCIWJp4N1jWm25o18Ulo=
X-Received: by 2002:a05:6a20:7487:b0:426:33a3:b63c with SMTP id adf61e73a8af0-4285eae2963mr1340131637.17.1797398845746;
        Tue, 15 Dec 2026 21:27:25 -0800 (PST)
X-Received: by 2002:a05:6a20:7487:b0:426:33a3:b63c with SMTP id adf61e73a8af0-4285eae2963mr1340112637.17.1797398845199;
        Tue, 15 Dec 2026 21:27:25 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae658d6sm1212708a12.9.2026.12.15.21.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:27:24 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 1/7] wifi: cfg80211: gate DFS multi-channel combinations by opt-in
Date: Wed, 16 Dec 2026 13:27:12 +0800
Message-Id: <20261216052718.796129-2-hangtian.zhu@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX4xGxjp4Ao4Jp
 64ZVnWz0PV6CXyTvaThuPPvqvFFSIL1HfYJPJ/caGiyGQcgmCSGOQJ+fTGjV+uluN60JwABplDo
 u8SWfnFo5zm9KfpX5lj39rwix+V2ZqbFda66CkJIRn4JwaXEim9NBB0VEIMGB0j60PJDEFQ6UEy
 M8sg8CnjhcJo/Q9H6q29yA3YmaaS8Rt/ZBSTpNlQsENIhw+kZcFnTwFRYwMfXH3OVDRLydUblNg
 ReOQcDxjYEiCgIE9A/bKEK7tZKyEldXx2/CcnPuhVrjg0JYwZn/a2nWiCgK3o47bLi2PDaLS+KN
 ppgvDQSuQqiJzmEOt25SbE9CqSxWuyPYwNOI2oWCVFgeVwfjalcWWMz0jwGblsLxgYhE8j7lNA8
 /H5wSR8XDcR1BIh3uumXHw+hwTfzW2fmRQZPjR25X0OlWkJaLXmeJsEPbEDrqYdmaClcWE0Ecma
 8HdAjXA+nCG7woqqNGA==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b22213e cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=8o6kGE-dFhJBEltvZYcA:9 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMSBTYWx0ZWRfX38rd7N4xHVr2
 EeQJf0Kv2AeOB7cYGeZcGwTch3BEM2RL6Y4k9+f+jRmu9rturSQaWerSqnSM4ENug9FqUSNoweK
 1cuu68uqxr6KxKwjEj6evO40uF7CYB4=
X-Proofpoint-ORIG-GUID: YvhhuCMA-YxLGYEIRvkEnMv4fZ767xGn
X-Proofpoint-GUID: YvhhuCMA-YxLGYEIRvkEnMv4fZ767xGn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160021

wiphy_verify_iface_combinations() unconditionally rejects combinations
that advertise radar_detect_widths with num_different_channels > 1,
even when a driver intentionally supports multi-channel operation
involving DFS (for example, DFS + non-DFS AP). This blocks
registration of such valid combinations.

Add radar_detect_chan_limit_override to struct
ieee80211_iface_combination. Require it as an explicit opt-in before
allowing combinations with radar_detect_widths and
num_different_channels > 1 through registration validation, keeping
strict-by-default behavior for drivers that do not opt in.

Signed-off-by: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
---
 include/net/cfg80211.h |  8 ++++++++
 net/wireless/core.c    | 10 ++++++----
 2 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/include/net/cfg80211.h b/include/net/cfg80211.h
index 46ba0fb27b14..1a699df71381 100644
--- a/include/net/cfg80211.h
+++ b/include/net/cfg80211.h
@@ -5940,6 +5940,14 @@ struct ieee80211_iface_combination {
 	 */
 	u8 radar_detect_regions;
 
+	/**
+	 * @radar_detect_chan_limit_override:
+	 * skip the default validation that DFS-capable combinations are
+	 * limited to one channel. This does not imply concurrent radar
+	 * detection on multiple channels.
+	 */
+	bool radar_detect_chan_limit_override;
+
 	/**
 	 * @beacon_int_min_gcd:
 	 * This interface combination supports different beacon intervals.
diff --git a/net/wireless/core.c b/net/wireless/core.c
index f4153c249599..21213c3d2c6e 100644
--- a/net/wireless/core.c
+++ b/net/wireless/core.c
@@ -779,13 +779,15 @@ int wiphy_verify_iface_combinations(struct wiphy *wiphy,
 		if (WARN_ON(!c->num_different_channels))
 			return -EINVAL;
 
-		/* DFS only works on one channel. Avoid this check
-		 * for multi-radio global combination, since it hold
-		 * the capabilities of all radio combinations.
+		/*
+		 * DFS only works on one channel unless explicitly supported.
+		 * Avoid this check for multi-radio global combination, since it
+		 * holds the capabilities of all radio combinations.
 		 */
 		if (!combined_radio &&
 		    WARN_ON(c->radar_detect_widths &&
-			    c->num_different_channels > 1))
+			    c->num_different_channels > 1 &&
+			    !c->radar_detect_chan_limit_override))
 			return -EINVAL;
 
 		if (WARN_ON(!c->n_limits))
-- 
2.25.1

