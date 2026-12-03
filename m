Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796334935;
	b=OYjXz6nuCssnQXvvfKRilu8l4YHOD2V/0pg0/E95ishrSc7oqqVFo2rTMh67t8ztUw2e
	 /bCUTLOCCp2cPa3ehsSZO7bqh2TPAGvmBL2nVpwBI6U5sjYXj5vEHCUJt/bLCLvw2ZT4q
	 0O0XAoIJE9chDMxOwyK1HStwM9QACjYpIgKvjkMNmjaAAQdd4WV1nBgieSrYCh0HnZ1/A
	 vzy665PBc36wl85zuaVY701MZi2G+hv38C+y5tHNpQHYLxmxMmdAexlGOKduMd3kOz5d4
	 ffL/A7k0T+XM4SdXie8ftQaF5wyJ3ipU2UiH4fRo7JQTTnzuLlK8Ft5MegADe0W1KEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796334935;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yjjf90xrulkOUm+hBheIjJV62AJqU8pDBZ7u7CvQ0Ds=;
	b=X1OWw3JbSSxwKjC4jaCn5iaCQ0dkopLBWx6Cmup4nam+TvmQucMldQ9B0u+PN2V5bp9Y
	 A6Km2+rNQsBinviRax0oEX60XyORWrsi7Xd5W0pgdOmub8NGmyWwjk6WwGvKD8Ke72Ihh
	 AJyYoBFIFcYIx5DJ8JwTKgWwSQibB5DNtU/90CUYQKPrCbPUBqkQnZC7tz8JZS8RvQ0pU
	 0S1EE7cn/l+a2PKW0RUrCc/5BhehnLS+5UOsuoFVF4/ubr9rKcJ8cukpDDGDehN7LmXQi
	 8uXOjX7o5UlIIe6LvnH32hluQBD+Wqrl2sxEdJhM/laEcPjzYu1aXBpNR33JvkLHIcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EptJaxs3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BDVvRcyL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C204606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 21:55:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C204606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EptJaxs3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BDVvRcyL
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3L6BrE605230
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 21:55:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yjjf90xrulkOUm+hBheIjJV62AJqU8pDBZ7u7CvQ0Ds=; b=EptJaxs3IOaNYbze
	oCUMPe/YFvawgOvp+EnCJ2H4p+hsPkwIL0a1hKM1tz5xBVMZWgqmQt5Zk3EE5dEm
	DhyEbA3MqtlkqaHO4cupI0XVYHhVy1UZp74xMDUIWHdQkBsOPfa+x2Bt/BKmA0Qx
	O0B4qCFNj8vGQFWQJrH42KwAtvngozINgzx4hDfafor4PihZZnD8rhihl14xZrcJ
	Qp82GFKg9G2bDOJR/Ugm+Ng85nvvTVfmZ0FQoPuCKubqffoQ6T0AenYI7/Dgxu3I
	GpumtyGJUefWLEh1nr7pgwp6TCdj1FWWOCeJmxaZvJRG8JStqBEftn8/hqCI2j8w
	rxjlIA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbg20g4wc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 21:55:33 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b691cf0eeaso351088b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:55:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796334933; x=1796939733; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yjjf90xrulkOUm+hBheIjJV62AJqU8pDBZ7u7CvQ0Ds=;
        b=BDVvRcyL/w5HL/bWaVwa8b2Br57G/x4obU2TGaTbSOevTLpjU0LUtD4kqdBgf3Rxg1
         fSWZoJUak86BR6bja3OO1QXm+VaF+zfdPnZTDBgZqgay4wE2Pi0ieuGeobdue79c95ZW
         NRS7/jY2wtSyVWdStIurnRBhFOdeud03UurrOZ7PsIzcTIaQouDkyV73TYJ6qDuH2hTj
         t865VGYKNBl5/0dDr4PXg1jsS8ll6gtABH6avECJ7l9ZAfycHcI7zhokP+Pvwqhy+nh1
         ee+zNms/HrAduQGLF+aofG6DryoIBiTfm7P1JmDW9PqwMBE1t2QyU4tJZgmxXjQBwfsB
         UByA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796334933; x=1796939733;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yjjf90xrulkOUm+hBheIjJV62AJqU8pDBZ7u7CvQ0Ds=;
        b=ZtimkIUWSa1uVK7NYoKhpxkPH7XMZCupbYuwkvtaDQbajRGdGzkbHBUYcLJpmvxTXL
         iRi9gfyn7DhtZVfLHwuOm6wgjP9QbyuPfDMvnEqCRueiSLgkmRekUvkeP+80mCJz++RQ
         WKiSqmwg3+neAJBQTl9/EEdRNF2Tiu2KfLMFS1pNJVK/tSEdQVWanAMalAxkqzTiHI4T
         lO5lDNjH0ye1tr7mNCa+fEQXt9TsReMbpKJp6dnti/9Legt3NOpG1weiWPCXTwRT+pht
         j7uW4DXsl0OLDSUtAKI2neBUZVBnOviHyJ7VmcRCjsuRlgQn32USdK6uvBw5wljiBWCX
         Ssig==
