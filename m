Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797345522;
	b=iHXM9tRKPkPW195aFHDvUjvx30x3vAJ6h/+jqF4H9G5zPSuj6wfns4RcqYJySIPs+COt
	 WGpeZkYuqza1Whs2YYL4ApTV3AGVrMd/bqIPBuCIFtX6eLJRkEybxW/njAIy6BoPZ6q6i
	 oCT0t4DezqyGiZDBOlE6XicmWtPLPi3juztczm1ZI2zA3ph2sIYQAGqGhLxXj6rrn832b
	 Zww5tEzo+WwQK37P8MjWcxG/sEAU/qWDGAjEvJfjKggqjTrUi8IAoAogJjICuTnWfDa0m
	 0NdiIr7YmK+gMIerz4podFzm2M/bxbtTUytQvXxiap48KIHpH7l9egE1RSmzd7dGIoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797345522;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
	b=fceUFzw4ikDvlL3abbGv+T6izBH81M3iLgGDangmnSJPgoOVTLKZK5NqCtcXTaZBo0T+
	 6YvM+m56ZumvYHRcZLQGLGm51atrFlo3zLwASgruGJB/aKmmwqZa4eRd9cVz4t1xtO61E
	 wdl2lhyW1PBk0UxLM6XVfgYyT2OKiiWzZm0svtAfn758qqhdHghjpXztFgoDO1tohyuAZ
	 quuUdUsRqJBVHqnz8YRHzl4Dn0WeBHM7LwTVXikkepI3HmA0b4OXUujoFrM/ERQk23rgz
	 biQoOCIpH6jVXl6DvI/9e+oUsHrsNvEZpgzYwAcu3c6VpZOJZyY5HvQ1d6sCTGytMUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NqpQW1sf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MqST6NLF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054B9606A690
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 054B9606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NqpQW1sf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MqST6NLF
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1Xsl065308
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=; b=NqpQW1sf7Y8btwGO
	7sWN5JQ9ch2yIhJ/TzTDOA/NZvGE+0PZxSP9k+8a42LAhWxQn54qJg+htIUj4kvo
	c+mZrH/F4D8GHZb1u3F/lbDtl9+rutCM/3DI4MAuPegIZ+6B+cF74luzL7RRjAkl
	VB98ENAiYpJ+1pxs6r3fuUOwi8a1PNTZ6q7/h8uCs3dspgR9Q7c6ULU79wDZtTca
	Zn/0kGDMmkeJgwp+EDQ/wF1ZfbMcfBhS/CjpfHAsk15HerAIxTIKgTePbPHgGt4v
	ntN1LwwSB2G6kR/oegPJi9UWaHDR05j7AmVJvSr6ox6uc6LRrV/wDmfMPkhjP763
	28N3xQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd52s9s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:38:40 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58410c467so1082641a91.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 06:38:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797345520; x=1797950320; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=MqST6NLF+84LRZSDQoVr4fHQsgs66CNJvR6N2rIXxss3BV1kGGIkJkTFw+pyOQGjSy
         EL1EEM6GRiZan2HpME9gNrlSNbyOuExKeKpiuPRwHB9bVi9lodMNogV+ovXpd8gzy9n7
         2rnbSf58jIu/IoRLld6q6+63sdWoP8s1zDq+LRMshYJl5RcWhUbSz0bgvHpJI5s38l8H
         hpEm7IeA6+Vvbkzu5ueycwT79R1lGSSEzvrSGOwkZCeQGckqxQjYV1nE0UIT14BvXEgi
         hW5Sa1XYKo6aXMOm5fNlBwrhAtQWu5Hv2d8Zw6uKmMKFoTAf72JWccK6qRiaN+EClGM5
         evAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797345520; x=1797950320;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=NjsRrGlxjxWFtqIhxfUtlZSgT3F1NShrouT0jwNnrQn3miSwpur7khP/oTVS3adptO
         AE2GrntmlNwFsq9E4Vga09HbTZnANwjpNKqqFvVkE5fQxtz2V5HT8V/G01r9RdSqhOIu
         AGTVkB5lwKBOiytdRiUM1On9vYHaslrf22UTsTOC7MSwFIuXreJAYjKGdrXhJtwpR0bZ
         REqkUwIFflADG+3hBrLwHFlYJsgIwcajO7CMTiay1qt1AQDf/UX8XCryfE91GlVw9AUR
         PtNT5pwY1JSNZKfYa5klHIlQSVGT91dJcxfcb0p4/AUyQqz3G5T3tbkuYyrUrOjtQQAX
         23rw==
