Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503466;
	b=rYLE1BjGWhbzfFiEDZunDDSG4PoJSnmhpor/dpfOrHPu2NThpgPGMT6hxACVi+uTGAK1
	 Y1BS+LvWnQH2Hfym05F/svKmrIHZP4o2cUAkbsroAasftYRmUUaSgaxdKa1w5lpJ+6jCc
	 U4BpFnH4ntbtRLv3paKo4TbT3eyMejoNU6JaBsJIfwl75AlnmbupA7CH+Fp0gXBksVR8e
	 tk6LC52v2Gvv3sR9CnYcSlKxC6emSnjb4x3e4I2zpW0HaQwSDSIw8pgvT5sUN19KU/TVJ
	 azKXboNsqfc7GZrMt93TJZ1yD+XwOqlhXScGkiT3zbEwTW8asyiZ1Y8z3tXjYWmo7Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503466;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 X-Change-ID:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=GyJ8NA9l53YaYWbbMU8Qjz8CLkcvlqEMb/q1hfEI8Rk=;
	b=qo38gbbVKsiy+zGCCcQ1tkXwyV6Wyg4FqA2H8zfCb3D6fVNtbK+YgKPc93Zlcnjcc23Q
	 DUK5b4JP5NzYiylLPIMBrK7ci/PuNSAaJSKkjk68mvaz/pu9v0orfWIJGEvQAZabHSJJN
	 q8aA+3sA/zVFjXsjySfprV0FhshPRwo7+F1rXV7HF2S2DxTSAk6yU/+HhYjf1i9lAfEUR
	 WCB3lDylfTy3SvBwHkVlIyrTv5Tk5ONcRYRn5teK/H0fp2A/GwYpRLyhAE4jWS3GEQnjS
	 MCsFRG6IUTmCN9/yI/6Th6AafTGmET/392mfFjkLdItsrlP47NoOS+QjudFOcc8JMPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AS4QaAm2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cd2SFyei;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 407AB606A32D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:31:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 407AB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AS4QaAm2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cd2SFyei
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9iTLh3860010
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:31:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=GyJ8NA9l53YaYWbbMU8Qjz
	8CLkcvlqEMb/q1hfEI8Rk=; b=AS4QaAm2ZFyeuveG1dBo5FQxN1AETuPjEHSnXK
	oNX5qU8V6RV8HudRledw0dT1mdRQIuJRHOYSakpzozRz4GpLvxix5e5t7yhEHqsA
	5EbL2cD+mjxeCAKgpYYC+ENH3JkHN5VjsH7sK83PI7hi0wMZWhfh9/1FbzWSReo3
	i2xwfQjGI/UW4ZU1ABZse56ku9tDR6yBleg7LwpE47N7+Ay7RMmjjHwMPeUiA2q4
	raBRVr6sMALHmPspW8R9CCPbgk5r0HJvuJUZq/lbCp10GEE66UeKqxhYqMQhGGjC
	LAQ8gqySzmw8xi56houTC8Zg9p6XgLPLQDA6cwWb/kYfE6zA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce86re-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:31:04 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd5fd34fee0so485894a12.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:31:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797503464; x=1798108264; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GyJ8NA9l53YaYWbbMU8Qjz8CLkcvlqEMb/q1hfEI8Rk=;
        b=Cd2SFyeiYyIeqMeD/vZvkaSmDmai3i8mw74/IecRVmFqIvlus7agiRPODIMe2Ws4yR
         wV1jA+QQmaLEefgE9rDja2LMAUAkQDVZdRJKgXKZKmF5wvjt496KQLlzVLL6R4A8rQrs
         wENqXK9+TUjUHzJOaiqKbp5iRVEZZhbGQpe9uckZxFOhZFP0423xfPjSB3jXQDtEcGD7
         Oa37h+PutmYfo3XtrrWGs0qH0r/2UW1xDfjBBKB0pXYaahRqtQtvI1W4AUxMw+bAstDc
         EQdC/plmmyLJn9jODEQm/gMH6fIYQjlSw9CKG0aeEwYz/8zSUvFNHB2gXlxpsG/7OboO
         2How==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503464; x=1798108264;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GyJ8NA9l53YaYWbbMU8Qjz8CLkcvlqEMb/q1hfEI8Rk=;
        b=JWKR60mtGnAemwYI02TVYlK+H4HnQ03vBtdmct4WaGMorSHYvPYyfuN67J4jEfWTkT
         mDRnl52Nzmmi4D6VCLRjmCEbeN0q0RQLMsVAZS07svA4R8DLnnIE28ZdyGOu10kIGbKP
         B8a+FPiTc+3yav+WJsTCQ7sug/m/3f47F58sXMbvvsGWI8ueB0XkMvOue9LcQR29FDDp
         tixzL4g0SamWJgLEKc25HJfbsW9m4+WD0SYP4sqaaimnCYD3/oB7HEFO7qWt9oMVOu7g
         YDvzv1Z85TUfIZzEgxfD6sBJrSnYoR2yF8Wd3N8RBY0QjDOPQWFj4F6YbPkUJdEBHxxM
         GnOQ==
