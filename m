Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588676;
	b=zM5Rc7kvhn8NVbagbmm7dnbM4PbXtO9SGDrQb8WV0+VNTPAPgZ2LFmgLFdZNmS53Ln4B
	 krK3UzVOhCnRZs6NtWSZuMLw56ZJ2dGKmQnjOAWbNa5ugo9EYY9tJlWN1ZR1Qp2d4fPXy
	 29HGKv/8ZMaVC5dY2pb6m8m5kq/za3CSlGMQaRGZTTTczbgcVc0R/JM2Yq45RNhKKV6fs
	 VSK3XJwmEA1kmeD4gKzUZNPeAqqhKZelGvOa3Jb8K5tPXKrHs7E3Z7AcRjGo1F68/uBZJ
	 TpD+p+podhb+kr9QoVKp8wjfIiSkV42faZrBNBDsbU7z+6wi7/eX0UZWQXsVsGhBPbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sulSThSFNe881kIKpjPdEafXo3Npz/D+vrcpMX+AGmg=;
	b=GewKLmFzNZxooYJbeUEJIaV+V5ps30a4oZbYk6yRtciclgRZJwUSpUvSgFEIGHL9vAWu
	 aOAvk4pQ5mhGBBI+TFs/Fv/FIcriZM9mKKS+jmV+B3jx1wksWTXiHhZnKg+5q2802mss0
	 3E0FMI71127dAwV1XMxO+FK6rvrG5U+kWlDjbOsdX32B40dqXOAExXSk9oUUY328lg1m9
	 ingIVcq7gvIg6Vwr/1gXOKygB3z89V2VfImV6vfND4AJTHCBG0re2sRQPaf/Kjagop03L
	 MJ03RIydYknFY1xlD9ZEJh+gPJTYIBXDTl16jqNuJMqXy3AsJ0xRRm0RcPjTIQj/0Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Jb/3Vm5q";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lg6HRsaH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38441606A6B2
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38441606A6B2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jb/3Vm5q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lg6HRsaH
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7ss3189185
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sulSThSFNe881kIKpjPdEafXo3Npz/D+vrcpMX+AGmg=; b=Jb/3Vm5q92j7CXAz
	MGjofpZwWDHMB1JbnSAAz3v5gvEEFY/j1lIyqPZgluslcocr0ESdL6DgszUPr7qN
	p+cYcLisXn1xueOVOzk09UEs79qDQSkhZK4DqYKLkhoYUch7wvu9VSLDt9732HCa
	dfhUaYBiJFFiApQthcbSX0avLsEEQ02zjGnBn68U9x/GqbaF+slc2ZXPmTSWREsT
	7D5c9uvY2nEiVDdHT53F8QBasOUT1+1AryznlA2Fvd3VHXOwnOdWGj/8r86KE1Tp
	qYfm8tjs0g4TnWC6fB6hhWJp18sq4weWSwQZ5Mj54UfW0bwaCbS1CxtOPrNyCcHq
	2fPUeg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm313pn5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:13 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f33438950so408825285a.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:11:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588672; x=1798193472; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sulSThSFNe881kIKpjPdEafXo3Npz/D+vrcpMX+AGmg=;
        b=Lg6HRsaH8QAQWHRF+BHgeMog30d1pVM5yjLwEwZ8mJKGi5mY/MidCokuvvwN3z8vVl
         Zmhrb6+hD1HzuNv0MzoIc9BilxKIcFV2fUShlMw5HDEnylPlXAXFsEZYKBVpuCtpncMz
         t31bYQNl4Tyy2ewWIZsTWeCKs0OpGrq6R4F9r+h0isSXWpe47Ob6rHnCm8pNeo5kveTz
         P+pMrFsUTtJOXxgd8C46AUcbR4YzGJpaRbl+vUl38Jdo3xOxXYvbywseG91DlC+L6qXw
         d8QxGh/nlChkEw3wgYoQYkerzt7rKwlIK+KW/yq13YdZMXEzSI9WUTXTlcs9gX9Suhay
         Gqxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588672; x=1798193472;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sulSThSFNe881kIKpjPdEafXo3Npz/D+vrcpMX+AGmg=;
        b=nS1KkzoX8ztltoU14A4gw79iRXImgPaf2NMlMaueGcup/hi+SOJFpIjYKhemOV3s+o
         Pl+DarBYwj7AE4ZMAFf8yELEiF0RswM21uZcD0reg3HLPBuNoEtaUaVUqU67lwWUt+RY
         EItTaBc/XDLycvMDcTz18JksgtMpbYcjVddkBm4y5Wdo0vpLEGE81siaMxLJP2X6MNB5
         AOvHIbZb7PBS7jEmE0gwh1vihUZgGLL48vqGdHs5nRU7Q2Imr0yhDA6l4HvF33Aapt/6
         sZWTkF/DA7b+pVPYnDcyhZvW6okbRIyylYbX07FNN59QDh4lyfa4UIYTMfWzwUHtbdN7
         5Cww==
