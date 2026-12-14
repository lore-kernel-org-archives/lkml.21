Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797245156;
	b=bIIFE/xjXo4I8dK6gznT7opPCvwjEA2hmx8Us9WRPaPC+JJznkzIWkTO+oczgQJHZwP3
	 Rjfwt9vIpWokm8gSw6W01x4eb2G+hbR3YkowbOhNnMo00dCUr0y7e/tM9zVQ5BKub6vjR
	 c/5QfHhNjtyEg7Aufn8L2vsyQjLYF/B9XRX7C2Y/8mwEzNkwYu2n2i+2UNforla512dwi
	 8vzrMkdqE3iJ7e2bkrlQb9HPUI6u/ZZdz9TBRW5km8lPv1WjoN1zXyWI/xK4OMAKveqql
	 q8U1uOWhQWKL+oU4WSlwD7UiM7jasFv4bfzz9JmX2g3+7cuuRU+MAfsXm9abH1aRoUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797245156;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RTHsc/vmBjCacK5Vd+SpTeXjEt2wmfzUSXVu6lzsJhs=;
	b=siqFr2V4rSs6qXKRi2SR/+ZCgQcKjqTbPnc5jUKTjFMWKrjbpgUDZMSzvU0QWTtCGkfD
	 nqB3pUe8KIeJZRrt9oGvZP34APjbj4tRxqu6a0IttTLFtenfKUmXz1X/rn2IuI5zD8YMs
	 RkH34U/Xil+jWXkFNh77FA1pWaAfz+KoabjwowG9uEZbxlziMaKJIcAXhK41lYJiyjhgQ
	 iD1RTMlruDQw7WrPmsfTWZ+EBA/vpao/fWxHBvr1ebT6z3QanuJvmWh2IAYvoYA3cvdqS
	 QkEMbpo/V5GXlYoINAIp8fqBGTelxCFNCRjR7pZiGgaR/aAvoQzojE8mgMJVrIr6/Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VJz6e3Xo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDlu9Ekc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39840606A69E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39840606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VJz6e3Xo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eDlu9Ekc
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAh5qm554456
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:45:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RTHsc/vmBjCacK5Vd+SpTeXjEt2wmfzUSXVu6lzsJhs=; b=VJz6e3XosQ7qG1OP
	Fykjgq2vZrhknls95l9CT/VQlypfsTpX0j+PIAS/LtnDAk5+0EEsyZ+Rwb9mT2qZ
	a8zxMCnAa7ubyir52A8y8whZD5xgc3zibgdQ4IfE4AjZwgFU+8F7YaItRzQXSJu5
	l9XtyhHQSyVzGS6lJa43MXX9dDUgCDa285yB9KR6814qIYiOxp0tP8MUddYWScVj
	Y1grG0g1WljQ03C7AgyIBHY5rQM4SIHYZUwyWPflZtL7VDCjRSpMl1ytXurfIqz4
	1fag9GcpId0pXuu/WNFBAoTk/PUervW7FvtNtvihNNP3hAPFCy+THV4RuUJQOoMB
	fDsWAw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jj5vsht3b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:45:55 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so1814654a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:45:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797245154; x=1797849954; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RTHsc/vmBjCacK5Vd+SpTeXjEt2wmfzUSXVu6lzsJhs=;
        b=eDlu9Ekcar6rUH2e6/SJogWEin4hcIAp5lgC37jnvt7PbL8plKxHWPh6buGBtx8XZo
         ObowdiSnHB6dPgawMJGu+9eF0YTlkmH1+DGZRaMwvfQvOcTDkLv2CrTDLsnJuV1vvEbM
         iow87gca+wWTz5Bn5494kNrh7kHNZAFNT06R5ovo/W1P3QLbuKr9L2CpHnh68N/1Lhqo
         pyh2wA81tDNxwm7kh2gV8QpbqIvuAW/16rGDGQnzHL3Zy+A/wPzUVebbw+FpX0mFxeGL
         OdOzRLFiT3A5mgXMLc2cMy4gIS63i+rs3CTDY0o5yvmlGLYm09zueqgSL/if8nBnetw4
         MmNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797245154; x=1797849954;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RTHsc/vmBjCacK5Vd+SpTeXjEt2wmfzUSXVu6lzsJhs=;
        b=YT6DupIy22v2DZSkRNFgz5z+Fi3siBr3jxyREjvl755yr6q97dMXaHdruDn4itkPJZ
         Ih0u3Z9AisJPNhz3XeP3e0kbz1UHcAQnt4p365R7ah7/tRdMUUxo8Y2ZdWmj/Mybp0C6
         9EYR7t9g8zeSuISMrOp5uJgGs4ZQRdaZy7PjbYMGkSPNM2arXxP6BpQF7IWnu5Yc1SOg
         0Zw9jInj8KUYp6dNypYAdV5MAhZnufimpFtHHtskmgqQ94n2n35b5xhJA+gN8FYiagRA
         scmIeWkxnAkC4Af1MDy9jb0dq+DPSaAc18bMLs7ynUfjGd1rteZT+p7mF100/C8Rl5q5
         yerQ==
