Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798528093;
	b=E33pb3NuolXG6Q8u8bHWriSn5pouPHM7RMdAgdTmOUxLGaqFFugreKQ6ryTTu/C4mWXr
	 0LhjO6celAHCa85++LKzaQNQmrj/7OSogZrZpPcvUsesAAbcbJSiSYPE975Wvz8rvf85d
	 2FaT8SDtOhOcF2chQJWZVOKOQwBYD83m+wIrXehXKEp+4h5MNn5MAIaUxx2xesa/VJiHg
	 4KGgr1pRshbR+HUrSagUfOTu17rzQD3++AIWAONU5cltx8+7Che9/TwpOfbxzV0KwUkzq
	 CDgQW25eLgdCxuZLTxhDXJLf1xIfb+2ke0SH9FZSc29Bb4iiARCs0yGmBzcJi++WQAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798528093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OcG1/0C4V1Fm1gYIxGhXY6yMD1/vw2Ro0f9GEoYjBcc=;
	b=2vRgUFQnyD9YTPCF8l/X2spFSKvThhYromPPkDWK2w/cAc3J6084ukm0fffGx6aDLOI0
	 xwlDG+NBaN0wZF/VzMLYADh2UVcUURB87qzG/qI8062inzECKpRA7/B0pZa600vmN2oL/
	 K+q5zzN20kKVESownqkrJwld1GYAruQgrY7k++BKNbbc5Qwi3gVb0yDqCoRJCQ3RpkZab
	 3NsjTHm44XlxBUSe1HaPkw8iBt9SWCx6xMWM5EbZVnQkLyCBSxCRBBFv99/BflKKZ0qEU
	 Bp5XquLdnZ9llfCBvdpdrbF4cs4M8qBdtwmc1YMQ4yDyeq2F1t7WXuCcBgzdOS5iYag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lpdgK5qs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="D549R1/Z";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5851D606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5851D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lpdgK5qs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=D549R1/Z
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT3mR112971519
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:08:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	OcG1/0C4V1Fm1gYIxGhXY6yMD1/vw2Ro0f9GEoYjBcc=; b=lpdgK5qsQFvp6iI2
	xTgsf1QwvmKsRAB1Wy4xHLQLybaN6jHqEF5ldUMqctkq00XC9YiDmTuCNFNYm7to
	4PgJOL9gk70QxyJ2xDUy/baQomL44FQzC1sZrhafLp4uTOXaiNYe87kc8zLGYWSE
	Hhb66fPEs8MwVHB3M6+igxXUebQLTHZbSJ9TZDTDdkyhXqv5xJRHesAbq/gAM9jX
	JRCqrzcpXgHeOCgnpMxTcG59cMNVb++zHsv2fPUFfTSky8n2krBFPUB6n3inmMXW
	kihv43o7QQCmcW9Szzhxsc9w9yv6EkXG3hLxhyWzW3QS6/z1hbVvWU1MyGZpZiqN
	2w7nOA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4justraefa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:08:12 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbd9ebc831so4405731a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 23:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798528091; x=1799132891; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OcG1/0C4V1Fm1gYIxGhXY6yMD1/vw2Ro0f9GEoYjBcc=;
        b=D549R1/ZAUd3CAg3ajNSdJKsYymoyC+oZbk0oxen5mDPB9QmLsAnBU15RMfWY25YnM
         e2uNBwIUNpdHUmikyneSz2kUvg0nsc6AAcxd6yjS8P5e8JoNu/Abj6tQuZiA32feqHyF
         yTKaADbFJelhYYATGl1CjrWQ8VvkqKT7QK7NzTO88HyWpNFZ4RrbJeWOCDZ3GXXazfFs
         kRkd1TKI/BES3vVGaXx/gcBraEj2UICi9TKtVr1/qNMvsrLFLgGD66tvzRJ9FqlWxnxS
         wOlV6F00MdMkQniMZ7VuWqv1vBrC0URep1oyzvo9chGTzomGRhgkCdG7NZPeyZ4PIqvj
         wrEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798528091; x=1799132891;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OcG1/0C4V1Fm1gYIxGhXY6yMD1/vw2Ro0f9GEoYjBcc=;
        b=X53nIpMqK5zK+REFL2g3i4OdGzVGY5INsKIAw3D2i8ZDpvNBQMvs3V8JZw0jVyy2T0
         AFt/4vCjL83zT9wJC6psaamn+aryt5+5NGfMEVL5XZu+5YrJXifirjmxTpv1Boe+RHMT
         JOS1ubUv7Qo5rS+nI1MbQuAieFR86VsvkYeEoRfnEIRXRWymZ1z61PsvWJM6MGN83SlK
         Vj0rYy18ozwyRpYObzSGN7VIqydnLs/QUmZkIIa4OxGwSds3ncCN6zrPZAptKB846oga
         Ybm4xMJhl2vzGnGQopwqDHh2OMtE9IRCI/LgGsYHNmYLjUnnmi4fpn1cYKY+KNA5aD0c
         cz6A==
