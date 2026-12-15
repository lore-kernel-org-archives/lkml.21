Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324101;
	b=Ivv8tsM5gQTOVyCRTtz7MjIN5xwNwzsD/d9+CsdUc2aJ1A600KAKQXzOwTtkuiSH8vM6
	 1LExmmOPZBWLme4l0PInln+tWyEHw31kKAtVICN6xNPnoGEd/mTIjrP75fEnbWNM9cOyO
	 JoXd/+ID034ScM4MTIOchE+qlqit3aemIsh1zDBvRInbrC6sHF6XsmJuXigNsu3UJPWLk
	 74CVzFGUJhhUZ6kn5Mgzy4V4J+7m97Y41wNN1J+3R2/c4Wv8xdqSg4m6OSM/RivtwQd+t
	 /BaWjY8X3p8KTO9/GkQLmMCPpZPbhwAOdyzry5vVRMa0f4dulRtxpudo1pPco2bdbsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324101;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=xIoRg5t/6xSEjBb31kJ2wQ32hj38g8CgVZ9UV7+pj/A=;
	b=vRUJF58kCOKok8jJxiBOkVVajFySLRAapXluV34YAdPHNv9d57XxXp6xgDGYyB2I3aiq
	 /RhOVN26oT9nnhYuHpo11v+llq4EMdvnfrV43TeBe/xsNL+2CZHNNVAaxC9NDCbNqFmRQ
	 t2cMqz+PmKvO7T1btl4fBd00ewkUHVax/CGJjROyfXPiZfkBO4lMDiLT617djwXDDur7j
	 Z+qDqpi+TWro/f4lXuQEdTrkX1eIp/x5kkNv4QH7RmBEyil2ekW1nje7psmaeLPWB1xyq
	 rwDxV0IbD8oSW8j+6qKvE1dDwcponDVAD8ujj+EnAdy+5HX2Pt0KX54BJQ8tGr5lrLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AiPYBLPb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EirgysU0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCFD606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BCFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AiPYBLPb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EirgysU0
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GcL33215926
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:41:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xIoRg5t/6xSEjBb31kJ2wQ32hj38g8CgVZ9UV7+pj/A=; b=AiPYBLPbVG13yoa5
	rJFJUKCqA8XhM3NbpBVBE/ov4CM1qMI/EERnjdi5nyr9k6/M+4KVZ55ROtO8t5cE
	mQk26OGsTeVxoHNMef42QdB092eljjWjrrfMElVQG+05ScCoss1dDX7YClttKs8L
	YRYXS3Uo/rQ1e+9R0e1EkUjsWwPdyEGQNx2UV68yaotIFhwVXk+JLpSftapeXTu1
	2ZsT6SqtDXXsJq+g5k9288hNf/+6A3oJ+FkuTBXLYtBq7+htjx7KUHM+rM8DOeHO
	egNWDgs5fnMplDfk1YeoJ9JPcUD+kciNChr+N56MhHBxumb4T8nLDmm8uitIj06z
	4xpTIQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gt7y7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:41:40 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2edd25534afso7091515ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:41:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324100; x=1797928900; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xIoRg5t/6xSEjBb31kJ2wQ32hj38g8CgVZ9UV7+pj/A=;
        b=EirgysU0EJ3haiumNz1eQgEs+iCNcAEfqGYnlbSOq5RW8f3CQE3iSbro79YChbkCYF
         hY6xsSk8BsgxyDK/Ja6pu6NtnbkNX/4MrGS+ctpoIx18VIipdGju2O/LCbLuc6VkZNf4
         ZWE7a74wBPpB5H7ZG7pexJfVIjvBgM3AoMqZGgk3ujHsgb2LpuMEhewM4p5opYDFk8nQ
         NWW+TKHAx3dbhUHgIX+L7EbOkHTl5ml1rrcXudtfm9yXxHs66Gwx2r6s5m9+s3kZMWQO
         HI4CE/XESaKzhq/gVD4BEiZoTeSD/jS5EBtnDQXupjNheo9q5GP8ZOLMTNErKwLWXgDG
         fINQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324100; x=1797928900;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xIoRg5t/6xSEjBb31kJ2wQ32hj38g8CgVZ9UV7+pj/A=;
        b=JtTszgZVhtVW4ze1AHvNrG4QREX5MzskDgxPXi0l4nl70uDNmwvl4gr6/HkryU8tOb
         uA4ZDexQ1e+LV1ivzY28BGWUmrcTKa8yFzYZSttB8CueK8TGPgHKf2kX+Hs18LWw15j7
         aTJFvzdJi0DMlWyOgje7BeKTO++h1YAoZvRWyDX3LrrIcp614J7urEfmkqcD8SbZZPRd
         x1p6vbvpt256r7qoCFAZJCvXYPAx9Pb6Qlg6wv0oYd9xT40f+kPQCIlWRLfB72Q4Njdk
         usE7K4zht4yKLNRMorDw9/a1UJaNXrgfQUimQIhNeVUSZ2RBkppoMkITdchh+z7ZJkJb
         IUKg==