X-Forwarded-Encrypted: i=1; AL+hErEpysk4odVJ8frI0pTz507+MlrhxaaoPzN2JSx/RiCrLeaFdpPgsab6qNnNENNYAhH4oOwsyyCLQ/wLIMg=@vger.kernel.org
X-Gm-Message-State: AB4q+uE0rQY1Yekvqe44AJlDxEhu2z7jocJfPKPEAfrZmat+sLOXjmgq
	rCwtDpYMrIjDfHcg0XfSpeGW8KczBIIqcizeMkv5KkvA+JtGPZwuj0nBUD+2cFxt9dXuz8XxFlG
	QdRJIZf8asIJUSQVkUMQt/A7WZUl6TQgL5/Css2h0lVAKaKGmdTjELKI4y1YbNfTmqRw=
X-Gm-Gg: AZFdTZez2EpFlmyDx8rwwt+FeSkNaXf00U2gQ4xzO6WYNvfLElWOltiimnKfOVulZ/L
	l0fCQKyKa3EjiW3XcuOSGz554zjNlz1FgkT7kab6gRq+vBOLcJBtFRl7NgAajF50lUYcK1nLxBS
	d/LbsYpjVkeKaSgXtq6p5JWhDkU2p8hLjKG5cCXFvkzlWfGXl7krLmFtIMZsN8uL+j+kKey/8oD
	W663JQP1MipX3gfP+sUgIAoQG/irvGnIvnia7NrwdyfmOBknF52+02rjOBHWDt/epPigPys9xFv
	oKmqj4FEl8+WE9AsYlHsL7QgqxEuSrQifwSDZkS8rPXyG7Ly8LoYB2cZq2AVNjgPmmQeh93IttQ
	zd/UV6v6uOinItG1DeW1HV3j1kt7Uij5VphA/IPRiC53ZtrsE1/HsRttSHGix9dbLb+2LDv25DS
	1mesMSDN8Pav4=
X-Received: by 2002:a05:6a21:6104:b0:41b:8232:60db with SMTP id adf61e73a8af0-429e8f8cbf5mr1567004637.38.1797503463756;
        Thu, 17 Dec 2026 02:31:03 -0800 (PST)
X-Received: by 2002:a05:6a21:6104:b0:41b:8232:60db with SMTP id adf61e73a8af0-429e8f8cbf5mr1566936637.38.1797503462462;
        Thu, 17 Dec 2026 02:31:02 -0800 (PST)
Received: from QCOM-utBXLfHQRa.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6372esm5533964a12.7.2026.12.17.02.30.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:31:02 -0800 (PST)
From: Guo Chen <guo.chen@oss.qualcomm.com>
To: "Rafael J . Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Lukasz Luba <lukasz.luba@arm.com>, Pavel Machek <pavel@kernel.org>,
        Len Brown <lenb@kernel.org>,
        Vincent Donnefort <vincent.donnefort@arm.com>,
        Matthias Kaehlcke <mka@chromium.org>
