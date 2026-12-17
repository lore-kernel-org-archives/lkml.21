Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797518291;
	b=a2j3lpN5wGOzV/dblv+o6oCkZDkhiHQhpYVzZwR84e3tY05TTPjHZZAfnzk46wmmYuYi
	 K4mVMLCvKpWSIWfFdLwyYakLeohYdvhiS90a5ejKhO4SR/5VNj4OA81InuO9CT8dR9BJ6
	 UkcN0UX1DDeEJypDKrVmkmcuhf15hvzfQsvOzX3TNmajHSbmGsp5N/iNwIQlMZeVvvdYI
	 scQihnvkMHqSBAF3J75G3colJ7PYySMb5Up2BXaHFVmTiD90w1WiDSstUT5/qwy9rQy7I
	 gGFPJXu0NKjzk0WIxIRiqLEeb3SV36OoNVkusfDk5JUSeKW96du09P8EboyqsayDGVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797518291;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=shhwAvbgCFQdwSbnM23hmKr+ZZpc5vlHzfrZ7JqrW4g=;
	b=vTCoRXlHE8F4/WzObMcJc/vuuBdOr7OtlIbdGpht56FwyKKxD8egx45TWCBuDQ3DPyU6
	 UkiHHbfMXSB5l87p1DVTngETRAMfKjJYq08ZpccxEJWPziwAPRfRaMzHDXWOLSPw0ovvv
	 cXlSozktgYW6FvXFvpugfoTdyZZ4uHew+tR/1I48asYGhlzFn6cyIfMPZaGnW2erPRsgc
	 2lWJXBQqIRDEXGXaPgOVos790jqxCI10hKcsES1M9uu1oguhpW7ntDDvaxuyrip1smRya
	 Qlj++8iwL1WsgLy6ZXdvBpFhNjzEKgNleRd0miVLpaA9D34Qsq//RZGxn8ETL32yHWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sx5ZxYZJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CY1EkwhO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 887A6606A33D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:38:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 887A6606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Sx5ZxYZJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CY1EkwhO
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHEVL8x3327910
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:38:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=shhwAvbgCFQ
	dwSbnM23hmKr+ZZpc5vlHzfrZ7JqrW4g=; b=Sx5ZxYZJYV/aVQjxFXeerendlKg
	Gxxe4ocRN+Y2QYS9JZW5Kc6RT0ijQsqaBUk9n92Prm+PBPh2ATqxH1nrNxaw8I0q
	HGrw+s0mtS8n2ZZdOo3COu+VVUX8oIfJ4kRcxOSB55He4CZdZggZRDvzfOzS6cW6
	MZTZKTKSkI9vgj95toPbNK5gfmb14QaudAw8LE2ED/Qtti6E+Kpd13crF7e7/2MT
	6ihZZ+DM+RdIcWiXpnhaMP6dm3AJFTRIOouLYCNZhY893TK+6kJ/54DO+LRrGItD
	batwCvLF6y9bf9eIog7OaihNGnWmTe20EA5EJOvg09BILdis3nIqux8nh2w==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmhjwr16g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 14:38:09 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-389fc8cd3c2so958848eec.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 06:38:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797518289; x=1798123089; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=shhwAvbgCFQdwSbnM23hmKr+ZZpc5vlHzfrZ7JqrW4g=;
        b=CY1EkwhO92vNx/KrDggDZZ/28JRNY2fICfOoOkZdEV0enA2etH+/NIQl/flluxBRtE
         /497/pDTzT5h/Biyux7gRqmbRz3054Sw4UP8wOQrbd2BPP/jHL5fy9nLaAzkBfel8JFr
         JDCJHLTqgolKNvo9JVX2RQiwKxZQa/3Q1b7IxSOPgKvF8LRWdKTZ2gc4BvJIywB++qKr
         cC5+OES6IiF4P8sUpKiUTLiTbjIoJtrk2tQUmnqU+QlyfpSelfxjFGg+2+9/ueGgP78O
         mXSYO3FunZK5zQhtnGvmionH3DNthvnM+dOb6KJysI30V2o9sk4aF0PbIPx+7e3fPZvN
         D7tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797518289; x=1798123089;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=shhwAvbgCFQdwSbnM23hmKr+ZZpc5vlHzfrZ7JqrW4g=;
        b=2tFF02a3NHfyoy3zxQTEaL+rvoISmUKleKOG6P4G/oR9QFAM4sfCTP0jzo7NtV39t+
         kJ9mjw/VtIZS/SaverDtNdpQDYw8FWyXIK5IVSLD0hKhEF+JWMYG6NA/WoAWPqSMdkgq
         3RC3+vphr0p6K7cSmJ7n9dl6FkCAO8XulPVdRDDuuH9JlPrkO/A+hVcIPIbrsfRd16Dl
         L4vz/ivEW7TKKLbUEq1g0x2ONoKRU8mbJoyyfwgTGrwIjKPSnIdJHuvrkwLWDh6XFApN
         0hh5nZIHS97kwV5Lv8erwjYKRmJR+jmLOLj8MpBegyGXv/QZy7wuW1opFLrHqX+jQLut
         fi+g==
