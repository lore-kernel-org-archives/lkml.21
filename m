Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205660;
	b=Rp2U9ILD01eppB+U6UbtpQ9ln1X7DbiMkqmLrZdGE/SE1moNQX0AUYeKiz6oDHX8+z9Z
	 tLfxcculBQqxv6EtI8hPP7K0zaQ43RtJM5WHyrn0E5qqkZjom5mK3Y+VKQqSOwkNfGBCn
	 zilIbXbeKYbpoyJxnXCTJr1D3UpIZGDsLprzzWJOYhFocWPPWnK7Nq4spNKtL3Xlr1ho1
	 yXPumiS7fIsJWMFk4lZDUUvn5CVpaceP0ernjF2JbfTI+QGKGuXR5rF75HAHlNY4Mk7bk
	 mchdMxAyF7KeWMz0edUK+ez0MzHW6U4mTrwtsoQkoQ/snXfO1hr6UZAxldS6aUoogPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205660;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=;
	b=gzvV4RV8LjKA58jTdkIoO2N/Wsro6yRmlnhYsnHOGSSwTRaEoNIX94a9vANeclheoY5C
	 2k06Xrm8Q6Hkz6jCcrE5C0QN4jML8p8pOdKez6Tr+bFWaORP9xBcwirFRsRhaZ5t8xaOA
	 bU6low1qIpNB9GNXq3Y5gRtyays+ezH+XKFd5yzViDi8+eLYy9bK5Ns9xJiGKT8Hxctb6
	 zhUnolEM2wFCuagUkfoc4JZjGuE+0J5/kiTF3agg35ul/jlRXlKlEml64YcDFA/Tu/n2O
	 SlugJ4//+TG9nffSlDeoCrWL7bqBRLY3prYXRCV8ECwi8//pr6rjJ+HdSi6X/1NmfAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AhTD+9FD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fXVQaR52;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2263F606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2263F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AhTD+9FD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fXVQaR52
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qCvB1566422
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 10:00:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=; b=AhTD+9FD7SjNvFln
	tsZ6jR3dokCloYNCqb1wy4OKdTfEL2Ptsc4poaBsGv4Fz4iM8b+oANZ2jP88/2wJ
	6IAuPPRCQBpV6idAZqOR2/XOcWTCuwfhvQmmCUTRvkJChcrAkjJb5uVipw6EpVw7
	GmwzLh4ikR2Np4HKSyhq3gH+PqHB4g/xReEmMIKyIIq69bPP71X2bCbG6g5pzU7U
	T0CpmYPBRO5sTfjjvKkBfV0WjnjOQNukP+51X004XyCW7B8YoTN4nlwLmTvTf2f0
	8JNdj6EerH59Ac0cLxt3o+qLiAihaYKl6tHLNUWpN2bmsfTBYbJnf+hD+CHDVXV9
	P57qAQ==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8ax31-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 10:00:58 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-5363b06bcb2so243655541cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:00:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205658; x=1796810458; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=;
        b=fXVQaR52FnXqh/jGfQX3jLO1iE01soBx/XuyJtasDZpC8SdWfzruku800gjOpRrgLG
         mKEjdOuAW8UFwrcUGLnjXjN9uuIzJD2hMgd4zyfN36Q69hVXOddA4BQRlf9NdD8WqwVS
         adSn4jjf1lcW1LsO6jttL+/MmsaXGVBoHuy0Cxyg4N3pozgmuPuSIKp1RjeEgfT6URMi
         FeovzHe8kH6jwgtksGfaiyXftOU84dz0VQYKMMWVU6RLzJ0iJ6FjWV/PtUhEyuwL/vUA
         eBj5yel9LElhIyWHpX2aqDY/iOC1/jtZC9Wngj7dHClEBzyhHHn7VB9aoDxhs4Oj5Eyf
         q7ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205658; x=1796810458;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZllkyOWKCyYhQpElM8yhNhKnRAGexcUoyxNMmbmGUCM=;
        b=PJq3RXhZHAOV4HJXNXguESvVY3npKNwNyv2sTQyvJChkEj0nORimepB8EHlNYfvYiN
         PDImXoh1RHU81OlSuegJ8ESUyjAkKxdpjbtryogCT0Ns6IFJNWOfBe2yQaiytfjxhX1e
         hauShdLEocxvWoqnTOzp/nQ5YdLJDstJwfbwhuV1R9AikYoE2BdM67SpPebJqMYztMNC
         vkOwNTNHhPugc/lo+VVNgllbdrJUBHRT0bcUc4qmQW5lE2zDiSj0r4CmmQSyuL3s41o+
         b/fEWOv9pUPOV/LfA1zDx8ZbOnuUIjx04w1kK8YDGBb3z41i9aKlSKcP2cHOPMdRkRpa
         0m7g==
X-Forwarded-Encrypted: i=1; AL+hErGelaTZiNNIzXRGPtKBCs/wisG6/QOreRr22VKPmE7lkVwLkCsu4lSqEkSvYa22qcEkATurU237HZhPTr0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8JA7rAzQRFHNKAgDaTMxrCjCYSgadOAJilKg4W22IGghKYkbd4
	I11GmJhlAZH3hf1ts429xb/kJClQf+Ce6x7eToV25VvXtuVw2AlxF9YUSTNT4VDgUFW04Keedpz
	L8wJ+RXXSs51oKbAQsg3nBQfHtHIY+LQVCZfnYvrfHXVTsHH1qVUy7mUUT5Tf4EHPs7o=
