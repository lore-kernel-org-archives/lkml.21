Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796657531;
	b=mx6yh3XKC9rV2zUPtT/nXBCwpZ1s4Pc9WfvaGAKdlZaEUfLcIffe6QLLXvrl/Hx7U4Ut
	 jIrszHfGum/tuQEDQKJpSRRQ+Wbc37L4M5l7smACX4M+G6W7SI6jvZS5xcvrqg/V44sA1
	 MPin/8NAiJM20DwF79qrkzYyxEvl4ZH6JqzG8lt7tf3d+RZfUFx/8/hbThEmxVjvLgMy4
	 OBzwlVlZN52cw3EyjNOaxNeAeQvB8b6TXj2GsSbNlkVOonSCzSbGOrxcjVzBJYrjd45CU
	 oAPQl5iko7qVQLqjIIcaNsbGsB+kORx/D/tH9B1bWuu/6kOw88yeJql/v2Up7a8eB5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796657531;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=lh7AlKIwD3KYc7omCChQ7z05x2EMjpOwFhXXrblTJLw=;
	b=fhmz5ogZapBVBRLTkTK0kSC9wdoKDAA2MzdEbnBY4heqINZMpvkXxUTPO1yQAj5uXSw3
	 ptpL28Wy9As3qHeimxPd1hYVhwiNGH6PwhfwGV91C01ic8QfjJ+hpB29sUA+Ka01RrcwP
	 yO5Mjv3R7S7yj0gyJYhqN7H2H4gfqSkczuyLLtwuZBQfIvFSbB2ky61V6BZylONanmxIX
	 qtl9vwWZ021/47tGy3jz78HksJ+xqFy+lXi/akgHJJM6L/i9iE9pk5nKmirWaYC3htT6g
	 Yniy9iBMpOS0axWjwTIUGQAX/16p/fGgn2Esfu5BmuesWo1ptxhSiC0w0aK5Wj65L7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gboq31tx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Gnwng/Ba";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DCF4606A685
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 15:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DCF4606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gboq31tx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gnwng/Ba
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FVH5N3507344
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 15:32:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lh7AlKIwD3KYc7omCChQ7z05x2EMjpOwFhXXrblTJLw=; b=gboq31txj9KHEmC6
	Txig97sFzf32aSNklMbMYB66oX4WJDglnlS6bCTwMQ5Vai8m41MlR/xQdon2lp/C
	lw8ThWJoY/hSAGxKTuT79haULW3JckFw9uX7GjktvAjTitlgD2JRb4D1Twn8v7sR
	fzAAQYiHR8llRl/Ezo4sEHTuAZteWEdChN4Cdw2dtZBlBC27uSsr3qKtOWGOX0k4
	uxrkmPO9oM0SDCr+PVelGuiqkfbdfat10r1aLr7RQTGRlFKaOtCmWSbk9U/XNWR2
	pG0rx8o6bJksVeTLx8KX2ASXdFtLgvLaN/WVOIrq7qCtKztaN2Llk4FFTI6P44sH
	5NbVZg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduf411g3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:32:08 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94975041698so1022390785a.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 07:32:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796657528; x=1797262328; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lh7AlKIwD3KYc7omCChQ7z05x2EMjpOwFhXXrblTJLw=;
        b=Gnwng/BapGRKGyidkBLav5VjHZdHCKvcIBUNoDk2LgbH3Dxr9fxckbEatr/y1RsM/S
         NnRLrzuvBN63SjImg3e9hOGuY2eFNOkqq8MSQ2N3B6loFxUDX2tJWLwKa78wok7e414P
         Z4SZpnXwW+7QhFio7e0YdD9fQRL6yHYFC4p3Z4NSljryaQNvBn2Y/A2BY8JMOwtXxDHL
         MYQUdoJH1RpKhYqOM4kTgGF7KCVRP7d5N2tce3YdBatDXi3Zpv5lD5X/2ZS3i1lR1eEr
         D6yfJQG+ZomS9t/FnvyjLvpS0JS5+i/aV7O7Xkt4puofg5eNJ1IAm7kExupFDZhdUuxV
         R2Vg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796657528; x=1797262328;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lh7AlKIwD3KYc7omCChQ7z05x2EMjpOwFhXXrblTJLw=;
        b=PeYF0mgT5Ua89eWxkbeH/qqqczn7MtvIrBGGzBQzyrjaM3QXnWylCIuZu5KYW5ZVlh
         gXsFJHS7jPYqjKoDs2cB6Nln8elhGgnlSmn00ppetCJ8meHZ+nAfI2oyM1xyZZl20ppp
         CIBalWIUI/gReGIypio/O89u8fcmr8PtUl89Po00F06ZuTXqcmYhRCOgjHVbAEKdg6pF
         iWcoOkx8CgJFN6KvCwnQz4OBe6D0bIu8ZWKN6dcClJ5GnU3EAgraaSR4mPTJ7Ie3wpg7
         um70RjngTfwisYJP5zeBXuIIz/tzkZv8HM56kqIl6hdiuhuTEVzxqU3xz+dTyBHxz2kV
         x/eg==
