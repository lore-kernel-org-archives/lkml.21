Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631403;
	b=RHXnHIu/Ca8UOH8d3G7+PW8hnTVdiDSGtAZNAW4DLTeBmK4HDIPFc/S+Na3osdB0PQsq
	 9GAHpF5ZppKvHloWZtTS4QJfIRFM/eGGlUepGK5zK3bk59l1CM7MqVjWyy3HGspMSnNeJ
	 xxtIVIv+J/Zr0en6OCQx33BUsNklsEfzMJt8G76Kuz+zBDisc65Of3by16poWeCIbh6Lz
	 FcAHy6oieXUhSp/vqeHe0d4mlloDFy+ScRXf4TLdvEfXGxUXhXo9M/8kDCoYl2HRTidhc
	 m4jCcCfHhU3Lf1fXWZdXQV0QwevUPAQLaUIa9Q3XHfuejYjhSo3uUxlmBMy/Uw9B3Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631403;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/P2ZkpWXyDDaxQxyd5HtjEGZZIwYO3BZtD506207bzw=;
	b=mlc7lffuUJylqhj7ouELupEa7PZiJ/+BMP6xA1dznHdKLd2Q4+FBM5W2BF/TAPW3mPqV
	 KpRVj05LGkL8Qe1b8IAlJnVWTUWeIuYQUbrBsEwqd9plqZkIEhgPxod8vpi0bNIiE4TF2
	 TdHF1onHRF9zo+I7O81e0fn8hAdBvXMQa9LRds82tLSNjXhDWkXlS+NE9GRu10bmHBKCR
	 zRw3Ucj40iym7iRYxQu4miqh4fzMo0hqDitrHQExbDqCJFBBgnsNBgPPrYYKL0P4hOD1T
	 dzDl8v+uohl2STe5DKIwXpNEGn3lZCHZ5LqYeH8qxgo7qlWujvkD7mLdDV9xqGzFawg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mzh/rTVF";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PNEMqh63;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76B68606A339
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 08:16:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76B68606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzh/rTVF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PNEMqh63
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76jsrW1900644
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 08:16:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=/P2ZkpWXyDDaxQxyd5HtjEGZZIwYO3BZtD5
	06207bzw=; b=mzh/rTVFVMIx4VfqEehQeyA2KuPSG/eUjd9HSMasLoCSClZs+A5
	Xn6AMwAzRAmQAOMiDp9+2vxkdMLJ0Af+kXZlKu1ZhsRGMqpXgqs8fsUIn4WEhJVF
	n1etgEBSrDXiDGSX2xGogt2TRxySvUBCkAoNWo6WXweYDlI2iqaOXqATxz9AQAt6
	Zbjq6HxENpyGBNKAuq+e+WDiryLHOIe+WngWW1KDS8XOctRCLry/n4RDMldCq3MP
	RSDZnS9NzfUy8CxPuzhbFyFu1X+nTpvnDCItxAa0kMRRBRQol2DB3qg5U9k0YUB5
	m4vpvfC2+N8BoCG2E+p+VQHu5gKa+FfQaLg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0rrad-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 08:16:42 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce0f6cf2a01so1775285a12.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 00:16:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796631402; x=1797236202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/P2ZkpWXyDDaxQxyd5HtjEGZZIwYO3BZtD506207bzw=;
        b=PNEMqh63G50ezwyh+Jps/u6LW+C+g6rQ6RGqDFPnP0JUiJv/eFh1M5djsiE6ccHfZd
         mKD9FpnH1tHx18qmg0a3/dqgnI6pON1oVw1FEu3wew07O3MhXU81nj6+NHOO9VjHgj3j
         acuuJrjT3WzUN0tO60TXOpRWlEDx18GQ69Bn53ebqOQttnKqk8BpkZpnEMgu2MIpJoBz
         XLaL6rS7/iSvJWpXnwFE9pgkHz4Si4J8FlIHL2lwScdeXldpAmIXqF+PfSE2Nyv3IWAX
         qanZEDFj37D3U/EjIHCvSg2aW0DdI+s2vAuUQNNT/oqJZHLesC2lMIzc1VOOtRIjlsPl
         TjKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631402; x=1797236202;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/P2ZkpWXyDDaxQxyd5HtjEGZZIwYO3BZtD506207bzw=;
        b=pth0ZUt40vp69XR0GWJx2TrlC6wSkB4fFw+5bBHIjU4ZddvQvlQLQ5N/6OS2oOR3eC
         EWefbupo1RJx++0Gu9Va0R/42h25nGO/kktpACLIU5zhYLqM+qRhPPehqOFvd4waW63d
         a0YSt9Qfv2rUgRp9Di2FwuztFrJ2xSZWsyJO7NrISN5bVHX6UtpK+LMR+05HLvSJN8l2
         OZIC/hJ2Dppy3R8ZcG/030VGQW0O5OMo1e4aNlZ2+CNoP6gznXEuAMphc0DC0wAmd1vj
         tigr9e8ypdYwMPIH3KYZkS0GxkTnLMaHHqLuVRdtKyzcy+sr8bilAFIXpvLQKvpVahX+
         zJvg==
