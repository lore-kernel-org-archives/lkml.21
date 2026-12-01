Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164461;
	b=ehptniv6PKWc1XgNIuWSsczMbTERaCH0gY+2YJfmwHnk3ABcIsXTQshJbm10qT4cnFsg
	 MWvzzXJJIlfFmw6Ol9rKxO0y7sepRtTjezkKbcrxGIJ0RB3DOduFQ3rAo5uIxZvhxE9lk
	 B358GHk/S4e7RElztwxpZ/Erm312ro+Hd3aajX9FZqZTRUzIB04CTFGAcRfpx4U86fs0R
	 j0zr/efCFxqrdUK9ZbDTDXAZWkPqtPMqvMCLI3fhnbDKHJBwS44cHWVsKlchKjJa31Xsy
	 PodidETzt4LIFzy+Qk9BCKufAqanuHAmLH+6bhASPW1AXHMpfmSFpYcQiB86qws4Bxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164461;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=je53+3+qgswcMpv08thR5a/DVdYO4nH1sp5xHoPN3t8=;
	b=YBoKECxyggp2rSbZQGkvjNGBeItlIrhkVcgr/XpCPTIXfUHcp8VBUbeiDvd0bipNuDVt
	 AJf6aUlmnQhzuhS0ctWTeSLOB/B2ihZjQBN+wWORj7BpniKaS0WbCN1NfysLDGgunbaaV
	 FHptrEEkOZAeEo3l0UM4hYi+7Of+9ue2ny6d8baePbBIRASIMEGCT5+V6xoJU6lXlpGiq
	 erHrYC13toDFl+yG6mZw72k9rH/P8bp5Gb1YXIMB7ddzkGN467QW+u+16+VPR9zzBtpyS
	 q/FSSGe1HmKfWzgJI1sOOUhvU3pfz2jDTomAXN6T48uDrvGM6/ySx8LNqg6uVtJWNYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h15SVu55;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G6yMI8e9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CD1C606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 22:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2CD1C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=h15SVu55;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=G6yMI8e9
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J0nOV2884659
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 22:34:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	je53+3+qgswcMpv08thR5a/DVdYO4nH1sp5xHoPN3t8=; b=h15SVu55lWpRNqrO
	Z/p29koa1WDIT5ExW4HQAj8EH+7hJ/5CFoKDX4aZqLCroaE3q6dQDryTaKZjWCvZ
	unIbvuI0fKVx54CvOrGBUw9AJC5VcXbVJRX0f3pPiI/+FluU5l1pcIolfpEYbTcn
	0mYUGm0W5HXXbBmvi+7rKwnrf5kddaU5ESKuAedJY0vKjIkjQDY7wZ2PQRT+Rt2D
	Bj6UWePqCTNFeFImBtsC9rUBrECLgnFo85SD92gGh3hzD4CgMUnREVBlob2j1uCV
	JNP6aT8dTmlvbevQsLLsKp8DRfzIfex0uaxVc9m5IWssUXd4JnxgGGbijoW+iNrm
	buPmrA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax0vy3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 22:34:19 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869865a304so14638023eec.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796164459; x=1796769259; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=je53+3+qgswcMpv08thR5a/DVdYO4nH1sp5xHoPN3t8=;
        b=G6yMI8e9Tstvgxso38yuonolDLuf7/qCejFSZxocMRSH6t2tsBE9fS5Y4dxAMosyCc
         +ELRpVfAlzolFQ5O8jWqe8dbYCYSMYkees1ALZjJ8bnlNk71Q8YayeH9Ni87ZtWygGWU
         ZRT5azRZBF1GNmswSyMxcxw7Ti4SjIjl5AdfETy8QdihtPuVdYkXjKS02U51vVR126Dj
         5bbkEmJ33luCt0mcKF0FhCjoQHsKZ8fLCzyEitLl45wbqQQxHndas3XnvTyVE6Ejq4AN
         4Hpo/38xElePoHFB57M4WxRSw+amZJj55hN1UcxIQN+brOlbEr6DenoieGYmFRJdOLYS
         g9LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164459; x=1796769259;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=je53+3+qgswcMpv08thR5a/DVdYO4nH1sp5xHoPN3t8=;
        b=E5dSxmhK8rKRWAd6NmSPiGzHeHQ4QoA9AIrEABtrBn3Wi5j5pP7zaUuQ2yVvjHhVlv
         mk16Mm17V0198uZmygh1/ZPUcb5FGALysn8EcRJ45zeRdEN5NgyqTQIsjQLx44sZTfs/
         dyLOp1DTPpZLk0VvTIsaQ1u/4yx4DVKPAW0XZAQJMRc7UZeeBZ/618Xq26tHYcLAVVov
         qi/3YgUb8M/v3biDsyzDSFdjn/mtuWW/vRDqe1KglT9DImMX63KGn6TZvkie1fFH+02l
         h4KkDmF+2c6b0ZpUHHfK7YSu++4IcTPTRvy5ChcFpIJD7e/E65JfLPuoqszwW4RXe+CO
         LG0A==
