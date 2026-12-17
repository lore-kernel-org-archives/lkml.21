Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797501869;
	b=36Ki8YfSCC5aOx69zAD+bXnK85T4XqJ/rFj+tU44OpL0rS4/70nQN8NVVidJgv7aW/Z+
	 sr2OUBVUcSUq5vrE6u4IrkM0LhktFtwWsWBPrMDEQK+E/dhwnjxe0JxpW1dCRwKl9Uwzd
	 WKInnrEqQQVQL8RqLLfae3H+cXyrT9/vWfF+axAh+lYtGmtBPeoHS8esWy70hiy5xLkUK
	 tSb2tD23UvZWb08Y5/9kAAdKuNRWwPOsLXDELk3OQxsoEYL4mVEIhK8aDpZw9eNcmS5xj
	 5GapEPgDqmtUYgNO1jFV0HwaTfSXrjd05IklDyT2TZmHpo4wDaLNxWahuK5xqmyNq0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797501869;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
	b=3xDPoXMlwjW+DNyNIAaSDyH6y8BNr6JOHZ7Z3H5WwEoItc7scabau2m4TiSlIEfMbLNo
	 OF2zDbMqGJoDnbuozF2+UNg/Lg1B8petNl9lziTWLgYoVPv10gFp7j7SwYTc5uj8b2eD2
	 JYo7m2YxPYV8GoCjoJgBE+PhlVooqWR3MuIWa2hCb4UyB147lqTxOqUYkjO8698Jc/3BA
	 6SllJL0pCFgAT2XWS0gluyeYnZ9L6Ys6J97qQGpWmI1exi99zN0q8vXNh89MVdd54vHJO
	 oe43irhe9wlukk8HdPXckfm1OmuYhqEE+E2oP+9y67enULnqESbx2aDoqF3aDSF7KwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="YX/qjtAG";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ALSvWD5A;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 852C6606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 852C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YX/qjtAG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ALSvWD5A
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7blFJ1417609
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=; b=YX/qjtAGKjP27KCZ
	cu9t2IxVydpSqIoASHbPFXeqEOjyPORhGRKSrjO+1jXhRJHM3Qj/2CV/ESV4gl04
	t6TbnMzU1qMNP6CmoMRtrAyE/g0ZL5GvuRXg0aDQ078hEjgjD+RQ6BlymtXTnNoY
	EC9bFa+Q2EXwkS1ODOmX+XsBi5D4Tyd2yo904dYexXKs8bMtSYS7DQLRNyBaO18Y
	xKDlUo3Z3wt62Kx3pApiRpu2WukdaT73v6yOLvL+EZYlJmp0KaAQ3wtUTxU6JAI0
	Dn+k1lp+21YKlsZNOFp9pXKYonfTohZRLB7cbZt83EKJQQmlxEUygFmSDzB29PKm
	XmEGnA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxs2br-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:04:27 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f53a47041bso5383605ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797501866; x=1798106666; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
        b=ALSvWD5AwwyM0vMBy32OaG/V4opPJxkhZFdd8mcrqlX7+rTDfY2dEtZ7vXQuOfEUoS
         MOTGmtoMKEez+Sum4cq+wd6PQOzd2XCLYNo3UrW/CHy6uv9j/nCK3jP1uvgWRl8i57Lf
         W7uXPDaGN4ahEGvBDRcGzIbgWRv1ywG1Qi0j8/qbNISDusthljd/DAqaLCKbzH87FENZ
         TQtJ0eFbSFxt2zE5+6qjkBKGfGf2AMGsH9Ewckqo1pytY/EvLHVE65f1YFKCq5E40/l5
         +k3Xs11jF03NTVeNgvKgF3sKRHTvy9haNrtBeA9R84JYZ/B3sKwEKKFN5VTqBhHs3XgN
         85dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797501866; x=1798106666;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
        b=f4wj6cHkrWo/UOHco1G060gLLQqo6CY01WRixPeo7AsgAh3gyLS5wk53Z7u5DrFXMz
         Zbugw2d84Jn1kvwz3bvrLRZWWjXwp9lZhK9d7+SI0fkz4GfuPeJ96K4n1U/C2yN0w4e8
         LdSXQDgeT5W6DgimHFuIXpP7nj/QmEGNrz7C+BL1DmghJ/F+kg3iwxqzmtroKWJ5cZH/
         1NU8ooAoYrB1nLxaH19wS0YoC/2OPjlhg48gdOk6sOZTUqR9LwbM2ZuijGsNzFdjxtiQ
         qYfl8vykW2QZeLYsvARRxOxSgHfIh2amJ4kteAXU+KNFNalhSaQ6T7FubzIHNpZsSiPc
         R+7Q==
