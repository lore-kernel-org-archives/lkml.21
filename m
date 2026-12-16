Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398395;
	b=xrWqDeeM1W9/9Y3VyH7yr32qjTfsn+npe3qkw7kjvGX5dgw4FXCUAnddLeTO4VEiMF/U
	 EeZ7dUnVXh0muQoZEGfs23DxPPIsZYf9Exxb6NwpJUXne8qbNTEp14mC0m3jsJ5dmggrV
	 8e02HEsri4Wo+4m7sN5ax/Ym/BgztlZm9HH3EC3fLvVUu6NfU1+puXeqM0u6IeFQMUZ+Y
	 NvvHsifzGPuflZwBQqGATaIy5odvoPeafWhEU3q2HlmdCu0GApSBTd259EANtEzB9KBUz
	 ZqE+HFGkBK1syD/M60CJ0ehNx0uWiQ6csG+slzREUfGOEQzZrKdt6wmvanmcja2Wv2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398395;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=G5LNK9NF0Kpr89zQ4ka9qCWhEyGTgd5dWPdm+hht/Uk=;
	b=4RWHhVUqfq9ShBd14BFn8akPlgD2a6jqu+LJp0QIqzfrAbJ7Ka6UaaGg+AASG3dVNHlA
	 5Q431U7gCd9RrxT7Ayx6UQJJhLDbNBgLHRHZJ9I19nUwMTbH67j5q6R2fMMNMUT26AXyT
	 MBTfaEi9/0Jeh5TfCBrPl+RA1lAZr1jMWCoPt5rbQpzrFfu1XgKoaFyrh37UWO+OZv4qD
	 W+411S1gdhNCZ8au8bibKyqjXuqk9RsxG9Pb49rYEqYvM7Bd9jNV60kCA4RqX1kY+gT3A
	 SwfJWpAwYyFCmOYxGZkXh6iBieFtuTum90D85LzziTRPivivqldXSwfixAHM++Z3w2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBrNpwvk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SrxXL5DI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 940DB606A33B
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:19:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 940DB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZBrNpwvk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SrxXL5DI
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG23xaP732715
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:19:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	G5LNK9NF0Kpr89zQ4ka9qCWhEyGTgd5dWPdm+hht/Uk=; b=ZBrNpwvkYe/XUD37
	ZGMkxmgLylmlzWbFXR+8t9mR6FBotHFZYQKI1EcDs77tw8FQf6ucWlAtNR/+9riv
	rItQ0N2G9Szlh2LOVRtUna3tR62B1vZkV1gD+LivQvQwJcSG/zzjw3WrO3JeQed9
	lS3iJI5GaSFD04ZWpLk9pbjj7OMVshd62c1pgyMJVPhqcEE/DVAZwpqRtYQn85Is
	b6XoTP4Q/VyKl40pARjkxqExAAJIvlzSAC+csgfgopjJK5vTRGwGMpaR5tmF/91T
	0FPzQaRc48S+XK/UoDpY7Xj/h91SBZ0co3rp5vdYZhgtVWgaggmGDkJZUa6cX6MJ
	peTDnQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjgmt7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:19:53 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so1592032a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:19:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398393; x=1798003193; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G5LNK9NF0Kpr89zQ4ka9qCWhEyGTgd5dWPdm+hht/Uk=;
        b=SrxXL5DI5WW4LakJsNqhvpg45NdosISrbCozgEZ+PdOrzAkN/dZOkoMWB1SXrkVKIS
         7ZDYTNBP7Che0QMkb5I/kN+K3RvA8+3ssM6GbjZJLGX7gGJP6q+/WVOpt+GOz8hseLbL
         CLNn9Bnbt8dzCnXDi/Iop2w62ZaCycJO2Gkn0nI6arR7VdWFSEtdMHRJJ0rI3WpjwBB0
         TjeASwODT4vgUM9NX9dSWfbLb11Oa47W/A9/R4YkMvekV8X3GymC/OOPVFMiIW952K+X
         q8xgt8QCEULBw0itEj17YBMgChlWmKJD8oGMuMkS3ImY9mLYhanCyKijCojPPUumm31k
         +CEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398393; x=1798003193;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G5LNK9NF0Kpr89zQ4ka9qCWhEyGTgd5dWPdm+hht/Uk=;
        b=WBmxJLMdhCs6pc0qunkt54dXewWwmv06T2HZijm236Kxw5/KIIRxMgYGc8H2aZGAVr
         OaLoVpgqnm4f5uZ9ZdMSs2wt5Y1ROa3borvhCbB0fWgXoy0L5Vu2Uo/imY3Hew/QJBEY
         rzXRHyFtkHVKtdL/9tM/NGRmxGqP3LhuhL0XyzTLb3U7bpoVdtybJpR30z1QjF5Sqj9y
         A2yBjjBIZnz/dLXRo1VdnfiJTe+1XgZv1bzkyr0DB/W8qy/BoAoAXPkYjKGUcCYKKilH
         aYToVT6vvDZDii57wBKUl/40a6kpbJiitZpHmibHyKQDXCPe8uUUYpgxCrHEPbVrCnVN
         Mung==