X-Gm-Message-State: APuU4Z/hy+PLaYeHnLYTIwd1zy1BbV93GSdEoO2Zd3lUlHWHmzyKSmJT
	HG3Na5qKIS/6g40Dcdz8MuJOklhkkdN413o7h9HD3tVmNoDMn5lMSMGLwZszqYBBWPFmZECCMik
	3DN2p74yuF48ng43gIIYsXQNVTgFl/bGzt4tPTSvxeetNrAx68tAWX1DTCbvR+ERULco=
X-Gm-Gg: AZFdTZe26NCnifFfTwfKgO5dOsTd7aY5FIgUcoKDLLnhvjKSoYd9G2YsekMuuLd2omA
	40Imf2AvT3fvFMC7Kf8fN4AxvrmzgysmZd4DY7ZA+YrQPZdoJoBBhvOb0zG+9sRtr2IrkL2xzxZ
	v63d8XpRSwJrhc0sDLePoxzf3cl17WvvxJ9Y2xiCP8EnnmuaoJn3x4+VRs28ex9iiFnmynPxIfK
	lq2NEAohPjuk/HvntiKkI6WfOMEBv0vyK4sNG+A3+I0ncOC0Z7AU0PBb002JttE1NMZ70gQtLiP
	BH4jKeuPZ++1XcKGLugEP+tDtKgg9CHKG0sfWpmpn5mkNozPZOvg54bYNvL+XkcwJV3sEEznvgN
	l0HltnDrIu3/wPky9XJvFfCqgTqzqvJXpE63Wj+kt5KihpYAIdj+YysLFyC7DQ1oxJyrFsV0snJ
	dhYU2weHw=
X-Received: by 2002:a05:7300:f483:b0:384:e31e:3c58 with SMTP id 5a478bee46e88-385714160f6mr36512662eec.33.1796164458428;
        Tue, 01 Dec 2026 14:34:18 -0800 (PST)
X-Received: by 2002:a05:7300:f483:b0:384:e31e:3c58 with SMTP id 5a478bee46e88-385714160f6mr36512624eec.33.1796164457674;
        Tue, 01 Dec 2026 14:34:17 -0800 (PST)
Received: from hu-kuldsing-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm48570539eec.4.2026.12.01.14.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:34:17 -0800 (PST)
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 04:03:40 +0530
Subject: [PATCH RFC 2/2] firmware: qcom: Add legacy QSEE secure log support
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
Message-Id: <20261202-qcom_secure_log_rfc-v1-2-9eaf98f14605@oss.qualcomm.com>
References: <20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com>
In-Reply-To: <20261202-qcom_secure_log_rfc-v1-0-9eaf98f14605@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4OSBTYWx0ZWRfX5MNefZohrOAF
 8PkWYpN8N1NUXdoy8h6IoEdlX2vOCXp3yeMZmJIQPPaRwXLvWYfwPJ97aU+0Ir0w1FEqL72yChS
 2DJGe0lW38sLmKVOf1KnG7QPL6eHRmc=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0f4b6b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Ih18Y2AXc6sak4no2OEA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-GUID: qZgkYwJ6L_eZYJsv1o5w7N3UVI4ZvDS-