X-Forwarded-Encrypted: i=1; AL+hErFoOhSH6D239mflZxQWb7gLSoF1b1rcSm3OBw/qa+iHgc3uBQXvvWKTg2GgaU4gkFv/9YOnVOax4AgaCts=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtOiF+1tIz7cUy5NPIxunQDxwT7hO2ONRiGfA30t+CJFO9K37O
	EYurYN+oIepB22veV7KZXrnlGqieXtt4X+Y7Xl8SsKgfdqVhq4bUegJkZuaGx2HXiLR/cuELVOd
	nZdzNIn7SYwvt1YuB5KdR5prEQPTQpu6nz8OSvGMn3S+hXe7trznR8hWG36ApRNF4XIo=
X-Gm-Gg: AZFdTZc8G/ZjshWDGhQ4Z3X1cqJ6dibHbFHjUyDsYd3mJMkondy6wn9YTYBr6w2F1SU
	52gIf+lrrOo/SbBPUJfAkoHDUtpg+YLrsmy3KuJ/yT238N4tIQFL0JgeqhdneIa5bZaI9oIG/ku
	WgTPkBLzzP8ZWXFsqDeSkXEOjK8OhMXpv/PxHv4ndkPV/NqG0M6Ox4SlniJ6Az042xJKu7Yw3OU
	K4zevK78UGzqZVXXYYxchkmjWqX7dXX1LGsOxXMaugq4Yk7HR4MRdsbVfwtvBpg+4UImgZ8m2Gl
	QeH1mj4le9foGsQUU/lPwBuIfX69LyS1wmHGMqMoBGGrZcrXF7dK7klVfasqRJHtCXrnqEhp2KR
	gqkj5ohngt0FR27O4kxAR6ZIbN3STbvCTIizfuc9jFImf9/tPYB/EzrJaGH7LMlBJjnryPNox9V
	VAzvPsn2+anUcdy5IqhBOJ7zvu121DdE9xphqDjWveFgWuCGTCMw==
X-Received: by 2002:a17:903:1b30:b0:2f5:29b3:c94b with SMTP id d9443c01a7336-2f548b71fa1mr12478625ad.33.1797501866356;
        Thu, 17 Dec 2026 02:04:26 -0800 (PST)
X-Received: by 2002:a17:903:1b30:b0:2f5:29b3:c94b with SMTP id d9443c01a7336-2f548b71fa1mr12478115ad.33.1797501865874;
        Thu, 17 Dec 2026 02:04:25 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5095e3e88sm71826335ad.9.2026.12.17.02.04.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:04:25 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:03:27 +0800
