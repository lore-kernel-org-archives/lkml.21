Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828013;
	b=xkRfR+XNndCGRvJI7NP9PHnK+sku8JGXMkigkNTqCGUMAFuWysRyNJvXEgC0uGw63VV3
	 IQnMV07DlhxrW1gs0P62oonKEFwbP34w06KFgTRKa1T8YNNoAf0wvXLTwmaHb85IqFdis
	 +v0Pq8MeBff7k6ESeGkVAxLcbYN/9Hf4yURMpzsUpT5E4YYq9ia9Yr4epToFCvsHDGGdQ
	 dPuFmDn3xSy3z3ogyCSHmFiNTrl1n5SLcUqKnulgPDrkaMa06BMuOZ593pd2HVBBkIDt7
	 Gh4ikRYF0Qj0umABPVAv/rxI0sgNEK63kn30/dmkKcglMpyiBnorUzPqbsEt8FlU26A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828013;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=oBJ3M6Wl3vO/3cg20DtpBoHspO17iX9qgfU9bA+rqtU=;
	b=4B75R8hjLef1/qcJFO9OXYa0lQJHDs6Ek8icIyzgVJTb6WkEHGPMY8ZVZEL/3Zc6zOMB
	 hMLBUsxSwF7lPb53AlDMRArx68fU7+bQHO+QiHKPSNxjob2K2upj1tDxnY64+fGALITAz
	 DydVes8T3Ve5468VUq9meD1qwd7Sk0DRfPrxP1LpkGfa2e0ud9oTUuExfyJD3/uZ5CUv6
	 8n1gkmqbALd92pJ2w9QN18MbydJ7MAGwy5GtQc0sCMJPD94yUgNEIZ2w44Rx+B0JY8N6y
	 Pws7rZHZp/M9Zp8brXQYaew/Osf80gAmNAZ7Gif7ZbLf7v5qQXq4fzVN44gvMtZsshw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRbs2uL9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="e//PU3jo";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F7E606D0B4
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:53:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44F7E606D0B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nRbs2uL9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e//PU3jo
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Ee9321658948
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:53:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	oBJ3M6Wl3vO/3cg20DtpBoHspO17iX9qgfU9bA+rqtU=; b=nRbs2uL9+YbWbnpL
	+RcP7p3uJamYd0n7hg9mNgLb2izyzFqGNTgJw2AivWL69PJ+xGd+hnzTZAg5IsS5
	AAiUjC/LneSiTgPL6m7aLDkoS8Bt5114i++JUXHYobDU6/asGN3bSOhNQLOFZ8z3
	fIrw4uQRQ+Ty7oCSFUKcEp4Xor5bSJP+tsVDe8PW8hw9zDu/uZSPEOCEXTtq2glG
	KA/N/N12IBam63B1ZZgNOAUhE54ogTETYaGXJdkmbmsacGYewIcPRB+duiXZ/ER3
	MQI6j/aKLbmeNgIt1bPOksR6fkAv2nbtIUxxF6VnP3e8wuWVxNdc5ewYLvWGmPBT
	C+U8aw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv81yx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:53:32 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5363b06bcb2so20777141cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:53:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828012; x=1797432812; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oBJ3M6Wl3vO/3cg20DtpBoHspO17iX9qgfU9bA+rqtU=;
        b=e//PU3jo5IzNtIo8hydp2arVl/ISKtUlxfBDbXEm06BPDfkzJP9dMM59nx4hLIj8qP
         F1LiDl1wfEZnc6h/KTQoDZxBO1+ORwjhuIVcNmfsZ7DbUf5DVAbcsdchZE/eC0dB5V0m
         Ak50FpCFJD+WTgTfoREyRSKoMyg+CcqEGJ4rhqboD0W0k2+REX26nHK1PbxEAXUdwVNZ
         aZ9QwodxnhIa57XN/OVusKkSDCXDsoGwDMhNYatCHJl+vuW4PF21ZnL3trYM9IZbCXQ0
         lhuf/PntpvPRT9y6XBbRP6NuKL6pjv+J1rEVik+pgQRlaeOgz8bMijXp4BvXyx+iNOu0
         BTTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828012; x=1797432812;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oBJ3M6Wl3vO/3cg20DtpBoHspO17iX9qgfU9bA+rqtU=;
        b=YLsb2kIfWF3mtwn/9IpYwxSwsbd4veQnbOo+BEFA2gKPu0OeJ/LbJ8KWEf+7e8G1VJ
         BJlbFQwLaNMDDxj4uFrz5BXaGPdWbWVLNraWW0wt96RBWvXwiO4XZsb482IZchJP3KCK
         psiVYFLx+bc256sRHQJ6qFrFlqILKVtsH6ecHhqFmeERcIzJBmh/+cGK1JRn8WPN+rSk
         r9oRz+7U7ltvMpkId7QNtIt5TaGOzMyQHmhzQcgOqP/vVZh7Vy4uGRmX4kWj7cZDbhm3
         YC+6mSeGdZ6c3tRqr8bc9HJNZbpkTRPgzcFze7Xp285jziwGr0Q7dAlvb4ESCmHlujfS
         ljlw==
X-Forwarded-Encrypted: i=1; AL+hErHs9CZ7P4Gx0KO0VoLrkjjpqI5B/7/zKDO2vll3uPQxMqORqlUzWmGxAbdwkzm7IVKUptiaXndUNVyAWLo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9umzF03u1n4T/fGItSTrQHnGblR1HC6brV0lO84Zt/BKObzlkf
	LuFQi3m7U6GRSsrL+DwVEeuMklvjKMUfml6n0yoebDxTVcLrK+xe3XXXbhMCmBIUOUnPM8hXj9v
	sUnHpjaljlH4tbj+/ZKoIcI1xsSDhC8g7icKTG/q4Sw+0vVUxYi02ULOUefKx/DxCfxg=
