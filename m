Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324091;
	b=ARQhhMFeK/Gf4gSPhsxJ1chG0T9GvSs2Gd3jEpaelwpxCJjx7+/B6CXd42q03DCjsmEo
	 X9AjZTr01QJTSZ0rA8tsngKmVTurG4Gr8kB8N9MPLuzS0KUPTJC4Lx38h0KpejPmIwgYR
	 01NNVvv5CPm4atYYrwJgYMQDhE9rPrNImf5OySG6h1Y66r9Mn85x9KHFcxBH4fuPbUaw+
	 j1kl4l8iDKBOCP77j00S9qDUK67/pnlyOkvpy989S4H9gBnzcXq5FK3pHfUfqBid1XRJ0
	 EiUBWLp/JLmj6W6hS7YfE1kbT+PcaQsXPuWBoGqVBX+4e7CiZpggq6Reg1xWu5hRstQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324091;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bwgXjnXI6OW2eWtH3bAEkARjWuvLGyrFx/tq2tHlOhc=;
	b=HskJcAf6ViHZ7vzGtpVZILX+NNiqj0MKlI3XKamTKg85e72YYhL9oxypsIbuppQqcOyh
	 swo3dVN30WAVzZoWeerIvSVcEY0kLRCuohP9Dmku44SLMTDxvzRS06eCR+HtL9mxoOGGs
	 hpTPS+xSkFER/eWQTU3UZ+Bhrx0NNBzKL/IyD60xXuUJIN0z77z5UNhqq78b66Q5K4sgK
	 EJew+m+nygm+zWbRrtjAhcrlEiJOEcJR2GXg2tbza01oyJN9DtJEIpZj42aup8KL41F6C
	 fR2MLDLtO+iYRMUtKAwWYOhoPQeid962SFqCylIiRQ9a3vPuuOGEr6nXvFuZN0XPCAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="cn2F+Uj/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UqoteU+r;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0E79606A338
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0E79606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cn2F+Uj/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UqoteU+r
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GXLF3215851
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:41:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bwgXjnXI6OW2eWtH3bAEkARjWuvLGyrFx/tq2tHlOhc=; b=cn2F+Uj/hIPBWW6X
	cfuIQVheh76hZhY8d8wi9IhAxQAUIgubEXXsz7ba5gf0p1SCbJ+4wIhXCPHhH19Q
	Vt5u2OHv9ML/+ES51jGD5Y4ZTCxYLevPn0ty6RLhDT/+6ZKmh4ORyCil02g2kvJc
	E3u1zY+wB4QsDxRjABj5vfIJCrIzcxrkjq3njqBvtttd6uNVQhMGscDMP+ksI+JU
	NvhmQ/PpBMOwrrAA6KButeUwKSYRVjexzJfTcfaTMj4VOZHymANBW2NF4GEvwIpD
	D7SY1Zh/Cxzq5NO3WnQYJ0yj7scBQPdEkpHvLn4DrXs10DqOmIZVQ7suEjeA2HZT
	42NGZQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gt7x7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:41:29 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f022026e60so7680885ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:41:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324089; x=1797928889; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bwgXjnXI6OW2eWtH3bAEkARjWuvLGyrFx/tq2tHlOhc=;
        b=UqoteU+rsDlKEFJ/qXM4FxOMne4MAN3P1DWqDv8gFv8USv3Tkace9GbZXYzxawHEJ4
         RdBudu/H4TouLfCV8uPvMNMSQFqvu35EuNKNamgx8fGWnXL4fMIOhGYUsyOPXb+ong0g
         jXkY8eEEXLyRIobyb+l3/99SdJAuxzhxdaVXnhE2y5s/bfOYK+bSFeWmzY0fD0gjP1g3
         PUJN0b9uElYmwtY4g1tCsplb3UxzGMk/DODbPgO+sSoRj/N6wK/Px1uaWnGb8xOxNaQW
         2OozcPt6zwgDjQbCujZlfSiVQnTrrbwfvOfSmRSrIjScHCn3DgV5D3LyQ/GakpmR/ime
         c/Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324089; x=1797928889;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bwgXjnXI6OW2eWtH3bAEkARjWuvLGyrFx/tq2tHlOhc=;
        b=dyqWUOnu8S3qwJgeERrRRT6VXvm3/gCIkHz3jk9H0IxWpkREvT88oJZFWnFX4TRd/E
         NzDeO3uuXpIHpTogqR/b7pevzDVor3J8FOIQXKZhM9huxAC6YMggI7/Z/iIUPbd6B3Uy
         yVvDZqm9/z1hI9cdE5Q9Cdf6CO4OEmA1KOdRPbOJwxSHHNTJj2jnYYdSTN34s8Nf/Ioo
         ePDmpNqrGVwPlhXcXU4ql/AInNgdIYNftcLl8OYfP11LXaNK8/H0aLax7TxgfgaGjoID
         dHCIy21+ggslrYmAg7+rNfnHDgkWwnIuoc97Eawv1pvzL0kgYOxS2e3AAbcR8nfZ2zTe
         0Nxw==
