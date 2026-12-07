Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657541;
	b=gRSW3Gw7OWTYHK150ODXKgxTup1RauGrJ8FW73/ZU6muLKarxFcBSA/GyJxbIihFfFtI
	 e2/9I87JyPsvn0hKrs/4pO55sIjKhuaCQBzmLsM8crXHqNFPMdj5U5vXMKO8Y1OfOtWD1
	 2CWyWClN5vyDoD637WzYUEW+zd2pemoEBlmGXrYlRs/prtxGA3QNU/sixqnsMYo5I2/Gp
	 Njf7oZ6VRhpo5TRV7xo/CTD2PvFzQ9Mjs+Bdds0n8u935R64ssyaoLsSF3a23v1dJTHgq
	 qNf9u4+CPbPv7ljqu/cEbmyr+qmvAMj5zvnM8M7JUTLnf88tFfFptEnMO/FTpLcqrGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657541;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=evL3DAib0nRFh9RCCq4VSzTkdhyMwpJHUtVeQEmUYYE=;
	b=JFkzydrYLw4OzEHgqcH5PxVOtmEFihiogqs35oe08fbXZoNfAZnwD3ApUsAtbFF44Akc
	 N0BdzCFArLHiTSL3qkpBZMJ3OoToH9Fw3n/PoehJXMPuh0SboSSeL3lmDITmESpdCghcB
	 kMLA1TThSKHioE1uBq9g9mBbJunh+LKT9o2gN8l05dPCjFt0rX258fggfYIWzDzHR7n90
	 VA32WYo/vBWnKbUDYwr5X01XuLwX+oqhZLQW7ylcEAjXWuaQTR5i293Ax2MHN5A8sHQxs
	 5Ndz9Ocxe1jSI4e0k7zDseRMDvXhi8VByRKSAXABpXeYfHubMOqXcrkJ7J7Mi1/NApQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ixWmb+k+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cwvWMSFl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC800606A6A4
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC800606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ixWmb+k+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cwvWMSFl
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FVF3K750582
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 15:32:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	evL3DAib0nRFh9RCCq4VSzTkdhyMwpJHUtVeQEmUYYE=; b=ixWmb+k+qrEgNQZr
	Z3rvs71kRvxjnbsz3SxFjwpa7gq+0sOJaUwUmi+vd5MqVsPcE0qn2w1eYTzrSA2L
	UwUCSFAfGcSroYSkqp3J5Rl9E7w/NlKTjizGL69bq6PgY+oTZqw67sQ8RcAezP/Q
	93pTkbQyYA45KtI4uPGLzmNq51CahYrcUC7AKp0Fgo/e1UhjIdH3F0y4+evFwB5q
	+hj8C62gPxyIffwp4zsLXBdE/XDRmLHpLY87kSJyKWqsnJ1LVza/rGoVaEBh2uLi
	FcRGQaBza5pCRbPmt3zKbt98DzWpNGKJPzDTBX8zk/z7pQQvoriBWAKuu1oU2/s8
	J0S3UA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdst8hg72-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:32:12 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844e383so583541285a.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657531; x=1797262331; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=evL3DAib0nRFh9RCCq4VSzTkdhyMwpJHUtVeQEmUYYE=;
        b=cwvWMSFlFRm2MIa6zw53r0Z4RgDHdFCQi3BZaw9HGkaLB8hWa/nr+tV2IiuAWxtABs
         lU0j3UWucgURkb7+NYy5c5B3Nn7I/9tsUzIrb9xBDhcHp4YkKSixjYTmzXmi0yGfAJJ+
         iEs06E4W5UZ4XqK4n6JZigdctj2EBOig0rGWd+hGntlwWjBTVeZjqUwLXzOuPBTTsOSZ
         n6subwsOz1m0JTY9clONGX4ZFIBzbGv1iISCU9pBEGzURqcncw0cY1z7jQWKij0rIhOE
         dtMiJB7HqUNFhY1cdX3g8r6Ovcmo0xKcP8Vd40Mo/BGlFRvH4LPBUdEhOz6SeiEuk+1p
         y+cQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657531; x=1797262331;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=evL3DAib0nRFh9RCCq4VSzTkdhyMwpJHUtVeQEmUYYE=;
        b=r1UNRfZK57MZ8YtELL8Oup78T7Fnp7O2ilvpmdBhRZx6myOFmKI7QzZQZOerf17lrM
         QR2G3nBBb5wxCAGhE1Fp2csZE69sSrzZJ6tFqRFERkSuUPsVUZ3B4F9QUZeZJwTNSZ1/
         6oYy260OHQFi6/ug5d5FCxJWVzw2evKZCHsJdpye0lXi1J/EwEF4PJlMrBeZmkRPGqsm
         qgT7qch8PZE6wzl2RY0lQN4SdcyfATuobZauSa8Avu0BRku/LdeEKy7pRuU2P/kQDYiY
         Sx+FVM3LiRJg0nLQp2wpH3WleIGl4D/9WOSTykpngaRm4wLt0qc++YJBumNUsFQG4zVn
         n8LQ==
X-Forwarded-Encrypted: i=1; AL+hErH1yZOYGSn1VEAqgqudjZrEHOAiZsN5X64HqZ11f9Rx39aRnxOoIyxT2dUFseJyHJvc8r7SkCoex8AJdHs=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xZ/Vx1RqBX3rtGHT6BYU16qa7l206++hULIx/78lVKz1ZsKbj
	q5gnUD4xX5DaAhlbOfDWmMDHfbQ7MeY70G3LolblUw+2XZ2C4HLveiWkjPpXmFxsqyJy38nVuLi
	CZoBfhAnLR4IXH/Z53qph1EDXGQ1ote4Ty854ZNY6rkU//NJ0YtCS0ntAMPi+Q+wHT7Y=
