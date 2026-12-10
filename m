Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906036;
	b=yApQy2cOS9VWEzY/+sxdt7kHyDgCgrCk5lYAxpfNOg1iPJCC0W7YyIduQ3nmhX479Sn0
	 6Zvi7TEcZ42EFR/0U6c1ZZWZB2l2wn+GpZsyDEuNrAmFLjKe5mHjXR6oAqEzRTiGXZDEw
	 7pUZvfNEreRzFNzQgIIi6jmFl4bz69lMYnNOGmAliKUUEXWwSCtbpTtr9PN+cEnn3LUr6
	 4JTYmNJcmrdRlljHNYhYcN/2WfCKOZ+kDG35H/B2IS7KJZoAUmc7BjhFT/C3VZHntthkG
	 vKqfZGuyD4clqJj/zjd1gldNzTr6HsqCAOYXge3GQNmAcq1DFTwB5PogPhKqEKKCx8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906036;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=;
	b=0RGZZLTo3rigA84ZubR4vTSf03Sa3XF3nCKIP4+12if9CVoxrNTicuhPPjhQNeCDZnjh
	 FncplWYMeneu0FJDOq+N9to/brchT63YagglTqwHjNaQBjXVXic+UxhZ1oJyROnLDqJBb
	 uGmj8jaDONvH9v7VMOUpAdBDosyAMUyP6AeQ3rFuqraEyeJAQymqhbJCFRb3Sc3DPzk/e
	 6xxgzyKWL+YhUmdCRr4XXCN7Ffwg2C+HzmKXn+i1DzRYATPlk+LggTBAOlwp4w4w+4Fjo
	 HTmlrpKd2+Ta03TMEt4jrXyL3LXyqGK0kdClzrF23RB389WlShoS8bQi/zre+5amFRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JZ7qZeqV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F6B9p3HX;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FA4606A69B
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96FA4606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JZ7qZeqV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F6B9p3HX
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BACCOX72749077
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:33:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=; b=JZ7qZeqVC2PVT4C9
	Kii44BS7va4ZSkNcgAoWBn+JDZxs+H3xV+4IkToJG1JEER68eyIMMjc9QWjh0luo
	jSaCa8XdbEQj1HgPK/BIo3zMP+qiDeNFC0qElswlNIoEheeauw4uYng+8oBTU/gb
	HBiHSonNrMEfPrPM0E4pkjC6SISwedYknEdDj0bW3Xg2SkIlECvDPNURbcRylYEh
	dc9SkdhT3bYQONCkpfwJ3hB1YGUOPnc4/P6cmMvZNrfHVvWFTfMfkBLXmMCjbtZz
	UTsLYDhXFGRlLDqI12YnvGV2E29DAdcXk/cEtcfa+pmsmx5P5V62dLBJ/LdBjlvq
	OyAX+w==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb3bc6af-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:33:54 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dbf67a45dso7034851cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906034; x=1797510834; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=;
        b=F6B9p3HXi1/Q50uTqtnJQMSlJzKOYNmRRfUgl2A89dh9A+APE9nicPfnW6atfkUQk+
         ctOL/fe+6GDwmMezp/kQkyKYZuMbhMswLrr1ud3cCy8UM0+1Ewlvws8CpQh68SXjC0Oc
         h8pak+JyMzgFutaCn4QMPYI9RY055bkRo/pFx1zsjuuKlVRiVPGNO1YccdjaHlwi2yRw
         ma8d5AyADu5V7B717UMSLIdzPxH290bI4xJue1Gaj+pgbD9vs6NpQhrHqN7qKdf2kjpa
         iInU9+8Dr5hn7BHMU8IZbOJy3wtEw++WsQb88tnnSI1g+gaSsTgyE7NcT6CvLa6zN+lk
         bUJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906034; x=1797510834;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=;
        b=hvPQ0HvmeIvcSPlE+v1O2SBb7CdCp+sIsQwJdc3wiYQpT7NJzXk/b3lwclXjrzJNkP
         RISsmvK1gwabvWkjIwQSHJLPpwGOVlZOwSXJb73OtTUeFIFK440QUKXWIV3AmNV6Pwaa
         VdSInXMs6DGG6nJq1bgqXHPU8RPhGqbvyzYV0PtaCma4wIrkNZFKqjFo+TVp2zz1jmh3
         Ar+jTleOAYh0Z5PAVvKyiu3ZYceYFwNpu+pwaf7Xb8+97YhW54Sw9mXSBkotTz4cs0j/
         vUFPqiKoqcy9BIOzCAIcAmR9xQJOxtC0W+KY7g1BLQScSbKa5ULZiQhl31wbLRYdIXxF
         w1oQ==
X-Forwarded-Encrypted: i=1; AL+hErGqv0wx/6fih3WgCHeEySl6w4TRYTp+DkDilV7CPmxJeLuGatAtf5jNOndyep3gP4/4Sg1Xi8Ez60EgoZ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PHo4tg3XBWeindD7Aw9RNarwuK+ssHezLsd8IenFiUGZpNEic
	BvK7ykbBM30ZfdKy7o+4CHPd2s9OUU4Ft2e+tTry7fb6WepymRZuVaOYTJaQCdb/XOZmtjc1qDT
	JNQs6giDhIZOFsXDLiOLAH52dcVFLpey67XuhmU+qqhrrXhwHbvC/LT7kdoqNvMOB0LE=