X-Forwarded-Encrypted: i=1; AL+hErFVJavtSIzpTf9ekUpfZsSFywo7G+tJz8oyHT40s5zMsMMmUCKKe0ZcxMvxXpSTKqfk2SfHyjpebK7C+Dg=@vger.kernel.org
X-Gm-Message-State: AB4q+uECQmLI5L5sFe3+yoWdgjOBbDE8TMhwtGleB30KpoM9lSU2r4xg
	/bh5XhU2ws/uWiMBp0lvPRsb/vB+2IxVJM+XlxFbJMzjs4KMsWl+bqiiJ/CR/+PWrnUzkXWqyc+
	1dLbtc/71anvzkl0Y1Q+9SiYFTfWdkR4UTBDX47JtfFPEOfi1syf8++1Qpw9wKea4h1Y=
X-Gm-Gg: AZFdTZdLCIUNYr1H2Lx7IZ+Tu8Aq5t73MOH03hj6YD3whp2D0Z3tI+urYw7x96x4EiP
	xAtO1BeBbOE355svzus03/KZByv1/D+m/rAmtcJzA4q56LdUUPPGq7Y2t9e8+Z+Tg0fcrxKWvrJ
	MkGHzhlJVNSWFuM5MU3j7RVZ00saXHz0Fqh97hqg5uw3ToFye7iIung2cZ+znWaVbClciFRrbHZ
	NALuR7Ut0n1+SKNmTTqpTqX2+9GRaeICatiKo6TrweaxXLadB7tyJXLr6WdQiLPAl1MWkFOfbQo
	OtTIAPIUsYLOyXBNgZJOzizzj44hZgcj+ZMtO2VLXUVgnEHPPHVLfZKlstC0FYrxAwCgj+VHaD7
	+cya5WrivcLNX90a+TrnO5N15re0Kz0i7+SpV1sSuD6Jcsyfzm1RlBrpjx7Sd4QFtJsMpeXuNLP
	1dRJYMVKisOiEEFhFL6yHibV9K/QIsz0oFilL6L3/IRTEvx8d/10iNM2vXqAlN69Z+
X-Received: by 2002:a17:903:1ac3:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f5041968cemr10201395ad.42.1797324089014;
        Tue, 15 Dec 2026 00:41:29 -0800 (PST)
X-Received: by 2002:a17:903:1ac3:b0:2dd:c100:2521 with SMTP id d9443c01a7336-2f5041968cemr10201195ad.42.1797324088440;
        Tue, 15 Dec 2026 00:41:28 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b3c8sm13356525ad.42.2026.12.15.00.41.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:41:28 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:11:04 +0530
Subject: [PATCH v4 1/3] cpufreq: fix policy max not returning to non-boost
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
Message-Id: <20261215-schedutil-boost-frequency-handling-v4-1-815d46bee40f@oss.qualcomm.com>
References: <20261215-schedutil-boost-frequency-handling-v4-0-815d46bee40f@oss.qualcomm.com>
In-Reply-To: <20261215-schedutil-boost-frequency-handling-v4-0-815d46bee40f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797324078; l=4703;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=dAfrOzAopkz2USbKFPsq1jIcGEY27FHE7oqAgt0vN2I=;
 b=WW9gf+6kWxapZh9UPpqnLIRlEXGfnBSeNloZsQa0X1/1rRtIvP0RdGPgKBUq6Zg88JHcOUiwR
 Ho9TLX/ne0GAP43OGwNL5x1qyZH3lGSBIJ/QdE2BTUxxcH8nruEDPih
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfXyqnj+Mk56mbE
 MRfSGIDf4Gl1YYhfFJoII3RhAAT4FruWDnxzv7UlZrKO0Q2O1NU6BIGWMNQ9r1EHlKvrxNSEKlc
 RD++claDydaejScAJySuRpgUqxxeTBc=
