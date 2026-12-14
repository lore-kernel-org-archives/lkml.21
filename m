Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245172;
	b=xp+aFxoqkUAp8d50IRE/JneSR8EtnOoeJCtYmg/VCH+3LwzXxXwARi41A5sprhwTVcP9
	 rE/y8xdKDsZ1AEsO5mcbKlMudwP0J3GmOdcLQXq8Sqrd1G5iCTw+kmxZP3ZLBdjWCAtKK
	 tXBtBY6WURjHvkPoWwCcqEN9+uzxjT0T7O86TEslk4XyOBouWVU73yFn1Wrlp7Dk2Ygtu
	 kZSWeDnops5tfb7EqII7NViLHGH4WY3hG3HeQ3OHToxiAKNZvtJ+OpWqfnxsdfPbQNegd
	 FBJRsioZ1EoCEXun5/O7yhZnl4FhCqCy4l3NhiTsA94hx2c0sNJSeIyL/UyKKeoi7oQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245172;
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
	b=1J8XKmWtWAl5AtPUtm/ECUXqXWiFr6P/B8nln47XCUWsenagJPYVGii9a6h3ruNYcolk
	 vXmXu59O5J/KpgrKeH8TLTiib1NLlYGLTkXJFlj9lc1XZ+csCxoG+CdTQNNv7wLV+2k/1
	 MWo6rYxT+6MpvnQABZlxZf3XZluDfIoH3r77nHq4P/jt6yz6d4zLonBLu6lUhSRuo17k8
	 325FwjNrV7PVSbesI1+zWUzZbsfmnCdph1BnWSvIetRZvuOB0WbdJu+7Z0PFvfhYr3GOO
	 LMMCFpkZtV8WlWYWxk30o4yLWa4AhnLu6WqKDX99heLRYccqBYb3TGlE5aUlcLMI17g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JbivKP9F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Bn/Q7kQm";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAA8960A2608
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:46:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAA8960A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JbivKP9F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Bn/Q7kQm
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh8WY4154869
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:46:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=; b=JbivKP9F8BPGryf2
	LSUZJPAjWie6NDxE4YvldCu1iaskSuIXqlEcorhb40jLSjH1wNe+omntGZXgguwD
	36DUFDKupFSs1EnPaQSX/tvEMxg5d9KG8tWjvyh8oSiil621Ns82IznoLAIP4RJy
	Grlx39q22Z5YPXW+6UtorRQiCQQTMlul6/7upJuk76JTuP+khCqOEASnnDl3Ln4W
	sdYlnRfbeeejLEB9k9yqygK5fe8cMQzL8ZXBMF+kWFCjZ1B1ztiDRwAf3PQVaaNH
	vucYYyAv090/ZVH/8usHJ1oeQRH3C0Z9qE5IoazfSjYZyL6hUKGgZ2a4vJIAiS+8
	ROp/3Q==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2ger0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:46:11 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-ce13e2bc8efso1719620a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245170; x=1797849970; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
        b=Bn/Q7kQm4pdJ6Yhl7hxu4URCbgEb8foVBG4DJTPtDCOtaNuFSksh1od+nECw5eQlr9
         FRciQ4+9gfR+mNB1nqY+9x+3OT35VN8vWY47Q5EHfE18naP5+/Q30joSHRd9NyvhJ1oA
         oKxBJwOH8v0EhuwzFjn+svdDoUVmPFiN7b4QFuvyHoC52fX56Mny6k0PhJug4Od2mlI9
         HeA1iFgXR4BX6Y3IhoTG3DUK4dDKekylANYzzrMDhpz4edW/ypsepBjF5lyYfIX+yO8m
         knRXBSUjRI4jDR1iDNgwSpzKrBOMJ5Px4kwg9VG+CVF/ckoYGrdGo0bdFZxpu5mGhbLX
         TiGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245170; x=1797849970;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v0EVsE0N+WFc8sZBkKok+GQLidTdwaIV7mRZ1npH4Zc=;
        b=ZTRVHCxLDv0Q2Dk582CYuoJR777N8xGybUar5GghUi1SoXWtz3W4VCnP7RzSU3Lk0S
         565lfkonLTjJbMNhJktmNQCKbtd7QmpJpUxoa2Cq2GzxtjnH0CPR5tZ9LIzZohEetSSa
         vnlaeHUYMIoGdcOmM3Ffp2vKg468AQTc6dh0nCDEUxcHZIhzRFNI/7I24d+PUcqG5CCm
         BOpTwYQJUWnBcitiE56RjjgFUXqFGocozVbX0dpjjtgJY3j1IO7dscvauUgpfJkU5hGN
         P2nNHeGBUM/zk4dKyCI6PK4hcdzZ/EPxHbHORkFILEQrKTRrvngZ3rD+vnMQw8jRh3xk
         HCBg==
