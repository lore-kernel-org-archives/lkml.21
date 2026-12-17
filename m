Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482524;
	b=24PyxesH6/nWsTXWD3HMEqd6K7O1t4/HQ7N3Bv7HPzmyXK2zfpPVcrI7yGCQ+s7mQP1c
	 w29oYHxAZ2n83IseB+Zh8XwwwzxDMTwlZ+E6cZB6CQchZV8PWodLXNLf5YCLqgMjRokwp
	 HnFKk6W0N1xjsEHMwqn1jl+oNCVX6HLjsjlQWayK3G0C5x0iNeN2XdAlc2rHccQzM3aRG
	 cYL0O/mcYSe//3nBFSvQA21Ni9QastQbWgNiUqnWlCwuk1UsWgmx4x3a/1VsNfA6QMJQR
	 5TTAuc557yUXmWZ9qtCrt3qGE7gBLo7azRy00f4M/63haBvT8Z3dUeHwxO+XE8wYTxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482524;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NRfeikey8x92KDxR7zL/lKH9uXiAMWvzvBghYnLChWU=;
	b=D8tYjD8yJpfsWEBnjyGm1fM6cBMR3W4yCZzhX2CoN3SCLTPwlnzSqGoAzXeYAyQHdpB8
	 NTv85EL1B9XftA4kqaIZz6gkLaJN4c9NINAYMGpxT12LdtnV76bPR7KNhlLGplXD2Ut98
	 TCCFge85fVGciNIKi96slcFgj4XaMKbvtxZxhztuTxjCITebQbvqjYdM356aAsONkkHBu
	 MNzpoLeF+LmQ4SS3aCrUCaimpU9hklB+viqeqMwUYrt4wI3lTHR96fnehOELQm48PhQZ9
	 XuqxD15RikFwF73oPclZ6/xe3EiHYKkYBrzMKBv+AnnSBO39e2RbWdRb+4O7U1QvLlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o2LNbTVO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GVcqIctH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28719606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:42:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28719606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o2LNbTVO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GVcqIctH
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bJOl876305
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:42:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NRfeikey8x92KDxR7zL/lKH9uXiAMWvzvBghYnLChWU=; b=o2LNbTVOHrRXZcgw
	lD2YCfpMS02u5uKcx5yeufCh03d0sCK03rR3buvxNCq7xKkmfZZCPCVM52Ukuqf8
	hn2cznsQpjC+Onx13Okl4jgvS/53s7yRtvZ0I9m9oQ7uHnAZPFxkvr/NturGEUiM
	7E2KmF/UNfxbnTwa9ULbMmeaz71MH+SoXAhZjsgq96BIFHhYp8JogNykkV+uoAhu
	4c5Mab94CSxzh4BjzD4iPxIK6RXY7p311BlqB6rDLYXwC8va0NMhNW0Z42rom7lI
	RGo1y3XVu2z9WQZ8BBEBsWpFE3e5fP3sYFbvnFoXt8VaaM/6fgvBD7wGecBwllHF
	KgPCNg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkr46meuw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 04:42:02 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so450961a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 20:42:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797482522; x=1798087322; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NRfeikey8x92KDxR7zL/lKH9uXiAMWvzvBghYnLChWU=;
        b=GVcqIctHEQZvKIns2UPMf2TeSpSx/agv8ASSzoEfqk5FrMWSTius9xPPqYNBMdUxCa
         rCofz4zJlFcFqLZ12Q4bBClqhp25jbt2JayVhUBRddJ88w8JkK6rVNyQTrrwGkSCkiOG
         NtZSj/wia3uV/925BCOXfqtWFiRDGJvUDbNdmZ4pRtw6Ti8M5sDeC6l/r/ldf2K1B5DP
         Rwol0JaeuECQmBB6Yzfu9V6xv7+Ho8VJ4xaXvh4JU24ti4fTwt1KZP3cxACoBBB7jegZ
         uOrxLVKyMIJcJGrmQMnUoU0UNlTZbqcZ50uEHEliR1mm5UfqcAqtIpFMJtVr0uzFzcD1
         xSNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797482522; x=1798087322;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NRfeikey8x92KDxR7zL/lKH9uXiAMWvzvBghYnLChWU=;
        b=dR0N7TiTioM+95wdFk1pE+roPeQXkz8MylQwPCfUcES0sMwp+TG1rKWs8ghc7wRY3u
         fJFDRFLHoQyJ0CqZCk7FWBXdUtm7pMvWGE9PkfQ42jh4rMljQBreQbdwABYRP0AGmDCw
         13ftvESIACY9mpPRDgvk5Va/9XemPbVuLdzNGFzDVje/ky4r1DcjQUj2tELGYVi1bUte
         2JehzXIJ1B4NYVG/kIm7NMW3FdEfLJ/JAGys0paL+djKWBpA1YHgiFfOY8EsOTYRm3kg
         Ed1pkCszTkHM+HBQOgr5i8DOMv83wdfRYUMOrgsk0Iz+owgz+lhVDGi1veGqaiieUThI
         3i9w==
