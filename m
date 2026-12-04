Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796370291;
	b=Dd3LzWh00LfEUxRnxSx/5gCl5qNyFow/I7dls3o1qOW0LJXgZy5W78kjIPGZn4CfxgK6
	 WSQvGiRVgW9KUb9hxLD94l9CHIWej9nQvreSQq7VtCdSEOBG5tpB8LOudvoS8f7ONz0HM
	 THns4hU4e252uWgpN3dJAmIl1iHfV80eHTJmazhJ2uXEMMqHbKnol6Ujd0D+tofKas/ML
	 Pe/zRgmU8pR2zVHkwg7vKJpyedMMeLiuuaRF8edFtg6lTr5J4wOWKbhlxCrd2LutCar6x
	 HwTHzsE/tPh4mZRRkgte6TiK9Uz84Ul405+qlpqpMvFq6OT0zqra7acYNyJ/fmwCg4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796370291;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=o4wag3xLD3Ry4BimCO4sx7Chj00zleyGpMCptc0HQIY=;
	b=vJGcmmVnDiE8Zbd+38HZD+kjsLvlbgUIBWonTM+jqVo3MsA2uxQxitiedDybwY6abi7v
	 mMDQYX4Bhy+spsx2Y0e4kA4RNs9mBwNAsK4SVHBYJs6y+T7osKtde1ZVfxcLCecckfKF+
	 mLZmmpOMBz9ZIn7Xw/5suXtNkVHz4P/EQQmapDLwleVtBRrrTqEYzvWHbsjjqM74Ob/H+
	 8LJitte+HpBtjF8IdxEVAkz31D50FHsGBlNr/Pn2BPU07wr+EptU4DrVXRiBnQGHHTXn4
	 rBjXahfxOMAb3gG36fs2KUviZVTcEsD3GBu5a9SaB2xWbQQIk5VmtA9TjNqXnnumerw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KuTM8NgP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dClurBsh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C73D606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 07:44:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C73D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KuTM8NgP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dClurBsh
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B45GJvo053351
	for <linux-kernel@vger.kernel.org>; Fri, 4 Dec 2026 07:44:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o4wag3xLD3Ry4BimCO4sx7Chj00zleyGpMCptc0HQIY=; b=KuTM8NgPeBNbIYXo
	u65s5FiGnKj0OJ1ict/+ns5zJ3XEjwQjnn/nhANS+TGKHHLDvAKOGQ/FYNslAC8C
	DGPIaHjEBgwYrq/bWMg7DW34W0d1YN6va/9msfggnsbox3DSlZOYwDGwyzGEILbQ
	BCBlc2KGpAeG8kADLjmQ3q8gsMI8rx3liP66TWdW8CfVqrXIsSOuUihohZP5hCNg
	EPtjA5pBppaZQi4KLPj1bxlG7ezS93tZG80mhq4Fiw4YQzWr4fedGRkCjvHwLHkb
	tjTy939rH1akdG6MYzex+XUTHxpgf/S16ZcH3GgcLcNdpJ9IRFfxQDvPuYkSaxKo
	kde8CA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7prehm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:44:49 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9495af07676so82962485a.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 23:44:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796370289; x=1796975089; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o4wag3xLD3Ry4BimCO4sx7Chj00zleyGpMCptc0HQIY=;
        b=dClurBshx5gmR07YnXsDs3p97b2ixewy71a7U54cBQcsZJzx7HfhApTWbRFmiIy1F5
         DqSQ03F5cPQPILUJ33ZkDiqr1LrpF5/oCVi09Akp6oy1Ak6crJQX+Mw0r8n55isNOCrx
         QVJi480Nj0iPrF3pmwg5JuglIuSJdjAIpshAvyj+W3jD3oAuFOKjvjUyHd/W0MQvU6tk
         Hem4I6kf3wLeLXmQmU1BghyBHtbvFVd7WbVfJdNfES68mN6YyBLYIAzQExNLunvNMY1O
         6f9/2IfxSgR0Mr1wDhv14a4UkG/qk237pTHXLAbI0SX3PotI2jnsrKu/DGP1AfVP/lfw
         KgQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796370289; x=1796975089;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o4wag3xLD3Ry4BimCO4sx7Chj00zleyGpMCptc0HQIY=;
        b=Cy/FbQe/0NANEDzK7N8xOf8Q/nOINnD1e3OAG1H5vZEwHXQONi7XbaswV8yGeNWX/i
         mAyu7NMqv1cEadwHP4/A6WHoA5DPcx9oKaB/Si5HmBQldJo0onBhhAnHLWANja0p4VFM
         1gw7ZXGQITEXGMQb2CViw8GU6WNZDdsw04UgfUkBp+fnM8odmf8ex6C0ak2/gpg9jgML
         MwBlpJpDrkIpeZ1KBfaysHtUHYZsmz5P/SKDuZeyw2hwJiywwJRFptDdM9Lcjs919YTl
         VK1FLBTBJMKTVaDC+D9T1VSE5iPYXh2adtFGpVAu2iMn8CZi5gHP4QoDEKHT6YmM6vKq
         Axmw==
