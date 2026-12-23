Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009429;
	b=XJ4pzUTHW2LwLene3KppL4h3VSPJXSWrmFFvFLse/WapbX8jhiROR/D1569iz51grFb/
	 wAj07yQV/NzLuZT9rjBMHMmn+x3JbBQHLgiu0EZsHj5gZepcXz8nOg5eDMQHpktTDnYD3
	 G3uSyocAvNWKYWjZoIstr/3M4bYj0UxYxV7bIY6L9WiOhZuz4yinfZpGQkxPDItUkfB9X
	 01Ei4gyvGw8twj+HjrBe0niAZPUBjuUd7+7ivTauP5tQxqRxUQDWZGcX3abxSNn7RvYhA
	 kvlXQYuW4VcjzC28vyTqRZGJa2Cr5mSiXRMnPkQOHRehfP9gmv+a5fIKDWP51coUTZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009429;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e0TP6lXDZ4prYaM6v3ymd00dJbOWwwHJfD/BZBWrKqQ=;
	b=oq+K0V22Y0EQ1daPrjdatMX5Yew9NETQBwLDSnamAqo6U+a8H7snIcVL2Hz7pRC5Z8SV
	 dKjPj5dEHssD968MttIgHh395UPUmOsxmStAB2XcPUst7jE+NO533hNTa55NArsyG1er6
	 6H8857FBtdlhi0k8w1OgZAvjQa3pLhMn0WvUkluJ6vVGgfDu80cLAmXQ0ViBw9dkVWk8D
	 CAzwMJc5i/wfZE2SaGDiM5o2PAZK7f5Rnp/6w6CL7YgtrbMp3CDnFNhowiCadsX5YSGt4
	 wNrXJ6HjBb5VEfFE6sK17tvHgrKqMuwz3qEvig5ijzof3qoqg3m+eKxM0ebK6famy4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFeALfdG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OSWxSBth;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4970606A6A9
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:03:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4970606A6A9
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CFeALfdG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OSWxSBth
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN64GaA779617
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:03:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=e0TP6lXDZ4p
	rYaM6v3ymd00dJbOWwwHJfD/BZBWrKqQ=; b=CFeALfdGgXTQnkcoTAzIFs2S021
	zTwErLAyjQ3b9ODDjF2jtV+EQSOQ85wmRtuclNrlWpgH0Fycz0lDq4ziaHlZ11dN
	sedxAdtOxUSH8pRdXNO1QBBMzHLor+P2B/+4xD5XoRZSDbNFuc2n6Lm43oH8HhAi
	Y0EXz+EDBuYbWGInB8s70CKDuTU0Dffca7qaY0Ws2UA75NIpsvfCGTz/nUGGLQ8Q
	pjDJZuhO7k/andHt0zRkf3gkZaZI5Kqokh8l/jfwa/6n8T3Bh+ZVuY6nlhZIz4h1
	5dzXEYmeLW37ga7fm/fe411pLUoOVNL++q1RXwlP4MZ71V+PK1CZpoHP42g==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr8q1r6bq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:03:47 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f583ef6a8cso17729445ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009426; x=1798614226; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e0TP6lXDZ4prYaM6v3ymd00dJbOWwwHJfD/BZBWrKqQ=;
        b=OSWxSBthq+J+/5RYaYwez283aS9J+hisYgUPJDvCQcY5WRvXb6QA7Gq9+QMAm/3C+4
         jnUo9h7fvup71VKR0jQG0KU14xWP2e6ox43KW8/erdhg8QXFeFxKNySs4vo1fcuZbfMv
         NNS46Rn+S6Fh2tRd0PMDiDzkcc/TOYd7xiAslhAIjsQUcGbunEMY7Yjy8+2zzixuL/Ew
         MJgS9w3tnEu/iHDKL6cqVvi7r8UjvW1BJTbDLTvcfOWeZRU18t8ei/6q9Loy495ZUawi
         8Ibr5nwwoWYSXOJo+JBDiU1fngK1IWfJn6/nHn1q0hBBJ6qf0Mww882HxXn5ZsnmOdS/
         GEkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009426; x=1798614226;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=e0TP6lXDZ4prYaM6v3ymd00dJbOWwwHJfD/BZBWrKqQ=;
        b=Lb7TRGusnpRzxcy03l76nalQsRpCmyM3ku9sjw4yaWRyh5VUmXyh9zzVlrXBqaCgGl
         5I49HL6q3zG8irAwPzq8JRsJTlD1i45BpsUp3auLklF18S/LmCfiQkE5xj9Qed9kZl3W
         IBjgOKc5VMMWgdXrxY68IRdGrkTiJz3VYi0+JLTe7j/mDy8oCrNav+1Mbda1+HiL2QnS
         Yjx37AkC/ngV0fE9vy9A5hz9fjLO2XlMCzQwKoxBqRE8qcacJUAlkwIjXu6oXUxoCWTa
         BRR/qgV0GL2NEX6Ls0U4fRLjygD5RW4C4vmb8kWQq9Y5D4XOe9iCMkSdsThK2aOgA699
         A9vA==
