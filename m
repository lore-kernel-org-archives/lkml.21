Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594291;
	b=n4v5CdrWhUgSZSDMOA0zthRkvuk51l6qyi16YjCQN5SnM571/gAOuny7UTjkRw8c/MgD
	 5ra5upv38AG/HtZ6RmZbf/I9OFxfEND8+Hf8/QtLUZLOboPscLbCLrd3d6lg42nAd2+af
	 Sund7dGyyln15REq0W/5C8ggadIfVTF0aQ7bkkCL9N7W25ajrUm8D8g7PpdEw1SYajBhN
	 zsbGq7MKOKRPEZ2zMjWX45V179Smsfq5spIKJX1CPMCM5vk+mzF3G4/GwBwCTHxf+bFdu
	 tO/kV8YHtJOTr4h0b2OEMVhgjfiWAdcxQScYg5xBCNMHX7YdW7f/ukBcbKDT5AfGDoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594291;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
	b=X33zGYMOcVnrK6+Op0AHYvFaZ/8yS77VWQbEH9hRkT9kpqe7/qaxqnya3Qql39S56Ago
	 syYfsEivGfpwU7ZBKDFdzmZL0nYUXRbN0p1EZk4ul5bzvDjOy6qyGjQRgpWmfi2EW/V2V
	 zoNDfLyRWIOjU5WB0zxzKpxgpsalDd3dFK7To8gp8EHoHPqMJHDgJ8jAfKDnA3ajMYeGY
	 vN42BzuoWO4mO21zAXegNVlGtyGxKLJKsMK1YKj7VJozz70B7lc/uaSbQVK1DgX3JlduR
	 Bmyjt/6AqtK7lz7ui4yfgAea4PHCpDK2rE/Tgy+rcnorEa5BbuKu/PgUTxzyxanuecA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n5WGRpu9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KjEUnUAR;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86C42606A33F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 86C42606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n5WGRpu9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KjEUnUAR
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg3oX2620336
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=; b=n5WGRpu9870ul7vO
	cQuobGLzv/fhVTK1E+znz7K3BSSkDLyuNpAae2gIC16iv2qcCHC0uBtn9/yTQDK4
	8tkEXozmCsfT73KtivPq3MaG5GZNALAFkd5aZNEWGgQgrfJZdbzxTXU/Pza8QPIp
	xu3Pg/aicIO9AsMLX6m/gfwcsF7aoM7pCF+Q6HP/L5ifTGteL/jU52+88A4bK0Ii
	J+n5+tJ1EEpqNUwhG5nTTXnLuRowC0RJKr/tX7ycnI6pNcQFIezEdbFYdpSxcVso
	za5RLVIFQ5+x4aD8/lL15LzbPSq2Q3Qd6M18DtWJJouvvZ9S4M0C09FdRh2MO4ww
	3QPVNg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abges-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 11:44:49 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b960b7c547so1874229a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797594288; x=1798199088; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=KjEUnUARjAUADxvrcag11PJQi2tnfwzC4/MEaWDqefyfFQSxjep1mGEAyM22kHkmQV
         RRtyfpTjacJoryBHbUEZnWsNCqUO1TvO6mCT7zgZrjcDZEcRgnMVrdqRR7CMEJpM18ox
         HjZJi8iBAk4h3q47LbXRV0RHkDXata4N7E5Y4fjGZP+yAclrrMo729f3t8pz12ZuEUkH
         Tyr+G6drynQH0dW+neRySQKLPS7yNas3P0FkQho29+k1DgTChva6XDdh4UCq9pN+yZ/i
         SB1lEEmlERRg8eCZHNFi4binWrKlcuYaLRx4u7fDiA50t7VRhmMfLDoil57jP0jYz84N
         cdCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797594288; x=1798199088;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=Oj5U4eLyJZVoJh3cIGvvAZalTm2Bq+bJRU0Mw2SmrMiuxUT5EGXtWc2XpM0t3E9ahA
         B+sKmbEoAySB+vtqdB9D78lreFGpa1lBuinEJ1PYR8aRhTICszc/kpMgRe5qhhfEDL02
         X0VNSgiKbD8EKHcIumoFTODaCnPF1sQ2cfO5wnLVWJSZ9OUKs+F2g3uCO6gg5s4CK+ke
         /06/NiPjuFxX8yA2la99OOiJXbnjizJAafJ/At9h6+uw5S8DhDHryHaAN3+DiWAygP/V
         M44OHIrJl168MSrO8TSL6kkOXKfdPQUFNEsnejgrvko8iwpIlzQxrkBP6PbnGDW4gSwW
         VwWg==
