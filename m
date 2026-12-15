Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343186;
	b=KFEgrXRBwG2CXvvCe5olMJItJpX0U/cmSTI3ECm9+JztFOh5WJVDdc8Edb8jXMEhPJQF
	 /RjrJiOdnohzh9O2xFPgpFOe4OXtyclCU9Hh9FW/+bi6yL6A2xexBgkf2P6iCaXCnrDtg
	 tM6R/C3uAXU4C9EjFfBT3lHEHGUHXP4HFlBqsm6xgfNxuzPzNO8OOVmSUCJKUMiOOfsKT
	 b6Z8SYSoQRz4LcOJleaqWs8WszPQtuQPzUJ/EdEQkzIWCoY/dAvoQmVdJbRJP5JFXllo9
	 Gq6e2u/8/5MyvfLYhepKxFqJfKSGmzgwLlN2NVB/1xCBGoz+ugXzlCWwFYtGwGcXrlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343186;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
	b=dJ1S1xiT76YpPKyqIvIato51G8vfTNENqdgw3WOoaCx+2PPqvIcyeptrGm6Gul/9gy54
	 wzNuidmXjNY7Gm1UhPmhyHJ3d5SzL8OmtjTJcCS1s3vkUw5Kv+BP1hF6Y/kIehy79Il0m
	 I0YOAoZ/GdwbI2VkMkpZgNlYRkGaGxDxSiPMPAg0IPmnO96Bft344EZp1DwZ9c7oE0/MR
	 cLN1Gko6GMtSodMJ6prOHOymM+TFMwViSXtGIBnO8m/YmeBCuot+op3+U/iMir1l1pstR
	 4b5l9uhv/AXp9tapyPKH0aAmLRJJF58K09JPmvk+SWTAhCa/7+d2Vug1HG5g7CvxXfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="HctU4X/q";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cu5Gj5dD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4446606A32D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4446606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HctU4X/q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cu5Gj5dD
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD18m71238284
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=; b=HctU4X/qHQox4zgJ
	0fk8+1xtlpFM62wSbbaVm0l9k32a0vNT1tXEGZEFzlGK2GoXpy3Y9yjRQKdPgK5p
	hznsh6oKBps2USDUSKsx/Qnh1KaYbGOMqA9mzzyAepNm0FDTCsvWq1MSrFUGXjgW
	7KcZ0TUG227xvNQ18OexzJFgPxeXBXxh6+J+YkvHaZqf+3K0fzbxBNcFF2DoxnSp
	azzPX5+abY4RKUMd2Il6zEF5CCT2TF4aFVOceuD0qG3luPZYO7Qj0Rh2htYyex+W
	KZjrEtNu2wNgCCrkX1YlqEhYcX+2hzcTAdOdxWkQVdf77PM+QfXnEt5dA0sFBCzu
	H5fTSg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mj81w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:59:44 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b4139b7abcso746933a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343184; x=1797947984; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=cu5Gj5dDSYnxpH1BnnVJJOYpSd3E/SJhmCYFgBc0CxzIPjeDpRslC4MYIoIdOUx+Gx
         ddc+gkFF1SfCuCOPQZX/rJrwOVx/barRsVTvjt3w/87eTjVsgW8SGQsWlLOIrzkqUeja
         zgOFaJANv5xmQRXUSvAFpaqN/NhD7P09x3epkG47g2wmpfj0hZTJAtm5xiDrmNZUeuvP
         J90eV6J8skvoYwdkY9xn3Xr1LZE5u3JY0FQbaY1oJVZ6DbM2CvIhmsG4EhtLrmxdWoLq
         8uLJ/iHP8b9vUJGHXUMaSRWVzcrvGHzMq71iV66udhy1TJ0SI/MS5AdTgxnKcvn8c43+
         GrIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343184; x=1797947984;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=v4fAVj9TNMrtAXvh8FFrE+4RiwUF4NbbNBhdtms3lDL0EOA0cQwmIurlVdQknhyKLv
         GZZKi6tx0/dRsUKLv7vAJrZTbjaL86GwPFId0bEE08f5wLbw0IDOyF8p+C+MnMYZ5+2J
         iUYhGgK8DmqqykICzVC5LclCy4kTDVZUHK/Bnz78K5v8nFdgS/SXK6UdAKcrPCnboC83
         /Z3OtKq2Tj7KXHKBt4aRJ3ar4TY7yopfMDDdDxYj3GQj/DJgXn9f/MZUE6IN2j3jkbNv
         KiIJWr3F0olgwpD+dRTbf8SSKnpbH7oSLf7KvEpLWNhokkl+fFfyjOwQpUM0lFZziq3P
         lloQ==