X-Forwarded-Encrypted: i=1; AL+hErEzWG6E1NJnAjsj+F2kFyA8pWgzPFmlHU5JegQaZvsbNPZVI2J40gzyruq5ytSADlEJ/kqGMyF2FbOXllU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKB5sEadtPZsqQX8NoZR7/hn5a2nBMu+s35gtS7UdKlhUHrDsK
	FSxh34VXRjIcUGuvT5i3SExnobNz6M2OMubPd9CXnQkewSn5o4S5wONZmJwYd8+Oht3hiyQDeC5
	ZcElYfikZ71qROe+tXGbXIbNob14CI2eQEqYRYgqD+/iH0ML4NmAX98EQi5DtAapKZa8=
X-Gm-Gg: AZFdTZeSPUC4UKqMV7sV7XXN/Sttnqcdasw6FwWNVGAXWyXAzuOYog31H0Y/0tnCiPS
	DoNvg06UBXm06xRQpQ2Rq3d+9eR19LyWjOX4h4L48bGPCMB416+i7b5Xn0yYUgcCFzlrwNOzu/2
	uFA5taEq8QyzNk84O+9R9n3Ul7SQ51arJTFirl2ob2uW32H1NvbdTjZvOq2BcuWh7dMff4qkZOY
	pDAenYFqSbaRAYHyohmkIsfs18VOMNbw7c985U9zM8RIqiZuEbH3Br0xqpZ+KbemcWlyJ5ZaU3O
	uxdPm2vRGfAnoYJfiYiOpCPUpiaMvgfEHApHPrypSzh7C5v+UwFv4DW9tflz/NMeXD2kKCUl2o9
	wyaoOFmHyNX2HKw0QZBlP1ETtclGzAJVmOot6k0em++Bvtq9ZHtRyzJ2Y162Oote9Kvn5AWoU7f
	DF94ZCAabxx1M4jw3ixUms0xWxnPIg0bcprp0=
X-Received: by 2002:a05:7300:df02:b0:38a:500b:e0a7 with SMTP id 5a478bee46e88-38a72585177mr2767750eec.9.1797518289020;
        Thu, 17 Dec 2026 06:38:09 -0800 (PST)
X-Received: by 2002:a05:7300:df02:b0:38a:500b:e0a7 with SMTP id 5a478bee46e88-38a72585177mr2767703eec.9.1797518288454;
        Thu, 17 Dec 2026 06:38:08 -0800 (PST)
Received: from hu-jinlmao-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841be541sm18094635c88.10.2026.12.17.06.38.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:38:07 -0800 (PST)
From: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org
Cc: Yingchao Deng <yingchao.deng@oss.qualcomm.com>,
        tingwei.zhang@oss.qualcomm.com, jie.gan@oss.qualcomm.com,
        jinlong.mao@oss.qualcomm.com
Subject: [PATCH v11 2/5] coresight: cti: use __reg_addr() helper for register access
Date: Thu, 17 Dec 2026 06:37:54 -0800
Message-Id: <20261217143757.1367045-3-jinlong.mao@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
References: <20261217143757.1367045-1-jinlong.mao@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfX9ylaEJ0hM7+u
 5pdSh4ruWbPMkm3TFiu0viKSgzf38spgJ74/XOjl006XymmrJeUy1kl//jPPK9ZJD3F9zbVKB0H
 CKRMe4RfC0q9W4nCBt0jO99aYgPx5bI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1OCBTYWx0ZWRfXwGdBoeYlnxUS
 GGBaTxpvcafs3qsZxdWkNVs8XBJP/wUztgbL7YBnOjAy0j2YtM30ZhSXrRfZXNT013W+Y4u0FEn
 s/a3DOB0MuoELrjywafdkX8+GVyVM/DrGqMfFHZXdw80VTrW3LWx2/gqsbenFhnB1jDIX6DG1VO
 4CO1nzqylZ5xWBcO7SbxpMhDnuRcnRMvZCHtX3MO0eS1JJLwGWr4sjjCgAPxepFvBwPlynf8b/F
 TWIY0vLV3zxQVm05+PWTg6IF6NtTxR6CPCm3YzyDhuMquEqowa5daz+36KAOmFsHdLwBe5Qh2wb
 MJNC9n6LuNCTQH1s4Odpr4I40R9aVEFoiMFb0xACUcIkpl80hA1UpV7LuUsiH4HP5pyW4MdEhA5
 yvdN4rjsBGf7mJKJc1VIK8xBjBKDwaFTpf+eWCTPTnEP+avZRIRGcAzeE+UblnhW4uKTXEmM0B7
 hs0QL91EWfPf5hxTEDw==