X-Forwarded-Encrypted: i=1; AL+hErHoRRhARuMM04N/ot3j0Um/7w/bwWLNRhj+ljMlp/RvSgvYcUSeJHkHL26PvRlnHpZ21M0xpykpK+pGsq8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUAxP2EdbD9jW5QjcDAW6BSVAq3khPdrObtOYcOrxCx+UqKXzf
	5M9J+cWRDpSRUN74HMcQ/B6W38LLXjLEcfsURqwRs/IoY1qe8Ox/2G3trsrBCcqgofNGiepYODv
	ca1B0dEvrHFLwLTlSSuRBZpGVy3KGUoz3tWGvRe9RdrAjX6MfY/CQlKAMm7z1fR3+YzM=
X-Gm-Gg: AZFdTZehNJHhLy4Kdg/08n5Do2oyEMDcmj42iSL9iJT2b7wrUnFkmfZApMKPgeuy2Bf
	RQSSJ0B3/2BruldHnbqiC1sUyaH+8PTWKIOfXNiydJwoXpWVh4kv1PSnwaYGHyDbpmqN0MvVoeX
	qngX/MI3DxsGD8oppE88ouPQxv9Oe72D+9U71kST1j4PfJTsTQXaaZv5BBBGfo3xeGGeKw0C5ve
	lwvda8ey6PSTF3bA3+UagR4ROvu0CZdpeV5UYL8/JG3kOeqWqrGfmQu60/7OZbH4oCWAUz3ymj9
	tXMzJaJBEs62+/Im9CkSsytIJEMdbX1SmW4XdwzoSHvPtatFPnm+IHpWJa4sBRTAIJRjB6tsblX
	06tHGYwt1Dbh39c+4JcvNmerYndIV5EcaxKcp7ck7nCYAFHqbNDoRkJZ8TWGk/f8o4j+74Qxde8
	lQlcN2gYnAOK5OSVEoOz0QBKc4ZEr5iKOnxNvYA2/RA1EwIZI=
X-Received: by 2002:a17:903:1663:b0:2f3:fec6:6f04 with SMTP id d9443c01a7336-2f7722fea6fmr42982515ad.27.1798009426513;
        Tue, 22 Dec 2026 23:03:46 -0800 (PST)
X-Received: by 2002:a17:903:1663:b0:2f3:fec6:6f04 with SMTP id d9443c01a7336-2f7722fea6fmr42982285ad.27.1798009425954;
        Tue, 22 Dec 2026 23:03:45 -0800 (PST)
Received: from hangtian-z2-2004.ap.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a1a0120sm85815605ad.2.2026.12.22.23.03.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:03:45 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net, jjohnson@kernel.org
Cc: linux-wireless@vger.kernel.org, ath11k@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/7] wifi: cfg80211: gate DFS multi-channel combinations by opt-in
Date: Wed, 23 Dec 2026 15:03:33 +0800
Message-Id: <20261223070339.2177493-2-hangtian.zhu@oss.qualcomm.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
References: <20261223070339.2177493-1-hangtian.zhu@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: YOTknA-o32zAN2WKRiGsHyWmQwy5DmuD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX1AACx+Akle5g
 VJRg+OXOqEHrFKp0lYAkqsvbWe++SgSXrn5z5huajSJaG0tvW0Ube9tZPaNjs2t1t36OOtkzVBc
 98C8cLWMllSCyYKauPtR7agryrOkCuQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfXx+e6jL7Zxds9
 BdT1KzzXyJ/3d0R0FNWZ6kJCPR5U35YFxjilDjCbZRUkLByC6l0fyjr4HMayb9kTLBlW1zuh5WI
 y1pzRxh6ZPsTCKafQLfwx56wHhIVOuWjJ/Tse056lzcXgB+KCbLchM3Bgic8qyrACVpR+iDkLAk
 RhPEdVZHu8nPxbrFtvDjkVCcpv4RhmtJ/5jyduXZ3fs5p4p1MUmjCauq8RvbcJnS7XzhwKyn8Ti
 XysfLrrOaix4QpN+guw+SKFAPppUJZjq3qLatWWE2xIaS4HVVX2j5bR4gwqKAEjuY1OPhoamZ97
 Qqhbro0tdUl6AIz58IQR8FdpR14lxx4xkqJih7a0SaP3te2jOPgoNGvObRofPLbVtnVJg2ipyRY
 3FmeTsN0cufGxlwQfukAOo0xWDEKCbuJrKYxAmmuvbeZ1i3Md2aAdCWcyW5IVDjTlNVINf8Hz6y
 SaSsXjlWCSySmHPVlWA==
X-Authority-Analysis: v=2.4 cv=eZ6o7LEH c=1 sm=1 tr=0 ts=6b2b7253 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=8o6kGE-dFhJBEltvZYcA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: YOTknA-o32zAN2WKRiGsHyWmQwy5DmuD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230025

wiphy_verify_iface_combinations() unconditionally rejects combinations
that advertise radar_detect_widths with num_different_channels > 1,
even when a driver intentionally supports multi-channel operation
involving DFS (for example, DFS + non-DFS AP). This blocks
registration of such combinations.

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

