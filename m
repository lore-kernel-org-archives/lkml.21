Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398377;
	b=XQHQi80nvDTeC3UA5C40k2CWSqNetMpwpDPzGjJuFWFgV3X3XbGN6Egce9cCQa6+wuB+
	 5pfxoiTSW626bk0dTr31bAo7/PZ/Ml4ult00nhVYTLf/qNCb4nWeAyDc/2JlHCMzECaB0
	 TGcMZvwE2It//YSC4tAZcb5Dk0ClLUWBL/fvDLDfz5A2DKTQpe7Qa+u63LOKwtApDRHz9
	 RxCUPHGPaRW4YrjnQmUzO3q5R0xzl6P9N6Oi49AZWd2XQeLCx8/gcgejrqqXc6jhFQxEV
	 mE6f/+AQhw/Fh1CsNEyP6p38bJWtjQT3WXuN6U2axBRY95qcYskKZYGkCZPyp4tujsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398377;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0HQ2GtmNYE0NwhFOiFQVMXFblXqFWP8a6dB7JDxRDaU=;
	b=jK5aweywtQQbBaXhkqkXehVIvP2WQ3+R3OLP1HsAXuwmhTx7RIe93HOgCaK/uA02J3Kn
	 WY1SohwUlbFuLm4yYDIu2RlFxOsjOm4ZF68xhVHeC3YYebbFReVrZO8mQeexSCAm39ilR
	 y5z6AMDqW7nf7kWMydzGWYH6RWApADOiXWA70el9MJhMvmDHnefeCnfRKOPU+MiCanp7S
	 nMKfE4BJdtBIGdPeNIh10Qep5NowS5Md4iyckcls2RLy20aL87OJtWEAEH/cPxwjs3YUY
	 CVMa0G5HvPwUtvfSWVbo6ezIY2c36vwjBcPWY7dvvcaO4ULFkRVim2rl2SfCjoRXJ5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lJG3CL3A;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D5GbnldK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B30A606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B30A606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lJG3CL3A;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D5GbnldK
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1bMQ62549625
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:19:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0HQ2GtmNYE0NwhFOiFQVMXFblXqFWP8a6dB7JDxRDaU=; b=lJG3CL3AzvAnpEs5
	wVEwaXIJftVcADtp4R43hUEXNb9IZAi9CDW+/YCz4oPZVuYWB+MqX6J8MONDNNHA
	SugN7CCwAPW70Z3XEV7bYGe8pKyve+5LOFBG8Enljhj95o5Fug2tpEHtRv1rThQ0
	/C/Qx/MqNoI50KubF/xBWrPdjElUT/gO+qvP5ESOldPFfwmkZOBl35jfbK9fe0L/
	akp+5Dfc/6WPpE2lAz+30xEg5UaV9sHNoEeabJX4/BBLTp779Tf721BSTtsJWZhI
	nbUWMRdiDVxTypJxskPscGyGKp4OmY464YkGfScCP2jFIWSs+ELnR7xnGegUoLdn
	5zXGrw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh0uby-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:19:36 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso1528858a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 21:19:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797398376; x=1798003176; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0HQ2GtmNYE0NwhFOiFQVMXFblXqFWP8a6dB7JDxRDaU=;
        b=D5GbnldKJUaAuUtx8p7HUYN/1X0NZ53oWOd9UIMEkxME3U/eFNtQXCvQgt7odGfoSs
         aXQPC7vwcS72mS2igYGIjzBp9L/1S11JS1biMaDT8oN90DMAzNbg3myVRsky3CUi2/cd
         YE6sckMcb4V1c+tKy9HJvp5/sHwA68TLZbhEA62Tz35320EsDpyVu8HAJQD+AIUWukwA
         2HwzpYXte6l8ciLmQRWM0oxZZEmrArgNk4g2CfTncPTwU/9/wZBaY1yABXpKTWHy3MF+
         NDnt7CxKGUH8W50+Y/OOhec9vKwyGT+gQyfMLF0UN0rKsGT8RtLuDdv0aACbRYSQmu7s
         A5wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797398376; x=1798003176;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HQ2GtmNYE0NwhFOiFQVMXFblXqFWP8a6dB7JDxRDaU=;
        b=P/cxbloVo8EZTCmiPl36vAAIO/16HkVK0D/i8QbU1KYp2AodKA5R8itjntn5ihkJ1j
         MC36tK34BY0Rg8H1YDnimCsHI/Am2LcX+KJ6x1NRo2NZE2F7fEDvbNscULX5J1goeDs9
         VBIBH1MSSPpLSwv2kyC+XcxaIFSZcuaSy0zVtblNw0zChH4xg4T1RQ3o1Ogw9sWFe6PT
         kUFvxl1FDSNpjbg/jHWd4SHx7Z+5ebWbPiMyY2ONYinbW2WtxR+nKC2sSLBQMnrR+/SX
         w6m7KzBNkkc4qCMQG+KubOuNpA33zmfY9TamvmcTeogEW9yjof2E/4g9/hSE9KPkX/vc
         pmBQ==