Subject: [PATCH v27 4/8] coresight: tmc: introduce tmc_sysfs_ops to wrap
 sysfs read operations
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
Message-Id: <20261217-enable-byte-cntr-for-ctcu-v27-4-a74e60dc9011@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797501831; l=5211;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=inTNJg52AGH1yCfqqM45yewvij+1TaniKG/ZQDwMJYU=;
 b=/YrchwZ8Dchng844NyE6V09OjHbUNPqvmJLTxy8PKHA3sQLb6BTucj4CgNzu+6aewJvb93ywR
 GtKLWyad4RRCqBiu1ShzsU4QjkEFwEdh5I6Dk2Ou0zRnEI3Fkin0g6L
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b23b3ab cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=ia3uihG--C1vaqsH_ucA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: At6ZA9y5_CUD_DeUQgPb8iIaVNHcxFvG
X-Proofpoint-GUID: At6ZA9y5_CUD_DeUQgPb8iIaVNHcxFvG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfXwWgt7g0pQiLS
 HxdMnUmNRPMhWRBurchLEbTSL3zBaNOSJUeSeyh/+Ja1K8n8ayr5/CYMA5+RdTy7jdF5bFq6OZH
 N5SfuhyOajnVfDUWMREhTSqRSZTIJM9ZW6v81Sw9yqDcWbi+fPQOL5omVuJ+RRdviQsfMQw56sN
 y38gTDpgedoIpjHFjeQ02a2A6o8/cdpgwmAhskrpEXb4ShenL7RbdcliuRRL8Y1qi0Zds0o84O+
 pJIV6Lskofv9VzBj1/ojeitrq022xYxzP2zWVDr1I8/jjwoSnNMc7CHXfmK7fWVR0j8+76rdpQE
 pRczevilTgEJGSlyGzpIsHRe+V+CSrE82zdPAiCnHUHo5dtSeitpllTtLznyxE7sCOdNsrpnuso
 IFpqjUq/1BfPiXCZoZqhRnQ36A0XVhVGItAs2m8DnSWEr41r2zs09WcSK7VV2y0t6kI6vJ3rpJo
 bRpnnP6PCxRVBkQE8dw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzOSBTYWx0ZWRfX0uoWAtMcWrFU
 FEgC5Sgqg1i6etAqhgI6L63Zfauhdy4iIvTyDA2DX8ImU32g5U1PbqIG3Xj8xlCKQ4BmsX0R3mK
 TwdD4FFmQO2cLNFpT/Dib7hiXyuEAQs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170039

Introduce tmc_sysfs_ops as a wrapper, wrap sysfs read operations,
for reading trace data from the TMC buffer.

Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-tmc-core.c | 51 ++++++++++--------------
 drivers/hwtracing/coresight/coresight-tmc.h      | 15 +++++++
 2 files changed, 37 insertions(+), 29 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-tmc-core.c b/drivers/hwtracing/coresight/coresight-tmc-core.c