X-Forwarded-Encrypted: i=1; AL+hErGdhHyGfTI+S9/QYoLyB/MdR9t5UkfPr/AqhIVqXzDJKK0d+ABI0w51lyFGnSlCnXQlPbOgKR4zo7DrP5U=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX+bhxcoXjFdR+4cHgWVkoOA5sY/35bFGYBOwX1uMvztTPSO/r
	WyZTnSkypcwQRbj7eizgfTuTvtHYobPtlzqcN+DWCmkPzHKvZZ95tPPFRXYZtkCCnX34fzUWMSr
	C0UJ7of/xbdJCRine/eFWkPqZYhPiq/0xvAxGU+V6AV2/7FcPBIAXIGxGqBVfZtwqAWc=
X-Gm-Gg: AZFdTZfGUKoJtOO+DrMl9goLS44QCEr97sLMLiK/x1slDMxG0UZ83ZDI97e7+3Fkx0f
	4I5RNvgld+e+68L8Z8rY45XtJheId3izIa4/lhbNQYGaSaQaummrvh9HasYal/oVqT8ompEPUx+
	RrIpYll/5ZI/+JXGiW3srbySP+EAb7HB3Me2KQpMiP3xoXkiy+cJdFdisBEZutSUiIQ7/trrKp0
	+CjXMrvSnEUkkYE7RPmXeejHW4VoLxyIpkF8BKGXniO+bjk/xiAcTamx4wghmiX0htwzeL05ZDF
	j3A08SPc+2BwZyjlfw+bHERgxvnkD7wTAPoB307VOLGvVd0rTzkgDr9BpK1Ks/OL0L40cfTdYjV
	hBy6G+wfc7IlzWApVhxfi9ziVXyK8kzrLByfUz8MC3rFxIMGhndqt1k5Ql+fOabaHcaCZCHbFTe
	C53RtSdQGXdiQpghtU
X-Received: by 2002:a17:90b:530b:b0:3ac:97bc:4c7b with SMTP id 98e67ed59e1d1-3b9701cd59fmr497291a91.14.1797482521837;
        Wed, 16 Dec 2026 20:42:01 -0800 (PST)
X-Received: by 2002:a17:90b:530b:b0:3ac:97bc:4c7b with SMTP id 98e67ed59e1d1-3b9701cd59fmr497266a91.14.1797482521424;
        Wed, 16 Dec 2026 20:42:01 -0800 (PST)
Received: from [10.218.42.145] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351edd6csm13890008a91.10.2026.12.16.20.41.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 20:42:01 -0800 (PST)
Message-ID: <b6a8297d-dc60-4ff3-ac00-785ba67eeb75@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:11:55 +0530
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
Subject: Re: [PATCH v2 2/2] PCI: meson: Add system suspend/resume support
To: Igor Velkov <iav@iav.lv>
Cc: Yue Wang <yue.wang@Amlogic.com>,
        Lorenzo Pieralisi
 <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?=
 <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Andrew Murray <amurray@thegoodpenguin.co.uk>,
        linux-pci@vger.kernel.org, linux-amlogic@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