X-Forwarded-Encrypted: i=1; AL+hErEXrauHNJVTUMLTQwgWtEs2/JjAFGDUgPgjDOj2P5s6bReE6Tl1jUIrWrUdfkDhBV8W83fvQ8bgRViciFI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgKd0K/CJM4NJN9prAVNzrW2yZQgB5T7qFWbLkQhzZu6kaA8dy
	JuWpjl4QhA1/eml0kfIgEkFFOL73yPCW7GWGd+A12xOJy1l3SwQ7sx56bWLNujCkFO8AnxqagVM
	hulv32rYy9kixxAXwe+CM2eTy7G/giWpHzlHcU6CgyrpDZTbNjVsuAGKCbW6jjunL2Ak=
X-Gm-Gg: AZFdTZcGs1V1vyFli2t8Vio5DEtPX1/Cwa2BCegYZ4VyHOOWjs0zTCMXFXrUCvTBwbq
	lmBwnjsO7SlpbyNdWJWtSz6vX/NIwog0v7ldvRFnT+jFJff26gmsgQnpGhWFL2DqZyN1QcTNqkt
	3CTDp1svw0/+FsNGnlaXC5iOOVTSAJgl0iVvzClX29XazwM+7F06b0GB0LyTKVWzQQTjqfCPyp+
	JZ1/E7w5nI6eLmsvRNOrKkO11ixpxGLTIa+dU7dV7FU2jAKx2uaM1eSsQCnu5VYk+TvQJPyiyfN
	hSwwerKvnwBTi/zAibnl0wg9Su5+GZzEU12GVeHwpXsxnIwXT+6tHRZIlsEdMxdDDgy+yc2o+dY
	2g2Y52LTNluC8ZLHAmF8ECx6yjFK/R5c4/cJkcac5d0EjJaq19jXL55vG69X8BuQvtpr4bjMojJ
	T/b5CFWvtGkIAu1xi0
X-Received: by 2002:a17:90b:35c3:b0:3bb:6e70:cd4c with SMTP id 98e67ed59e1d1-3bbbb7dc1f9mr18859023a91.59.1798528090858;
        Mon, 28 Dec 2026 23:08:10 -0800 (PST)
X-Received: by 2002:a17:90b:35c3:b0:3bb:6e70:cd4c with SMTP id 98e67ed59e1d1-3bbbb7dc1f9mr18859003a91.59.1798528090185;
        Mon, 28 Dec 2026 23:08:10 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9edd7ac03sm26890961a91.1.2026.12.28.23.08.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 23:08:09 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 12:37:23 +0530
Subject: [PATCH RFC v2 5/6] firmware: qcom_scm: Add secure logging SCM
 interfaces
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
Message-Id: <20261229-qcom_secure_log_rfc-v2-5-e04302779d2d@oss.qualcomm.com>
References: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
In-Reply-To: <20261229-qcom_secure_log_rfc-v2-0-e04302779d2d@oss.qualcomm.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfX2SRq9SclD02r
 3uXTNXy0YszP4xwlpEsjB8K2t7vecyiUd/MD7kxkG9dX93uxDHYBTHigiwaAEavaEv204/DWNBr
 3mF1YuZZ7m6MZCA7JFhkz6I5UF8gBa8=
