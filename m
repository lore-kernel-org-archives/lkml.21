Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906034;
	b=mfQJI0K2k5jbOO+qVYs6V4wVJuFReTsKqFwV2eSEJELQFRRS8zFrUwPsTn6aFw4eoS3x
	 bjHA/Dwpf7mTyz88yElvI7tBLobP0k6U/cvmkEIoesJZIXm/nWh7LJWOmUvjG56JCp3l1
	 PLCdP85CHxR6zCo02dJ0zqbMlr5IpwXBwaXOLhQKtCGE8971jTwhzkoQrMOsXBKFcE4Sz
	 oeorJNr3H7olllIMahqSOwDeKkX1xBlxpYGl0IOf3uYy/mqkKrxw1ifZocI9kS4/Cq9VD
	 5re++CUKU7HetO0okDSY9OYqzbRBinxUmHpboaNkuNTqi8O1Sx3gvGQNY/uLr0qjEJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906034;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nFEtk9zpXAoLov8Ao0+2z1sIePNryUcXJ4NBEPPld3o=;
	b=eZf7bdha+koo5VmKL34+bW+H/NM6+3EylanemCPgbfqW1Tmv5b/FPSHm0fJbzILkCi8y
	 xfwD/f7QvFP2bMFaqE1ujs3I3j5jvkuHEdvXkmhZVvy58kA/PmzXZdcqzWmAvpVzMrXnz
	 bUGegmlOfeGqKx+DK6ZQN41ojJx7Afr4JMwx+puXmOGhLDynzWmGUXf/ZPH1v3/tXo855
	 RL/UTalpVf5qa0ZGJYQCPvYUxJJtv3fD7ayfZQPRCm3YrJAH9CoDUJMV1QdKCEW2i8SZD
	 PsIOYlK+0eu95ljU7CWE1lV4upQctE5RDpv+P0uq92lKaHVgC6lTFCWlN4erHn2jlig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="P4uVlg/u";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a32C2rMD;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00BA7606A6A0
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00BA7606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P4uVlg/u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a32C2rMD
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA6nadT2749071
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:33:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nFEtk9zpXAoLov8Ao0+2z1sIePNryUcXJ4NBEPPld3o=; b=P4uVlg/uG4XCq+Ae
	8K5kp1s5c3rqjzPZBbKj0Uxj1XSO9shHl4HSzr27N9WY+ajUAXlvcgfLjME04CKe
	oh0mr1J15hJ77xCTeQmrHpDdoFw9scFjo9VLOeUjUUhKjO4ai+UzwlyU6/RukTM2
	cPXUiRWOi0IEVqj1NzXycHMUb+rGgcsLFkhepZxmIGccYylqbQW2ZeDq4hlkoJaK
	m963pJvAVw8poIRHbSO4PAGjGPmTN1HDE52x+cQKE4ccDhyUE7TuC6l/JxTfXZEz
	mU9Klt/hUA35Wgto2qlyyJwlFGZMNqWpHAA39tMuqR2g4RupKC8mR4d1zGwL5pXB
	YPXdAw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bc6ab-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:33:53 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5363763b556so10179441cf.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906032; x=1797510832; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nFEtk9zpXAoLov8Ao0+2z1sIePNryUcXJ4NBEPPld3o=;
        b=a32C2rMDOdIgnhFBX881xSi/q9cOdJ6zUE2C8sOjt1MGOacOplSfPfWnO6vZtiyVSL
         MjezHJzEi1mIfXwu7rb7rrcNv5kIqiBLtAulffsUYgj/Qy+4y+7zzvor5yvoRF2nN4Cn
         dPOntF74em/rlGsabi14AsPflqNI4bCtsiBgOcvLLPkF2XYoBHHVxOdc5LNmHdfhxIyB
         Ot/3l3OFZ1/CmFgaMkQVTjRIkssaFM+BzZQeNNejcbtvANJgr697f1mvaGwPaHTzzp5N
         7c+6ygNF0Ea56QSdyL/QAfg4inHI7Qj2m05uwZJEj8DnvpIAnp6Z30wbeoFcuB//CdH0
         7gEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906032; x=1797510832;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nFEtk9zpXAoLov8Ao0+2z1sIePNryUcXJ4NBEPPld3o=;
        b=XqwLtH4ZEjuVEUxSnR6b5B8t/AIT2qxl4futc7CXx/XXtQrfkpiCVpn/oNJJaPnruc
         UiN1kMhC9hEiNBJuTWBs/y7ad8SN9GlDGXpwtJ+9Y5TNKTLdhXPjuVq7M41NTy3oxIif
         SJFfIVVAg/lG3is0xnYrL1hRuOcP4o2dRHh//YtRIU5xURDQ3geDuOdb6DBq5hMiUQJp
         i/fp4g0Um/APdVBB+KKfzSmjE+9E1cyzENMgY5bEQwJ752qlPS4Timr0Dh1NdHw8H8E7
         Ds8Vi0DNKxytD34A+EFVXGLN/OcxSmJN159W4OUeUWI/bi/r71FINXTnBeA7aIE+r25O
         12Zg==