index dcb2103bdecb..976cb7958bed 100644
--- a/drivers/hwtracing/coresight/coresight-tmc-core.c
+++ b/drivers/hwtracing/coresight/coresight-tmc-core.c
@@ -228,17 +228,10 @@ static int tmc_read_prepare(struct tmc_drvdata *drvdata)
 {
 	int ret = 0;
 
-	switch (drvdata->config_type) {
-	case TMC_CONFIG_TYPE_ETB:
-	case TMC_CONFIG_TYPE_ETF:
-		ret = tmc_read_prepare_etb(drvdata);
-		break;
-	case TMC_CONFIG_TYPE_ETR:
-		ret = tmc_read_prepare_etr(drvdata);
-		break;
-	default:
+	if (drvdata->sysfs_ops)
+		ret = drvdata->sysfs_ops->read_prepare(drvdata);
+	else
 		ret = -EINVAL;
-	}
 
 	if (!ret)
 		dev_dbg(&drvdata->csdev->dev, "TMC read start\n");
@@ -250,17 +243,10 @@ static int tmc_read_unprepare(struct tmc_drvdata *drvdata)
 {
 	int ret = 0;
 
-	switch (drvdata->config_type) {
-	case TMC_CONFIG_TYPE_ETB:
-	case TMC_CONFIG_TYPE_ETF:
-		ret = tmc_read_unprepare_etb(drvdata);
-		break;
-	case TMC_CONFIG_TYPE_ETR:
-		ret = tmc_read_unprepare_etr(drvdata);
-		break;
-	default:
+	if (drvdata->sysfs_ops)
+		ret = drvdata->sysfs_ops->read_unprepare(drvdata);
+	else
 		ret = -EINVAL;
-	}
 
 	if (!ret)
 		dev_dbg(&drvdata->csdev->dev, "TMC read end\n");
@@ -287,15 +273,7 @@ static int tmc_open(struct inode *inode, struct file *file)
 static ssize_t tmc_get_sysfs_trace(struct tmc_drvdata *drvdata, loff_t pos, size_t len,
 				   char **bufpp)
 {
-	switch (drvdata->config_type) {
-	case TMC_CONFIG_TYPE_ETB:
-	case TMC_CONFIG_TYPE_ETF:
-		return tmc_etb_get_sysfs_trace(drvdata, pos, len, bufpp);
-	case TMC_CONFIG_TYPE_ETR:
-		return tmc_etr_get_sysfs_trace(drvdata, pos, len, bufpp);
-	}
-
-	return -EINVAL;
+	return drvdata->sysfs_ops->get_trace_data(drvdata, pos, len, bufpp);
 }
 
 static ssize_t tmc_read(struct file *file, char __user *data, size_t len,
@@ -764,6 +742,18 @@ static void register_crash_dev_interface(struct tmc_drvdata *drvdata,
 			"Valid crash tracedata found\n");
 }
 
+static const struct tmc_sysfs_ops etb_sysfs_ops = {
+	.read_prepare	= tmc_read_prepare_etb,
+	.read_unprepare	= tmc_read_unprepare_etb,
+	.get_trace_data	= tmc_etb_get_sysfs_trace,
+};
+
+static const struct tmc_sysfs_ops etr_sysfs_ops = {
+	.read_prepare	= tmc_read_prepare_etr,
+	.read_unprepare	= tmc_read_unprepare_etr,
+	.get_trace_data	= tmc_etr_get_sysfs_trace,
+};
+
 static int __tmc_probe(struct device *dev, struct resource *res)
 {
 	int ret = 0;
@@ -823,6 +813,7 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		desc.subtype.sink_subtype = CORESIGHT_DEV_SUBTYPE_SINK_BUFFER;
 		desc.ops = &tmc_etb_cs_ops;
 		dev_list = "tmc_etb";
+		drvdata->sysfs_ops = &etb_sysfs_ops;
 		break;
 	case TMC_CONFIG_TYPE_ETR:
 		desc.groups = coresight_etr_groups;
@@ -835,6 +826,7 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		idr_init(&drvdata->idr);
 		mutex_init(&drvdata->idr_mutex);
 		dev_list = "tmc_etr";
+		drvdata->sysfs_ops = &etr_sysfs_ops;
 		INIT_LIST_HEAD(&drvdata->etr_buf_list);
 		break;
 	case TMC_CONFIG_TYPE_ETF:
@@ -844,6 +836,7 @@ static int __tmc_probe(struct device *dev, struct resource *res)
 		desc.subtype.link_subtype = CORESIGHT_DEV_SUBTYPE_LINK_FIFO;
 		desc.ops = &tmc_etf_cs_ops;
 		dev_list = "tmc_etf";
+		drvdata->sysfs_ops = &etb_sysfs_ops;
 		break;
 	default:
 		pr_err("%s: Unsupported TMC config\n", desc.name);
diff --git a/drivers/hwtracing/coresight/coresight-tmc.h b/drivers/hwtracing/coresight/coresight-tmc.h
index 917f88ccc00c..e94bd74e7c08 100644
--- a/drivers/hwtracing/coresight/coresight-tmc.h
+++ b/drivers/hwtracing/coresight/coresight-tmc.h
@@ -264,6 +264,7 @@ struct etr_buf_node {
  *		 Used by ETR/ETF.
  * @etr_buf_list: List that is used to manage allocated etr_buf.
  * @etr_buf_nodes: Array of the nodes of @etr_buf_list, allocated at once.
+ * @sysfs_ops:	Read operations for the sysfs mode.
  */
 struct tmc_drvdata {
 	struct clk		*atclk;
@@ -296,6 +297,20 @@ struct tmc_drvdata {
 	struct tmc_resrv_buf	crash_mdata;
 	struct list_head        etr_buf_list;
 	struct etr_buf_node	*etr_buf_nodes;
+	const struct tmc_sysfs_ops	*sysfs_ops;
+};
+
+/**
+ * struct tmc_sysfs_ops - read operations for TMC and its helper devices
+ * @read_prepare:	prepare operation.
+ * @read_unprepare:	unprepare operation.
+ * @get_trace_data:	read operation.
+ */
+struct tmc_sysfs_ops {
+	int (*read_prepare)(struct tmc_drvdata *drvdata);
+	int (*read_unprepare)(struct tmc_drvdata *drvdata);
+	ssize_t (*get_trace_data)(struct tmc_drvdata *drvdata, loff_t pos,
+				  size_t len, char **bufpp);
 };
 
 struct etr_buf_operations {

-- 
2.34.1

