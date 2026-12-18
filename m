Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797569727;
	b=XMNogaeC/mwscbsUzr2J13LR5+TBoubCEp9a+bQaDD3YuYxJovuvqp3Hwa9Huf7BkkXF
	 SZoyr28pc+JO8Wb73rBlG0c73M+wl1CY2y3iva1mbCHMGs5RqlxOYF3gbAUbAiJzpBtRL
	 t0JiAvFk526cFGmHWnT+HPhMDo6HZXIz0MIrGpkRoE1l8H8Yfmf/NaM4RHwjRJRsng46y
	 et86gKqi45E3s7dxC8RJrYTenRVIc0hn3L9w7rUmd4yM3YZojGsYL+CD7zPq9bk4B+0A8
	 SRsyf2VyxgOzDtTGSuBFVO3yylfo9zRev5kCiOPlPY8cRw1eAyYfTdrYTuEp83SpXwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797569727;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=4lYkTJouk1JSn1ZUFpcsmIpAvxks2l78xoLjEhC724Y=;
	b=BLBYK+CojqqSvu83E+aYgx/10sjJmkjXYT1BCASLZdZPVhtlexMEUyNqgZCoRt5Dr30K
	 +JzATjt56kvaGnM+Njow4cU3rH55r5XFuGMHqkYd4t6Qq0UWYEaKJ2vTM9f3qR0ynqKuU
	 r9K9Tor9r9rYYOmcndGZpJw2LPKcMwh6imvs7ldaH/MEaLpHhCtCGPRm6yO0N+ZEhYXby
	 29fHQs0OIJ3kBqEcKbowzJOt/LsFmpW+5mZfIEnM6IJLk1DDpZbDnOEY2JuvtbpowIpGp
	 tnbtyfS0GvCUAU5uMu2bvWwj9S9LQwDccm+I7JnpR6EVTz+4eZwzzHHsqhZ1NFKktbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g4hF8X+O;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B5+LS44V;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4811E606A32C
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:55:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4811E606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g4hF8X+O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=B5+LS44V
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bLJN1483478
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:55:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	4lYkTJouk1JSn1ZUFpcsmIpAvxks2l78xoLjEhC724Y=; b=g4hF8X+OnQPi9P1Z
	27mrk4CN2TEz9R6AtaYZOnCiAPf1Pz28eHgiNTB0ncRR6j1zsQgL61E8MunNTjaM
	Bj0sr4G2tZNWuky99G/O2k29e/f7EbNDYTJYhwKHSfRmANiA+1ldwxxYzIGfQ+Fq
	F4K8MXu+mOohCKh7r6Dze8oJ7UUxbrkL1sn08G7VgKDv7Fc0vbZzisirEXUp7Vgl
	uzNhQiWK/XKH5IgsjGR5jO1GNYpzSAVVq0KALRXHC1jbfHeM5fiCKXLqtzGK+xcW
	rKUGcsj19GesXW8agVgEvwmfg0kliOfl5WfiwrTdvAHXJh1Ep4vGOafXUTOlkMXG
	zvraBw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7a9tu9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:55:26 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2276936b2so342017b3a.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 20:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797569725; x=1798174525; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4lYkTJouk1JSn1ZUFpcsmIpAvxks2l78xoLjEhC724Y=;
        b=B5+LS44VwPb8CXynIYVJjlgWqVZD8c+6l6BcmOvgwDYjHC1duW84370UQQVmmBg71Q
         tITT7mkJ3bKBAIloG/fQT5hDChXqb92rGj8NR5ftXmatRH6WOqdpEVXIaidxBChEedtQ
         gSSCxPFWbjOzfLt/W3osfWM1HwzXWiOg6psAL1mxSjz9D6wrT/Jp7HarjDwDF897DoKK
         9g0nUNKeHO/9+Qrg5jyk7xMxe668ooaRwfsjbCFw5uGuqprukszrXWEQRYN+pERAMy+g
         nw6SkAiwA3YF7tQ6dr3PRZUVuo71CUW6S4PlnUkKeRmx7TXiiqafYG9ajHrzDDBOnyDP
         fLRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797569725; x=1798174525;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4lYkTJouk1JSn1ZUFpcsmIpAvxks2l78xoLjEhC724Y=;
        b=Cta4ky7lAFgolh/HHaRsFilAFwsuWShMHox2R+qDNKfXJDQLta30mcSCD0o2I3jTBw
         BcD8KNCVGZ+c7xgfv8a//H7lBOhHwMxR8kUyjk7Jog1E2DaYnBBI+J7ABSMBHnWIMQ7Z
         tDTKaHESxp/lvVu2F9dDsdOFx8LHiTXA7cN2nmAiNblpXzHSrZ6pE6Ecq45O9DsAbgS3
         YZW99yweiSxx9NUIobUtT8kF3cOZ8hHZNYz4QLOSBvS5iN/JFJOyiL/zi5skGVkY/sDc
         0M/K2cEiz0HMPr1Eo6EYvs2oFjPiWB0DOi6C74zAa4XbmE1uTGyfvLue/RjCYvctLPFQ
         LbfA==