X-Forwarded-Encrypted: i=1; AL+hErGCuXJ20ydMLt/y4Gcv2Kr3cbWr9CKcFteeS6jA2tG5Ag3q8M5EJF47uFV0uLeoXJ55tDF3eBVQUdqD1cg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/4tkWO37AfVgcR0+9Bb9mAhkmQkZuCfCI6vT6MlgtQkGnnp0AY
	mgICCKjh8RypJH1FtGBxtZeA5pac6R+xjuadLyEo43HMdTGQRmpxR78d+j6jv4amli33TwLlnCf
	F563rgB+ni+rKxknj3Ixht25XHMbu3mgUp7t1lU1OFu8+qhaD1d4TzCgEuQjdgtA4G1s=
X-Gm-Gg: AZFdTZf1rnyu1w78Oc6FYInohufmWJSH9lyQ7qve4lBN6uxAidR07rT50gXiyGqNQvi
	fyjndZOGEeyfJD9Q8Vk93kgJBefZbTnVVh97HvwtC2k1JncKg8Wt7ASIHl2DP5dLcfA08R6VJc3
	zWvNK0NIkKQ8TvXK+aIBD4s+ktSg9Wwa5VT9xbBVX/hEC2K814EOdk/oSBBZSlh+kvL+6r9fL6R
	JgrOAUCJAy+jcFZkw7NL8aCC7jsbgghba+lu4Eslfb3lZEsBxv8CPhFC3N26kN0dn6rkkxsLDR4
	k7BxHJhglFbobcB8pJDDWVP7jTdrNIeyDKq+a0AFDbnlNZ7qsCxEJNQuVrsRV8+vel4jo3RZy4v
	bJxDc5p7p+vrtR5NFF0ymtYjb+M9BAKh1k8sgqAsJIPPgSUS5Hhsz4cVJQPIz+Lv7MIBGlniqvF
	XdMLQQXFbzLnmVDNE+dmCNRmNHrXPVh3p9W1kCJ21Gqu1UEdiGpl1twPFzCoiuUt8+4ZXxl95F0
	/542AjhQL6jZW+iaOyHS+MhGBts
X-Received: by 2002:ac8:5747:0:b0:55d:1db7:3ef2 with SMTP id d75a77b69052e-55e7da8a464mr81915901cf.60.1796906032167;
        Thu, 10 Dec 2026 04:33:52 -0800 (PST)
X-Received: by 2002:ac8:5747:0:b0:55d:1db7:3ef2 with SMTP id d75a77b69052e-55e7da8a464mr81915381cf.60.1796906031641;
        Thu, 10 Dec 2026 04:33:51 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm53704295e9.10.2026.12.10.04.33.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:33:50 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:33:45 +0100
Subject: [PATCH v9 5/7] i2c: qcom-cci: Add burst write support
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
Message-Id: <20261210-cci-imp-v9-5-2c876d45ebe9@oss.qualcomm.com>
References: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
In-Reply-To: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXwMfEqNLiYeEA
 nIaOMVJ/d82yZFfEeYoJhc1zTkO/RCRHGzB2ehonuPyQxzcOlxe6evg8gXxsgTfLW7j/HTeFRoq
 pOReD2BuyZmcSek75cFXp55GgaGBt2Q=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a9c31 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=Yp3SuMTfTe4RQKdpiVsA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: 4I0oTaD687JOPtRSKN5mMDWvCXh_od-f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXz3TbU6EZGORF
 xy9W5bkwAWQFYsWfkuKrQYSkNCcUjoNlzhZM0haXZ7SlBjBPx5sG9CgANVLjy8ciUjVWwYiQrgI
 JCQMhUgLZ6U09wA02Ca0I/tbjPNn1Zz9UlA017OKsNSjvF62xE2/KBYo/v0I7BbOEZNmr++hTp2
 RA4FC+UV4/VfMsHHBXOt+iYjzP0wkXkVCGQRbvJy57TAEX+ugOl1AKF6qbkIzSm8G7TLd0c3gjf
 ayp97hmCpYESl59XmVEHWi2qGAmehFyNYwMZGoplC0wNTC3YlbwAanPZ5t2YSfA4vhmxKeGmXOt
 WQOzOuzHQGIxjMe1QUs8/JpuOgqhCfOtU5bO1yCzwH7/YHn32Ncucuz2P43Hl48QxO2/tktmYnB
 ADCrSWR/YWrVF3qgJfJ8HUlTPFJAS93/aDSCTeRt7S96B66GsNVNz9oZke4pb/VZJ2zhqCfb4zq
 hLH3i+v8EfRL8TY88BA==
X-Proofpoint-ORIG-GUID: 4I0oTaD687JOPtRSKN5mMDWvCXh_od-f
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100049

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
index 46eed2d85f1b3e73a5e07a872dd7de9c6c239136..188847b853c42674c662f07b3822ae7fb2781cfb 100644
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

