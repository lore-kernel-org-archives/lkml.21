Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796031744;
	b=R+2i/5mjMJZWZRl/ymeP8BUQNya3UW3/CDlQKKgqMA2SNySZvwgzItDTB0ZwkBcbMwzx
	 rPhDDVIFNXW2I5fWfVBneaFXKRqne3HqWJ6F6OBUFRQSeZmOJIHPM1ByLDggPjUWiNbmT
	 MLhfcRjWqS4OBd7pFe85+Sn2TqgtUUZOGJCseeQc3Ufw3lJG6/5zEgJcAOyeD+susfoti
	 KrEZ7LzwyLP66HB5pOBqopJrqak4HcAJJzIa0wrag9Glo03EctF6J585aYZqaM0ycbWbA
	 t4tIrIu2D39LWgSEa1BDfYyQdLGPD7nhgZCGb8qFF3xRuF5HWLdzkrcyaeCktsKDSkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796031744;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FnMg5UPKDMQ2nS31hHlaL15XFy8FWGHzw1WquYBXuJk=;
	b=jiEjA2WI2ZpSXUV3mMJXgmgoRdp/2+9Jz+j5YyElc73qmx1VhINanLTJQgCjaKLSipQ1
	 NFaFWxhdjeZL0fUkBLcjy26gBcVJ7rFse2CP9joqUXlKouUzqtFCgMANRfBdNMYfb84uv
	 YnkU+xhAIdEdMItY9Yi7L72bOOllRstS2JgpdMk4UeDJEBXJk338H2vpg66tswAmQGjnD
	 sGPnOZgWg1U4QHSTy3Pj29YEQ+NQ4WF50hu3+QsLzZGPCWD2ZE/xB6TmO/bpFXavm7poT
	 D2/eA5S5fyIWay0u1YedXjChS4WUvJdT9ZACv8ekGShErJNQBOvd65d5VWlhMcMluCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlYNWpik;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AhA5Y6L3;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C1B606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:42:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C1B606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZlYNWpik;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AhA5Y6L3
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V1Xf576188
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:42:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=FnMg5UPKDMQ2nS31hHlaL15XFy8FWGHzw1W
	quYBXuJk=; b=ZlYNWpikUNdxca9YXdsaRz7CQ2ijHFkdMhoLuLxzgorx3HOTlRH
	Yvo6gbR7ORlVqbJBlthi60/KutTl676gcA0gLiPqMHDxhrPtjhgZQVzM1+Gz8Sp/
	dfsuiaiKArbLeDHTdo0TTyTqH0vPySTJcpu83bVRFdBZeore7yMoAVQgBVnvZ09w
	vw+VSHr0cCcTLC0gB7JFRiY/Uvgu37aWCBY5fj9/MZkyM1YfM0H5uuBmh0WkIvDh
	AINq7s8tETYf8H9Vc6ZORG11h/K4DY+e31XhJFqSrXT931Vs9rrZSawGuBQHoKjb
	nlcIzEraLmd4wrTgd0rNPp0bHSjedtIPWRw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrgkm4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:42:23 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b41e8c1ac0so2514881a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:42:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796031742; x=1796636542; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=FnMg5UPKDMQ2nS31hHlaL15XFy8FWGHzw1WquYBXuJk=;
        b=AhA5Y6L36/W4qEKxm2HB27W3sX0x40c9Cm6Ve83zsyWioUxqLJN5jClm6HdoG6BcUs
         JB0nEfI7X89LHAjFjz2qYCWR8JinxUM/dfifXNksmANlAhgbY/fhcMwAz6ebxN0uOezm
         rga3/CLVIB3itjk9m9FTMoJTaSdEOjBGsUUugDT3q6a59hxhozDEhzrh4NTWiKQhIXOU
         UMN2/yISmAnyp06KlR+JRlTp1kxZyGEN1clnX95XLPXQUWM8o0gth7co+am1/HUizLix
         trObVDm5/tsGsQAl0Ln2Pvc8MTbaz1t5tXXG2mLa0UsS7pK9matYjsccYJcN3UViB+pq
         QKfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796031742; x=1796636542;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FnMg5UPKDMQ2nS31hHlaL15XFy8FWGHzw1WquYBXuJk=;
        b=QyNh3DQxZMERVKQyABokulezsFaYK8lIOiQrxoinQF5buMJiQ0m2jSI6VkecRbambg
         epneMcVWk3Ie3bOoIUxnjyTdEv+O4Nx81tAicFTZLIItpw/cEi2jdIWHJS+XxGmIbmga
         2OmwL2lVLwMBeAmGF+FurSCGnadZhUZqs+npoE4m/PKD26ISyZHUl+V32rPPs8CTXEEx
         Jhc9hxqdu/hOSpt5J9QDn2GiMIqNcR+4XHcfu5VpNnW04U8Yg0aqbITX/2DunXLY1a5M
         ye8nrn4YwTbzyAXgor1h5wP6E75U7lSGRiXIOJp+5dA5iu8htnDnKkKoI1VlSPwhEhHk
         zF7g==
