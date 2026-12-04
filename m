Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796379592;
	b=l05wv0noLMxA4o984ZgZmt3d6ph4Eoiknw3spRBlj66BHHejfuavBE72Bp+1NOnVZZ7T
	 xfduzpqSIYst+AqCD7je3vMku1ZCSQEck0SuIzV8jVulVlikyblkT7LxiC/3sJfoA1JTv
	 RzXJxv3ntPvJX6WOaIv7RH5U+XsXsUy7Fh1FiQC2Hrjj/M/RnJE/y36M0EiMA12NhBYR/
	 kg1Nturqm3mapNMcHLfp42GcbtnHpRPeEyol+md9q9qkA2eFj+g2PBc1MGE1fIuB9U1i9
	 8TX8ldw6UEwE9RmNkAzI8qh9GeVh7YMlY1YSi2vsgxNrKqcdiwozuCUsr13adHPcsOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796379592;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SoGeSbAfvT8Kqca/RWaSF6KyAV0tvLPydL8mTTGSg1M=;
	b=oXjKvbjaJXvoled+ZIV+GxRdvzwPs+DhJqZHL/t9q0zEEpj85rJq59sT/LDFPUIL8h9c
	 oKPJIBwEAdlAo795krC4DcrE+Q9IqFVrJxaj1qT6+Z8jhpYAv1WuCUxliL7F3TvmBerkT
	 KKw+dmg5VgUshjYJ+6dQthTBx8BLAtMEg7chf7o6sBdQxXyLFH6sPpBUpi0Pyd7c9rfKf
	 OYOWJcc4YbDYefHEoQPTIKOKAzBIIWAhFJjAlEZbFOINfXC0t4QuFEc23eLVRZlNNwPQN
	 v/X276JHYvndcr6qM/Ey6MEd1QuDOU4yJMxvwprs7zUZ9gNxY1oP2dPJml5qITxpoJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfVEgcur;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCTkBVWa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24762606A6B0
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:19:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24762606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfVEgcur;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FCTkBVWa
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45Gxfh1685918
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 10:19:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SoGeSbAfvT8Kqca/RWaSF6KyAV0tvLPydL8mTTGSg1M=; b=MfVEgcureaXuYwMH
	nb/sHUIbdag8MN8QXULiQwyz4w/MEMOWpg6a9AdjLAhV/pckeb5MBq4DEsyQHVZy
	NuHcy0mbM7OJ3bO24yqdNM6BfBE5/Kzk8v1cBHJuRy/2BzZvJ4Z6S2Je2a6YDb4m
	eCHnuErHi6PrSwy0ndjLgi6skt1t5q3acNBe2R89OSK/2Ksc6WxsSnox9Xpe6S01
	bcmChwi/KnhyWxbwK2PhDYxEXS0u8BOYkeCKLIAhH/cfG4oUNZqMtQvLwsN+Z5lI
	Wi96X1xscv96EVcgVnzJFwKYQQJB85YQI2SiwdfxaUs+omZ8K9tuHg6qy+Z3EQbX
	eCZRKg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7xrw3w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:19:51 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94a75bc3bf3so102278785a.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:19:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796379590; x=1796984390; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SoGeSbAfvT8Kqca/RWaSF6KyAV0tvLPydL8mTTGSg1M=;
        b=FCTkBVWasJLgEkEB8Sq21UWe3Vgz39pLntmmlvOlZ8IVWTGJaaUHrOLMT9YE053ozD
         P4fL6GLR6gVRDV4dWItUK07RhqfOZMcNVOX4Xui3nj5BBsH9uID6Rozop2/QBepif7v7
         Pkcf07RlOmSar4CP+N0wOQ6hl1J+S9LV3SMgtXsLNUHK7HmZq5pJ3NNw+AU5WOCycTai
         VoOzQ6Hz1x9kRMMJHwUEKR+fTYzlkl/iti0X/r8Cge/X3XA3DNbEfA2d00cIdYhLblf5
         16UqmiAQMWRj2LRvJJ/Rl3aK/ukLyuaRixNODt3Ic82HChdOx+qeLzaAyrkW0AtQ7TGI
         COaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796379590; x=1796984390;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SoGeSbAfvT8Kqca/RWaSF6KyAV0tvLPydL8mTTGSg1M=;
        b=cjIlAuXKglVqyTX/I7zRiTwBRjPZIJrzvevIaDyIZlvcV16hq6znGOzp64RwXTsgF4
         d9qhYxF1ZbPxlpJKx3nJ6W42sRue9gtwCP36Vi/n6NB3YyMxC2wjf/wrC3Te5QOV7rAv
         y9+MZXHJQDLv2wSj3HD7kx/akTDLXJUJOUJuATYeUSKQHIZkUpSn5Cmyn9/1yGA47+1r
         hpwBOUrBVZfj316HURAXf+n696vurStySuJBH7UmWnc4/asQw3I/NBhmtXT8nmMZFarC
         U67ysx3j1a/XykcsQbZdjAh+aUaY0t5v+fdD8kUwjpHzviidCQqgV8RIQ3De30alTbsP
         ZgrQ==