X-Forwarded-Encrypted: i=1; AL+hErGCI0NAy5MddM8W87kie49LMIBdwLl2qeLPzOtoAcV3jEtAIfmACgRhMQ+o8ln++wXnqWSzlB4a5WFVRkE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEONZnr7++sUrhmwHSmHF6/vjInfqk4HcGRK4AdZtRuzNYOzCw2
	EyEcZjYU0usdJKq87Q0Exlq85KI7mfhRVxa2Rdz9OPJ1aA7CoQ7nXH86jzqTJb2h61FPLkLIhTg
	46xwB0K7tmes7pCpl8Sb44Ws0yzybgt1yrrooek2y9h5rT/20M3RXKICJE0z38GWojig=
X-Gm-Gg: AZFdTZdKbHaFfeMaGFSUSwCQw6fkgMdPjNUsNxOqAS2K+bqbTFhFR/K+U8SG0U6oA4E
	PmNoDieeXFRS72yCca+6ndAE8dI5h+bcKhnJeSpCBdsv+QGEankVKUpuUYRKK0c7NTR4Y83C7LY
	mkQ6bH44et8zPCXHIGz/ST56C0oavkepo96fWNYqVoU6YKDSWEBC4HJ9Df818WwXKe19tKctLJK
	lJpbzAcyxGTE7P1hJQKYeEdJQr7lX+qldy6GbV7hQfHRuec1owP7CfcvA+ewMz2kLOC1TnVMJAu
	rn39IfEm4i6WxX3zsCimk1S8ma9+O244TlH76m08xTC5ND7BaoFb/mFHmtLvNWfci4CXtGbHGaF
	YoyfUu8uDPbC3sTf7oVKFuVftum8Z7Sf9+IA8SupvOnIvRQHNbp4M99kIxt60Z1XeL3Efvo0Zbj
	YKH0+SpO2JsrpBsZs+tMlEvGMnwvRZJXLlmpp31mGsEnxd6rByAJM4g23M9bpytZyg
X-Received: by 2002:a17:902:f54a:b0:2f0:2361:6da1 with SMTP id d9443c01a7336-2f50416dda7mr15350425ad.0.1797324099905;
        Tue, 15 Dec 2026 00:41:39 -0800 (PST)
X-Received: by 2002:a17:902:f54a:b0:2f0:2361:6da1 with SMTP id d9443c01a7336-2f50416dda7mr15350215ad.0.1797324099251;
        Tue, 15 Dec 2026 00:41:39 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b3c8sm13356525ad.42.2026.12.15.00.41.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:41:38 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:11:06 +0530
Subject: [PATCH v4 3/3] cpufreq: Refresh pressure after CPU capacity
 normalization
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
Message-Id: <20261215-schedutil-boost-frequency-handling-v4-3-815d46bee40f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797324078; l=3428;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=0BYND7uGPcvkOCfELQkBLrelGXhkrsmGXgTohIGZYXs=;
 b=4iwF7rnxMOU4QC0E8TGMQmxJ1p0LA9lBl3Og6q/kdSzGOZtApgVdefYnr7g0I7JSMmGfHNXsJ
 i35I/NF8q1LAGcgOvZjxzywkn5GDmv5g9+9z7NXQHx/sLFV2H7wPcQ3
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfXxi/Bv5ixfkQe
 8xMmx5XTCytl2AYl0b4pTeCZAfZ3cPuErPyt4cMobXBjGCHa+H51EZvUseZ0lavFYzmAchHPrTk
 0ljrFf5ldypiwUANvqDqsj7vcvhmOzw=
