Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796035047;
	b=2uvP2H4l7c9AKmMUdO2MMurJpC3L+R2s4n8uHn7JPhdQRUJt0CyD2ecdDuBZcdcst7l8
	 0fB6sweWWwKM3wclDLcskBUzIRQLaeDaQOfTSvIlENGkZLbiGFA8ItIxOIOzw6aVRLW87
	 0aBYpxzI077+B/4d+cuQTKN9rBZP6vegMUT9LT8pxWpSpdGNbO4+VFoSQnAxMyseL/8f8
	 J0pMvIKK8XIHpuJ+1Mk4H71oCvQ4/iZE4GdGHyuFo0Aj3JPwDHrMCzVP298zsvb3OfB40
	 MBvBoNvRHKx4BAGFC4pX/biIWAgasAHuut4Dirz4TNK3oKdw22Yu1tIEFvRJ3D7Sk+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796035047;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PJA7a+OjvUXt04rRNFJHP05HDHbK/ArDI5w0rz95R9A=;
	b=oPzoBdWGb9nCnKAYXm2anayfgSXjh9vFOpjNz8AiC09iMbSkS+c8NePfkvoY8bC2vXWT
	 EX7Ig+UvYk9JlSHOSwOALQRad/01dBcMkfjxsOORpDuZhqiGNxs8dMxQnI0cm9B5GmKkV
	 DBDcmkxHZ72+DncYX/iYnVa6l7adoTWf0EABR6BE+6XdUPn/vPqaR4+kUrtCGdv6F0n1j
	 my9Belr4buL+e5BbL3x6Bec/JhoPC8QYTkIOInRZ9lJqmpr2Gm6Yl2+iPnl1KpcDSCWZj
	 geqH27hsDVEl7y/sC434K595MKnMbWhrDbzm0eaSGQrXtnu++elEb2TK3rjRran/OaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XGkvkkef;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="a/fYTcUG";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7D3D606A697
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:37:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7D3D606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XGkvkkef;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a/fYTcUG
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V3CX2004166
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:37:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PJA7a+OjvUXt04rRNFJHP05HDHbK/ArDI5w0rz95R9A=; b=XGkvkkefxY4iGi4G
	kC1oc4wVHGgEsoFsbmPou3vA2ZBcGdyh7r6Y0mWW5jkPy8eP8UcdSHIvsLjkQ3yT
	jDrazZObh33YBPk+e7VeKRcLX6/iNG0WPtX/BhQM9ifMvIm/XMSH4gSVsaIWOeh9
	u5OchoBZRCODsDbKwFrvIgwaQn0rvK5SVYPMTq+onlYr3wzxnjLWlVpRPJt5UrHi
	xy8rIzLwibjmTMFsfph6CpovLRHacozKd8NkReJr5PIuKQ3CzHPH0Kqp2wCC80E0
	TVglpNl/TIVl7RQ3hFilp6moNm5TUMKboBsvm56eriIAjxHhIe+bkiZ30neyGyrd
	dTBX/g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gw41-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:37:25 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-944138ed63fso1031941885a.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 02:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796035045; x=1796639845; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PJA7a+OjvUXt04rRNFJHP05HDHbK/ArDI5w0rz95R9A=;
        b=a/fYTcUGJ47rbucfeOdxo6j/GrjC3tZ0mjAcE8C/VooTCQPiDOYojtt9rAysXmPQ1+
         P5a0eEYiBi5cRuQai+KaJkJ8auABKyDMuBwD62SG++flrWZ7dwE+fnRU6eg0L+3ReiFt
         hxf2wtxoXBTjg7VB+Ed1E7mRK/TqDP49B24aWSeju62xAeE8vNMWX5yhJJUFUePEirtR
         Hl1gIYAwQwRP/YH6zkYVXLD+FjPZWHZh79N8sI4FEoHoziw+P+Wx6I5lQ0xOxS/19Yec
         haBHc9NkA0m2WnssTzmn3yUmAc2R+AtZYz+jJxfSuYV/LlMvzPDjOWd9uo3hfkoyHmwc
         M50g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796035045; x=1796639845;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PJA7a+OjvUXt04rRNFJHP05HDHbK/ArDI5w0rz95R9A=;
        b=gYmdXyb1R/30zFGX4o2quaZYLqL0zcKvSGUXWt8hh4uSXA55wNjUxc1LOFDMHzc3Gx
         2PyDGAqt+9dhnY0apXCjy56bbxjSA5dOHxZmS9HK97Bgfzq3LWL8EJ3eGL2sh/r+dhTW
         LaMBIcCyW+YksuFtpJ901jVLlcdZ3MMm11OP1IE7BIvDzEZ4G7Rj/OeYnpEEgrSXqQei
         z22Pw7P/nzQDa6uaBxtkT8u9YaTcXNW4EAPHyYuCy7IjHJW1vLzLrtK3z05uO2jJdMxe
         eIS0K1bx5ORM2EznL/gpfsEVaQztdGAnTPK6v/Ir4kbsglmDzl39n0h8AvgdG5PkO6r5
         BIog==
