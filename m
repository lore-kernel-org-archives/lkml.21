Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103031;
	b=5DsTrV/bcSLBkPCvT/uhCouDsj6YVKoj7iVgwQyQyL9IYPqrByECPQ/HHiMYvbdAbytS
	 qgPodk4JMWSKs7GZqBKjJcKdGCTZhmyNxYT8pM8K09AuwqLT3IHOC2RF+iKIX1vEgGgm9
	 ad66g+rtfuMbe25RZrg7lXAyaWpFFarGz9a52jKfOVn+tgk076b/vC+Av/dwTK0+oBgZl
	 CZoZ6evdCQZvUQH3914EL7mq+nfdQWXekjI+2DcArL9T3oQclKCNT6UlJUh2iuZSuAn0/
	 ak31vMplHeoY7nKhKbq8h5sm+bQeiTaZYPbxy+PHnQkK9t6BC9oAKnMlFV2/h5hz48g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103031;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=;
	b=fnREOua7DXaKfXtCgrwbL4egvpKxuxmgqnnHkzErSBNuyLmHOlOP8QoLSDlDPohHyHEY
	 43rcyl8L31q+Uwz1P1oboWobjELM4CNMlaI2O1BzOYfcqYWxsihqf2wc5V9LIY6eNRTZj
	 Wjfybn5AbfynD4RLhFiVN/xodh5UvpHL/zVmYi58fKZq20Q13Ahwg9OuHSVnJ0saqV+h5
	 Y6IiPOIhbmqws7jw/kOpKBHu0qSBvbF/FBhwUgmvsn3LtMJ00Yn0smMCv6RKSVXHE6kH9
	 uVTif6TsjHgy+oz0c3BGc4TdkBmcWFVFxZi0Qfaius596haHuMmN2T5vrmjJF0e9KJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlcjdsiQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tu1rqMxu;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA45F606A320
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:03:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA45F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VlcjdsiQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tu1rqMxu
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93TlM1950887
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:03:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=; b=VlcjdsiQvYZi65am
	YnU3Jge+xfbSSuxvdlWATOaGL0DGX0p6WX7Y00YJgW4WJups01xX6/dm94afnKPc
	KpCkCS1arMSDGpxWdLP0vUn8WQ5ZZIdGbtpJihNPUfCHVp5N354bxj6QMvnQ92fU
	cb0o6sHH7FFmambKYQxtWX+OZDE1qUryzhxDRow4h1164FkpAzw9b088lKK4HS2t
	u8iDzqo00SLI433HueufTj9uK78B3T4RsWJrahLSP7x58X+9ZbKl1375y27QZX/p
	j7GJP5RUGxVaDXwD2eZZNo7HTzlHc0TzLawmYmsGpbGcQSt015XpYRU21vv8qj8R
	Nv6pOg==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpd9ew1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:03:49 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1d1abd4ed63so7234c88.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:03:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798103029; x=1798707829; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=;
        b=Tu1rqMxuRDzQ5JDvVWjd2eEvTs0i/btkiflGJlW/sGeCBNldgHTNfxsp8iGA4EbGvP
         1wXiUORlRg+/CgDvMEJs+xcid/1HOOQrsU/lnTOI5ffKNscJ5heQwG/CfaucEJAMkiOj
         Q8rhW1t5i0eXkXdieqrN6PIVykSxWDv4PvpjrSp4PVed1lJJsHd/GmFwF6SyCCEM4TM0
         5/yQVdT5E04jhsUW8Vr0tNfz1dFqbdKBxCrBj/pXXjDF/w4vFEO0ly/GT8jWFnfxVUQn
         Q5X+PMAOONsWUFUnhoJHCNZjJJkoGeQlHFmxl9gfr7PFv+ExqQ4QIuk8qJ64ScjhRmMP
         Ll+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103029; x=1798707829;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HIt8OyqzV4U28YyZ6H85xnAGxwMrtY3JAnpx5M5aQwc=;
        b=oufnEwCDiu6huL0PFaEHjfoun5HdYG+Y5PkM3kKg4YJfpC1hJu3yRq++PYqhF5aSwz
         2ByY9/iwtNeLy/5S/5y1ZHBFq5lwJHrA1DGZ7wCARF1ew+uIMKSW+uItNmT8sHyg4GM5
         hjW2Rg+lAkhYRdT2LGH+MFuNLgAOLUXm3+nSEFov8fBP55Xn/AMbjNO0BfrWeKdP34u6
         6tTbCGU+v8GY5MauTp08uL28uht2JVv2iB5hqJQogrb2as18w4jfE1FGh5m3s4C6jp6v
         FpWQ2Ko08ETB1UX9TiyPIRRGN+sSAmNCKSwvmdXuHkP5hFjh62b+cyc7/8RYbpmjz/sM
         vYjQ==
X-Forwarded-Encrypted: i=1; AL+hErEb+7eVAMZbeVRUDnvU6Ak+SO+MM+ZqPuami3LoHpB+xgzX9VV6MAkGpxjV6FM4Du/W+y6xcPTyKDJ2Elg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWDn4M7n5ThZChD/HTU1j5H04wzo7s2xMjuEI4yBVMSnprGP+3
	wgLNc1f9AeawHVHMEH1H989Rz89BVjr/ShkHz+yra28hqE+RzwSZG+rmJFgptfPvaTU2Ib3ViCE
	s7cdJOYuBfxbvZFOmKfWj9aXoFbXRJDSbHluwmTMnxDewM5Vk7ZizWqmXPeBqDjT4qFM=