X-Forwarded-Encrypted: i=1; AL+hErFqX9oPHZydCtGL4zpL1bDi1wk58sRNl37YFzSe91mv2BQyHbjUeQfzSWgNui1RnuOskjRpcg9asI1YQ4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMDdgTDcKHCNrSn/KaDddILI+bgAVYDNlS3C6qs4cPVS/EfI69
	o4bU9jCUSqFYRFYoEpHoCtrDUdIoQlDri2OZofBRssR2jl+xL0l9/ZYBC39Do0thMGFETBw/x3t
	j6IoLi5i2jmA/lpk3jJkY/1JkD2XxSj/TN3wMenc0I7WiCqpANqA6R2dCPUhc+PpDrHA=
X-Gm-Gg: AZFdTZctPuW7PCN9Zsi4yy5kOklAQKVa8gJ303KsQsCZZyzaNemOA/LsV7P/Muz+KXO
	KMW8mjpZzx0Eha4SMSUbrHEkZKWNegSSfBTf+APNLRUdfr9iuFjybacnGtixZe4ICSWcFeZOxGI
	GKCdEKLU99t10YXMbF28FEv7+evrWkuIG28XPFDzKYoNeWfWCT+SB8KMxUf0vsZ7eLz2CaC/Hoc
	Tm//UvWWU4AFowI/QS4bMOtmjfGQgWUy1dvN7+i9OS0bdTz6ga9ELzToroc+0NhuSfb5/N6zeLU
	8XAMGsFVNxWLm7viu0zG+AjMP+oiVgvVcb+wqyJ6j2idsq+QQVZPFvBx7ZGDUqAar9ekb/phaQR
	nwSBO1ibZdz0x+5czHo6kDMj+WGjXrrE6iWXXYD8IONT5NXrNnio/VtNCmxPWIJc3YBhSbEAB+i
	tZ7iEfbrdi9cKCxw==
X-Received: by 2002:a17:90a:ec8f:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3b8ea002fb7mr7670209a91.30.1797345519739;
        Tue, 15 Dec 2026 06:38:39 -0800 (PST)
X-Received: by 2002:a17:90a:ec8f:b0:3ad:ce34:f63c with SMTP id 98e67ed59e1d1-3b8ea002fb7mr7670177a91.30.1797345519236;
        Tue, 15 Dec 2026 06:38:39 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8b90bc98bsm15292878a91.0.2026.12.15.06.38.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:38:38 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:07:55 +0530
Subject: [PATCH v8 7/7] mfd: qcom-pm8008: Tolerate missing interrupt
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
Message-Id: <20261215-pm8010_i2c_support-v8-7-bcc15d4e5c75@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v8-0-bcc15d4e5c75@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797345478; l=4642;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=bzuras7slVysESv2t+Dvtqwt02xmmwE+qu9M3jJa0No=;
 b=CroDZ4na4hUxO3BtX2z6N3u1j3vnEwLx+rmGpS9QAAD1SEiMnlSm/am1vb3hW/tHCRWV0CxFM
 YSR8/WJCLGuAiE/swwQP6wXKJw+NezFJRoSrwKG5JJyUext2U5oCbH4
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b2150f0 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=lbcZtXRpr0qBkvjFNboA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfX9RmFW26cMm+I
 FnUKZbuGuT0NGYR+BX6S/bEY6+/AGremKchTEM1F2ytA1J/8uXA2+kBlyJH33AusKYLjjDCM2/d
 4dG6BmFMJZ43e4asxtd26plgQrDRmMPcSqa8CLGVKnUGKeoB/NHmQM2ZitrpIimzQrnfqCmnMqJ
 qO78lKSQlNZ6wlxK+2074YCnd9mKXJZRE2KQ+vl/U+d3NC+RORkaavE485SIV2Y0GgWj1v5ysaZ
 lL7QCWwaENGZegUOuy0PAzpd5Hy4EC1KHFh23WHOSUjvtjoFrX7FWwJ4ok4lVBch5nKEbHhH7B9
 ucHaXlDg0WIogZU6uJtYGf3ZYNLJWc2LMwm/V2kZyqh+R/jnryzj1vpgKf4nyGt6ibCC96E63O7
 O4QSUAqn97QrzpFZsOIH2wydj7H0WLZApEPippzYvTsFp6ODvo4WaE08syz3spV3M++Xyg3KB9b
 GPT5obk92O/aQ+QfhIg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OCBTYWx0ZWRfXwgH7TALmoMxO
 4ztByY1naXPeK7C9tHK3Y8EYavLm2U/MmeIUk5583tBJqRCFBscfrIiRxdP+85JsSivvdpgEd0I
 TnE9gFnw7faODJsDrLvdxK7HKO2B15Q=
X-Proofpoint-ORIG-GUID: VLzoQ7lOap1kO8rAnrELDLeHDTEyerB2
X-Proofpoint-GUID: VLzoQ7lOap1kO8rAnrELDLeHDTEyerB2
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150058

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