X-Forwarded-Encrypted: i=1; AL+hErHnXg3bgYxU12RAAIzVSjCDasJJuINTNF4trDrduGLGdjiFNFPyuk6SjiOasxhC8uQw/lrfRqvhSAPoOe0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/VGh5TmhGblsGBWM6F3QsvTsf8NaEk//anmc2pLtRrj00GnuZg
	chgO0LSE+p7e5KjISWoT86/ayJuzIiYmGP7B4xNbs8VWioVBW1Q1eB8mzplxPs2Io5BL8QYmCcp
	UKnDOMkIuvpIYPnbLMjgzYEJTSK05TPBp9w/83anyRlbTMPXg2An39V1w+W/cvxufWBM=
X-Gm-Gg: AZFdTZeDlC5PbVk4TikaYvpe5dmLhYVjPXc4NQBUEuokLjUOC4Um4+6niYxMozBjwkW
	e02oQG4hzMj9JtNuKivp42QMxYC6XOQS3IqI8aSJFl2RxEXyclrN/mYm2NqymY3GYiR4hrrKhIJ
	sBvd3NsaLAJungIVyjSeNHHTNfg9DI802IBKnrYXK2O7yjVq5ZqsRkVc0U7Ad5EsgdJHetWJ1OM
	TNpRY2BUW62gIrydRcCCzgwIWvaeVsGXskzs/gReu1UaLKWDjBxg2ajiGyej/IF9LkOYwyp7Crm
	NG5pIQfth+d9OS0qAAhhZBIt3nsS0h+uMXR9fJ7Bdhnq/Wgj3r2P3tSJb6qQ8MfId/hAgH1XYQY
	CWXfipwfhbgiTHCyFXPVpPCSTA5d/Nc1V9JKhFYuaj3GEqBg/qUEGRvmtzkZuu85V7tsNWUdGgh
	DBUStLB8UBDPtF7taUMbziupRHPuQy4q7wq78HhoNEVy8H4Ziydg==
X-Received: by 2002:a05:6a20:258b:b0:414:1abc:6ea5 with SMTP id adf61e73a8af0-4233e540b87mr5354381637.2.1797245153941;
        Mon, 14 Dec 2026 02:45:53 -0800 (PST)
X-Received: by 2002:a05:6a20:258b:b0:414:1abc:6ea5 with SMTP id adf61e73a8af0-4233e540b87mr5354349637.2.1797245153474;
        Mon, 14 Dec 2026 02:45:53 -0800 (PST)
Received: from jiegan-gv.ap.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd84fsm3237735a12.7.2026.12.14.02.45.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:45:53 -0800 (PST)
From: Jie Gan <jie.gan@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:45:27 +0800
Subject: [PATCH v25 1/8] coresight: core: refactor ctcu_get_active_port and
 make it generic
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
Message-Id: <20261214-enable-byte-cntr-for-ctcu-v25-1-3b2a3b132149@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797245140; l=3915;
 i=jie.gan@oss.qualcomm.com; s=20250909; h=from:subject:message-id;
 bh=3Uwqt9nIi15hYmZdsAGB4OcxBt2OFIZh7OxWXtCF4X8=;
 b=yCPoWO3eAYTxaMrrfuMeGI6dyCKdJWIqQ5oZriXwsgB0cO4gRdIOKAZRV7r0FOPEO+AILNA6M
 w0WGZMIBkqRAE4z02RVcEeUFHV5zrk7tLJNl1bVCPasnVejD4SoNf9r
X-Developer-Key: i=jie.gan@oss.qualcomm.com; a=ed25519;
 pk=3LxxUZRPCNkvPDlWOvXfJNqNO4SfGdy3eghMb8puHuk=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX6AKX/XG9KJG4
 fztjLjrQ5IRVVB26z7nAaol8VzfIqLGDa9uMVLghmLOeH3QAwLpPUUPt9N9VdGnNiTxAPdqMbEY
 Og4KFhzUXb0+WP5D7aAQ/RRVfHM6SGY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX3fGtt71cG2he
 sDBeHevGK07P2stSknY+V547aonL5sX1o39x92FxyG2R+kpuawYSxSwmVONqHhpC+Ac6unSPEfA
 YWFDzyeQH0pLvuXLG8pUXUkZvm+0UrKDlLagfah0kQ7djoyca22YaGYVV+SL3as8ghgR3SyQgWq
 DG5do3uds0fljsjOwctV7+fIQC82E50LMUgewOwaTMmE5px1usA1QWuu3S+1vURXmqh14iBs4VM
 elEnyOqOAKbO7BBjQ+tLGWZ64sXeA9N8cfjScH92lw4WH1Y/0r+zKfENRwRJaIubrvqC3cxETY+
 DUVvCx46e+plxgRNPCslqZ+dxklfFnvDCkMAFgSqfEOPH7YWWF9Ukcq0oT0DLlSqVUpP3yP0U7+
 uoiG/AgiuWa1jUA4X3ttPxHoYLJ72wsZw9vnHYh/j2LgCxXNdqFWdFrUMix0FRfp1ifUgx77Lqx
 vp17m6DuvLZdFTsgS7w==