X-Forwarded-Encrypted: i=1; AL+hErHn3eyf70+DOgT0nkSTXgJFLCbdXG3q9suX3tYRMBQfUdZa8EALT/D49ANGz7APHPO9/tvXLdz+JHaxBGs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEApd0Mr1iT57Bw4lqO3NI4HBQNspPYn9jKU2XQoq1GzGqUK047
	GZXY/Svgq6gIrNsY99RuVwnTpUuvOoQZXENQ2bmP3UmkA+YYbtzQd26la0Yb8OAlrTwjKGVCMNT
	Ex8GaMlU0lRHJoUZ/rWjVz/YppMNXdNNOeBteE4H1esLo+j5e+m3uFOa7A75DglJufTs=
X-Gm-Gg: AZFdTZfIw+J6IyvwqcNVsb33xrBnbDilm2ULRQCC7wJCfui/VgDszlNGPr1w1X/pBCn
	2q4Xfh3sAVPl4Z9EqCn+yPrsuEhIi4Vdy+B+OGtCOOCjbIMUDie7GAjQhnnmojiP/07rtwp/zYp
	P8EG0loX2tLRVCPxWm+9/2KqjJqCFLMK+DT7pxqfDp3e+eAe6wkaFALq20ZE/qLkZn/8lLw/fIy
	GbNES6g0ypdFljetYbB3b6ei/LatireOUjZcY+h1UJmPsNQuRILH7b0NBlzdXhMlC0SZ9+B1C7U
	vkYTFylInunJ0zqMU2ihfTo2DGcVA0RwA68dByqmsQaxGKGht54EjEWgqQSGGjaiieDS4fRAOXN
	2AY0RGQNHT4Ym+KmNJ+/kc0Vw99R1hfOY+F/04t005/7OO6GChiMOFvYQtK4mrZNKtbM2EdCnQT
	CePENVhrtW7xVyayTeEEiBKrFmwENYjllBJkIzNm3m7WWGoNsKXw==
X-Received: by 2002:a17:90b:1dc7:b0:3b5:7d1d:883d with SMTP id 98e67ed59e1d1-3b94c9ea93amr761037a91.39.1797398393141;
        Tue, 15 Dec 2026 21:19:53 -0800 (PST)
X-Received: by 2002:a17:90b:1dc7:b0:3b5:7d1d:883d with SMTP id 98e67ed59e1d1-3b94c9ea93amr761018a91.39.1797398392621;
        Tue, 15 Dec 2026 21:19:52 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:51 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:55 +0800
Subject: [PATCH v26 5/8] coresight: etr: add a new function to retrieve the
 CTCU device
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
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-5-56c63b2edb47@oss.qualcomm.com>
References: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
In-Reply-To: <20261216-enable-byte-cntr-for-ctcu-v26-0-56c63b2edb47@oss.qualcomm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>, Mike Leach <mike.leach@arm.com>,
        James Clark <james.clark@linaro.org>, Leo Yan <leo.yan@arm.com>,
        Alexander Shishkin <alexander.shishkin@linux.intel.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Jie Gan <jie.gan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-stm32@st-md-mailman.stormreply.com
