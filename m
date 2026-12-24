Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103019;
	b=QIP16GlEALg9NB0DMF+poP1D0IK1I6ZJoNthtvz9gy+OOhKIh5Nr+3rTRH7R9vQSZF3B
	 sS5ChzsjPTjAwxDHzY3glq0MCylTcD6iPNWJzGsBL6iEjAKIZJrMyd9+SL10Qv0IYKVQC
	 9lWJLWP2SFH9lDIs2l3PzccZqibcNFcjMQTNdvXyZ67X/L2A+4l+dbwzhFbLZB4cyH/8W
	 8EmmiMO7t1hdiq9+V+vxffO9Se3aKq0Z/TN8V/9BXFe+71JzXd6Gj/lR7DtxHpqgF5Wxx
	 p1hsb/HWYudDF74dMGbaBhsUw3BakiwXD1M+sAMAJGRXrC2o3PthFRK5wjMf+D047Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103019;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=a0b3rBl/I23XHSLLGQkHxN+jCa5Yq+FDdM/dDpX108A=;
	b=0RTZFHM3EfZ4bywJxqdljNhiT5EtMaavPeT1VXn22ZAZhsZHA2qzWI+ouPZ3AorAI2i1
	 vavJDbUQvhgfrH2ZEgToMv/f67juww1KxpNzASIrg+GZw0P49qoOoaNFeEvWTZI8SVaOY
	 Q945BIq/kLoP5G0mZvlmbMLEVg0+EvETy/+QXVyL+KXermuujipH4L9p82sRcCzxityR5
	 liXM/ldzhx632tLaVZvFWvxo2A0O2dYwaBzdlT9w689EuWNMfWR0PXi93uBqMT9klaxAq
	 3DipDw3zBdAazcajAlohHtEKiiPlIg3ShU+n/2W7hIZ3U2VjyQZydOhWE3l9DnQ0dQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l4VbR5rc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J5TIzNkP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31162606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31162606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l4VbR5rc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J5TIzNkP
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93VbG4140182
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:03:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	a0b3rBl/I23XHSLLGQkHxN+jCa5Yq+FDdM/dDpX108A=; b=l4VbR5rcWbYKAzzi
	LyoybT8VJrR5ignGoq8DFBWYjvDDWDgfamUhCmJwaYqxSgv3Twi85x/y6YHQ0BsE
	mceojnher+PRBrnj/0iskZ/0FFk3VVO/jCJGApghFbEEqNBDUzj8YJtEpjk2JgU+
	NRsL5w1tKePQQdJ7Q2Q3bf5VNgsKu8zHTI3yq2opRFKD9fENzzQqShYpyly5QonY
	uA7Tg6Ix1RJDnoU8OdfFtkRlsZyK/GuIXI12MhcyzlYUzzlRdA6jRQksA7Dt5/Fa
	huvekhwhsAOswXvLmqoeiQgcWsGGFgGvhDIVHrxfYWvKlSmn4LGjKFqp0R8uxS+6
	9fy9vg==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcem1fv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:03:37 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1383723dfddso3565513c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:03:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798103017; x=1798707817; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a0b3rBl/I23XHSLLGQkHxN+jCa5Yq+FDdM/dDpX108A=;
        b=J5TIzNkPgSi0sFCxojg2YX1W2k6mt0UmObgRo20qWHiCfTVh7mrlC8hltv6pZBrpb1
         DMZC47BEG2gxz6ttNj1HgVbJpq2eJqpoXvyE0fUaDBtZGuLKmmBzryhblznhw3e9CjBy
         Ue7VQ2rzwKLHgUQqDLxf3nPEKQfMlL4V/IDmcl4/YrfSNKsUytku5HRbMXrHPuyBUuCG
         KepRURsaUf2i44yp3XWIfzGF6kMAcv8jWik2KjPFIMYQpfVqy7IPu7BXRqZohSWFaL39
         Ca0O7/eNtqma6RKobIy5pT3WXowcXJ7lRkB0S1ZSFGdF3Lll7xyCCzazL9CRQ8WCTdaW
         soDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103017; x=1798707817;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=a0b3rBl/I23XHSLLGQkHxN+jCa5Yq+FDdM/dDpX108A=;
        b=i7oYBybTRDvdOGkhoUrTLMexhu96qOZ7VPBWmzoozwT8DlvFJe/miReXLq3ycsEALp
         bSyci0C6tkxdi/mKbD0y2MLT1vIatnmPBaxt6nhoFMZnE69Hra8ymE7tCDfTJYpzq4Aq
         2As4ZygNU4xa3K/U7uxNkszEGPxKN2dpfKS9eChpz6v38A4FwBf5YHe/KAGPjPwbqG6G
         zvPGKdojuBnBYouDFJU7lwOqFJnwfWcBzXbphVeJTp3Zkcjed2Rus3YOTcBwjm/ut4mN
         lmBflnHD5H4MYK4NoSQ4TtILwcl4xFdgp4QfL8n0RB5vamqa07WrQwjEFmcGFjxOEQAj
         bouw==
X-Forwarded-Encrypted: i=1; AL+hErFKljssFepbiEy2EcD7oOKF2BBSviuoQQGXBpj0xXtRK2M+lWvDijBtMZpcMDombSi+iw+x7ZdITRe6988=@vger.kernel.org
X-Gm-Message-State: AB4q+uFRX9WZsyJMRnyZ/AOwYg/qnYR+Jls0CazuMQWzKV6YZFqq2NbR
	CJclqErufLnYFmNsYX4hCTOElY1NLHfJzwmDYSMH6PlVL7aqJ+h6pL6RlAUvlLJPORc307QT3Yj
	lZjV8Ero2jS9QPQGPrnOfONTnsXZWjyie1upwv6/Cy10UAbLUXdY/yMmX0H+83CiMjBo=
