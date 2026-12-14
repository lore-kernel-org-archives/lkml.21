Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253913;
	b=uFPgm5hAae/X4OqsChu3C93+yiPCRjprFTSaWJgkNLaR8GAUkAZyhdd7f22/oBS+GBre
	 PcAXg15FGca21G03/Ss8mqF1N/Z9yMWztUICi7u5d68VA8u21koVF0l32xSSPnxMqSbuJ
	 ZOWPlFfAGH6tJoa13iciKJba4c7nh401QMPqL3yaX8+guFPcTYRJ/V61XNccGLZdqVwwg
	 jR92JUyU8vEyoKDNepAUaKhjOFnnlO4RyIGhKDUKGqvbWlE9xP70CIp68lbUp+Erx45B9
	 IcSGkBGXiFN0xEdM5wxS8xEs3IMWWdn8HDsfYqWCVf1H3ZkuRHmVclUNU6+lVw691Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AHpX+CJt6Qss0GovwdS1md/dPY/v6rjd62cYF/cSrH8=;
	b=iu8M/EZhrQGwaykVE9vs/znfGLsqse/twV4FyB6RwEx5c98Zt5//dUR3pG7eUo/pEAiG
	 9RuXQ2zlhuosHobzwmtJT7YCQWWDJMId8l2HRxzieuUgKB6emoDRtDaLEF5pYboOwyvc4
	 pMbxiE4eVCBDDZRfwXNr49QYHa00BWxFqrJFIaaGAKUDZXfzHb7pgZCSGfM0Qkc5s0sMh
	 V4zvb58PsaHcQT9CB0JHZjkNPwl33OggD+6yGHN05mmLDAoTiZK3+GwmxKUJXjywY8rIS
	 S0xcOjRCS3xKCKg3czsp32pAsV9BapmSg2Qxb+B029/iFacDBwxXV+GRsuEiy8ORR0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T4R0fSJH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtvjJkti;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DBC606A338
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:11:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7DBC606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T4R0fSJH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MtvjJkti
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJPO1079071
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:11:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AHpX+CJt6Qss0GovwdS1md/dPY/v6rjd62cYF/cSrH8=; b=T4R0fSJH4MVUJ3ET
	nTWSRszE/XhzfwYat8/hU0lE+ooVpE+dUnXkckin9J0XNHU4RN7j3vYNO25nTXmN
	drgXx99Rk+90nufP1Opi1X3eHzlSwbcYSL/SoTkzmjPM5gqJ4gvrybLlAVX5xzqO
	gK80wd/JQctPlS8OKVxGY1p/zXliyNgAkJ2Z3TavNS/1IsNCc82vq0Qp5jowr7hn
	RXGAQKeGTIYYdZIHVs/oIwR1Q5fOKuQiGhfoFoIA3aUYkmmQuWnqI9EtAJk0UAXf
	uVq8XsCnWYjr92kidL/GovuYC7N2iE7lPBvD0Ird53hDxqL+t7trf8uL8un16orJ
	5zDD4Q==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8grdwy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 13:11:52 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04580de55so17406625ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:11:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797253911; x=1797858711; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AHpX+CJt6Qss0GovwdS1md/dPY/v6rjd62cYF/cSrH8=;
        b=MtvjJkti6DeXkEJqIWeDb4mxKeR5XyWmAvhcA+bx04gCeSBgL0H7DXJ30iaTXQjVB/
         pY6Ix7wjoClMknNjZizBEn12w5kgaDFWeTJsoBp2Sn/PdlvLZ7MUG+SUNPBMFk7K33aM
         VDT+6IQ6JqbDtJXYA7DvcsnDLNviQg5padNSNprW21EVXU/cnP2hKICZ9RHNvRGWrLf+
         KsRwTBHTI4Qt9JqWlUM4JdW9S/9+GWq0rJ0d5b80Af1k0PNpXLrziDw+tUDvKW6X8tDz
         X93E6xrxhqAmVx1qglDonCMLPzujHuXIQCqVViKhei8iOVbl123FB18XYM7oGH4Ee2US
         RXMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253911; x=1797858711;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AHpX+CJt6Qss0GovwdS1md/dPY/v6rjd62cYF/cSrH8=;
        b=FJ33iJTaYaihGKHIC5cJhcaankiBO8nm1srCDczUcKWrjxntI9b6RIz8yYIT1PfHY7
         ctBF0Zrp2Tq6j5XbMswCJzqOUI9Gb+BtMaYJcLTsDckT7YiedBh8ASNKHwkMbEOMK0nX
         88L7sFYBQQX6KqFbYYGlQXkHxW+9P8KfKuJlb1sOUAWtZny2mg5nzSoHDnlLIZgz3cq4
         nk4qjhrZeg9YnDJfDbCWtbUsApjCEPsoZFfL2/Bz5JTM0U591MIggfDGxnP9YKTlFC9T
         WlaPohkxRIZyYEUK/5NBn7jhEsLAAlhtUK07CNXOjXhrGcmKovVE2UMn2sG+mYR0o7lW
         SMIg==