X-Mailer: b4 0.14.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398355; l=2348;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=6aRdXEKlHDlIfrZPFddCCOo1sATPSExuLAVL/zD66s0=;
 b=6o03fjXHKctSkyZYyquOEtIEv6UAQ91MpumCSZ8Icv2QZRI3Qladz+V4h4j6IxluKXZMbl0Dl
 afGy/WHkyimCjdvsXZExxI83qTShdSb4TXCvfGT7gnSy9kFDOugsG8K
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: MK0r-DcdIlbwiPuD61YaTVHJdRDUvqBX
X-Proofpoint-ORIG-GUID: MK0r-DcdIlbwiPuD61YaTVHJdRDUvqBX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX1Io7qI/smDdu
 PFPTkU2+8OQrd3/tgvgkoDS5AE3+QO3kxQF4ernhI5+IPll+IbDZ4g5UDo+/lb2m3JSVtvYePQm
 sK6NBv2c1V/GZMJsUMF30RxH5xpoL1Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX1zsCwCjfG2Qx
 LYRDEj+vMUf+/B57yRBoBay28PMPqUiIxtRf6P/JPwQIqFVkCMQx6U6gCCv5vWyoCnIqSZsGlY4
 ZvRMhOszZnjkOJis+e96QZYFPcu6G5lTC0XFfxtrj+9yw1U8Jt50JUtcmzVInyYqXdGj2nCSA6t
 7mk0uOJy3wHZE/l6flnpenHHfU1/9bZEmRgv/hL+sdEoUMD2Wg1jn/DxiBUw6nc1sD6YKvnciyL
 hShM3Dcxi9qiY6Y9b/p9W4+GJda/n1xO8oaO5WGszBg8NmOe97Smro6znlitv3/uOABT3KehSqp
 LrOder10ezWCJ93JTWpCGwgX8ChlpFEWJiGKUngDWANXJPHJPoYcFiTYst/UVODQk9HWbqwoNgL
 J20NBjV+7xXJWE3JdlpE+jsPptjdZlhBzW9axdyggSsruVwQYS2FLFR6juNSf1mv1j063DZi9ma
 +RHi+Hh/37fbD/pTyMw==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b221f79 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=FuIWbRVyn4pKkvqW11oA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020

Add tmc_etr_get_ctcu_device function to find the ptr of the
coresight_device of the CTCU device if the CTCU device is connected to
the TMC ETR device.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 24 ++++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h     |  1 +
 2 files changed, 25 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index d9073d3890a2..73310a44eec8 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -865,6 +865,30 @@ tmc_etr_get_catu_device(struct tmc_drvdata *drvdata)
 }
 EXPORT_SYMBOL_GPL(tmc_etr_get_catu_device);
 
+/*
+ * TMC ETR could be connected to a CTCU device, which can provide ATID filter
+ * and byte-cntr service. This is represented by the output port of the TMC
+ * (ETR) connected to the input port of the CTCU.
+ *
+ * Returns	: coresight_device ptr for the CTCU device if a CTCU is found.
+ *		: NULL otherwise.
+ */
+struct coresight_device *
+tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata)
+{
+	struct coresight_device *etr = drvdata->csdev;
+	union coresight_dev_subtype ctcu_subtype = {
+		.helper_subtype = CORESIGHT_DEV_SUBTYPE_HELPER_CTCU
+	};
+
+	if (!IS_ENABLED(CONFIG_CORESIGHT_CTCU))
+		return NULL;
+
+	return coresight_find_output_type(etr->pdata, CORESIGHT_DEV_TYPE_HELPER,
+					  ctcu_subtype);
+}
+EXPORT_SYMBOL_GPL(tmc_etr_get_ctcu_device);
+
 static const struct etr_buf_operations *etr_buf_ops[] = {
 	[ETR_MODE_FLAT] = &etr_flat_buf_ops,
 	[ETR_MODE_ETR_SG] = &etr_sg_buf_ops,
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index e94bd74e7c08..6fc0b136bc05 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -476,6 +476,7 @@ static inline uint32_t find_crash_tracedata_crc(struct tmc_drvdata *drvdata,
 }
 
 struct coresight_device *tmc_etr_get_catu_device(struct tmc_drvdata *drvdata);
+struct coresight_device *tmc_etr_get_ctcu_device(struct tmc_drvdata *drvdata);
 
 void tmc_etr_set_catu_ops(const struct etr_buf_operations *catu);
 void tmc_etr_remove_catu_ops(void);

-- 
2.34.1

