Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798103025;
	b=K0k4/STUzw7KQzU2SEgThkA8bFWeDwezmmWqO4+T0JEb0MQQjdHhfm/MhCMd2p5Cpbzl
	 stC4BQvNo0jsNqFR6XkNZ147p1oIT04GKfUvXJy8fLYocFGKe4EIlt+W1tc6RDMVNQ0e6
	 gF74lv26saOG/pKZmA4uYIOnY7gBmuRfw5jACZuKEugFfNa+bTE7VXD5MhiI9N203jsVw
	 l1wxn0wej2ryQaXb9gX5UwFy9Q/HsllvxDcM5B4h7g5Z1Pb8obMd/PNAOZPfF/hLEL5s4
	 F+tk7+i33EYAgjLITqTogY52XOhhhPT4fkHfIyH44/9u/6XgePdCjljVCQYFvzY8Hqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798103025;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=;
	b=kCzjTUKXJnfYNkFcHIjlt5VkY0YSgtRICuDfrSt0+KpeaAXK+a4ZILG+BLtm4rxluKO5
	 Qg483YTp7on2JtQv/wDvVP9cf8uP/Yo0Uzy5omBlW0F79O5JSj3ULsOakiIYwToPteFAA
	 044NfVY1JyTO0+RmQfxzgLtkcQUy7B5FSlEt2oruvFe1VeCTz36SAcVARWfobdgT+cdZw
	 FW6VOIb5x2X2pVuPPJQ9PA0P5XRLN/EfGF/3j/4abiNiwf8Ase/yNyZSurEyoZRISlYBy
	 Ul2JVXosMPlsTKmbYcvIayf10nO/h5TlqQbPOhOk6N2KGE7/DqE6nmf0L6zfaC+oZkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ThleU9xH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SYwzXUBJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2863606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:03:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2863606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ThleU9xH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SYwzXUBJ
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93Vbw1222848
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:03:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=; b=ThleU9xHHbBKeCVf
	qM7s9MR5gPC3s9mttNLJEFJaK5lRoyScywv9lFp6LTGfN7dPKKicbmcjdWzVQ7Bv
	ABGJlivxAy8mNgbUUACE7UE8EAfm3lS3n6M2QZYJcU7q+vmD7mzYnr/HtLSvWeT8
	U9EmX6XiJtKRgVBAJl75ActWhh8SyIltyCNZ5qPND1S4XjwDKnm7e/uiF28hc7Lv
	2/PfbwSjS2EytQLCdZve/kGSUxrLvNLBSi1HDgjQ+XW55mi2JTTiF0WAVwL0dv+K
	mtMezgQ4z1X3aQN2NzYs2UZ+u0GonFB6RBx3V8xTglEjIZWqBXezG0bRzHPDKkQx
	yGzkAA==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrfxnk055-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:03:43 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1d1abd4ed9aso21404c88.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:03:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798103023; x=1798707823; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=;
        b=SYwzXUBJIbSNX2ynRPRp7tOcrmccozY+JdDETsGmsAzd8ldhA7f1XEo/YmAhG5mNCJ
         3nxoxtGzgjhg40wJt8b3tcgzthSWv8RQLTLORNfCAEcMv57MBmaXGQPNF9z0HFSaldVz
         TpDiAcPhKINtZBk4T3Z2u0fFXzFxt0UND0VLTcfpcHYGHBFWqe5uUEFsyuhTYN0eSGrc
         fgaz/QIlaSBWmZFH6uOZXmYHk7pYbg6OP8BdMhaEsXe1ffQ4KUDQ2K4X8fpCcrY0J7zm
         2/rAj40cObfF4yL5MNrh0QR6Krx52OquAFxfMOZMavTKM790tTvboMxn+FV2bvkks8w6
         IWXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103023; x=1798707823;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7WKCCmDvgbzi2Viqyt89Wkq1ocqdZCFsc+sCLFi1X6U=;
        b=rRLqFGA+F5SyEYulLnPoR+ljjSvDGVAqk5n2LWuPvFXBs8ImFLSQudEEC6XqgAzh0o
         GsZ/0uBbtch4QcMiPbx6/CVH6hRXcNeI85n8wbTeECf8Z/uWRwfxZOBJ59xlAJBM0Amk
         Vznee48TsigX4QpW7fWxpuiNSXPCIGVTxTfYLHs2LWvP7CWO7Q/IQ3NYgmW3TRtx5gNW
         Yv/GaaYoazKN5Wp7J3XuU6iVLshN0eXr2ordvv9qDOmzwaZBGYT6HWJx7RuLOv6RGjP6
         9bOdc95/6MSg39vExMxGG4oDGCS9twl5spIxBdzkmTtkcZihGQEdAmjF63GvmYSQnkh6
         uRRQ==