X-Forwarded-Encrypted: i=1; AL+hErFboU6UY7DFGtZUNqGAmSWT1WYqvcMWpQ6pGlQ1DAIVqoSH2/M68usGZjcpFV/IlcOEKAI0mSIosXHsB0w=@vger.kernel.org
X-Gm-Message-State: AB4q+uGEgfQgGKL+EmgtPr/hHaeWh4K0XLSeFbH++p4u4eJelInVq38s
	JMLNkqjXvLrlVdUs0PtNYHYMKQR0iLEwgtRI6YqDs46BSAUlcJ9N2nGuvFuvKZuG7LwncgpKHh3
	z6Dfr8dXu737QVRHATzlwSekCiN5UFNDfzeu6aRl0aV/hwPSH1k+iD4d9bJ2XBxPwW7E=
X-Gm-Gg: AZFdTZfLquH9yfRTKhhqa3YPsjhWYqH+tNtEJvuiO+Y46xKxPzB0Dhm27AMs38/P2XG
	zOKl2EgksK+IdPCTLRHJh7Yf/CBj1o7HvCyaluCXo7kzM6fL+LkwMl2HJaalD2ebd+X12MIgtpX
	pWlQH/QGiiw7DqDpUtrKwaZCnTVnPNNXc+gpM1UzFBlgBJMHK84aJDMw1uuImTMz+PAo1ErU0x2
	oWjheh4uWFwqNtG89jxy1IezTWov4cxbw7IGu+20ifA/Ens5IVq1O4vvmRS17Erhx8DxbEcQuMk
	+8lgZJ0/hGp7tIo0K2zoPkDXggQh8zD3Ir68CiaIeUF1OVmaSDz2Fo3fJ8UCHsJhs2AyxilEV0l
	BxvBSBQfGgeNphg4AyrQQ9RZpYYkGAy4Rze+iBs0afo01Bn3mS/92tv9jDMIsN65sHxEkJ0uX5L
	2qL7wHAa0TQNK37n3YUxUA9nzGrrvv2KpnCIwfWtnGbyRlRlHhVcJDrOI93TSXhwdpVmjNDouQB
	fU3qU89OJ2hdrXZx0Cdk16s3IPqDF8NA/PbnMw=
X-Received: by 2002:a05:620a:2412:10b0:94c:9c51:c9cc with SMTP id af79cd13be357-94f129b1344mr642791185a.71.1797588672481;
        Fri, 18 Dec 2026 02:11:12 -0800 (PST)
X-Received: by 2002:a05:620a:2412:10b0:94c:9c51:c9cc with SMTP id af79cd13be357-94f129b1344mr642788085a.71.1797588671925;
        Fri, 18 Dec 2026 02:11:11 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:11 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:07 +0100
Subject: [PATCH v10 4/9] i2c: qcom-cci: Factor out write command queue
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
Message-Id: <20261218-cci-imp-v10-4-a84394fc76ee@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXy72l7PNpsehu
 KRsaSaADfdp81YJNK7qSc0AL9L9Nk11++OyA3F2kdSLD9CaUDJrFzryenHoFGHrAVBrfBhC4QFi
 jPYC56x293hsGiXBor41XCQoprTVQR8=
X-Proofpoint-GUID: 63Bky31HSvd4PD-3vO6HJ2alZaEWf8vo
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b2506c1 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=EKMQ_w68-2WzcSmJptwA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfXzHW5QBO6zz68
 2yVcBaWQge/b7xbqWBHt9Y3qvDB/90NeRJtqBG1H4J92uaR+G4fSJpE9oJyDQoZR2+QE8/0W3VD
 8MX4vI4k8gzg+vYOV6GAbjL79tkpYNAU50JNXDoNUqcLr5yAc2LvIaziEWSWDS2dKvn0Tu3Cbq5
 5VuSGQ3XICEdIlvfkb21l4EfqnvzHZR/vju41v36DZQwz2Eq895AVpL4Ep1TqT5O7qCROzIIStH
 ii3vwBazEX+mq2U7hreKsQ+mODxOfjUv7Jo6e6C1y4hmbwhAJHsRaJaBYrjszGvHKhJYjxiJ/Ne
 QT4JFfJTdtMNfY1mNzuvR0gBIAUFhAd5vwTMf3bQz5AxEqIRwjulxqUjKmcrefK1F1+8ixnuTYl
 Hjy9XFENTnXSSfS2OqMFeinyjc7j6qhW86CFXuzfUoZED0ITquDmrI+vFN47IZ9JCAnUfrSDH2k
 QjRdCHzVtIrTJa6LB1Q==
X-Proofpoint-ORIG-GUID: 63Bky31HSvd4PD-3vO6HJ2alZaEWf8vo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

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
index ab7eaedf38a8326ae38776f5cfb22a7bccc4bfe3..3e6f191f8eaca1c205cd9e9e4ff60cad3e379a66 100644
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