X-Gm-Gg: AZFdTZfB+NqQXXbFwn3r+C9UCo+Ahy4TBqHUxUJfOzeLEpb9avUUrivgOFgxZmdJMzT
	dFigozc/OjThdnCKhpZwhfVHxMV8PL1/EUQxk1YSmzQdXpMVDJYk0vhQvlseSXTX3UiAg/FkFss
	NZ9vl5XknHPO+lyYuY9TnC4Ss/hoPkpbMWcYAXA7pYACCmnqtiA+k6rUnkwMdVg85YShZuIcUza
	3NXPxBbA5PtKaNb0cOz0ooYyQEDw9Ral3LeVqc91CyIJPt4hriiXx/stzzf+Bdeym9X5nzJ1EmW
	PvmV/iawQKYqM/rEOWiUUwnFpBOIJjjbPEKH6dKDUAOsTBCKlJS8n71NbekKsxQqEtw3VDf3ULa
	z84T46R+ogBVzhB8+9iKGh4BihxVkOITc6QTS59OJ4J+KYVXaUI8jYNVvZPzvbqpvELvfG9z+3r
	FQoQqdBcp5CI0WB7zIoG1BNQfaqDGgJ4+BpXa6fdZvKleeENUE98Ct5f3lPjGAHGpXG8THbeKnL
	Z+N0qKOLTrUjA4PcjLmIOchAdX0
X-Received: by 2002:a05:622a:348:b0:533:3af3:43b9 with SMTP id d75a77b69052e-55e7da3d565mr85249921cf.44.1796906033593;
        Thu, 10 Dec 2026 04:33:53 -0800 (PST)
X-Received: by 2002:a05:622a:348:b0:533:3af3:43b9 with SMTP id d75a77b69052e-55e7da3d565mr85249491cf.44.1796906032849;
        Thu, 10 Dec 2026 04:33:52 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm53704295e9.10.2026.12.10.04.33.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:33:52 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:33:46 +0100
Subject: [PATCH v9 6/7] i2c: qcom-cci: Extend i2c read limits based on CCI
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
Message-Id: <20261210-cci-imp-v9-6-2c876d45ebe9@oss.qualcomm.com>
References: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
In-Reply-To: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfXxtGtuvFtjnD0
 M03iVBVBylkX/5sbn+hfN40yDXVEHDTeMLx2SoLTcSlK1u4tXqqW+ff1PMZUdagyIKW6TCNfMtV
 Q2sqzm1mQEy8lHcZ0ogmt+kNP0vYCCA=
X-Authority-Analysis: v=2.4 cv=WYSZ+EhX c=1 sm=1 tr=0 ts=6b1a9c32 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=aws9h2sAfGIhmysyGwIA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: EfaHnb9SF-wInwMrZiGneC1aADcuIgxc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX+NW9cKZQH+1M
 GgCm3VrxWw/uj7ZHDGuMFm+RvLc104Rni33Jqhf58isBL49JaXbDCj7Rt9vY8+AQk0NV/U8R+At
 AN8SZ9+t/1N4rqsn08NodqGnWeoGNYZk/CXEVkliWvagd+Rhfz5sr/qdKGMbxFAAJjv09tir1Jp
 /6CAPFCDW3Stb9T9N4Qq/rpCA+bbz6VBqvcg6Kc1lhOgAGL1Z+dbhKTyVk5Atujk2mDCA3WJ7z5
 XoK6lxidiZcLqba6o00Gi/JcyD8GqgaC0EwUJlBu9paPOPkSJkQ49OgG5YWjkMWPPTVQkkhtCLp
 WoGZ23xapzNRzqCKd9101SHBEe+6nThcgjyGcsbaNfkJVIxm5B45oQtRNAmmouMbhNoEBI1u+i1
 hVsgnxBjxa1tul4RYEQgLZT8mjju+J18a4AZN+sPTaqH22Dv8vd6t1hDidsJ/sHuyBoauw8wy4r
 oBmMiDw+s4DnuLXLOfQ==
X-Proofpoint-ORIG-GUID: EfaHnb9SF-wInwMrZiGneC1aADcuIgxc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 suspectscore=0 lowpriorityscore=0
 impostorscore=0 adultscore=0 phishscore=0 priorityscore=1501 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100049

max_read_len was hardcoded to 12 bytes for all CCI revisions, which
is far below what the newer revisions can do. Starting with v1.7.0,
the read FIFO is 64 words deep (256 bytes), as confirmed by the reset
value of CCI_I2C_Mm_RD_THRESHOLD. A read occupies that FIFO with one
extra byte, the slave ID echoed back by the hardware ahead of the
payload, so up to 255 bytes can be read in one transfer.

Add a CCI_I2C_READ_MAX_LEN macro to derive max_read_len from the FIFO
size and raise the limit for the revisions whose FIFO depth is known.
The older revisions keep their current conservative limit.

Improve the FIFO read procedure, read the first word, discard
its ID-echo byte, then drain the remaining words in a plain loop.
Switch to readl_relaxed() for the FIFO reads, since the preceding
wait_for_completion_timeout() already orders them against the
hardware's completion interrupt.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/i2c/busses/i2c-qcom-cci.c | 31 ++++++++++++++-----------------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/drivers/i2c/busses/i2c-qcom-cci.c b/drivers/i2c/busses/i2c-qcom-cci.c
index 188847b853c42674c662f07b3822ae7fb2781cfb..966a888e6daa084d05dd8dd2b5236edf90e57037 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -108,6 +108,9 @@
 	(((qsize) - CCI_I2C_BURST_OVERHEAD) / CCI_I2C_WRITE_WC *	\
 	 CCI_I2C_WRITE_MAX_LEN)
 
+/* A read occupies the FIFO with one extra byte, the slave ID echo */
+#define CCI_I2C_READ_MAX_LEN(fsize) ((fsize) - 1)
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

