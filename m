Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797825395;
	b=Z6he0i5jZk49coSTzG+swE3BgQsHAGJBExGRZB90EYluPUDo6SKITkxPFbGuZm5V2cU5
	 0xXebT4Q5RvdAiAY2qbwxgV5JsdX7ACF23k9ZOke94WCCkohnpGe54xnRbLIi7ce0RfrA
	 TP658PSRG09h2HL0CMTCuvXN92Q3wikZdHPNhldXm2OjLjXNWB8N9LK6PeychqZTq7gn3
	 iCB0JxP1Lt/c8a5BmrX1KZYJIOQhdwLIt4n/9OYw9+k0QM1ciUGE0dMpLlsy1poZgNMFm
	 hW8nTEpleh3J3bAxImyX15Rt8EH+sj2jThKancde/CRHwSokTVuUjIw+sBIkvQ1b5uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797825395;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=AaBVfe/4TGetekbxLStEuzVOsvPlQRrAoD/l+GrXUzw=;
	b=KueQmvQuDpanM1RG4JS7hr+XxyrwS9DZ79vn/1wu//+OiRQYMNMiROcEUgayKdXm1fkE
	 ti6zHGYLZnIfp9LAZEku65Hs+g3HqtmLzGWTr4zQQ57v01gxTxo80Dp+vtMDczdgntFuy
	 nRdkUE4aIDDf9dDQ6/KtkwQDvfsj+GhfQ/G+Zl0drwsGFeaf6AqRJjska80i6y0VYPbLW
	 D5UHFi6Sfv9JySnAUOd8Ln5Z92L6Hv99ThzlfW9LVdo+5GLjmuHDbSBRS9lFP+BVT4l/r
	 UPnpzDfxAGrdTtfqlvHDQoB6cN7Itn9z1t7WGWKSJPudcrM+QHO5/S0w4eceK9xmJrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cG44Q9Jj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bijt+02a;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FF91606A332
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FF91606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cG44Q9Jj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bijt+02a
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL0v38O3810421
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:56:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AaBVfe/4TGetekbxLStEuzVOsvPlQRrAoD/l+GrXUzw=; b=cG44Q9JjxZXl/eHK
	E0WQYiKYDWtdVFg6I0P7JKzttf5tVNnuUDJLHanXDy+tmsI+HX7Fi2vDnxFi90eX
	+x30gIBGs1EOQdPglkOdp8aVjcHQGPD1HQS5B86ks2VBON3q6y9/pYDAJGj5D5Tu
	I03i0bHcaoaZoVeSzuCAWDtHQX9W/TlLwfV1SK7v4utZgBLBDXumSIkeFVcMHji+
	o5qquqBxXLzrRuVGR51zirEl3KmDrfyhj3ZX1eqiqPrwZiaFhMIND3dn6Z8LmSf3
	yvq3UXH4DgnFy5Cp7pHKKb7wcdZaQ3xp3dOhvZ41pHBPoBP9Ms+ipvLoSq67EoSi
	yo6yFA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnjpfcfgn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:56:33 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8f2560f4971so343723b3a.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:56:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797825393; x=1798430193; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AaBVfe/4TGetekbxLStEuzVOsvPlQRrAoD/l+GrXUzw=;
        b=bijt+02ayl+u7uQQc5X8CTyTiiAp4E7ftXOJY5R+ST5a1aqmDpmgQZlpsBzNcg+5Ug
         pJEYCn0ux+k8yNjIE8TWXM2X7ORHzCBK9NcXQHCiQdAhxEqUMuna/KvoFetDHTAC2hn/
         CmhL/Bf8Ek19LGgy6qugVO6F32HjApotxrL3sN0RprfajfnGdq3WVsVV6q/7Hls7s4+k
         ndrYa0hnNahXvGAF8RLvs5t8+6B3YLXeyfO+24k05YRI/dNiwBF8X6dOheloSJSJHmbW
         WMK4HeijlLpP6/zdW3Ol/jMYI2qZOhfj+8PsaiNw9Lb193ShLrP5Y9RztyP1gXFN+QCF
         m89g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797825393; x=1798430193;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AaBVfe/4TGetekbxLStEuzVOsvPlQRrAoD/l+GrXUzw=;
        b=MMnB1GVeMbopKOWPDdGdqaP75Ip8bgaDb2DvXDLcJBW5kIt1ikioZikEta8FTlfCCb
         kkoUP5QrzhtSIMPsRov084zlDXV1a3JSYwqwKt+4OlAQ4hLmkYAvKUX/DO17D01fRXyQ
         k+mzJpjiy2HjrvYWbImw0W32A/etybrj+axSG43S0IVx/lt+Eivl3dLSADquR9oeoKeH
         6ZZBl+tRyxtxs2JxxMEeSakj3z4JToF8u8B3i/Pt2rwB+Z+EiqbM1b1yCu7nZxBvCH7Z
         gbFWEye7D6JK9e9/Pzvionf4EVDBqtw/ckylccdEdkRY+/19jw5uX8IKiqf16CsurHUQ
         hSGg==
