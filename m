Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032308;
	b=S0XkGH58hMzdGwYJL6F0xFXz9n+Bs4MrFGW4jcDZAMfBokSXI/2T+peSKjTqky3+h3Ku
	 RVekYAbLRDwE4ZVFNs/QwzqYwltrItIDjDaHpuSOlYmDUXsrDNG3NNomvFPwjyIEPgCSY
	 6dwCm3/jrdP1zMqNKK0W/+53L/E4Mhif7GiQP+AOlXvha0UDGaW4Sx4gPuUB2qhj5l/5U
	 yDYm7+5giu+RKWYaSLApOzEDa9A7n1bdO0+3Ow/ay7Yrv+ANCANIwjI7/IFeON1HwAu11
	 KCPjsxkO5u+AfbN4d2TwTkXPAh0IlC0cjEo8IWOxiSWFdzNS9LR2n1w9ORmApD5A7lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=;
	b=NRJ8W430Vts9QXnF1mgDcMb83+PuT4P8BpHZGF4Wl7wHal0E3kNreaRp2xQIsDFb9/uS
	 6Mq8GQgcurkxa/xD1slAo0Fik4KeWDkj9vAOsIttBMxuSajk9ozX1ePoB6TLxGaXu5iF2
	 +JzK0Wm1193uLVEluasAoOw4XmRnPZbHhEOPznTXmq898lMxKkfVEsXMz5GxWsw+s6vHR
	 ghZyU73AaUJiLcgHK7bmCcvZlIaGOeLMsT+RE6B/heTeTWyK5632O3QHhyy4zRSmG2Bby
	 OgP9buYe83WjEAaI51Rjivw/XVEDP36IxIyXAvy1hiFMoB11+Jc24G6/iOWPxZdnDcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VB4doc3H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bsrm5lRV;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50E17606A695
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50E17606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VB4doc3H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bsrm5lRV
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Uwe52375833
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=; b=VB4doc3Hb6nXHtQH
	oM9icZ+GWD//q74TQY2fzhi2BSffmiBJwZ5EvZWS9KW8PVd7DWRgcT2XN854CCBF
	Z8vWuCRrt9NRgexmnyhoQRU0ehHT2sNg0TQCDlhHYkefqA7wFNxDtCat+WkOgSYZ
	zhDtGT413ATWkD3EpsfHfVQ4QGz0dV660uYwTRGET3Ehi6T1BNEak6Gd8qTNbzVT
	q42YMwEgl4U+gX/bnrSnQ028vSvv0AR7jWeFy455w+dkOjZXwqRo2RyF5I/eagWL
	1kpBzl/gE2VVPVe9JxUEfVdwI8/yKPOg+ZlZsLUIRnXiwA03scoWxvJmXPMxI3vX
	qFUV+w==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0r521-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:51:47 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94965dfec53so91906685a.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:51:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032307; x=1796637107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=;
        b=bsrm5lRVg5zmDGIFJmfDy6P+ex2d7s7CILhEqL1vuS7/u/32Fxh7X63lfp28go8yYo
         cJ5voM88r1L3eVXisoZD6aZ8EVBkWqdE3DIv8dOvV9/GcQSN7iVXFCxR6Z2s0ogvK5gO
         R0kPuF6//5F0OBhofFsfnDFMN+5VSkiiSPd3Smr979GaO/JT5C/Q+VQVDFlVl6X9NfFj
         dGN1Ld/ZxauxVzZ2V5InkF8lpVkdsDCeyYXLH1jFKZiI8awe3TeD1jdFoLuUTz3KrlNF
         G+t03NNjScko0fAvCTcCnheEGfPnsZSF8EylV+AfLXz7i3IXt5eIKssKJtUqQoXUwosd
         5nfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032307; x=1796637107;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ygUp+ARNkBSxivEqbEGHjkDHh9agkuD6zkebp5baY1Y=;
        b=koDf23Lp1ILRFL0VC50hAgbYAlZVbbrT8/E43WXwIBo3gB6niFqYpwivXTi6c9XV7x
         B7zNuQs87qYHuKAb3XoeJR6rV61nbt6nYGBzqBPpXtJrb8OcmmbBUQL6kdgUxuw01lOn
         VPl/XnxLtIUaWkyzPhUv5U/qChYGjQf7U40kaQwtvxcOi3zhZT1iS81cWK4ILpSy1vez
         flH3/1cy3aR4NU5+1skcJKTeO64yyLWiN8tkDb1zOVRAONS7FrsV4I2rre36YqrzpfTg
         7AjnLG4Hw9/34vnDxK0/WWuMFcY9IVZfYiHHSxB+fwjcTTUj0TIubgGRLFobgOeWUL4o
         Zhbw==