X-Forwarded-Encrypted: i=1; AL+hErEK0UM2xSe7S/B9eiFF64FEEL7lGFVKUAddZT1h6WvMupjiW4yT/Dm2eWaahriK5NgLTJIQDQjiUxTPBoI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnGoDC+tUyX9nmpgss8SmcA054im+1Xhy9CoXXQfqLY1qiXUlH
	Dtj0HKfWo5EJhwNRjkKzOeyBtM3IJnbV0Bvdeems6TmefWqetb6IStxivibZX55qrESPMSR556W
	xNv00ImQFgOE4mMJpsHve2FaYVH791+TMXC6SO+Bo/9sBRtxv3Avq5ZqaGrodwwbyKmg=
X-Gm-Gg: AZFdTZc8ajK7ajBatdgtDX0ZmIEWrI+c8dljhknO8jfV8hgMPthDkQRQ3Ln4tOTHJPQ
	bowWd58scLX1LOQIgRCwQ04tf3eCqMAozSy8UPs5Pc4qKmaJDqt0dEcaSN2C0lwQRsFpjex5XX2
	NG/QnU93coZqyzFj5o7Fj2HNi4SfFxCVt+6HRVkDlXVcGgfIvlViw+Q2SBkURiZhaNvgZIn24X/
	bWMH0LSy/VS6lMuh7Ac11MZJyvgyiL2ITdJQw8Hqd9JJvOv6/QRe3pTiuOk6ortsD4XCLhpjd7L
	i2sxYfMMXA8ySULF2pwiIkFlpOeZW4lLTnztv5Cb2461KQHHgunDwiGZTH+EBRJOBcNAGB+W780
	x+cFJuRLQEenyqf9nTWIge4YrcQyUu/Ob6JmHKnyIKJ/VGNY7XaniJTQx10gKWZxyZ3Jpz3DHfw
	w8jYNS+VE7GoTjbOQSAmCK6U1Sc+eAHqzWL9MUHosyIdG7AVzrMvA/PMnS2yV8Oyf0hvaveBpC8
	hU=
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1c9b76faceamr7517997c88.9.1798103022623;
        Thu, 24 Dec 2026 01:03:42 -0800 (PST)
X-Received: by 2002:a05:701a:6949:20b0:1b7:5dfe:be32 with SMTP id a92af1059eb24-1c9b76faceamr7517965c88.9.1798103022134;
        Thu, 24 Dec 2026 01:03:42 -0800 (PST)
Received: from hu-anancv-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f6d75a8sm46607037c88.9.2026.12.24.01.03.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:03:41 -0800 (PST)
From: Ananthu C V <ananthu.cv@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 14:33:07 +0530
Subject: [PATCH v6 2/3] arch_topology: seed capacity_freq_ref with highest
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
Message-Id: <20261224-schedutil-boost-frequency-handling-v6-2-25e79e59ffb1@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798103002; l=2377;
 i=ananthu.cv@oss.qualcomm.com; s=20260903; h=from:subject:message-id;
 bh=UQRyJnTmR2xKD+veZQt0G7dgLVfpRjRN8g5mD9AvK3Y=;
 b=YvT54fFQ0f7WlNl3/U1gKc4JNNbZ3kA8LEoOlqKUjcu+EmjXSKc+Ycj7CLxquI99MDcw8dZRs
 6TXnUO1l6nSAXP5oz8vveYNCLBkKQflzx2qOvWxvOkvhKL1qS7gCN9i
