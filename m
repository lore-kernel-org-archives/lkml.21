Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797588682;
	b=oie/QyF2sroPV4lO5W47/DN36V/JAHAbR67q6K5XKHzozBzFsAy8jWys1eApSuo0HUPb
	 ORJMoH0im5/rhQFu04+BiPp/C4C6koGYzXkIFFl3NMhW6d+ri6pWUsK5IjOP+tmvcuJxb
	 qOlyHp3TpkCN4ubnx8zc9ZNMHeUs46APfmVN83NxPwtrkmushEjNdObVNQQxHFdIfWxMt
	 zRJcOtQyXiFNTn5DJqEY+Mghl5REdSiJeeyt9gIKQPr6YpoLqUA7Vekqo4OdUfXAYQEcg
	 Tw6IZpREHRPtQ2nLsnSTPOHnp6mDbGMRTh1oKWm3K+snoosxLRThxm0bl+Nqdb9fC4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797588682;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FONIZt9GrONgfU8GgJa3CJJOCMUQRDKVI+piX1dXEQs=;
	b=KmQgTGbQwMxyewiWiXPHnB6pbnLfJz0xUONXUZablLXZ/XzAyeDVLyubHfdCFIesinAU
	 bOcWFqjZGwOMIRsxbO5mHOmC2zUPKPEVJsmnl3VdZBqDrPezvNcV1vq+Vtbnp6fIlgaio
	 rcFYyFKT/EAh7vuxCatLjh9ZI/EG9G2QpAB/5mx4JxRUHeSZkPQJajnEtIxmeP8VfmbMf
	 YZXkE8KZKH7wausbgB0d0CCjde9uRK0dd7ah0sit7K3vkOLZKmaLTs3n7jzB6p5BQaTmW
	 /FIBPFkEwnNl+Fgl8BM8wRucXldrl+SxX5Vv5IvNe+83cuOCtjAdJViU+XW+vLPm1VA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M7LJiTXn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CAR2Itdt;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB8D606A687
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB8D606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M7LJiTXn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CAR2Itdt
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q7uB479506
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FONIZt9GrONgfU8GgJa3CJJOCMUQRDKVI+piX1dXEQs=; b=M7LJiTXnQ4I78g0y
	nVFtIbkI5hJ68s9pQopNRxxn0VN0V7qctvR8QpsnLG8OfUG5W1oNpieJJPN+6JKo
	j8CJHPFvfyf+oexvHbirFohafHW3We/5/L0eW1AW2oPFnIDHRup+cYGsbtkT5ys1
	69jKRjkKY6MalipsuuQmcPYZf+PUbjalUDIM03/o2KkKhutdrZb5pt8anfkZy2ya
	QTmyYFw4k1UhhDr5uGI5uH6Gh4M/IkSsQr9jhHq8uKwJVRivReifrNcC8EAvbqjW
	9B5BU2+L7i6LGuOh7CqJoGhVQzMV05woWvVmts/tsdUviNb+4vtz28ww/YxVlSNq
	1TfLzA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hb511-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:11:20 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921286add9fso36471506d6.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:11:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797588679; x=1798193479; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FONIZt9GrONgfU8GgJa3CJJOCMUQRDKVI+piX1dXEQs=;
        b=CAR2ItdtPmsNei4MD23mSDAc01I/ZXejTWwy7Mzm8rhFZRSeVKKtGxfdhY28DzYeqD
         o2RLQaW+NlmFj/MM3uuH3iFONTu5LCerS1pnYoQ//1+N2hzGkUlHeot+XSUN8OsEsbQl
         Vxhv0Q3m5eTrEo5K20itkNvn5QajYXjjdtJIMaTXreOyNakj3zAuljtoIk4+zumOdMnb
         lKaT6IMwE1mEMXh1EY0nLTvfIkpCqebMit2wfBTj68lE1QlWL12zstSkSJeuK5+L/2ys
         OYoEqhrw82/X6x6QsMV8apdK2RLfF0xFSRRGkGVCT0zJO7ZfIsKJpMhUZ6UkeRkiFfz3
         ZDRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588679; x=1798193479;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FONIZt9GrONgfU8GgJa3CJJOCMUQRDKVI+piX1dXEQs=;
        b=FH0PDYfYh+qCSXb6IsDlfNvZSF9Bp6QMCum5ddZYhZ0vQvCT8TggCUn9SFMkZxJNIV
         zsZluMHypTesxNKfT4ODoxC/ELMfurUEGeoVlcqBUC+tIekmShmM6nybCfRnr+U1V9Mt
         VL9hEYfZF6YCxiAoQWDM1JIIwo603oF5kmlihMLR8/lfImx+3gE1tOsRb7PfRaFLiiwT
         TctlvQJxoZHcxVQfpYBZ4lvgAe/vI9X15p4lFTS3tcr9DLOGO4Bwgpoim/9AVQ5BHbnL
         1HUiOLuDD0aFRP/1H64GYge/Z+2zRI+RiwSYTIa8iRg3+dkvnVduMqqs+9ouYzxbgpaV
         9cFg==
