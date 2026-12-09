Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828948;
	b=tKpRZpHJfT6OwbAzOG3Ecf5yxj6iFkgPpTveKn8M0aDHTa1/i+D2QI74KdEmzevrcQMr
	 Up4EC8YaERwcdCdQsSCkk+V27k5yb9E8eWlPNXCdvVbx5D1Tj9xCnyMro7qEE1CU4lksS
	 txKPqeFhGW5I+xx7hILtWLtBBtt1Y9kKflvQ1WyuH9MIOP1NqzZkjX18LS5Ti0Zlktg+z
	 Y3rCK7GkMyyiJP9FNn1xqT1qX+OaNs4gdkVaYqiQ2J2nR9sPCD22emSTi9l76khrnwwzo
	 SloJUgd+WNyVgWJspv19R+Rrzi74hlF76/EBZZdMBkbNcuZeXqgGTwx+AFomyqE/r3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dlUkAFah1pDGr5QHrYV/fCibSgsHOCGU+1f6tDZ5iKU=;
	b=h97hI8zhwKzrEYy3aSbJRaQRNFSvGWVeih7FcqAiF60465X8asNn3lsV/mRo19+rKCJ7
	 +m5tteTULGJk5kWPyyUmfuVomCC2GKSrUEZPWGZO8KWiIGOyzSlA1c8SGo11hUXGnYZK+
	 heOYXnN41atXJpIZhRH2kF2jplUr2OGcHCWBXbJamNeweZh5ugvJWpH3zQb8H8LETwaVx
	 2SDsY1BJ5NJB6XJmamYzRlAeUwULMYHt30Gr9or1LSaLueV/cBIkc25ID398B2n81wEWA
	 qv0pLYtRVKgZg0Amj9elJwFxL/eg7EGfRfXj0h2OC9P8+IqGIYzNUDcwe1DuHfSOgpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vdy4cBt2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fcV275pG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 253CA606A698
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:09:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 253CA606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Vdy4cBt2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fcV275pG
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9EMGCM2019511
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 15:09:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dlUkAFah1pDGr5QHrYV/fCibSgsHOCGU+1f6tDZ5iKU=; b=Vdy4cBt26U2i8MPH
	oWeEZ1WAmoRTzq/lxJ9f8LdNgEwMN3tFPU7WXc8VEk5fynDF+ys6VBK3eL8RxdeO
	h8WNEs74DubHwZqWsvuuQAIR/Z3hIRWttIL/BSlxobXKxd4pEd3x3ijcbA5R4yZW
	H7ktJDuWsyKC91ISZ1vUBbXkSTxAERqifwUKEP/mKWjXzBUC/RUBCthIRt75PfI9
	ciUsV5P+Zwtw5/NRxulRkOYV3v0DNwtGQA1mEcdtGUvwz2Z+f/+UD7jx0ArikZJ4
	xoXYMEGvQQ4aBk4bv2VXnbStmr3GLzcKjIB+1HcEr87gYwRLTtGpe0+M6Ky/teHX
	Yr+Ktw==
