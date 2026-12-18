Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588680;
	b=YLvzRw96eayhd8N5y086Rfr69y5Y2YovC60rC001cebNLbTgBU++8qhN2QxDf4UBKqYP
	 Zb9baJsXjOpahomGh3CQcnpE4QqbvqsD9CRMRcP1qSn5uTjlt+b58q3THqgbsDADlW/se
	 NY4EkZ5k+yhJ8BubfurZtFLoX/a6MPdvNom+Z+RaZY9bqxUF0vwY5sLZCIdCareUtsLVU
	 CCE6taBynml+3kv/aendOwsnoiJ8WerP+FdHf1GeVAEr3+PGUw9ZpMlNAlObf5i7HBNXp
	 u8Bs84b/bgWWEmp6/HwEyH6mbdXVF/lb56fK/6mk3MINWkaCaYrllxEk1AaP0+6mqkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588680;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZjpevwZe+yMl938qMDsvaQKNKkWedz+lpc82WidB4Cw=;
	b=zz6lelJ2NlzduuiamBJpyM09a7aFgsydsjjAvds403HahOBoYxwPUdZxb3AKiwF2bkRw
	 +r77yZLP5t0VQmctk+gW/aZbcbouJfkJAQU8TncYgIaa3SSdUWcM4DF4ljhus4YHuEBM7
	 qijjvV+Pbskq5B9Sospn5a/iley+gkNeXLfJHwhidPu8n4lLQTHnJK2ah80sJO0mQeKR1
	 iynfBbzFxE9bMWPCaYFE2Lx7NAXd+DXXqQy2bCI93DZMvv3pI46kImazyvhbGDdA4jcCQ
	 1Pa5ivorR0mpSmlGibrjXjrPvb2XdjxFrSFpqjG7jp3vfVNes5Q/igGNVZgSuniNfDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="SXVE0c/o";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eZaeNbae;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 410B6606A6AE
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 410B6606A6AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SXVE0c/o;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eZaeNbae
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QKLu2017169
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZjpevwZe+yMl938qMDsvaQKNKkWedz+lpc82WidB4Cw=; b=SXVE0c/owrYLmpP4
	Z//5oh2GoqMeZnMZPzPJCH/iZR4rY/64u+HCysef2oJwlT3+vxHxHTK+PrAbsqeV
	gjj1eMsZmbsHzFtaXgS4vLOifa7/hRXR6kpfZPVqqWVXwX6Er8yfKMyNvcpdXTYc
	g7vq17ADuQS1wZ4rWVEI3Kdi0j21fAO4q9TIhjdn0f0ZS2CskZgKPDHHjHjeSKKe
	tri2aevFJpgwBHkFUCyJhxvjnEjulwnBB2mS0LjXiLdW1hf7pufnSTONNqFd7UBN
	IHmeDA3SDuoEjt024ekwu06w2/2Bc7vPEt+HRxW8aXFYwjW+M1ILCKWTWohSnlb8
	nePsXw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab4mw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:16 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f3969a2a7so308492985a.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588675; x=1798193475; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZjpevwZe+yMl938qMDsvaQKNKkWedz+lpc82WidB4Cw=;
        b=eZaeNbaeHjJwIGejMD2siWvVfIkBy7IhTzs9yQ6Fzu/mJ62Cortwk8/RVnwap6nfDV
         C/yoJlWieBOT6FqJ/clyI1PytVdeEjn87sdhNNWSaxmmrlw6pmgPwJcMSTbuVEawHnrg
         Gpg8J6yzeU3eFFFMGQV51P2BjrM61V1ytIWEZBuVzwmmUE39aXfD2JEJdDn6J4xKOJ+4
         nifKU0Me2Hlv5uVUWfymBNRvnb2+SP1LUK9Ageg5wTuOzOiruFsjGktUCVGxtmP9w36N
         Q5YoBuxWatzb4v4fmRSiReXHcxzNYHolbaYoKwyoz2oFW0RknERiEYp1PMnh69XqWQ4T
         GHSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588675; x=1798193475;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZjpevwZe+yMl938qMDsvaQKNKkWedz+lpc82WidB4Cw=;
        b=Ok31i49sWskyVL6qxPM0IUrwDvltK4IFpMJL55Xvpg9OlSRq3Zq+ymTMfmWX28I+nA
         wFoYSZzBGECjyx2aa3TnVGEWn/je0avrHLxSnOjgBXOjh34rpFDWLsEct364d+7+Acnv
         oil61o4sep7K/cfVvH0Yxsu/lkHN8W7kv4g7+Pk9Cq2rl7yczwcAOrRqdW8NxBorfxYc
         LGqeJ27se1MDoV60P6GxzrlDvyIUjU5HwAxekEZkDeY6YAMbLf1YBoyyJ9yuq/neeKvA
         AkrxUQnq6cGXYrbOJRA7SS+gBCRaKYloZ1fIoFYG7vifPC2ImNBBu2D64K5wi4UtjvTK
         66qA==
