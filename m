Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797597560;
	b=3fJiGYLlVizE3QQnQt2vXiO3QCLnHdUdG186qAF1H9aNhN+2zv0w4dgXrb3+66buxcYi
	 DubWaQs9h+Avoleihz95rsWwBFZpLLeRWsEzzeULe2fx4Iqhcm4MurAGnUI6uwnaVp3zg
	 qjzpwyinHGgMO7cCThinzge+xr46C+1Iazc8iM0iBE6BCpyJGFhXsR2JazT7N3LSp6X1o
	 h1T4aKA5fargroRHdLS8UYOSTLTRxEkrq/4UCBEAcBQAyj/plZ10yS473+ZIA9sqxFemz
	 9uYf69gVnIc0qSX3VbAeyM8tvF/sEZQEetvBZABDhjN3r1mg2bkCfAVFhSr5y5r7H4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797597560;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rPrqN3RHWlAxjZghtISqkha42zCIbNx0WmvIznMMFQw=;
	b=snsA+f9nZvvrBHuCJpuoK1kL+wTXPPtDU9oZctEYVa2AJxPqffcdSvhFmUnko97wgyW+
	 n7ofwe5NX+k+P5c5XTunG2oJzIzbZTw8nca2r1usqL1l/i3vtgK98bItFlsQpbsWNrGQx
	 qTS5RDzLX5m2FPw47pHps7ozeAkbfz6QnlmBcvavfVHW4sdygWPAi4ftfh/QhUPYKYQzi
	 75nR0I/1S9YOhEP8CSaQAkOdhjNE0qQIkL8sfSWrenzBQzcjrhPap1PNyxgcpQLEHfomr
	 jzlq9Pqgtl6D0HBJQm7e3B3U+aDnIJyWSwP9dOUAzStK+wjXZT+gYFrBbveUyNQ5Xyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wn9HrP0R;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fQkY9aWc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75346606A6B6
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75346606A6B6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wn9HrP0R;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fQkY9aWc
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg2XX3795593
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:39:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rPrqN3RHWlAxjZghtISqkha42zCIbNx0WmvIznMMFQw=; b=Wn9HrP0RJURamw2a
	158qbeLWU05XJ5SQAugFjAZvFEdaTs7BzLRgZLnvtntUKFYr9y7Ptp1UU69AWyxp
	UFYl64Hstvjlnd6ME4ur+SO6Lq376cPGdfFgVgUfhEZ/exaoeS3q5ZsCiBImnLQ5
	MX7Z0y1/LukUKOiRkMu4wNyKyujCLn9ghb7JXVOWvIi+M0mcECnPfm+40tyhpIeN
	xwcBu0Yh4vSZE7shrpUDqiA/y78bNqf37PUZitbFvU8DGNDpBDpyT0sB1dqBBClA
	YkwGaLP0vc8VsnpEt3MY6TQXpmIaCXgOqHT3NbMXC941ek5DVU2NvGbTcgB4Pr0E
	kxySmA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm3149ar-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:39:17 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1316d6d59so2155898a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:39:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597555; x=1798202355; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rPrqN3RHWlAxjZghtISqkha42zCIbNx0WmvIznMMFQw=;
        b=fQkY9aWc+aj3YINUQ4dp2sFG8xii8Zb/OF+lWwxDxYA0aV9eZREbj7YcOLplDeYgfy
         4SVAxGzXexH3Fzt+/ts0aOUoesgV6RHpacLlIXoEeoKGK5wfdeDQx0qKW1FuLgz3OJhd
         tv+XB4FBQ85rlottMFwVNeCbkQA5GB3C1tXCPDBaqA0lrvj7N59VmR1p/Q29M6mrvar0
         DfPeex8zCxs1dFLao/KVMjK8hacqVbD7DZno9Iyfcb263Bz3mOGDseVJrlnN5dop7Bpn
         xlWgltjdtaRVCIavP+953hIEdr0dMXq74pcp/W+xlKdoXt8v5SnBndprSeWA5iJDcGs2
         g/tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597555; x=1798202355;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rPrqN3RHWlAxjZghtISqkha42zCIbNx0WmvIznMMFQw=;
        b=g2002VxI2gyoJo5FKXIkfGBNNCJiNy0OIqGC1dMppqrpc0gW4z7ESw7/OfFGGuLcfz
         1nfNfznkfcNso3oLBHyHoLz3Jpz/aAKDiwbSeH3fZA3q8FTju8qsUitEJNnMtQvU8hFr
         OWntJGKO+2cBcUvPlhi6i5NwfJ/Q2fHcjT1zBDJfwEAfXZO5l4pDcbuEoHsYmVK6H3yI
         2PNevavKdGJGIsiYGluqTaPI+6zOLBzh71P94d4aIed5sReWp55AUxSSdo0ELhiak/y3
         FFpQ9pqaW3ZuxGKZyR8sj3AVuXZjpPaT0p/v55rmg2TuhPpd7IvVZKRuZHIuQpDg1Rjh
         yZkQ==