X-Forwarded-Encrypted: i=1; AL+hErEoWgn76V5ZFgL4AyRdTClmMMrOKSN35U2VUOWYVAPOcdEcu7hHOM0Lp36xfrtgeq165i54XU5fv7HjoxU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGD78brCF+3Gv00Ci3+Al1BOj6OKzGzBv2tzNXM++p62Mq/+4uM
	Gmetqdx9fuJeTIFzzxwnZEcOtBm36ceo0TeCWvJ6Wvm9UE0kztHGynSkAuY2o3SvxcGQ8PyrFlo
	yTIPWunP5j6aUUu+ARG1WbczxIGPmJc32IRx9k7xEiM2AUyn9JpsN57xfOeZQ/h5/y40=
X-Gm-Gg: AZFdTZfl1R6ud0ZJWHFBwyiCmBFjYzlSFVSJ2+66wrxSldLF0Hz8blIlPCVRXYz3fhi
	Ob588llucz0kV7NvSbBnjvCNnEDKVzD/klvEK2SZUxWq+5q3ZjNRFMMP3k+HxmfYmVvAGMAdYC5
	BRc8ydU/b9hx1To1C8gy+Lt/hbRzPO8W6iFDvMrqmepr9sGSjPLGSsKr2RN+IPPrut0V1p+Uri7
	HBA38UaBZ0SnFIJMIX/gRXdn1yRehX7+Za7VzUIwr7Q6Ak2FYrlBdLP3Q5JiZHLKQwU21oqSAvh
	JlWkYChv7AsRIs93XTKUo78IE+vnRciS86OuelFRFvxlxMT95rI2L19x5jugSFpT9pFAqs/kUPY
	CB3cfWqTPLLquw7aSL7ax1qAOGURFQQnMbiMr54Dln/3s2VJMDsyDgqtkWMNkO8T0QSfN4DjGz1
	c4eImJEsZ7H7KdHA==
X-Received: by 2002:a17:90b:2681:b0:3b5:c68f:3325 with SMTP id 98e67ed59e1d1-3b9702ee624mr4074993a91.61.1797594288253;
        Fri, 18 Dec 2026 03:44:48 -0800 (PST)
X-Received: by 2002:a17:90b:2681:b0:3b5:c68f:3325 with SMTP id 98e67ed59e1d1-3b9702ee624mr4074956a91.61.1797594287382;
        Fri, 18 Dec 2026 03:44:47 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934b95ed7sm22102515a91.6.2026.12.18.03.44.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 03:44:47 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:14:06 +0530
Subject: [PATCH v9 7/7] mfd: qcom-pm8008: Tolerate missing interrupt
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
Message-Id: <20261218-pm8010_i2c_support-v9-7-d2559081e265@oss.qualcomm.com>
References: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
In-Reply-To: <20261218-pm8010_i2c_support-v9-0-d2559081e265@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797594247; l=4642;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=bzuras7slVysESv2t+Dvtqwt02xmmwE+qu9M3jJa0No=;
 b=Kombc1ceJkbFRWYaM+8JaJcIgRTrzfwebNoicRYat5EPAAE4+0WVldqMfVbnHTQ5VGlDfGVIy
 aZzLrMMABhcBiLVAqQBFDB6Tri6TQaSkxpqzcL4198/3NxTVDCADI4q
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b251cb1 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=lbcZtXRpr0qBkvjFNboA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX1K5Xh/Jo5oWn
 /J126sya7Fz3uGCHAPMz7gvTzKhs9Kr2tW8a300wQanNLj7FAguEG01EeLBDRSYpijtHVUK7n/j
 HSlPz/sd5kPam0w8tIhVxfvxJBvUdEc=
X-Proofpoint-GUID: Qf74K_96QCG--tjzqcE-t_ImNe5HFjNd
X-Proofpoint-ORIG-GUID: Qf74K_96QCG--tjzqcE-t_ImNe5HFjNd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NiBTYWx0ZWRfX4e61Lr5enxuO
 Ntbe3OGutGLHKZbzVD3VNgT3drE3TsEWTtAEu3K8EYGFyO7QogbNHRfOry9SYDl4Wc/Q8BYWHwH
 Tbw2MI8JvhMQAFVWlxJTI1iHJpoxq33oyzk7M7kaQE9KYXWvg2bv2gXr8v92brgivKspzOOTtlx
 /Ui1OyzkCL9J4bVQ7HjPlVLWVWR/b7IDzWg6sw4tvA9E7HyBLJkqvQJbBbNavTuBh3JCC/MRhWi
 oVsboIjBFaUEa6p/Yw6rkGjJpo2l2tnPNM1i2oUcuXBX+Rw//mw4URwb1jEPkS31GpWUOahKF95
 lYaKZkhkXmTzfxoh5EIIC8aRYcOahk7gLLD5k/Rx78gjsFqoAqCdt8V9DyWdej/xo2GkQ1scny7
 iVuv/MaeIZz1p7RJfpl97SaYbxDUF7F5m7yNmZee8V/CZlhOHsECFs6TbHQFf05r3EDO+GKWW/6
 5UuC5BzkrgnxlkHnxjA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180046

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