X-Forwarded-Encrypted: i=1; AL+hErEVMF2HJtExmw40z/Rzr99mpcbdparobUD2WJMIn3WDiqtErMGwuVHucKR0E5M1tpWB/Dnqfq6IIC45VwM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWqUDQ/qjzKfMTYfwLNMYAxaKvjow8EccLBNmX+42Ozc+E/xGm
	Y8G1u1CXL4stWwWytli1ozjVpx7/eXlFtuowHzBcTWWvjuDDGX9dsB457Iv5S4euqtSyKjGeaL5
	T02SL2zyTRsHX3yWz/QXkz8JELPjOArmZhw3+ghUeFsAglDpHZ1jq6a0JujDD086I576Wzxc/JM
	k=
X-Gm-Gg: AZFdTZcDOgRwA7XY4Rs603ueD0iGXxcp/EYdeJOFRFDlxN0pTiE/MyYooFzXKKlMM6G
	r7/bV086iBe6UjVE/b+ePbKNxvV93qbrLaLQLnSMm8abDXLNCJCVHYAzzLfnJHBUj5c8zdsHcst
	4+9yhXGKVQcijONY3+BEhD949/V/NL5MpP+MCvtYrD1b6jMTRq8J4I1A0mfW9Nt+2ZgZXrToOBt
	tbHMt+Q55ywv/D9S9CVr9dqK3qWKVGqH1k2FIcAPzdQWr9EsuGVoXi9gcCUUqs0mvkMF2HENdXN
	8Xqfu81lZ/SUgGO8bcaWuBaAU8ahrF9pXMGtuH6zDTa8FsXy6u7Qwx2v3ZPd9lC6TgffPs0SZ/V
	TSJOroU6klfXtBtPcMdfHQXfMMIfOW9EET9FUOeK6Chfet3vocWQD0afXRYI0EWoCpP6s3ZI68+
	5xFpgPruk9sc9OapFt5x/19W0i9pkixN1E3ZFcr3eYnI0lQBrhyYxdZm0FBnN+rg==
X-Received: by 2002:a17:902:e5c3:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f4a93dfb77mr50155085ad.37.1797253911342;
        Mon, 14 Dec 2026 05:11:51 -0800 (PST)
X-Received: by 2002:a17:902:e5c3:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f4a93dfb77mr50154805ad.37.1797253910916;
        Mon, 14 Dec 2026 05:11:50 -0800 (PST)
Received: from hu-ajainp-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b3bb82e0sm44648095ad.74.2026.12.14.05.11.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:11:50 -0800 (PST)
From: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 18:41:02 +0530
Subject: [PATCH v5 4/4] remoteproc: qcom: pas: Add Glymur OOBMSS PAS
 parameters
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
Message-Id: <20261214-oob-support-glymur-v5-4-7099b03ecc9b@oss.qualcomm.com>
References: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
In-Reply-To: <20261214-oob-support-glymur-v5-0-7099b03ecc9b@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Anvesh Jain P <anvesh.p@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797253889; l=2115;
 i=anvesh.p@oss.qualcomm.com; s=20260313; h=from:subject:message-id;
 bh=cjXipNxg73IuKSeIFEXmN/cOi5Zj78a25Vr7OkF++Vs=;
 b=DbPbd6ouRawYR0uw8Wu8Wupi9hUmFZA2/k5R5KJNzn3qUtM3GCmSwh8aBP8CjZhdGV77r0uUa
 X+ThxcSPRawCQbmMHOA5L2nBS9aU//BT2UH5fQdcEISW0Zd74Bq+vzn