X-Forwarded-Encrypted: i=1; AL+hErEk7rVYLAhqomqvIzTLdhm9ffTMJkI2RwKO4ZsIIlM0/nsjcHVXp5eIdoKqbAAPxIBZeLiegkwLeZBOJkk=@vger.kernel.org
X-Gm-Message-State: AB4q+uExV0RQZL0DB7u+GJkcD39YsFPV6Ig7/ke//uX9kAHK7l9JJnxC
	Ss2y9SR7mQHpEenb6t5NKW+C4OLtZO+3wRYiOSLPDTRFOV5upbJNiGs9UOGLhvW6P48uEHGKO+T
	NGrmbOnvPoHAP5417HQlNvUB/qMXwmrsdJs7BdwMdZX96wiGdC7XZuv/7aHQ0wO4q/Rw=
X-Gm-Gg: AZFdTZfbttXHDAPkw1ytFy8Y4y0LT+QtqXOJFfBG+ajV1by7OLBDtSEzzUJbnpHIEWN
	qsyS5MPkr2xKyaFBXqzUVDszwdOuhOAemv+oV/0qfqAP4Ru/T3QYiPI9ZOZ1RrHuwqKg1HHsZn3
	pxm7e6CEILL5Or+tAdgENPVS3F6RXm/aLG8jcg/xkrHK6ILAtDm0GhLTjQmYm2LzoHoaQj9o1HG
	XfnwNzbFxlNXh8Z1N/a7BZdjR6e2qnDVBbaWehyejo7ObkFAgDBv1Qr0j6ojLTG6QBpYs7yaX0/
	GM2N78enWl4tdf/mYIQIAIzOs6fv6ygYFBQSR5MrC7xxKw3gvDSsTyLnsHwwckq9lB1vgQb2uwA
	1K//Ryw90WdBvwRiFzu9HL+UTvUEXlEpvCO0nHHBwYEY38psueebVi2FgKdxdqwwZs1xyg2xn6H
	8QKKiaa0Q+G+gqTQq4XDMd5qTYb0duzqsI09g35ovx0SQbRoTTM4L8C5cqt+lS8p226nnI+Rxzs
	DM=
X-Received: by 2002:a17:903:32c8:b0:2f1:751e:906a with SMTP id d9443c01a7336-2f548c78c09mr43845185ad.27.1797597555044;
        Fri, 18 Dec 2026 04:39:15 -0800 (PST)
X-Received: by 2002:a17:903:32c8:b0:2f1:751e:906a with SMTP id d9443c01a7336-2f548c78c09mr43844875ad.27.1797597554498;
        Fri, 18 Dec 2026 04:39:14 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f53583882dsm55746325ad.2.2026.12.18.04.39.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:39:14 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:08:48 +0530
Subject: [PATCH v5 1/3] cpufreq: fix policy max not returning to non-boost
 freq on boost disable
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
Message-Id: <20261218-schedutil-boost-frequency-handling-v5-1-9724fe992c7d@oss.qualcomm.com>
References: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
In-Reply-To: <20261218-schedutil-boost-frequency-handling-v5-0-9724fe992c7d@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
        Ananthu C V <ananthu.cv@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597543; l=3407;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=yV/atr/xHjHdkwfO67a2ndcTgBtDdOmSJdSwlZstYpE=;
 b=MT0gI2opqNVddJ5HKwoyFNH9cJNYz9D6ZVeYwX/lrQqngclYZ9vNFY72Ur80sPFURpu4SzD4h
 ukIDoqo1U9eDfMxQcD7tpFv0To4/Wu1tEpMUHSep/9Dq6bbX6X9aOHB
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXzbbdBpVRakc3
 jdnuQ+cx5PbOCv7cj50TRzKcA9P+k/W0fjdo7O4J7BbsjjZ3FmygsPvW5rletQ+VgsVBkpjT5N7
 q+pLu7oNkRtkb5UzoNg6M4lxB9ZxZ6A=
