Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251865;
	b=H78xDy31hE/sMNgzwmryFz/kEzsJJFe2kBWvafN+2L82gYUa/LdqPeVcsdtPhpE13WfI
	 p1p2SJ33hO5E8lRyFRTgb+KaTKmJVKJKmjFZ4x/Ltx4Pvj+Jh0ask292Vm0Nhs6oNQFQE
	 jZUSEIsEzS0E3Rt4fohYVBsRx/D5d7s6E2g2XkSmPICNQB8rB5JAmM6EPzNeNELOvzCDH
	 fwBu6BW5r9Ad/9serZ52ygYs1I9xveipTx1+DTBnSxsEFlRqJ0pCKKJR5glT5fKWmrZUl
	 BM4H5JiT2Tkh3EZOJ39giG3hwRBkvae0NJBOBufB8x06NExs+mMeLEYO+fWuwYzFZzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251865;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4etYVgGBBMpOEp17aQjoM8kaqkqNiD8bXqdAWkdejbQ=;
	b=yTmCFcxArXydy9TrWAtQoQF4whZ/eT1RLs1vtggd0+dv6ftwW2dxdQX1C9jJyVashMYy
	 w1s02/vSjPmbTtQFpYnBoc7RntUGBi74BeODzK0iPMflfAdcar6nTWxcvnlCTlESUfeHp
	 KdxyeTpYFjIeOD8PsO/uWERz2/Kqofw+dTp0avjGKXaKM+d3ioSHcDkvRjFzqDYJYcPGY
	 sKDBE+1b6ALbsehnbERMyo4EL/LhAQ1U6++ygTOGKh7gQsyQe5vaM0B8eozkLnyFM7tt3
	 9UfNy2o76Mz6hFFS/tfBcqRrMBYPtAa6hpZM9VI/WBdc1oUl7ok0ZsLqMK5A4RbGV3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LQ3QWJ1W;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QICJvMcr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97973606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:37:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97973606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LQ3QWJ1W;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QICJvMcr
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHJ213345140
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:37:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=4etYVgGBBMpOEp17aQjoM8ka
	qkqNiD8bXqdAWkdejbQ=; b=LQ3QWJ1WjfUvRuU50eFwVG8yk3VIY3xJqAgj704c
	I56qIqGF0byCbecqOZz30aFGxEYyxtExB/+tC3Llm0ufTrYx1nj2RXzzK+eN77rk
	HS9VWmg6C2eZNMzAr0CKM1I5rCdLzDzNkxlvmEE5sg+WBT15SyYzAh2qGZ5vu1wF
	9xoQSH4lvRVP9UEJUCjrb4qXzOwE/UmZKsR+1RwRZmgYMYP6FyoChrh1ZfR904p4
	A9J1//GIFJaAY5vtntk/VX2IatveSRaShiyrlfwKo8buOvBBuD0B7Svl72PoW18y
	r4Um2lmzfTm7te6w3TOXFOpUNIPkIyRvbZLSELTqB6EuAg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1krbe9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:37:43 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55d53d0bd3dso50798471cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:37:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251863; x=1797856663; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=4etYVgGBBMpOEp17aQjoM8kaqkqNiD8bXqdAWkdejbQ=;
        b=QICJvMcrcVTyyPaOaIUXHR+0EbB6RNUD/hclhNDYKOOX9xI/oErZeu1KUC/pQqlDib
         +Jh8lTXZJLtMIW+x8ittb9izcE4s52Z6wO9s1fAb7zYdThEGA/nREutXp2J8bj3nl/0a
         8e5zhopKFn/qhk6wJcPYTiVdObZ2K9+qdJ/Nv2jMWjodYD3UaQ4XzR8TfhJvW/CRQtZJ
         PlHMi3M7LV3FbigyvFKLeqJjI4XFvTLgQ8fms0FnArZcPyp4u8a9HjiClHj2DJ1sVUaP
         64Hqmads9xHVJe1leZTVlDQTN8c+KVrwk075QDSpvH3/1Fgz+FBFOCsIk70EtfWhq1F5
         4/AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251863; x=1797856663;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4etYVgGBBMpOEp17aQjoM8kaqkqNiD8bXqdAWkdejbQ=;
        b=gFBxWkO1f/XduiPOgjNmLeMp2YobHouNP4Nq8RzQ1M4DPESw8zOB7SqtzuavXuKkOl
         FL9KV4+Inenwg9zy43qhz25D6CIQ/zn6ugEysnY+KxBoo3yjQumUb1Hi6Y6VJ+Nkdqdr
         tO/yCShWzy2j08h/7l9gbN8RB/P3UVbnlXGC6nw/Jj+AtBnmr7XDhj24zeAAbzB5zdqd
         UQKSr3B2qFEjhclTtvpjpwHYCImC7P96h6H4PUMmuRimEJNB6T83qytDBX+zVBQNIH2U
         N8Lq/hiH75P1SMUS3jHukm9VWNRbKr20vfHcJHqb8zY+zcYJ0O9sOZdalJlZxxqw74BT
         wcWQ==