X-Forwarded-Encrypted: i=1; AL+hErEwOMYO8VXMgIMgdYoPNEeRtUb5LRsxgLvTpBFmC5vb9fi4sO0SxGEHJ5vGvMtzZvdLnzbliDoit7NKBY8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhvk/bQbepeMThywdnOaxOxFcOY9q7pIccTwuRLT+9XOgSi0dI
	T7T5cQGGDXyt1dLWF/tji+C5eTstGXTF4p0rAsrpCYtM/j21l4ZgPbTtmAyb6do3Cb+81s2hhkA
	6U9Ako4t6oD+hdGVzI7BXhrb0/NtwhbgtJBcLKKtmsuBM7j9IcYqGhF/h1/RUUv36A0o=
X-Gm-Gg: AZFdTZc057VHSQcQhfobNGz2NRzJ6YORQAsFl1WVGK40aPjdPq3GC8/ZFVmUEQ8wmAL
	52YHZ03qSYcl4XcWxSXjMgJCjQU828cT25N8deg6C7+aleiDI/l9MHjssl7krZRPoQyj0JfHz9e
	ymWVdjBBA3TrOHKZUt1Q4DygcRAKjimZ9OxL0A7QPSBkRnB+bBmzioCtEG5X+H3rS5l98+TZqnl
	kP4ziYMP9tAlb7n5YuchMOdD9o9tDDsF91wuVS4tv4fBkvEbipqBAOxZRvOoxpiwup15s7HoWNu
	QZhTf/H42aPCAY+85wJ+JV8msI6zBLbCXMRodLvQXGxDvfcdM1UwiM3LIh1FcUDck9pKtT/SvZ2
	au/VhN2Q3ELQXnnOpQKKpARMu2qM4NwTh4nNqaApvrz6ZbEYt2i32nLp2EuRnue6/lX3gKNGdBn
	r0zz9y8LtVsxbjevLl3Invou9R0PQvlML1QyOcPOGhacYTyABDAm3POMjHP7ZjHMtcazLqSZnZF
	iLiHbF4YGU8dh4NkR8ADAiM6YhTUinkKl4zI/s=
X-Received: by 2002:a05:620a:4594:b0:949:6f9a:c049 with SMTP id af79cd13be357-94f121eeec0mr976992885a.32.1797588679343;
        Fri, 18 Dec 2026 02:11:19 -0800 (PST)
X-Received: by 2002:a05:620a:4594:b0:949:6f9a:c049 with SMTP id af79cd13be357-94f121eeec0mr976988085a.32.1797588678822;
        Fri, 18 Dec 2026 02:11:18 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfb8a17sm240636425e9.5.2026.12.18.02.11.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:18 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:11:12 +0100
Subject: [PATCH v10 9/9] i2c: qcom-cci: Build command words with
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
Message-Id: <20261218-cci-imp-v10-9-a84394fc76ee@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX3NuyJno5rs4T
 ZxRMASnkqAQlHGKIs3q0fiHdZdV2XU3/QHSTdNy/R8Huuc8nhG1b/XEa1PMvTCPmsxAQBAC9YN9
 crNcdm47b9yAZ9b9K45pNDH3/6fnqXiZcuU9aNnp6O7lnJGUVipxPqJ2/5xznG/ALPHyNmtHB6H
 m26aDNb8FKyG5ATZcTsxrnXAmmzGPbf64CFd/11iipuPAsNjsi1f34EM16Svb3uiw8y4AHGznJD
 9w7Aamn4SIOW9coLegdLYW71JVSxNmE6TYr7ZLTTko47Ca0RkvOPj7de2CoM8gN3bUTmMhZ1QhQ
 HpK+wflxJBbDQiu17UOOtwwBguqb38oJd1n7BM/lGCtFFE6exS1JR/eRdKzmOuolUlk9zZlns1N
 8V5VllVavHveV2S50ZDxPvEZBj2iZ4CLriEJQSe5G0lCtSmlE/Kbd5hqPiad1BLwfCUOt+tz95a
 swgVBsyVJA/Gh+03r4Q==