X-Gm-Gg: AZFdTZca6CzLDjG7nA4WgdbzPHWuAIdvYlUl0fK62OMQxGgzrxZRBmicmw7bans6ojI
	KENzN0ShphID6D7QdJ9b0lrDKF8T3EYc4qiiSNKdSJUurj1q1Zu+rs0UncB3xap/0sTvIUs0yf3
	xvAnzdwvFL//FE0dwal1BC1+jVMjU+aURuFiJQGCwNFt0j/aSAjEK8MdIH/PQKfwNA0CiYhFqFa
	Zy8llFiGl1zUKVyfQFJ6Ig7bTv/TQeLChfSXoZ1JZLUHTkdkJHCNwtwRFYHddHeQR4oanVdo50K
	EnANw+UzZFqQXLQcnBoWAYGi9LlRu0XYZEbr/Dvfy8nmaS/q9ZDkvQmIHmgkYFOR9b3uLkOjfM2
	k36Bu6xH0OpoKgxlxLAG3n4s40Og3qYg3c6cfxVrlEO832Bc6fb7W4EID+z9xdLJFqZBGDKOuUo
	Dyq9GJtciu+mjdZhBYafE/WPna5b7XX39iQBxASt7w6VX1rufwBQ21Ytf/syXUt4KSHURf2WFje
	m0=
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr7025191c88.1.1798103029094;
        Thu, 24 Dec 2026 01:03:49 -0800 (PST)
X-Received: by 2002:a05:701a:cc5c:10b0:1b5:8f22:9803 with SMTP id a92af1059eb24-1c9b3734a21mr7025164c88.1.1798103028544;
        Thu, 24 Dec 2026 01:03:48 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm46607037c88.9.2026.12.24.01.03.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:03:48 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 14:33:08 +0530
Subject: [PATCH v6 3/3] cpufreq: Refresh pressure after CPU capacity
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
Message-Id: <20261224-schedutil-boost-frequency-handling-v6-3-25e79e59ffb1@oss.qualcomm.com>
References: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
In-Reply-To: <20261224-schedutil-boost-frequency-handling-v6-0-25e79e59ffb1@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Vincent Guittot <vincent.guittot@linaro.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Pierre Gondois <pierre.gondois@arm.com>,
        Jie Zhan <zhanjie9@hisilicon.com>,
        Sudeep Holla <sudeep.holla@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Lifeng Zheng <zhenglifeng1@huawei.com>
Cc: "Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        Oleg Keri <okerixx@gmail.com>,
        Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>,
        Christian Loehle <christian.loehle@arm.com>,
        Ananthu C V <ananthu.cv@oss.qualcomm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798103002; l=3428;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=0zCz3E2Q1WXoZNNUGjUt5loUyJ9TwKPCZlT4c3Nzo8Q=;
 b=FaExqI1SFM62x0r2CJyIL6t/YRhVl59tdnmrRxR+v9Ml7ddGoK55G82Tsa7SSd7ilUrgsXdRO
 /fykLZmntuGD/ytTQdsbiqnTBCXvrdSwk62gZ3B8NkTBUG1Oof8m+/1
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-ORIG-GUID: NSu0QhOEVrNHNxvV4-XcBpEg2IhAjZ1d
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX2F1YsbNR5W6m
 Zz7Cc85Ieg/XEwxLDFXaP15yZ5il53URBs3UpEEFJAJRjHR9cmqD0nUZ1oIHJ8Dh3TqOZdebLjx
 w1vDGcLZctWQ8uR+kfqjEk9ARYzPShowW2ZAPjvbGh1ZcqWNTNMNg9anMcq2EImJo6sDjRajKsb
 rJH1qqiT31jZMjbh/Dw5DCPE9uivsZ0oMbqb4OpN7EYj71LthafIgbygisZzsVtkwH1JTh49K6Y
 wGyIU+b5dGxUleI3EbTfc438xuCRiOlJnb6gJA90URDyXA9oOP3WxpmQ/tTozqd0OIPU/E9sX5P
 8drrgcwqQStco2ZuNp5+/N2PFk+CFFGcbdrUZnK/FRz2H3oHRNRV3jeqBwWmPQw9RCbkJvwzyKR
 WDszGMzwb6ess4+akoK/OnP27ubn/9PJv3+LrAPBvp5Ftb/ECMIThXge7biaRtbidUIyJIih1bG
 e3oR73De60dWDZ444tg==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2cdff5 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=qFLU298fBmxsBV3Lb-0A:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX6bd8lKIrVwTI
 xqmqGl75YpWi896YH8BVfvbpP6qYmKvLoMQfeP+/MwOkPXTVPDzPSMu07K9X16GqBlWHxP9OP+d
 sphoqjxUJwhCTEmwYq+s0kBHdlGdJa0=
X-Proofpoint-GUID: NSu0QhOEVrNHNxvV4-XcBpEg2IhAjZ1d
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240035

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
index dd5bd1b73c43..d88f00943ebd 100644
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
index 994888e16708..fd565b7b8fef 100644
--- a/drivers/cpufreq/cpufreq.c
+++ b/drivers/cpufreq/cpufreq.c
@@ -2673,6 +2673,30 @@ static void cpufreq_update_pressure(struct cpufreq_policy *policy)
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
index 67629bcab646..62b446daaa3d 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -254,6 +254,7 @@ u64 get_cpu_idle_time(unsigned int cpu, u64 *wall, int io_busy);
 void refresh_frequency_limits(struct cpufreq_policy *policy);
 void cpufreq_update_policy(unsigned int cpu);
 void cpufreq_update_limits(unsigned int cpu);
+void cpufreq_refresh_pressure_all(void);
 bool have_governor_per_policy(void);
 bool cpufreq_supports_freq_invariance(void);
 struct kobject *get_governor_parent_kobj(struct cpufreq_policy *policy);

-- 
2.43.0

