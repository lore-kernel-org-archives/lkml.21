Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797498493;
	b=wgJayBxUKAvVmkNhniRSSQGXtZVSLtMiQp66JugplOnXyG3r4aCnjTHET4CIY93XHQZA
	 q14YgDJw7XdcwThKAdWNuObGy0AFwlCu7zhWkEXjW1RttvLrXBHx0e8fW3+MWQBHTL5pP
	 lVencm8aKjX88IQwCsuGOIMyahQ30Dh5lThnoP70fZgUt/0iIpwg+UP3FWD52CdE2crK1
	 Srm8WQTB5eFVLNc4x+ChjxDie8HCpqSVN4SPuHrHRMK6UjRGBqBrIx+Jttg3zyEYDnW5k
	 qyL9RGmPxVjQSl0YmNEG5MPEzlXTXH4GGjaBs5ccRW+4tk6B+0pcKuVSf1ArCqbnHJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797498493;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6fyDugYe0i/AVhIzYL8ln+BKH5LhI0+kxjmbRMEINqQ=;
	b=CYXrIRwywezjn5ZDoK+nkBbnAJXci0wZI6UuTrSkIcdaHPhQMQ+2wXnpQToeXkdH9ojf
	 L69T1aqhzZLPREkzxJzdo5uqki0spVNTveVHuGoSLSXoNfysV1TTYlPmr8N+O64OtgMTN
	 O0BOsceE58ccbSamuCTLQLqrrgvn9dxs7muvcjF5Kv4j7ldlks2Egp9MwtXLH8YjeYzZS
	 MQnPa4O18+gcBy0bgeUdABh+UAuar7XHpquY7SYUFZv8hKaYyLB1e08py/CmIwGfRSINQ
	 OK3wJa63rpXStmIN6ZB/SKynGobkquW7SVsOB3OGQEFOQq/qCXMjRU3GtyOQ9XN0FsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lyPLGj5T;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fSVtaSiR;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6403C606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:08:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6403C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lyPLGj5T;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fSVtaSiR
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7c2oe4071281
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:08:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=6fyDugYe0i/AVhIzYL8ln+BKH5LhI0+kxjm
	bRMEINqQ=; b=lyPLGj5TO/mfUMx8eCMct5JxEKgf+AfJ9AKVsozV/l8lh5rC2EK
	uWDdm9ER7uRwSWAY1p9OmTh+J0MnDTCknPVmbrH0MaKJCFgarIompHFCZZwkWn+X
	LwRC0j5WUcaqGlSTrX/VeZq5/atQUdE/dylLfXu3UKHQaD9Y5s9MZnkiUbKL5Dwf
	924QmMVWHjYHXAY/y6Huk4FFV7uaDcExxcIbqg/HqND3mmACBBMB6bUu/IHFY+L1
	iE+sAuAyexeFv5FO2js9hlq6vMGPX9VNmLoj9ptnos671g1WIgx93rDpfNFn6EyW
	RhSVHe1mN5G4LNh3mD0LYRAQyqXCLxXxRoQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h47g0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:08:12 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1dd962a3eso539698a12.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:08:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797498491; x=1798103291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6fyDugYe0i/AVhIzYL8ln+BKH5LhI0+kxjmbRMEINqQ=;
        b=fSVtaSiRlXYYGwn+F83C1PuK6fkxyIVQpvvF2EecrlXO5fG37q/HEcUK7IeD9yjDXl
         YuFIGfmr6fXguCe2DhIgGZ5TqN9i2TxHxwutiEASOWKH4EPQ7hjxnW2OtazSDwzzY0dD
         kepNJHldbm8VuxzviIV2fglbG5h44DSzX1uzaNdMQoh9Dv/48i+sgCjgUjN3YjYqJLzv
         p3NlZbB2XDN53atWP/2wzPjjDQSFTDg3G37DlC0WfiiVUtUAl2Brixeb7ohMGu2uePYI
         GNSLD7dnLOgO927Y9VS+W2aKzFx+ewftDd/psZhQLDNTWPALaF9L95AMuQAu/NCnjHJy
         zhKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797498491; x=1798103291;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6fyDugYe0i/AVhIzYL8ln+BKH5LhI0+kxjmbRMEINqQ=;
        b=0h+QIgt85cxCv+qXPvRSMS9Ablmz7Bpt8mzffxFsMCZF55Pc07UhqypABDnzPs+wjK
         TLmbKGBQZNVUdJ9wAfmvogZYdoqcTomT8fC04HCV9h+WILtubsW1V0p5opLfKV3PcdHF
         W36+3dUm9oiTr7fF2upOzFB5cEFJgaZs+PPp0iLJblxSUhC7yD3sC16h2zq+bB2n/dbX
         w0unoc6SYsiikOVfTMBY9OnNF6dhazbsorT8BCdTWDpSRRqFzJnTwswQzsOGajxgT7MA
         VXP09MhxwFWh8f+Vrgas0UyURWAe6+aX7kQ5/wkXWpx/hzgCPKrwWZDwL08qvOOqCKp6
         l8wg==
