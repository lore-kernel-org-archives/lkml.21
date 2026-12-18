Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570377;
	b=DragtCM/VCqgTH+yhx61dKXh2eZS3VK2veor6ZCxxCuo9LiVb5ZBnxDlLp1VZ3Gn+sE6
	 S71KjZBknn6IYXweM5VXcaW8pymiir5WDvlJvSnAVZvyRdz75LEPWMIYRf3hij9mBIsEw
	 mFF3oWk806b2ctt8u+U0jhXBxTdbLbqg/sZp2cwg8aN2KS8a4fcqG7pnTHPAnx43OYyVl
	 HAHkDASp8ZdDzsvr2aPxtDyc6VLZELreQfarMV7BooZKwVc4xyIE8SZ/7wfnG6cFWFV4u
	 s/MDEQmpwa5SQB64LBKQG1CvexuYeuRvotFD2sDL2gQatyqlgbpQLHlwSyEpMfw2Jig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570377;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EpFqZeSBG3xmUQ3DzFRVsUKBxKKa8xTGJt2K0/x0tKo=;
	b=ScnNgTOlobxMnO+/skVDCYf1LVsFzQBLa+681V9xr6Q29d5TuzNFeRcUI3IencO9qo6N
	 eHEFy8c0KwIDrgoVpjpPFbH+ArgF0IhsAwtpORIAPEHiZVyeohfnDqbQ96rAJAzPTZ+BX
	 X3q2WExP8n5jaX/BOJpJ28/+H9XOP66eFvu+fxg+gJx6Px7B7ytbQikecnoPSNtePfEXT
	 tuGR4WGkYCVmSlfzB+wXQQ++eW5o7MZr9Y5tkTmamaGk3jheflu0oM4BpHBY0HFA9W/sq
	 DCs0ZWAuIeSamHStAwicDvAgAIbBEw2rnX06TdodnjUKkfeKNZeBdEgVzj0GRucKcsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dp7cdQUR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T708Lim1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F5BF606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:06:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F5BF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dp7cdQUR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T708Lim1
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI4A7m03608810
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:06:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EpFqZeSBG3xmUQ3DzFRVsUKBxKKa8xTGJt2K0/x0tKo=; b=Dp7cdQURQcGd5EqV
	D4qlDDY54qJiF2m8KUTI4BAKovBSnC1+7QVKPGe2Wj5NKvTvG1q8GJ7QusHgBwnN
	4uEQxZ4k1lGLy2W5Z9f0P4O6aCU/mpxsCbb1A80ElHOCI3Iv/pfadw4Y9irvHfZK
	YuHjNxKR1Gv1sbl9vau0b3pGc2oDcFdCC9JSTNzln5cGv1taOG6GYMFrnA0VQ6fj
	Hp8N0G316ebIaKXtG6os8VTPG4rc+ZDbXzDz1dL0f9VUCht7RqrCCeKWoz9UvSCA
	++Ilbo3q7FCZrKLmyDfSBfxc0Ahwqu2DW8v/1pWU+2utJlpk63qgplHDQvXpSNMD
	CCZOKw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp84um-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:06:16 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b92ffca1d0so1395087a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:06:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797570376; x=1798175176; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EpFqZeSBG3xmUQ3DzFRVsUKBxKKa8xTGJt2K0/x0tKo=;
        b=T708Lim15WAnATIvYlTg/SIvf7FdKnbBkKZ8Z334yN+a0PQ+LQ/fNR2JOrlVrb/jyC
         BztpvUBOOeSfJvQZo7SqYd8DiK1JHsn4DyO0uhWeDECTBMLgjvgHW5EHzFcObGubOjH9
         jLPiLOiKkWrjyl2+OI8ZKOE0ecUPpkdqB6d5T38Ywm9+5y4ICwpERnGPo8AUNsnQdynR
         1VBP3ORiROLVP9vct94ZloQISuuqcPaJ0+IDJAzq295zCuFIICerHXCT77qXrbT0+f50
         GgWS9M/YfvOyoGzIDDASgx1Aj21QBlXPGLpj0LJq3qPH0ml5I7tyCpqp3xwJARb+dzK/
         C53g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797570376; x=1798175176;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EpFqZeSBG3xmUQ3DzFRVsUKBxKKa8xTGJt2K0/x0tKo=;
        b=dtT6Qf5mMG8IZAh/XTR1qIMtcvZSL0QXLbYFhsAZj9WtRK9FEeaABdBSXelIr/UWNl
         OMPxv8GaqDHPVuh0N+LrqsX+lMUNSIteobviqHE0/aoBQ3cjVNrygiIipIuhEQW0qCJw
         zv0Eselb6CEWmYuhlcMRSyShY5fnuEawC1rjV1CXtx0/UTb+lmY30RYXClfb3TCd61E0
         tGXh17Kd+se6/hQl0rGdrT17GxOC16YAaWjg1vq5di+8/HOIw1Oc0Plhdrf3Oe+cWi/8
         wzGMBeLalnagAF+TTaKSoXqjMAfgVf+buEoXAtN0jMMXH60p4OGq/6Npr+ChPjyXjUxZ
         JDXQ==