X-Gm-Gg: AZFdTZdIAAgd+OsGFQIdHBcsGBSmU1DYAqguTASi1fME+Xv6mEwH2wEbvRD8YMRlFLH
	HjG38LvvZAB0ORYYgAfgaPfUVZQVwBufQ9mfTddCHA3rX67FGkzJZK6Pf2g+CB7FsKmshgzjIz6
	ZQM5VebZaMc8DkEg6B0wiosLFcW6P1MF3q3Jtq10viND04iRICVAoxlg7N3IuW9JENyILzjw6Cx
	nGU2smAUsT4GNauJKGQFce9xF/x+b5E4wT1wPn07h2/49P4dGCoKS4r8jNicd4ch2XeaNbsHeiv
	1HaiUEE+Ah+aGKjz53cKDOZTRcFxhJMNw44tO3xHP8PunuQGII2h8KxNs4/OePTCgSRYaON2soW
	kTB6BQs2N67j6dJcXx99D7ZYczyyhsz3Q+gKQA+SbSv8Rr8dSm8heBuLl6UOyMACNiFpy5ILU7r
	FGZEbJtC92QIYZv9Q19PvHT52t34VudkHnlyVZB6yNBlevadxK3h3e2MozCFz2xhPh/dl4Fm1q6
	kPVK5yorKLBn9DCEg+GlISEm8IZ
X-Received: by 2002:a05:622a:5c0f:b0:55e:30df:da8d with SMTP id d75a77b69052e-55e7da31134mr38569891cf.35.1796828011426;
        Wed, 09 Dec 2026 06:53:31 -0800 (PST)
X-Received: by 2002:a05:622a:5c0f:b0:55e:30df:da8d with SMTP id d75a77b69052e-55e7da31134mr38569591cf.35.1796828010886;
        Wed, 09 Dec 2026 06:53:30 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm39616375e9.15.2026.12.09.06.53.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:30 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 15:53:22 +0100
Subject: [PATCH v8 8/8] i2c: qcom-cci: Build command words with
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
Message-Id: <20261209-cci-imp-v8-8-4f8457a4e6d3@oss.qualcomm.com>
References: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
In-Reply-To: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX99I6KaSmybGA
 YGBPbe6RasOQUBDUWoaefRG7n5giebl15ndI7dB7XbCEFCC/YG/BWTGJOL6BuETAb64o8c5cKDQ
 SCA/w8Ohf3Lsf1u11Cl15wSyC9TS780=
X-Proofpoint-ORIG-GUID: mriZJLSvVp2ZaCOFBzGOfuwS-GTlvXQc
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b196b6c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=aws9h2sAfGIhmysyGwIA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: mriZJLSvVp2ZaCOFBzGOfuwS-GTlvXQc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX5FZDdQ24lKlx
 b6CrhpGJGl3T7qtbI/4cx9A6piu15vlwLX9P5nqHbS8hH05dxU1QAyrg8Ev94yJzaY1vByrA+Tp
 JZS9vaeqsTzWXw8QxPE1K2zw+0tEWe8Uk9O3TIGRrKxNHeGLcBhhsTddyHSPyF4BPz2Ej8z4B7S
 4K3JXfC4cIrC5OcyyHYh2/ypRDbFzU8rlrqK46QCN+xOaj8pXWxTS1GWasmgoT51r1JjLRsbrP1
 am3SiUwMFp6v88DVxbDrCQ2TTq9Ux+dpGGhvS7Qz6069MCDB0PSN2jMd03KB1W9x2WGSufLPf4W
 gnYXnjjAy5fDJi1apoWVzYb0g6Zjy9FazYtvDeoLg+6vxq0RchDqOTIx7oTTtY28vIaqjXpOGaj
 N+QXvwG3K96h8qJpUoQvqIPR7hUP3GXEAN38L7PZaZ+iqE5fRCDVZ/vhALpY1wn9B1FgTYpLd9G
 femH8CG0tE7LNyepulg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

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
index 64dc676298ccebf2f62a1451f5633c139d89f20c..47d6d20932e06de3ac7ca56e0967bee8667a0d0d 100644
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
@@ -619,7 +624,7 @@ static int cci_validate_queue(struct cci *cci, u8 master, u8 queue)
 	if (!val)
 		return 0;
 
-	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_REPORT) | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
 	return cci_run_queue(cci, master, queue);
@@ -658,10 +663,12 @@ static int cci_i2c_read(struct cci *cci, u16 master,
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
@@ -744,7 +751,8 @@ static void cci_i2c_load_write(void __iomem *loadq, u8 *buf, u16 len, bool burst
 {
 	u8 cmd[CCI_I2C_WRITE_WC * sizeof(u32)] __aligned(sizeof(u32)) = { };
 
-	cmd[0] = CCI_I2C_WRITE | (burst ? CCI_I2C_WRITE_BURST : len) << 4;
+	cmd[0] = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_WRITE) |
+		 FIELD_PREP(CCI_I2C_WRITE_LEN, burst ? CCI_I2C_WRITE_BURST : len);
 	memcpy(cmd + 1, buf, len);
 	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
 }
@@ -772,9 +780,10 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 		return ret;
 
 	if (burst)
-		writel(CCI_I2C_LOCK, loadq);
+		writel(FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_LOCK), loadq);
 
-	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_SET_PARAM) |
+	      FIELD_PREP(CCI_I2C_PARAM_ADDR, addr);
 	writel(val, loadq);
 
 	do {
@@ -786,9 +795,9 @@ static int cci_i2c_write(struct cci *cci, u16 master,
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

