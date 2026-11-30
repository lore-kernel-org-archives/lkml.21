Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035040;
	b=zjkwwwVwlkajATlFgbqRLMAydLFKmaVrkLny7YkUxyY5n+Az1VaGLirtxUe372CAGuzL
	 jDN9JxbX8V9JMpGWuyy3ngZE8TRf08nTQ+Xf20xiE80p3C7myLKhh1t/9kwsqVFagAQwM
	 DMWEj1Sa3hQkgbMh8Bh+4N8RUJyY/5WJU0/P8e2Uup0aGkWqX68NoMF6cAoXOJPnEK+NY
	 Cpe0fnVJ0YEs8qZuUDPBalRsBR3h4yY8oegC5a9ZbmYga7N7dQWAnuu3mMOr29ZHLqQxf
	 g1gCoAaJtx8R1Iw1oOrzczdDn+3dxqKB3+m3R7ha+xk1kuk2+lo1RUm4DNfPmEPybSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JyrGnVDurJQHBFbiLz/JNeOuZROJ4mZ7uyHBLGcZTPw=;
	b=HBdCOXe92LaPKe7fg/5aa4PP2zJ1musfnntsxL7frNUZ5kBonkgAw7bC8aFV0uM0U+de
	 XY+HkoMZb+UbM42pR+Mc8fDbxzdB4Yxf8h0Qvg/WtrTr2OnOe5PT0+qN5q534ipLCt9He
	 5l/1ToGXdsrbaW3QaRpd49xV4ny8rMYg/JiaEfHbYlO8W+E30/114D92UhS2jF1s2SZPW
	 wEud9h/jHeTXRArXIhG9iwS4hjPbDcSKlMgDRZxvgqtjA9GTbRWYfPvGOm7NRflU1Pz2J
	 iWjrj5E7yObolf017pQ4UXHpdmi+6jCgZcTJ0w4p5RaM7RPEpIlK80hJUVF3N4g690Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=earoUZEL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=el0DTOyQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98D6606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:37:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D98D6606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=earoUZEL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=el0DTOyQ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Xfo83935113
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:37:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JyrGnVDurJQHBFbiLz/JNeOuZROJ4mZ7uyHBLGcZTPw=; b=earoUZELDscBQNCN
	+AOps+u0sXBgy8mfO1pow1Op56k/5Xc7OTM0jmsOCJ07vJgWk0tyIINtK86a69UY
	hslGnUwuB10YlQkWMFZ1RTfnPug+dZTaycPumLZPcYTTHhsatOB/3nTw8URyZDWz
	sL4dnr+HLUt4MTj7s0X3dPHkQkjCM6IXfWqJ20i1000rIg1uixL8Ima7R6p36rR5
	fxWoar8IoAo2D+qNRfzFSKdjxfK92Eu+yXCRcSjj5R7Zim44/fUAg5KK8wUkzC0d
	DtJK/hMFsJR3MARj0x/hdMKrINvDIAJTYHMhRGnb5CAEYoL5EymR6lCnP4qCIw4S
	zwMcYQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyjbx2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:37:18 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949b0d322fcso74129185a.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035038; x=1796639838; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JyrGnVDurJQHBFbiLz/JNeOuZROJ4mZ7uyHBLGcZTPw=;
        b=el0DTOyQ9744S/dc8Mbpc+UO+trI/39RiWBligi8wKeBCUutd4Ldi710k81yss96BV
         qaSQEGzP89BgWMQIEhRyWU+aThxLf/pIBA6K+gcGGyTWBUX1DugxmQfGpZGShi+x3q3G
         O+0ik5S8vgAt53IBEz5nU2BiNvq5CoiLfjh9obHjSWlmrl0vnuhE8c11ik+50zHJv2tT
         aUT8hKvVXdfDXqNXrtsxiZfrjhnTK7FYRbHyq4Bq8yLnqWpffruWz5/DW28uNTUiD02t
         XFLCuMH4q7oA6SR6pFa3dXiiuz9YQgikwzgIG1x1zblJbc3zM7NXC7BVw6Ti/f5k8hs/
         m1BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035038; x=1796639838;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JyrGnVDurJQHBFbiLz/JNeOuZROJ4mZ7uyHBLGcZTPw=;
        b=GyAM/42QNx5+0a7GTem9GEx6IvZwAg9ojhyUPBTTjm8UesOjSHDPg8tEQfxthVNLuN
         mJ8tLL77qqCwg9soknlx38fTWxzKqGzPI2j+8sz3R+mFWEGG9N1ur6PX7HO1q99OED5V
         x47ffsWPVeLf7t9Gl1fqI415aElcU6igUIrIUb5mKGaiXSgZGBo9eDAhqPLDW+peZaXy
         SL56F+IO0GZwUUO2e20bnOfjBW0AeD+JWOsZfUsFLu7phWzFGzQZerNbu8WuIuyxE4z+
         Mq387CGoYQ7/Y5UQ01XtY80cR5gtxpfKZ45/Vgg9F/zMYKtZBso8EWRI8pxBu/yNIxXD
         0ebw==