X-Forwarded-Encrypted: i=1; AL+hErGT3Gy35cZlc5F0d4PBL5Z1yoalRx7v0N4yQQLnY4o/CSMkPDQWtZXYrifq4ZWvR65cKLiETY4pVowho44=@vger.kernel.org
X-Gm-Message-State: APuU4Z9XJy+KQTGe2zdpQh6379/IAgjAckSOMGGQff2b8QH6xD5IME5t
	LQzjyQtzboNvVNky7+h83i/Qqbk//4+b0PyuCVzae//vtGqDjF/lE8RoAlKr8vlxHFQ/MskEsD5
	Zf8Ts+9ssnG4uZd7hDJaE0vSZVNnPqatn/Id4PvHo8ptwmJmYs4Wjw5dRI50OugTzdzw=
X-Gm-Gg: AZFdTZd3wAtbvvI+jRQF9uiwl5GjeYHyQ637eY462lE2IMhAP5Edw7HECekvfps6HB8
	UADZM9RvbchjfDH7rsuvgQIMNzRyzzJ/wuKGeusT1iNSV/fTXq02Jgfntu+wehGfIub7PwHjzuO
	5FY+47Ek/ZdOq1Wi6SGU85D/93rUgA0Dz4q4ND2LsS+u8c1KJ5Typ8cXemvuXxTMqpu23Yxe6B9
	OWS/dmNbZTSK8P/zXuMbkLFbBtvHC5ubXL6j0ug0fyHnB1IBPE3riRNfBwbW40LOgC0GoZTwHYp
	QhYEvyZ5G2i+XkBd9qJk6eb2WB9OVAuXYS/zAAZF079lmtDsJ7jWAlHIdjdmejeLlAJq/vC4XX5
	4sZKvQeOX8n3euyJUzE4cUByexRz+Ql5J481im5lZ+2KK/6LbjKd0RK+fp7D37+0JLHFOVnN+PB
	awn2EankWXd2twL2Z2fILVwTYcsOF42VOfJSXH7PRs5dwl9pqczeb3CrSgLMHw6KubEO+N6x16t
	bJLXuVd+FDlqFPp8YwRsK4IV5Mn
X-Received: by 2002:a05:620a:46a5:b0:949:7c8c:54dd with SMTP id af79cd13be357-949bab23d38mr5823486685a.59.1796035044877;
        Mon, 30 Nov 2026 02:37:24 -0800 (PST)
X-Received: by 2002:a05:620a:46a5:b0:949:7c8c:54dd with SMTP id af79cd13be357-949bab23d38mr5823484385a.59.1796035044494;
        Mon, 30 Nov 2026 02:37:24 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:6046:9c83:ea4b:ae9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbab390cf5sm486441005e9.7.2026.11.30.02.37.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 02:37:23 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:37:03 +0100
Subject: [PATCH v5 7/7] i2c: qcom-cci: Build command words with
 FIELD_PREP()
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
Message-Id: <20261130-cci-imp-v5-7-d2ac891f2bc6@oss.qualcomm.com>
References: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
In-Reply-To: <20261130-cci-imp-v5-0-d2ac891f2bc6@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: b7bzNKtcCdY3yGPv5bvYUlSwXUfDd3Gy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX1C72hTcFYjcB
 3WWb7qEtHOEuHPKXjrCQQ0dis69LfJyPREQCkgvCmVFnAzmvO8KC9W+QmOCQG3r92M/GBbshwhS
 peTvM9EKpqP8NwTOYX4quzC3TEAh3Oo=