X-Forwarded-Encrypted: i=1; AL+hErGnPLNBiJ9bfy25vZayt2Tkkecm5akjZAir2sjdRXSeUXLxIZA7aqFdxFEjxxzUUYOba3+8QqX7o6xYaR8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZOuYcosyjHWJmnam4aYfX0rNFPDIhkBBNn+z/+ZIGm+WFhzAb
	scYMcMMAkIQwRmo2CZvg05/N3pFQicDtK3y/q4xdA81zgR1A+l6q2jH/ThCSFvmtTe4S7RLg7ba
	HR2+W+fzUQqOBql2ibBNpydm8cEiuR9SutIQvHO2MqMfwYm0EjC2yVIsLSkGUDd2ij3kTKn/dss
	Y=
X-Gm-Gg: AZFdTZdnoUHK0b0b9MEH5txLc4ZZCqeb9snaudh66W327qPF+H76cBwKdv0/99Yh5uZ
	BeiPaGC2qrn6N51ttX31xizpobDTx1Vh61aakTvCOQ9mLIagKmSZxMvbQPFoFRdm/zSoY3wOcsy
	bbp94aUCsy8psmx39ELN5i6nM3Rt5Q/XtwZSsZakN1KaVbn3tl0/DQOVwewh1jz9Psak72CuJDn
	KoIfnR0Y0CPsqMkgCRNHKPTm+bc77Z3RVcqtm1t8qFTbfsQkcNBkZlejOSLIiqgT+nJ37jukvIh
	Ui4a2IOCg9qyuTskMlzMdS8Z/aVM1OYacaYKbhd1AIwpjKTbktgpR/SmnXbEjKhmfa2dxpp4dtp
	wC1D2pYJplqhXPdOx/9sIiZ7q3tlEUlwlFzkHMt4VCpA7oq1JNTTfW30VLMsBCNStDV5NQMjGSk
	B7ZUdO7d8ZfVlndjnNl8T2S/4Kn+o89ifhGEZsS4ZKNnRpicu4eA==
X-Received: by 2002:a17:90b:33ca:b0:3b8:bc57:37b6 with SMTP id 98e67ed59e1d1-3b94ca6ec53mr901888a91.65.1797398375436;
        Tue, 15 Dec 2026 21:19:35 -0800 (PST)
X-Received: by 2002:a17:90b:33ca:b0:3b8:bc57:37b6 with SMTP id 98e67ed59e1d1-3b94ca6ec53mr901872a91.65.1797398374798;
        Tue, 15 Dec 2026 21:19:34 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b9a35csm6998323a91.0.2026.12.15.21.19.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 21:19:34 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:18:52 +0800
Subject: [PATCH v26 2/8] coresight: tmc: add create/clean functions for
 etr_buf_list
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
Message-Id: <20261216-enable-byte-cntr-for-ctcu-v26-2-56c63b2edb47@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797398354; l=11459;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=s4crGCpXF4sf2+elgOQIGdue0hTRhVgIAAghFwd12yU=;
 b=KhmFnI2wXfTW6XewwuPHhJ6NG8kYZZ9hr3aD8A69lVQFH7YsGRBVbZE3ucrXT41x+2EsOekh4
 /T1Drxz63khDAQaGnUxpPqBR4cOn5MEpeg67Tcm0jWEe7XLS4yYHZS/
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-GUID: n30XXo-IzAyqctVHEKygd5D9cCHF_a24
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b221f68 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=OORY7ou7Mq13ynqxED8A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: n30XXo-IzAyqctVHEKygd5D9cCHF_a24
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX1m3Q96MWwyv+
 EfonA05N5SdUOwPTyUR/DGR3eOu9CmOJJ2/10q4SOvmU4QgHrs/W0aKtauXvsw1kwBb4Hs8sQw2
 HekplEiAGHMMhjGBnFpzVraTor+4CsY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyMCBTYWx0ZWRfX2h9nB6X2b1Ru
 a84B9YEhhCbsftjGMy78vddfQB6epNRbpArbtBDBTpJaa7ta9lmLvARwemXHyUUAgTmnOPY+8hJ
 5TgJRxvpQ3shTow0N6klH7K0AW4V7+0OdnG/EJGIrviYMPyfKY01nODBINwYyHkaM0Qz9BKYL/z
 FhnlG8S4wriXtfUucalVSG/wji8JTKKh72eUmmqxGUYueif41EANZ3eaWx6BJZUIxZxsgPpAh/S
 zjjGBrJ4MSE3Xi2+KFDwXBb6T14+mRd3y8IEnewv94WUO61clOly9hJbeags2zJXj76BCv86GF5
 cJK0In1q+NwxiPf5NxDoKItT5WOEtJkdls2N00xLewZQ87yd6H83IOgFa1JoQLx4pLnM8YTRPmJ
 xvYs7xHVdb9feGuYhi7+Ba/TSQZI5PjXBTetxgEHTvkp2IPqsQrsuPgk0w2cgy+P6Rv3159FPwk
 Tr4REs4VvkmDIFXaJ4w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160020