X-Forwarded-Encrypted: i=1; AL+hErFNxaHIsasdPL7ZLBpwI9fYasdyiiJneIXaYrLhLyA1YuoNnFcBm/PzrwB0Zwb5qT8K6nSCLUFTPz0HoH8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zTw6nd4f7mj7nGfb7nSMr9EDgYEqQpLaV0ikJo31wdUPFUi4g
	eIJEh9EQ/DVqZBr2J8QjsyFLEn8OnMVZ/IlOok3J1bydb3hvO5m5x6EhxdLuC0mSIOf8saosRiL
	JR8auEcTbHgFyh3V8gqvN3+MVIqyFw+0/QCYu4QgR2+jKufxQvhYn5e0om6f6oPFyqYo=
X-Gm-Gg: AZFdTZc7BCG78ItO5/QXRBUzV5ALQz6wuML/N3H+Wk18S0GqvLEhzDVnJexa1j8CJGx
	xuP4AX5eKtAm/yQUFJenNBpZViP8TNNYSsylwGplRkeRGxn00Q9sCmMQE8koTzx5iMXdeWQDpUB
	K7u+QZClzuAGTwAVBCTVUsCXRWGm87lv2BJmbloG9bZnznmH0wlN+GKiy1gXmJFNJYs8GnnF7wl
	kfFSgKVzNvbcJn+WcA68+q+u5IgU8b94B6pENKDmgIgnqqGWqX1trDobQ+KcQaNJiq5+k2YqC1R
	uetk1W7l4tmAbrIaeoFdZyQpCX5HCmhD4WOffaKLIUufyDGGfoRQZJW9ApZLEz8OxXh2SqUINDs
	1io65VnqakfM7PUyswtolZGmFLbfMabdpaWTt7F9J/NxpRiZ/wxvlp29FBCEwvCsj6AK54Opqk4
	cC398MqJlaexlsk6Z5unt6B/MRk8iuX4+NCKFD5ImDx05n4MWvAKPe4Exb/FNBZxNLnp/sP7+Tn
	hZeMtKL91eBeMVOluFB4l55tPJ9
X-Received: by 2002:a05:620a:2587:b0:93e:8614:bbe7 with SMTP id af79cd13be357-94a82693d71mr204850785a.12.1796379590347;
        Fri, 04 Dec 2026 02:19:50 -0800 (PST)
X-Received: by 2002:a05:620a:2587:b0:93e:8614:bbe7 with SMTP id af79cd13be357-94a82693d71mr204847085a.12.1796379589732;
        Fri, 04 Dec 2026 02:19:49 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:2022:3328:5af7:2b49])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm48049005e9.8.2026.12.04.02.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:19:49 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 04 Dec 2026 11:19:44 +0100
Subject: [PATCH v6 5/7] i2c: qcom-cci: Extend i2c read limits based on CCI
 revision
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
Message-Id: <20261204-cci-imp-v6-5-bed67559c66a@oss.qualcomm.com>
References: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
In-Reply-To: <20261204-cci-imp-v6-0-bed67559c66a@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=Jv1kP84C c=1 sm=1 tr=0 ts=6b1293c7 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=Q-BVT9UuQ3EDAlpGIL8A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 0mcMbhoCTwG85IBf_5avHUzYvgoJwRGF
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfXxaKE1Bd5glxr
 1hg0h22EkhPZeESKUrohK6mSPrKCYUxrFnMJ+Iy9SqOd4odTbOq45bEDSu+OxnK5rzL2v8t1n9u
 np6t4OBDw381PKiLmtSEY5DLorgS5Bb/0V4VwRodt9SYF9GvvrMLOB/VuiEHtGU9UQJvKdrpTUW
 iVT0+ck/3644HhaxFOoPjGk97EiqlwsC1INKfszVF5Tb33WDyJjQ6JjWLzGMIMH1lDiw1/TLdbr
 pfp2n1TbIVnfXbjd5fUFqGCcDZpgFnwoY+s9X9oB7PCyD7b1lgNyMLl5J6f1xI2D6Zf0/G3cer/
 lylk2xVpq6zMsgY4s6W6GU0KBi6lUbtXkmjCVc4lrk7lahp/laRJSXkEauTkfVwODqirR54rscJ
 QcqG0ySJfDZ64zLarWJRVxkSYHYX/VeAbS6L68VOsqLPUmWNpu7q2BDg+ufDjLW/hB7dlEVop+R
 yelglemtNl80idxz2IQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0MCBTYWx0ZWRfXzz/EgKVEcHaG
 24dMT1h9NqWc+gWb8VEbsisxCGY2mAZp3VJMhFinOYtN8Hj2F2wTmWc2+mlfFNjgAbHGExfhJIs
 TlG2q6RzqNAK2JFnz8w1c630mxnCcqI=