X-Forwarded-Encrypted: i=1; AL+hErF6mxxyGhwcu1imhzPyISj+EOaOgjQKhxJJS4HQYXyrwigsDR37RtRFSpfLqS4v2qtUDGAcf+Fcv6QlSng=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+D5rNSG52k0j2yAs1DfTNHN4t0AAuASRBhq3dndIJOo+b/fEa
	KeV+4MiO6V3KMCcpXzjPsqewCtqMBt/WPD5EBs4IW9XpG8o1QRv4uD6pS6E+j+RZnMlOMVinq7b
	Aqwgbv/opSJK8oCBn7Eh+Z4BOtjeZnb5bgYsJfx0Bb9KyqEB+d6BX9v1zeUdQLy9xxdk=
X-Gm-Gg: AZFdTZfXvWnjy+S8hGEU0HtLEhdoWmnDLnQEJ2HcdG7SMPZIeJtV+E6lG1WluE0+5xS
	Gec8E1MfEcnjrE2JyBqThAc+pN/Iqz+4ecmhJqeV4X/+Spbc4jDsPyPrRFrAq72z1h2k06Kq4IY
	HXsPrcxMMWV70vmLWaC/re/EN12XctKgE1TmGQK96ypRG8xBFq4s5LqWbjcg8lCqw42S3/JThPC
	9LbUe0Af8S8igD7NWfQRCWBUY40ljyWb83aLnRf47/MHWgfdbIxZqDLr/atsDpKlxv1k9iKwnso
	ahPOxtLI08Wtpyw3XH7oT5SDNxSwDRvOC2SX7WDs7ULF3SNKLPzpJVYcMk1QHBfuNdjFVAwnqYU
	a+KDwSbvm7L6pG580R5sBDcHc/elU+6eW2bWJ5FnNe/8RqqmtYxJXB1n5mVr8J1IL3kR4USg=
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1219709585a.3.1796032306826;
        Mon, 30 Nov 2026 01:51:46 -0800 (PST)
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1219707185a.3.1796032306422;
        Mon, 30 Nov 2026 01:51:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1124342566b.37.2026.11.30.01.51.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:45 -0800 (PST)
Message-ID: <d5d06e21-82d1-4388-966f-149e68577c7b@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:43 +0100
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
Subject: Re: [PATCH RESEND v4 19/20] arm64: dts: qcom: hawi: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-19-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-19-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: LuffJjaiuQe-vy7F3pxGT6N02WIUD8_P
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX1ttzRFBJU2ph
 u7K+rTvmVGLmpEfNEDcnMbNgRv3rCQ5wwKa4Vm/0nKXDohKKkltFNGQ+NL1icwrST76jUYve+Y2
 4e0IboJHmzexErDJGrNQ9OqZot5lSNQ=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d4733 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=EdqLEfvIscyUhf1CPi8A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX3o5tQP2TakDt
 7+eSnY46yNEHbsRqM3cRiKIG+tNV6lvkEl1kTKPts525q/CMoZe9qk0BjbyUQYm1sewKHuq3IZA
 03DYoJBd15j3pyjb6eTwKNMSO/KY4vFVRI+hTpHSM15FnbD0WoqrW2K3lZbSnrIHT8lq9kB0n4p
 N+bvGvqPKyq3277sFxpKGdwSjN0FPOMiSk+2sU8F4H02P2fzW+zoCUY38Xk8f+IdaPE4mKKWbkl
 u7qq6l35NIu6iHgXGSO+nf1L/HMkrYbFLoyPstl0VxaKM2S7QILKqAoAzOV3v7UDXdO/tkxcBgl
 g9++pbCDhdy/Nyz2nllxIiYF3dqKSWn1r59aZZlQ74XpH7kKi2b7xWETJ5p/j7FV1LnBo2d0L+G
 95EtZsCqOTIVyh7dcojqCSG3GDh2tgYMUUqogQ8zVhtcbfXnHUAWXYG+hJ9X4dvCAwp9ba7Y5eC
 O1CCKnXOnVE8XqfimVA==
X-Proofpoint-ORIG-GUID: LuffJjaiuQe-vy7F3pxGT6N02WIUD8_P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Hawi the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
