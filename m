Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657534;
	b=ipkDxwqrautw7qMTX4KKdmFwzVx3IRCCMvajnLxZ9bYn1DZPevvwzwFwfZz+k7/xw5RJ
	 YlecmZdrGF5LkTRgVDHrN2RzJT8YH57s0U3DitDZNKefmFJpkb/wPL8ZReBKYlQsHeDEF
	 a5rsA/69+MLyyxBMSjd73ZLJMPsRYX5IkfEhpd3LYXdOk/3Kzzb56+EhCT60nvgSEIUKV
	 oERbu07iZCPy/8h7PBPAImv8vdULfOBj8c/6I58ELBF1HDmfaXN2tiS2l4zHNEdZJxRt5
	 0C5WAdkBaF5cCKh5LQc1aHS3lsaqFiUiegr+Orw/YUU0QqBcDBvQhw2YSPHkH2nKRdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657534;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aE+Sve2V2Fpw0rWnIgTOReXM0IJGVGsFxCINv7IMce0=;
	b=LLvw6HBZIyxsDrp1Pag/BnESjzfl50B4/sspVdbECrV5C8RRnEvVAzqX1RSlVWRPCHvP
	 7cCu/Hl6r0PQ2o5sU2dzWX5ZxWVnAQnMyovz3spV8G19aJtvwfgoeQN2eF5AGorX3infU
	 Z00DheKbzYuFi2YnQZkIiLtuOQkd4z68bFq5px8iw3p6ZSHEpneY0FLyGI5JhqrTPBCak
	 rU3F2nZeuqI/yngz/aKOqi1FHTRSdYh8cENmbLlbj5RpNR3VQ2nvQqe7hSzDy+CKaHKuM
	 Ru9tccLOBkA0YJd1PV8Sv/bU59CKBaH9O5DYvNgYNT8uCEVKdUX2s0j0/hBIhdqzHmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fc6vkwls;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AkIyGyeB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E706F606A6A5
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:32:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E706F606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fc6vkwls;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AkIyGyeB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FUwXT4028423
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 15:32:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aE+Sve2V2Fpw0rWnIgTOReXM0IJGVGsFxCINv7IMce0=; b=fc6vkwlshSf8Lrpg
	sh7p0f5CgkRoehV2k4/QrRvvsma8v9mpTYfYyooIl9N08bySrH0xyW2Ezy81YdUr
	UZvCjwJa84/xzg8hVjDx18TqmjY1cvVK5kf2vDWL0kK3QJVlZkcfvMk93zptnGeZ
	2ysFhtOfCDGrUwsZQfQUgb+E65dj94VI5iPsWYd9VM9xk5bB4j5GGIVLcqxMtimO
	Nttq54pLw5a97VT7NBmIe91GVLTSLKmvK6ByFsU+2R+3tRnX/tBpxrzatTMT7zV7
	b/4PjP9P0YRv1MbnWZgTTIRh+obsHadtNfG8KT0YVgPI9IC3/6pc3icMtGVhx59a
	zdhDLg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e8p2b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:32:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93909014c85so632233385a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:32:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657532; x=1797262332; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aE+Sve2V2Fpw0rWnIgTOReXM0IJGVGsFxCINv7IMce0=;
        b=AkIyGyeBpdkxMxLjSHEJFlHA7jSp+tofChmiZdFIwV8NBz56bCpb+G1uE9DKHETN2J
         6F5sMX8XnX5Psi7y804R5EuIhYqik7PINThtr75SVcq7S6nXCrmI8qrwgFtExJn/dRq4
         MW4z0jvUcYwLLUYX3Hjlgzb9qEwCJdituvaf+iIpMdNfi2NQu4if2zTpd/YvABm1e/kW
         DPZIJP6HxsZQ3UXtM4471/cUZIlVipzGh/qLq9lEPWbJOdWJmroI6XG/YHB4LMZ7v3KU
         HRCPwNAGOr8ATFCxgbWFn/njRCztfuGZfNHRCY0o6KSAglK0n2Y3ym1ny7t1Bz0CX5SF
         OVXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657532; x=1797262332;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aE+Sve2V2Fpw0rWnIgTOReXM0IJGVGsFxCINv7IMce0=;
        b=Z9tph4wOFaRb34Aa+EnyFSH+3mqVnaPRFhdVcXeVN61BSAezLR/VasA67Gq3qgrRND
         suk1u70N+CIOMeoOL6EqDHWjilOvedFuLawmAd+iPZqC9c5Xc4hxilWrA0ctRt6X3Bkr
         V5YhONBsSOAvs2Q10wLf6kcW2cSfJe6X3jCmasAh3zalFOCtGcFlF+tcVQqrEpZZzyI3
         yGVCNrGMLzAY1jTYd7Gbx1QFgx0m4Za00prSnuUh46c9+PJGCcVGClcqDnfoVBmlOjTm
         Z4yaYHDXnaarOLO8ove1lsKNEMCML6F6voLRaLswXqyWElZPKhwz7gW3tC9w1PDTFA14
         U+9Q==