X-Forwarded-Encrypted: i=1; AL+hErHgdVByYeIqLCtA/qycKO0O9E0rWDjvcrPnAr/hBGtoypRdwQvcsBdsoXXz+VC8sCx8xAKPB7I2nj3DZvk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHPfczzoaJuJsOthBu74iEU2xUaz1Dqq3uswtsKDIAH3GiybXW1
	BxOb6OYcvIYIa058TCrdV+oSH4B14fC9V8zAK8VnLST4z48Kv3LKDwbrHFmqeuI/oITclLrjZET
	9eyiHMGauAQ9vJRwvHLWRqV5BKG+gEbuKJALZy2IWAo0LVtNQzuPMe38PgK3Sg3+dcFI=
X-Gm-Gg: AZFdTZdFZXj5nJ9ARGR+cFS5mh0eg+VUk2u8WyfV8fCb1J7seqmIipHMUPPfoD8xnHJ
	nclK6i/+ECfG2SJQIeakf1a89IIZTMW2VqVx3zrIseqNg1XGdSFmCtgg7tmctDhTYAFy8RZL6EB
	7RXSLtVSQYpZF+9R3m20H/bVD4X02L+aJk/je43lXEwer7S6q4CDhstOh6ucEBRmuF36g/13g7j
	HEkJVpLkFAwHzaUC8kBY2aqdKmO2eEBMD5Tvpsvg90g+VneynwyOnlWKN0HGB0Un34gAOuQ7WTx
	RcBpvDGOiFvR0ApEgTv1DPGARxxl3mb81w48F2EhRE7sIAlWaBv8rvy7AR+iZPN8fs7nIucD1qs
	7+RW7+GsgE58bpGj9zcVPv1mp2Mv92I8hwVry/nQbBUev+OSwQUDJptlTyb9c7NNF0WrWcP5ak0
	U83n9P0WfPV2Ej+vCg
X-Received: by 2002:a05:6a00:44cc:b0:8f2:2b71:6da2 with SMTP id d2e1a72fcca58-8f246d5203dmr4282473b3a.10.1797825392970;
        Sun, 20 Dec 2026 19:56:32 -0800 (PST)
X-Received: by 2002:a05:6a00:44cc:b0:8f2:2b71:6da2 with SMTP id d2e1a72fcca58-8f246d5203dmr4282463b3a.10.1797825392472;
        Sun, 20 Dec 2026 19:56:32 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623b276sm4133161b3a.20.2026.12.20.19.56.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 19:56:32 -0800 (PST)
Message-ID: <79bbf352-98d6-4856-b264-982cff8d9b6a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:26:28 +0530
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
Subject: Re: [PATCH] PCI/PM: Restore bridge bus numbers before platform
 power-up
To: Oliver Schinagl <oliver+list@schinagl.nl>,
        Bjorn Helgaas <bhelgaas@google.com>
Cc: Oliver Schinagl <oliver@schinagl.nl>, linux-pci@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261220141807.22462-1-oliver+list@schinagl.nl>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261220141807.22462-1-oliver+list@schinagl.nl>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Yvk6KaGcA0lPZfcKcgSM6mu1ag6SofsI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX3dofRpRwdw6U
 dLN+xQEZxLEZyeqTPzbJmUzWT0yC7BV8CmYy5jhUagy/WOF8ZFLJxWltB+GKTCHIhxK1UUZqtl2
 HbtqSuJhGxVhW4UlKtLhvyz66ANEJtA=
X-Proofpoint-GUID: Yvk6KaGcA0lPZfcKcgSM6mu1ag6SofsI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxMSBTYWx0ZWRfX5Fp1fChUtoCX
 sTKTJCPryw4Pkrn/MYghVuuvz1fXvnnUEpjyPEnwdAv7HsSZ7oh/uGmPNDHthAfRGGizJmSEeDf
 reF/3CqfLwhFmk/LCBC4q5a/hqwaBnQB9zUoa94LwF29R+jL74yhwMaWQjMayKYhpyVsu+68ORW
 IrYncwFiksqTLl1Dqc5YDGKy7RaCsMMah97/FhvVEBULAbBbKUCGguYwIJ3a7myJc7Zx5Trq7Kn
 TkVBIIjem/RtK6MuwGs7NsP/X0lfmyg/s4tpJZqkruL8IU+xud18Nz70suyTpbFreRQZzohJagf
 2GYT/+glRGyGUglvRrO4YDg6f5wXwZSSjQID3anQMUvZfw/BrS2XT3Kfi7S3j/Yu99fUL8p+pyM
 0nA+ZmkxDCt/J/SUEdKBE4mo6SRCHRmIi2IYB0fhwbM09vdaI/k68SVH5v3Ux72WTbYtN2SxNCM
 bA31PVCuqlyaoypqOrQ==
