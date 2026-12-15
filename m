Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324097;
	b=PfiGvxkGAyEzlsLtBr4WAeElr6tnkqhRQJPOywkHDKQuMIyOvievNe/hoIpXO4oS06nS
	 ImOlUkXZczT9msyeDNV85WlaCKTFqgsG8t7HWEam4DbAKqGB1rBJy3/8+Ccaj2VWGxF1G
	 W/yD+kFHbbOQnQNlpUGFDJL6FoREouwZmLPynwWLbaExP7D+Midew/cV8qORZrqfvQ8jE
	 kRgXHkDkNgy3LftAEqupj1oAP0MwsyjDKnWOQt4Z+08M5EdV3kWME+LIxNQP8VpvrykRS
	 yV+hljCw27RXuYL6jykx+ZTXc7RciN6IufQXah3izAB0sX0tcAEdAe9fbcm7ebaPkJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324097;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dtaUiXFvh0SeeSCgJf5ZYbebVS/hwsDcUaRG+TlY0Uw=;
	b=wwndNhfk6NnKSWR5S1dP3u0v8W0Cb1jB+04ThfVHfUZWL8e6upHa5h42rtrE/Ibvt55D
	 DI2bKInMhO1TV2DQKD0efm8ehQzQcguBJnZ3lVxznbsZ/DqrQf54SMDF9CKPV1x1RhS2m
	 uZdUa8Am4rxJOw4A6/7Y875LvZLi8aVc4g8kIfOYK4hodvAUTwl9pFOHE9newfPG3eEAq
	 Y+VzyDVU7hq0gPkwFF7kKHR4cIcHmBGxg6myCViogA/seK9ri0mbi0zL1ZYZ9feabPoJa
	 oTmUa3wTd97xTc9egYiESJnE+J6TX/sEh9S/CK7848UAHBlXLZdTX/KjtSpFDGDAHNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gw9ahohO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FIbt7eKm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A724F606A331
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:41:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A724F606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gw9ahohO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FIbt7eKm
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U2T92433795
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:41:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dtaUiXFvh0SeeSCgJf5ZYbebVS/hwsDcUaRG+TlY0Uw=; b=Gw9ahohOhBtQD+AH
	pKNzJL1HvUQ+6cKLNC6XFBM4qYr00lEp2oLYH6HD9xh2vsDTYuuQnRbL599NCUyd
	aAm4CEKyFACoJVvrXTYkXWhN/Pj3hZOXiHN9Pl2OpRuBTRQMF/fdUWNvv5YwUjfm
	70UCzTS+X6/SmZ9SQ0oUfNyQaYdvLg4Bmm/IlV3nmxQGaiD2MCDfTRohFGKEA0h/
	J2+tndmnlWimJAPUY00D42/7vNpjinv9La0BfYIm349LfFGphD7MyGG9nqLL/6sI
	bbo9wN6vnJq0DtPfnNFY2hG8fBM/5fuNWqQV3v/NKFodVI4bWfINJKpa/eU0mBA0
	xT0mEg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e09f0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:41:35 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f04053e460so5634335ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:41:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324095; x=1797928895; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dtaUiXFvh0SeeSCgJf5ZYbebVS/hwsDcUaRG+TlY0Uw=;
        b=FIbt7eKmmTgXWz5dwO6CsAmQMsTpebVBtkp+QBejRQSh1MnfY6IC5c7+sWNn8ZBrcJ
         uJtDh6i5MUAkm3aQbAxov44ZbTCqds123aKDLP5b5XjjOiLUF7GQGQSVdIe2y20S/0Bj
         cTREDaHL7ZUHVFFSix625TdXgu1wf4z+jqRxWRbtM7fkdyax/lcDQcivs08JTPisjlYy
         RRx90vfwje0SZz8WsNM/85NIQBCTYg0RGr9L/VyjAsD5hLeQmeEf+fajDW3gUbxknsH/
         cWX1wH2AaRzOfeP9GWwxnq6aIlTw/EEi37F0Y9mcJlJQBBmDsjbr3kTGozzOPeFA/z6v
         7QZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324095; x=1797928895;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dtaUiXFvh0SeeSCgJf5ZYbebVS/hwsDcUaRG+TlY0Uw=;
        b=kDlgKb6/DNskGfieNdsitdMQeY7AHxlCP1MJXSd8u1KZj3azKFB3nDGSepwuXSwyy+
         efA3rZZDlNp68fQgF4gBTXgZFk17YS8Zhoi0A2QnmP5FQgpqzUzg2Ze0e+UNGzCYjfxa
         0I+Nu7or5mGyuHR9kbf6ApfVvUx94h1m3wEdPISlVPAM6ooF1uj9sUqWc6qHnjBe6kiB
         MJqchMNd74j3V8lwtS8b89AArWidWYA0+adwMawKR5PlVNqJY7wYAqIR1egFfsOZkrUO
         sThIXcPCzREuxEFuvfZhBrD5hWPGmhPktYIBXxexBLcE0XexLZ/EdwDj0ELkoU9JpcoJ
         mSfw==