X-Forwarded-Encrypted: i=1; AL+hErEd/VFJW4IPxzVsrc2IrJi3QphbtqPN2ECnv+1Lx70LyCPp9Z3Y5knS+Zw2V2Ln4ID4lQOYFWdGVyrIMjw=@vger.kernel.org
X-Gm-Message-State: APuU4Z90fuu7Nb7queyR+vF8cbGptPNTlCRWpihI+6+5ff11OasykO6m
	MmRL60CrGQypzI2NsCjb1dPCd2F2hjqMkX6mOJCTkyL9Wbh3AAbNc14D6OOOcXQoco6mgqZbHy4
	OAa9xG5ebthV4tQR2dgev06nHZ6U7C9YujP9A2oKnO5wtZYqEht3FRfR/uH2wr4tR1Mk=
X-Gm-Gg: AZFdTZeK2+Oo90B43iMcm6nNUNsJNjXI58pnFiTcUnb6FVpM90FS7UX28QcZ73Ra7Ny
	xByWgrcqNiU81luJnyuCg5q9XmmnQC9M9bvH4SkCFq+V0QA2Wa0AMYatnBP0DNGQZHHxZkoUE+Z
	6fk1ZxLmiAbvI0iUHzGbMQyJJmSuKXJwPXAi01Oktr4cME2kxuDfjxR3Bea+KuRx5z8sx8C3wbI
	xWnemGNRPT+cHSW2FLRDBhEkIsToT/SNj/ZO2O+sLgS/pO2dySi1fe4BfnsgYt9YYJkYzPNQocM
	MAEbZ0kB9P17eH/UA04+oZSm1G91V6rertHGxqZ9nohJKQ0fyoJ9dzfNineoRuyKMcSE1qyAXQ4
	wMJb6sU+AzSULfeFWidNeNrW0Q8iLN1/TUyVnN91hSUIiQfpx+yjlNqe0B8CR5garlbNWHnCWOV
	qe3WLzloodAgRVBmNQVHSyGrG7uUlcVG9uOPlvgyV+cj+c1E/ycqnqHSzSwanIK7Vaq44BoZdhC
	Es2FOK8v0M3Nsxb48+jhCE5z7+g
X-Received: by 2002:a05:620a:4413:b0:949:6fd4:354f with SMTP id af79cd13be357-94a827d7799mr1625424185a.18.1796657531953;
        Mon, 07 Dec 2026 07:32:11 -0800 (PST)
X-Received: by 2002:a05:620a:4413:b0:949:6fd4:354f with SMTP id af79cd13be357-94a827d7799mr1625414685a.18.1796657531267;
        Mon, 07 Dec 2026 07:32:11 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:44f0:75fc:4e29:8379])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm407962345e9.8.2026.12.07.07.32.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:10 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:32:06 +0100
Subject: [PATCH v7 4/7] i2c: qcom-cci: Add burst write support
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
Message-Id: <20261207-cci-imp-v7-4-7a2f2752758f@oss.qualcomm.com>
References: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
In-Reply-To: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: 6P7_RWie0XoTxnLfhAzvcGR2ZVl7ZgHy
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16d17d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Yp3SuMTfTe4RQKdpiVsA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX3QTKiCfnjMkj
 GMhVPveEI9DVSFKLwp87t30KchfztK8gft7/tUS+vp6AF0syuPLOzXvl/Ae8MzLaXFQcwxVcJLI
 nUBFQSOQ23YpvOcuaFMicfmtPc5IjMlDGjXyC97afpaz0MULgb18Kwx2670FGZNuiH3/pb2LsGm
 WVj+gCUi690QoCbKn20GI6vDYvx6wH/MJZ6kqS7J8ytx1j+n9BnHBlGHDlu84kczGzn4E+ajC/0
 vU9LU3dpcWDz9MuRx7gskUDtP9QibrIPA7PZranH9XoY99cZSy28gAx5aO/JExYRVtkeRUWW4gR
 /DFxdBQVm2mtBAxaAD6cOTOoYFfKdEgKKgGstt3gNh1IeAo4Ba/vekks6gfF/rSdO/4Q+FHShWz
 bWImYdfWVgqs8plA4GzbgxPBULaAifWQnFc3GI8hdxoiUan/EOKle76gXoAix32AyoqG6AMBHDk
 7FgOZu3oqHlW0Zl0oDg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX/oREUS+4APGV
 G8iJjG0D1S2LmL81sHPOUXi/GDOsGtr4Mg3KVm8KIOZ9gJoRCACVaXtWqT1urZJIw5EB6slQT3F
 y05qpv20jGxqLDAojd7sLKA4GE4lHiI=
X-Proofpoint-GUID: 6P7_RWie0XoTxnLfhAzvcGR2ZVl7ZgHy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051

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
index 97827257697cbcfd7ddee94def4ad88bdbfd6acf..e7c8a3969319a6df95450074172d33c2ed9358a7 100644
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
 	u32 cmd[CCI_I2C_WRITE_WC] = { };
 
-	cmd[0] = CCI_I2C_WRITE | len << 4;
+	cmd[0] = CCI_I2C_WRITE | (burst ? CCI_I2C_WRITE_BURST : len) << 4;
 	memcpy((u8 *)cmd + 1, buf, len);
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