X-Forwarded-Encrypted: i=1; AL+hErFxegMFwD74OKI6mfmiYrYWIV9Zg8ajzFZWy1Swrn4e9YmKz/VeJYJM5VA3bpO7w/+Mu8F+LmEBNuQDeL0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9OifFtPcFDB5RB6HMGSFiozOiVIJoct6sgRRkXhJdWteelX6e7
	oJ1DMbVcm2FjkWGDXDR7hORFHpUqDFbSuEX8SG1Bc8eLvyH5TTypNGq8ekxU9OcCwo6BAGrsOcA
	4U7tDTNc+3mCxiFrePIp+LoqgFitH92oserTTq3ZGRH4Ct62CUXxf4sklz5w8yOnVJjg=
X-Gm-Gg: AZFdTZfhK2yq327/hA0VsddpMteT5cTD9Zz+Cm+doqmpwncQ0TPBVH13+2jkPl/wOFD
	YYomWBh4NkVzmzP9YC8DNf81oaavuRhaXBJ319Ot+m8QOXM++29vT14mCCpXJgmA1mVj+WJoVmw
	2lsmoEN4fi6G4UO+mikOvjl6oVSRIZzSsusCtckxR3ssoZAZaFwbiZ2fsZrnEEH2M8efUX9dU9H
	X2mZQEluxKLwyLyApOL21DNlaFLCyvFth/O1Uc5nS12hhdzuASZtm2QVnRFfVqAkR0KVsT/VARL
	jf/ZUzO/N0unXXQnFLv2GMIQBY3rCCB1d0AkmUUgKPPV8Wlhf67YSLe4jsqPK6tQ7VAFjvudCBa
	hCvwW7EST5VWSxKNK6A+/ehS8XdcWU85unD1jdKzhhfFE3P6wXF7FRAhCOhG8V0Tq8d5JXIVGPk
	XEufdWnzjmI3zjsGnDZAKAa46QQL9oSyA18LViHTwo4aCezvNp/6T0fHmhadugZmGvh7LIWGcB1
	Y1wOsRqmeipB5qwqqNQVmR1QWMf
X-Received: by 2002:a05:620a:40d1:b0:94a:a93a:d6d1 with SMTP id af79cd13be357-94aa93ad7e1mr434160585a.5.1796657527675;
        Mon, 07 Dec 2026 07:32:07 -0800 (PST)
X-Received: by 2002:a05:620a:40d1:b0:94a:a93a:d6d1 with SMTP id af79cd13be357-94aa93ad7e1mr434154985a.5.1796657527173;
        Mon, 07 Dec 2026 07:32:07 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:44f0:75fc:4e29:8379])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe00890f4sm407962345e9.8.2026.12.07.07.32.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:32:06 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 16:32:03 +0100
