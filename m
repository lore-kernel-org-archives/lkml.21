Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330300;
	b=kbt/8UZ6+Wce8QG4ZhIsuszXHUu3z4tm3NQnfytZ9w88rpXnE20M3Xw4Sk7O12dQBpTh
	 ZG74jI5fpl0e6F+WfwZwSlxUCw24dvMXwm2jMaZ0F1AEcX0md1dBMxPTrQpFIz4r2Cvc3
	 M7XlpR8hRrNrhKypsQJ1J6DnQbCOF6sei3eXP9HI8rVeAYMH7Onv/DCWgR1MOPe4QqoQq
	 jEdJUvoqVlglX9qSq8FUiRocdvkbaVpk7lGQo7321unRjxLoR3X3/3TCvGqygfzUOYaoc
	 owTk0wapBowGIHUkHIHHDrMCh/++egjb0CxlpbQJsGwuP2A7NQqwziCx56LPw8e/ppg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330300;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=b3e0h+y4r9VEap/JwYRIuvuR//Tk/V0/+OqJZFjsLjk=;
	b=4df2oju7LHCVkQ8d3NnmLebpeOBnaEmf5n89Mpt+Ilw/+6WB7CIgDhaI67e7A5po6qTO
	 fuX203BI6bFTJN2kIqaCr6IwNMXqiDNwrbGFLXS3IHFRHA5/uivW4sxPyhMa8Jj8q34fO
	 FOPH22PX+/op9ASuAL12CBdjiEp4TAXcX1oJhOJKGgtanbdKnJ/w585b/KdFa6D6FMVEG
	 lsYOrqJb38FntEAY7/Myth4klhpVjAalsKtanAt0Xw+d1BdorZDIJpg12nNHPmS8KR4ep
	 6jACIeIjrqnJEr/7EECnpDemkc+bcz4Q73StRcQyC4QDOiNyY5SLC7dcmFKblsEw4Jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lTfkqxAu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d99SMMn8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE06606A339
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:24:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DE06606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lTfkqxAu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d99SMMn8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cqU63917663
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:24:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b3e0h+y4r9VEap/JwYRIuvuR//Tk/V0/+OqJZFjsLjk=; b=lTfkqxAuoMeWqaTn
	mX92TKFthjvnHKHYTcyr8DKRgqLi25GWdg3+OiIG2Qe8Yxy5XOY8EtZTCeo+dmRL
	FOd475CF9Q8kuWdVrSewiSE4wMHlyVSpOYoSlNVsQA08rUXLoKC/gODMB2/slhsg
	UUodexbMtb6mEAEVPyX6AGsNbYidw/dwc8gZ+wbm3ZRPTa3UOZdBI/viphtG6GqJ
	jK0Ows5lpxAkqOs+UIQj+fE30o7khfIdM17DbyxkWqHMmfUJWKyuB47XTf59Fofq
	vWPr5Xv70d/wiNG/oVl6q/W9N7aenJT+FEUK0ad7v6S7k8DuuglHAlCPZ/KheVuN
	AKBlNg==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgrsd0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:24:59 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5363763b556so8703311cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 02:24:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797330298; x=1797935098; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b3e0h+y4r9VEap/JwYRIuvuR//Tk/V0/+OqJZFjsLjk=;
        b=d99SMMn8YdzSP0rYnL1Vm8LGRfGN0j78jLRrGTMKsYOryWr6T++lfGyXcH9OqF/IKT
         oeIvddYciE2YsM55l4tYFeJXqKbYiH/iZMtlfcHhsBfevgP5W5XigZIKazbqg5QhCn8x
         ut2BST0t2pgUM312BxACGylDGJGV4zXhnVfB43+SSHctBhaiE2DwzJpGQtkNcsO8RuI/
         x53RnMf+QrI0wjjwploRs9ZdGGFjsStByDiNZxOOwrpdihIzXiUBi4wIJ/lkCBdZn9KJ
         xVsEemR3J88VAunyIHEuV/ZNyxoH47XtJ1z3yOzvtcAwWPg6ZhQsNPQDKikyK+EY/5mx
         ISDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330298; x=1797935098;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b3e0h+y4r9VEap/JwYRIuvuR//Tk/V0/+OqJZFjsLjk=;
        b=ZJykZWg0M0aMmP5TTzTSpGY19WSNKm/4h6RR8WxI5L1NfGm4eQEz5kMR1cx/Thcxl1
         RhQav2zwzLGBb8HzAIgnD/VSr8e3aqv+sPh420JZ2FdXCWwy44daiEl1c1TekUV10dQz
         hoZS+ys8k12CXgDp5fuHKZugHYFalq8ZI7irSVvdSqTwOpKttWmAl1dfD4fau3CW4A2u
         oevqNK+vEWgFZkahpHAx11ZYmRBNF0lhcOrOp6E8qmjexIop3ZqNwipW9mn7cPVRZjY+
         Ni0TpEA/0M0LkbPvQ6tPFsTul2OAgHzu7sqFnkafglV4A3Rfd7PrQEgnde9s23/oL3Ly
         ONyQ==