X-Proofpoint-GUID: 0mcMbhoCTwG85IBf_5avHUzYvgoJwRGF
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 impostorscore=0 adultscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040040

max_read_len was hardcoded to 12 bytes for all CCI revisions, but
this does not reflect the actual hardware limits. Depending on the
CCI version, the maximum read size is either 14 bytes (16 - 2) or
254 bytes (256 - 2), corresponding to FIFO_SIZE - 2. Two FIFO
bytes are reserved by the hardware, with the first and last bytes
used for metadata such as slave ID/address reporting.

Add CCI_I2C_READ_MAX_LEN macro to derive max_read_len from each
revision's FIFO size instead of hardcoding it and adjust the
values according the hardware revisions.

Improve the FIFO read procedure, read the first word, discard
its ID-echo byte, then drain the remaining words in a plain loop.
Switch to readl_relaxed() for the FIFO reads, since the preceding
wait_for_completion_timeout() already orders them against the
hardware's completion interrupt.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 37 +++++++++++++++++--------------------
 1 file changed, 17 insertions(+), 20 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 6bcb34eb006c8936640f7016c3731cd9a950d8a3..21b9ce23b4f9897c7c42a774f37e61fb10f9cbef 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -108,6 +108,9 @@
 	(((qsize) - CCI_I2C_BURST_OVERHEAD) / CCI_I2C_WRITE_WC *	\
 	 CCI_I2C_WRITE_MAX_LEN)
 
+/* The first and last bytes are reserved - not payload */
+#define CCI_I2C_READ_MAX_LEN(fsize) ((fsize) - 2)
+
 enum {
 	I2C_MODE_STANDARD,
 	I2C_MODE_FAST,
@@ -481,7 +484,6 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	u32 val, words_read, words_exp;
 	u8 queue = QUEUE_1;
 	int i, index = 0, ret;
-	bool first = true;
 
 	/*
 	 * Call validate queue to make sure queue is empty before starting.
@@ -509,21 +511,16 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 		return -EIO;
 	}
 
-	do {
-		val = readl(cci->base + CCI_I2C_Mm_READ_DATA(master));
-
-		for (i = 0; i < 4 && index < len; i++) {
-			if (first) {
-				/* The LS byte of this register represents the
-				 * first byte read from the slave during a read
-				 * access.
-				 */
-				first = false;
-				continue;
-			}
+	/* The first byte of the read is the slave ID echo, not payload */
+	val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
+	for (i = 1; i < 4 && index < len; i++)
+		buf[index++] = (val >> (i * 8)) & 0xff;
+
+	while (--words_read) {
+		val = readl_relaxed(cci->base + CCI_I2C_Mm_READ_DATA(master));
+		for (i = 0; i < 4 && index < len; i++)
 			buf[index++] = (val >> (i * 8)) & 0xff;
-		}
-	} while (--words_read);
+	}
 
 	return 0;
 }
@@ -736,7 +733,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 64, 16 },
 		.quirks = {
 			.max_write_len = 10,
-			.max_read_len = 12,
+			.max_read_len = CCI_I2C_READ_MAX_LEN(16),
 		},
 	},
 	{
@@ -745,7 +742,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 64, 16 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(64),
-			.max_read_len = 12,
+			.max_read_len = CCI_I2C_READ_MAX_LEN(16),
 		},
 	},
 	{
@@ -754,7 +751,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 128, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
-			.max_read_len = 12,
+			.max_read_len = CCI_I2C_READ_MAX_LEN(16),
 		},
 	},
 	{
@@ -763,7 +760,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 128, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(128),
-			.max_read_len = 12,
+			.max_read_len = CCI_I2C_READ_MAX_LEN(256),
 		},
 	},
 	{
@@ -772,7 +769,7 @@ static const struct cci_data cci_hw_catalog[] = {
 		.queue_size = { 1024, 32 },
 		.quirks = {
 			.max_write_len = CCI_I2C_BURST_MAX_LEN(1024),
-			.max_read_len = 12,
+			.max_read_len = CCI_I2C_READ_MAX_LEN(256),
 		},
 	},
 };

-- 
2.34.1