X-Forwarded-Encrypted: i=1; AL+hErHa9JBOj0OTRgB1nDbuOXXbAV3bTszZB8xlIFuoE/S4f/YTLrM699MfE7Mn4wXJs2Pi2rRU4fmyHl3/uFk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8hjyNiK7R3wmLfnAPPb9RVwEeLd5Aoo6BgSBp34qK8QdLG0i2C
	YeUiboLO8pcuMxuCmuKqOBiHYkI6NnQ+buNkem/qBLTZB8ACVJaycHvLdC7zjChGxnY6HwmDqCR
	xsaoCEO9LpKdFH1JrzqVexEh7ZtX2Kv1yyPKy0OQhwh6G02hO1bW+u5xUVjm1sQKmEzo=
X-Gm-Gg: AZFdTZfAX3UxXq0yYdB81wYxcnbhpXQ+fUfCe8wNLeU1P6HUaKwYlHjchf/T04/F9hp
	8B3dysH+l2F9KTjgY9NDdUganM0ead2IoYxwisNFrk4qwga9VpqOx8Difp8xxgE3efX6VaH4Bw9
	F5v/w3JDxARLwVOMC7Qr7s4w9qAt7yyrHutpMGDTpZ6dxBJSqBSbdMtjXkL0x2mvmlayH9Eq5Gr
	RVly/pE+V+PpLedMte/wOS36gR/VzkwiXyIf/puzDbX6CL8qvdXsdvcBloqtyxzdwVg+CwGoXBz
	7rJft5yZhxgJ9Psl2Ik1s4T/3/+2gnrMaaoo1iE7gsOVEbQzb/xprqCytXwjEDfguOi+3l+dN8T
	kC+tRCseav6HV0LJlY3xtcpAgvsTItDAwuk52D9ceOmM2/QDD6gt3cg6tRAMwTQR/zA/AD6gtDA
	szeU94VVkM87IR
X-Received: by 2002:a05:620a:1999:b0:94a:86a:496d with SMTP id af79cd13be357-94a827d7769mr173069785a.38.1796370288736;
        Thu, 03 Dec 2026 23:44:48 -0800 (PST)
X-Received: by 2002:a05:620a:1999:b0:94a:86a:496d with SMTP id af79cd13be357-94a827d7769mr173068685a.38.1796370288338;
        Thu, 03 Dec 2026 23:44:48 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbe0030c6fsm149518755e9.2.2026.12.03.23.44.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 23:44:47 -0800 (PST)
Message-ID: <39aeddf4-53b5-4057-beec-11d3ef4b1d94@oss.qualcomm.com>
Date: Fri, 4 Dec 2026 09:44:47 +0200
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
Subject: Re: [PATCH v4 06/14] media: qcom: camss: csid-gen3: Fix the RDI
 timestamp controls on Titan 690
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261203-camss-hw-ts-v4-0-c271022b4b0d@oss.qualcomm.com>
 <20261203-camss-hw-ts-v4-6-c271022b4b0d@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261203-camss-hw-ts-v4-6-c271022b4b0d@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDAzMCBTYWx0ZWRfXwBHH0RpJ7NtM
 nU6dwdTosGcI2nDmqrRmLPccA+jDlnmtagqOmjfeFsDhrEBIeL3VTilDoaurYLEPxcWBujEswhv
 cKqfvnJgiMUgkAULPXv9mKYRV/Z6UZ8OLBYUyill6mNb5ynbhzb3sQpNDNk91bt2+uUxKbmc41f
 ilQZruNprXB3QMgCr48KKyJP4iThzBSA5MHj1HlzRsjCYWKlAvpaFery9ID4FlsHb4ojgjsdZK/
 UMEhwTlrUUVm+IadPZgxWouZfyzt3Mwsh5WhdCXVMpErhcVTvW0yBLwTCr+O2R77VUOKMRW/ayz
 zpyZRBJQADvojPcZTeti2Lv2+h45Ze6gba2Uia9/AjFMBJRFA+79WrX1KbRaQrk7qsVMw6uvozy
 5zrgyuO5EZm0I4dbiCP1VQGddcmp1ErDWVumIS6aNdd8qfK5UUCzNKbzfvuc2csmrwX0s90AY9v
 S4EXkPwH4nRzhyr5xug==
X-Authority-Analysis: v=2.4 cv=DMUacCNb c=1 sm=1 tr=0 ts=6b126f71 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=bA9NzkR54MekYop0FngA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDAzMCBTYWx0ZWRfX17XAUjVUsSrM
 XnxjvHf4w6Z4W3vD3BZXSPOBOhSa2+HmlLc0iBZBcHfJGrG5M/kuM/f8TiB/m0FJp0p/0+bv8Vg
 3+eHo4vd6k+ndYPo664xYtiFGki4eRs=
