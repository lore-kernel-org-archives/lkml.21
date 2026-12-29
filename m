Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548137;
	b=x8nEuzWUYRNbs85sHlhsJqYkKCzjniMHiBhwgleiu/31DmR111RyzGHDY0lcYA6gZOzJ
	 0HnGDBQjki/OVGcqUowdlujBI5m9IqOFqTQYSOFoPcBjhdEjKZCvMc7kzInNsKageCgGW
	 beHnRbOUZxNZbLSBkPrgs0rDkneDY/BZV3te/S2Yxl7oR6pIz+Tr+jQzR0N+/oIQcipAp
	 Uzpy5qkmbZgUcSxZNJYI3W1XQvTip9G79NrUzuVe9FdLWbchHqS76z7Hea4sYxUp+E94j
	 fWBTKUDU8bCKD//XLViiDLEOUwc5z2U3/o0Fl+VT2JYdmAIPvw2257v64Ez4ks8vraw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548137;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=;
	b=Y/5m6mlpTIMojZahRgGp4oQ1jDVowUXCCzpoYc7VACN/8mw4016FKqhoy5xk1XL+fIh3
	 UrEPZKj+ud2Wm5V795IpYWIcsby24fQeAVNDLq4h23YY2DfvagzKHTocfbVKCb0unEGSe
	 JlbpCejbNlI/hYrDpGs0FipD7ui/IufncbJHg43lxUEKZfpn1z4tbFuihDAGZMnPS3swy
	 sRgEHGO5eYhiQ3PJb4f30RJ35972x3g+XMqsG7TFhEn8XKxPrSDC79E7JYb59AD3FQSNv
	 o+MxQOP9LsYq/A0ZUAx4aNJAQsa4paBMwjrCDZ/4CXV6JbYaG1ey7TtFbFr/cGwz7bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovPmJYBe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hyq6VLNU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44EBA606A685
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44EBA606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ovPmJYBe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hyq6VLNU
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBko373052158
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:42:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=; b=ovPmJYBe4o6sz3++
	R/0x4UyPr4f6gMKiJr8A+O2IgN/+DnXY8V0EdQxnyuaj+sO7TvqscQK7LewGW9FH
	ay1rZ3FI7NziYSBwK177Zs5aiONpM2IjDkZgb0dRrf/wB1o5xCax56Xa6+nXLG0d
	Lw1GmSbnIZ5tnaHo1J+964Mzk6N721z7qocLMG9xh0sfT0J3rFAk7tH2cD7k9OuN
	J1nIIF+OuwNj/34CZXSCfNrFs+/V0eeXyCbg90n6FC3uZnJnxz+UByDHrCXONsUo
	EtqNyEuLLH05HkE5zod/rR9kwoup/xVsbmlnX5KmRJYLgOE6jH6HpaAveE6ivIUk
	HxskmA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juphn3y7d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:42:16 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bba327a527so8531445a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:42:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548135; x=1799152935; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=;
        b=Hyq6VLNU+haqbvp3e6jG4fsg+lMnY99Qh4/I8Wfg+SZuLbBFq+0UpgeH2S3CCVdeFY
         KfW3cwgivgR62i/w+0xkAz0lF5OT6iKys+NhFDIQWFCSwHxgzgrdOOQ1CAALygOxooqv
         CivFtl5TiM9M6T2INA4kQ6Ju3s5/qOLqYaN503chmAoy9wD/NVqC424kvJgcetIUgp7l
         k7fHAEun+y9xcH1TXSD3JF9q2mUf4eUKklQ3JkFKiW/IYVs3hYGaB2sxt+pElnWWUGDM
         avK6lLrxf1GNtdHzSx57pqmLqn/XjlZylwcrnWtSrN0vISuScCRcs/ALmpXaBPAFWIFS
         cBmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548135; x=1799152935;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WS4iHudFxFU7yZrWXO/DANzGzMqDqIYiF4SSklJgvYA=;
        b=ABCzSaLVeIrQ3k7nk81gniB+ApSy0fh7/zuCvUqp/sRRaElSmm+6bPUxKoPF0+ooN3
         4QnPBukmfUEd1akDyO2DhVyxz5iuAYQWjn9KDZWryMteaRmVzlT4DHaMZ7ne4WhOQhSV
         JwJ/vKyXHwZXa2eouhTh5iKVvuSx4ChCtmd1Qew4H3evP3ZyU1D3kxsaI6N+YrGBVhgx
         HCf9PRCviMzHSsAa4pQIuejs3X19uOVelLiFlvTpgdWMkQCDVf8KqP/MpgLH1MrWbBSr
         DSkDXJcDCeyeHuBiwzWXFDJzni6blpmFezN2XPuydGHPN3Qt6gdImGwhmaDtPe+O4Q8R
         V5ZA==