Introduce functions for creating and inserting or removing the
etr_buf_node to/from the etr_buf_list.

The byte-cntr functionality requires two etr_buf to receive trace data.
The active etr_buf collects the trace data from source device, while the
byte-cntr reading function accesses the deactivated etr_buf after it
has been filled and synced, transferring data to the userspace.

Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c |   1 +
 drivers/hwtracing/coresight/coresight-tmc-etr.c  | 206 ++++++++++++++++++++++-
 drivers/hwtracing/coresight/coresight-tmc.h      |  20 +++
 3 files changed, 225 insertions(+), 2 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index 0ef4b817b297..dcb2103bdecb 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -835,6 +835,7 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		idr_init(&drvdata->idr);
 		mutex_init(&drvdata->idr_mutex);
 		dev_list = "tmc_etr";
+		INIT_LIST_HEAD(&drvdata->etr_buf_list);
 		break;
 	case TMC_CONFIG_TYPE_ETF:
 		desc.groups = coresight_etf_groups;
diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 361a433e6f0c..c32cec14477d 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-etr.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-etr.c
@@ -1268,7 +1268,9 @@ static struct etr_buf *tmc_etr_get_sysfs_buffer(struct coresight_device *csdev)
 		raw_spin_lock_irqsave(&drvdata->spinlock, flags);
 	}
 