X-Forwarded-Encrypted: i=1; AL+hErHi/RQZUDx/hq6Dsyl46xsOztvm3+I3Ok/WVBV8SK2BgMQ+ayvQDJnhPHdQcC46ThmDWJwGKGeo8J2ZYag=@vger.kernel.org
X-Gm-Message-State: AB4q+uGTtMru6RV2owtHW89k/4IClSyJ4EjTDTfQnFoeYE9n0horXW4n
	sVo2FlEBOSTnEHLbLH+SOjmWLORsK3sEqMn0+IQb5DoQvsk9Re5ZMhDqAz0+MtLWdwGRaw8dgrk
	YwZjdlQD7m6hXqDHDa3AAe4E0gUBzRbvJBlZbzFqoAjcFz9FYfDWbHfIhoWvQKsFOMac=
X-Gm-Gg: AZFdTZc7wJakli0fGWuZQq7W/1RHXqzwfIyAVvca7EQc4vRE220pAsXnCG71DdtmFcm
	PyX7dG8aMugoCbQzBvYBlrCvNDkMwQhbqdAh5YKbiJ7oHgjMxqJIlAm4mSiwHde2q0c6X95Fnz4
	+fIMTpt7RRnD/7tJGvT3186Bk13sTKFS3Ju7B53MKAtJGXFYykjC0MkO9dB489juBkO5lxcvoFY
	b/XWqURBPWu+iiP2KCflfpcxIHtbvq4dYf+C/GucmYda/NejydgT9dwBhQDaEb/pv0N/hNnBXSt
	YbODGTi15M/nF+vXSQjKIuoVOq0wI3hCj3k5BeZAkgDrFzh1q8ivuppiVspivLatlUCw/zMGgfI
	7Z3aS0eiKG3ULgKSLK1QvnQPUzsOuO2MVB/MLknib7B9qcgGPlGcEucUu6ctb/qwCBd0Q4P3DeA
	oEspSWvZYrsoOnnwxMbpYhetSGUB9N+rI0QBPB9fxs1hY0A2NaT086XHGved+blxn5K9+6aL6Tq
	+rwC4c+0V13dZIt75I5hLIXJAM4TuTR18mL
X-Received: by 2002:a05:6a20:10f6:b0:414:1abc:6ebc with SMTP id adf61e73a8af0-429e63d40c1mr1445270637.5.1797498491380;
        Thu, 17 Dec 2026 01:08:11 -0800 (PST)
X-Received: by 2002:a05:6a20:10f6:b0:414:1abc:6ebc with SMTP id adf61e73a8af0-429e63d40c1mr1445233637.5.1797498490870;
        Thu, 17 Dec 2026 01:08:10 -0800 (PST)
Received: from QCOM-oorDxvP0dv.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf69568sm5134872a12.14.2026.12.17.01.08.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:08:10 -0800 (PST)
From: Shankar C <shankar.c@oss.qualcomm.com>
To: anup@brainfault.org, tglx@kernel.org, radu@rendec.net, pjw@kernel.org,
        palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr,
        sunilvl@oss.qualcomm.com
Cc: linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org,
        shankar@fw64.net, Shankar C <shankar.c@oss.qualcomm.com>
