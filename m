Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657538;
	b=0IguGAgCIBniZ6s3j8JhMyBYvNZ9uNX0f4Y/1lK8pE2I/C146CkTPUH7ngHcRWMZ1Q7Y
	 YF8HfSo4eh+nIJ9jSRMgLSiWy+Almo/Krj7T7ALkUiDYXbxU4mhZpJFoZoVZJr/Rx74J9
	 kM5lAQg5Z7ecay39PxT+QPPMTL+DdB8CCpwGKKVBAq3FMzA/AmgUOH/Jx5jIPc9FC1fSR
	 JbXbN4u2Xh+kzuxtkJuoqjQErvYEBHIC+UMlQ7T4F2WDfJKgmWQ9aoE5RgnbcvW8p9QU7
	 1IOXDX4hCN/8e0CaiK/VrP+ObQsE/sYz7zMbdkWQBCXfwwK+CGWLmEUKLVtk504eFSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657538;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/qIbEHBU3A5mgTLKKJ5f1R4lY2a7WCGnI5Jwuqb8cbM=;
	b=U94CYiSWiv95hb58fvWUuhB8Ek/UvjP5zRb/M8avh+xQrq/jknXlKU0IDYMTAnXXhTiR
	 WIuhmiE8QVyQrT+xWuv6v0BGOlF8fWbuqfftTWWCpynJ/w8r7p1mZYa0qWj9omAEc7Hw6
	 UYnQsN1SZvUcc/HZ2YUk3M3SQocZ4xKe0HeYc5pgc2rngNGpRWh06OWOFg2zXo2TIv/gG
	 zNgpEFLo2i0UJy0+WPejhytBtYK/pBt47/oRNNjKCSOJgVNV0aSdP5S8hmI45EV4+kprk
	 pxg0/xMeLPQZw2crCBNolyMFnIJCnbMJzrxkqtViFXDUvxdTrQwif6g9UydertkVqzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqm9T1NK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="hSSe/Zy/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77ADE606A68B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:32:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77ADE606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oqm9T1NK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hSSe/Zy/
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FUwXU4028423
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 15:32:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/qIbEHBU3A5mgTLKKJ5f1R4lY2a7WCGnI5Jwuqb8cbM=; b=oqm9T1NKuH55j3/x
	T5rk6dCdPywNt9F0uHqGzOj0LrbOQyKAmM0dqHdNbZICF+USvDyPWF8KRj2wREx8
	Dot4/Cm+y51BoeAM57gASeP1br/cZZIYEdlIL0xeuKOutLxxW5dwKfC9c7r0U9rR
	7ThnoAO/5hD2LrfrDL89UIMkCcnSmre2sxtwH15to9vSCBKMbTSDP/1g7mq2FN0t
	TMZY/hQ7WUBZmhO1bz+abN6lCtkiwKfopE0gBU11XCBnZTeaMMC9JTuMVUSRur+b
	FRNl0yl5CN+L8qQt4q2RKjNeL+9uimthd0Kox036MPkzspm2ENAgxM5h0RYQGhZy
	+8jhng==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e8p2t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:32:17 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9210357af78so69373776d6.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:32:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657537; x=1797262337; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/qIbEHBU3A5mgTLKKJ5f1R4lY2a7WCGnI5Jwuqb8cbM=;
        b=hSSe/Zy/N0G5mfbPaTwpv4xuk3efOJSxdTy6X2x9YOntlNEyKl4N8geEebzZu3Wn7D
         MuqOaJrXBQzUVJ2fLhXjC7p8eU/HQHT1d36OO0XIPRIEai51ZiIc9PbFIRn5ocoI/ghs
         xKQkwCmBdg1ZCyNlWcsEzpsYQSf9dBnfMTkGfRslWgoGOjRO7S1LTOLLadW+QL54TSwW
         D88NDXFSuayB+1YMtIVUQiqy6sEsk4qvSDYqZA1V3l8mme2Lxur/i6ZVu3r8qfbfhZjP
         /dmFiI9Y5rPI+1gOZtOt4d6gMKua1NwkmGsvu+xu78ZMQtm0GDAGMtFEQW938qd+64Sn
         ApwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657537; x=1797262337;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/qIbEHBU3A5mgTLKKJ5f1R4lY2a7WCGnI5Jwuqb8cbM=;
        b=mLREZXmCeO/81zVV8AcaskkoDDZqzw6EJrZ32iV7lY8x3Xoz6BGDu75C10awz1XDXv
         DuGTkSa5HE4YJUOWzokdEhCxYKMtkN5wPmoFxt1xjxKdzihpLIkEGVdWvjMpWLnnpzdt
         N5+k05w+HezLkn/8d0AfMeZktz8iNUCETMOPTolY5d+sHGQqXWEwGecqn9pUAdm0ms6C
         TpRYWSpXfk5xgQkYiEeU8VIAIV+DY7Kvy+0gJil4Sipf/fhnhxyish6PvH7AQpHP5uy1
         KTSSRmT6J7H1VR5qqJIM0NOycPW48RRaC7NroqIecLBCqVLZ0IM122JBzWkEX9bQNT4L
         5Z3g==