X-Developer-Key: i=ananthu.cv@oss.qualcomm.com; a=ed25519;
 pk=gutNfLSMVTRkB+MxVviMFq9I07C5qPe9xHY2J5XCMpo=
X-Proofpoint-GUID: OKUAuAsDDyarE1f7IGZB3Hh_b-WSIoa1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfX/mOgGwiP1jFF
 1fE35aBPOlWnTgkfO3/gw0Qkvl1hQP6FhUG/OG3cnG7eUFuOayUh/Lqx7+DDLBfvTgIYPLprr9R
 TbqdW8AKL40961wKaNRumd0jo8WonN5ZoXaectHJyZ4/XqeciyUZfy0n+sNTOioyJqL+1/aPfs0
 0DYT4fVuws1xrMkPkgH+NTSy4FZ5EVDZjpWnv6zIX8vHX5jdj6ObWOfsbvzwJgJk5vXRujozodV
 BJkd7r3U8i6tDFq3+66b0bMdpRZjKnB5BTvE2CDgcAZJwY9gxa7ON4/liqKwyfW2qhZgo4l53mF
 FyI7Pk3wQOhE/C4HOeJ807id5/w7JjFeIi9b+feQdUhl2X/ron1hAG1t/kWfFq9HNaz7e0ByFfs
 l/0ikBJ/ULAMpjxGQcTpMq1WkDRr+ImRs8AaXenBtM2WnnAz87qFci/EU6/6Yq8Yw49Y73WYJLI
 9blFclbZO0TBXWRVl4A==
X-Proofpoint-ORIG-GUID: OKUAuAsDDyarE1f7IGZB3Hh_b-WSIoa1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzNSBTYWx0ZWRfXzO4JkEDVUDQC
 JzG3D6NSN6vK/j2GN5MqX6ukIEn5+madN6TmC8FQviuLd/wJMINxj5Sv3TkS26x1n3XsULq+a8v
 T8VTuRZVUDD98lv/1mwlpOFXD3g0GKI=
X-Authority-Analysis: v=2.4 cv=J4U/fwnS c=1 sm=1 tr=0 ts=6b2cdff0 cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=TcNSCKXCNKdZ_9qoEdwA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240035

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

Suggested-by: Vincent Guittot <vincent.guittot@linaro.org>
Signed-off-by: Ananthu C V <ananthu.cv@oss.qualcomm.com>
---
 drivers/base/arch_topology.c |  3 ++-
 include/linux/cpufreq.h      | 14 ++++++++++++++
 2 files changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/base/arch_topology.c b/drivers/base/arch_topology.c
index e51fc9f5e976..dd5bd1b73c43 100644
--- a/drivers/base/arch_topology.c
+++ b/drivers/base/arch_topology.c
@@ -402,7 +402,8 @@ init_cpu_capacity_callback(struct notifier_block *nb,
 	cpumask_andnot(cpus_to_visit, cpus_to_visit, policy->related_cpus);
 
 	for_each_cpu(cpu, policy->related_cpus) {
-		per_cpu(capacity_freq_ref, cpu) = policy->cpuinfo.max_freq;
+		per_cpu(capacity_freq_ref, cpu) = max(policy->cpuinfo.max_freq,
+						      cpufreq_frequency_table_max(policy));
 		freq_inv_set_max_ratio(cpu,
 				       per_cpu(capacity_freq_ref, cpu) * HZ_PER_KHZ);
 	}
diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index 17beab6eac69..67629bcab646 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -1113,6 +1113,20 @@ static inline int cpufreq_frequency_table_target(struct cpufreq_policy *policy,
 	return idx;
 }
 
+static inline unsigned int cpufreq_frequency_table_max(struct cpufreq_policy *policy)
+{
+	struct cpufreq_frequency_table *pos;
+	unsigned int max_freq = 0;
+
+	if (!policy->freq_table)
+		return 0;
+
+	cpufreq_for_each_valid_entry(pos, policy->freq_table)
+		max_freq = max(max_freq, pos->frequency);
+
+	return max_freq;
+}
+
 static inline int cpufreq_table_count_valid_entries(const struct cpufreq_policy *policy)
 {
 	struct cpufreq_frequency_table *pos;

-- 
2.43.0