X-Forwarded-Encrypted: i=1; AL+hErEY1WCIS+bbFjgt42MKVZ89Vh8e+CGuQgC27fECmvb2Tw4oPcRJYZa9eT6XmJA+1s2YjLeabKP4HAPCsnI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/C5pe3zUkClA1YzLrjDlAhtbi85Qh4e4Y9UT9rV6zyti1CH6Le
	DeMvqBIQiP1qnhWQoS+cvFmyN8pfI7QCqpaO+GeWmGP3TXVQU9+3b3MREKv4NNfqmvSQP1UNbGQ
	ZHt5otx9HTV5vc1IRg026RXpCNFDMX/bbLhqrU/jg51zThMCqdsshXHHfjQ9M5XcRzDM=
X-Gm-Gg: AZFdTZdfvNGoJ5Akr3oqwkjrJZz1zAlZPLRjjz+aUEoa6rEjJmZkRtfJkAU95iyu28E
	8AG6lQygIKksN6BmomPvhHqjLzS3ItsUkj42Wcz5MaRatbspI/yhxL3RwhFnvJ8wwW+1sD2daWG
	hfywF9QPX2CLOh5gHLrZ/Zswn9fMHHz7fm5rfCZ4wNM0/kVYddQy++nvygJsgFRkhqYx+zOdKaw
	C6Rwq9VbsNX2rGV2WqAmRUrDYvFhAZTzdB4UDWnMlYAjL6xzkK6JfRhtnwLVDp0pQSpKnf2WHp3
	G7QbxmZZwMR1xmYFYFjAJoZoscDXQ9tThLlm+rz0e4QNw3WhzLcSK8D8Z98VjcjrT9wpI8Ttih1
	bWTAZ+oso0HvGkb0gZla73b7N97NRYjEGK/KP6gz5jNDru9K0MioflcjxqMr71+Y294xXFTkYBS
	hBMN6QMjU1EBtIOU0Vpfsc7rsgzUh9M8a4PkZZkjE=
X-Received: by 2002:a17:90b:2ecb:b0:3b3:acea:46b6 with SMTP id 98e67ed59e1d1-3b41c95e795mr43801530a91.58.1796334932856;
        Thu, 03 Dec 2026 13:55:32 -0800 (PST)
X-Received: by 2002:a17:90b:2ecb:b0:3b3:acea:46b6 with SMTP id 98e67ed59e1d1-3b41c95e795mr43801501a91.58.1796334932335;
        Thu, 03 Dec 2026 13:55:32 -0800 (PST)
Received: from [192.168.1.8] ([122.177.245.224])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfeeec18sm2539a91.4.2026.12.03.13.55.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 13:55:31 -0800 (PST)
Message-ID: <7c9ef6d6-3014-4d9b-a676-01c58df291b0@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 03:25:25 +0530
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] clk: qcom: gcc-shikra: Register set_hwmode_dev callback
 for USB GDSCs
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261204-nord-usb-gdscs-v1-1-254a035965fe@oss.qualcomm.com>
Content-Language: en-US
From: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
In-Reply-To: <20261204-nord-usb-gdscs-v1-1-254a035965fe@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=KfpHIgYD c=1 sm=1 tr=0 ts=6b11e555 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=+ByU4qXqoMMfN2DNRaUv8w==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=18noLn4LTzFGT4vU5qIA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: 1Z5Gyqj3lztT9OBqH8WoC692pHsXyfn0
X-Proofpoint-GUID: 1Z5Gyqj3lztT9OBqH8WoC692pHsXyfn0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfX5WPN5p3vOPDt
 70FlzweqU7LZ3BbYK/2OoekQpN6KL9jPSdnDz8jZ7i5sVvdWYI/d4Cc8D715mkYUObcuYPzASjC
 DXGPbI2l4Wvn/mfeR7JO9PJig5UTYI4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA4NyBTYWx0ZWRfXyNFR0szYzU/2
 0E43ss/+WvSmPwV1SmctsbVD2ViTPHTfivTF11GtiMUCbAV4I1VbaMdUlPLTc/viCdvJ4o7d8fa
 5R/arjdi7G5YD2DNfDHi8K1pnUAoZVGgv1Dt+kN0zsx6C1O25GgwSA64CZMeMPAQRgVuE75SD/6
 SW5TuvQy2K4CkGyYmWXPAVWgmGsrFmLTb3DmV+BbMsoNbwKe4pefUzvo5aaciLPEoPDYl7r9eUP
 MKV6Xq8PXPsnlWhRDXzWlVX+YJb5l5J8oQBkkpGERiJXB+h86SnhXjepLX1f+QZNT7zjfrzgDSb
 aNINv1+aKI8Y1mr8GrnUpbZ11H6Ean2jO2TKkXzdYI31iHZZfaG3A53jJt7Xb5posV3MzOEU8L7
 /33yiaSmd/z0NjtXF+GMS+7xy9NJWf3lOlQAA97N/IXcbXgoRd+CUq+kYeyCBQ2tt3CziKsLpOK
 ZCVzAr2wte6R8LqDlfg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_05,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 spamscore=0 priorityscore=1501
 bulkscore=0 suspectscore=0 adultscore=0 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612010000 definitions=main-2612030087