X-Developer-Key: i=anvesh.p@oss.qualcomm.com; a=ed25519;
 pk=8o9EG7gkPe2Er9y9UVCx8MTdcFCwU8Pa54hBZPuduXE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfXywiSM+28r3sU
 +Oucz2+Azovu6LGv1YGrD5YAyW/v2c9hf5DpFDpsA3GbSsUi2NgnC6bsyAV7uZC6gbdw3zqopCZ
 dsulfSu+STosIC/MJ6jBvxjkJA7s3FJ1UCHJ5RrffWgYN3TQRFfCXtU+mIX+qs+f+gjiNSNA+w1
 ByzftYXxAv3ElVoP1s32U2b62It/TDLfF912h3Q78MZULq0SxxJBWF6V4g24MnWMPIpwPoopqel
 r+n6c36fzt53sJsXMCXBhyNZt5Fw4a+sZqdeIWoBkfHl12Wey0g5tJTvL0orP332QA//pw7IuQ1
 NV6XvKEwAuZxKsJY2ueWdXQ7F+Uh/uGB4alJYBoW7q/mHEl5MZbE4zLIN5oUPvMEOsF0ZZeeYOM
 5EGZjlHyMvMeXdcEFzQXit3KZXbbSQ/ju+TVvJBFKcM4UuzfEwiTfB5cUuUK7LCPpeC4tQQXdj6
 vQTKIVdCWF2W2AAZZXw==
X-Proofpoint-GUID: 2BcAMeMED6AaunX0mLG6dOYhLLGWiWim
X-Proofpoint-ORIG-GUID: 2BcAMeMED6AaunX0mLG6dOYhLLGWiWim
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b1feb18 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=PB0afdDVj_GKkQGSUhQA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX+8CdCUjLUDqJ
 o6MvnqWIfA9CYUluh5G3x+ccsEPCJ1Xa5bqLP7M5AvcJgrmFPfuDnGEeiQWh7hXBMugcosK5AR0
 g9BLj4iKhw0crJwn0wX0yEiX71ULcHI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140052

The OOBMSS consists of separate OOB-TEE and OOB-NS Zephyr subsystems,
each with its own firmware, DTB, and dedicated PAS ID. Add support for
the OOBMSS PAS loader on Glymur platforms.

Reviewed-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Signed-off-by: Anvesh Jain P <anvesh.p@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index 3600c33151bd..2198965feb8c 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -2211,6 +2211,30 @@ static const struct qcom_pas_data kaanapali_soccp_resource = {
 	.early_boot = true,
 };
 
+static const struct qcom_pas_data glymur_oobmss_resource = {
+	.crash_reason_smem = 669,
+	.firmware_name = "oobmss_tee.mbn",
+	.dtb_firmware_name = "oobmss_qc_dtb.mbn",
+	.secondary_firmware_name = "oobmss_ns.mbn",
+	.secondary_dtb_firmware_name = "oobmss_oem_dtb.mbn",
+	.pas_id = 0x42,
+	.dtb_pas_id = 0x43,
+	.secondary_pas_id = 0x44,
+	.secondary_dtb_pas_id = 0x45,
+	.proxy_pd_names = (char *[]){
+		"cx",
+		"mx",
+		NULL
+	},
+	.ssr_name = "oobmss",
+	.sysmon_name = "oobmss",
+	.ssctl_id = 0x21,
+	.auto_boot = true,
+	.early_boot = true,
+	.needs_tzmem = true,
+	.decrypt_shutdown = true,
+};
+
 static const struct qcom_pas_data glymur_soccp_resource = {
 	.crash_reason_smem = 656,
 	.firmware_name = "soccp.mbn",
@@ -2284,6 +2308,7 @@ static const struct qcom_pas_data eliza_cdsp_resource = {
 static const struct of_device_id qcom_pas_of_match[] = {
 	{ .compatible = "qcom,eliza-adsp-pas", .data = &sm8550_adsp_resource },
 	{ .compatible = "qcom,eliza-cdsp-pas", .data = &eliza_cdsp_resource },
+	{ .compatible = "qcom,glymur-oobmss-pas", .data = &glymur_oobmss_resource },
 	{ .compatible = "qcom,glymur-soccp-pas", .data = &glymur_soccp_resource },
 	{ .compatible = "qcom,hawi-cdsp-pas", .data = &hawi_cdsp_resource },
 	{ .compatible = "qcom,kaanapali-soccp-pas", .data = &kaanapali_soccp_resource },

-- 
2.34.1