PM8010 is often wired up with the interrupt pin tied to ground. Only
register the IRQ infrastructure if we have a parent irq.

When there is no parent IRQ, also skip adding the qpnp-temp-alarm MFD
cell and its IRQ resource, since that cell depends on the IRQ domain
created by pm8008_irq_config().

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Tested-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com> # Glymur CRD
Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 drivers/mfd/qcom-pm8008.c | 82 ++++++++++++++++++++++++++++++++++-------------
 1 file changed, 60 insertions(+), 22 deletions(-)

diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
index e127b6fce849..968af642a934 100644
--- a/drivers/mfd/qcom-pm8008.c
+++ b/drivers/mfd/qcom-pm8008.c
@@ -208,6 +208,14 @@ static const struct mfd_cell pm8010_cells[] = {
 	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
 };
 
+static const struct mfd_cell pm8008_no_irq_cells[] = {
+	MFD_CELL_NAME("pm8008-regulator"),
+};
+
+static const struct mfd_cell pm8010_no_irq_cells[] = {
+	MFD_CELL_NAME("pm8010-regulator"),
+};
+
 static void devm_irq_domain_fwnode_release(void *data)
 {
 	struct fwnode_handle *fwnode = data;
@@ -215,20 +223,51 @@ static void devm_irq_domain_fwnode_release(void *data)
 	irq_domain_free_fwnode(fwnode);
 }
 
+static int pm8008_irq_config(struct device *dev, int irq, struct regmap *regmap,
+			     const struct regmap_irq_chip *irq_chip_desc,
+			     struct regmap_irq_chip_data **irq_data)
+{
+	struct fwnode_handle *fwnode;
+	char *name;
+	int ret;
+
+	name = devm_kasprintf(dev, GFP_KERNEL, "%pOF-internal", dev->of_node);
+	if (!name)
+		return -ENOMEM;
+
+	name = strreplace(name, '/', ':');
+
+	fwnode = irq_domain_alloc_named_fwnode(name);
+	if (!fwnode)
+		return -ENOMEM;
+
+	ret = devm_add_action_or_reset(dev, devm_irq_domain_fwnode_release, fwnode);
+	if (ret)
+		return ret;
+
+	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, irq,
+					      IRQF_SHARED, 0, irq_chip_desc,
+					      irq_data);
+	if (ret) {
+		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
 static int pm8008_probe(struct i2c_client *client)
 {
-	struct regmap_irq_chip_data *irq_data;
+	struct regmap_irq_chip_data *irq_data = NULL;
 	const struct regmap_irq_chip *irq_chip_desc;
 	struct device *dev = &client->dev;
 	const struct mfd_cell *mfd_cells;
 	struct regmap *regmap, *regmap2;
-	struct fwnode_handle *fwnode;
 	struct i2c_client *dummy;
 	struct gpio_desc *reset;
 	unsigned long pmic_type;
 	const void *match_data;
 	int num_mfd_cells;
-	char *name;
 	int ret;
 
 	match_data = of_device_get_match_data(dev);
@@ -255,6 +294,19 @@ static int pm8008_probe(struct i2c_client *client)
 		return -EINVAL;
 	}
 
+	if (!client->irq) {
+		switch (pmic_type) {
+		case TYPE_PM8008:
+			mfd_cells = pm8008_no_irq_cells;
+			num_mfd_cells = ARRAY_SIZE(pm8008_no_irq_cells);
+			break;
+		case TYPE_PM8010:
+			mfd_cells = pm8010_no_irq_cells;
+			num_mfd_cells = ARRAY_SIZE(pm8010_no_irq_cells);
+			break;
+		}
+	}
+
 	dummy = devm_i2c_new_dummy_device(dev, client->adapter, client->addr + 1);
 	if (IS_ERR(dummy)) {
 		ret = PTR_ERR(dummy);
@@ -285,25 +337,11 @@ static int pm8008_probe(struct i2c_client *client)
 	 */
 	usleep_range(1000, 2000);
 
-	name = devm_kasprintf(dev, GFP_KERNEL, "%pOF-internal", dev->of_node);
-	if (!name)
-		return -ENOMEM;
-
-	name = strreplace(name, '/', ':');
-
-	fwnode = irq_domain_alloc_named_fwnode(name);
-	if (!fwnode)
-		return -ENOMEM;
-
-	ret = devm_add_action_or_reset(dev, devm_irq_domain_fwnode_release, fwnode);
-	if (ret)
-		return ret;
-
-	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, client->irq,
-				IRQF_SHARED, 0, irq_chip_desc, &irq_data);
-	if (ret) {
-		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
-		return ret;
+	if (client->irq) {
+		ret = pm8008_irq_config(dev, client->irq, regmap, irq_chip_desc,
+					&irq_data);
+		if (ret)
+			return ret;
 	}
 
 	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, mfd_cells,

-- 
2.43.0