X-Forwarded-Encrypted: i=1; AL+hErFBFa4kfaKoqHY91GnlVdTjwCWcCxbAl1t7XXO7UCUF8hqu957g2UCEzf1TcMPk1hnMs6broNU2InX0dEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHTsPgziprg7ep8K41UDnKSwiycG9JI2aoaOREwFmzlYFrJro2
	pZXxFa+HX0utCpcLBkNKIIyrtqAw3RK5/mEAhplNLM5vvI8aAU3ylyZkLbjwntIMXBm3RI1CbGY
	i/ThPTo0QeMhgWiYHTDivp6cOzB4DPRJ3f+adsdMFO4YqiTu+qwv+A5e00hDxYAmK84w=
X-Gm-Gg: AZFdTZdi1tS0Qrm1H2SVSYXNq0/trjXzIIHFHd1Bt9c5mVlLS+sxQp7dn5FkO3e0Qyn
	JYMi8usOjq5/3QmiGaiEqP4nJL5fug8KYdrD03SbSV9npiU7TkeEBEzShSBanc4Ps1DmKGg/x4E
	7NafPl6e1eTRM9J9Cph5XxNisP9Hq+Gzw4VjsCPugwaic7c67UR/IX0NrbrOUMfDiQgaXAd2sfG
	ADUEalSnZBZateYSvZoJEcu2glvr2ESvFkgt+pd6fJG6RpB/2KqO04jLJXjnoHazb55ZyJ8GXov
	EvTOkmZ/hAPZfaHZB+71LcPpH+a/tXmD+dDLEn+9ZjC1f3OSaSSaH19YfW1AyFAEV+VQDr1a2wf
	FbBJYGFDaMvZGzIQNNWgJto0s8VNgbnb709s/txO6DTTYK3c2U120WZ3LPR4BtYfROlvGejL0v4
	EqF3GX8bWiM8aHqpzQW7ygcRERyTalHm5DRsyhXXdm3HZFv+cGQ4XaxsOMmlhsAJJHw1iAQsPaI
	UTuDmkQEtX+RlRfOX2EsSZRKQ==
X-Received: by 2002:a17:90b:1e42:b0:3ac:a521:95e with SMTP id 98e67ed59e1d1-3b5e065388emr8705140a91.47.1796631401909;
        Mon, 07 Dec 2026 00:16:41 -0800 (PST)
X-Received: by 2002:a17:90b:1e42:b0:3ac:a521:95e with SMTP id 98e67ed59e1d1-3b5e065388emr8705113a91.47.1796631401352;
        Mon, 07 Dec 2026 00:16:41 -0800 (PST)
Received: from QCOM-oorDxvP0dv.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6168ca65bsm7049827a91.4.2026.12.07.00.16.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:16:40 -0800 (PST)
From: Shankar C <shankar.c@oss.qualcomm.com>
To: anup@brainfault.org, tglx@kernel.org, radu@rendec.net, pjw@kernel.org,
        palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
        sunilvl@oss.qualcomm.com
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        shankar@fw64.net, Shankar C <shankar.c@oss.qualcomm.com>
Subject: [PATCH v3] irqchip/riscv-imsic: Use the global config for ACPI fwnode lookup
Date: Mon,  7 Dec 2026 08:16:19 +0000
Message-ID: <20261207081619.11361-1-shankar.c@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfXzQvNC4r3JpgK
 WfoycS9Us57qc+cs8fEIKvm3ObNTeigxONZNqIg2+7A+F2YN3OBS3kcHVxQbzSo5UT7p8JeD/fs
 I6wHZWiFhheV4NuuwWudyo8sOCEKh9U6hdnglY8S+QFHfxqr1tKW2atv6AkhA5z15JWi0OD+OYJ
 kdAFcXJ8+EHLenHaFgMTYknWIAQWXEWI1YusAfHrnhMFPH59dJSNsaCoGd700WG9n4wyOsNAi98
 0TbYif/OerQEKi/LQLwTBZylZhK5hdbHmVYfqSmx2O28BHxUzsHZ0Wfie/17Vvohza25rUQ7lRp
 mtBs2izZNihX+S8afN9mkwkViFibpEmXcFiw5+Dbtn8YFMg+GVi3VQZB8n+1QmxcqoIJV3HAzgN
 L4xB1g6op5NZNN66zJSishm2pgN5CrKD4T95bR6WqcaBfvmGI01iSocd7fHZld4b3t3DVcXuYcn
 JWLA2z1Wp0OLEtagxmg==