X-Authority-Analysis: v=2.4 cv=OojaWC/t c=1 sm=1 tr=0 ts=6b335c5c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=nBqeVsBJI7n5EufMXv4A:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: 6HLsQBAKX45OzaUtUJfzB-KSkwbQXg3s
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAyOCBTYWx0ZWRfXxMMgw/wZcQUb
 EeMuUugjqM1yJuBy/DMJRfyaJ0rQW4RIdw7vfcJv3SkKpmIupPNR2dc6kJswRDOVvzixVdZgTeN
 369GN6/ncACfTvhk88QdCvWNSUVxBtWK0pNQVaBPuHXzOSDUD82GjPattFL+w7juh+53wmmMUuV
 2skIukzn3G3PF8PEzQX3Hp8dr6scsyV21xFC8C3jKTIXLe96b4bp5c6ZA3NIKB8iUtlqd2MGccK
 5XOxR0lV/LLnL26Ieak7ZBZ9INZFz5NHuF5wTgISSJzTUfduxTIAJD6AFH7GoWnEzO+DaR2iwMR
 2Clz7yLVhodsXpc+QoK0EGqbl6igx5Q9GBzhhAolKVZf7tjoUl+O0ihi/3uoxsvDtAZhvchYpHM
 PECYGoI2sdTd7wO0voOK2qJJHwEmll4sAi4phw1YssUMTkGIQZUNSwwDEbpCaMIM7TO7GbqGALr
 ZVv4oFZWEmkErAjA7nw==
X-Proofpoint-GUID: 6HLsQBAKX45OzaUtUJfzB-KSkwbQXg3s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 priorityscore=1501 impostorscore=0 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290028

Qualcomm secure firmware provides SCM interfaces to query the
availability and configuration of secure diagnostic logging, as well as
register a shared buffer for QSEE logs.

Add helpers to query the diagnostic feature version, encryption status
and plaintext log availability. Also provide an interface to register an
HLOS-allocated QSEE log buffer with secure firmware.