X-Forwarded-Encrypted: i=1; AL+hErGeAj36hmX+s6kcwMotnlUFDAw8fWSV8hmGZsSZwXDLHGxs2J1ll8fqBsTZL/1x9OqfdJd+fuV4QVqbj4s=@vger.kernel.org
X-Gm-Message-State: APuU4Z8a4l/UUx6Wd1Ba9MBz3WsQj3V8+T92ribHP0UP7wZ0J3tcXXwv
	4YEDn0YDe1w2w1wAcKQfBmccYHbE8LjvhrqmffFjqeILsaG6Af3hn4MLVb+8JgB6IihiFtoaXwo
	MbdzVp4Hq+uqwfrrICpNIClEb2sDqDv2PcOwxe41oSLzF4bcZ/COOaXb1gZsCAVwYHCA=
X-Gm-Gg: AZFdTZfINCiojXbqc/8/sKxAwtQBBDPdWzRUu+K57yhby5DIuY0Z080gQBjF2tqnc82
	A1nLVR0Tk72CK6aDFMbbeOPgqZnNxJgykBwgLpiaTNIRIPlZj6KfEm5oDjMesS/Tzfu+XWrq2xi
	YIBCiIb6CSe1kHPC1J0Sef2KV/gglH/5hnqzHtFPyQA1m4Ump2SVeF5ecc9eRE1Lr7RDMOZdwMX
	INt4lPwuGukTMVUxno0Eewd0dDT0RC9XZ3ii0mjcN5hAEqC/h6ugAAr0PHISsSn/3j5r/9lJqIz
	dzv23WIX1ciUZYw/usnR039ihPfmf+20EPrIXyaYmr8Td+O+L1zJ7iXQAnKXZ/DqmssmSRDtY/1
	qawenr7YS/13KQgp//TrdTMTF5WVbYvgHJT9qYH8dSqrxfJsY7KDHqhYRnpmnfv9+VaE1thhskt
	2f8/YnTW3CRfO+FiLfvFPMAOcPuPuKCSsynRkECG4TNoA5lreISA==
X-Received: by 2002:a05:6a21:7016:b0:423:52d:9e9e with SMTP id adf61e73a8af0-423052dafa8mr5204248637.9.1797245170560;
        Mon, 14 Dec 2026 02:46:10 -0800 (PST)
X-Received: by 2002:a05:6a21:7016:b0:423:52d:9e9e with SMTP id adf61e73a8af0-423052dafa8mr5204207637.9.1797245170081;
        Mon, 14 Dec 2026 02:46:10 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.46.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:46:09 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:30 +0800
Subject: [PATCH v25 4/8] coresight: tmc: introduce tmc_sysfs_ops to wrap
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
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-4-3b2a3b132149@oss.qualcomm.com>
References: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
In-Reply-To: <20261214-enable-byte-cntr-for-ctcu-v25-0-3b2a3b132149@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245140; l=5211;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=inTNJg52AGH1yCfqqM45yewvij+1TaniKG/ZQDwMJYU=;
 b=ZO2pyoa857Wiud+Xyeyg6yB1IunN1Ey2NhT0Uu2vaKo3Ad2RN7tQ26VuYzOcHmO7ckp67mvT2
 kitpekcw0oaDIYB9Pvnv9xpRCHya5s9y/kBX5yG68nok/7wX0ubdiXi
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fc8f3 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=ia3uihG--C1vaqsH_ucA:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: -aFyZD6Nd8KfT-WvjXurfCWnLtU1iGcz
X-Proofpoint-GUID: -aFyZD6Nd8KfT-WvjXurfCWnLtU1iGcz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfXw3i8cXSvJdts
 wFXZqtUspAxb4wmWJpmX6g93EHBRFKHw9lIp4sv+F11VY7Gb7j/MgBWp8PpqZ0M5fufW0NEE5Ab
 6hnWUsWDHFQSUVHxBrezpDOl9hgXWu6vlZ8SZwYc0lehlNgb4fp1Ii3c5WBJq9qIRNTV3A9zoFg
 owPg7I2JUfI4OHVbbfRx5pl6KTVNEnwAHETBF2QaN/5/Gv1VSgVQRQS//5QyR/BXEMGL1VUOM5B
 SQfSBTpJ5s2B4C59GQumtcDM+m53Al2W6Cpx6knhUpMw5UkC6NyWCBZwROkquyLn2SCCoGluaqX
 TLdkYqjkjiCDWK1kwujLUbj4UooVBpvOvOBMkts1uJimO6w28V4MF6iAHsIYNNRlxDZo8uGVm0F
 0nT9b/RMcq/fk2myyov1FviEmOttR+jv3az2LPbtwL6Tpi4LsPNzNbqw4igV0pMFhzExBDwEZKB
 1ycyo+onvWwgA5OKoeg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX4cM4yJ/bi7FL
 E4qVV0f8E+1+OU2cviwk+sXkwVvjTT5a/RsVMO1ySsX7oNAMVhcpDyuvJQ6GbOez7bZpsBEcQM1
 LHGD/GMCMXYDrkna/4qpJQi8yQmf9M4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140042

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