X-Authority-Analysis: v=2.4 cv=CI2/zhrD c=1 sm=1 tr=0 ts=6b1fc8e3 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=lyq7_Muqgj1vGRpOYO0A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: ruxnjxvg5u7zy2jFgVbBRDCghGi2lJrl
X-Proofpoint-GUID: ruxnjxvg5u7zy2jFgVbBRDCghGi2lJrl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140042

Remove ctcu_get_active_port from CTCU module and add it to the core
framework.

The port number is crucial for the CTCU device to identify which ETR
it serves. With the port number we can correctly get required parameters
of the CTCU device in TMC module.

Reviewed-by: Mike Leach <mike.leach@arm.com>
Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
---
 drivers/hwtracing/coresight/coresight-core.c      | 27 +++++++++++++++++++++++
 drivers/hwtracing/coresight/coresight-ctcu-core.c | 21 ++----------------
 drivers/hwtracing/coresight/coresight-priv.h      |  2 ++
 3 files changed, 31 insertions(+), 19 deletions(-)

diff --git a/drivers/hwtracing/coresight/coresight-core.c b/drivers/hwtracing/coresight/coresight-core.c
index fc06756f2783..1bbc863cb4bd 100644
--- a/drivers/hwtracing/coresight/coresight-core.c
+++ b/drivers/hwtracing/coresight/coresight-core.c
@@ -773,6 +773,33 @@ struct coresight_device *coresight_get_sink(struct coresight_path *path)
 }
 EXPORT_SYMBOL_GPL(coresight_get_sink);
 
+/**
+ * coresight_get_in_port: Find the input port number at @remote where the @csdev
+ * device is connected to.
+ *
+ * @csdev: csdev of the device.
+ * @remote: csdev of the remote device which is connected to @csdev.
+ *
+ * Return: port number upon success or -EINVAL for fail.
+ */
+int coresight_get_in_port(struct coresight_device *csdev,
+			  struct coresight_device *remote)
+{
+	struct coresight_platform_data *pdata = remote->pdata;
+	int i;
+
+	for (i = 0; i < pdata->nr_inconns; ++i) {
+		if (!pdata->in_conns[i])
+			continue;
+
+		if (pdata->in_conns[i]->src_dev == csdev)
+			return pdata->in_conns[i]->dest_port;
+	}
+
+	return -EINVAL;
+}
+EXPORT_SYMBOL_GPL(coresight_get_in_port);
+
 u32 coresight_get_sink_id(struct coresight_device *csdev)
 {
 	if (!csdev->ea)
diff --git a/drivers/hwtracing/coresight/coresight-ctcu-core.c b/drivers/hwtracing/coresight/coresight-ctcu-core.c
index 1f7c5eaf1f8d..d3aea32f822b 100644
--- a/drivers/hwtracing/coresight/coresight-ctcu-core.c
+++ b/drivers/hwtracing/coresight/coresight-ctcu-core.c
@@ -116,23 +116,6 @@ static int __ctcu_set_etr_traceid(struct coresight_device *csdev, u8 traceid, in
 	return 0;
 }
 
-/*
- * Searching the sink device from helper's view in case there are multiple helper devices
- * connected to the sink device.
- */
-static int ctcu_get_active_port(struct coresight_device *sink, struct coresight_device *helper)
-{
-	struct coresight_platform_data *pdata = helper->pdata;
-	int i;
-
-	for (i = 0; i < pdata->nr_inconns; ++i) {
-		if (pdata->in_conns[i]->src_dev == sink)
-			return pdata->in_conns[i]->dest_port;
-	}
-
-	return -EINVAL;
-}
-
 static int ctcu_set_etr_traceid(struct coresight_device *csdev, struct coresight_path *path,
 				bool enable)
 {
@@ -145,8 +128,8 @@ static int ctcu_set_etr_traceid(struct coresight_device *csdev, struct coresight
 		return -EINVAL;
 	}
 
-	port_num = ctcu_get_active_port(sink, csdev);
-	if (port_num < 0)
+	port_num = coresight_get_in_port(sink, csdev);
+	if (port_num < 0 || port_num >= ETR_MAX_NUM)
 		return -EINVAL;
 
 	dev_dbg(&csdev->dev, "traceid is %d\n", traceid);
diff --git a/drivers/hwtracing/coresight/coresight-priv.h b/drivers/hwtracing/coresight/coresight-priv.h
index edec5a7d2be3..fb0028b5517e 100644
--- a/drivers/hwtracing/coresight/coresight-priv.h
+++ b/drivers/hwtracing/coresight/coresight-priv.h
@@ -156,6 +156,8 @@ void coresight_remove_links(struct coresight_device *orig,
 u32 coresight_get_sink_id(struct coresight_device *csdev);
 int coresight_path_assign_trace_id(struct coresight_path *path,
 				   enum cs_mode mode);
+int coresight_get_in_port(struct coresight_device *csdev,
+			  struct coresight_device *remote);
 
 #if IS_ENABLED(CONFIG_CORESIGHT_SOURCE_ETM3X)
 int etm_readl_cp14(u32 off, unsigned int *val);

-- 
2.34.1