X-Forwarded-Encrypted: i=1; AL+hErGznkTWOP4Knk/bjNCGLYL6jr/OIbv5AWcQK/k701dVsMLi1fHFYJDQmWXCcckNZe1JeE2cYjplBr9otgw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHqOfI0ic6uqfAxWTTXju3pUwt4nXzVUBE9ZRZ16fKPHhNv1mBk
	f6++5wic2b1BY0Z1TlhuB9gg217arWyHRwz703k+cLqJ6HGYdmy9J/OCbtBz2uX42QG/ZB2/k0L
	fpAAiUcjUNAK+0pDmqG8095S8pNsOvhdvHuxDb22O3D+yWHairpdn6vxNnIQiOh0H9MQ=
X-Gm-Gg: AZFdTZd2YyMgQbojblnVLdlI2jOwCLtzV9oKP0B+wG4W3s+tylqoQIZ96wGnYOwOiDu
	oKKSYsgAfaWB6MOlXIIo8iGlKBYZUFrJbCsm5H/u0RgwyFdpkoUxQqtHk6Cs3KY7HXMVEUrPcGD
	AKsXjJlOGuPZLukIw0mbQa09g0qGGxIxlKyCD/Fw84xFkmScQuzsEctjYMbwcrZi1h+NtLSNqIy
	jdq/52QCns98Suv+GzEttkh4zYXTGqaq2WQct5T3ecvmyQojMFvGJJQcf33JEzkx/Cs1YCoPaL5
	MnYhKjA09zdyQPAW6QY8pPgIR0DBKK4wzQa7/BnnLU4zM2oB0GVdw7YPOXyIhmEQ+rivBRcr8hR
	UQix8eaRI6FW/lL2ak0QIvk6AEB5CA/IrvHiBdFhrxYI1Xerp6I5n8p0BvQgWqkwPaO49hdGKWy
	Cqg38a3CrzZBKIC3sz/MrKJm6m1b24aFVeC3f7jC0Vd4SEguQCwep2jHKGnXyi3pOp50UTWVaDY
	Ebf++5TxVW7Qm+qn8EfQM4s/hzK0ykbpPtyN4E=
X-Received: by 2002:a05:620a:a181:10b0:949:6193:acc5 with SMTP id af79cd13be357-94f13945b43mr665328685a.74.1797588675231;
        Fri, 18 Dec 2026 02:11:15 -0800 (PST)
X-Received: by 2002:a05:620a:a181:10b0:949:6193:acc5 with SMTP id af79cd13be357-94f13945b43mr665325385a.74.1797588674645;
        Fri, 18 Dec 2026 02:11:14 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:13 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:09 +0100
Subject: [PATCH v10 6/9] i2c: qcom-cci: Detect capabilities from
 CCI_HW_VERSION at runtime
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
Message-Id: <20261218-cci-imp-v10-6-a84394fc76ee@oss.qualcomm.com>
References: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
In-Reply-To: <20261218-cci-imp-v10-0-a84394fc76ee@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wolfram Sang <wsa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Todor Tomov <todor.too@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Guangshuo Li <lgs201920130244@gmail.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b2506c4 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=lNH6V7c_2qqbs7OJHXcA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX3Artw19vADbN
 HJGEaqZTJQZy9gtzy2H25VF7Yl/8zW2Uiir0xheLTFhU0Jns4HwIP/M/EJhr508dJQo9O6yqUfe
 f0OxQbkbH212+c7Jnwy84MkQjxtBq24=
X-Proofpoint-GUID: iew3AXA4B1vRmyrfgck9HeZt5aubDjnl
X-Proofpoint-ORIG-GUID: iew3AXA4B1vRmyrfgck9HeZt5aubDjnl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX3ugS4Ds/nxib
 COfgslbFnxv/zdwEFMGpk0Xy75rXvppS5E/PA0wtRRZf9qNRla8YFTNfn2nwmsvdHx8vHyqNUI9
 XRC5rMJxghwuPJo9VWfFbhtbGVc00d/02gm5wVxdLZ4eWdly7uCGMfmfSk54lWs7Xn3LiOI6i2Y
 4/giZ4qzPUUWOR56Z3cOrVaqPCuLFM+4ZWmh5513fFgI/GOj8fQgu+uOI9HEyQJfTaE0es9AWS9
 UpPNMFhYi2pWVgdBoNxbUPCmFVyiUboJdHkDe9TQyQ+a3Mih4FvApU+QVzkbGARmbrFLG2trcGG
 e/lZbJpNIl1qlJt8sEsxdMoazN8Gg7U+sfKlvYhnwQREsTyzLJrEil5ZAhJqjZmyn6BYZ0j49K0
 y+AS+C7c4Ka+Y6JzZEaLt2CNvLLhWLW5STjzyNUajSdOnGa2y/bFAmUIXFpGmlz3Cp3sVFClZUs
 vPuY+DCNT1k4y42SD/w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