X-Gm-Message-State: AB4q+uE+KM8sjf8bEyOLTFXy5yxUsWGjmosTCccQeuduRVwQnyqqQwqt
	NpFUd91NkEUN05fWI0dvCddkXGYG1FOfGPwOF3butY37aCLczaY8gTFVqrBhpBA72Bq6+G3rLBe
	Yg8jqrk3EhUgk9kz1WR2F9+V9/tWyfY3u7eryoMjFQzm2jhB5IV5ga+5sZYuoabyRScE=
X-Gm-Gg: AZFdTZcSFSxx9NX+BqZh97MdaK9GhNynDUpMrjOuRdxOPDyKW73kq36S8TtGwQWJ0Sx
	uD+gfz2YvozZ0ny/2U3dxduT1ECN8cQOlSip290B4yb5iClZykynay/+918sGcf2CQVlFlmgs3z
	GbzvYOHqXHswSpnhOEVmx0VhBjmUpMaVsZULdpoxryuUCUGO9GFSEavNM9hRrlnLaA1Y1umlOZa
	o/sH2zfty/3l74LX79CDFZmgcmh1FQYtax0gZ9PJ0ybGHirOwrsf9c26gHBUT10CmyJU4SiCJlY
	2JJ3NarXBo2TPS1HxFYWwXtc2V7cNlivoIrC6f0g/G5ThoM32XcSXuIbW8c+GEeluILDUldLIhZ
	O2ke5UXrSkheunuiwsF2i5g9SSIa7Whw7YwHcWPvhzCRnE6dSRK1pLBQ47ZPIrI9mXNGb/iVMuP
	IR1yWne9acp7dzMgV9
X-Received: by 2002:a17:90b:3b44:b0:3b5:a3:442f with SMTP id 98e67ed59e1d1-3b97029e933mr3546246a91.41.1797570375614;
        Thu, 17 Dec 2026 21:06:15 -0800 (PST)
X-Received: by 2002:a17:90b:3b44:b0:3b5:a3:442f with SMTP id 98e67ed59e1d1-3b97029e933mr3546226a91.41.1797570375036;
        Thu, 17 Dec 2026 21:06:15 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4acesm19351056a91.7.2026.12.17.21.06.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:06:14 -0800 (PST)
Message-ID: <31d4580a-5781-4491-b783-b494a460ca49@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:36:10 +0530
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
Subject: Re: [PATCH v2] PCI: dwc: Do not treat all-ones read as enabled iATU
To: jiangtianyou189@gmail.com, mani@kernel.org, kwilczynski@kernel.org,
        jingoohan1@gmail.com, lpieralisi@kernel.org, bhelgaas@google.com
Cc: linux-kernel@vger.kernel.org, robh@kernel.org, linux-pci@vger.kernel.org,
        rathodpriyank@google.com
References: <20261217-pci-dwc-iatu-all-ones-v2-1-ad1fc5db1d0d@gmail.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261217-pci-dwc-iatu-all-ones-v2-1-ad1fc5db1d0d@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyMCBTYWx0ZWRfXy5B5ylTtSMUL
 6ANjawyV3+1NT/nxT9NSnpOuZtFJO4+TPr+L1+UGRAJCcctTUgsRBVzhRQfWyBByYuZabcOxEmP
 Mn6VMb8KaPnZuMxA+fPaNw5gkaQZDgs=