X-Proofpoint-GUID: ktahJZHpL-lA7UPoMQXxeOsZrDvvM1io
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b252975 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=7SAoR_cSDVFfrbRn_5AA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX6wvHOYzjwOvj
 ttIT8rAYUN/SgvkhxyrPUe1dcaQ+Y9vf7kUaYUyRiycAMAF6chn7qdAGdnegxCycKBFMgRJ10tg
 ssug9nUzD8roSG2xdzc++mO/iMxCGZX7ImcPAM7TPScXVpwDLb8R9xgfhb9GMLy/3NWhb5IvKaK
 Dle7B5OGyAgZxPwM9eAOWwptUxJaEPo2Ry7D1Nhrvk3X+2G391lB7tKIXT57ZXJVOCe++rGMeHf
 bFlc3V1b3rTZcvHe1JwSIlX2Z5k2pq7r3e4k2Ks7BdomhnRezAaR2HUcUj1aOUK+UgLuFa6CQTb
 JgeCEYkykYcQceTEp28PJ33lV9AP0uMziGyD4sQxGVL9dY5lBztiplcaUjvH1L/NyX9ZYAFlhb2
 3vnTL6p9d9RTqhbyYsZRuvvEW6hF7+CINXiPOgv9gtW5/tNkynWTnUT6Lmr0oAKANuHTVU1pcqf
 rxeMc9TLmFoJlFAsXZA==
X-Proofpoint-ORIG-GUID: ktahJZHpL-lA7UPoMQXxeOsZrDvvM1io
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050

Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
max boost is known") introduced a guard for cpuinfo max updates to only
increase, to preserve driver-set values above the freq table maximum.
Later commit db80ad776cd2 ("cpufreq: Remove driver default policy->min/max
init") dropped the 'policy->max = max_freq' assignment from
cpufreq_frequency_table_cpuinfo, leaving that one-way-guard to be the only
path for cpuinfo max and consequently policy max to be updated, causing
both values to be stuck at boost frequency even when boost is disabled.

Add a forced update argument to cpufreq_frequency_table_cpuinfo() and
use it when changing the software boost state. This allows
cpuinfo.max_freq to decrease to the highest non-boost table frequency
when boost is disabled. Keep the existing guard during frequency table
validation to preserve driver-provided maximum frequencies.

Fixes: db80ad776cd2 ("cpufreq: Remove driver default policy->min/max init")
Suggested-by: Viresh Kumar <viresh.kumar@linaro.org>
Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
---
 drivers/cpufreq/cpufreq.c    | 2 +-
 drivers/cpufreq/freq_table.c | 6 +++---
 include/linux/cpufreq.h      | 2 +-
 3 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 48b2ccaa8c0b..994888e16708 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2872,7 +2872,7 @@ int cpufreq_boost_set_sw(struct cpufreq_policy *policy, int state)
 	if (!policy->freq_table)
 		return -ENXIO;
 
-	ret = cpufreq_frequency_table_cpuinfo(policy);
+	ret = cpufreq_frequency_table_cpuinfo(policy, true);
 	if (ret)
 		pr_err("%s: Policy frequency update failed\n", __func__);
 
diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
index ea994647abc8..2650fa98c263 100644
--- a/drivers/cpufreq/freq_table.c
+++ b/drivers/cpufreq/freq_table.c
@@ -28,7 +28,7 @@ static bool policy_has_boost_freq(struct cpufreq_policy *policy)
 	return false;
 }
 
-int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
+int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced)
 {
 	struct cpufreq_frequency_table *pos, *table = policy->freq_table;
 	unsigned int min_freq = ~0;
@@ -54,7 +54,7 @@ int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
 	 * If the driver has set its own cpuinfo.max_freq above max_freq, leave
 	 * it as is.
 	 */
-	if (policy->cpuinfo.max_freq < max_freq)
+	if (forced || policy->cpuinfo.max_freq < max_freq)
 		policy->cpuinfo.max_freq = max_freq;
 
 	if (min_freq == ~0)
@@ -351,7 +351,7 @@ int cpufreq_table_validate_and_sort(struct cpufreq_policy *policy)
 		return 0;
 	}
 
-	ret = cpufreq_frequency_table_cpuinfo(policy);
+	ret = cpufreq_frequency_table_cpuinfo(policy, false);
 	if (ret)
 		return ret;
 
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index be1eaa43aeb0..17beab6eac69 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -795,7 +795,7 @@ struct cpufreq_frequency_table {
 		else
 
 
-int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy);
+int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy, bool forced);
 
 int cpufreq_frequency_table_verify(struct cpufreq_policy_data *policy);
 

-- 
2.43.0