Received: from mail-yw1-f199.google.com (mail-yw1-f199.google.com [209.85.128.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8pn87j6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:09:07 +0000 (GMT)
Received: by mail-yw1-f199.google.com with SMTP id 00721157ae682-8b30ffeb2f5so16479937b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:09:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828946; x=1797433746; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dlUkAFah1pDGr5QHrYV/fCibSgsHOCGU+1f6tDZ5iKU=;
        b=fcV275pGjc/duXc3CW4693DdXY7iFu0DedbRp0U2dEjhZMiPiOwY9oD4TY7Q51t6MT
         ai1iWAc5SWGHUvMoV1wDK6YNthy7G/+hJp/tGIv1ax++2XdeZPglAxuyTy7EOqmXLhMJ
         Qf2Fae106GOrgFMdoTLiFmfhVSDtbGiZCmcTTBwr2dfq9cU6R32KNi9Uwt3GVNLuNoEe
         o/ooy1FoYVutbfRtYpPZJcqWlX99jOdfrx8RfzayHkUyLHYpfIdnR3GsZkWY5slTPRba
         REKQNbuS8o6rNxNFWBtq03VFPrAUcHBOVEkK3p6RYm4qlgO+WSUM6be3jUb3901CH2LQ
         B9fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828946; x=1797433746;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dlUkAFah1pDGr5QHrYV/fCibSgsHOCGU+1f6tDZ5iKU=;
        b=L+fDMoGOblsNNVekDBzKxhRF1o/ff3u84KKMGJ9IcsL8gSiJ0WIHyfM6GK61bafoYv
         kfIQhNjuOxQB27aQ+B4OYneTQayPFu0IbLLgdjJKKvWeWrqFdl0Lo03NUbIQtxeb8uiZ
         OXtOx9MTGxvRcSeQXRKioeKI9nj9teaZWXzlranyz/a9h/mOIjnqo3CcQpsZhbiiRDgk
         8twOgFN+p4Hu9lkIcRZk8tNRAkNaBtohaZPJtr8wzaRbug40ce9m5gdUbp8bxWz14mJz
         eKJh2DBsRilLUSHHPjZypItUo76OZh1As58wNAokNnMhV4RX+TWuOxhg8GvtLZLGe70R
         RUsA==
X-Forwarded-Encrypted: i=1; AL+hErFtvbXioDa9/JxsDDJYCtlRja6vh1mI2D9nfg02JNWkI0xa4RM/NtWnbwh/9hl6ejJoklGZL9ElxoMrNgk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Lkhg14q8v5ZenUuEyarhSTIK6zNi5E3Zh04M9jjhIvNpq4bQd
	iOo4KEjwr30Ymn0vDzCrxoZLjZyZoUUIpcCssJib2TIGyXvUAqzVndslT0p0whtz36RnYHEEEEu
	Nmeydd3wZXnOHV997SsqejH1+zSWDGlWebeXN/ClOVvaJrvxqwlC2vGnqsVjFdN2lNxc=
X-Gm-Gg: AZFdTZc8GZpJlcBHECB1SMRgbrVnEbWV38o4MsGZC8re/kHbwZHwyAEk9uk8/ziOKaZ
	1bfFj1T4R8rfQOtRNceS+qbALM+zY3Y5u6DQ1jPqAhsTs/W1qceq4zSt1mdzSHwzzsbrxjk4TOT
	wlJzXaDg9Y6F1qFMy9U9KR3SoT7qr6C4Igmo7IT6L4mnGADJwQj3XmyQCNTBJg3ZJjvmEpiklR4
	9oH3UqsTz8i/IaZO7+0QA0Mzri7FcJsOhFreKEq8JaQaIsg75/uBfSYRcuks+3wBGpB8Giz4x9y
	oZhKV8zfgp0Ncu54MffFCdes2rCjdWo/CfBR95aGDxrbUa/zpE+KX4PkiWH3s7xa9gZvzFTX9/I
	TZ5yJb6wpMqThseI3d4HcwytsbI5BwqJryAs25fdReUTEkt2vU2jpcnBhETpKcii+1oT9wPNiSV
	7MVfUG60jyx6uDnrnfLLicgyRuzcDF1x/o79as5AF40PuiV7GmYI1T7GkQjMn4eRA=
X-Received: by 2002:a05:690c:dd3:b0:8b5:4cff:d81f with SMTP id 00721157ae682-8b735b41259mr15108827b3.42.1796828946370;
        Wed, 09 Dec 2026 07:09:06 -0800 (PST)
X-Received: by 2002:a05:690c:dd3:b0:8b5:4cff:d81f with SMTP id 00721157ae682-8b735b41259mr15108437b3.42.1796828945728;
        Wed, 09 Dec 2026 07:09:05 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:04 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:38 +0100
Subject: [PATCH v25 06/11] crypto: qce - Remove unused ignore_buf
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-6-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Udit Tiwari <quic_utiwari@quicinc.com>,
        Md Sadre Alam <mdalam@qti.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Peter Ujfalusi <peter.ujfalusi@gmail.com>,
        Michal Simek <michal.simek@amd.com>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Vignesh Raghavendra <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        brgl@kernel.org, Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=2066;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=x3OlcFPgbKiik1SKfV1TfJwGI0sLY7GugTzS3IHjgKs=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW7800vpHBPknNJOdAOx4/Dv7ADP6IAR1CLnC
 i+UgtAXOOaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 w019D/0WfNF+vphuHhWxt4zDqqbZV83zvsi9vz3bZQ9M5bP9VunMDSpHRd3VmGoAjwdml3KEeeU
 Zp8B0wZgTBoB+daALNbDJ2spYIi3X8OWfWyfUGzi/vR3ZLrv4PayzPjLq6oNbWWWhZMHS1oOL/d
 hW26D3EmVETW1nvgordK4TTvMLKB7myLXDsyJGWt1iwG7CTToi/F0X+P72REL5LRiYTc5cbA9T4
 /zjJGj46loCETBEjzA60h505bQZtceM2ttsvtC4ZhmwDcCTKq2mx0NhxaP5+WXlBU+tDssurG3E
 QreSsMGXdHDhiOJpMzH5SWdDxsS0lUyiZHH48A9rhUSblzWqIvJjjF2SwFZSdt9+NeDCT8utt0v
 sy96XddSOtBtQBUaSaGW3a8VIVT/qHo73J9LeH57kU+cwgzg3kddMn3fU90Kemu3WT2Apj4FQzF
 4teqmIncg1zOQW/KZLCeVBmTnsryNt5H3IdX6mvGnZXlrDCwgyrAzbdRLrwbRG+8v+vn/xWwQr6
 84bHUetm4Stz6vfS5nAI5jZV/c5C8pshQLCYvwAK+8X5F72zxmFCAr2VS+edmLieLi7mKzp30Qz
 vTnaKMkBIx5TclU6oR/XX+y9t2XrvUsZTnPtii0Q58fKTo4Zd/oG4mskHNQx3F/oMGiRkJg7t13
 eEk3KXhMSDs1eAg==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: _ZOw5kd2sdY8MtduGSIB88P3Zr7M-Ivu
X-Proofpoint-ORIG-GUID: _ZOw5kd2sdY8MtduGSIB88P3Zr7M-Ivu
X-Authority-Analysis: v=2.4 cv=W+etxhWk c=1 sm=1 tr=0 ts=6b196f13 cx=c_pps
 a=72HoHk1woDtn7btP4rdmlg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=KKAkSRfTAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=tWRRbWwrKX-5tUpmLDIA:9 a=QEXdDO2ut3YA:10
 a=kA6IBgd4cpdPkAWqgNAz:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX5R62IDNGezld
 hTm4T3uxDgYbAo9DEYimAjDyD5fo/Gj61NjfSLv4hVRpQxQstlvJcWebhqUduJnc6/3yqxIWX/S
 qxUQSpAHtYqJCJY62YlEKjGCAlXOCaw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX5zjoy+YC8Qx2
 3TDeO52yt96wCrRjg0ozF8BcGUeKZlkKKfNeuk5PFifaFtyQScaGFkUKGt8YbBKXfnayyeOtwYB
 JB+6ji/QDAEB3NuWqRi8pCVut6TYndTqjLwaeQfkitTjzb/lMKLZ4hH8nvyy4lHWLF0lsjAZBfW
 WAatl+soSj9/2s8v9+Yx8zwEMKpkIauvIJI85VQFChzQmgUL5Ccp877D49xBRycHnOd7tUiqF5P
 i32OvZgV6MZTksCjTg8/sjwIhp9tm7hc+/7CM7PJHr7FoI2Vsjswzkc5HHgDXJhymfQKB1iE43V
 OXwlr6EM57Gdr/tWgDsHKYUf3x+yoX1IgIoBuQHq02iKEGdx+RA99QlVzhU4pPszZPLzZK5DW7h
 xlBUcK0NJid1lyaUe3VcA8TPIVcUP6Mz4Ii/G4QfemE4dBP71VuqulTw1fC79XzrVOionTtyGuP
 bkXdFt6JnvZl1rCnAEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 adultscore=0 malwarescore=0 lowpriorityscore=0
 phishscore=0 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090057

It's unclear what the purpose of this field is. It has been here since
the initial commit but without any explanation. The driver works fine
without it. We still keep allocating more space in the result buffer, we
just don't need to store its address. While at it: move the
QCE_IGNORE_BUF_SZ definition into dma.c as it's not used outside of this
compilation unit.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/dma.c | 4 ++--
 drivers/crypto/qce/dma.h | 2 --
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/crypto/qce/dma.c b/drivers/crypto/qce/dma.c
index 0df06e2903f06f8b966fa58befb26efd5bc50a68..8869b77484d8ba938f2b55be19cef4d1b70ef2c6 100644
--- a/drivers/crypto/qce/dma.c
+++ b/drivers/crypto/qce/dma.c
@@ -9,6 +9,8 @@
 
 #include "dma.h"
 
+#define QCE_IGNORE_BUF_SZ		(2 * QCE_BAM_BURST_SIZE)
+
 static void qce_dma_release(void *data)
 {
 	struct qce_dma_data *dma = data;
@@ -41,8 +43,6 @@ int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma)
 		goto error_nomem;
 	}
 
-	dma->ignore_buf = dma->result_buf + QCE_RESULT_BUF_SZ;
-
 	return devm_add_action_or_reset(dev, qce_dma_release, dma);
 
 error_nomem:
diff --git a/drivers/crypto/qce/dma.h b/drivers/crypto/qce/dma.h
index 31629185000e12242fa07c2cc08b95fcbd5d4b8c..fc337c435cd14917bdfb99febcf9119275afdeba 100644
--- a/drivers/crypto/qce/dma.h
+++ b/drivers/crypto/qce/dma.h
@@ -23,7 +23,6 @@ struct qce_result_dump {
 	u32 status2;
 };
 
-#define QCE_IGNORE_BUF_SZ	(2 * QCE_BAM_BURST_SIZE)
 #define QCE_RESULT_BUF_SZ	\
 		ALIGN(sizeof(struct qce_result_dump), QCE_BAM_BURST_SIZE)
 
@@ -31,7 +30,6 @@ struct qce_dma_data {
 	struct dma_chan *txchan;
 	struct dma_chan *rxchan;
 	struct qce_result_dump *result_buf;
-	void *ignore_buf;
 };
 
 int devm_qce_dma_request(struct device *dev, struct qce_dma_data *dma);

-- 
2.47.3