X-Proofpoint-ORIG-GUID: ZLcjCyDuW5t5iRl7VJfPTkM3MfWg_e5C
X-Proofpoint-GUID: ZLcjCyDuW5t5iRl7VJfPTkM3MfWg_e5C
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX6tWM9xirS0KG
 j01RGfxbmHtK1kgolk7pQazx3qQAUqj3CHMyrKV0L95T3bS7nXmuk4BGZCSCSoJ7VO88i9JWS0Y
 67B+LvvSbLeqs9EjHSm4EwSddG8cEGXK6eQQx6xQk3Cqx4Qpz1IEmP1tSD9QMnX5gl/PWbPHbKp
 WRFHvme3KFR0kEB4zNP1tc2m3jYxjPzIuTljBb4+P7Q+JxHvu53JH0xiV8u87mVczkbkfFXom0f
 Qb6MI8rNQMIUJQ82aXDCu8tIvnCcY4S6zMr6degVbyRpEAP3eC+Vb1jUz5rkfBjEGMUFxs28jyC
 Skjbi4RPswZuGJHsYO5/kxnGN5cse+9NzL5wb7B3v05+L/dGCpQsEYi845orSfa70/VZbtUGOs/
 zZlMCB9k9ORqmFPUDXSfWItgTqOstUKAly/wbMe3Izm2LXP5fdfS15osTIe3fc+QU5Y65bQSAHZ
 0wx+dI8dn3cABB/ke4w==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20fd39 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=2yvpktbjYSEXaF6n4vkA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150034

Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
max boost is known") introduced a guard for cpuinfo max updates to only
increase, to preserve driver-set values above the freq table maximum.
Later commit db80ad776cd2 ("cpufreq: Remove driver default policy->min/max
init") dropped the 'policy->max = max_freq' assignment from
cpufreq_frequency_table_cpuinfo, leaving that one-way-guard to be the only
path for cpuinfo max and consequently policy max to be updated, causing
both values to be stuck at boost frequency even when boost is disabled.

Cache the highest non-boost and boost frequencies after each successful
frequency table validation, before QoS initialization for new policies.
Refresh the cached limits when an existing policy is reinitialized.
Use these cached limits to update the boost QoS request when boost is
toggled, allowing the policy maximum to return to the non-boost limit.
Keep the driver-provided cpuinfo.max_freq for tables without boost entries
and retain the boosted limit for tables containing only boost entries.

Fixes: db80ad776cd2 ("cpufreq: Remove driver default policy->min/max init")
Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
---
 drivers/cpufreq/cpufreq.c    | 14 +++++++++++++-
 drivers/cpufreq/freq_table.c | 20 ++++++++++++++++++++
 include/linux/cpufreq.h      |  4 ++++
 3 files changed, 37 insertions(+), 1 deletion(-)

diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 48b2ccaa8c0b..80c3f6b8c3c9 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -581,6 +581,7 @@ static ssize_t show_local_boost(struct cpufreq_policy *policy, char *buf)
 
 static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
 {
+	unsigned int max_freq;
 	int ret;
 
 	lockdep_assert_held_write(&policy->rwsem);
@@ -596,7 +597,16 @@ static int policy_set_boost(struct cpufreq_policy *policy, bool enable)
 		return ret;
 	}
 
-	ret = freq_qos_update_request(&policy->boost_freq_req, policy->cpuinfo.max_freq);
+	max_freq = policy->cpuinfo.max_freq;
+
+	if (policy->cpuinfo.max_boost_freq) {
+		max_freq = max(policy->cpuinfo.max_base_freq,
+			       policy->cpuinfo.max_boost_freq);
+		if (!enable && policy->cpuinfo.max_base_freq)
+			max_freq = policy->cpuinfo.max_base_freq;
+	}
+
+	ret = freq_qos_update_request(&policy->boost_freq_req, max_freq);
 	if (ret < 0) {
 		policy->boost_enabled = !policy->boost_enabled;
 		cpufreq_driver->set_boost(policy, policy->boost_enabled);
@@ -1458,6 +1468,8 @@ static int cpufreq_policy_online(struct cpufreq_policy *policy,
 		if (ret)
 			goto out_offline_policy;
 
+		cpufreq_frequency_table_init_limits(policy);
+
 		if (new_policy) {
 			ret = cpufreq_policy_init_qos(policy);
 			if (ret < 0)
diff --git a/drivers/cpufreq/freq_table.c b/drivers/cpufreq/freq_table.c
index ea994647abc8..dcbe55f62627 100644
--- a/drivers/cpufreq/freq_table.c
+++ b/drivers/cpufreq/freq_table.c
@@ -28,6 +28,26 @@ static bool policy_has_boost_freq(struct cpufreq_policy *policy)
 	return false;
 }
 
+/* Cache table limits independently of the current boost state. */
+void cpufreq_frequency_table_init_limits(struct cpufreq_policy *policy)
+{
+	struct cpufreq_frequency_table *pos;
+	unsigned int max_base_freq = 0, max_boost_freq = 0;
+
+	if (!policy->freq_table)
+		return;
+
+	cpufreq_for_each_valid_entry(pos, policy->freq_table) {
+		if (pos->flags & CPUFREQ_BOOST_FREQ)
+			max_boost_freq = max(max_boost_freq, pos->frequency);
+		else
+			max_base_freq = max(max_base_freq, pos->frequency);
+	}
+
+	policy->cpuinfo.max_base_freq = max_base_freq;
+	policy->cpuinfo.max_boost_freq = max_boost_freq;
+}
+
 int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy)
 {
 	struct cpufreq_frequency_table *pos, *table = policy->freq_table;
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index be1eaa43aeb0..061a5bfeec54 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -45,6 +45,9 @@ enum cpufreq_table_sorting {
 struct cpufreq_cpuinfo {
 	unsigned int		max_freq;
 	unsigned int		min_freq;
+	/* Highest non-boost and boost frequencies in the table, respectively. */
+	unsigned int		max_base_freq;
+	unsigned int		max_boost_freq;
 
 	/* in 10^(-9) s = nanoseconds */
 	unsigned int		transition_latency;
@@ -796,6 +799,7 @@ struct cpufreq_frequency_table {
 
 
 int cpufreq_frequency_table_cpuinfo(struct cpufreq_policy *policy);
+void cpufreq_frequency_table_init_limits(struct cpufreq_policy *policy);
 
 int cpufreq_frequency_table_verify(struct cpufreq_policy_data *policy);
 

-- 
2.43.0