X-Proofpoint-ORIG-GUID: aZ3UdxfgOWJVXDOrNlGMy33tDzdcGiq6
X-Proofpoint-GUID: aZ3UdxfgOWJVXDOrNlGMy33tDzdcGiq6
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b166b6a cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=SZpc4aGdpnbTbknyp7sA:9 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAyMiBTYWx0ZWRfX5BroDDXkQMcB
 MMINjxo0G+PX6u+EjjaXR8OcroNEFyLDw8IddJMtttwz+7T6+XVt1MR//tJQ4vLxR3H09bo2I7R
 fX+lJJIKOGeD7t07lJfVau/ndGZJ3hQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070022

Use the fwnode exposed by the global configuration in commit
ff6f8cd2919b ("irqchip/riscv-imsic: Expose the fwnode via the global
config"). Remove the separate ACPI fwnode pointer to avoid duplicating
the reference.

Signed-off-by: Shankar C <shankar.c@oss.qualcomm.com>
---
Changes in v3:
- Fixed commit message.

Changes in v2:
- Store the global configuration pointer locally to avoid calling
  imsic_get_global_config() twice in imsic_acpi_get_fwnode().

 drivers/irqchip/irq-riscv-imsic-early.c | 9 +--------
 include/linux/irqchip/riscv-imsic.h     | 8 +++++++-
 2 files changed, 8 insertions(+), 9 deletions(-)

diff --git a/drivers/irqchip/irq-riscv-imsic-early.c b/drivers/irqchip/irq-riscv-imsic-early.c
index 06726a062b75..0fb5484d0cd7 100644
--- a/drivers/irqchip/irq-riscv-imsic-early.c
+++ b/drivers/irqchip/irq-riscv-imsic-early.c
@@ -248,17 +248,10 @@ IRQCHIP_DECLARE(riscv_imsic, "riscv,imsics", imsic_early_dt_init);
 
 #ifdef CONFIG_ACPI
 
-static struct fwnode_handle *imsic_acpi_fwnode;
-
-struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev)
-{
-	return imsic_acpi_fwnode;
-}
-EXPORT_SYMBOL_GPL(imsic_acpi_get_fwnode);
-
 static int __init imsic_early_acpi_init(union acpi_subtable_headers *header,
 					const unsigned long end)
 {
+	struct fwnode_handle *imsic_acpi_fwnode;
 	struct acpi_madt_imsic *imsic = (struct acpi_madt_imsic *)header;
 	int rc;
 
diff --git a/include/linux/irqchip/riscv-imsic.h b/include/linux/irqchip/riscv-imsic.h
index b7be1aad7774..886f82e52546 100644
--- a/include/linux/irqchip/riscv-imsic.h
+++ b/include/linux/irqchip/riscv-imsic.h
@@ -96,7 +96,13 @@ static inline const struct imsic_global_config *imsic_get_global_config(void)
 
 #if IS_ENABLED(CONFIG_ACPI) && IS_ENABLED(CONFIG_RISCV_IMSIC)
 int imsic_platform_acpi_probe(struct fwnode_handle *fwnode);
-struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev);
+
+static inline struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev)
+{
+	const struct imsic_global_config *global = imsic_get_global_config();
+
+	return global ? global->fwnode : NULL;
+}
 #else
 static inline struct fwnode_handle *imsic_acpi_get_fwnode(struct device *dev) { return NULL; }
 #endif
-- 
2.47.3