X-Authority-Analysis: v=2.4 cv=J/o/fwnS c=1 sm=1 tr=0 ts=6b28a371 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=CvQ3IjafAAAA:8 a=aA51LeNszDUpXQjIxZQA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22 a=BG2cHyFXwb1O1LB579zk:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 spamscore=0 bulkscore=0 phishscore=0
 suspectscore=0 lowpriorityscore=0 impostorscore=0 adultscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210011



On 12/20/2026 7:48 PM, Oliver Schinagl wrote:
> From: Oliver Schinagl <oliver@schinagl.nl>
>
> After S3 the bus number register of a PCI bridge is back at its reset
> value of 0 until pci_restore_state() writes the saved copy. On resume,
> pci_pm_default_resume_early() calls into the platform first, through
> pci_power_up() and platform_pci_set_power_state(), and restores the
> saved state only afterwards.
>
> Firmware may need those bus numbers in the power-up method. On
> Broadwell-era MacBooks (tested on a MacBookPro12,1) the _PS0 method of
> the root port that holds the AHCI SSD (RP06) polls the class code of
> the SSD behind it, until the link is up and the class reads as mass
> storage, for at most one second. AML locates the device below the
> bridge through its secondary bus number, so with that still 0 the class
> never matches, and every resume waits the full second:
Like sashiko pointed with this logic on some platforms we may end up in
accessing the config when the link is in D3cold.

And it looks like the issue happening because you are trying to poll class
code of the SSD after resume, do we need that poll logic in first place, why
can't we have the logic to wait for link up only and rest let the PCIe
framework take care.

- Krishna Chaitanya.
>
>   pcieport 0000:00:1c.5: PM: pci_pm_resume_noirq returned 0 after 1074549 usecs
>
> Write the saved bus number register back before powering up a bridge.
> pci_restore_state() then finds it already in place. With this, the root
> port above resumes in about 70 ms, the fixed delay in _PS0.
>
> Signed-off-by: Oliver Schinagl <oliver@schinagl.nl>
> ---
> I've been using this for a while and it's shaving a good second of my
> suspend/resume time. I'm not sure how this affects others of course,
> according to my AI Assistant, who helped me figure this out and solve
> it, stated that this was a _PS0 bug that should be solved, and not a
> macbook 'guard'.
>
> As I don't follow the list, please be so kind to include me in the CC.
>
>  drivers/pci/pci-driver.c | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
>
> diff --git a/drivers/pci/pci-driver.c b/drivers/pci/pci-driver.c
> index 7efe808..e589b1b 100644
> --- a/drivers/pci/pci-driver.c
> +++ b/drivers/pci/pci-driver.c
> @@ -609,8 +609,26 @@ static void pci_pm_default_resume(struct pci_dev *pci_dev)
>  	pci_enable_wake(pci_dev, PCI_D0, false);
>  }
>
> +/*
> + * Firmware power-up methods may access devices below a bridge, which they
> + * find through its bus numbers, so put those back before powering it up.
> + */
> +static void pci_pm_restore_busnrs(struct pci_dev *pci_dev)
> +{
> +	u32 saved, val;
> +
> +	if (pci_dev->hdr_type != PCI_HEADER_TYPE_BRIDGE || !pci_dev->state_saved)
> +		return;
> +
> +	saved = pci_dev->saved_config_space[PCI_PRIMARY_BUS / 4];
> +	pci_read_config_dword(pci_dev, PCI_PRIMARY_BUS, &val);
> +	if (val != saved && !PCI_POSSIBLE_ERROR(val))
> +		pci_write_config_dword(pci_dev, PCI_PRIMARY_BUS, saved);
> +}
> +
>  static void pci_pm_default_resume_early(struct pci_dev *pci_dev)
>  {
> +	pci_pm_restore_busnrs(pci_dev);
>  	pci_pm_power_up_and_verify_state(pci_dev);
>  	pci_restore_state(pci_dev);
>  	pci_pme_restore(pci_dev);
> --
> 2.56.1
>
>