X-Proofpoint-GUID: b7bzNKtcCdY3yGPv5bvYUlSwXUfDd3Gy
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d51e5 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=aws9h2sAfGIhmysyGwIA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0MiBTYWx0ZWRfX1eNHNJaS8ibD
 XjOHP2T1rLRDwZUxJXExGF6WAVX+zdn7/lWF7AKzpa5oMonCpPBUKNXprAndr3C5FCTpwMe253S
 8X+pTuERDcq2lwnMsMK4sghIj6gZpM/pqAsLy7AcrgkRReP+uo1oQgqW3bfXtliObK7cEcGwnLd
 kjQxjJqEEH0EGmcPPV6IQldNg4GXBGgRIDqksMR/ustNTpGn3esEjI8dsakNTM6TJBrh7P59SIO
 3PVxddzr5jMCyw5nZ9BdDOj6hq7f8VbDl0uDZ5qbfIxh08rR/jOIRh5QYLZYNPrMXFxfWxM9k9U
 59XcbqKA8G0gYVK5nlO7SkGpNKij9VfuD8TYP6I9atl+UBXuGrPdyhIlyxaCO1OnbetIDDGKSAl
 7FoTSQASH5i9Zwtx5T7RX4ThprQGE0caaD1IJMHVX6Ik/9rVU+4YBTCfSPqLjyE0/ttW9W+YROq
 svFXu47QXv5YS+WtT1w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300042

Every command loaded into the CCI command queue has the same shape: a
4-bit opcode in the low nibble followed by an opcode specific payload.
That payload was open-coded as a bare shift at each site, which hides
how wide the fields actually are.

Describe the fields and use FIELD_PREP() instead. No functional change.

Suggested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 613156644fa3cf7fe1c8a7f75a5267864fba196a..69a7d03478e5c34d3859895daa084302b23250f5 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -104,6 +104,11 @@
 #define NUM_MASTERS	2
 #define NUM_QUEUES	2
 
+#define CCI_I2C_CMD_OP		GENMASK(3, 0)
+#define CCI_I2C_PARAM_ADDR	GENMASK(10, 4)
+#define CCI_I2C_WRITE_LEN	GENMASK(7, 4)
+#define CCI_I2C_READ_LEN	GENMASK(19, 4)
+
 #define CCI_I2C_SET_PARAM	1
 #define CCI_I2C_LOCK		6
 #define CCI_I2C_UNLOCK		7
@@ -595,7 +600,7 @@ static int cci_validate_queue(struct cci *cci, u8 master, u8 queue)
 	if (!val)
 		return 0;
 
-	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_REPORT) | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
 	return cci_run_queue(cci, master, queue);
@@ -629,10 +634,12 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	if (ret < 0)
 		return ret;
 
-	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_SET_PARAM) |
+	      FIELD_PREP(CCI_I2C_PARAM_ADDR, addr);
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
-	val = CCI_I2C_READ | len << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_READ) |
+	      FIELD_PREP(CCI_I2C_READ_LEN, len);
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
 	val = readl(cci->base + CCI_I2C_Mm_Qn_CUR_WORD_CNT(master, queue));
@@ -709,7 +716,8 @@ static void cci_i2c_load_write(void __iomem *loadq, u8 *buf, u16 len, bool burst
 {
 	u32 cmd[CCI_I2C_WRITE_WC] = { };
 
-	cmd[0] = CCI_I2C_WRITE | (burst ? CCI_I2C_WRITE_BURST : len) << 4;
+	cmd[0] = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_WRITE) |
+		 FIELD_PREP(CCI_I2C_WRITE_LEN, burst ? CCI_I2C_WRITE_BURST : len);
 	memcpy((u8 *)cmd + 1, buf, len);
 	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
 }
@@ -737,9 +745,10 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 		return ret;
 
 	if (burst)
-		writel(CCI_I2C_LOCK, loadq);
+		writel(FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_LOCK), loadq);
 
-	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_SET_PARAM) |
+	      FIELD_PREP(CCI_I2C_PARAM_ADDR, addr);
 	writel(val, loadq);
 
 	do {
@@ -751,9 +760,9 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 	} while (len);
 
 	if (burst)
-		writel(CCI_I2C_UNLOCK, loadq);
+		writel(FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_UNLOCK), loadq);
 
-	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_REPORT) | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, loadq);
 
 	return cci_run_queue(cci, master, QUEUE_0);

-- 
2.34.1