On 12/4/2026 3:21 AM, Krishna Kurapati wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB GDSCs to
> allow the USB consumer drivers to keep the GDSC ON based on the
> requirement in USB host mode.
> 
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

My bad. The patch header is incorrect (its nord and not shikra). Please 
ignore this patch. I will send a v2.

Sorry for the noise on mail.

Regards,
Krishna,

> ---
> Following up on [1], this patch has only been compile tested.
> 
> [1]: https://lore.kernel.org/all/20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com/
> ---
>   drivers/clk/qcom/negcc-nord.c | 5 +++++
>   1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/clk/qcom/negcc-nord.c b/drivers/clk/qcom/negcc-nord.c
> index 68ce4d6278ba..8f6a8cc8edc7 100644
> --- a/drivers/clk/qcom/negcc-nord.c
> +++ b/drivers/clk/qcom/negcc-nord.c
> @@ -1706,6 +1706,7 @@ static struct gdsc ne_gcc_usb20_prim_gdsc = {
>   	.clk_dis_wait_val = 0xf,
>   	.pd = {
>   		.name = "ne_gcc_usb20_prim_gdsc",
> +		.set_hwmode_dev = gdsc_set_hw_stay_on,
>   	},
>   	.pwrsts = PWRSTS_OFF_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1718,6 +1719,7 @@ static struct gdsc ne_gcc_usb31_prim_gdsc = {
>   	.clk_dis_wait_val = 0xf,
>   	.pd = {
>   		.name = "ne_gcc_usb31_prim_gdsc",
> +		.set_hwmode_dev = gdsc_set_hw_stay_on,
>   	},
>   	.pwrsts = PWRSTS_OFF_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1730,6 +1732,7 @@ static struct gdsc ne_gcc_usb31_sec_gdsc = {
>   	.clk_dis_wait_val = 0xf,
>   	.pd = {
>   		.name = "ne_gcc_usb31_sec_gdsc",
> +		.set_hwmode_dev = gdsc_set_hw_stay_on,
>   	},
>   	.pwrsts = PWRSTS_OFF_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1742,6 +1745,7 @@ static struct gdsc ne_gcc_usb3_phy_gdsc = {
>   	.clk_dis_wait_val = 0x2,
>   	.pd = {
>   		.name = "ne_gcc_usb3_phy_gdsc",
> +		.set_hwmode_dev = gdsc_set_hw_stay_on,
>   	},
>   	.pwrsts = PWRSTS_OFF_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> @@ -1754,6 +1758,7 @@ static struct gdsc ne_gcc_usb3_sec_phy_gdsc = {
>   	.clk_dis_wait_val = 0x2,
>   	.pd = {
>   		.name = "ne_gcc_usb3_sec_phy_gdsc",
> +		.set_hwmode_dev = gdsc_set_hw_stay_on,
>   	},
>   	.pwrsts = PWRSTS_OFF_ON,
>   	.flags = POLL_CFG_GDSCR | RETAIN_FF_ENABLE,
> 
> ---
> base-commit: 3010f4b0fcca1d50f850ac6524275435d5af3502
> change-id: 20261204-nord-usb-gdscs-de8fa4cbc070
> prerequisite-change-id: 20261126-usb-pcie-gdsc-suspend-7a99c6b62406
> 
> Best regards,
> --
> Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>

