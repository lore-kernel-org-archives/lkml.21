Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828012;
	b=HlNY0XtsVpEdSKe889rKSfAdMlaXrR/VNl+8ZlSY5ZHy+7e4tiVHIitL4DxNcsvWPwEm
	 94UBYa8k80NCFHJddvDkKrITzP9kMCdXoEcyufVZardTYGG4Srd2DUT0V4SDpgYJgRQ+D
	 puhEmqxnXHRPeUp8Kdbe1sG/4k6zKMmlVNzi+foBsRhGv6gzTUgrefQa5JuuD43l1N7jF
	 GnbTX2ZDRwtXlvYxXqkDDPvYlX+ipXdFhE/iI4xEx2LHST/qO8og9+2XugSJ2hoBCyTwr
	 2wXMSD4F2fw/rjeT8A1dkNJnOs6QLpv+BPa3hnL1550VsPyygFkqqhJYX/sUrzye88A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828012;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=;
	b=rfWVyh++dOEVmChRcJvhfatpUNkcfKNZnnq1udEaDQbjlIzeSU3NAxI0zWm23ou9FwXo
	 lW7vbF58AZo1zaaYtRVJv9HQB44WPNVC4XycIsV76FxLsXmkg//vDeCL2wEsEZYbjaxmt
	 uJajjjb8YBrgiWauDeG8YImJq0PA1/R3So8yQhr+Qo1TM/FXlGpTvISW1gkjZku6zhnhP
	 zbcfTptR9uIJ4R589oUOon3lc5TWJ4Xjqo9REoyxHglBZ0Mo2RLqnQBhL3PmzQVsNvFOR
	 oF2t3Tfu9SyL1pNpfioEiB9RUKxS3vPrr8oz+cFzL635ymMKP2g2RsiIkZq+I5EPg/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NH93pZ5Y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEpYCg3u;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5177260A380E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 14:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5177260A380E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NH93pZ5Y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CEpYCg3u
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMKkD2019614
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 14:53:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=; b=NH93pZ5YCppTwfAZ
	D4IzCE0RetHXUQfebhUsrJafizx6wtpSbMNOIyTRJluW9u/YP5rLGv4a8CLz7wyT
	Gvqpd+BlUhax8nWbj4HcygTlHLbQAHmGZh4dS3ohgSHOKZ7VCk5L4cecid14Oq/n
	qt6ecitrp+Vz2Up4iENpCH3vueAmYEA+4XwlIrOSRrXjqQVxOWqUj3Tx1wOjSmsl
	1uknbJQDfoYx24g6csKkEr0Go5KK8WAqswH1NjXp6OAsPiiFBWzv9tv1sPvQ226v
	0JsRKvJwVWIR5tCB8nYGw+A103Q4aMT03x7hGbPqL63h9uO1dLRveI/hEh3Rr0VY
	mPaTOQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn84v8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 14:53:30 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5383d650f2dso16148591cf.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 06:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828010; x=1797432810; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=;
        b=CEpYCg3u6vAgl2ImaRdFnOfpG41ljobM2pTAIGdABOCh9eO/BioueSNSAc8Ewwwmjg
         Kv4oh/mVcnG4yc0Rddo5sqdSKm3wjc2Rg0+AdEUE2x7hVEvS7tNKPBz5KAeBd9h7RH7f
         fKfmAZJtMhsj2jkhRONsYkWQD/PxCK+8ujxcQyCKEIwdWmnpghwg0mQxOkavrgdRmH7N
         666fHljQb3qo2rgvnjmr9OKXzjo2F+FPQn0/6fmFFPJXKIe1llQxi593RV4lT9v0qAyQ
         pAxKz91NOWFNulAwG+EvrDfh9unfCiAUzk4zv7vmDOUcsXNKERCJZXiuE3KflEbjjSHH
         jxow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828010; x=1797432810;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FOMZXPZ3DW53OiK9HiCMGxcgavStpyZIskiIyOdXiGo=;
        b=vsnCGLQXT9DpeOUxM2mD7JGaOgSLKsiCdcmmviZp9BVaz4bPn0cMNXr+fuqYAkQ9fx
         1GTsdDLdEWs4A/cZyoSk1bXpAzl3Bw4Fr0skl4i8jN2soUYEcAr4+JEP7UisZsfIzkye
         mUPs+qPHywcCrj19i3L1b6QKvfQH2wZuC4zuQ0/ycJe12eQvOu5LWHjuoP6UcXkcYyvu
         WUqCKR7TUwVPQpOO+zjao8e2Oed4XzVhrdj8PvnVMhvI+zJLXhUHJcqSKjpu1+hj/UqE
         TYT0Ps3yjvm39vW6O/D7gkhvBzCNEBxSKrGtWl3dx8+De9VK30P5Rs7zipKkqKJIJBY8
         B21w==