These interfaces allow secure log consumers to determine whether
plaintext logs are accessible and establish the shared buffer required
for QSEE logging.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/firmware/qcom/qcom_scm.c       | 109 +++++++++++++++++++++++++++++++++
 drivers/firmware/qcom/qcom_scm.h       |   6 ++
 include/linux/firmware/qcom/qcom_scm.h |   6 ++
 3 files changed, 121 insertions(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index ee2d801892b0..242dce5775dc 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -410,6 +410,38 @@ static bool __qcom_scm_is_call_available(struct device *dev, u32 svc_id,
 	return ret ? false : !!res.result[0];
 }
 
+/**
+ * qcom_scm_get_feat_version() - Query a secure firmware feature version
+ * @feature_id: Firmware feature identifier
+ * @version: Destination for the firmware's encoded feature version
+ *
+ * The returned value is feature data, not a firmware status code. Its
+ * interpretation depends on the feature being queried. The destination
+ * is updated only when the SCM call succeeds.
+ *
+ * Return: 0 on success, -EINVAL for a NULL destination, -ENODEV if SCM
+ * is not initialized, or a negative error from the SCM call.
+ */
+int qcom_scm_get_feat_version(u32 feature_id, u64 *version)
+{
+	struct qcom_scm_desc desc = {
+		.svc = QCOM_SCM_SVC_INFO,
+		.cmd = QCOM_SCM_INFO_GET_FEAT_VERSION_CMD,
+		.owner = ARM_SMCCC_OWNER_SIP,
+		.arginfo = QCOM_SCM_ARGS(1, QCOM_SCM_VAL),
+		.args[0] = feature_id,
+	};
+	struct qcom_scm_res res = {};
+	int ret;
+
+	ret = qcom_scm_call(__scm->dev, &desc, &res);
+	if (!ret)
+		*version = res.result[0];
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(qcom_scm_get_feat_version);
+
 static int qcom_scm_set_boot_addr(void *entry, const u8 *cpu_bits)
 {
 	int cpu;
@@ -1128,6 +1160,83 @@ bool qcom_scm_restore_sec_cfg_available(void)
 }
 EXPORT_SYMBOL_GPL(qcom_scm_restore_sec_cfg_available);
 
+/**
+ * qcom_scm_query_encrypted_log_feature() - Query secure log encryption state
+ * @enabled: Destination for the firmware's log encryption state
+ *
+ * This legacy query does not report plaintext availability or QSEE buffer
+ * access requirements. A zero result does not establish HLOS log access.
+ *
+ * Return: 0 on success or a negative errno. The output is unchanged on error.
+ */
+int qcom_scm_query_encrypted_log_feature(u64 *enabled)
+{
+	struct qcom_scm_desc desc = {
+		.svc = QCOM_SCM_SVC_QSEELOG,
+		.cmd = QCOM_SCM_QUERY_ENCR_LOG_FEAT_ID,
+		.owner = ARM_SMCCC_OWNER_TRUSTED_OS,
+	};
+	struct qcom_scm_res res = {};
+	int ret;
+
+	ret = qcom_scm_call(__scm->dev, &desc, &res);
+	if (!ret)
+		*enabled = res.result[0];
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(qcom_scm_query_encrypted_log_feature);
+
+/**
+ * qcom_scm_query_secure_log_status() - Query TZ and QSEE log access policy
+ * @status: Destination for encryption, plaintext and HLOS-unmapping flags
+ *
+ * Return: 0 on success or a negative errno. The output is unchanged on error.
+ */
+int qcom_scm_query_secure_log_status(u32 *status)
+{
+	struct qcom_scm_desc desc = {
+		.svc = QCOM_SCM_SVC_QSEELOG,
+		.cmd = QCOM_SCM_QUERY_SECURE_LOG_STATUS,
+		.owner = ARM_SMCCC_OWNER_TRUSTED_OS,
+	};
+	struct qcom_scm_res res = {};
+	int ret;
+
+	ret = qcom_scm_call(__scm->dev, &desc, &res);
+	if (!ret)
+		*status = res.result[0];
+
+	return ret;
+}
+EXPORT_SYMBOL_GPL(qcom_scm_query_secure_log_status);
+
+/**
+ * qcom_scm_register_qsee_log_buf() - Register an HLOS-owned QSEE log buffer
+ * @buf: Physical address of the buffer
+ * @len: Buffer size in bytes
+ *
+ * Return: 0 on success, a negative errno on call or validation failure, or
+ * a nonzero firmware status if registration is rejected.
+ */
+int qcom_scm_register_qsee_log_buf(phys_addr_t buf, size_t len)
+{
+	struct qcom_scm_desc desc = {
+		.svc = QCOM_SCM_SVC_QSEELOG,
+		.cmd = QCOM_SCM_QSEELOG_REGISTER,
+		.owner = ARM_SMCCC_OWNER_TRUSTED_OS,
+		.args[0] = buf,
+		.args[1] = len,
+		.arginfo = QCOM_SCM_ARGS(2, QCOM_SCM_RW, QCOM_SCM_VAL),
+	};
+	struct qcom_scm_res res = {};
+	int ret;
+
+	ret = qcom_scm_call(__scm->dev, &desc, &res);
+	return ret ?: (int)res.result[0];
+}
+EXPORT_SYMBOL_GPL(qcom_scm_register_qsee_log_buf);
+
 int qcom_scm_restore_sec_cfg(u32 device_id, u32 spare)
 {
 	struct qcom_scm_desc desc = {
diff --git a/drivers/firmware/qcom/qcom_scm.h b/drivers/firmware/qcom/qcom_scm.h
index 06d750814d09..ce77abd5e281 100644
--- a/drivers/firmware/qcom/qcom_scm.h
+++ b/drivers/firmware/qcom/qcom_scm.h
@@ -114,8 +114,14 @@ int qcom_scm_shm_bridge_enable(struct device *scm_dev);
 #define QCOM_SCM_IO_READ		0x01
 #define QCOM_SCM_IO_WRITE		0x02
 
+#define QCOM_SCM_SVC_QSEELOG		0x01
+#define QCOM_SCM_QSEELOG_REGISTER		0x06
+#define QCOM_SCM_QUERY_ENCR_LOG_FEAT_ID	0x0b
+#define QCOM_SCM_QUERY_SECURE_LOG_STATUS	0x0f
+
 #define QCOM_SCM_SVC_INFO		0x06
 #define QCOM_SCM_INFO_IS_CALL_AVAIL	0x01
+#define QCOM_SCM_INFO_GET_FEAT_VERSION_CMD	0x03
 
 #define QCOM_SCM_SVC_MP				0x0c
 #define QCOM_SCM_MP_RESTORE_SEC_CFG		0x02
diff --git a/include/linux/firmware/qcom/qcom_scm.h b/include/linux/firmware/qcom/qcom_scm.h
index 48e627079e97..f33dfb58a641 100644
--- a/include/linux/firmware/qcom/qcom_scm.h
+++ b/include/linux/firmware/qcom/qcom_scm.h
@@ -61,6 +61,12 @@ enum qcom_scm_ice_cipher {
 
 bool qcom_scm_is_available(void);
 
+int qcom_scm_query_encrypted_log_feature(u64 *enabled);
+int qcom_scm_query_secure_log_status(u32 *status);
+int qcom_scm_register_qsee_log_buf(phys_addr_t buf, size_t len);
+
+int qcom_scm_get_feat_version(u32 feature_id, u64 *version);
+
 int qcom_scm_set_cold_boot_addr(void *entry);
 int qcom_scm_set_warm_boot_addr(void *entry);
 void qcom_scm_cpu_power_down(u32 flags);

-- 
2.34.1