X-Forwarded-Encrypted: i=1; AL+hErGtpjK5QxZJv2ZdT9X73yVa+39HlT7yk5P3SMinAOfL+e0iduVwSY7f0izvsyE21yjTGUGkPmeSFN+yczw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEJxH3aBpadro0Ik9efgBrEE2nYRBxXyK1y2kq2906fteiT5Gh1
	WO6Fvyc1llOIF5eWsaluZ7gaOpg0Xn+1GQqaNcIiiRG5C8B3OhFb9QmGFdVVQ40Vvti9YCSjJgw
	E7TOjT5qEFc5tSm146NheC84tY97HBsrFO+oEGAVAp+egGdJn/8YqD2HT2UxnN/KwAW8=
X-Gm-Gg: AZFdTZfNEZuYRndMxCa0xCRYkqmFo9E/4A9z+2Y5va94syi98G8JbLCuMDPXebZhMv+
	tV2eQYY1IBHXn0Ooe8wmurMvu1sVSu/tcUpGCfgs8p1n4Udb7rZVR9ZrINoyZuGIEcT/R9Vr4wq
	XwkiJTTv5N0d3Ojl/DjiArmW9KeLJHEfPWztQwMzRxMrJYiSz61rarNB/MLTaYpG0PO4rS9U7Bx
	TcY4k67BelIFSW9/qITdWgUqJqruRi1YmoRFiuqgpN4FUsqfM5iFW6k2Lkw+m8X48eMPwbIEBbS
	kQ3NCSnDfz18f4pnCtUVkDYfvEL3VfmAbIzn7NzOWG+S9WO+Akn+Ydfj5nUjmLJIXFcUDeHtH3u
	DsYNXI66DFDL3Os6A6ph1zx6zwiD8NOvKdBdFhMnx/J9RO7yWUQegq7g9yeg3FXeEttdwvFUtRS
	zs5MyAGTA1qICl
X-Received: by 2002:a17:90b:4794:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b93141a189mr1548007a91.64.1797343183917;
        Tue, 15 Dec 2026 05:59:43 -0800 (PST)
X-Received: by 2002:a17:90b:4794:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b93141a189mr1547988a91.64.1797343183373;
        Tue, 15 Dec 2026 05:59:43 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:43 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:48 +0530
Subject: [PATCH v7 7/7] mfd: qcom-pm8008: Tolerate missing interrupt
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
Message-Id: <20261215-pm8010_i2c_support-v7-7-928aeadb71e7@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=4642;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=bzuras7slVysESv2t+Dvtqwt02xmmwE+qu9M3jJa0No=;
 b=FkCsTbDU8T6YGdONn1oLNck+tCVIw7IAU5y0VFelsf/CsFhxCqhikwfCCiPbeW5aEga9QfP2W
 xs8CmIOJatZATmBAsdD/qHoRw4cw76yxtF5NQkI7vGsjOxKsDx3heWJ
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-GUID: mEKKpaYvlgruIbVh3BNOy0eTPBOz5SrV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX8Oh8g18uAU1v
 wInHAGGKN1+BFCGT+NhEmXaTcBqLNF7aTBucUZR5rA1g14LmCUmU+Ptc4JeMgbEWk9M7xmydy+1
 fOgIcyrDnnd6nqIi/cawd3+xj9fJIT3N3UbcL5+v/bcAbltIE+Evl9p67LlGZK9b9AMWDCVTNaJ
 ktJcEj00BAogezpUBdwzOPEK6vdBIAQ9aQqfQM4SFDPFC8FABgEvRyDhfTlWkq1v7lOfpkFib8m
 l1H5+w/jAAbz5mySSzhBuCnL6ceYYUGfQ0OxwS4K1Js5YMLHpag5WXPtkiEsS2psxvHzhykeqIq
 kvpIaTgtWRqlQ5VJnW6Ruwm3kModjGMx6ajjzcygV37EqQkjKfKj2MprGhCnfsITca05eqcmX65
 OA2Xl7WUh0/0krqJ3GpvJnnqNZ4InQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX6q37ofQyipLP
 YDfHyvySHMK+l5JCCXBRXCge3srEeXg+IERymJXjPw7Yid/znR7cNDHUOsa6PFPhLmUN7Q6lPTg
 vAGTIrcF/7ktAZ18cxXJrjVqqoZPyv4=
X-Proofpoint-ORIG-GUID: mEKKpaYvlgruIbVh3BNOy0eTPBOz5SrV
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2147d0 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=lbcZtXRpr0qBkvjFNboA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 adultscore=0 suspectscore=0 spamscore=0
 lowpriorityscore=0 phishscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150055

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