Subject: [PATCH v4] irqchip/riscv-imsic: Use the global config for ACPI fwnode lookup
Date: Thu, 17 Dec 2026 09:07:57 +0000
Message-ID: <20261217090757.279294-1-shankar.c@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfXypV/bJgGjRMU
 edQxnhCWX4C6ATzbDPJg/zoOD8va9yh+yd56YtrYvt2dJWSnOjlXhB3MjMrw0K6A/lc05MCl0CB
 yDFGGsC6G7dBuMD77Xdb/zFe73Q9AMJeDMsM9fA9My4mdwu94r97WZwx8qJ0ABss0b/vYv38gQR
 HLc7BvLCm8mebzmeljndxa85RfATQxosv86KI/bEglXqxRQsh7PkgYUOXFpxyFDBhx8PZo3fX2O
 pGHlKwGD/rEYw45Wio79B2/hExyVr/pqZUJuaoO68txjlhGLTwfvKc5uz75Do4HxyCuaCVwJJH6
 nxkICnwg9YAG2I0oWO6AvRHWMH/h5nDxuYz2g5NUNB/PpTwr5Hpd6S3NVX8cflh4lInUOzrLJKP
 5MTx0/1yNfFZl6HMLxvTyoNRGINBqdNzsJNskDgPi6UZk0zaJLjBE5JHlQLiVGRAqL7rZQbsOeF
 sb+ZXaWhw3vsnKujzdg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNiBTYWx0ZWRfX/yr8GDD3Sne/
 b1aG/sJ7mwChXM72PxgSqDFI9oENbqa2V0B6oOekRTDwwg+xvnAZ0bnyLA2jKelG1R3y+INhBMv
 9ILkj5DlzYndjrk2voQsxJh9NYhlDik=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b23a67c cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=W-_n0kkjAAAA:8 a=HYabIgl8u4gll2-zuz4A:9 a=x9snwWr2DeNwDh03kgHS:22
 a=qeNa2pbTr82C0GpJEZFS:22
X-Proofpoint-ORIG-GUID: -x0VHRgB4tLPmw0Yh7zkrpduKi4Hnrue
X-Proofpoint-GUID: -x0VHRgB4tLPmw0Yh7zkrpduKi4Hnrue
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170036

Use the fwnode exposed by the global configuration in commit
ff6f8cd2919b ("irqchip/riscv-imsic: Expose the fwnode via the global
config"). Remove the separate ACPI fwnode pointer to avoid duplicating
the reference.

Signed-off-by: Shankar C <shankar.c@oss.qualcomm.com>
Reviewed-by: Sunil V L <sunilvl@oss.qualcomm.com>
Reviewed-by: Anup Patel <anup@brainfault.org>
---
Changes in v4:
- Rename the local ACPI MADT IMSIC pointer to acpi_imsic to avoid
  shadowing the global IMSIC state pointer.
- Set imsic->global.fwnode to NULL on cleanup.

Changes in v3:
- Fixed commit message.

Changes in v2:
- Store the global configuration pointer locally to avoid calling
  imsic_get_global_config() twice in imsic_acpi_get_fwnode().

 drivers/irqchip/irq-riscv-imsic-early.c | 16 +++++-----------
 include/linux/irqchip/riscv-imsic.h     |  8 +++++++-
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/drivers/irqchip/irq-riscv-imsic-early.c b/drivers/irqchip/irq-riscv-imsic-early.c
index 06726a062b75..a6bfe452327f 100644
--- a/drivers/irqchip/irq-riscv-imsic-early.c
+++ b/drivers/irqchip/irq-riscv-imsic-early.c
@@ -248,18 +248,11 @@ IRQCHIP_DECLARE(riscv_imsic, "riscv,imsics", imsic_early_dt_init);
 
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
-	struct acpi_madt_imsic *imsic = (struct acpi_madt_imsic *)header;
+	struct fwnode_handle *imsic_acpi_fwnode;
+	struct acpi_madt_imsic *acpi_imsic = (struct acpi_madt_imsic *)header;
 	int rc;
 
 	imsic_acpi_fwnode = irq_domain_alloc_named_fwnode("imsic");
@@ -269,7 +262,7 @@ static int __init imsic_early_acpi_init(union acpi_subtable_headers *header,
 	}
 
 	/* Setup IMSIC state */
-	rc = imsic_setup_state(imsic_acpi_fwnode, imsic);
+	rc = imsic_setup_state(imsic_acpi_fwnode, acpi_imsic);
 	if (rc) {
 		pr_err("%pfwP: failed to setup state (error %d)\n", imsic_acpi_fwnode, rc);
 		goto cleanup;
@@ -299,8 +292,9 @@ static int __init imsic_early_acpi_init(union acpi_subtable_headers *header,
 	return 0;
 
 cleanup:
+	if (imsic && imsic->global.fwnode == imsic_acpi_fwnode)
+		imsic->global.fwnode = NULL;
 	irq_domain_free_fwnode(imsic_acpi_fwnode);
-	imsic_acpi_fwnode = NULL;
 	return rc;
 }
 IRQCHIP_ACPI_DECLARE(riscv_imsic, ACPI_MADT_TYPE_IMSIC, NULL,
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

