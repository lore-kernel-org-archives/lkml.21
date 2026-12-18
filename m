Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588678;
	b=KcGTJZS/8SaCuaeIWWYbxMSHYFcPmjDBJkvwGXDLFZC4mBQfhm+7zt0Khg0YqAiN/puU
	 RDvAR3sE4JTp5zqgYjfy7cbPcu9ZtrPFpevtepJ0//VUNuX7e446uo6GBe3JnNOaVCQrB
	 DWGEDLK9tdI/L+KitiU7EX8gVR+oPYDS1mE2wNbdAHheW01eHFFj4FaB7K2GnXkajGgUf
	 27+Z1YWBb4vdU4rOLcx7B9dHE+2PkrTugWlpWuGGiCU0QBpfbWMaOunsqeiO3PV3TAXKX
	 plUMFhvQRb/HB7KIl4pe5v9Uo2iDACOiZL4mSmuhpaboqdhgz3g4RPoLRoyHPz502rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588678;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=TD5ovLKwwBjCazj2vI5oy0LMDsduFZJYIj42U/m6dJM=;
	b=lgai2tsJXNzRSO/Nhnah+n21YVIqOg/M0mIGuxlltXFKZvq9Lj+to1D0/R00rTlps4ac
	 7z4nhb5MDzpCmWyBCpDTRZ9S2O218i1MiNaRurZVdlAVKqaQinzhiDUVhldgIuVLMbk+i
	 E7Wo61UtubgwaWQ9fWuM+yxg+8xasd/F8eHkHFhGDv7nacA2q7yTvxf2BcQPz6v85NI8T
	 xLYINR8++B9X6QJx1tTKDZqbbXpd0O1cb5fWu4XJuZ+S/L2U2PJJOkRIPXwh+0SPn3atr
	 Ynr8bR0tk7fnI/nNf14FUhRy3BhPd7EfwUSn0T9vCUaixCl9w1gG/wwsxeJU67Ss0Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EDZu/rRj";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L+1uBDe9;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD4E606A337
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CD4E606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EDZu/rRj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L+1uBDe9
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PvvQ2852096
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TD5ovLKwwBjCazj2vI5oy0LMDsduFZJYIj42U/m6dJM=; b=EDZu/rRjmi6QlNT5
	0bK6eYJ5YjUT+1qZDTmJKBKtMVu0nPNVW8HezhDc0zxwSfHkmpxpYhdSzhV95Tdg
	nwXPa4eXFDqnchFk5K1AdW1EBwR38jffLTn2Ps60zRRTNQvtiOPghs7729340jjl
	hritjDWoWjng56BnQrXCprjh8M7epHb0C7pzEtCQJ636EpeStZGThMsZAqXgHkpE
	yHfN4ZNEFHjSWgQNeAAXL/cJgVUeIqbewNW17aZ6IaOsEtH5JS4OBSgn4LaeDGf1
	9TmrKI1/qNTwKmwRMxKoc/KuUN7y/a/UdnJwOmpwBZGt2VNd9LSkiKQnBBSLuA+q
	08y2/Q==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8w7r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:17 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93909014c85so390050785a.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:11:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588677; x=1798193477; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TD5ovLKwwBjCazj2vI5oy0LMDsduFZJYIj42U/m6dJM=;
        b=L+1uBDe9kMSTNyXGYnFge8UKotlG1UPW+AjxaKkF1DDX03KWCjYXc2CG+NP3oe9FBl
         GJ/dIer4Jxd8QTVQpRO/iZxJXnjg4pEgH2kGHRTxxbJknyq8x161xn/2Ye66lcQfiSi8
         SswOc4fuP07AnqVilI5c+xYRPy/oGLSwrCfdROOTgExqkrbvkQLHX3eFj2iN44MCEDjS
         IwIGkbqt8NJXR33XIlcuSDh8vtFBd7U7ESXF9WAwS9qETE1jtzMNTleYFtGN7octPfAa
         UjO6SNyryds+VqdrkOxka6IlUSTDPPapZBwcOexsIKzz43Q0n2vbRxAvhqVdVl5yQBAr
         cbhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588677; x=1798193477;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TD5ovLKwwBjCazj2vI5oy0LMDsduFZJYIj42U/m6dJM=;
        b=P54aCBrxLtV+rEYrnNRa5iPxJ+YPil0Aq2uDc7ZOAgTC4Py5M3OFUGiPeSWLRtWh6f
         yOy7YU0AynygtJlvpo3SCwnwIYDlw4/7HW4mfIb0AGIklJ9cnt8/Uq8i/fIqeYcQ0pAh
         H9BwUA/kWUHQhEIKCTgnaLEz8Et5gOb3rNdMYlrXIMWYRHaritwa3t0nz3dqfD/xO/nM
         Lmd22ihC06BgpO8WtKpy83GLPItT+LnjIu1rZtG7ja6tFn6EBLLejopXR/3vIHVnwZwV
         7QWioedh9yW97e9KJRed0QtJem7WyZS6PYp3ATtR6NlKMAOdNGpTfPsZcSVZU7iwZ783
         7oaw==