X-Forwarded-Encrypted: i=1; AL+hErEtMVczZ2rldyKX282Espv2AfMl1clHrLx0K3W2GcVyi9gapBii0TuJf6N3p8n4NMMcigaxz2Ok90JmmTo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHrVkgQQq5RPDdK+t0HVXqOZRtpjOoktN5xNfIQfRwjwJ4sM78a
	ohL1U/TJMDDeNGGiGkkfv1R1lQqyTaUlEn6QI2j8ns48uiDZeEdKraKf+TZK7/4yHmBqFXSDfcg
	m2UePqbU1BlO31GvxYqxInTQxtmHQpPdKPSGZJtiR1RCmasSkW0Fs3FXWDkvXbTIIl3A=
X-Gm-Gg: AZFdTZedijKdfjpm+GRFe1L2m5rAiaYJl/o/NwjYozT9hjYro26ejFMAS+fo5OHtzOI
	VIQXtGPdk9/J+VjjbpATkFOXnx3fShlAzACHcF4ELal5EgBdFtKgqYf6FllamHlY9XPNi5qO+8i
	+SJZSmiQQwBbx2DZIhUDnkl1+IQ2VuYpzV8YJ9daIm+EC7j8f+vsAS0g0IGkJQNqFZ12twZrrSH
	91zYjOl8Hh+rMr/bd5q81dsC4xCT5GcW5R20PYPS24M+lnQSzzRjDzqZtIrcu4trTKuA9AtP5Ed
	4v62zeSH4c6f+A+5gsTyLVrkrRe281HfjsyVRW6B36fVtFpUq+8sbHyhrLwZCDoBTPAC0Eg+b96
	Yjr5FYpjy6v93l7PahAezzC3Pnm8GH9vQjzR4p3TGKe9ix3GuoiBusZARnmsCyzXQhX/uTzjPCX
	fY7jUj9/+fpzlw1pkEnWGh1/BZCY6Re7ZD3m77m3X0E97ckmY7ijs37VxDx/CjwSXraGBfLv4mR
	7u2SLj4tVVxv3mjLmX6+OW/kkhiXFHiIaw9R9g=
X-Received: by 2002:ac8:5d15:0:b0:55f:cf8d:7d4c with SMTP id d75a77b69052e-55fcf8d8942mr124070441cf.47.1797330298329;
        Tue, 15 Dec 2026 02:24:58 -0800 (PST)
X-Received: by 2002:ac8:5d15:0:b0:55f:cf8d:7d4c with SMTP id d75a77b69052e-55fcf8d8942mr124070201cf.47.1797330297911;
        Tue, 15 Dec 2026 02:24:57 -0800 (PST)