X-Forwarded-Encrypted: i=1; AL+hErHTeD/tY7gnDNhkDJB7C/tDQXPzG+zS+lga4tiGqDDDT1syzvp0BlaCFn8aN9nssk0jqNmbgLMRWoH588Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3Iclvu4enxrubwPwkdf5zgQfQhZ2+laUA6yHv09zmaISlLVNg
	gScSY6I0y2NkUl7X/m4bCE89AHzj82R+/FanjUqRekOjOPaot0MGFcVt2GiRvGMAMhpkblHnJPr
	bpTtdkrXrsNb0a6L8Xllcn/VPgLJ6vAb8NmDyXnsxsicindZ9rqWK+aLr6qaz09MrGuM=
X-Gm-Gg: AZFdTZfCWyuY0tw5Uh4+R6n/MERGs9UbpFXsLZ6c1qIVXx/O/ghIaaGs8dH4nj9tV8k
	v+3MCDgAMiYtPYGd9PgccpprTuXY/8ClLkCHhywFyrYzB4Oj4hIUlikMvmP3bU07DOvwJdAdH93
	UfSRsEKoS9RR5/TAZNS/ROGcACkkqLPnZf7M315vvT5TDVNRlwgIxQz9WTjJKLUqFZqq2vL9oJg
	NrSeh5oZnO+c5bd/iu4CcivBuMMY3LRIbSxAdeadtWjpXNIz/0Ir2kUsw9aD9Gf8QblcnCyLHD2
	5kCGB7UFVjtPnGjs1grQefNvs5iBj0ysEYkUS0VlsMTosB4Cjq6jAwY8P+berOCj7FLPjPX5bTa
	vIhqV8nkTxM/Jd8BhZk4lzI6RbYuNa/d5aTKa7Ih8JFLMpQ3FjzHp4//w9/gkJR66PJBN32AJlm
	0/gbV5cbntlJfzU3ig/g==
X-Received: by 2002:a05:6a00:3c8e:b0:8e0:467b:9b2d with SMTP id d2e1a72fcca58-8f21091b63bmr2981067b3a.21.1797569724673;
        Thu, 17 Dec 2026 20:55:24 -0800 (PST)
X-Received: by 2002:a05:6a00:3c8e:b0:8e0:467b:9b2d with SMTP id d2e1a72fcca58-8f21091b63bmr2981049b3a.21.1797569724188;
        Thu, 17 Dec 2026 20:55:24 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a5ad101sm9826626b3a.53.2026.12.17.20.55.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 20:55:23 -0800 (PST)
Message-ID: <d320764c-0f57-4e58-93a1-21ba7a2c9bd8@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:25:19 +0530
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
Subject: Re: [PATCH] PCI: dwc: do not treat all-ones read as enabled outbound
 iATU
To: Jiang Tianyou <jiangtianyou189@gmail.com>, jingoohan1@gmail.com,
        mani@kernel.org, lpieralisi@kernel.org, kwilczynski@kernel.org,
        bhelgaas@google.com
