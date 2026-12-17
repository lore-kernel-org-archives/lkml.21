Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501874;
	b=tx0f/X9psQv1ujHKascDSNcs1BnNKjnL9QLMB8mA1lPiMcd1x0RP7UgzVW+Y3REF1OXa
	 zKuFt99mEPREQXkooPKijBtNp2GR+gZNmJXQRQVSXQTmfSQYxWMezB5XFKT45Od6H7cCb
	 JQ0Q0JsXCmV9yW/5Fdle3illw/HKLy8WjNhfPC9u80U5R3SynQWeFW3JO8SAIpcN0o/F6
	 LNogdErRgOLbEuGoiIarCV+wcgjRcTjBhWEq++zxleIcc/XalOM3iH0n3DihbS2PiVAjU
	 Rn1w8mpPGR5uKTbRIanJUdH6Sg+JGRupnanEeEZe9LquIocii8Ehbm7+Y1jZzwK6zDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501874;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EDGG3jdE0w3XzNni58YLGnJBElKe2OrL098NRnuSqNg=;
	b=OnwBOM/sm2d1g6PJYO9eXqRZSBjcx9Jn9jOovzg4f1xo//WCxBSNlLmBlonWQIv0LBc7
	 dAJLPNy2XbH0KDp6jEeNdznH6u7F8ovIOE6a1Li6vIzjxhzJDORLgqVvLptVgTiRU/ohr
	 zjrf6Tt1ovdQt/beq8Y5sCBBi/oQlktq6W7oo6dBJRdCSdSKGL9LAvKnISIOyXxIzS/Ea
	 YgbC9TewpABnO1jkdStXXcJZ4zltG0PQoyAgKb+WDK9cl6u69kAtKOyCbr/SrrnelQDIV
	 VG9MP3Nil5rx7YDKttHbbQHr4A5XK0QRXS5P8QOissUs99VQ+HortIaGONHmSJCB5dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="T9/YO5Hj";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cln863Sd;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAF72606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAF72606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T9/YO5Hj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cln863Sd
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9AUYk1013697
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EDGG3jdE0w3XzNni58YLGnJBElKe2OrL098NRnuSqNg=; b=T9/YO5HjqZcCL68H
	tjywCdvYXe0MJU7zNgpbomoeS6iNzxe7Frq5GHQSscDET0XyKXDFbbrR//1bUXgZ
	fX3aoWogU9bRIRDjhk15McGHXo6FiCckin9lg+aAYRBAGu2Zk+BZPQ6TpVahhUjA
	7z0R2ifE/zDuNki/dLHh/RkTDotd8iEVG6VYD34jXRcPnvUI8456JRSHwmYAvJqY
	BCdzPh58lsqfx3xQP3wdWKJybcemmiQOLQLTFR43Gaqy4GZj0WirdSum0M5wEOUF
	tkOSUjKD1VGAdaXhuCoGbWkp16qQg8iClvGaKNilDhgFMsAE6gYRQvncqvpU98rd
	jdAUTw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmcveg72c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:33 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f53a47041bso5384385ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:04:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501872; x=1798106672; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EDGG3jdE0w3XzNni58YLGnJBElKe2OrL098NRnuSqNg=;
        b=Cln863Sd07X+VPKFkPFjatLkK+ftTna+58zWZf1kW3qaatM5ZtB/L7bYcjO/vIcLxZ
         nzuKQJGnQuVCLB5DtZ+fBSZz/WR9zjaaDCbeLNlsEooUOVp3HSiSI4rKeNOMGcU/gvLd
         +2XUeamNslkJPYpkBaJXKR83SatDx7vaKLKoiAlqkEGLjPPb8hBaqxHsMrdV7bwcCKpI
         BSveDCUv2CcKq6G09zAwrQph8PHqXS9q9AGTwcy8QsLCalQFRcwmAgsH9B4Jn38nx+CI
         4g6cHLUBzJnDgVItrTWXSH9ZFWZhk72HKlVRRSngjIqwdINlwhnp7MkbXYX2WGoUZRY1
         AJ5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501872; x=1798106672;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EDGG3jdE0w3XzNni58YLGnJBElKe2OrL098NRnuSqNg=;
        b=MFmuT2HI2bZGLBcSl7eT2HfvH1zLKzIID/CoJJBZ58+LdHCVJsHWxgL+aakPVmsSX+
         AYXVVkHCZ8lHvDwOU14kjBSQRBagJRDB5jTbEeL/b6KrFyhnssyXHI0RAWesYkVph1/F
         7OjhRK4F6F9UeZPwTYHag31REw7g4NlC8HVKfq3ilA+YNToIFiVrfeHaFHikenl0uu+u
         ZLYVAHHi1avHrvyFY0FjI4ZpuXyZSS08lNbLWTO+dLMCQasOnzCCQL6TBYVnFBVnfFKZ
         rItxeuC9bRc75rmZICso4Xem1aWF+rD7WjSiNY0i5DsuCEaw/n+gJzoh9MnEMHFA2peI
         bHPA==