X-Gm-Gg: AZFdTZd4NvfqwkKT9r5hRGDFiqOU+Jyw/s+WNcJIyZrCP5noAoigURU+357A7CR7MUr
	tqNEYMlRCevnxR2AChDq818cqPgYkLq+EBIIrFQW10W34atf79AKTCmXErFgEq8kghhTlaeP+Gk
	50NXSezqh0dufdVotpaAsJ092BA/fybuc/RokDZZzfzO6iPWkAXmQTBsaij//Ql9D/35sA5394o
	xsLiPOJs+/vU0i3PaDBmQbRbrPd5si9LdZ4LT/s0f7GdBBX3+VQCKBcv4QT3V2uGsQJwBdkevYv
	5PKk1CyXaCte+VA3txLbys7m9AvCobWHWC5Z4QFMGL8NDI4tjG3F8QrxTX9NHjNdwgm73OvZzd8
	jYeJWuy+X+0GVjzVjmof9FJCKggvITIKKeRLacSofu2gOaCanWsMu0iX5ilFdxG44pHvJWSqmzY
	4bazkktnInXSN6CVFhBi4zHBzfcZasE4ZmZRU+6Dd+fEdtycOOlKRvtFMVmbCSfU8Rzmj5+7OXK
	Pw=
X-Received: by 2002:a05:701b:4651:20b0:1c5:ee0e:cf12 with SMTP id a92af1059eb24-1c9b78e390emr7423196c88.24.1798103016610;
        Thu, 24 Dec 2026 01:03:36 -0800 (PST)
X-Received: by 2002:a05:701b:4651:20b0:1c5:ee0e:cf12 with SMTP id a92af1059eb24-1c9b78e390emr7423163c88.24.1798103016078;
        Thu, 24 Dec 2026 01:03:36 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm46607037c88.9.2026.12.24.01.03.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:03:35 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 14:33:06 +0530
Subject: [PATCH v6 1/3] cpufreq: fix policy max not returning to non-boost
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
Message-Id: <20261224-schedutil-boost-frequency-handling-v6-1-25e79e59ffb1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798103002; l=3716;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=pgIfDAh847/NjkeCDDU2jrmbWIljEyaLUoks0yLOf1E=;
 b=0jFIZaDstDNl4bTo77R1Qaq4FE0RBJC6uBljuVJUHo7WaGjqiwP/+BnUf16uFUsoaCGmt8w0z
 D1NHfeeq2u7BG/mZNXuC2sm8br5gO0pvFZOX2kEMuGfiUIaS9/MIC0f
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2cdfe9 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=jhG9L4ENJhnfRFZklKMA:9 a=QEXdDO2ut3YA:10
 a=vBUdepa8ALXHeOFLBtFW:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: A3MkwZikdRyUiD-DzepHw2FAyDY07VTo
X-Proofpoint-GUID: A3MkwZikdRyUiD-DzepHw2FAyDY07VTo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX5BddAF8kDgW8
 ziIXMxvwUk9uO25VSrvzrUNXXFtDXL16DZxb9thNfHxQZ45FZ8vcHkj3x1RYuaDY5S0iR2PPprp
 2fOJIcWVIg/EfeYcKd3B34TNYF860fw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX3EKBAF4N7MWG
 OT8I7V4V25oIdcX78XRlX03C/EG5ehUSO/g7S26dx8r7MpCihFexzjjBPFQTtwcFHzkdRP0Wbta
 cHjTosUhkfPTU63Ec9wvVat90OL91V8H4cd8Rp5uLhonWGN8TkitWxnpEfEayhVGkxWYzFRLkdp
 7v8CDpcJ+lTQ3hdLoF9S69kExH07b4nTRk/GTbdYFA3YesdM1zl3Uar/y+z69oojNjR8uyl3eqp
 f5NSm7G+S7pe/PF3XAZ4MXjWQ/1g/IPHiguI0Tqq1P4eRHC/L36Y+Fv19bG2lgS2oZ5hbm4L6t3
 7EYcpusgvUyHyiFfVph4v7OANzPt2SCQP5lM9SRgJEzbUASvUsqykQokN4dQX9QjnhGJpxzq+DP
 Yv42v716SJaIfCp0Hb3rPHf49fLyS//nMO9foHbjF9i0v4Vdf8INRdwW0Ppoo5bOmkmGqSwdxf8
 g5/xnohYqV2MuhBsPXA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240035

Commit 538b0188da46 ("cpufreq: ACPI: Set cpuinfo.max_freq directly if
max boost is known") made the frequency table scan only raise
cpuinfo.max_freq to preserve driver-provided max above the table
maximum. Commit 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")
then switched software boost toggles to use cpuinfo.max_freq instead
of policy->max for the QoS limit. As a result, disabling boost after
enabling it leaves the QoS limit at the boost frequency.

The table scan still lowered policy->max directly, so an immediate
read of scaling_max_freq could show the non-boost maximum. A
subsequent policy update could overwrite that value because the boost
QoS request still allowed the boost frequency. Commit db80ad776cd2
("cpufreq: Remove driver default policy->min/max init") removed that
direct assignment, making the stale limit visible immediately.

Add a forced update argument to cpufreq_frequency_table_cpuinfo()
and use it when toggling software boost so cpuinfo.max_freq and the
boost QoS limit can fall to the highest non-boost table frequency.
Keep the existing guard during table validation to preserve
driver-provided maximum frequencies.

Suggested-by: Viresh Kumar <viresh.kumar@linaro.org>
Fixes: 6e39ba4e5a82 ("cpufreq: Add boost_freq_req QoS request")
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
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

