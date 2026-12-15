Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330306;
	b=b0N8xVz9QhIVzSuD/WtsqDc67DqymTXxieHpby9/havnKK8hPpuSTqHx2/D2gNEGbwgC
	 LjNN+Us1P996qLww4WRaCdaCn29DD8I+Y+uXIF8ZmKD+AH4otTkDC6gBVcOP+GFdlP157
	 kp3UmtGtFZbD2+ehofhOcckwGPs4EWYFU9N9Kroy6O3Jbr42PowWe4N+zL2ukrM8vCPMv
	 VbYcP+U2O/Vu9NOjXq5f4qj/KysFS7ovo+stTTvF1CfTB2t8H8PfySW/Wxvm2sAWnPGuK
	 v4KHfHQRAC0HnAeO5azgATpUrRbyp1vIMTPbHF0SCjgFPBgO6XnzVLFQPn14KmwjKBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330306;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Zp9DICDbvb2RJyENIHvCaujDv4BDmAnM9auYg/zLSHo=;
	b=m0diu/3bWiFzfpfRMAt1trmK/5xPXO7ELVHjaRRbsSEDGjJrZLa2geTlBUA94682lPXU
	 HBXaQnm2K8LbdRPzztekJR5wp6zKi099Gvh5KMSSLSJJ75WHkPcbEsHKCU0nT+4cGW7mw
	 TwQ8/busGrLHm8mYQ2N9+rGC7CsMho3n6uRval7n8CqOfYFhMgLBs53ZqSdMukVDv0IMN
	 Em/3Xpx56zdvCZKp441QMk/pJisDobcRXSLP/NXHa13RCUHU2cWfKPNZbZXCwCcW4nyMZ
	 rx/bvibyBnGKA2fDIIjWPtX1mdKY1YRW0cc31hog5ZW2H8Jm9kW2H53xKTGW7A4pEEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y77WNJ2+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+6FfdO5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5AF3606A680
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5AF3606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Y77WNJ2+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b+6FfdO5
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9Kwo02763009
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Zp9DICDbvb2RJyENIHvCaujDv4BDmAnM9auYg/zLSHo=; b=Y77WNJ2+XP3uImkm
	/TJCnjBSp/4ydQ7VGK2SNYmddqvmASZTdyO2uzKA74H9Nnu6G4Csx+F1btQQa68G
	r+6ro/wY/qJtVGTliXS8M9962y7WeWwE8ZqHPBZu1kE5y2jwL/YAw3DnAypisSqO
	fe00xRz1bw++WuXjYtlp1JEAjaUMUeG6silpuhUUnL7y6Pfg9Iya5Q7VC3B5eLfL
	xUfBR8RRbl42UrrV+lC887gm3TDuab0x22cRvrLkzIuiwtGNo4HLPkifK6jlpUgN
	niJgrPapMwWqXJmBqoEUpPvtBhG0TKy70WbPdZf2bKpbtESXObYisvqnN2iWNGBA
	d78Q2A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sasn7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:25:04 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5364f562140so10867291cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330304; x=1797935104; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Zp9DICDbvb2RJyENIHvCaujDv4BDmAnM9auYg/zLSHo=;
        b=b+6FfdO5ctQJCnl//AKUJuFEof9yA/68LfpfmdwtIbrn185LUSZk5AFFDAVsPsMesn
         EJ0XGVlqcm+zjRhfHTSc6Rq+xwU933GIvLtwIvpzF2DFAklQUhbI5KXyDnRROe4l7g5l
         uGp7vQAtGqC3anFN48vCBDXk9GSifhq7UjQLOxqT6vUGAP8F7whmfZZ8OqIVOGlj+/uv
         mO5B0A20mCZZ7O8jGwHMzBusWOct1JjZeMF9XvmqF3i4T9n3MoAtvPJ1I4Mi7HKJjXs0
         frCU8JZfswSYbmplH74LU1d5K21ToGu0t5NDlJ0lJAUY5nJpiZlagoFs7CZFPHmvCn41
         YNEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330304; x=1797935104;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zp9DICDbvb2RJyENIHvCaujDv4BDmAnM9auYg/zLSHo=;
        b=tgP5jD/4uK4F6RdfqQ/Tp18hWyLOWdOZA7EOrjbJipTDOcHRNjCrKk6YTRjiE9XPuF
         A48qUKn5//x7OohvvWmZDO00cMaZmfEX3gPW4ceuXNc01/2BV0tynvCySyqpJAJSUv+S
         Rv8iLBvQPv1KiXK14X4F9xJO/6She6DSxZk4+voZ9IkGofj63KkVpdRqJFOuB7PdPg5G
         Mb2o7C/fvW9Arg6vHCO5iPwZ3egM5BC0CbS+WRVBBbZVA88fUJtXlszNBEmtMw4OhMCz
         Ne98YSbncsU1dQICnyr5je77VErJfd85jx1EpkK2tDkvvBTQgHiXZfajCQ4/4ds85AYZ
         FAUg==
X-Forwarded-Encrypted: i=1; AL+hErESSi8lIEZjJcRxqoef3gOW36burTywPCaBCRdRWYxaZ30yOChEJCEGJZgq4w5vLx9noSm+3BhNTkhFy+Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+2f9wxrXUqI6ZEFlXyTzyVhDQkRTJtH+aXr/qaC6qu2p9D9Bgi
	JL7H6EF1sATQ/mKjVGS974LNETzMp876l4ekMWyB+X4w0ySlqiYc2ZvFWEHuMhfU2R7BDobluLF
	7g78geQwZqThcjC88bI32rBs4xkAy61NdaLhbonqFuDmNP2QA1NR6rApFiEJVF7lhnqU=