X-Proofpoint-GUID: qX-ZHDCsdKTzz0w-pz2nz4MDbXmmqHPL
X-Proofpoint-ORIG-GUID: qX-ZHDCsdKTzz0w-pz2nz4MDbXmmqHPL
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24bf48 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=MVj0VoIfd-JF7p6WK38A:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyMCBTYWx0ZWRfX29DWFJpzX0Fb
 7QFINHUZ8IJSegIc90Ejif9485C47/zVw3JDBJDEGgDvwYMQGtsNAE9I2IKGrUng13aSSBS6OQG
 asADus70gquRXNrI4TAIcYXTZ5LMg5dlBGUR4jiYMIAtclVfHrWMLgprDh2AGYWEQPMBYW5EhC0
 Ro/0TroRqDik8P6+xURVTQbsPyqq2HukZ+bnRr0MypP16m/ER3OtzIOA7Cpjst3nbryrJlAdSp0
 AFFCAqRYEUwFuZKA23lpgeqChclR58A4/rwUBNwTsnlM1cPsx6FEvrq/h353sHfki24+nPWPaQa
 Pj6uloBp0E9SCkx9JrS8P2ma9F/ua7uAwbgoDML2BrJGY9YzPQ6daHPyU5RBA3Uc86VenPJJ9b0
 jIjr3nvO8yk485NrXi7kS79CtNzgNTtmYaC4OY9NZ/C4jKCjf0xu87jKxDC012teSQyCP4b6yfP
 8Mksx22hVKSSevcb4wQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180020



On 12/18/2026 12:26 AM, Jiang Tianyou via B4 Relay wrote:
> From: Jiang Tianyou <jiangtianyou189@gmail.com>
>
> dw_pcie_prog_outbound_atu(), dw_pcie_prog_inbound_atu(), and
> dw_pcie_prog_ep_inbound_atu() all poll ATU_REGION_CTRL2 and return success
> as soon as (val & ATU_ENABLE) is non-zero.
>
> If the DBI or iATU register space is inaccessible (for example when the
> controller clock/power is gated or an aborted read returns 0xffffffff),
> U32_MAX has BIT(31) set, so (val & ATU_ENABLE) evaluates to true and
> callers proceed with accesses through an unconfigured ATU.
I didn't see the v2, please try to incorporate my comments from V1. 
> Factor out a shared dw_pcie_wait_atu_enable() helper for the outbound and
> inbound polling loops, detect an all-ones readback, and fail with -EIO
> using ratelimited error logging so callers such as
> dw_pcie_other_conf_map_bus() do not flood the log on repeated config
> cycles.
why do we need ratelimiter here, we already had a check to see if the link is
up or not before calling atu API's, if the atu itself is giving all F's PCIe
link also will go down so we will not see continuous logs.