X-Forwarded-Encrypted: i=1; AL+hErENF8CRAZAF2BMamOi5XmmFby9wytnGWsZp3DZBHG6e6C/tatmASvtSphUwYOuSA+XKmExecFRd5RyvXDw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGN+BgYrDcif+jWM0zZ8LyfFTgd3sr/FUYsxm4PJum0zx63Oadl
	3wjFbV2G5lTgFUj4YdbtR+vozQflVwraXnxCq21HkiHWdnvWV2JA533/OcNX0W1NOl3bE4SITTB
	JnQ2B43OasT+uOZDsyaDLLsYhi8RLoVnKcj/XbRavW3R8/otfRJdUVCwh+SJbaewYwVI=
X-Gm-Gg: AZFdTZc9/0jjgUW6jzHit21eUVXSxCeEmIEH/W/+Hv3+k+hXM8wyXHhynwMRc5Ktfd9
	Jtdv7tQGDFGBEHY6XLcSrDx1B+fPJrGQXWKf5J3WTYVxFqNOO/i4lRpcNURuf2Gr/fQGQCgQrnD
	OMjjjIDExHU1ql0zINbXZtXbcxv3dyuvJgnvgC1m1L3Z9gTkUdWES8JxYC+bUquoG1KI+qSzlFh
	cfjf6OfLc+9eeuzOJxG8o9mK3+MSywla08mJg7AMKF8aElwI5gnWdIGS0ii3BMTgg1c7WqLK/lR
	FwdRzYKUguwRmDZmdxw7kYAunQMrcwuyj7sxNlpopnHD4QHsjnmQQGdQe2rCIEJJyWHRf+mrLfN
	/iBT70m4wfk1kvKcJk3yxCkcqlcBXUfB7KwowS3lKp/8VzZOed/nciEwXOgAY7kYea96m6EZy6K
	3JDfJul8TyyPt5LaNtv73UPrxsn9g+Y+kyJwpQFVUHw/cDDy0WhQ==
X-Received: by 2002:a17:903:2ac4:b0:2f5:3332:7be3 with SMTP id d9443c01a7336-2f5488dc8b0mr12922035ad.6.1797501872479;
        Thu, 17 Dec 2026 02:04:32 -0800 (PST)
X-Received: by 2002:a17:903:2ac4:b0:2f5:3332:7be3 with SMTP id d9443c01a7336-2f5488dc8b0mr12921685ad.6.1797501871983;
        Thu, 17 Dec 2026 02:04:31 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:31 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:28 +0800
Subject: [PATCH v27 5/8] coresight: etr: add a new function to retrieve the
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
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-5-a74e60dc9011@oss.qualcomm.com>
References: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
In-Reply-To: <20261217-enable-byte-cntr-for-ctcu-v27-0-a74e60dc9011@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501832; l=2348;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=4lXN3qezWhtj9uVELdB0aePAbtZvzrbWMQz7/yskOeA=;
 b=0bH34ytsY5L/1Or72fpI85oHiA2xgrd34YCHR7IGCMeSfAzURHQxksQn0En6y00vfVc+/X3AT
 qxcABR0rYWlCfnZYefqonArMLbNqU6jROnmUuJlk20lLNgTxi0oQAZt
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX+7lFcBAWMmUR
 TahvMaX70GD1VX9NzSSivrJ+EtO61FA7fzUc53WDRhSADwPR6/urLRJCQ6udvk/t60Bj9rA0lJV
 XZtd7Aa0dYN1qP/Pyk1kpMtPeFAHa4o=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX1CKayFAJfLEF
 OKdemBXudY+9DsRRPErtg9dy2gap/yjJ4fBUXyeLdqKHNLZbSzSfgzIseSc1aBSdy8lqPm7P7yx
 fU8dphJLqWh91EMkdhCH2hqOoVpq9S6X4W8Ig0mmiDAZP/OMq5pfV8z8EHtR8z1Comj6SeuzIGE
 9s1IQbtyN9C4epHd6oPar3hy0MI+bAlpTXplKMkag2T3URx174/9KlTMe5NrLUqJkM1+x1nu+LF
 j4mjLHLjolCbgEsISS66Wf0/buIDrmke7pXnmhB0VaLR1A190+yhNBdLTZy4mBWToCl82wp/wmI
 EEc077fqgVML8r1hVzJnZBFNc4nNfCOuT6IiEnkZqptWe6vqAPjs/pEzn3PH8itfjUTt0W9TM0T
 bhMh6HDs0BCUM8asDOgSZkxHn3JEQ7Cke0aikboTFeQsGM3BbuhTk1QUmNVFJNzPvvLn7LYRaj2
 /xmBbqBfhft3jHBenGg==
X-Authority-Analysis: v=2.4 cv=TpNzFzXh c=1 sm=1 tr=0 ts=6b23b3b1 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=FuIWbRVyn4pKkvqW11oA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: xZGu-2o0TQyWlR0sNtOcofxyS_C6WkT2
X-Proofpoint-ORIG-GUID: xZGu-2o0TQyWlR0sNtOcofxyS_C6WkT2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 impostorscore=0 malwarescore=0 adultscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170039

Add tmc_etr_get_ctcu_device function to find the ptr of the
coresight_device of the CTCU device if the CTCU device is connected to
the TMC ETR device.

Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-etr.c | 24 ++++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-tmc.h     |  1 +
 2 files changed, 25 insertions(+)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-etr.c b/drivers/hwtracing/coresight/coresight-tmc-etr.c
index 12384109fbda..569616f22999 100644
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