-	if (drvdata->reading || coresight_get_mode(csdev) == CS_MODE_PERF) {
+	/* The sysfs_buf is owned by the etr_buf_list, don't replace it */
+	if (drvdata->reading || coresight_get_mode(csdev) == CS_MODE_PERF ||
+	    !list_empty(&drvdata->etr_buf_list)) {
 		ret = -EBUSY;
 		goto out;
 	}
@@ -1918,6 +1920,205 @@ const struct coresight_ops tmc_etr_cs_ops = {
 	.panic_ops	= &tmc_etr_sync_ops,
 };
 
+/* Free the buffers owned by the nodes of a list, and the array of the nodes */
+static void tmc_etr_free_buf_nodes(struct list_head *head,
+				   struct etr_buf_node *nodes)
+{
+	struct etr_buf_node *nd, *next;
+
+	list_for_each_entry_safe(nd, next, head, link) {
+		list_del(&nd->link);
+		/* The buffer is NULL if the node doesn't own one, which is ignored */
+		tmc_etr_free_sysfs_buf(nd->sysfs_buf);
+	}
+	kfree(nodes);
+}
+
+/**
+ * tmc_clean_etr_buf_list - clean the etr_buf_list.
+ * @drvdata:	driver data of the TMC device.
+ *
+ * Remove all nodes from @drvdata->etr_buf_list and free their buffers.
+ * If a node holds the live sysfs_buf and the sink is enabled in sysfs mode, the
+ * node is removed but the buffer is not freed; ownership stays with
+ * drvdata->sysfs_buf.
+ *
+ * Locking: must not be called with @drvdata->spinlock held. The spinlock is
+ * taken internally to serialise the @drvdata->sysfs_buf accesses and the
+ * removal of the nodes against the ETR sink enable/disable paths and the
+ * generic sysfs read. There must be only one owner of the list at a time.
+ * Must be called from process context: buffers are freed with the lock
+ * released.
+ */
+void tmc_clean_etr_buf_list(struct tmc_drvdata *drvdata)
+{
+	struct etr_buf_node *nd, *next, *nodes;
+	LIST_HEAD(free_list);
+	unsigned long flags;
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	list_for_each_entry_safe(nd, next, &drvdata->etr_buf_list, link) {
+		if (nd->sysfs_buf == drvdata->sysfs_buf) {
+			if (coresight_get_mode(drvdata->csdev) == CS_MODE_SYSFS)
+				/*
+				 * The sink is still enabled in sysfs mode. Keep
+				 * the live buffer owned by drvdata->sysfs_buf
+				 * and only drop the list's reference to it.
+				 */
+				nd->sysfs_buf = NULL;
+			else
+				/* Free the buffer below through nd->sysfs_buf */
+				drvdata->sysfs_buf = NULL;
+		}
+		list_move_tail(&nd->link, &free_list);
+	}
+	nodes = drvdata->etr_buf_nodes;
+	drvdata->etr_buf_nodes = NULL;
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+
+	/* Free the buffers and the nodes out of the lock */
+	tmc_etr_free_buf_nodes(&free_list, nodes);
+}
+EXPORT_SYMBOL_GPL(tmc_clean_etr_buf_list);
+
+/*
+ * Check whether the live sysfs_buf can be wrapped into the etr_buf_list.
+ * Must be called with @drvdata->spinlock held.
+ */
+static int tmc_etr_check_live_buf(struct tmc_drvdata *drvdata)
+{
+	/*
+	 * The sysfs_buf is in use by a sysfs read session, or the list is owned
+	 * by another session.
+	 */
+	if (drvdata->reading || !list_empty(&drvdata->etr_buf_list))
+		return -EBUSY;
+
+	/*
+	 * The sink enable path reuses or frees the sysfs_buf of a sink which
+	 * isn't enabled, so only wrap it while the sink is enabled in sysfs mode.
+	 * The mode of the buffer may have been changed since the sink was enabled.
+	 */
+	if (coresight_get_mode(drvdata->csdev) != CS_MODE_SYSFS ||
+	    !drvdata->sysfs_buf || drvdata->sysfs_buf->mode == ETR_MODE_RESRV ||
+	    drvdata->sysfs_buf->mode == ETR_MODE_CATU)
+		return -EINVAL;
+
+	return 0;
+}
+
+/**
+ * tmc_create_etr_buf_list - create a list to manage the etr_buf_node.
+ * @drvdata:	driver data of the TMC device.
+ * @num_nodes:	number of nodes want to create with the list.
+ *
+ * The nodes are allocated at once and the buffers are allocated first, and
+ * added to the list in one critical section once the state of the sink is
+ * checked again, so @drvdata is not touched on failure. The live sysfs_buf of
+ * the sink is wrapped into the first node to preserve the captured trace data,
+ * and the buffers are allocated with the size of it.
+ *
+ * Locking: must not be called with @drvdata->spinlock held. The spinlock is
+ * taken internally to serialise the @drvdata->sysfs_buf accesses and every
+ * update of @drvdata->etr_buf_list against the ETR sink enable/disable paths
+ * and the generic sysfs read. There must be only one owner of the list at a
+ * time. Must be called from process context: buffers and nodes are allocated
+ * with the lock released.
+ *
+ * Return: 0 upon success, else the error number: -EBUSY if a generic sysfs
+ * read is in progress or the list exists, -EINVAL if the sink is not enabled
+ * in sysfs mode, its buffer was replaced or a buffer is of the reserved or the
+ * CATU buffer mode, or the error of the allocation.
+ */
+int tmc_create_etr_buf_list(struct tmc_drvdata *drvdata, int num_nodes)
+{
+	struct etr_buf_node *nodes;
+	struct etr_buf *sysfs_buf;
+	enum etr_mode etr_mode;
+	LIST_HEAD(new_list);
+	unsigned long flags;
+	size_t size;
+	int i, ret;
+
+	/* We don't need a list if there is only one node */
+	if (num_nodes < 2)
+		return -EINVAL;
+
+	/*
+	 * All the etr_buf of the reserved mode are mapped to the same reserved
+	 * region, and the CATU only translates the etr_buf of the CATU mode it
+	 * is enabled with when the path is enabled, so neither can be used as
+	 * separate buffers of the list.
+	 */
+	etr_mode = READ_ONCE(drvdata->etr_mode);
+	if (etr_mode == ETR_MODE_RESRV || etr_mode == ETR_MODE_CATU)
+		return -EINVAL;
+
+	/* Keep the buffers of the list in the size of the live one */
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	ret = tmc_etr_check_live_buf(drvdata);
+	if (!ret)
+		size = drvdata->sysfs_buf->size;
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+	if (ret)
+		return ret;
+
+	/* We know the number of the nodes, allocate them at once */
+	nodes = kzalloc_objs(*nodes, num_nodes, GFP_KERNEL);
+	if (!nodes)
+		return -ENOMEM;
+
+	for (i = 0; i < num_nodes; i++) {
+		nodes[i].free = true;
+		list_add_tail(&nodes[i].link, &new_list);
+	}
+
+	/* The first node is for the live sysfs_buf */
+	for (i = 1; i < num_nodes; i++) {
+		/* Allocate the buffer with the lock released */
+		sysfs_buf = tmc_alloc_etr_buf(drvdata, size, 0, cpu_to_node(0), NULL);
+		if (IS_ERR(sysfs_buf)) {
+			ret = PTR_ERR(sysfs_buf);
+			goto err_free;
+		}
+
+		nodes[i].sysfs_buf = sysfs_buf;
+		/*
+		 * The buffer mode may have been changed, or the CATU mode may
+		 * have been used as a fallback.
+		 */
+		if (sysfs_buf->mode == ETR_MODE_RESRV ||
+		    sysfs_buf->mode == ETR_MODE_CATU) {
+			ret = -EINVAL;
+			goto err_free;
+		}
+	}
+
+	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
+	/* The sink may have been disabled or its buffer replaced meanwhile */
+	ret = tmc_etr_check_live_buf(drvdata);
+	if (!ret && drvdata->sysfs_buf->size != size)
+		ret = -EINVAL;
+	if (ret)
+		goto err_unlock;
+
+	nodes[0].sysfs_buf = drvdata->sysfs_buf;
+	nodes[0].free = false;
+	list_splice_tail_init(&new_list, &drvdata->etr_buf_list);
+	drvdata->etr_buf_nodes = nodes;
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+
+	return 0;
+
+err_unlock:
+	raw_spin_unlock_irqrestore(&drvdata->spinlock, flags);
+err_free:
+	tmc_etr_free_buf_nodes(&new_list, nodes);
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(tmc_create_etr_buf_list);
+
 int tmc_read_prepare_etr(struct tmc_drvdata *drvdata)
 {
 	int ret = 0;
@@ -1928,7 +2129,8 @@ int tmc_read_prepare_etr(struct tmc_drvdata *drvdata)
 		return -EINVAL;
 
 	raw_spin_lock_irqsave(&drvdata->spinlock, flags);
-	if (drvdata->reading) {
+	/* The sysfs_buf is owned by the etr_buf_list */
+	if (drvdata->reading || !list_empty(&drvdata->etr_buf_list)) {
 		ret = -EBUSY;
 		goto out;
 	}
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index 319a354ede9f..ff2dbd85415e 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -208,6 +208,20 @@ struct tmc_resrv_buf {
 	s64		len;
 };
 
+/**
+ * struct etr_buf_node - node of the etr_buf_list
+ * @sysfs_buf:	Allocated sysfs_buf.
+ * @free:	Indicates whether the buffer is free to choose.
+ * @pos:	Offset to the start of the buffer.
+ * @link:	list_head of the node.
+ */
+struct etr_buf_node {
+	struct etr_buf		*sysfs_buf;
+	bool			free;
+	loff_t			pos;
+	struct list_head	link;
+};
+
 /**
  * struct tmc_drvdata - specifics associated to an TMC component
  * @atclk:	optional clock for the core parts of the TMC.
@@ -245,6 +259,8 @@ struct tmc_resrv_buf {
  *		(after crash) by default.
  * @crash_mdata: Reserved memory for storing tmc crash metadata.
  *		 Used by ETR/ETF.
+ * @etr_buf_list: List that is used to manage allocated etr_buf.
+ * @etr_buf_nodes: Array of the nodes of @etr_buf_list, allocated at once.
  */
 struct tmc_drvdata {
 	struct clk		*atclk;
@@ -275,6 +291,8 @@ struct tmc_drvdata {
 	struct etr_buf		*perf_buf;
 	struct tmc_resrv_buf	resrv_buf;
 	struct tmc_resrv_buf	crash_mdata;
+	struct list_head        etr_buf_list;
+	struct etr_buf_node	*etr_buf_nodes;
 };
 
 struct etr_buf_operations {
@@ -447,5 +465,7 @@ struct etr_buf *tmc_etr_get_buffer(struct coresight_device *csdev,
 				   enum cs_mode mode,
 				   struct coresight_path *path);
 extern const struct attribute_group coresight_etr_group;
+void tmc_clean_etr_buf_list(struct tmc_drvdata *drvdata);
+int tmc_create_etr_buf_list(struct tmc_drvdata *drvdata, int num_nodes);
 
 #endif

-- 
2.34.1