In theory, every SoC integrating a CCI revision that differs from
an existing one should introduce a dedicated compatible string.
In practice, most CCI instances still fall back to the msm8996
compat (v1.4.0), one of the oldest supported versions. In order
to take advantage of capabilities introduced in later versions,
such as larger queues (v1.6.0) or threshold IRQ support (v1.7.0),
we need to properly distinguish the different variants.

Replace the static per-compatible cci_data definitions with a
version-sorted capability table keyed by (hw_major, hw_minor).
During probe, read CCI hardware revision register and select
the newest capability entry whose version is less than or equal
to the detected hardware revision. This allows revisions to
automatically inherit the closest supported capability set
without requiring additional compatible strings.

Several compatibles that currently fall back to the msm8996
configuration (e.g. sdm845, sm8250 and sm8450) will now resolve
to the corresponding capability tier, gaining access to their
larger queue sizes instead of the conservative msm8996 defaults.

- v1.2.x CCI increase I2C write payload + burst write support
- v1.6.x CCI has increased queue sizes (64,16) -> (128,32)
- v1.7.x CCI introduces threshold IRQs (leveraged later)
- v1.10.x CCI increase queue 0 size (128) -> (1024)

The number of masters is not a property of the CCI revision, so it
no longer belongs to the capability table: derive it from the master
nodes described in the device tree instead. Picking the core clock
rate now depends on that count and on the capability set, so it is
programmed once the hardware version has been read.

Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 165 ++++++++++++++++++++++++--------------
 1 file changed, 107 insertions(+), 58 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 95143175fe56eb6f6ad464ae88af06736ab80912..5d35c2edff2ab58bbe8d76809c04b3b0442d1ad0 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -2,6 +2,7 @@
 // Copyright (c) 2012-2016, The Linux Foundation. All rights reserved.
 // Copyright (c) 2017-2022 Linaro Limited.
 
+#include <linux/bitfield.h>
 #include <linux/clk.h>
 #include <linux/completion.h>
 #include <linux/i2c.h>
@@ -14,6 +15,10 @@
 #include <linux/pm_opp.h>
 
 #define CCI_HW_VERSION				0x0
+#define CCI_HW_VERSION_MAJOR_MASK		GENMASK(31, 28)
+#define CCI_HW_VERSION_MINOR_MASK		GENMASK(27, 16)
+#define CCI_HW_VERSION_STEP_MASK		GENMASK(15, 0)
+#define QCOM_CCI_VERSION(major, minor)		.hw_major = (major), .hw_minor = (minor)
 #define CCI_RESET_CMD				0x004
 #define CCI_RESET_CMD_MASK			0x0f73f3f7
 #define CCI_RESET_CMD_M0_MASK			0x000003f1