X-Forwarded-Encrypted: i=1; AL+hErESapL1NP0vx4YRl1MV/g3nPD9Y8pKTzBeKVi3MJ04/6JXG+63ohFliE3I1LbN/cGVVE2WhHR1kTsVxy7A=@vger.kernel.org
X-Gm-Message-State: AB4q+uFZ+3Q/z6550QJ0WPqRavUwPWFISs+dNcH55UE+GIP9OGzWjLto
	+386QbNnCMzqY5nFOvahS/2YWYGao5u6Z8JRM69izVO3cc8tm1Es95v5uZqqt23Mhu/49ULBUEa
	Zs5v7l10pcqCt3F9ZqiAlZOpSiaW3X9Y6tpouQZEBAB98+uJQfZG82TUtWPBeBOiGy04=
X-Gm-Gg: AZFdTZcCWzLS7q3Br76fwcbz/3ZEHLs3dfknyCj+bNyTBc9yzLZFDXTesxmiJQ6EoMC
	hu9JCHxcSyV9WbMCtmvVZnYnF6YhDdQh7I3/JJgurQBXvLOvhznnSVzr2zJL9KRZAl5ZiXmvDG2
	x0QXUfV90VeTpY/LgxSlsGr5fgQUcmOroPdAyQoqtKR8YeyW4N3nuL7N2w3WhwuQrx09Y46y2Yn
	1Y7SfH0XbO5agCWSbcbp6e3/F3hSqLq52en10JX5pFVLkqverwC+n9+4gjA1zu83rkLoADhx+14
	WIXNdqRqaw82zmtqGO0FB3avr/VswZ8P0y9xdo8hnheboFgSuAU14MUC0P/7HZ7LP9yFmcSZ01e
	ISIYWG9hZEnErE/+iccbEwJirgq1zLjrFg7IEX21Bddwy2Mdi5awHgbzRI6jBGk2RJAUXIUW16o
	Qct6zCh+4iD+/cJBTA+WTBQu+F0wwyarV9AAu55ekrFkGV/PlAXXTC4r4E36xXbKyF
X-Received: by 2002:a17:903:2443:b0:2e9:9263:a6b with SMTP id d9443c01a7336-2f4a93dfd5bmr74788155ad.40.1797324094632;
        Tue, 15 Dec 2026 00:41:34 -0800 (PST)
X-Received: by 2002:a17:903:2443:b0:2e9:9263:a6b with SMTP id d9443c01a7336-2f4a93dfd5bmr74787895ad.40.1797324094042;
        Tue, 15 Dec 2026 00:41:34 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9b3c8sm13356525ad.42.2026.12.15.00.41.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:41:33 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:11:05 +0530