X-Forwarded-Encrypted: i=1; AL+hErHKtiOOf0/58qX37WIKjTgo2DXAsU//WPqDhasN21cph1Bfyz1/EHtCW7WWfWTZ76OCj7cjZ8Fci98rR54=@vger.kernel.org
X-Gm-Message-State: APuU4Z+hzE2PLAnde2tZwyHfLkv8FNrl9DmzsK1G4+BxmTcyvl99+hl+
	4WqJZ020z7B5NTWWjAnOcF8pcUKi6sVJa0ANkMot7gExvddt9LWm1E4xKV0GQPzNCE/htCTs//d
	E0AorZ+J/jiVybdgofjRB0YM2NqDNu1hPweCMUll4G53odFxAq08m1Dj32R1Mh0A2W9Q=
X-Gm-Gg: AZFdTZc/iBt2Eey0p7IJ0EyZJJ1NDoR0ayEbaqZZo2c6SqWlv2TsEb26IjC8LSE3Ieb
	0a0ec2IMaesE00W23FYa6+kW+iL3Sla1aCEo1EwkUPcutKXdGRKrRvNyOzObdK8QqMy6nnCcSUo
	uRSd/cbuS0+EU+gvgjYCEiOYI6lM7ZZw0t7Cf1SRAgFVJHSbAvTQY//fBhnB7XifVp5v2MyUFy6
	3drZhE/xKI7UaasQq503ScGOKCYW+pb1CU4fQwKbYTO91GxCVZFTHSohJox1ltNNrSZ+GbUi9u5
	ZigdcjUnmDGeZgGPsti0m3W3lMuxib2NDR0hM7txeM23GJzRkD6yXIA7YibLiqd199F6GBacKR3
	c3d3n3JNh0ElWZz/orREOuj/WBWj/gvx+u0kiUOZFFVs6oZnrFjCpd/NCWB934K1d6Cqaicc0Ab
	Rn1ekt/wUnbra/bGRTh5qgvLkmmyuD3dzVjiVCYIUENmVPObU3C+l+tL0xdj5x/krf3zFcoZ63N
	bsOBjqGDj1JV5xUuITXrVrkITse
X-Received: by 2002:a05:620a:a28b:10b0:93c:8544:6ad8 with SMTP id af79cd13be357-94a03274957mr2455498685a.28.1796035038039;
        Mon, 30 Nov 2026 02:37:18 -0800 (PST)
X-Received: by 2002:a05:620a:a28b:10b0:93c:8544:6ad8 with SMTP id af79cd13be357-94a03274957mr2455495885a.28.1796035037536;
        Mon, 30 Nov 2026 02:37:17 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm486441005e9.7.2026.11.30.02.37.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:16 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:36:58 +0100
Subject: [PATCH v5 2/7] i2c: qcom-cci: Handle and report queue
 overflow/underflow interrupts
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
Message-Id: <20261130-cci-imp-v5-2-d2ac891f2bc6@oss.qualcomm.com>
References: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
In-Reply-To: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX67SH2tjFezoC
 zcgBmr3qtLPGeGy+Z6tYaMKMnlGNo2Z3RupLz/SAniSel4Iba1/b/Ma7/bjpv+v84GuF3BMH1Ep
 r+Xm+uioHnQBZx89Z8TihQ6GDFycXlzkL1DMNTTkWaFlV2papCwzRqIHBRQaOLAtFgqwwmenTZo
 9OPpdgrxK5T4X35vJgaPqzsk02i9dXTMHAruZSyy64i/MMuJtwfr8znAKCu3UHkd4vLTFGNDX6b
 /oV0tzJQ5jeyxI2bpo9z2MCReK+H7yua+a8IgLTNAC4ikQwCuHUNWPhoso3YoiFmh5CAUMlMg3t
 k0mJ9rr3qQ+RZ028EaM51EidoiRIe5gB/FzWXDE67mudxIE5Fd/F/XEWJ+kBSxNUU97j2S1VTNE
 fYXmqX2Jm0Vh74dS8DLM+9seRKjZm18FyEutChvFUbThgE4rllQnLGyGeJEf/i08A6JMbynqoFb
 inTlyH/u3GIrOGJ5pxA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX6AYXx+0unlKl
 a/RfXENj5GtS1Y07iRfLSYPnzHEIsobqCNPie4il6As3CEahZN8ejf0ldsm4iMJSdXM/BZ28v/m
 sG9UR2przCZ3mlzQ0t+v8RX2gkvp/DM=
