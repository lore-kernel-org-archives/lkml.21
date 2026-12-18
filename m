Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588680;
	b=COeHuD9QtYJITM+FrItbzyAZDxsZGZPVgEp/Q+OmK6zssFwZBy428CX6olWV3UE/YVTw
	 qXfNQWhPjHK0HmrBJ1UjcdLydtzKL5hqvlSXqKD8kItkMCGpq1KbtyEjY3hM7tbq2gHOD
	 DVOnWr0sAVsfP80OnepKiIG+MU5ScrqokLxS9M+8tKgg1PkkEROJsGqH1oqLthm2rmEM+
	 D7xgooQfbGRZJY554cK5sMxLbpDXxB5XSLZJ3SJAa1Ll3wtD5Ex+yPEXxnCHxPIsNoCgu
	 1U15RNk0WZIqV7OT1TkRzBqfrVJjvdhNb5MoI3jT3VChP52b1riMkUlFC6cz4N9Wvdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588680;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=e9d3OPycWMdHdxzdGNQjfrnC4yYm6B4upRqIBXf87qw=;
	b=rp95BCa6Zlkr5OboWGNqzyCb7Yrm775gqw8mg2uBvY+mp+igD1Vz1G23TDL92Fj6yt/J
	 FrtpsicCumjc4+M9940LgnHbASCLBfwc5rnZKPE2zPbm1xKW31bXO8CNVduAgeUYm/1e3
	 UoZGQbXOTxubWodBa1hr2QlRymEZp28TZmWhX6slNMzM8QBE2SSUVrtp9R7mcRF87oOtx
	 7gF/WdcHuNDA1hk/zK2m+JZks9oDp11KIfaIZqiSYttfWjOdSNm1DPHbhXS+ERl4RIMQH
	 HEAh1H8XaOrM/+TYMwElBpWTnL6tyOig1d3sOkvDjlvr9KVdYuOeDduODRqifwoQK7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aJhIXD4u;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W5PejCpu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 960F660A2612
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 960F660A2612
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aJhIXD4u;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W5PejCpu
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pvrg1844574
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e9d3OPycWMdHdxzdGNQjfrnC4yYm6B4upRqIBXf87qw=; b=aJhIXD4uJdxd/lqH
	Y2oLpRYhHtaiuZMP2U499qtX3txFqaB5HBPPmNpKYTj52wkpWSCUpI6kSMJhxZYo
	3NF0VnmDrkvPRqHBYaxckCnhBmdi4JaXe3QqciCFzfoltSv9OgB9snnCIOOsrhzW
	tG4TsKidb/K8IUJVxeeX6HZmbaQXKOA60oYp+CzetOnww5EXZtIgbppvQ1caOb2i
	GI+Vup7WVleQzBcn805GCJYLcf/BwNVdi/mzMaDH1lg5borXkCLMfByGheptGKG5
	MxikQCZmjdABblGry1Wk+KGi/aWg38rabp5dg8sHXeEaDd5DaStJUnLlQ4i8196M
	iqFcVA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp0xn3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:18 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso303812285a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:11:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588678; x=1798193478; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=e9d3OPycWMdHdxzdGNQjfrnC4yYm6B4upRqIBXf87qw=;
        b=W5PejCpuHqnIz7F4mjzgmFt2HYc4aujBawvUVOlz3o6VVrRftwEQ99L3ADER5StmaM
         ZoukQonyJN8s5JWMyJONLse2gd5zqu4qeWaca0WhXbG4W/lwPNtKNyLiVNJbd1ru2XqU
         pYsa8F4j9jZSaCpNRZfmZlG4AXIvB0JjPVZgq4WYBuqAf2eREjb/lwd8IGPqxmDq+Ubq
         jQ0WIDiobOOtOVl2s69Vm+9dqQE7r7imYFC99rCjpqoCU/i14An4TPl1p1BzoMOr43cs
         PF8BchK7hATIT6co8BJ58E0GQdxkZ/SH4RniwMInsgMwOIITlQtqxMDRFujXvi2xds51
         txsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588678; x=1798193478;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e9d3OPycWMdHdxzdGNQjfrnC4yYm6B4upRqIBXf87qw=;
        b=DYy1lzcoTewYAB6kBvTPfKoFw6j5afJU9e9/wHPTRhTwm9UPfCgLgQBYZhX2lkhWYB
         Zc8T9MnbwpyP3S8YwZg+DXHZ5aL8xWMdPmJ0InLm0nyotIL2Kgb2QZnSmDzq6l/+f3Hk
         W979R8ItblVI2+68Nnbs1LXz42PQsrxBOjb/edt2S2uxGD0evzfjWxRkpRXhJMB77sfr
         84wup3RzmSMRWy980ESDeql94DcwZ3mc586BXUFeuA7DTYp38DJHCD+TToXBgDpX3uR5
         RTcL/PDPwoDoL8Ko9vKGBoGMzfHn8PK9cPxSw1BOCG5QaDdSWDwJey5lfIx954U9W/cT
         TEEA==