References: <20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv>
 <20261211-b4-pci-meson-suspend-v2-2-cd4fa0495430@iav.lv>
 <32a9f47d-137e-4054-a849-daef1397014e@oss.qualcomm.com>
 <20261216-205045-re-4fed118c@iav.lv>
Content-Language: en-US
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
In-Reply-To: <20261216-205045-re-4fed118c@iav.lv>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=V4roQuni c=1 sm=1 tr=0 ts=6b23681a cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=YULWjUI1_4xt_-b-a0UA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: O8tdFVe_Gg6t-ZbiO8TvPATUHZX_Hwvl
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAxOCBTYWx0ZWRfX/5QGeZSZLm/0
 CgDQMHZgJ5AVf8j4GKrv2BTjOmw3aOUhNl2G1cN3Y5etaclP9OByuV+zuoghqbTiAlUR5velu23
 6+qkX8gXuC7cFAkcyY38aIla8yUMyZQ=
X-Proofpoint-ORIG-GUID: O8tdFVe_Gg6t-ZbiO8TvPATUHZX_Hwvl
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAxOCBTYWx0ZWRfXycdWhUr4izQ+
 foE1k+WPn9kuh6oUX9cTGvCD7VPYtSsnktBOLv3Cek8VIsRd3VfRoLXsbviZHY3fbADRRc6B0v/
 h2gkEdk2nXBER+Ap4Ua7+Mq93hnXHbhkkQ7ZKRHyonj22QsS3gwtHTvEJHJbr9XzaN993ZA37n1
 i56fFAuRTm0/OGsVo+hTj/2ofYu1NF4awi/A7O9asEBV02r9St+FMQoOqPjGQ4Wo2/SuGAA0t87
 dv9pu8TNEt24yNBDt8UHVT9ynyBTBkPjzYJ8bHhbNS4JcqD5X0P7wRLMKojT43oVnTj8RJfkC4n
 lwAY7gGpl53IbT8ujdpcxmi2ew+l4VqsP2MxzVjOWFAAL8eVTDS129J3GbPA55Gy1F9gk+cu1Z4
 iRiAeqecQZXXOf1c3ARkLXkoBYwysaPtkIluHa88acAnLcnxOoEnR5kOwYB0/PEhwDZA+0HqN1Y
 757UB/KX63u/H8MwgOw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 phishscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170018



On 12/17/2026 12:33 AM, Igor Velkov wrote:
> On Wed, Dec 16, 2026 at 14:28 +0530, Krishna Chaitanya Chundru wrote:
>> On 12/12/2026 1:07 AM, Igor Velkov via B4 Relay wrote:
>>> On SM1 the controller sits in the PCIE power domain, which genpd
>>> switches off in the noirq suspend phase.  The driver has no PM
>>> callbacks, so the controller comes back unprogrammed and the first
>>> config access to the Root Port after resume hangs the CPU.
>> If genpd is powering off then you can use GENPD_FLAG_ALWAYS_ON on that power
>> domain.
> The flag is per domain. genpd requires an always-on domain to be on at
> init, so meson-ee-pwrc would have to power the PCIE domain at probe on
> every SM1 board, also where PCIe is disabled, and genpd would never
> switch it off. Setting the flag only when the bootloader left the
> domain on, as the driver does for VPU, makes the fix depend on the
> bootloader.
I would suggest to see this series [1] and incorporate genpd patches, which
allows the controller driver to decide to turn off or turn on the GDSC to your
series.

[1] [PATCH v2 0/9] clk: qcom: gdsc: Allow USB and PCIe GDSCs to stay enabled
across suspend - Jagadeesh Kona
<https://lore.kernel.org/all/20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com/>

- Krishna Chaitanya.
> Hibernation would then rely on the boot kernel: the board is powered
> off or reset after the image is written, and on restore the controller
> is as the boot kernel left it. On SM1 these callbacks handle both.
>
> Igor

