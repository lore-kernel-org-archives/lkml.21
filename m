Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906030;
	b=4hV+PPGTTzpNc/QXg44iLt5ef3N1XzYVku2IPEsUeQsj8ZiIXoP4PTzFGZzC7JRmk6uA
	 kWtRDgCVz8n5VgiSKvdIu8tK9PkwDu/0glL6hnnzBjNMqItJ2S4xp+pajf1UhUrjgQPAH
	 5DGVl4YtR1E1fC3UKki04aeEwm1iZv0vHREBgZ9O+PIbfs5SM55vCGN1grQqFh4Oxr5y+
	 rOMauKMU0TAjaDzr/rDUn5JGjnqz2Efe+y/k7//AvTFjD/HyrNtSlFtCMxw4iFlqmDQWY
	 gqeqdzqyfE6Ew9HwGAVrq79XareuN1Eqkj4YPyb0bQvzJ9xMyhWe8T5Jv88iw1Ta/4w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906030;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NJAWZ/g2X6LIo8qZjtvJxMvqC4p/QxxWTCbOXDxPNYA=;
	b=uxcZD5FyzYp6jQrdxnHY1k4Jn40yXy23bYpZuC11zASkicJWj/T3Ta+rZjlRiNs6sh4C
	 rwsYuVoLemqrca+NVXaqOFJZy/ZfOUdPiZUj/gHXD+cVZwXDXvcfH5QLA2a50ML40TZ5W
	 Gnsoi2y1LrfAB4ApQvyUZo46yo3T29L8/BOmmamIRWibhHyVKNpihH2zUlajbLG/tUS95
	 RFIqoGLbnT7/b4KNiStH12wQ3fsxKbY4k5d24ZP6r3QDkw64Bz7+ewTnJDz2Q5v6qTB+f
	 +Ngq3+k0zivPcv9OUyAiVCyxT8PnjVksYMyflBwscTh6Wv0+xLfLkRlCWJleQ3FjIbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Clh64R+U;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UCRmVBSU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B84D606A33F
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:33:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B84D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Clh64R+U;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UCRmVBSU
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA7OBPp3749388
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:33:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NJAWZ/g2X6LIo8qZjtvJxMvqC4p/QxxWTCbOXDxPNYA=; b=Clh64R+Ur3//WU/i
	U96H34nI7H3gkaaYek12UpLVI56Fi4gi3eMwCkF1AG28TuSlMzdEkSrCkyihT6/y
	RxobVwkLvPEzNWp3x44M1E/m4EcuBFEj3vZNChMkBdCgY+xL1ATdK07sy3GFmSRg
	yIAsrON7TvrgslQSMwtHww/01PJ+36V8PUFbQ0Io2cFqJFyAPBEPo6vnrnikRfyK
	q/GgRuxpSYmTkkVzUYlbK9K+V3mZdkFvutJHXGOo8vVll4a/Oip+StM//dn3FYVS
	5vz1F2dCiMdMGW4tzx0VVLoVf2qPHIvqnPdh97FBu+J2ptG85TukU+kuE55Uqj57
	vx/caA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnph4h0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:33:48 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d2bde4c78so28686791cf.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:33:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796906028; x=1797510828; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NJAWZ/g2X6LIo8qZjtvJxMvqC4p/QxxWTCbOXDxPNYA=;
        b=UCRmVBSUTedwtKdQyW7y5wHCkr9qHZqelCHFxuH02xEo0tVLig5dCdwlaXrLe+UPk9
         spqwv92ScGJF6LLTErcB9MBHpEACnA5GtG7kgXb/3OAnpxt8FCZkd/UocwdovVXczJg8
         xeAiqUBhqwrm2L0zd2/JfhOCM30BqgU0fLjqH5Ot6yDioAqW80C2+/bKH1+ItsIX2g8F
         tWpx5Zf0RAoRBRIvVk625WZY4KW4cyOElsrHIjA+YgPfsaUDhbyc3u7q5WtgG2rcJosz
         Ou3SX5WbTx6vUYSmey5knvQ33uI5cCXGapdipsLL9nfFwRIzzEyQnQmcxCO9/NVRk3Wx
         9O3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796906028; x=1797510828;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NJAWZ/g2X6LIo8qZjtvJxMvqC4p/QxxWTCbOXDxPNYA=;
        b=MTc0pqQ/DZzcAMDQxRdIo6imJJ6S/zscLUJTiDg/HpK9uvg8xmPriHju56rUVf4JKe
         2aP0pvn72WmsJBI0t0Onag8vaSFLMN4f7PECjpO1cv5mfD7iXlmQ5/e/urCFc4WQHxe9
         qmXDWTdlTsF+FS9AxQHQS3AQ4FI3KZYjsLIph313T4k1gYfMLohnwrscMcCE1zq5go+O
         5msiWYzAYSDx7QzTPV9MAGQNuBMIwFZa4tKX9eLJGvNzq/McNAIzxKEIydhwuP0vDwrq
         ZsJEluIg0mG/wkuRGCiH5yBHJqjUtIOxCj28DK7nFYmvveA0jM8v1rsf6vt5aR/6f/RX
         fYAw==