X-Proofpoint-ORIG-GUID: kEn3ECHUDvJcN-Rk6pG4z-9Aybq_uhEq
X-Proofpoint-GUID: kEn3ECHUDvJcN-Rk6pG4z-9Aybq_uhEq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX7k3gCewQt57S
 tlDoYiKl6DiIV7HHuXSrO+P5n5/3OUkdvJPRlNnoTe/V1OIY6REangna5jasVZIA3p2sF7NIvqI
 rLU7DVJCCy7DEBUTocC1G7/4+5dCWeaBuOnZqeSIE7x8EhdI0Ds5EjiAVT0MRSB2SUO2I+XE7i4
 m2eU7+yjI15bKmmSK+UBsi+f71QRt9MIAJgl4ZTnXbmw03+X458cwn32jAxztnwvweRBL9uLEiB
 YCi548wRxqFT+eSpzE7OvQGUiHuhCvV5O79WcazV3IUIItFZZ/8EOEXC9TFjV6ZU+Ewa0PUKOUE
 Hmu6VsDvEKdfXtrDepzQw3QFmj1YC6o1U/mB91dCD66cnPlZ3trxtpi/kDjiqmMtjdCkKZ7r2mf
 ksDVZ8CIfVcDqQyY5ya20clHmvrXdV4OtBEM+lCvMUYNdvwtII8AE7lNx4hKGxpGGB7ZHWpOm+B
 WmYTa+UAI3Hf6dHLTkw==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20fd44 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=qFLU298fBmxsBV3Lb-0A:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150034

On DT systems, CPU capacities are normalized again once all cpufreq
policies have supplied their frequency references. Policies initialized
before this final normalization have already computed their cpufreq
pressure using the previous CPU capacities. Normalizing the capacities
does not refresh that pressure, so the scheduler can continue to see a
capacity reduction calculated with stale values until policy limits are
updated.

This matters when a policy's maximum frequency is below its frequency
reference, for example when the reference includes boost frequencies but
boost is disabled. The resulting nonzero pressure depends on the CPU
capacity and must be recomputed after normalization.

Update cpufreq pressure for all active CPUs after CPU capacity
normalization so that it reflects the final normalized capacities.

Suggested-by: Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>
Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
---
 drivers/base/arch_topology.c |  7 +++++++
 drivers/cpufreq/cpufreq.c    | 24 ++++++++++++++++++++++++
 include/linux/cpufreq.h      |  1 +
 3 files changed, 32 insertions(+)

diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
index f3f455b656b3..71bcb188805c 100644
--- a/drivers/base/arch_topology.c
+++ b/drivers/base/arch_topology.c
@@ -456,6 +456,13 @@ static void parsing_done_workfn(struct work_struct *work)
 	cpufreq_unregister_notifier(&init_cpu_capacity_notifier,
 					 CPUFREQ_POLICY_NOTIFIER);
 	free_cpumask_var(cpus_to_visit);
+
+	/*
+	 * The cpufreq pressure of all policies but the last one has been
+	 * computed before topology_normalize_cpu_scale(), so update it now
+	 * that cpu_scale is final.
+	 */
+	cpufreq_refresh_pressure_all();
 }
 
 #else
diff --git a/drivers/cpufreq/cpufreq.c b/drivers/cpufreq/cpufreq.c
index 80c3f6b8c3c9..0fd94b0ec79c 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2685,6 +2685,30 @@ static void cpufreq_update_pressure(struct cpufreq_policy *policy)
 		WRITE_ONCE(per_cpu(cpufreq_pressure, cpu), pressure);
 }
 
+/**
+ * cpufreq_refresh_pressure_all() - Recompute cpufreq pressure for all active policies.
+ *
+ * To be called when arch_scale_cpu_capacity() has changed while the limits of
+ * the policies have not.
+ */
+void cpufreq_refresh_pressure_all(void)
+{
+	unsigned int cpu;
+
+	for_each_possible_cpu(cpu) {
+		struct cpufreq_policy *policy __free(put_cpufreq_policy) =
+			cpufreq_cpu_get(cpu);
+
+		if (!policy)
+			continue;
+
+		guard(cpufreq_policy_write)(policy);
+
+		if (!policy_is_inactive(policy))
+			cpufreq_update_pressure(policy);
+	}
+}
+
 /**
  * cpufreq_set_policy - Modify cpufreq policy parameters.
  * @policy: Policy object to modify.
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index 061a5bfeec54..0a115a20a4bb 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -257,6 +257,7 @@ u64 get_cpu_idle_time(unsigned int cpu, u64 *wall, int io_busy);
 void refresh_frequency_limits(struct cpufreq_policy *policy);
 void cpufreq_update_policy(unsigned int cpu);
 void cpufreq_update_limits(unsigned int cpu);
+void cpufreq_refresh_pressure_all(void);
 bool have_governor_per_policy(void);
 bool cpufreq_supports_freq_invariance(void);
 struct kobject *get_governor_parent_kobj(struct cpufreq_policy *policy);

-- 
2.43.0