X-Forwarded-Encrypted: i=1; AL+hErHhQgpYxMWfC8ZJxOKV6CjefHpkP4ixpXodGcqphA1uxZorKdYxx+o1CjfEYrcvnLaSV1t8oFvsqEUrzXk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VaW6DzFLYC2mD6KoDzsnd+IsAtvOeJj2fSkv8RLEl5fzZRtYO
	4plcZmpK0FO9Im9eu52u/tEajSEfYbJARbN5SicLzRadEkxpwYhJhGDD/qRUbW+XGz950+mNhUx
	XWX55ZF3M2X3nEx8leZhDQobxgC9FhF0sjlWWIFfSuSoTexJLWq7U2vqggzPfem7Ak6A=
X-Gm-Gg: AZFdTZf+XdSuMuDEQlzrjQ7d2NmWoO687fmQxNz1jsPbEY4EJokb0pt53jDbf2pQkDz
	4aUVWv0oBc3WeUW3xCOcc2RpfsGW2a8G5U5fjucWmbv8zU4s/3oxYWRfO6IGr0nqZC8RuADp6LL
	/pHiwu2OJ9wlBHM2aDrQqB+PaocjcFpyS6bqrGXnQtcQEy2AHhfw74Qu/e0494ComyebDC+Jh1v
	gQqse6y/ai/HLAubVNw5aBHGA35D+Je3BGow5UtQ/tNEXuqHegMrL45KZHPobouW0zDyEGUu57F
	VJqWHLYhW8tI5XrdiKJAWpmI3CZQP6RQA4wtW8G3ZgY6lGIirbJB0IcOovl3wA4qH3H0phPLZ0z
	JCylB5l5oLQ4VQFbxu5B9gEPwRu/pGFDbRf0QA2s8zfNnw0Y9OlL5rEIsRtuz+riQyg4gWINi
X-Received: by 2002:a05:622a:5e0d:b0:55f:cf8d:7d42 with SMTP id d75a77b69052e-55fcf8d8936mr61626311cf.32.1797251862734;
        Mon, 14 Dec 2026 04:37:42 -0800 (PST)
X-Received: by 2002:a05:622a:5e0d:b0:55f:cf8d:7d42 with SMTP id d75a77b69052e-55fcf8d8936mr61625941cf.32.1797251862126;
        Mon, 14 Dec 2026 04:37:42 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afd140esm1328985e87.49.2026.12.14.04.37.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:37:41 -0800 (PST)
Date: Mon, 14 Dec 2026 14:37:39 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 09/14] arm64: dts: qcom: milos: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <7nj6gpyegnlc753pfrljqldvu3ql3m6jwyoo3ftxdilgz2iak4@x4m5f3hz6xw2>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-10-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213075441.37369-10-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX+SFZQIusphvT
 Ngsikj/Qgn/r9IC6CIfbl6EtEUvarBpocyY2m4Skyoq2TKDZZUiYUC+0pB/Fn/04HaADXzOOuqa
 kCPBD5B+KNCToeazN7l/6yMg0DzbeyDpxLGV5c4Y3QLaxIrqGGYKG4esl8AvLvO082cjbNi0Quq
 F4aeCELh7ARCVGCBPPwHpYGwGjbAM7IsYC7jb96tQ63d74emO842RYgp1aMSCO/KK0e6ZtIdnyj
 TKP7CJT/i2MTlP8/Kow8/ZPW02t+V4u06IrDCq3hPuckhwS614ymkBmz9ba1xnYpf6hk5HYbMM0
 dIEinrIQX1wqbsTlUUbqRNUmK2xhGM6/sQ5sRmR49yALwnHq+lZXpLe22+6ZOkWAEnC5oEIC4WK
 46APRkmx8BDZhWReLgQ0V1p9ReWIRVkTP4AcPrwNC2WTxp4u6/7OUGd5PVhtzu9juzXdcdeC8jF
 I/B8eE/InhL+VUYbpcw==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fe317 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-GUID: HDCqUP5Yg6a-ZHL5iRHYcRZ0RpTjyoEK
X-Proofpoint-ORIG-GUID: HDCqUP5Yg6a-ZHL5iRHYcRZ0RpTjyoEK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfXy+Oft7L/8IRV
 2rU0W7fm+VsErczsdGyrw327Y62E1VLIZkqw+7NvllW4TZzmZNeRH5RDflzNw1A6u1b15uAcVLb
 anaJJ7VE9IDnNSgLAYlFazebkcXTmc4=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 15:54:36, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: a6a2c01db720 ("arm64: dts: qcom: milos: Add fastrpc nodes")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