Received: from QCOM-eG0v1AUPpu.na.qualcomm.com ([2a01:e0a:830:450:1de7:174e:8f08:d5c7])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm558981a12.3.2026.12.15.02.24.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:24:56 -0800 (PST)
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 11:24:52 +0100
Subject: [PATCH v5 01/15] media: qcom: camss: Add csid pad to port helper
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
Message-Id: <20261215-camss-hw-ts-v5-1-122f2ea5108f@oss.qualcomm.com>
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
X-Proofpoint-GUID: SD-h7x3FP2OJfCbTgYG_NyHtZUfQ9Wxn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfXyaD+ZSdWKUY1
 8dwNWPXOu6d7Kzl/YQQJa8VHwpHeO/dA42gX9naFl7kkKtZbu7XVsV9KEkbaDi/JDaDBbrlrANH
 cO9AODCWWf7/fmTb06ue3IDk8hyhspU=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b21157b cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=KKAkSRfTAAAA:8 a=gL8YbPdMY_OOZm72eTgA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0MSBTYWx0ZWRfX+dLHdkzLuYei
 +srmlAXcJl3xz0WS8l4D0uvZTzb+Cmk6/ZGsuJVKvjcOARwJN1kXKU9cmUFdcdeNB8sa1st73Ju
 QArbsuPW6sy0ln312+Es+fsZGxIgai8QitBGrhLnpllUNJ+TVn0rzSMOSryBlGhWLZaySyv5tMe
 e3vgBzzWFZPsCjPVvgfMqisTICGRLWrVXlfEhXnKgwm8oS8cmUZSendQj/OkHwGBMfY82gQ3RuC
 J229roJnWe6PJwNwSJFRqNJbIZ7xiVt+rEnv7Qqpb1jdGPzwHkvaacjniOzrR1NFSneC+O24PMv
 nz0loHIoAWo0HQYHTndIO3fXHHcwkgtT+Nz3/f0X+qIk3wfPZOHxMQ3etbzCCtfxDQJK4ZgYwtm
 8asVH7KcmYA9aHr4hC+8MXfcfMhzB4d/9p6G36a/LNH5DPlnDtFbGZKD4hOk/alyJIKvV8Ofrda
 SNU8f0f9Qdly0dG1/9Q==
X-Proofpoint-ORIG-GUID: SD-h7x3FP2OJfCbTgYG_NyHtZUfQ9Wxn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150041

From: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

The function to convert a source pad number to its port
index, and use it in csid_get_sof_seq instead of the inline
subtraction.

Signed-off-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss-csid.c | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/camss/camss-csid.c b/drivers/media/platform/qcom/camss/camss-csid.c
index e8ecac3505b7789f84ecc233ebe62457b6690ff1..4a8a8295a9e9cd07e6152adfb8776bcb638af9ca 100644
--- a/drivers/media/platform/qcom/camss/camss-csid.c
+++ b/drivers/media/platform/qcom/camss/camss-csid.c
@@ -1351,6 +1351,17 @@ static int csid_subscribe_event(struct v4l2_subdev *sd, struct v4l2_fh *fh,
 	return v4l2_event_subscribe(fh, sub, 0, &csid_frame_sync_ops);
 }
 
+/*
+ * csid_pad_to_port - Convert a CSID source pad number to its port index
+ * @pad: Source pad number (MSM_CSID_PAD_FIRST_SRC or greater)
+ *
+ * Return the zero-based port index corresponding to @pad
+ */
+static inline unsigned int csid_pad_to_port(u32 pad)
+{
+	return pad - MSM_CSID_PAD_FIRST_SRC;
+}
+
 atomic_t *csid_get_sof_seq(struct media_pad *pad)
 {
 	struct csid_device *csid;
@@ -1362,7 +1373,7 @@ atomic_t *csid_get_sof_seq(struct media_pad *pad)
 	if (!csid->res->frame_sync_en)
 		return NULL;
 
-	return &csid->sof_seq[pad->index - MSM_CSID_PAD_FIRST_SRC];
+	return &csid->sof_seq[csid_pad_to_port(pad->index)];
 }
 
 void csid_sof_event(struct csid_device *csid, unsigned int id)

-- 
2.34.1