@@ -133,7 +138,8 @@ struct cci_master {
 };
 
 struct cci_data {
-	unsigned int num_masters;
+	u16 hw_major;
+	u16 hw_minor;
 	struct i2c_adapter_quirks quirks;
 	u16 queue_size[NUM_QUEUES];
 	/* Highest I2C mode supported by this variant. */
@@ -144,6 +150,7 @@ struct cci {
 	struct device *dev;
 	void __iomem *base;
 	unsigned int irq;
+	unsigned int num_masters;
 	const struct cci_data *data;
 	struct clk_bulk_data *clocks;
 	int nclocks;
@@ -245,7 +252,7 @@ static int cci_halt(struct cci *cci, u8 master_num)
 	struct cci_master *master;
 	u32 val;
 
-	if (master_num >= cci->data->num_masters) {
+	if (master_num >= cci->num_masters) {
 		dev_err(cci->dev, "Unsupported master idx (%u)\n", master_num);
 		return -EINVAL;
 	}
@@ -366,7 +373,7 @@ static int cci_init(struct cci *cci)
 
 	writel(val, cci->base + CCI_IRQ_MASK_0);
 
-	for (i = 0; i < cci->data->num_masters; i++) {
+	for (i = 0; i < cci->num_masters; i++) {
 		int mode = cci->master[i].mode;
 		const struct hw_params *hw;
 
@@ -616,7 +623,7 @@ static int cci_get_required_rate(struct cci *cci, unsigned long *rate)
 		if (clk_round_rate(cci->cci_clk, cci_clk_rates[ri]) != cci_clk_rates[ri])
 			continue;
 
-		for (int i = 0; i < cci->data->num_masters; i++) {
+		for (int i = 0; i < cci->num_masters; i++) {
 			int mode = cci->master[i].mode;
 
 			if (!cci->master[i].cci)
@@ -696,6 +703,81 @@ static void cci_put_of_node(void *data)
 	of_node_put(data);
 }
 
+/* Hardware capabilities, ascending by version major,minor */
+static const struct cci_data cci_hw_catalog[] = {
+	{
+		QCOM_CCI_VERSION(1, 0),
+		.max_mode = I2C_MODE_FAST,
+		.queue_size = { 64, 16 },
+		.quirks = {
+			.max_write_len = 10,
+			.max_read_len = 12,
+		},
+	},
+	{
+		QCOM_CCI_VERSION(1, 2),
+		.max_mode = I2C_MODE_FAST_PLUS,
+		.queue_size = { 64, 16 },
+		.quirks = {
+			.max_write_len = 11,
+			.max_read_len = 12,
+		},
+	},
+	{
+		QCOM_CCI_VERSION(1, 6),
+		.max_mode = I2C_MODE_FAST_PLUS,
+		.queue_size = { 128, 32 },
+		.quirks = {
+			.max_write_len = 11,
+			.max_read_len = 12,
+		},
+	},
+	{
+		QCOM_CCI_VERSION(1, 7),
+		.max_mode = I2C_MODE_FAST_PLUS,
+		.queue_size = { 128, 32 },
+		.quirks = {
+			.max_write_len = 11,
+			.max_read_len = 12,
+		},
+	},
+	{
+		QCOM_CCI_VERSION(1, 10),
+		.max_mode = I2C_MODE_FAST_PLUS,
+		.queue_size = { 1024, 32 },
+		.quirks = {
+			.max_write_len = 11,
+			.max_read_len = 12,
+		},
+	},
+};
+
+static void cci_detect_hw_caps(struct cci *cci, u32 hw_version)
+{
+	u8 major = FIELD_GET(CCI_HW_VERSION_MAJOR_MASK, hw_version);
+	u16 minor = FIELD_GET(CCI_HW_VERSION_MINOR_MASK, hw_version);
+	u16 step = FIELD_GET(CCI_HW_VERSION_STEP_MASK, hw_version);
+	const struct cci_data *data = &cci_hw_catalog[0];
+	int i;
+
+	for (i = 0; i < ARRAY_SIZE(cci_hw_catalog); i++) {
+		if (cci_hw_catalog[i].hw_major > major ||
+		    (cci_hw_catalog[i].hw_major == major && cci_hw_catalog[i].hw_minor > minor))
+			break;
+		data = &cci_hw_catalog[i];
+	}
+
+	dev_dbg(cci->dev, "CCI HW version %u.%u.%u, using caps tier %u.%u\n",
+		major, minor, step, data->hw_major, data->hw_minor);
+
+	cci->data = data;
+
+	for (i = 0; i < cci->num_masters; i++) {
+		if (cci->master[i].cci)
+			cci->master[i].adap.quirks = &cci->data->quirks;
+	}
+}
+
 static int cci_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -710,9 +792,6 @@ static int cci_probe(struct platform_device *pdev)
 
 	cci->dev = dev;
 	platform_set_drvdata(pdev, cci);
-	cci->data = device_get_match_data(dev);
-	if (!cci->data)
-		return -ENOENT;
 
 	for_each_available_child_of_node_scoped(dev->of_node, child) {
 		struct cci_master *master;
@@ -724,14 +803,16 @@ static int cci_probe(struct platform_device *pdev)
 			continue;
 		}
 
-		if (idx >= cci->data->num_masters) {
+		if (idx >= NUM_MASTERS) {
 			dev_err(dev, "%pOF invalid 'reg' value: %u (max is %u)",
-				child, idx, cci->data->num_masters - 1);
+				child, idx, NUM_MASTERS - 1);
 			continue;
 		}
 
+		if (idx >= cci->num_masters)
+			cci->num_masters = idx + 1;
+
 		master = &cci->master[idx];
-		master->adap.quirks = &cci->data->quirks;
 		master->adap.algo = &cci_algo;
 		master->adap.dev.parent = dev;
 		master->adap.dev.of_node = of_node_get(child);
@@ -785,16 +866,14 @@ static int cci_probe(struct platform_device *pdev)
 	if (ret && ret != -ENODEV)
 		return dev_err_probe(dev, ret, "failed to add OPP table\n");
 
-	ret = cci_set_core_rate(cci);
-	if (ret)
-		return ret;
-
 	ret = cci_enable_clocks(cci);
 	if (ret < 0)
 		return ret;
 
-	/* Interrupt */
+	val = readl(cci->base + CCI_HW_VERSION);
+	cci_detect_hw_caps(cci, val);
 
+	/* Interrupt */
 	ret = platform_get_irq(pdev, 0);
 	if (ret < 0)
 		goto disable_clocks;
@@ -806,8 +885,9 @@ static int cci_probe(struct platform_device *pdev)
 		goto disable_clocks;
 	}
 
-	val = readl(cci->base + CCI_HW_VERSION);
-	dev_dbg(dev, "CCI HW version = 0x%08x", val);
+	ret = cci_set_core_rate(cci);
+	if (ret)
+		goto free_irq;
 
 	ret = cci_reset(cci);
 	if (ret < 0)
@@ -820,7 +900,7 @@ static int cci_probe(struct platform_device *pdev)
 
 	pm_runtime_use_autosuspend(dev);
 
-	for (i = 0; i < cci->data->num_masters; i++) {
+	for (i = 0; i < cci->num_masters; i++) {
 		if (!cci->master[i].cci)
 			continue;
 
@@ -859,7 +939,7 @@ static void cci_remove(struct platform_device *pdev)
 	/* Ensure the device is clocked before issuing the halt requests */
 	ret = pm_runtime_get_sync(cci->dev);
 
-	for (i = 0; i < cci->data->num_masters; i++) {
+	for (i = 0; i < cci->num_masters; i++) {
 		if (cci->master[i].cci) {
 			i2c_del_adapter(&cci->master[i].adap);
 			if (ret >= 0)
@@ -870,51 +950,20 @@ static void cci_remove(struct platform_device *pdev)
 	pm_runtime_put_sync(cci->dev);
 }
 
-static const struct cci_data cci_v1_data = {
-	.num_masters = 1,
-	.queue_size = { 64, 16 },
-	.quirks = {
-		.max_write_len = 10,
-		.max_read_len = 12,
-	},
-	.max_mode = I2C_MODE_FAST,
-};
-
-static const struct cci_data cci_v1_5_data = {
-	.num_masters = 2,
-	.queue_size = { 64, 16 },
-	.quirks = {
-		.max_write_len = 10,
-		.max_read_len = 12,
-	},
-	.max_mode = I2C_MODE_FAST,
-};
-
-static const struct cci_data cci_v2_data = {
-	.num_masters = 2,
-	.queue_size = { 64, 16 },
-	.quirks = {
-		.max_write_len = 11,
-		.max_read_len = 12,
-	},
-	.max_mode = I2C_MODE_FAST_PLUS,
-};
-
 static const struct of_device_id cci_dt_match[] = {
-	{ .compatible = "qcom,msm8226-cci", .data = &cci_v1_data},
-	{ .compatible = "qcom,msm8953-cci", .data = &cci_v2_data},
-	{ .compatible = "qcom,msm8974-cci", .data = &cci_v1_5_data},
-	{ .compatible = "qcom,msm8996-cci", .data = &cci_v2_data},
-
+	{ .compatible = "qcom,msm8226-cci" },
+	{ .compatible = "qcom,msm8953-cci" },
+	{ .compatible = "qcom,msm8974-cci" },
+	{ .compatible = "qcom,msm8996-cci" },
 
 	/*
 	 * Legacy compatibles kept for backwards compatibility.
 	 * Do not add any new ones unless they introduce a new config
 	 */
-	{ .compatible = "qcom,msm8916-cci", .data = &cci_v1_data},
-	{ .compatible = "qcom,sdm845-cci", .data = &cci_v2_data},
-	{ .compatible = "qcom,sm8250-cci", .data = &cci_v2_data},
-	{ .compatible = "qcom,sm8450-cci", .data = &cci_v2_data},
+	{ .compatible = "qcom,msm8916-cci" },
+	{ .compatible = "qcom,sdm845-cci" },
+	{ .compatible = "qcom,sm8250-cci" },
+	{ .compatible = "qcom,sm8450-cci" },
 	{}
 };
 MODULE_DEVICE_TABLE(of, cci_dt_match);

-- 
2.34.1