X-Forwarded-Encrypted: i=1; AL+hErF6LEPMHhnStuFDccAHf4J+CcaeVKs2e37CC3CorpdEd7FtxxZH8RvdVMlKoensQUmLdIn4ZOMlyTSOfQw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/m2cmpZqv+9KmpDxAnsp2KkM4lKXa3H7gtl18zc07/ABaWzQhM
	wCk194EFtRVEFqSeGOfOQYeoLAprAC7q8CSy76wajnMe9QTKK4c46/tX0GWX0apmc1uuw2vw1IM
	y1Z97B5uCcmEXRGdVQslmg3yH676RsgVeS9K9xG1R9IzzE7qBCRaRlk7P8KA/x8kQnoE=
X-Gm-Gg: AZFdTZeB6io8r1RodN4nM0yF9DNQyi9TA+NA172M1tcSuvLA2JGp0dBW1iK8cWC12Dv
	WcJuXwWKV1Yk35gnIX7kiat5UMqXaOQ9GlPX+wwrU9WHKc3q+/vg/NRosD3eAU7OYXz+N2JfFBK
	tVPPVMh4w5j2293e1kV6SGwKJaMzoOGG4IPE+HG6bJU0cg3t30RRCE8V8a7VgdBZI5iQuDUdHla
	b7xTqsqnjSsmUEvYp/2517us0QYA7L5opITOcwW6yVNf/IRvA50C3LGKtJMf6pWSzY+ZVFW1ZPT
	ChMss2abRMS1NmaPqCOlQ7sHQj315wJCy3zJjhbiaRBciaCvWX4OJRpe/A4GZUni0nE9EH8HPMd
	Nfslbb4QFaBoX84cHdatnt31LYzEm6AobA1qG3+d7KwhKTBmcnpLRU22ienriF+QYlOSeBr6/6l
	LLoTkm/EuS3F/EaEj5AxprmANXMalZBdses7YXP6kig+Rd29ZBq2+/vCTE1EqToNTIZGtgdHuno
	0vSTeqcTdF/f+WVbGnSGMRB7ONm
X-Received: by 2002:a05:622a:1f85:b0:55d:2f53:9c5c with SMTP id d75a77b69052e-55e7da4dd14mr86235491cf.54.1796906027574;
        Thu, 10 Dec 2026 04:33:47 -0800 (PST)
X-Received: by 2002:a05:622a:1f85:b0:55d:2f53:9c5c with SMTP id d75a77b69052e-55e7da4dd14mr86235071cf.54.1796906026947;
        Thu, 10 Dec 2026 04:33:46 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:34e1:94a5:f7e3:6faa])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1be4dd2esm53704295e9.10.2026.12.10.04.33.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 04:33:46 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 13:33:42 +0100
Subject: [PATCH v9 2/7] i2c: qcom-cci: Factor out write command queue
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
Message-Id: <20261210-cci-imp-v9-2-2c876d45ebe9@oss.qualcomm.com>
References: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
In-Reply-To: <20261210-cci-imp-v9-0-2c876d45ebe9@oss.qualcomm.com>
To: Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-i2c@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX+cd7rnZBO/vA
 nqjHjMmT0MatyHRqArw7HwXgqtrDD6Q+E0KOFLijUWAzvAvEbxgLJ6s84gI0jbLegrDAtbvOFiA
 HEV3ayC4UArtTVM/tFP243gTHH4sJ29vbezA/l0ZO0o19CEDwzNY30sJ5naHUbC/i6/vmLDRLLL
 uK3gvBdUcfI+CFKDCuZXcTd2+cEICMShCmxhWQRRBn2TIurGCo01Wbbl7ZkNGPL7uQdYTk8tKMQ
 YTMtXxyi8SeTjf9zEGR/rodheorLcKl9JlR14jrefTRza1JQ+Li+R2BWAKNmIdMAxnlHxlPJ8CV
 qMc59/koOsWRwbCpHlSWUhKxjejgShVkKsoirDQDOAJMns/5bRAKTEW/uQbVpmVz+oGXoZREX4A
 aPqLBlF5Y1lacwK3+Mmxzg62Qg07HOBIZessXwbfuK+Eq4PM1es8n/Bd5rIjTay9HNbq7dvJiP+
 udJ6diANYcRHdu50DTg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0OSBTYWx0ZWRfX6Nz321BNa6hS
 CxleZRC0/lqU++bcfOk029T2ThyMdYyswt+J5D8YQyvzPidG7ernBi9o5TrnipiPdBIcnEUejN8
 lDJ4xadZ1vvFCBd4VG6WMb+jygObpT8=
X-Proofpoint-ORIG-GUID: jJTV_EJegH07zAPiRLkiRzYCa-XDDYua
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1a9c2c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=EKMQ_w68-2WzcSmJptwA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: jJTV_EJegH07zAPiRLkiRzYCa-XDDYua
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100049

Factor out write-command queueing into a dedicated helper and replace
the manual byte-to-word packing code with iowrite32_rep().

The resulting code is easier to follow and will be reused by
upcoming burst-write support.

The command is built in a byte buffer rather than in an array of
host-endian words: iowrite32_rep() streams the buffer to the queue
without byte swapping, so the command header has to sit in its first
byte.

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
index 5d12624f0aa279280422d3104299a483cef64ce8..fa328143459f1b80678001e06f6b6d6239877581 100644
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
+	u8 cmd[CCI_I2C_WRITE_WC * sizeof(u32)] __aligned(sizeof(u32)) = { };
+
+	cmd[0] = CCI_I2C_WRITE | len << 4;
+	memcpy(cmd + 1, buf, len);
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