X-Proofpoint-ORIG-GUID: a8PuMED2SmLz3kq1CSNpNMXMxGhQ6EK4
X-Proofpoint-GUID: a8PuMED2SmLz3kq1CSNpNMXMxGhQ6EK4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 suspectscore=0 phishscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040030

Hi Loic,

On 12/3/2026 6:53 PM, Loic Poulain wrote:
> The RDI timestamp enable and strobe select bits are programmed at fixed
> positions in RDI_CFG0, but Titan 690 moved both controls to RDI_CFG1 and
> narrowed the strobe select from bits [9:8] to bits [1:0]. On 8775P and
> 8300 the current values therefore land on unrelated fields of RDI_CFG0
> and the timestamp latch is never armed.
> 
> Pick the register and the bit positions per SoC, and program them with a
> read-modify-write of their own rather than folding them into the
> RDI_CFG0 value, which is where they no longer necessarily belong.
> 
> No functional change on the SoCs that keep the controls in RDI_CFG0.
> 
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  .../media/platform/qcom/camss/camss-csid-gen3.c    | 23 +++++++++++++++++-----
>  1 file changed, 18 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen3.c b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
> index 6a538d825f78be5cf64691c351149b0a8fa68c3d..5dce6f722d05817f43341d22560cbe32def08cf0 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid-gen3.c
> +++ b/drivers/media/platform/qcom/camss/camss-csid-gen3.c
> @@ -80,8 +80,6 @@
>  #define CSID_RDI_CFG0(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
>  					(0x300 + 0x100 * (rdi)) :\
>  					(0x500 + 0x100 * (rdi)))
> -#define		RDI_CFG0_TIMESTAMP_EN		BIT(6)
> -#define		RDI_CFG0_TIMESTAMP_STB_SEL	BIT(8)
>  #define		RDI_CFG0_DECODE_FORMAT		12
>  #define		RDI_CFG0_DT			16
>  #define		RDI_CFG0_VC			22
> @@ -103,6 +101,17 @@
>  #define		RDI_CFG1_PIX_STORE		BIT(10)
>  #define		RDI_CFG1_PACKING_FORMAT_MIPI	BIT(15)
>  
> +/*
> + * Titan 690 moved the timestamp controls from RDI_CFG0 to RDI_CFG1, with the
> + * strobe selecting which event latches TIMESTAMP_CURRx at bits [1:0] instead
> + * of [9:8].
> + */
> +#define CSID_RDI_TIMESTAMP_CFG(rdi)	(IS_CSID_690(csid) ?\
> +						CSID_RDI_CFG1(rdi) :\
> +						CSID_RDI_CFG0(rdi))
> +#define		RDI_CFG_TIMESTAMP_EN		(IS_CSID_690(csid) ? BIT(4) : BIT(6))
> +#define		RDI_CFG_TIMESTAMP_STB_SEL	(IS_CSID_690(csid) ? BIT(0) : BIT(8))
> +
>  #define CSID_RDI_IRQ_SUBSAMPLE_PATTERN(rdi)	(csid_is_lite(csid) && IS_CSID_690(csid) ?\
>  							(0x348 + 0x100 * (rdi)) :\
>  							(0x548 + 0x100 * (rdi)))
> @@ -188,10 +197,8 @@ static void __csid_configure_rdi_stream(struct csid_device *csid, u8 enable, u8
>  	 */
>  	u8 dt_id = port & 0x03;
>  
> -	val = RDI_CFG0_TIMESTAMP_EN;
> -	val |= RDI_CFG0_TIMESTAMP_STB_SEL;
>  	/* note: for non-RDI path, this should be format->decode_format */
> -	val |= DECODE_FORMAT_PAYLOAD_ONLY << RDI_CFG0_DECODE_FORMAT;
> +	val = DECODE_FORMAT_PAYLOAD_ONLY << RDI_CFG0_DECODE_FORMAT;
>  	val |= vc << RDI_CFG0_VC;
>  	val |= format->data_type << RDI_CFG0_DT;
>  	val |= dt_id << RDI_CFG0_DT_ID;
> @@ -207,6 +214,12 @@ static void __csid_configure_rdi_stream(struct csid_device *csid, u8 enable, u8
>  
>  	writel(val, csid->base + CSID_RDI_CFG1(port));
>  
> +	/* Arm the SOF timestamp latch, whichever register holds its controls */
> +	val = readl(csid->base + CSID_RDI_TIMESTAMP_CFG(port));
> +	val |= RDI_CFG_TIMESTAMP_EN;
> +	val |= RDI_CFG_TIMESTAMP_STB_SEL;
> +	writel(val, csid->base + CSID_RDI_TIMESTAMP_CFG(port));
> +
>  	val = 0;
>  	writel(val, csid->base + CSID_RDI_IRQ_SUBSAMPLE_PERIOD(port));

Although i am not a fan of having all of those define wit is_lite IS_CSID etc. 
It makes code difficult to track. But that is my opinion.

That is not what this change introduces i am just noting. Appart from that:

Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

~Gjorgji



>  
> 