X-Authority-Analysis: v=2.4 cv=JeQpPkKV c=1 sm=1 tr=0 ts=6b23f3d1 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=UX3y_Rvlo2B9FjUQL3IA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: hXzLvK3vWgbrZGaBWy-n2-3hQpqwGqmz
X-Proofpoint-ORIG-GUID: hXzLvK3vWgbrZGaBWy-n2-3hQpqwGqmz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 clxscore=1011 spamscore=0 phishscore=0 malwarescore=0 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170058

From: Yingchao Deng <yingchao.deng@oss.qualcomm.com>

Introduce a static inline __reg_addr(drvdata, off, index) helper in
coresight-cti.h to compute MMIO addresses from a base offset and a
per-trigger index, replacing the function-like CTIINEN(n)/CTIOUTEN(n)
macros with base offsets and explicit index arithmetic. Add reg_addr
and reg_index_addr convenience macros for zero-index and indexed
access respectively.

Convert cti_read_single_reg() and cti_write_single_reg() to static
inline wrappers in coresight-cti.h, and add indexed variants
cti_read_single_reg_index() / cti_write_single_reg_index() for
callers that need explicit bank selection.  Extend cs_off_attribute
with a u32 index field and update coresight_cti_reg_show/store to
use the attribute's index field directly.

Co-developed-by: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
Signed-off-by: Jinlong Mao <jinlong.mao@oss.qualcomm.com>
Signed-off-by: Yingchao Deng <yingchao.deng@oss.qualcomm.com>
---
 .../hwtracing/coresight/coresight-cti-core.c  | 36 ++++-----------
 .../hwtracing/coresight/coresight-cti-sysfs.c | 17 ++++---
 drivers/hwtracing/coresight/coresight-cti.h   | 46 +++++++++++++++++--
 drivers/hwtracing/coresight/coresight-priv.h  |  4 +-
 4 files changed, 64 insertions(+), 39 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-cti-core.c b/drivers/hwtracing/coresight/coresight-cti-core.c
index dba7cf3adcb5..d0e5545aad7f 100644
--- a/drivers/hwtracing/coresight/coresight-cti-core.c
+++ b/drivers/hwtracing/coresight/coresight-cti-core.c
@@ -55,16 +55,17 @@ void cti_write_all_hw_regs(struct cti_drvdata *drvdata)
 
 	/* write the CTI trigger registers */
 	for (i = 0; i < config->nr_trig_max; i++) {
-		writel_relaxed(config->ctiinen[i], drvdata->base + CTIINEN(i));
+		writel_relaxed(config->ctiinen[i],
+			       reg_index_addr(drvdata, CTIINEN, i));
 		writel_relaxed(config->ctiouten[i],
-			       drvdata->base + CTIOUTEN(i));
+			       reg_index_addr(drvdata, CTIOUTEN, i));
 	}
 
 	/* other regs */
-	writel_relaxed(config->ctigate, drvdata->base + CTIGATE);
+	writel_relaxed(config->ctigate, reg_addr(drvdata, CTIGATE));
 	if (config->asicctl_impl)
-		writel_relaxed(config->asicctl, drvdata->base + ASICCTL);
-	writel_relaxed(config->ctiappset, drvdata->base + CTIAPPSET);
+		writel_relaxed(config->asicctl, reg_addr(drvdata, ASICCTL));
+	writel_relaxed(config->ctiappset, reg_addr(drvdata, CTIAPPSET));
 
 	/* re-enable CTI */
 	writel_relaxed(1, drvdata->base + CTICONTROL);
@@ -122,24 +123,6 @@ static int cti_disable_hw(struct cti_drvdata *drvdata)
 	return 0;
 }
 