X-Forwarded-Encrypted: i=1; AL+hErGJ1PXIyT0kTVmkGv9kQldMfG35qE/sa4q0nmhB3eNrtbS13alSaoZK453ZszntvgSU5SHEj1oxagF0VRU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF2l7qCo5xs0HMcYben37YYZkVd61oc5vicJuqqqDt995AJF0oz
	9PG2ttO1wE08PBhW93DY0urDUsvN5fh8ma1yVWKNVLhquehJ0SJIDPD1NVj7cXPtBIYdALhq+TH
	LhwDM+9hi/HOXcq1wG9J7SljOKGnmXDNvP08r3UUzESRNRsllTbZKZTLgPL9jdcEGApI=
X-Gm-Gg: AZFdTZcttmO3JjPT+8xCeiQ/ZUOsuQYMCbDYp4pWD9KAU3pgD6IoSWNU5HCX265/97H
	aaTd64WcoDtQtfLnwaIIVytJp/gLomT6NNHfiwovaHlWKnoGHuPPikvCLv1PUzYCYZUZAJH3ina
	tXVCcHg9O0ktev4Xhdc/3HHFppYwltfyNIMothv7HkAqbJYa+5l75zRNZHyXji9m3nA1nvI+Fef
	DlRdoAJdbRdJhNHZxk2dXwm1vfgPWQdxYwaQ58Pk0mmN3xSAK/LBNe9tOksI4u6gR75nPZfqxrq
	RDW62pGwJN9QuW+Ar4B3vAaHFtfaYHUGSXGMkV6NEhQhVvl6MWVMpIMWmtEuV32SJ7PYSri1GCm
	BWjqnV9PHbRgqCex3pLv+/gabx/h/cIKLv+2fp75GPL2A5AbIxGoekVsARJBhDCpJ5sIa4Laejp
	se+PvYSXK9PGm6xt303G0kYR6+9qHA1rZ/8rHdghhi2K1vD4JwG1dyLrL3wm/GqwA6sDQV63YXW
	rk3WfVZgE2NyxIi4fHUY+wSZT6IcrKEKmIObJc=
X-Received: by 2002:a05:620a:4547:b0:947:b201:faba with SMTP id af79cd13be357-9504eb6128emr328624385a.66.1797588676586;
        Fri, 18 Dec 2026 02:11:16 -0800 (PST)
X-Received: by 2002:a05:620a:4547:b0:947:b201:faba with SMTP id af79cd13be357-9504eb6128emr328618285a.66.1797588675998;
        Fri, 18 Dec 2026 02:11:15 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:15 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:10 +0100
Subject: [PATCH v10 7/9] i2c: qcom-cci: Add burst write support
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
Message-Id: <20261218-cci-imp-v10-7-a84394fc76ee@oss.qualcomm.com>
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
X-Proofpoint-GUID: rnNo1yAjaVkK28TtIThArwYqjdpb_OiF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX0iy3r8wDI6w/
 nB2Mlf1Jn3DhQXZI4dB527BEhDU4980+8h8Sk6RRCpn2wh8/FkcMOlq7HLOj74MSfbMHHeSM0v/
 O2A1e4ExHeqfhB/0Vs6OVqmzoD0ys1I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX1ckYcYma+NdO
 FxXCR53de1oKERwwFsU5UkuqaraKk0ZinzSYpzljRg9E+fyFzBaTd1ZVWZYekmnUgkbfliP6o51
 eh5oa2PsAXbxYS0r3a4GWfU4Ko+0McLclli4p5ncvIaHY0wZLPt58LuWP9HcXXL1OADvtO3gQHD
 LqocY2zS5gqzrkWw6b4oNvGm9Eqx0GzU7u1pYg79LevZ07t3JKi97IJJ2ACodEQEBudGVvs6LaG
 PVClcOgyRWWEzREVIHpqe8QsIqRfBz1n9r4dCphzl2gTF+Xbb+OhFWODnWL4AlI1pV1wIliHbYa
 hsDPCQ1qMFCZ3Q8soRDABp9L4N+CHuQDbVwFEKy34FVT+Z3jtrhNOsq+k89Cufpd37bktKPgLhp
 gIET46ipJH57t4CJ0N5xotF8wRPlCoYoOF9DYL3vnkp7ePFuu4umdZUvV9Wn0HZVQEL0lLNPTD3
 oHg2taUAXU94KzTRPOQ==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2506c5 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=Yp3SuMTfTe4RQKdpiVsA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: rnNo1yAjaVkK28TtIThArwYqjdpb_OiF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

A single CCI_I2C_WRITE command can only carry up to 11 bytes,
so every i2c write was capped at that size via i2c max_write
quirk.

CCI v1.2 introduces burst mode support, where consecutive
write commands (marked as burst) run back-to-back as a single
transfer.

Use this in cci_i2c_write() to allow longer writes across the
whole queue instead of a single command's payload, and raise
max_write_len accordingly for every CCI revision that supports
burst mode.