Cc: "Rafael J . Wysocki" <rafael.j.wysocki@intel.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3] cpufreq: Do not mark the highest non-boost frequency inefficient
Date: Thu, 17 Dec 2026 18:30:56 +0800
Message-ID: <20261217-em-rank-boost-separately-v3-1-77890e92fa36@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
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
X-Change-ID: 20261029-em-rank-boost-separately-a7e7c7d78058
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23b9e8 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=IcNG6acmrR8L3l7dkBAA:9
 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: NxbisgJkVlwVyEC3v2nRH_YCljVE3a4Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX4yvwQ5OMimtC
 RlyIQzphLkNrMTRDplctBGmOuyQ6P8//swcNWGkrTlpjnbANOsdo3SbHhAKHkMXIdhWB+a2ifF+
 sNl6EI61y/Gn8TvtQ6AcT+DeE3Ce9wc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MSBTYWx0ZWRfX8C+2Mx9+ryO0
 B8F7F0rzZTHdXpVUVgel38aL7rr1CIkGLXYGe0rvTjfTDL6+R3RgPsPEuy6eAhG9lUN1yBJTxm7
 YKtFmz4f0EyDZSuxsSmIexaeatmJvn+5dhPwR1yOEK1Equ9jNxCPi5cHv+XsgkSoayd9WcaPAQ6
 7Xl+QKQAOy8imQ3th216oWlsAfqXIQZ5zl0f91H3jfbpTEge4L8I8SGbZL5wESC6t/k3M63jUoF
 wFOuIUnnXTRUXBpHz1YYDtIG+sRNJ37l/GgK+Oz9w7mcnAgNvILGhTiSgU7+UKYfSEEYqY1GkTl
 jTL6aEBOwr0XPvpZj7Z/qk3ve9G8q47wMvc+EaOCqdhN+Y9xzKN4oqkmasVOmQ8fMwj5Egh+XjN
 fruPDuC5tJ9jVg4mNDEODLGo+4t238ph7JPJNBZoDnPLnwyM1HBNa9VgU3GIi/Uv3BFRH4LFwKx
 crbeVyT3/VzLk1QoD0w==
X-Proofpoint-GUID: NxbisgJkVlwVyEC3v2nRH_YCljVE3a4Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170041

The energy model ranks the whole frequency table, boost frequencies
included, so a non-boost frequency can be reported inefficient only
because a faster boost frequency has a lower or equal cost, e.g.

  3.9 GHz  4.0 GHz (cost C)  4.1 GHz (boost, cost C)

With boost disabled 4.1 GHz cannot be selected, but 4.0 GHz, the best
selectable frequency, is still skipped by governors that round down to
efficient frequencies (e.g. ondemand with CPUFREQ_RELATION_HE), which
land on 3.9 GHz instead.

Make cpufreq_table_set_inefficient() refuse to mark the highest non-boost
frequency inefficient, returning -EOPNOTSUPP. It can only be inefficient
because of a boost frequency. In em_cpufreq_update_efficiencies() clear
EM_PERF_STATE_INEFFICIENT for the refused state so the EM view, used by
EAS, stays consistent with the CPUFreq one.

Fixes: c8ed99533dbc ("PM: EM: Mark inefficient states")
Signed-off-by: Guo Chen <guo.chen@oss.qualcomm.com>
---
Changes in v3:
- Fix it in CPUFreq instead of the EM, as suggested by Rafael:
  cpufreq_table_set_inefficient() now refuses (-EOPNOTSUPP) to mark the
  highest non-boost frequency. Drop cpufreq_table_max_nonboost_freq()
  and the CPUFreq lookup in em_compute_costs(), so the EM no longer
  reads CPUFreq boost data.
- Clear EM_PERF_STATE_INEFFICIENT for the refused state in
  em_cpufreq_update_efficiencies(), so the EM view used by EAS stays
  consistent with CPUFreq.