Subject: [PATCH v7 1/7] i2c: qcom-cci: Factor out write command queue
 programming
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
Message-Id: <20261207-cci-imp-v7-1-7a2f2752758f@oss.qualcomm.com>
References: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
In-Reply-To: <20261207-cci-imp-v7-0-7a2f2752758f@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-ORIG-GUID: vl4NLdBQ5oWUi2Q-ts8BZBMFNMArdaPk
X-Proofpoint-GUID: vl4NLdBQ5oWUi2Q-ts8BZBMFNMArdaPk
X-Authority-Analysis: v=2.4 cv=dJszC+Zb c=1 sm=1 tr=0 ts=6b16d178 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=EKMQ_w68-2WzcSmJptwA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfX1tPSypl0rht6
 wFWDX3TjmI9Mm/aoRHElbHGVFfjP2CEloilpaJP33umjJipDHpJihUe/mif1SmWxop8QW4XtlWw
 6i8xgMROOAgWOQUewxlijkwLsVEdwjw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1MSBTYWx0ZWRfXy/SdcPhsrzZM
 YxGtfWDtYeG6hR/C35Dfgz7Ge+tHjD9wHsUDJoiMPilKw3WBky1xfFJB7v/IW5UaOdcHtNKaVp1
 zZ5QRhMyZX1hImtqoMBsNxv3FW0hdGixkiMG1wj22UIP6RI2VOZOmErOEegE0uXm4dZfqUe1pat
 Deqa0JJD5YkutiBVtfihicIcZlpYU+funYjPP7BZw0SWbH97FYyRFIyDi3EQZg0kdAR7JcZYRdn
 BZolMRJ608PWqagDZ9g8YBMFQTRZ11+Z3ZxU4g5vmJXo/Mp4B7kEy84U59X0yfoNLp1HknGJcxR
 vmPB/mQCu0zCjNt4g+zGn9rg4bW/0SkFBumXYb+eHPpT4voSy6Y8zcP3hGiQBY9c0+rc2XNm3md
 K9ZZgp/+CdzxpQiNL52z8c+NJICB964qFzXoxOOAkyYxwsJuWYej2ePqShvKZAkyCVKWWWQsCLG
 JUD4rDEG9F1EARQyssg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0 spamscore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 priorityscore=1501
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070051

Factor out write-command queueing into a dedicated helper and replace
the manual byte-to-word packing code with iowrite32_rep().

The resulting code is easier to follow and will be reused by
upcoming burst-write support.

A command can only carry as many data bytes as fit in its words, so
validate the length before building one, and do so where an error can
still be returned. The I2C core already rejects a transfer longer than
the limit advertised through the adapter quirks, so this is only a
guard against building a command that would corrupt the queue.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 44 ++++++++++++++++++++++-----------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 476526b099c3504243fb5c9ee2031a68b8acc02c..991744ab5ae766f8a311979c2dee07698c3f6451 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -78,6 +78,9 @@
 #define CCI_I2C_WRITE		9
 #define CCI_I2C_READ		10
 
+#define CCI_I2C_WRITE_WC	3
+#define CCI_I2C_WRITE_NWORDS(len) DIV_ROUND_UP((len) + 1, sizeof(u32))
+
 #define CCI_I2C_REPORT_IRQ_EN	BIT(8)
 
 enum {
@@ -480,42 +483,45 @@ static int cci_i2c_read(struct cci *cci, u16 master,
 	return 0;
 }
 
+static void cci_i2c_load_write(u8 *buf, u16 len, void __iomem *loadq)
+{
+	u32 cmd[CCI_I2C_WRITE_WC] = { };
+
+	cmd[0] = CCI_I2C_WRITE | len << 4;
+	memcpy((u8 *)cmd + 1, buf, len);
+	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
+}
+
 static int cci_i2c_write(struct cci *cci, u16 master,
 			 u16 addr, u8 *buf, u16 len)
 {
-	u8 queue = QUEUE_0;
-	u8 load[12] = { 0 };
-	int i = 0, j, ret;
+	void __iomem *loadq = cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, QUEUE_0);
+	int ret;
 	u32 val;
 
+	dev_dbg(cci->dev, "master %d write: len=%u\n", master, len);
+
+	/* This condition should be guaranteed by the caller (i2c core) */
+	if (WARN_ON(len > cci->data->quirks.max_write_len))
+		return -EINVAL;
+
 	/*
 	 * Call validate queue to make sure queue is empty before starting.
 	 * This is to avoid overflow / underflow of queue.
 	 */
-	ret = cci_validate_queue(cci, master, queue);
+	ret = cci_validate_queue(cci, master, QUEUE_0);
 	if (ret < 0)
 		return ret;
 
 	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
-	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
-
-	load[i++] = CCI_I2C_WRITE | len << 4;
+	writel(val, loadq);
 
-	for (j = 0; j < len; j++)
-		load[i++] = buf[j];
-
-	for (j = 0; j < i; j += 4) {
-		val = load[j];
-		val |= load[j + 1] << 8;
-		val |= load[j + 2] << 16;
-		val |= load[j + 3] << 24;
-		writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
-	}
+	cci_i2c_load_write(buf, len, loadq);
 
 	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
-	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
+	writel(val, loadq);
 
-	return cci_run_queue(cci, master, queue);
+	return cci_run_queue(cci, master, QUEUE_0);
 }
 
 static int cci_xfer(struct i2c_adapter *adap, struct i2c_msg msgs[], int num)

-- 
2.34.1