unlock/lock commands are required to ensure the commands for
a given transfer are executed atomically.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 43 +++++++++++++++++++++++++++++++--------
 1 file changed, 34 insertions(+), 9 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 5d35c2edff2ab58bbe8d76809c04b3b0442d1ad0..96c8d86467c99674b39030f3efde2235dce83d11 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -83,18 +83,30 @@
 #define CCI_IRQ_STATUS_0_I2C_M1_ERROR		0x60ee6000
 
 #define CCI_TIMEOUT	(msecs_to_jiffies(100))
+#define CCI_XFER_TIMEOUT (msecs_to_jiffies(500)) /* Sized for the worst case */
+
 #define NUM_MASTERS	2
 #define NUM_QUEUES	2
 
 #define CCI_I2C_SET_PARAM	1
+#define CCI_I2C_LOCK		6
+#define CCI_I2C_UNLOCK		7
 #define CCI_I2C_REPORT		8
 #define CCI_I2C_WRITE		9
 #define CCI_I2C_READ		10
 
+#define CCI_I2C_REPORT_IRQ_EN	BIT(8)
+
 #define CCI_I2C_WRITE_WC	3
+#define CCI_I2C_WRITE_MAX_LEN	(CCI_I2C_WRITE_WC * sizeof(u32) - 1)
 #define CCI_I2C_WRITE_NWORDS(len) DIV_ROUND_UP((len) + 1, sizeof(u32))
+#define CCI_I2C_WRITE_BURST	0xf
+#define CCI_I2C_BURST_OVERHEAD	4 /* LOCK + SET_PARAM + UNLOCK + REPORT */
 
-#define CCI_I2C_REPORT_IRQ_EN	BIT(8)
+/* Largest write that can be bursted through a queue of @qsize words */
+#define CCI_I2C_BURST_MAX_LEN(qsize)					\
+	(((qsize) - CCI_I2C_BURST_OVERHEAD) / CCI_I2C_WRITE_WC *	\
+	 CCI_I2C_WRITE_MAX_LEN)
 
 enum {
 	I2C_MODE_STANDARD,
@@ -436,7 +448,7 @@ static int cci_run_queue(struct cci *cci, u8 master, u8 queue)
 	writel(val, cci->base + CCI_QUEUE_START);
 
 	if (!wait_for_completion_timeout(&cci->master[master].irq_complete,
-					 CCI_TIMEOUT)) {
+					 CCI_XFER_TIMEOUT)) {
 		dev_err(cci->dev, "master %d queue %d timeout\n",
 			master, queue);
 		cci_reset(cci);
@@ -516,11 +528,11 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	return 0;
 }
 
-static void cci_i2c_load_write(u8 *buf, u16 len, void __iomem *loadq)
+static void cci_i2c_load_write(void __iomem *loadq, u8 *buf, u16 len, bool burst)
 {
 	u8 cmd[CCI_I2C_WRITE_WC * sizeof(u32)] __aligned(sizeof(u32)) = { };
 
-	cmd[0] = CCI_I2C_WRITE | len << 4;
+	cmd[0] = CCI_I2C_WRITE | (burst ? CCI_I2C_WRITE_BURST : len) << 4;
 	memcpy(cmd + 1, buf, len);
 	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
 }
@@ -529,6 +541,7 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 			 u16 addr, u8 *buf, u16 len)
 {
 	void __iomem *loadq = cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, QUEUE_0);
+	bool burst = len > CCI_I2C_WRITE_MAX_LEN;
 	int ret;
 	u32 val;
 
@@ -546,10 +559,22 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 	if (ret < 0)
 		return ret;
 
+	if (burst)
+		writel(CCI_I2C_LOCK, loadq);
+
 	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
 	writel(val, loadq);
 
-	cci_i2c_load_write(buf, len, loadq);
+	do {
+		u16 to_write = min_t(u16, len, CCI_I2C_WRITE_MAX_LEN);
+
+		len -= to_write;
+		cci_i2c_load_write(loadq, buf, to_write, len > 0);
+		buf += to_write;
+	} while (len);
+
+	if (burst)
+		writel(CCI_I2C_UNLOCK, loadq);
 
 	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, loadq);
@@ -719,7 +744,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.max_mode = I2C_MODE_FAST_PLUS,
 		.queue_size = { 64, 16 },
 		.quirks = {
-			.max_write_len = 11,
+			.max_write_len = CCI_I2C_BURST_MAX_LEN(64),
 			.max_read_len = 12,
 		},
 	},
@@ -728,7 +753,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.max_mode = I2C_MODE_FAST_PLUS,
 		.queue_size = { 128, 32 },
 		.quirks = {
-			.max_write_len = 11,
+			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
 			.max_read_len = 12,
 		},
 	},
@@ -737,7 +762,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.max_mode = I2C_MODE_FAST_PLUS,
 		.queue_size = { 128, 32 },
 		.quirks = {
-			.max_write_len = 11,
+			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
 			.max_read_len = 12,
 		},
 	},
@@ -746,7 +771,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.max_mode = I2C_MODE_FAST_PLUS,
 		.queue_size = { 1024, 32 },
 		.quirks = {
-			.max_write_len = 11,
+			.max_write_len = CCI_I2C_BURST_MAX_LEN(1024),
 			.max_read_len = 12,
 		},
 	},

-- 
2.34.1