X-Proofpoint-ORIG-GUID: BYHp-N8z2Wp21SDe0zMP9lXoe7Kb9BEW
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b2506c8 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=IhszoAw819zHkwKpO0sA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MCBTYWx0ZWRfX9i4Cor+NNyZ5
 1ro7z9nk4usj4AaAagFBwfjKm1OhwwbbpVhATOJNocWX+VNhwJGzxk/V+aw2wgpaNz0ILaHssHy
 QInNVILBaNXhWdpLW+Xqgr8nNSCJ99Y=
X-Proofpoint-GUID: BYHp-N8z2Wp21SDe0zMP9lXoe7Kb9BEW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180040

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
index f3b84d022047eaec0bd05efbcdbed5b1f6156d33..4a4e30ead26be5a029f3e8e0d1b07f6bf0c36bac 100644
--- a/drivers/i2c/busses/i2c-qcom-cci.c
+++ b/drivers/i2c/busses/i2c-qcom-cci.c
@@ -88,6 +88,11 @@
 #define NUM_MASTERS	2
 #define NUM_QUEUES	2
 
+#define CCI_I2C_CMD_OP		GENMASK(3, 0)
+#define CCI_I2C_PARAM_ADDR	GENMASK(10, 4)
+#define CCI_I2C_WRITE_LEN	GENMASK(7, 4)
+#define CCI_I2C_READ_LEN	GENMASK(19, 4)
+
 #define CCI_I2C_SET_PARAM	1
 #define CCI_I2C_LOCK		6
 #define CCI_I2C_UNLOCK		7
@@ -472,7 +477,7 @@ static int cci_validate_queue(struct cci *cci, u8 master, u8 queue)
 	if (!val)
 		return 0;
 
-	val = CCI_I2C_REPORT | CCI_I2C_REPORT_IRQ_EN;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_REPORT) | CCI_I2C_REPORT_IRQ_EN;
 	writel(val, cci->base + CCI_I2C_Mm_Qn_LOAD_DATA(master, queue));
 
 	return cci_run_queue(cci, master, queue);
@@ -493,10 +498,12 @@ static int cci_i2c_read(struct cci *cci, u16 master,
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
 
 	ret = cci_run_queue(cci, master, queue);
@@ -529,7 +536,8 @@ static void cci_i2c_load_write(void __iomem *loadq, u8 *buf, u16 len, bool burst
 {
 	u8 cmd[CCI_I2C_WRITE_WC * sizeof(u32)] __aligned(sizeof(u32)) = { };
 
-	cmd[0] = CCI_I2C_WRITE | (burst ? CCI_I2C_WRITE_BURST : len) << 4;
+	cmd[0] = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_WRITE) |
+		 FIELD_PREP(CCI_I2C_WRITE_LEN, burst ? CCI_I2C_WRITE_BURST : len);
 	memcpy(cmd + 1, buf, len);
 	iowrite32_rep(loadq, cmd, CCI_I2C_WRITE_NWORDS(len));
 }
@@ -557,9 +565,10 @@ static int cci_i2c_write(struct cci *cci, u16 master,
 		return ret;
 
 	if (burst)
-		writel(CCI_I2C_LOCK, loadq);
+		writel(FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_LOCK), loadq);
 
-	val = CCI_I2C_SET_PARAM | (addr & 0x7f) << 4;
+	val = FIELD_PREP(CCI_I2C_CMD_OP, CCI_I2C_SET_PARAM) |
+	      FIELD_PREP(CCI_I2C_PARAM_ADDR, addr);
 	writel(val, loadq);
 
 	do {
@@ -571,9 +580,9 @@ static int cci_i2c_write(struct cci *cci, u16 master,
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