X-Forwarded-Encrypted: i=1; AL+hErE5RK4LRB6NysM9AwDukZqlxvtBHUD8Raha86FOPUuzJMPhjnlOSsADWyah5+DJDFtt8FQH2kJ6utn/SNc=@vger.kernel.org
X-Gm-Message-State: APuU4Z9WENgNWiUB5rGXri4FwkA2VCPvObabR0HoLs0l0Z031EuNgrTB
	jtrXT5BDyDxGLS+1FFxmKV4Rxl9ewsLWvTKF6TlHtvEji68cWPAXmdPiHWYH3NT42PkOEJc3bJX
	swdgGkpBSXJeUqMq08T00o7j/8qZnIXV176la1wCTIiZV4+j/xNKW19GEQT7sLi/FR5E=
X-Gm-Gg: AZFdTZeqUjF0TEtgWY+YM3tyVlj+y3pa9Cj+jR01UkYbOYkefkhDAR1nNxmFqrxUMT3
	aaTYseh9t/+u7geC4S7njTUP4PTjGiJ14LTMUJl+PLcCnKWgk34u4fNz5rcjLFO5XjS+KnGT5MN
	jEwCpHdrQEOTHOSOG0+TWOsXXSlLPuVcHa3oncS6jAEd3nXBBkl2hae0mPTnJwkIdi5JH2WLhsH
	uWByFXWF+Ccsm7XHqppbgr0LhzoVRM6OsnsJVAtDJceDtYmHdL26uxaNsa6JZS5JJf1oDEN4Sq6
	qbvotvGSqIRlzIKcRpOqhC0ayXEzBzPjpiBFLYFcpQkcIlad2M/GCkmf9NLn2DNtfqn74zve3bw
	tkvagKKIHGuz0PV9wkjNCQmh4Unvi3/ZpSm9iZ0rX6qBXYuSR8MfiQk33AE7DY3ecKFQOV/iwDr
	pI9y42ICFmBkJoEID7ad0yHY+uXSSF7/qq4ELfjPgUg3hzqrKVP3tbZsolIB34VKzFWjnhPKPsd
	FkZNh5/jK9iGdpwmB9LIJydMGB2
X-Received: by 2002:a05:620a:28d3:b0:949:ca77:6d7a with SMTP id af79cd13be357-94a72355a90mr2118563885a.41.1796657536565;
        Mon, 07 Dec 2026 07:32:16 -0800 (PST)
X-Received: by 2002:a05:620a:28d3:b0:949:ca77:6d7a with SMTP id af79cd13be357-94a72355a90mr2118554685a.41.1796657535880;
        Mon, 07 Dec 2026 07:32:15 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:44f0:75fc:4e29:8379])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm407962345e9.8.2026.12.07.07.32.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:14 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:32:09 +0100