X-Gm-Gg: AZFdTZcAxWzzqxEmrvA4o6C7yEsOg/XsmgR6D38pSTVrfKY7/9Puew8rGhh+8h6eNwI
	9jZiA00yJ2bkfO8KcAlOY9Qezy7QE14rTZyDqejiOwTQGl9/kyHab2O2wqnXKhwVvC2gIgqEUNx
	hTETRwWNHGvK1X1n3t2qTLu06lEFBFCV2T4CFptOnRHLLMx7FPjUUrTnqJSqy9O4NM141DsHvik
	H5KeLkWvLQuCdf9yWhdyqN15P7RefkFu+Ivw3rqZsebF7xchOwadAfKABMdblJ+cbBfv6A7jrPn
	0sGj3CxjIDre/sS5gKeV3Oy9N4lWvY1PJBHgZzRCy0BxsT4Xkf5B/zulP8V2LW+Ou2cho63jV/X
	11LOVNmAPdE67Km5nP5/zqKLyRkKZ3fWPPl/9+zDg8zl8NurA4twBUNUD9ZBY9Jn6Qd7kJLgOfD
	oecmGZ64xdBbqJnG/F3E7xo5tQEY84wvepavuoUKUyAenv2aiWvVeAX4CB1bmQJXyZgnSa6g8/X
	CSF54XpTi7BXVq7ey1UD+bu41BX
X-Received: by 2002:a05:620a:4406:b0:94a:1e1a:69f4 with SMTP id af79cd13be357-94a8255d58dmr1578509385a.0.1796657530664;
        Mon, 07 Dec 2026 07:32:10 -0800 (PST)
X-Received: by 2002:a05:620a:4406:b0:94a:1e1a:69f4 with SMTP id af79cd13be357-94a8255d58dmr1578498385a.0.1796657529884;
        Mon, 07 Dec 2026 07:32:09 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:44f0:75fc:4e29:8379])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm407962345e9.8.2026.12.07.07.32.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:09 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:32:05 +0100
Subject: [PATCH v7 3/7] i2c: qcom-cci: Detect capabilities from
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
Message-Id: <20261207-cci-imp-v7-3-7a2f2752758f@oss.qualcomm.com>
References: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
In-Reply-To: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX1k6ZPDDSkyq1
 vqYKR9ElQo2HdYRHo+Z55LX0c0vFhZ+AHWu/yQCgM2HDf2OHsl1MYCbFAaujNCH3TFF3oMqIR5U
 1x7F+zOzMr/OlzwXewG+S8h7N40Jk7M=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfXylYvJCVDi8gW
 Q9p+3df3zWm6ZxbHK1vl8VW8XKe624qe2t51QxYyyeIQkuCSZ7COhc9gljLJM0rBBa3CEm4qYsH
 d/80rB3VeAskDDWHfvTdTDM3FdKhUt0ykjXJsWoUNNs7dfcck6W4Ze82EaXUc+Inhfqwp/efoRD
 rTTT1u50yfXq84PrA7rtWB9CMdVXyuV6l86ljy3s8YiiNczixFW7Yx+vDgl2lzQttR6ld9PBP4X
 w0AAJol0eH8vh6uk4ijGCsdsmEy4Sp6T5/6RNjhaWTxOIewB/TtFQBc1zNJdCM9K8yBd9kCdJIt
 i16NEcLuFKF1ChYK4ELFbFNTlSyGHPB1NRFAZfT8Uzs3Ew+sIEq8H06gi8FuwkyGLonyInsXrjt
 3nyPZeGgKAbJ4bEqL6CqHpQQbtB14eAZMt4euWltn+pUjmTkIqSsyRNlzUgQLzydCK0hNYAZML1
 ResHegA59AqLFMQbS/g==
X-Proofpoint-GUID: E_Sv-f59I8k7m6yqk45cDkLsJIzCTBrT
X-Authority-Analysis: v=2.4 cv=Mt/HeGae c=1 sm=1 tr=0 ts=6b16d17c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=8R-5LDRAFMUVkZqLBecA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: E_Sv-f59I8k7m6yqk45cDkLsJIzCTBrT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 malwarescore=0 impostorscore=0 adultscore=0 suspectscore=0
 bulkscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070051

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

Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 165 ++++++++++++++++++++++++--------------
 1 file changed, 107 insertions(+), 58 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 80171fc128cb84ca00076d33a0317ea3ab12dc76..97827257697cbcfd7ddee94def4ad88bdbfd6acf 100644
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
+		goto disable_clocks;
 
 	ret = cci_reset(cci);
 	if (ret < 0)
@@ -820,7 +900,7 @@ static int cci_probe(struct platform_device *pdev)
 
 	pm_runtime_use_autosuspend(dev);
 
-	for (i = 0; i < cci->data->num_masters; i++) {
+	for (i = 0; i < cci->num_masters; i++) {
 		if (!cci->master[i].cci)
 			continue;
 
@@ -848,7 +928,7 @@ static void cci_remove(struct platform_device *pdev)
 	struct cci *cci = platform_get_drvdata(pdev);
 	int i;
 
-	for (i = 0; i < cci->data->num_masters; i++) {
+	for (i = 0; i < cci->num_masters; i++) {
 		if (cci->master[i].cci) {
 			i2c_del_adapter(&cci->master[i].adap);
 			cci_halt(cci, i);
@@ -856,51 +936,20 @@ static void cci_remove(struct platform_device *pdev)
 	}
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