- Krishna Chaitanya.
> Fixes: e9be4d78618a ("PCI: dwc: designware: Test PCIE_ATU_ENABLE bit specifically")
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
> Changes in v2:
> - Factor out a shared dw_pcie_wait_atu_enable() helper to cover
>   dw_pcie_prog_inbound_atu() and dw_pcie_prog_ep_inbound_atu() as well.
> - Use dev_err_ratelimited() for the all-ones readback error.
> - Add Fixes: tag.
> - Link to v1: https://lore.kernel.org/r/CANiBRxftkXbQUJaWbf2FA17rcFCAGX46ckiPqp_HKoNh+=wKBg@mail.gmail.com
> ---
>  drivers/pci/controller/dwc/pcie-designware.c | 84 ++++++++++++----------------
>  1 file changed, 35 insertions(+), 49 deletions(-)
>
> diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
> index 12f102f..5735723 100644
> --- a/drivers/pci/controller/dwc/pcie-designware.c
> +++ b/drivers/pci/controller/dwc/pcie-designware.c
> @@ -15,6 +15,7 @@
>  #include <linux/dma/edma.h>
>  #include <linux/gpio/consumer.h>
>  #include <linux/ioport.h>
> +#include <linux/limits.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
>  #include <linux/pcie-dwc.h>
> @@ -530,12 +531,41 @@ static inline u32 dw_pcie_enable_ecrc(u32 val)
>  	return val | ATU_TD;
>  }
>  
> +static int dw_pcie_wait_atu_enable(struct dw_pcie *pci, u32 dir, int index)
> +{
> +	bool is_ob = dir == ATU_REGION_DIR_OB;
> +	u32 retries, val;
> +
> +	/*
> +	 * Make sure ATU enable takes effect before any subsequent config
> +	 * and I/O accesses.
> +	 */
> +	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
> +		val = dw_pcie_readl_atu(pci, dir, index, ATU_REGION_CTRL2);
> +		if (val == U32_MAX) {
> +			dev_err_ratelimited(pci->dev,
> +					    "Failed to read %s iATU control\n",
> +					    is_ob ? "outbound" : "inbound");
> +			return -EIO;
> +		}
> +		if (val & ATU_ENABLE)
> +			return 0;
> +
> +		mdelay(LINK_WAIT_IATU);
> +	}
> +
> +	dev_err(pci->dev, "%s iATU is not being enabled\n",
> +		is_ob ? "Outbound" : "Inbound");
> +
> +	return -ETIMEDOUT;
> +}
> +
>  int dw_pcie_prog_outbound_atu(struct dw_pcie *pci,
>  			      const struct dw_pcie_ob_atu_cfg *atu)
>  {
>  	u64 parent_bus_addr = atu->parent_bus_addr;
> -	u32 retries, val;
>  	u64 limit_addr;
> +	u32 val;
>  
>  	if (atu->index >= pci->num_ob_windows)
>  		return -ENOSPC;
> @@ -581,21 +611,7 @@ int dw_pcie_prog_outbound_atu(struct dw_pcie *pci,
>  		val |= ATU_DMA_BYPASS;
>  	dw_pcie_writel_atu_ob(pci, atu->index, ATU_REGION_CTRL2, val);
>  
> -	/*
> -	 * Make sure ATU enable takes effect before any subsequent config
> -	 * and I/O accesses.
> -	 */
> -	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
> -		val = dw_pcie_readl_atu_ob(pci, atu->index, ATU_REGION_CTRL2);
> -		if (val & ATU_ENABLE)
> -			return 0;
> -
> -		mdelay(LINK_WAIT_IATU);
> -	}
> -
> -	dev_err(pci->dev, "Outbound iATU is not being enabled\n");
> -
> -	return -ETIMEDOUT;
> +	return dw_pcie_wait_atu_enable(pci, ATU_REGION_DIR_OB, atu->index);
>  }
>  
>  static inline u32 dw_pcie_readl_atu_ib(struct dw_pcie *pci, u32 index, u32 reg)
> @@ -613,7 +629,7 @@ int dw_pcie_prog_inbound_atu(struct dw_pcie *pci, int index, int type,
>  			     u64 parent_bus_addr, u64 pci_addr, u64 size)
>  {
>  	u64 limit_addr = pci_addr + size - 1;
> -	u32 retries, val;
> +	u32 val;
>  
>  	if (index >= pci->num_ib_windows)
>  		return -ENOSPC;
> @@ -647,28 +663,12 @@ int dw_pcie_prog_inbound_atu(struct dw_pcie *pci, int index, int type,
>  	dw_pcie_writel_atu_ib(pci, index, ATU_REGION_CTRL1, val);
>  	dw_pcie_writel_atu_ib(pci, index, ATU_REGION_CTRL2, ATU_ENABLE);
>  
> -	/*
> -	 * Make sure ATU enable takes effect before any subsequent config
> -	 * and I/O accesses.
> -	 */
> -	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
> -		val = dw_pcie_readl_atu_ib(pci, index, ATU_REGION_CTRL2);
> -		if (val & ATU_ENABLE)
> -			return 0;
> -
> -		mdelay(LINK_WAIT_IATU);
> -	}
> -
> -	dev_err(pci->dev, "Inbound iATU is not being enabled\n");
> -
> -	return -ETIMEDOUT;
> +	return dw_pcie_wait_atu_enable(pci, ATU_REGION_DIR_IB, index);
>  }
>  
>  int dw_pcie_prog_ep_inbound_atu(struct dw_pcie *pci, u8 func_no, int index,
>  				int type, u64 parent_bus_addr, u8 bar, size_t size)
>  {
> -	u32 retries, val;
> -
>  	if (!IS_ALIGNED(parent_bus_addr, pci->region_align) ||
>  	    !IS_ALIGNED(parent_bus_addr, size))
>  		return -EINVAL;
> @@ -684,21 +684,7 @@ int dw_pcie_prog_ep_inbound_atu(struct dw_pcie *pci, u8 func_no, int index,
>  			      ATU_ENABLE | ATU_FUNC_NUM_MATCH_EN |
>  			      ATU_BAR_MODE_ENABLE | (bar << 8));
>  
> -	/*
> -	 * Make sure ATU enable takes effect before any subsequent config
> -	 * and I/O accesses.
> -	 */
> -	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
> -		val = dw_pcie_readl_atu_ib(pci, index, ATU_REGION_CTRL2);
> -		if (val & ATU_ENABLE)
> -			return 0;
> -
> -		mdelay(LINK_WAIT_IATU);
> -	}
> -
> -	dev_err(pci->dev, "Inbound iATU is not being enabled\n");
> -
> -	return -ETIMEDOUT;
> +	return dw_pcie_wait_atu_enable(pci, ATU_REGION_DIR_IB, index);
>  }
>  
>  void dw_pcie_disable_atu(struct dw_pcie *pci, u32 dir, int index)
>
> ---
> base-commit: 63d15e87560da6705417879843fda784582891ab
> change-id: 20261217-pci-dwc-iatu-all-ones-9aca76bd12f2
>
> Best regards,
> --  
> Jiang Tianyou <jiangtianyou189@gmail.com>
>
>
>