X-Proofpoint-ORIG-GUID: qZgkYwJ6L_eZYJsv1o5w7N3UVI4ZvDS-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4OSBTYWx0ZWRfX5W7jSsEHZTv0
 NvdQSrvZDhH8JCnFbx19LHCaUCrXkwNH3NJT4IBrTPH0jttcnfGl+55ESjD0V24KP85ZDRGXA3C
 QeF3yocVBXHsf26rnt636SlM5Nws+AfCSfDE3Uwi1LrteQ7HexW6cFxdcOJIGMREiqOMK0g4iEe
 AoAQlEk5/86fEjUUglohlfQkzKILiQizyYO9ocZu65prT7SpFhLR6iEzZZwTW4hzpneRGHTbUbn
 ndWxcjMcz8wUkF8lUp1tKc59SgUXq/Nahrjo7aihrd55a8y5olBlFT1iCFVp6Xxzn6GmV3q+9GN
 wv9NHKY/T6+ol7IONLG87yimuNECo+N4glTr3JezhD81CQc0ODIupxHpjiidFAkRD1As5qh5yg4
 uSQ88g6HMuXxVoMfmMzO5LKfQBRyFHWV4qbSY6glySBiHP8hVChFfbZeKMK3RFwhnMerRrXLbKD
 rxMIIug2FYtzo/3M7uA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010089

QSee log(or TA log buffer) is owned by kernel and QTEE doesn't own of
it's own. Implement new scm call to register this buffer with QTEE where
QTEE maps buffer as RW and RO for kernel by imposing access restriction.

The qsee log read mechanism is somewhat similar to reading TZ diag logs
and be done in userspace.

Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
---
 drivers/firmware/qcom/Kconfig           |   1 +
 drivers/firmware/qcom/qcom_scm.c        |  34 +++++
 drivers/firmware/qcom/qcom_scm.h        |   3 +
 drivers/firmware/qcom/qcom_secure_log.c | 237 +++++++++++++++++++++++++++-----
 include/linux/firmware/qcom/qcom_scm.h  |   2 +
 5 files changed, 241 insertions(+), 36 deletions(-)

diff --git a/drivers/firmware/qcom/Kconfig b/drivers/firmware/qcom/Kconfig
index 8ca173677c64..5698cac9bb2a 100644
--- a/drivers/firmware/qcom/Kconfig
+++ b/drivers/firmware/qcom/Kconfig
@@ -49,6 +49,7 @@ config QCOM_TZMEM_MODE_SHMBRIDGE
 config QCOM_SECURE_LOG
 	tristate "Qualcomm secure-world log userspace interface"
 	depends on ARCH_QCOM || COMPILE_TEST
+	depends on QCOM_SCM || !QCOM_SCM
 	help
 	  Provide a provisional userspace ABI for Qualcomm secure-world log
 	  buffers. Userspace is expected to mmap supported log regions and
diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index fa94eaa020c3..3ae452b4e93e 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -1099,6 +1099,40 @@ bool qcom_scm_restore_sec_cfg_available(void)
 }
 EXPORT_SYMBOL_GPL(qcom_scm_restore_sec_cfg_available);
 
+/**
+ * qcom_scm_register_qsee_log_buf() - register a legacy QSEE log buffer
+ * @buf: physical address of the HLOS-owned log buffer
+ * @len: size of the log buffer
+ *
+ * Register a DMA/coherent buffer that secure firmware may use for legacy
+ * QSEE log output. The caller owns the buffer and must keep it alive while
+ * secure firmware may write to it.
+ *
+ * Return: 0 on success, negative errno on failure, or a positive firmware
+ * status value if firmware rejects the buffer.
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
+	struct qcom_scm_res res;
+	int ret;
+
+	if (!len)
+		return -EINVAL;
+
+	ret = qcom_scm_call(__scm->dev, &desc, &res);
+
+	return ret ? : res.result[0];
+}
+EXPORT_SYMBOL_GPL(qcom_scm_register_qsee_log_buf);
+
 int qcom_scm_restore_sec_cfg(u32 device_id, u32 spare)
 {
 	struct qcom_scm_desc desc = {
diff --git a/drivers/firmware/qcom/qcom_scm.h b/drivers/firmware/qcom/qcom_scm.h
index cf90a565fdfb..d3d18041881a 100644
--- a/drivers/firmware/qcom/qcom_scm.h
+++ b/drivers/firmware/qcom/qcom_scm.h
@@ -111,6 +111,9 @@ int qcom_scm_shm_bridge_enable(struct device *scm_dev);
 #define QCOM_SCM_IO_READ		0x01
 #define QCOM_SCM_IO_WRITE		0x02
 
+#define QCOM_SCM_SVC_QSEELOG		0x01
+#define QCOM_SCM_QSEELOG_REGISTER	0x06
+
 #define QCOM_SCM_SVC_INFO		0x06
 #define QCOM_SCM_INFO_IS_CALL_AVAIL	0x01
 
diff --git a/drivers/firmware/qcom/qcom_secure_log.c b/drivers/firmware/qcom/qcom_secure_log.c
index 7760ad46bd29..1e0c8de753b3 100644
--- a/drivers/firmware/qcom/qcom_secure_log.c
+++ b/drivers/firmware/qcom/qcom_secure_log.c
@@ -6,14 +6,21 @@
  */
 
 #include <linux/fs.h>