X-Forwarded-Encrypted: i=1; AL+hErGtl4IyNlbzcCmzKMCeCMAz8YhAAwbUn0C/xXOib+BOguVhbridoAl2EaFIe1npAx91x75NioZPiZ6zkxM=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8M/Eq7lYjHfIgtwLh5T2/NuqjljXLvjBJvjYYERZ4AhEO8HOQ
	y4twvVWpvqXmZ4nd5oK/eNRSOM/Lo+QVNAm7xw+vIRkO+aqD4HOf/kV1rA+FA7vaPiYlSsDMScy
	yQ0lf+uIAnsYYxb+K0eOBRZ1DVlPQ8UCh98rDIrYBKYij3eeFyLdh+1GbjlHbarO4ys8=
X-Gm-Gg: AZFdTZf9miNsNepJ4K8Eak1FDmKaoPy0URKR7nSlkfBzfu3vLIcxvwXiD1P4up4R4WX
	QdvVhMiKbOO0SUuCoMs8o/lKKUdYEhPTyz80AnZRiGXra8BW4Euj1XU2bo8oj4Uo4/pIDMgqNjN
	uQPFFJnKc2E4se992xVzf9YZ2lFBmW2EHyh9/alQ7Dn4a07Jngs+CuDg05Znn6TvQHsJQFNo+IE
	cEZHqSpmzls9x4PgHTJgkdEaJXbKILJKgmIv8mQoYQKaDtCr0KwUTK6UGmjGCfqTucyKcJ1N8gf
	pN1fhiLXX6dmIS8kJTftFSJdY8l7bqruvFb+2vWUeYMhmCcumhSvFxwnvGXiDd89QCuNwgNqSL/
	fVdegTUMzxn2B/H/arMwYL+PjykJaUDqL+be33ve3oQwGq8GSeRyYcjG/N+NKkQa6UZshWyo0GM
	fHeTrPQCnQk9WYfA==
X-Received: by 2002:a17:90a:e70d:b0:3b9:4926:7df2 with SMTP id 98e67ed59e1d1-3bbbb6b57ccmr21249041a91.31.1798548135131;
        Tue, 29 Dec 2026 04:42:15 -0800 (PST)
X-Received: by 2002:a17:90a:e70d:b0:3b9:4926:7df2 with SMTP id 98e67ed59e1d1-3bbbb6b57ccmr21249001a91.31.1798548134584;
        Tue, 29 Dec 2026 04:42:14 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.42.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:42:14 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:31 +0530
Subject: [PATCH v10 7/8] mfd: qcom-pm8008: Tolerate missing interrupt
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
Message-Id: <20261229-pm8010_i2c_support-v10-7-8aa52effc7c0@oss.qualcomm.com>
References: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
In-Reply-To: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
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
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Adine Vikash <hello@adinetech.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=4691;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=0NgYdDdhD1MEXzSohjfP03Oi4TQ/jM3cFEsjd3Jn7Gw=;
 b=0v4r5bsit0wHUmcHUwxZjI+kiKE5IDTdrGs3v4i4JV3hEoUVGpRA7cimNxpAjF0rnWfxwPzOC
 byhqEQNNiV5DjVf2Ogn77v4vGWrIxPs9jnfFYdnlPwN3oA2gmXg6Z1I
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-GUID: 6OJzV52vIWTXIiNwZdtm5l89fsFQLoFq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX3YXHZh8GhBXs
 5N/CK0J7+7HoVU0PldVnBmpRh+dnIGsjiLX0nV5DeoESkxhrmdxQ5AbUb1UNdk2WDAJjQmDIjqi
 iwr8g98fl/sNTiRzr+OG3SSdYdmUdz8=
X-Authority-Analysis: v=2.4 cv=OYMNnRTY c=1 sm=1 tr=0 ts=6b33aaa8 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=BGDOunw4AAAA:8 a=lbcZtXRpr0qBkvjFNboA:9
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22 a=Qvf6fRXNrUag_2cH1x3C:22
X-Proofpoint-ORIG-GUID: 6OJzV52vIWTXIiNwZdtm5l89fsFQLoFq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfX4ZV3mwGHkcEr
 mNYuLnC91Gea8UE60OkmUqyrUIWzE+iEuvfBQuSZsL4BcpNPFQPAwQs5oe6crF4GIIt2DSE9U/q
 V1KgzIoZPyzmowpeAs45DDm70PwkiFNO3iqzeU926N4zJCboTQP8Nj0Wrlo6/IeJ+OIL3By09qu
 9Hr7UtvNQxVnG8LQGwfq/uJqMDFNMKr+WUFjmy41jOJZiDE8d/G1+cmjmbgSqtiXJyIuUl2oW+H
 bQfo6iSCdtSSqhmEXrg8nFk2uFCkCudqaUZTbNgqBmKtfy42Si1Iu6rgAJICTMqcksBxwxsVx3S
 xcc7KyM6V8Zd0JDBp3k+Wd8ttqSKmHpmTznfHe5lbf3mXoRPiYaIS1tkeg9wxfs3JqABuyXLuL8
 zEvJs8lOhsF6IgJxtGOcoYQ7XhR40nlTXop6EUV3i1CC9z1TdwNDkdvd+wUb2tVkNjedg7tULMi
 tOqmVCC8dSWbj7jNDag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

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
Reviewed-by: Adine Vikash <hello@adinetech.com>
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