Subject: [PATCH v7 7/7] i2c: qcom-cci: Build command words with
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
Message-Id: <20261207-cci-imp-v7-7-7a2f2752758f@oss.qualcomm.com>
References: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
In-Reply-To: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: MJlwk2xBciybaBTzHANBdL2x53DyUjKz
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16d181 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=aws9h2sAfGIhmysyGwIA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfXxvTXW78Zm2sT
 FL8r8HbkIlsm5FJweH+UMShOLMuSDpx4IAAkLxsy2L6ycn6Q3OM9KjhIEVUc6UALgescct5BsoC
 9Cm+kWDTwTWzaQi1qjj2WDs8rmsRS7jHOM46Pkyh+3uBevlwf7ztM26LuCxdawuXdYv59Jn0MNS
 yKAmROBoVk9ncgxSeI8JUnCGfjAIoWHMPmDrnNozAHAogRPpwHgoAy2sX/esVZQd09hs7CzeJjH
 aybkHU1qqr8KIA+1jmwdXqzCsHHAlpRR50GnTcv+rontC8e7qWEDtiNO19mfsVAik1WIPFLgD2N
 JvrfZM5ix8w4/J4/PQ9SmSAOnX4F6ihuMRo9lh37mJDchrHH9tKXxEyoyCUw7CeecqONtL3XCo/
 sZCkwl/WPI9qXRmQ3OmdWC5+ktW4yzuc9sb6cRNzxrfYfeGfXPiVq2r5UUBejtcnFOJXIpALvrx
 h0HZhoYADFC+DT9sqPA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX7yhO+PoulboC
 ZRpS2IWiMKXSOfz6NY8Gd/xBkOYnGcGZllGfK6MwEdjiq/UN0d1W0eY4vmztPGolX/ri1vivGcf
 E9xWVUrfaPnjtN/kbG82u+6U+7haxc8=
X-Proofpoint-GUID: MJlwk2xBciybaBTzHANBdL2x53DyUjKz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051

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
index 2139eec319dc9e223eb2989f5930ee496767e1c1..071d82c02bfe558c05166a261e3002ec5def1ffa 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -107,6 +107,11 @@
 /* Masters whose waiter the interrupt handler has to wake up */
 #define CCI_WAKEUP_MASTER(m)	BIT(m)
 
+#define CCI_I2C_CMD_OP		GENMASK(3, 0)
+#define CCI_I2C_PARAM_ADDR	GENMASK(10, 4)
+#define CCI_I2C_WRITE_LEN	GENMASK(7, 4)
+#define CCI_I2C_READ_LEN	GENMASK(19, 4)
+
 #define CCI_I2C_SET_PARAM	1
 #define CCI_I2C_LOCK		6
 #define CCI_I2C_UNLOCK		7
@@ -612,7 +617,7 @@ static int cci_validate_queue(struct cci *cci, u8 master, u8 queue)
 	if (!val)
 		return 0;
 
-	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_REPORT) | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
 	return cci_run_queue(cci, master, queue);
@@ -645,10 +650,12 @@ static int cci_i2c_read(struct cci *cci, u16 master,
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
@@ -730,7 +737,8 @@ static void cci_i2c_load_write(void __iomem *loadq, u8 *buf, u16 len, bool burst
 {
 	u32 cmd[CCI_I2C_WRITE_WC] = { };
 
-	cmd[0] = CCI_I2C_WRITE | (burst ? CCI_I2C_WRITE_BURST : len) << 4;
+	cmd[0] = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_WRITE) |
+		 FIELD_PREP(CCI_I2C_WRITE_LEN, burst ? CCI_I2C_WRITE_BURST : len);
 	memcpy((u8 *)cmd + 1, buf, len);
 	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
 }
@@ -758,9 +766,10 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 		return ret;
 
 	if (burst)
-		writel(CCI_I2C_LOCK, loadq);
+		writel(FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_LOCK), loadq);
 
-	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_SET_PARAM) |
+	      FIELD_PREP(CCI_I2C_PARAM_ADDR, addr);
 	writel(val, loadq);
 
 	do {
@@ -772,9 +781,9 @@ static int cci_i2c_write(struct cci *cci, u16 master,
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