+#include <linux/dma-mapping.h>
 #include <linux/io.h>
 #include <linux/kernel.h>
 #include <linux/miscdevice.h>
 #include <linux/mm.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/platform_device.h>
+#include <linux/sizes.h>
+#include <linux/slab.h>
+
+#include <linux/firmware/qcom/qcom_scm.h>
 
 #define QCOM_SECURE_LOG_SIZE		0x3000
+#define QCOM_QSEE_LOG_SIZE		SZ_128K
 
 /**
  * struct qcom_secure_log_config - target-specific secure log configuration
@@ -34,6 +41,14 @@ struct qcom_secure_log_config {
  * @imem_base: mapping of the IMEM pointer area
  * @tz_diag_base: kernel mapping of the TZ diagnostic buffer
  * @tz_diag_phys: physical start of the TZ diagnostic buffer
+ * @qsee_miscdev: userspace miscdevice for the legacy QSEE log buffer
+ * @qsee_pdev: device owning the QSEE DMA allocation
+ * @qsee_dev: device used for QSEE DMA allocation
+ * @qsee_buf: CPU mapping of the coherent QSEE log buffer
+ * @qsee_dma: DMA/physical address registered with secure firmware
+ * @qsee_size: QSEE log buffer size
+ * @tz_registered: true after the TZ diagnostic miscdevice is registered
+ * @qsee_registered: true after the QSEE miscdevice is registered
  */
 struct qcom_secure_log {
 	struct miscdevice miscdev;
@@ -41,6 +56,14 @@ struct qcom_secure_log {
 	void __iomem *imem_base;
 	void __iomem *tz_diag_base;
 	phys_addr_t tz_diag_phys;
+	struct miscdevice qsee_miscdev;
+	struct platform_device *qsee_pdev;
+	struct device *qsee_dev;
+	void *qsee_buf;
+	dma_addr_t qsee_dma;
+	size_t qsee_size;
+	bool tz_registered;
+	bool qsee_registered;
 };
 
 static const char * const qcom_secure_log_c125720[] = {
@@ -102,36 +125,6 @@ static const struct qcom_secure_log_config qcom_secure_log_configs[] = {
 
 static struct qcom_secure_log qcom_secure_log;
 
-static int qcom_secure_log_mmap(struct file *file, struct vm_area_struct *vma)
-{
-	struct qcom_secure_log *log = container_of(file->private_data,
-						  struct qcom_secure_log,
-						  miscdev);
-	unsigned long size = vma->vm_end - vma->vm_start;
-
-	if (vma->vm_flags & VM_WRITE)
-		return -EPERM;
-
-	if (vma->vm_pgoff)
-		return -EINVAL;
-
-	if (size != log->config->size)
-		return -EINVAL;
-
-	vm_flags_clear(vma, VM_MAYWRITE);
-	vm_flags_set(vma, VM_IO | VM_DONTDUMP | VM_DONTEXPAND);
-	vma->vm_page_prot = pgprot_noncached(vma->vm_page_prot);
-
-	return remap_pfn_range(vma, vma->vm_start, PHYS_PFN(log->tz_diag_phys),
-			       size, vma->vm_page_prot);
-}
-
-static const struct file_operations qcom_secure_log_fops = {
-	.owner = THIS_MODULE,
-	.mmap = qcom_secure_log_mmap,
-	.llseek = noop_llseek,
-};
-
 static const struct qcom_secure_log_config *qcom_secure_log_find_config(void)
 {
 	const struct qcom_secure_log_config *config;
@@ -150,6 +143,26 @@ static const struct qcom_secure_log_config *qcom_secure_log_find_config(void)
 	return NULL;
 }
 
+static int qcom_secure_log_map_readonly(struct vm_area_struct *vma,
+					size_t expected_size)
+{
+	unsigned long size = vma->vm_end - vma->vm_start;
+
+	if (vma->vm_flags & VM_WRITE)
+		return -EPERM;
+
+	if (vma->vm_pgoff)
+		return -EINVAL;
+
+	if (size != expected_size)
+		return -EINVAL;
+
+	vm_flags_clear(vma, VM_MAYWRITE);
+	vm_flags_set(vma, VM_DONTDUMP | VM_DONTEXPAND);
+
+	return 0;
+}
+
 static int qcom_secure_log_init_tz_diag(struct qcom_secure_log *log)
 {
 	phys_addr_t tz_diag_phys;
@@ -180,6 +193,53 @@ static int qcom_secure_log_init_tz_diag(struct qcom_secure_log *log)
 	return -ENODEV;
 }
 
+static int qcom_secure_log_tz_mmap(struct file *file,
+				   struct vm_area_struct *vma)
+{
+	struct qcom_secure_log *log = container_of(file->private_data,
+						  struct qcom_secure_log,
+						  miscdev);
+	int ret;
+
+	ret = qcom_secure_log_map_readonly(vma, log->config->size);
+	if (ret)
+		return ret;
+
+	vm_flags_set(vma, VM_IO);
+	vma->vm_page_prot = pgprot_noncached(vma->vm_page_prot);
+
+	return remap_pfn_range(vma, vma->vm_start, PHYS_PFN(log->tz_diag_phys),
+			       log->config->size, vma->vm_page_prot);
+}
+
+static int qcom_secure_log_qsee_mmap(struct file *file,
+				     struct vm_area_struct *vma)
+{
+	struct qcom_secure_log *log = container_of(file->private_data,
+						  struct qcom_secure_log,
+						  qsee_miscdev);
+	int ret;
+
+	ret = qcom_secure_log_map_readonly(vma, log->qsee_size);
+	if (ret)
+		return ret;
+
+	return dma_mmap_coherent(log->qsee_dev, vma, log->qsee_buf, log->qsee_dma,
+				 log->qsee_size);
+}
+
+static const struct file_operations qcom_secure_log_tz_fops = {
+	.owner = THIS_MODULE,
+	.mmap = qcom_secure_log_tz_mmap,
+	.llseek = noop_llseek,
+};
+
+static const struct file_operations qcom_secure_log_qsee_fops = {
+	.owner = THIS_MODULE,
+	.mmap = qcom_secure_log_qsee_mmap,
+	.llseek = noop_llseek,
+};
+
 static void qcom_secure_log_release_tz_diag(struct qcom_secure_log *log)
 {
 	if (log->tz_diag_base)
@@ -189,23 +249,24 @@ static void qcom_secure_log_release_tz_diag(struct qcom_secure_log *log)
 		iounmap(log->imem_base);
 }
 
-static int __init qcom_secure_log_init(void)
+static int qcom_secure_log_register_tz(struct qcom_secure_log *log)
 {
-	struct qcom_secure_log *log = &qcom_secure_log;
 	int ret;
 
 	ret = qcom_secure_log_init_tz_diag(log);
 	if (ret)
-		goto err_release_tz_diag;
+		return ret;
 
 	log->miscdev.minor = MISC_DYNAMIC_MINOR;
 	log->miscdev.name = "secure_log";
-	log->miscdev.fops = &qcom_secure_log_fops;
+	log->miscdev.fops = &qcom_secure_log_tz_fops;
 
 	ret = misc_register(&log->miscdev);
 	if (ret)
 		goto err_release_tz_diag;
 
+	log->tz_registered = true;
+
 	return 0;
 
 err_release_tz_diag:
@@ -213,16 +274,120 @@ static int __init qcom_secure_log_init(void)
 	return ret;
 }
 
+static void qcom_secure_log_release_qsee(struct qcom_secure_log *log)
+{
+	if (log->qsee_registered) {
+		misc_deregister(&log->qsee_miscdev);
+		log->qsee_registered = false;
+	}
+
+	if (log->qsee_buf) {
+		dma_free_coherent(log->qsee_dev, log->qsee_size, log->qsee_buf,
+				  log->qsee_dma);
+		log->qsee_buf = NULL;
+		log->qsee_dma = 0;
+		log->qsee_dev = NULL;
+	}
+
+	if (log->qsee_pdev) {
+		platform_device_unregister(log->qsee_pdev);
+		log->qsee_pdev = NULL;
+	}
+}
+
+static int qcom_secure_log_register_qsee(struct qcom_secure_log *log)
+{
+	struct platform_device *pdev;
+	int ret;
+
+	if (!qcom_scm_is_available())
+		return -ENODEV;
+
+	pdev = platform_device_register_simple("qcom-secure-log-qsee", -1,
+					       NULL, 0);
+	if (IS_ERR(pdev))
+		return PTR_ERR(pdev);
+
+	log->qsee_pdev = pdev;
+	log->qsee_dev = &pdev->dev;
+
+	ret = dma_set_mask_and_coherent(log->qsee_dev, DMA_BIT_MASK(64));
+	if (ret)
+		ret = dma_set_mask_and_coherent(log->qsee_dev, DMA_BIT_MASK(32));
+	if (ret)
+		goto err_release_qsee;
+
+	log->qsee_size = QCOM_QSEE_LOG_SIZE;
+	log->qsee_buf = dma_alloc_coherent(log->qsee_dev, log->qsee_size,
+					   &log->qsee_dma, GFP_KERNEL);
+	if (!log->qsee_buf) {
+		ret = -ENOMEM;
+		goto err_release_qsee;
+	}
+
+	memset(log->qsee_buf, 0, log->qsee_size);
+
+	ret = qcom_scm_register_qsee_log_buf(log->qsee_dma, log->qsee_size);
+	if (ret)
+		goto err_release_qsee;
+
+	log->qsee_miscdev.minor = MISC_DYNAMIC_MINOR;
+	log->qsee_miscdev.name = "qsee_log";
+	log->qsee_miscdev.fops = &qcom_secure_log_qsee_fops;
+
+	ret = misc_register(&log->qsee_miscdev);
+	if (ret)
+		goto err_release_qsee;
+
+	log->qsee_registered = true;
+
+	return 0;
+
+err_release_qsee:
+	qcom_secure_log_release_qsee(log);
+	return ret;
+}
+
+static int __init qcom_secure_log_init(void)
+{
+	struct qcom_secure_log *log = &qcom_secure_log;
+	int ret;
+
+	ret = qcom_secure_log_register_tz(log);
+	if (ret && ret != -ENODEV)
+		return ret;
+
+	ret = qcom_secure_log_register_qsee(log);
+	if (ret && ret != -ENODEV)
+		goto err_release_tz;
+
+	return 0;
+
+err_release_tz:
+	if (log->tz_registered) {
+		misc_deregister(&log->miscdev);
+		log->tz_registered = false;
+	}
+	qcom_secure_log_release_tz_diag(log);
+	return ret;
+}
+
 static void __exit qcom_secure_log_exit(void)
 {
 	struct qcom_secure_log *log = &qcom_secure_log;
 
-	misc_deregister(&log->miscdev);
+	qcom_secure_log_release_qsee(log);
+
+	if (log->tz_registered) {
+		misc_deregister(&log->miscdev);
+		log->tz_registered = false;
+	}
+
 	qcom_secure_log_release_tz_diag(log);
 }
 
 module_init(qcom_secure_log_init);
 module_exit(qcom_secure_log_exit);
 
-MODULE_DESCRIPTION("Qualcomm TZ diagnostic log");
+MODULE_DESCRIPTION("Qualcomm secure-world log interface");
 MODULE_LICENSE("GPL");
diff --git a/include/linux/firmware/qcom/qcom_scm.h b/include/linux/firmware/qcom/qcom_scm.h
index a0a6bc0229c4..f73664132e05 100644
--- a/include/linux/firmware/qcom/qcom_scm.h
+++ b/include/linux/firmware/qcom/qcom_scm.h
@@ -61,6 +61,8 @@ enum qcom_scm_ice_cipher {
 
 bool qcom_scm_is_available(void);
 
+int qcom_scm_register_qsee_log_buf(phys_addr_t buf, size_t len);
+
 int qcom_scm_set_cold_boot_addr(void *entry);
 int qcom_scm_set_warm_boot_addr(void *entry);
 void qcom_scm_cpu_power_down(u32 flags);

-- 
2.34.1