X-Gm-Gg: AZFdTZfCHj6fZcFErl7bbZQxxiDdgKry02/EPWodJTbQ1Maj33tastG9ABnjTBw3sP8
	K3MrsO98ONSckIqklaprm7IcIUHtWIB9fP03xLprXa6exWooCvvZKqPLOVUDSF0q7OmHcylRhG2
	VK1ranlJH+Cj4/LeZAiOOLmnIov3v8ev/wWOpwYFi/A4e9p9LCkJ8MYbsOhQpZYa2DGTYyfJzuf
	KIROSgoT6u/1PqyRUEpS0/UV0dxsNtFPDEC1C9hHdGWle37mzyLsw5xWqC77GV07CWdzkdqZI4b
	NBrZeSlKSLjjZW831OrTBnmjg/hBiK2al/aah+i/bauEFp08DPdsoZr1cdaxuCd2tPIvmy6wHOB
	x+9trLrfVf1/O9/hHplO4Qdid45+cifenQF6SKOJZQmjHdqjdcL7jrJgQoyg/rsQmM2TKyLG8Fd
	UKAmUNwie8yKu76eJduie/V6R8eBsdAUPsZFUgCPd6mQ==
X-Received: by 2002:a05:622a:1f89:b0:55b:8a74:cfc4 with SMTP id d75a77b69052e-55d76b5e88cmr698199801cf.76.1796205658239;
        Wed, 02 Dec 2026 02:00:58 -0800 (PST)
X-Received: by 2002:a05:622a:1f89:b0:55b:8a74:cfc4 with SMTP id d75a77b69052e-55d76b5e88cmr698199231cf.76.1796205657636;
        Wed, 02 Dec 2026 02:00:57 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:57 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:39 +0800
Subject: [PATCH v8 07/23] media: qcom: camss: Add PM clock definitions for
 SM8750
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
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-7-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1035;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=oA5Bz2G+ir7WnE5jUFAf06YCARFuUjSFArGC8yoDOeo=;
 b=P7JZbPpnoNmUv/pjAvfccpkop1EQYONzwMrRke8svz73JdcG6oGZjodsVRzVlHX/qA+LumCMt
 cG2m3ZKxaOIB6ZHpJupzxJ10qh3ZUhru/3HxSDsoXJPPTX/5lSosaCB
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX3rj49cVfvfyU
 n2OG4mfOjvxcKJJri18kdZFAQT0Imd+pcnBG7qM6LHGeOoyRgtTdQZSPe1Lht1IvfR0hh3+6X/R
 e7R1xuZcJNC8QVEIRXhsXDtRUyYAjsE=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fec5a cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=nHBY7SwiCRnozFZ71QIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: t1Bq3XJXUrnC6F92aOGl0ow2QxrwjwJz
X-Proofpoint-GUID: t1Bq3XJXUrnC6F92aOGl0ow2QxrwjwJz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX97KnEfOQtMm6
 T75ULaJQDkhmQk9DSXxiKbwYfXw8dI7Y4gvAVth5eM11UqXz/Uak0a6fXRAHVaZYI/vvPp4wcy/
 W0s9JM69xiMsbneVx9EzpDffiLA0j3z+GkuB6YE6qakPNzgAkhV3hiuKNeMKu9fq9kkR/p1BDN7
 01NZQnky0KgxUHb3NtrRkNQbemmNcscYRmtCFbspTEwHvN5jzC3CprW+CzMeRxsH8ITgSFog+ZJ
 CuqP1xB3qBQzv/Q+GA4LV1mYEIUtm6ZgPevWa3HrumkM8akQ8z1kCvOxGhNnefQ1pTkIsvQ3FWj
 zvgu1ebkM5+Oa4Ds47AMCw6WndCAkcvv51j1ekTt/AbH2Ud2ZuGQUAGGveC9kZ0aiEyfoDKmF6G
 5U3edQPU+H8yaEGD1lRyeuEZdLlGqTfdsjeozs1NITecfkhz85Q9SuosFiGObHAQTbTPen7qIi+
 oUxmDqu1CbTsDqCuzJg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Add cpas_fast_ahb, cpas_ahb and gcc_axi_hf to the PM clock list for
SM8750. The CAMSS core enables them through the shared PM clock helper
when the device is probed.

Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index b0a1ff5ec1f913a5af447855633e5dd46a39de9c..18a20a80e4261ed94ef0ca452e657dfbf50d3f5d 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -6420,6 +6420,7 @@ static const struct camss_resources sm8650_resources = {
 static const struct camss_resources sm8750_resources = {
 	.version = CAMSS_8750,
 	.pd_name = "top",
+	.pm_clks = { "cpas_fast_ahb", "cpas_ahb", "gcc_axi_hf" },
 	.icc_res = icc_res_sm8750,
 	.icc_path_num = ARRAY_SIZE(icc_res_sm8750),
 	.csiphy_num = 6,

-- 
2.34.1