Subject: [PATCH v4 2/3] arch_topology: seed capacity_freq_ref with highest
 available frequency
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
Message-Id: <20261215-schedutil-boost-frequency-handling-v4-2-815d46bee40f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797324078; l=1487;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=feVDezC3LqAHGcy9z92MUsWZLy9FIFWn9MLyTYvp1Jg=;
 b=Gz33laPFXSDBSLN6LkgK86541+Y/fxI+LIwOEd+MfW9EtGR7wg2Y75qvO/850S8YA9fbcotyH
 Lc13B5+B91AC7TP2B1fFpFguVmP5rotinOtIsoKS30hBiic4ciiR+pF
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX6BdLW7rV6i7b
 do3jmXfQSZEyJid4HQydqm0kcB4OHuujquzP6+EhlYpKIggycvsIbv+rpcnPBMlYkUrKXn7SYuO
 /YxPvIX6wmuxyfzWvJJqBU+v2sAZrpY=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b20fd3f cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=eDbQmpGUsTtsbVbJnUAA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: 1zF0nkGMgS_jUAbTPHyc7KjrqSp_3lz5
X-Proofpoint-GUID: 1zF0nkGMgS_jUAbTPHyc7KjrqSp_3lz5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX4TkXl33TNfPC
 2qfxvwEjD6v7FpqxNIOnIzoPNS6afHU5QqZ+zyaJ1GeEmn8a3lPkIqoNCXuEjgAy/tPOaLw/qrI
 XApoEwgSqfJ0jRSZ2c2re6aygzf/1Sx9p3gyBvr1Z5m6JZ1ciOfNgBMWc7g40lo5dbal6ocIOX4
 FNQSS5di9vN6/C4Y4eygtYFMGNzzpQDw5Z4I668ajzXm+S+KpSRfuWDO7ECuZXAnRfaHJyZ1aHm
 q7AjcNgYFEj/l5Xd4FXjyTefKpQkgr+PqJgFzXK8lvTymft1RtiuwCna/n4KXOetg48rQzUKaUl
 VCsk+waI9DSx1r/SGqsQjZyEdb8pfG54Tubj1fMo+PGLhSenE1awM5qCXqGSjBM18SDKinVGqhF
 NEsd7kKfaL+Wg70EZh04CR/9QoVG6RIAtkXk8J83tu/7+heCGMTQJcLn1XQBBC8Wy1k1QAGRZNt
 3WJv6zh6xtYjdtcWwZQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150034

capacity_freq_ref, the per-CPU frequency-invariance reference used by
schedutil, is seeded from policy->cpuinfo.max_freq at policy creation.
If boost isn't enabled yet at boot, max_freq reflects only the
non-boost ceiling, so capacity_freq_ref never learns about boost
frequencies for the policy's lifetime. Enabling boost later raises
policy->max, but capacity_freq_ref stays stale, leaving schedutil
unable to scale utilization or target a frequency above the non-boost
maximum.

Seed capacity_freq_ref with the highest available frequency regardless
of whether boost is enabled. Runtime enforcement, still handled by
policy->max, is unaffected.

Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
---
 drivers/base/arch_topology.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
index e51fc9f5e976..f3f455b656b3 100644
--- a/drivers/base/arch_topology.c
+++ b/drivers/base/arch_topology.c
@@ -402,7 +402,8 @@ init_cpu_capacity_callback(struct notifier_block *nb,
 	cpumask_andnot(cpus_to_visit, cpus_to_visit, policy->related_cpus);
 
 	for_each_cpu(cpu, policy->related_cpus) {
-		per_cpu(capacity_freq_ref, cpu) = policy->cpuinfo.max_freq;
+		per_cpu(capacity_freq_ref, cpu) = max(policy->cpuinfo.max_freq,
+						      policy->cpuinfo.max_boost_freq);
 		freq_inv_set_max_ratio(cpu,
 				       per_cpu(capacity_freq_ref, cpu) * HZ_PER_KHZ);
 	}

-- 
2.43.0