X-Forwarded-Encrypted: i=1; AL+hErGT3FP2GsZsaH7qT/sWY8nGG57FrIxi6oRpHrYBWc5xUFdt/Zkau+l31/RxhqhVNWGhZyrtTnuT1sqrno0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9UZtD9toTb4Glav49Jvc4v3JbZv00CmcU9Z6lTKR9EHc9dwJVB
	X5OSdIAOGiSRz7o6YPM6iJgDWvGXnbszUI1JJ+fr+DnM+vM+AO6t3/6XEhA9F1gh4xTiy3WJAY2
	ahs4riW+PBNrgJauAw/hP30b1Q6sJwo/lI7SBiql00RpSxc8PC1idJMZLucHwRJghMWct/ZYvqW
	Olqg==
X-Gm-Gg: AZFdTZergFDwuC2wP13zOQiV587sSl8P6+fk8Rkj75vy1DRPeejKXwL9fgbQ1EZmt+z
	NmP1fAA7uHWaDnpzHBDCUvwtqrQV/sNuqy5hNX6J3XD9TYt64TCqR0hEmddQy1QV2V3gznFhCDz
	YJdFLKTxYO4PD5yK/lxP5ASdRaN1a0wkWVxrH2Ry5ijdB0vCg6ALs7vQbaYysfAT4NM9e/eTLr9
	aM3FAeYY/KvE+vozT90dBj0k2aDXV3EwrHGP6nQ7hNT/XL1rMXxR4A026m7yZmKWu5CtiQMRJjc
	6/fpiy2cY7T2HfoqTYYQucek0e9yIpRslZBjQMGbsj4vw687Z4kSkOl+fs2QSBUMPP0yin40Gsk
	7+LpHbEnW7v2C8EBXpTENGm5iYoiwuvJi3xyEdU64pRaZr6XTNXgBeM82okN4FeQRh6IkKHgroj
	iJJM71VfmHVG4Sy+ZiETFv0jbl9hBRISX376sdZB3NweKM//F0p1rKGZ3VSsqPWtqaOnNovcO6I
	gzyCUR1Vw0h+vaHoTMCJ3mcc4v6
X-Received: by 2002:a05:622a:228a:b0:55c:6934:bfd0 with SMTP id d75a77b69052e-55e7da46cdemr40566561cf.43.1796828008872;
        Wed, 09 Dec 2026 06:53:28 -0800 (PST)
X-Received: by 2002:a05:622a:228a:b0:55c:6934:bfd0 with SMTP id d75a77b69052e-55e7da46cdemr40566041cf.43.1796828008297;
        Wed, 09 Dec 2026 06:53:28 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11d10704sm39616375e9.15.2026.12.09.06.53.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:53:27 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 15:53:20 +0100
Subject: [PATCH v8 6/8] i2c: qcom-cci: Extend i2c read limits based on CCI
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
Message-Id: <20261209-cci-imp-v8-6-4f8457a4e6d3@oss.qualcomm.com>
References: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
In-Reply-To: <20261209-cci-imp-v8-0-4f8457a4e6d3@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: OAb8X0MRUK1_AywC_wvmy7qkyj3Pw5bP
X-Proofpoint-ORIG-GUID: OAb8X0MRUK1_AywC_wvmy7qkyj3Pw5bP
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b196b6a cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=aws9h2sAfGIhmysyGwIA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX7t04pPw8KgzM
 sptiFbBa+w1q3pfsauq6jtnfiUTL1PqtU+JwHCfA3KNOzwfVfXJP4YPS8tsk8W3qg46tT9sKoCD
 tR2wOmhQiuHHgDBYK5fsA8f0quwVnHo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NiBTYWx0ZWRfX3RkBReozvPH4
 dFALT7kEMvzXy8ao0apa0epGcx1qUAB5otshBP39csFOqFPFpvCvJ8wDl0FLE6z1ZeL/6A00g6g
 IiHXwgYpZeMRdZ/GeWw4lCSZq3wg2LnlWNKcBsbVFWpnR3HvUz6nskmYKxIUksljX5lxrWcgn5a
 SQ/yz5ffkqQn+mURScmLrN0L/hkV0uGhZtt3muLXZBQb8ZZD5F9Pn5UejPzeao5UwflC6sWx/0z
 o5/nxuqNN/ms9cw5THrwsC4PIfNPw+4lJtuMjy0Wn8TEKRhzBNWHPUUX63yg4DQXwwCEznUYYYN
 Qibq/3A1Xq8+34VWADrkBwYWrxoht91GmZRHs5KL2OZxMJl36RyQuc1yYWFy/9EJ96I0R3NYyIO
 uuIHMLaN8+MhDlyK/aR/q1GLaE+xQ24jIuDvikKB5KV+LHrG+iRioZQoiRkNZVjaCwzq/FThprC
 WiOer2WWRyScCi2iihw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090056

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