X-Forwarded-Encrypted: i=1; AL+hErHchV2WnmuoeTkCgCs/obHeufQxLr5kRtkxSCRHZj7raYbhJLhvaTPmUOYpHOd/Cb7Q3fi/Gk9rpQ619/8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+mMu9+j7Ub5EFA+KB1P5TSwMfInXn+lSjP/+euVrqda2Yg0uD
	fwlCxjdkU2Jnv9OGWbUczkQYgjAkxAKRkcwP0sf0FohHPyz+vH1Dkon/ag0s+U/qfBWU2O0EAIZ
	8+oYM8f+HGXJYuTLRmWYck0to44M41cQK0TbAgJyOG+iQM/jET5BwBEUuXUI2YoYFTkc=
X-Gm-Gg: AZFdTZdUPI+bS2s3idiOSO5Gi0ZAe/viOD/+hQwyIdSqMTyphV8V/E8wLuQSVqGpWro
	EokHMgaqMVO4upxJiIXiL7NDTI+vWBm/YuOc13PU8UUXLT0Hm9TYbMDlfj1Typua4qILExixG5z
	yXwvl26faI/dEWF8SwSIVMBoNI52YeH2BFedCyIIk/vYLZ9n5yXbdi1exbUcPTU7pfLYgxqJ2t8
	mS/LYxYByBZd+LrA8CC2vIO7fd/2orx78TnPQwOQRko3Gmg5xB1ZMNls3CDIcxcLtQqxR/V4K4a
	D3ccxM3KCzTQqBd0Mn65x1pTBPWxnKDAuLGFv1vNcwwJRM1M+uFx8+eXZaZWMbI13zLZwZMWcaZ
	BV4bhDIYu3zRjTm67BVJ7G1zZGJjT5VO+fZpCkEwMaFUn3EAVtKhJt61Cvp9yuIWgS7VYH8EyRg
	jeFyVEVspmODg4aIuwfRhVdl1KAUsN2VIICSySKeiAWh2n8kK/m12MCmlBQ/L7I642XgzmSkWnv
	kNZWd6u0rltWnuc4Cc8Q4GhxQ==
X-Received: by 2002:a17:90b:2688:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3b41c955b9dmr31632088a91.46.1796031742380;
        Mon, 30 Nov 2026 01:42:22 -0800 (PST)
X-Received: by 2002:a17:90b:2688:b0:3b3:cde6:d8c8 with SMTP id 98e67ed59e1d1-3b41c955b9dmr31632064a91.46.1796031741888;
        Mon, 30 Nov 2026 01:42:21 -0800 (PST)
Received: from QCOM-oorDxvP0dv.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5624d0b07sm9771578a91.15.2026.11.30.01.42.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 01:42:21 -0800 (PST)
From: Shankar C <shankar.c@oss.qualcomm.com>
To: anup@brainfault.org, tglx@kernel.org, radu@rendec.net, pjw@kernel.org,
        palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
        sunilvl@oss.qualcomm.com
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        shankar@fw64.net, Shankar C <shankar.c@oss.qualcomm.com>
Subject: [PATCH v2] irqchip/riscv-imsic: Use the global config for ACPI fwnode lookup
Date: Mon, 30 Nov 2026 09:42:14 +0000
Message-ID: <20261130094214.263404-1-shankar.c@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX/NfJI4YpaT33
 qQtElkeaoNE7UyPeTu6rEMlgkwYT09o61VEAuJT289RjbMf9gKJRRwP7SajSs8KxF88GuOsZWcr
 8QeAQfYdxs7Q7CcLP9bMIrKQV8cyyU/uqkCwA1IdYPum7ubJJthSNPT3K0aX2K1KTq8kkypVHmO
 OMhSwiai5TXQhbyESdA5vPUtS8+Ab71sYLFW844aLnzo5aq/n6FbEFEEH6AyTxQRT1pHssVUR8n
 wYqcbuZMYGNS5IlJxHLphLTHEzB9OvK6NUlc7ouXXezQ97m4bP0MNZiX9FRMNgrCEQu1bSBUTZv
 +Bgdl0qhVRQVsRB9n0AJ4UJecLR/L7vto2dHUl2+mXVdLSyseuFhFvyexSHUqW9qHYPPTgLxSyL
 b3+qNg58ts7mEOJXNl2I0dZz4qdO5uOu7nxPpqCa5ZXAlxzjQmwmTvdfHfjB4Uva3d/czCAeSau
 xxzRnlbg4oSBjP0/tiw==
X-Proofpoint-ORIG-GUID: YOqr1R9VK36_ppfpO3mIvJzKmrWj1vs0
X-Proofpoint-GUID: YOqr1R9VK36_ppfpO3mIvJzKmrWj1vs0
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d44ff cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=SZpc4aGdpnbTbknyp7sA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX+EPBx+r1KztM
 2gzI7qMH5VXynG9O9r6+z7r0YERnOmuYEDQNuMA2qIOPYSECptagy9na6UDx3mt1bEVwZGAMGzT
 VCt+jcemPeYoEz8t5DYadqCcIsAApwI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300038

The IMSIC firmware node is already available through the global
configuration, so the separate ACPI fwnode pointer duplicates that
state.

Signed-off-by: Shankar C <shankar.c@oss.qualcomm.com>
---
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