X-Forwarded-Encrypted: i=1; AL+hErE65khD9GO7tkpPE/Lgtp4SYZ8j+PidlZl6Tt2LCQGQw0CdDy3lxvgxjjhCpuV4tWbyeGLyrAS4Tjw1F7w=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+KRJMxmNXBptrEFGgpVfXUN9VQW62R2Udbof40KRYi3Qy/2xr
	8adQ4oQhkn8SLxr2AmwrJy9ddTB19GVm3okvPcfJvOy9kHhBZXPqWDaeiL2uoHO4z22PJ/+BTaj
	yFEgBpVuQDH5e7jjCFJD27iynfiDUzdTOxrIXpLG36PRYIvz8b197i31hYmlzwg3WT1w=
X-Gm-Gg: AZFdTZeyMIMQBb0ETXAc6shp9XU0evodtKEpXnbuPbg9vhH5SasQ+3hzNwAl0VWHqNQ
	7bgAzdj9Z9/13U4wXvOXlP887Hm4aHqx/9GQCIRLYT4K8O2g1d1WnW6G/9E2YkptEBPQxh+1vch
	QfQVYHq2ZGg1KLHgHmzbEXDtAUnVblI+vTK4TIomsrFM9Mn5nTu0Dwo73YrZYo2gjViAf0CY8pb
	9rkyX+O1aCo7qbP2f8QWyajMm5Ao9trNC37VusWzPdn2jisD+8Gbnf4vxyTPaQK7QBtBHijFtg8
	lcCJeE9Z1kaBDxDKMs5QfwAPhPBs001PfZ/+5YpXNTlFGktprFFAT00iRCZryVlMPGqfAs+3TJ9
	a4OvijO0Z8z+GkqWwNMH63LQJp/ZKtJQRKm9L+b1O2+kunkuzICtejOIg/6OXIMfRbtU8gzCDQ8
	vG04ng7hOd/UrbbVjL2W/Kpo/ynl+EIXZgNsIgIWt3Q0ZHQgU9+45BP3QUwDZS9k6xwdIImFQwS
	+9ARgVC9NmFXgglNXwjLX2nTmufe4Os9mXNtp0=
X-Received: by 2002:a05:620a:288b:b0:94b:4841:66b5 with SMTP id af79cd13be357-94f0e97a3f5mr953323185a.3.1797588677950;
        Fri, 18 Dec 2026 02:11:17 -0800 (PST)
X-Received: by 2002:a05:620a:288b:b0:94b:4841:66b5 with SMTP id af79cd13be357-94f0e97a3f5mr953320185a.3.1797588677456;
        Fri, 18 Dec 2026 02:11:17 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:16 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:11 +0100
Subject: [PATCH v10 8/9] i2c: qcom-cci: Extend i2c read limits based on CCI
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
Message-Id: <20261218-cci-imp-v10-8-a84394fc76ee@oss.qualcomm.com>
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
X-Proofpoint-GUID: TBuWzEHB8AWMzSgFfesoo92QAJ_mYJ9x
X-Proofpoint-ORIG-GUID: TBuWzEHB8AWMzSgFfesoo92QAJ_mYJ9x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX9sqzZAe01Y22
 UPlLT9GJH9t7Zvdv2tsSV4lIceTWQB5Rxm/NNJa+HoucjrYQQFaEvYhnbTA2LlvGTeqkNNwwHmz
 KsDCCO6j269OLr2OSfSbt/Aro6K7aG309s88cBmcE9WO+gQTXvRpi/sDRGzM7qZ8IH3D6R8lIjL
 zinUoMsTWudQoJCsCn53yswHuFOH9yy31VPCti5PtjXbI7jTXKoi3oSIbDyTZWcRYX4SbRbK4SE
 BW/h23a29QMGLAzGh6a9DnvgOoa8Ws9WuOa2qhER0up1HvmlmWWAUzrdjf3V+ccKyhL3DEIvkF5
 TQG41jG1h9VvPX3rPHCzAfcw8Nw2ezxCmLYU1S8NYM0tZ/0qf4vAudeGk1Y6XRsMG1knvS1Z2dq
 1LkyoCTqhce0leKiwl/SIPaFryRim7oogyR9CrPKyzrTr01eAsOAwrAHMJD/4wZA1We1740r8Z2
 7WL4TVv4Pc5bhlNsZKQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX1RaYP2tEbY3u
 CtR/tZYo33oRjHYMa1Ot64kLhcVKul4ZGn7RXD/+2l2AeSx7ea9/7wHIf0DC1/e0x2h2FK9r8Rs
 KSls8DqYadpUQv7mz/YMOF+jiqNygMs=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b2506c6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=tDstToJNDBJT-mDNIQYA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180040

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
index 96c8d86467c99674b39030f3efde2235dce83d11..f3b84d022047eaec0bd05efbcdbed5b1f6156d33 100644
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