X-Gm-Gg: AZFdTZeFfyirHdtNTtK0xCC69OygftqRBBiSzJcf93H2L5fSe9zemXEsDDRiFCayqkg
	PW+ABvS5WmjsB2u60tHa9d+fNNqkgakewHSnxL5cMxq5H7LO2qUyCdfUVUDGr98gLPOrfARdz8E
	ekkBeGGxIU5ieJzSu+qrCg9mw38DL1ZPyF1v30NjVkDtAULFU1p11jbplPjOtQIFj6JTPlgzH26
	cYIOEg97xI8QTNb8YV7hp9/wTG+CHkJ84d0nTnuCIPget/+vW5S08WAPOHph08OcYmTdT5m8G6X
	ObFolTHAzK/48CV62G2cCZgqig984fjPDOmsXmCbLtB6WjKWksYQ0Pn0Db/Fr7TuwOa+jm+THHS
	CskJE7cB/ogSnm07cVEzTRhcX0rvTus/kncfB/62KWK9XPDKI+uDqwhw8EhheJxDLUR9vSsSF58
	I2fmrrVdSVlBa2mDvB/xyGVSzWaeUzWnvrtbB2/UHjygySZ6eUK01k9WfA0J2B7fkK5d1Fr5uQQ
	Z0yxMp50ooqF+ptXiSATUHkwM7WiHypczKAyuw=
X-Received: by 2002:a05:622a:1a8e:b0:55e:e89:9f32 with SMTP id d75a77b69052e-5603008d3edmr31261411cf.37.1797330304009;
        Tue, 15 Dec 2026 02:25:04 -0800 (PST)
X-Received: by 2002:a05:622a:1a8e:b0:55e:e89:9f32 with SMTP id d75a77b69052e-5603008d3edmr31261041cf.37.1797330303519;
        Tue, 15 Dec 2026 02:25:03 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:25:02 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:24:55 +0100
Subject: [PATCH v5 04/15] media: camss: Define timestamp registers for
 csid-gen2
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
Message-Id: <20261215-camss-hw-ts-v5-4-122f2ea5108f@oss.qualcomm.com>
References: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
In-Reply-To: <20261215-camss-hw-ts-v5-0-122f2ea5108f@oss.qualcomm.com>
To: Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX0Qevh7CRS0mZ
 765cSywF4piBoHrm3tUDxvPSoH3n1hRiZuG3KKZRDXaZLTy+f6d2i2id3Mk3/SYMFJ1vB9SgTgU
 uFrHHgHAqfMODnmZR1GB4qaA0R8ucc0=
X-Proofpoint-GUID: vO1TxUzPf_eZtokRLiRbWfuEmeAE3VoS
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b211580 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=3Wk6MWIrbtHnLGL1blMA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: vO1TxUzPf_eZtokRLiRbWfuEmeAE3VoS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX+yUs+DgZYfg7
 RRvtBgd2AeHzz4FIeA48xBEQUapv4a5Z9gcUCd6pgvImHWeEzK+qQvUr+l7iKhSD1S9gsxuXwbL
 bcGxlydt7Rpw4FSmhdeSIXE8AqEeZNZL8YiTOTHCi99yuBBUH+vkCvKEbbCseWNkP8OM34iKUZ9
 nzEG4xzgHvdiGAUlGT0T+zYU+Fg4BbqKg5Uh2z8BECjtBh0R9V4dQcdo1z2z2vMtkm+Mmj44PwQ
 po6fB8LSaNDkyFMPb0NwQigKA4iN7JEyu/F/MkgoD8Fd9gnTEZYCbr6e4Hl4N4xkWGEMyynz1JR
 xY+u1vsnBg0SQY+I9PY8H4FZMb4gS3a4pJZ9aiLt8o8mRX8MSF7WmCo3j5Q0voDsDk0vyhv94hf
 vPt+1ghfdn9rYKgT/T+8j5TyPhJj4q4fWu9RSecI8ET7cvQAV7zEKOUuIhLhb0aAmB5tp01Zoit
 l+ylaZK970m1n09UB1w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150041

From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>

Timestamp registers inside of the CSID block are available at different
offsets from the CSID base depending on whether the CSID is lite or not.

Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid-gen2.c | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen2.c b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
index 44c6c214f50be13dfbb8ba5d9e2e16964ded9ef6..429576b108c5292888c527633d9ac19682d06377 100644
--- a/drivers/media/platform/qcom/camss/camss-csid-gen2.c
+++ b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
@@ -121,6 +121,22 @@
 							+ 0x100 * (rdi))
 #define CSID_RDI_RPP_LINE_DROP_PERIOD(rdi)		((csid_is_lite(csid) ? 0x230 : 0x330)\
 							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR0_SOF(rdi)		((csid_is_lite(csid) ? 0x290 : 0x390)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR1_SOF(rdi)		((csid_is_lite(csid) ? 0x294 : 0x394)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV0_SOF(rdi)		((csid_is_lite(csid) ? 0x298 : 0x398)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV1_SOF(rdi)		((csid_is_lite(csid) ? 0x29C : 0x39C)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR0_EOF(rdi)		((csid_is_lite(csid) ? 0x2A0 : 0x3A0)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_CURR1_EOF(rdi)		((csid_is_lite(csid) ? 0x2A4 : 0x3A4)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV0_EOF(rdi)		((csid_is_lite(csid) ? 0x2A8 : 0x3A8)\
+							+ 0x100 * (rdi))
+#define CSID_RDI_TIMESTAMP_PREV1_EOF(rdi)		((csid_is_lite(csid) ? 0x2AC : 0x3AC)\
+							+ 0x100 * (rdi))
 
 #define CSID_TPG_CTRL		0x600
 #define		TPG_CTRL_TEST_EN		0

-- 
2.34.1