Cc: robh@kernel.org, linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
References: <CANiBRxftkXbQUJaWbf2FA17rcFCAGX46ckiPqp_HKoNh+=wKBg@mail.gmail.com>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <CANiBRxftkXbQUJaWbf2FA17rcFCAGX46ckiPqp_HKoNh+=wKBg@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24bcbe cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=BIgm5opEafBoIT-bbdgA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxOSBTYWx0ZWRfX0urgwCVTy2x4
 0JnP/8DngZiC95fhW3bNbStavBjwYj11D2KXtoC1K4dQmjAzN+bNy+pHA8UYisZKDOXsLi+eJ+m
 LEqMO9zaBE40QosQnLZEmUEIfrVVu9c=
X-Proofpoint-GUID: YjVs4amodYA5yDCVtF5oGKN8tQf_Uq70
X-Proofpoint-ORIG-GUID: YjVs4amodYA5yDCVtF5oGKN8tQf_Uq70
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxOSBTYWx0ZWRfX4HlW3x0sas/b
 /nZpTxbdKIfeWszdDRCuFSohGJ+FgM3qepqaoklB4dfSmIuGabcTyMeGTKZ1afWsbHLuzXHovBe
 HPCAMmBDV7aud+6W2wt+QThFLlza+FpzjDY9O5h1yH4pRg52pAXiRbgAszIMe1XS2A/JjE6TORt
 AdRESuY+wXxfWKAVjKBWPIocAtTd73QNx02TSKjA3lSyTUrElcBFRIfGh6Ol03ykmindcrfOmFv
 dG3xCVxQjPKmAkXL/eHEerom0yClBg1xhXBqgSD1b6DYI0/pYQ1RxPK8oRGJ3VXGRsBnxG1TGKx
 Bi4Cca7VZ2qIWrVO66L+HjKb1mSTdBnq+BfVGkiv6YH15nNEH3jzC47QBXoimJA21qgEBuzzAMY
 sSNzsAkWqlCZUUz2ejZ3xZiZgf83yCgGnsUCsBqNsMyXhyaBmWgsh3ySzLFr3q0iehEBpls7K6C
 lWoGqql3AWhNAPvtCoA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180019



On 12/17/2026 9:54 PM, Jiang Tianyou wrote:
> dw_pcie_prog_outbound_atu() polls ATU_REGION_CTRL2 and returns success as
> soon as (val & ATU_ENABLE) is non-zero.
>
> If the DBI or iATU register space is inaccessible (for example when the
> controller clock/power is gated or an aborted read returns 0xffffffff),
> U32_MAX has BIT(31) set, so (val & ATU_ENABLE) evaluates to true.
> dw_pcie_prog_outbound_atu() then returns 0 immediately, and callers
> proceed with downstream accesses through an unconfigured ATU.
Can you add info like config access might not give functional issue with out
this change but the access will wait till completion timeout occurs which can
be some us to ms based up on the controller.

- Krishna Chaitanya.
> Detect an all-ones readback and fail with -EIO instead of reporting
> success.
>
> Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
> ---
>  drivers/pci/controller/dwc/pcie-designware.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/pci/controller/dwc/pcie-designware.c
> b/drivers/pci/controller/dwc/pcie-designware.c
> index 12f102f..fb2ded6 100644
> --- a/drivers/pci/controller/dwc/pcie-designware.c
> +++ b/drivers/pci/controller/dwc/pcie-designware.c
> @@ -587,6 +587,10 @@ int dw_pcie_prog_outbound_atu(struct dw_pcie *pci,
>  	 */
>  	for (retries = 0; retries < LINK_WAIT_MAX_IATU_RETRIES; retries++) {
>  		val = dw_pcie_readl_atu_ob(pci, atu->index, ATU_REGION_CTRL2);
> +		if (val == U32_MAX) {
> +			dev_err(pci->dev, "Failed to read outbound iATU control\n");
> +			return -EIO;
> +		}
>  		if (val & ATU_ENABLE)
>  			return 0;
>