X-Proofpoint-ORIG-GUID: -3Tcq_AAdi7IhyKm7hU9NR5yTiG4000u
X-Proofpoint-GUID: -3Tcq_AAdi7IhyKm7hU9NR5yTiG4000u
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d51de cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=L19FZshse16xndK5FkAA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

CCI_IRQ_STATUS_0_I2C_Mx_ERROR aggregates the per-queue overflow and
underflow bits together with NACK_ERR, and all of them were
handled the same way: report -EIO and halt the queue. There was no
way to tell a NACK apart from a FIFO overflow/underflow in the logs.

Decode the individual overflow/underflow bits for each queue and
report them with dev_warn_ratelimited() as such errors are not
expected in normal operation.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 34 ++++++++++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 4 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index baad17d8ec358535da9710c656facb3b28a087a2..fff71c5e4ea544f5d4c57916f25eaced74fc3aa1 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -55,10 +55,18 @@
 #define CCI_IRQ_STATUS_0			0xc0c
 #define CCI_IRQ_STATUS_0_I2C_M0_RD_DONE		BIT(0)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0_REPORT	BIT(4)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW	BIT(5)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW	BIT(6)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q1_REPORT	BIT(8)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW	BIT(9)
+#define CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW	BIT(10)
 #define CCI_IRQ_STATUS_0_I2C_M1_RD_DONE		BIT(12)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0_REPORT	BIT(16)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW	BIT(17)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW	BIT(18)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q1_REPORT	BIT(20)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW	BIT(21)
+#define CCI_IRQ_STATUS_0_I2C_M1_Q1_OVERFLOW	BIT(22)
 #define CCI_IRQ_STATUS_0_RST_DONE_ACK		BIT(24)
 #define CCI_IRQ_STATUS_0_I2C_M0_Q0Q1_HALT_ACK	BIT(25)
 #define CCI_IRQ_STATUS_0_I2C_M1_Q0Q1_HALT_ACK	BIT(26)
@@ -190,22 +198,40 @@ static irqreturn_t cci_isr(int irq, void *dev)
 		writel(reset, cci->base + CCI_RESET_CMD);
 
 	if (unlikely(val & CCI_IRQ_STATUS_0_I2C_M0_ERROR)) {
+		cci->master[0].status = -EIO;
+
 		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_NACK_ERR ||
 			val & CCI_IRQ_STATUS_0_I2C_M0_Q1_NACK_ERR)
 			cci->master[0].status = -ENXIO;
-		else
-			cci->master[0].status = -EIO;
+
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M0_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 0 queue 1 underflow\n");
 
 		writel(CCI_HALT_REQ_I2C_M0_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;
 	}
 
 	if (unlikely(val & CCI_IRQ_STATUS_0_I2C_M1_ERROR)) {
+		cci->master[1].status = -EIO;
+
 		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_NACK_ERR ||
 			val & CCI_IRQ_STATUS_0_I2C_M1_Q1_NACK_ERR)
 			cci->master[1].status = -ENXIO;
-		else
-			cci->master[1].status = -EIO;
+
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q0_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 0 underflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_OVERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 overflow\n");
+		if (val & CCI_IRQ_STATUS_0_I2C_M1_Q1_UNDERFLOW)
+			dev_warn_ratelimited(cci->dev, "master 1 queue 1 underflow\n");
 
 		writel(CCI_HALT_REQ_I2C_M1_Q0Q1, cci->base + CCI_HALT_REQ);
 		ret = IRQ_HANDLED;

-- 
2.34.1