- Retitle accordingly.
- Link to v2: https://patch.msgid.link/20261103-em-rank-boost-separately-v2-1-5a13d1b38d37@oss.qualcomm.com

Changes in v2:
- Drop prev_boost and keep all boost states efficient by resetting
  prev_cost for them, as suggested by Lukasz.
- Retitle the patch and reword the commit message.
- Link to v1: https://lore.kernel.org/all/20261030-em-rank-boost-separately-v1-1-238a6b2bb888@oss.qualcomm.com/
---
 include/linux/cpufreq.h     | 30 ++++++++++++++++++++++--------
 kernel/power/energy_model.c |  7 ++++++-
 2 files changed, 28 insertions(+), 9 deletions(-)

diff --git a/include/linux/cpufreq.h b/include/linux/cpufreq.h
index d3d0d9d02aa4..5dcbf0ed403f 100644
--- a/include/linux/cpufreq.h
+++ b/include/linux/cpufreq.h
@@ -1131,28 +1131,42 @@ static inline int cpufreq_table_count_valid_entries(const struct cpufreq_policy
  *
  * The &struct cpufreq_policy must use a sorted frequency table
  *
- * Return:	%0 on success or a negative errno code
+ * Return:	%0 on success, %-EOPNOTSUPP if the frequency is the highest
+ *		non-boost one, which is never marked inefficient, or %-EINVAL
+ *		otherwise
  */
 
 static inline int
 cpufreq_table_set_inefficient(struct cpufreq_policy *policy,
 			      unsigned int frequency)
 {
-	struct cpufreq_frequency_table *pos;
+	struct cpufreq_frequency_table *pos, *target = NULL;
+	unsigned int max_nonboost = 0;
 
 	/* Not supported */
 	if (policy->freq_table_sorted == CPUFREQ_TABLE_UNSORTED)
 		return -EINVAL;
 
 	cpufreq_for_each_valid_entry(pos, policy->freq_table) {
-		if (pos->frequency == frequency) {
-			pos->flags |= CPUFREQ_INEFFICIENT_FREQ;
-			policy->efficiencies_available = true;
-			return 0;
-		}
+		if (!target && pos->frequency == frequency)
+			target = pos;
+
+		if (!(pos->flags & CPUFREQ_BOOST_FREQ) &&
+		    pos->frequency > max_nonboost)
+			max_nonboost = pos->frequency;
 	}
 
-	return -EINVAL;
+	if (!target)
+		return -EINVAL;
+
+	if (!(target->flags & CPUFREQ_BOOST_FREQ) &&
+	    target->frequency == max_nonboost)
+		return -EOPNOTSUPP;
+
+	target->flags |= CPUFREQ_INEFFICIENT_FREQ;
+	policy->efficiencies_available = true;
+
+	return 0;
 }
 
 static inline int parse_perf_domain(int cpu, const char *list_name,
diff --git a/kernel/power/energy_model.c b/kernel/power/energy_model.c
index d19a65461ae8..ca4b369e3e07 100644
--- a/kernel/power/energy_model.c
+++ b/kernel/power/energy_model.c
@@ -510,11 +510,16 @@ em_cpufreq_update_efficiencies(struct device *dev, struct em_perf_state *table)
 	}
 
 	for (i = 0; i < pd->nr_perf_states; i++) {
+		int ret;
+
 		if (!(table[i].flags & EM_PERF_STATE_INEFFICIENT))
 			continue;
 
-		if (!cpufreq_table_set_inefficient(policy, table[i].frequency))
+		ret = cpufreq_table_set_inefficient(policy, table[i].frequency);
+		if (!ret)
 			found++;
+		else if (ret == -EOPNOTSUPP)
+			table[i].flags &= ~EM_PERF_STATE_INEFFICIENT;
 	}
 
 	cpufreq_cpu_put(policy);

---
base-commit: f1ac44c32cba88ad65dcecd4a279661d14e93651
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261029-em-rank-boost-separately-a7e7c7d78058

Best regards,
--  
Guo Chen <guo.chen@oss.qualcomm.com>