-u32 cti_read_single_reg(struct cti_drvdata *drvdata, int offset)
-{
-	int val;
-
-	CS_UNLOCK(drvdata->base);
-	val = readl_relaxed(drvdata->base + offset);
-	CS_LOCK(drvdata->base);
-
-	return val;
-}
-
-void cti_write_single_reg(struct cti_drvdata *drvdata, int offset, u32 value)
-{
-	CS_UNLOCK(drvdata->base);
-	writel_relaxed(value, drvdata->base + offset);
-	CS_LOCK(drvdata->base);
-}
-
 void cti_write_intack(struct device *dev, u32 ackval)
 {
 	struct cti_drvdata *drvdata = dev_get_drvdata(dev->parent);
@@ -333,7 +316,7 @@ int cti_channel_trig_op(struct device *dev, enum cti_chan_op op,
 	struct cti_config *config = &drvdata->config;
 	u32 chan_bitmask;
 	u32 reg_value;
-	int reg_offset;
+	u32 reg_offset;
 
 	/* ensure indexes in range */
 	if ((channel_idx >= config->nr_ctm_channels) ||
@@ -355,8 +338,7 @@ int cti_channel_trig_op(struct device *dev, enum cti_chan_op op,
 
 	/* update the local register values */
 	chan_bitmask = BIT(channel_idx);
-	reg_offset = (direction == CTI_TRIG_IN ? CTIINEN(trigger_idx) :
-		      CTIOUTEN(trigger_idx));
+	reg_offset = (direction == CTI_TRIG_IN ? CTIINEN : CTIOUTEN);
 
 	guard(raw_spinlock_irqsave)(&drvdata->spinlock);
 
@@ -376,7 +358,7 @@ int cti_channel_trig_op(struct device *dev, enum cti_chan_op op,
 
 	/* write through if enabled */
 	if (cti_is_active(config))
-		cti_write_single_reg(drvdata, reg_offset, reg_value);
+		cti_write_single_reg_index(drvdata, reg_offset, trigger_idx, reg_value);
 
 	return 0;
 }
diff --git a/drivers/hwtracing/coresight/coresight-cti-sysfs.c b/drivers/hwtracing/coresight/coresight-cti-sysfs.c
index 2dacca5c094c..8616c200dce0 100644
--- a/drivers/hwtracing/coresight/coresight-cti-sysfs.c
+++ b/drivers/hwtracing/coresight/coresight-cti-sysfs.c
@@ -171,7 +171,7 @@ static ssize_t coresight_cti_reg_show(struct device *dev,
 	pm_runtime_get_sync(dev->parent);
 
 	scoped_guard(raw_spinlock_irqsave, &drvdata->spinlock)
-		val = cti_read_single_reg(drvdata, cti_attr->off);
+		val = cti_read_single_reg_index(drvdata, cti_attr->off, cti_attr->index);
 
 	pm_runtime_put_sync(dev->parent);
 	return sysfs_emit(buf, "0x%x\n", val);
@@ -192,7 +192,7 @@ static __maybe_unused ssize_t coresight_cti_reg_store(struct device *dev,
 	pm_runtime_get_sync(dev->parent);
 
 	scoped_guard(raw_spinlock_irqsave, &drvdata->spinlock)
-		cti_write_single_reg(drvdata, cti_attr->off, val);
+		cti_write_single_reg_index(drvdata, cti_attr->off, cti_attr->index, val);
 
 	pm_runtime_put_sync(dev->parent);
 	return size;
@@ -202,7 +202,8 @@ static __maybe_unused ssize_t coresight_cti_reg_store(struct device *dev,
 	(&((struct cs_off_attribute[]) {				\
 	   {								\
 		__ATTR(name, 0444, coresight_cti_reg_show, NULL),	\
-		offset							\
+		offset,							\
+		0							\
 	   }								\
 	})[0].attr.attr)
 
@@ -211,7 +212,8 @@ static __maybe_unused ssize_t coresight_cti_reg_store(struct device *dev,
 	   {								\
 		__ATTR(name, 0644, coresight_cti_reg_show,		\
 		       coresight_cti_reg_store),			\
-		offset							\
+		offset,							\
+		0							\
 	   }								\
 	})[0].attr.attr)
 
@@ -219,7 +221,8 @@ static __maybe_unused ssize_t coresight_cti_reg_store(struct device *dev,
 	(&((struct cs_off_attribute[]) {				\
 	   {								\
 		__ATTR(name, 0200, NULL, coresight_cti_reg_store),	\
-		offset							\
+		offset,							\
+		0							\
 	   }								\
 	})[0].attr.attr)
 
@@ -386,7 +389,7 @@ static ssize_t inen_store(struct device *dev,
 
 	/* write through if enabled */
 	if (cti_is_active(config))
-		cti_write_single_reg(drvdata, CTIINEN(index), val);
+		cti_write_single_reg_index(drvdata, CTIINEN, index, val);
 
 	return size;
 }
@@ -427,7 +430,7 @@ static ssize_t outen_store(struct device *dev,
 
 	/* write through if enabled */
 	if (cti_is_active(config))
-		cti_write_single_reg(drvdata, CTIOUTEN(index), val);
+		cti_write_single_reg_index(drvdata, CTIOUTEN, index, val);
 
 	return size;
 }
diff --git a/drivers/hwtracing/coresight/coresight-cti.h b/drivers/hwtracing/coresight/coresight-cti.h
index ef079fc18b72..634bdce5cdfd 100644
--- a/drivers/hwtracing/coresight/coresight-cti.h
+++ b/drivers/hwtracing/coresight/coresight-cti.h
@@ -30,8 +30,8 @@ struct fwnode_handle;
 #define CTIAPPSET		0x014
 #define CTIAPPCLEAR		0x018
 #define CTIAPPPULSE		0x01C
-#define CTIINEN(n)		(0x020 + (4 * n))
-#define CTIOUTEN(n)		(0x0A0 + (4 * n))
+#define CTIINEN			0x020
+#define CTIOUTEN		0x0A0
 #define CTITRIGINSTATUS		0x130
 #define CTITRIGOUTSTATUS	0x134
 #define CTICHINSTATUS		0x138
@@ -217,8 +217,6 @@ int cti_enable(struct coresight_device *csdev, enum cs_mode mode,
 int cti_disable(struct coresight_device *csdev, struct coresight_path *path);
 void cti_write_all_hw_regs(struct cti_drvdata *drvdata);
 void cti_write_intack(struct device *dev, u32 ackval);
-void cti_write_single_reg(struct cti_drvdata *drvdata, int offset, u32 value);
-u32 cti_read_single_reg(struct cti_drvdata *drvdata, int offset);
 int cti_channel_trig_op(struct device *dev, enum cti_chan_op op,
 			enum cti_trig_dir direction, u32 channel_idx,
 			u32 trigger_idx);
@@ -231,6 +229,46 @@ struct coresight_platform_data *
 coresight_cti_get_platform_data(struct device *dev);
 const char *cti_plat_get_node_name(struct fwnode_handle *fwnode);
 
+static inline void __iomem *__reg_addr(struct cti_drvdata *drvdata,
+				       u32 off, u32 index)
+{
+	return drvdata->base + off + index * sizeof(u32);
+}
+
+#define reg_addr(drvdata, off)		__reg_addr((drvdata), (off), 0)
+#define reg_index_addr(drvdata, off, i)	__reg_addr((drvdata), (off), (i))
+
+static inline u32 cti_read_single_reg_index(struct cti_drvdata *drvdata,
+					    u32 off, u32 index)
+{
+	u32 val;
+
+	CS_UNLOCK(drvdata->base);
+	val = readl_relaxed(reg_index_addr(drvdata, off, index));
+	CS_LOCK(drvdata->base);
+
+	return val;
+}
+
+static inline u32 cti_read_single_reg(struct cti_drvdata *drvdata, u32 off)
+{
+	return cti_read_single_reg_index(drvdata, off, 0);
+}
+
+static inline void cti_write_single_reg_index(struct cti_drvdata *drvdata,
+					      u32 off, u32 index, u32 value)
+{
+	CS_UNLOCK(drvdata->base);
+	writel_relaxed(value, reg_index_addr(drvdata, off, index));
+	CS_LOCK(drvdata->base);
+}
+
+static inline void cti_write_single_reg(struct cti_drvdata *drvdata,
+					u32 off, u32 value)
+{
+	cti_write_single_reg_index(drvdata, off, 0, value);
+}
+
 /* Check if a cti device is enabled */
 static inline bool cti_is_active(struct cti_config *cfg)
 {
diff --git a/drivers/hwtracing/coresight/coresight-priv.h b/drivers/hwtracing/coresight/coresight-priv.h
index dddac946659f..cb4736324c04 100644
--- a/drivers/hwtracing/coresight/coresight-priv.h
+++ b/drivers/hwtracing/coresight/coresight-priv.h
@@ -58,6 +58,7 @@ struct cs_pair_attribute {
 struct cs_off_attribute {
 	struct device_attribute attr;
 	u32 off;
+	u32 index;
 };
 
 ssize_t coresight_simple_show32(struct device *_dev, struct device_attribute *attr, char *buf);
@@ -67,7 +68,8 @@ ssize_t coresight_simple_show_pair(struct device *_dev, struct device_attribute
 	(&((struct cs_off_attribute[]) {				\
 	   {								\
 		__ATTR(name, 0444, coresight_simple_show32, NULL),	\
-		offset							\
+		offset,							\
+		0							\
 	   }								\
 	})[0].attr.attr)
 
-- 
2.43.0

