Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300312;
	b=XMVT3Q7NHy8X6/AQM0Dy00BH/aXzwgqTKpF9J/VeQTWp9iwgIkmx5Abi4jajQkVKaaHU
	 OhfBkq6LxriVoo82rvymyQCOMaAUs9EdAgahtkiOz2ZTz9pyB85TC3hSPEPkF9rzsAX+C
	 XGAWYQEmEXMPTgTZ5dKdxRnRLM3tg2lco9BfhscZVrvvJdUn4FhUfApj/rffMoJgVZEK9
	 YxK3VPm3RQR/J7xPcFQWJZAbCGGljiKApiR+CYB+xHJlhvsfiEQ9B3NfTEu7OCpEj+rpt
	 fAs8UuLt2r6LBxI8WYgPAMvJ/nT+qivOKiet/dFiaa4fo0NJTss5NtryFgRXdCeZifQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300312;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bu1I5gjXKqsV1OvYAEfafDGiWdMOGNLiaUUIreiQIPs=;
	b=qxvlyPAe8DlCiTYl+jVlj3JSf27WL+/nqZ1iPsSdDiMfhntrgBkG/Oj33bVBa8TGdKuk
	 pQhggXdkdlUCrLhM0f6mW94mLjZSp1MR0YqpdDymFztfTuZoPJdn80jxw8m6yL+o7bL1X
	 w9Tx0cfwaMdZE8VCUSB9II2wfgeXsDY3lOvosR7sFQc2R4kIUUxwzSD1ZVC7tHrsk7NAL
	 G1KYsgHwjZIdQzqgtxE2U8gNnHQnbe0iJBx9LlQMArcfYmkPEVlDANqyI+XypbWmVmkg0
	 fiCwPSsXeJoq7gLsNzAAQkNFJAzQv1taifdIc2gBd9ofolv7amnjLugR7/3QHnokygA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jOV6cezB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="WUCu/aq0";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085A7606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 085A7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jOV6cezB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WUCu/aq0
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AGVQa2692330
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 12:18:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bu1I5gjXKqsV1OvYAEfafDGiWdMOGNLiaUUIreiQIPs=; b=jOV6cezBRcBozfZ+
	XzQIxUNoc/3bAK9P7rPYZyrIWJLF3e8t+KjmCA7/5mhCA9vkoJWrx5YL/C90qxIW
	Vt5u/NY9KUOX2ICy4P2/OumU4NAT7QjtGN/eDrMJeyI4EQzy5vIxSL9pAfGyRUeJ
	UC1l9gHmorFpMe1IxNXaPWARFETKczcoxvTs/LMXhkGgge1CrPUZxY8O7GfswqQc
	l+0m465gPw02yh+lBHcNyoSGqmk9XaAXqvkASVb0JdYy+CdDCUtJFWqynPhHrUsv
	HhGodg3vYVXx4b59Ny1ewwpbBXaSbxpuMk14VelhsTS97SXQHSz2O3SzvsFPEpZ3
	NG/a+g==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb28g9reb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 12:18:31 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94a39a014daso52029785a.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 04:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796300310; x=1796905110; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bu1I5gjXKqsV1OvYAEfafDGiWdMOGNLiaUUIreiQIPs=;
        b=WUCu/aq0UfHZmFwRIeCBYrSRnvkaSOSXIb8alVxTJTmEEo0c1Q0+bJnZAe2GLruYaM
         vBCLkj7PJjw6ozoeOGL/QnxJq4KHhTp3uY7b0xpjlyvR+OKC+ZQWTUvuUZSOkytzZrrx
         4m092j0uPPMyjNeoUVv6PkxXQmfOtaHQekEyYa1b4bVqnAZf/8Mt9E2m8B58xl2stZ9k
         7HuRXDMT8Bue+h642rmN9cjq66hiU9UJofg8LwU1f+jFhsgFB2LqEDkYIZkawJzq5RYI
         fwexuajnpGecdBGrqC0y6f5l6b4HI56Bwzrlr+RCKqzXoKYb2HbCOUQ7EgLlN0c5p9e/
         ukCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796300310; x=1796905110;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bu1I5gjXKqsV1OvYAEfafDGiWdMOGNLiaUUIreiQIPs=;
        b=N7+1V1j8ajL6ZUKnegCQR0fOjc8p/NlQxk7Wfu5zBDbMltzoVbrDiW6eASPosPui7v
         rTPj5cLrRGZGekBJl1v8n9QUuYtORuE782xF97M3ml2f4rGyadYF/mRGOdM7LOcbGQhy
         houBG+NrZiEfsMXVg7w1NT+l8RFXopqA3187YAvZZta/yq3WhcLf1bn0rKRM2qIQSjr+
         wmoOKKrI8ynvxRk9bOKzH8Xz2I95W4a4vXIL++0eJ0nX4GfCfB0h91jDoKMDb+IV7ofO
         GYvJvm9JbXNhw5oaOaEbycMbeo1dxjWvdvRgfmqVCBXxXvpHmeuhlx8UyHUegGrQaRJ5
         iDZg==
X-Forwarded-Encrypted: i=1; AL+hErHkCJB3Rg/WRSmcQ6ngiLEJsSDa9GTc9OU0Jbf0sEkh55c3n+S/6UAaCaaYfxOYQoCJMigf6Y0iQ390tkk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9lSbiibQsX/SJTEIRU15cwk438UAc2mC6xZxOH/USuMeZP27Uo
	OC8AiirzVfYqUQuU9rMC6lJKNFmyWZVeuy8faFsD2thc28w8ALCX/x7ARRGHx9KDUABWyEucWoJ
	qPeQmEUcgVe4CMayxR7mYffoB57H3xbjsWPrQIulURNHvQXpozdGgTEZHD9m5Wfh8/IM=
X-Gm-Gg: AZFdTZcXE0urJV4f26d/IrwuBdatwghnHqZRhU1omfo21BSlV9pwLQpERjOp/lPHUiV
	qWAkeMz1xpUaKJmZEFG1BhSwF+FHhnAO+XIh/x1HYgDNbf5FETJdbJGk4lCkhFYk0c4wauY8u+Y
	iBbzps0/F2GBQkK9usD7RVCpUlo3yi+WaFeA2Z/JQX7cYTmw8yJ4xah4GJba86/Ul+xtZ785lZK
	6wFSfMBT2DFwAGo4WGdvYMAGIcAfJdKzmy7dzjnFnJ6HZpSpTF7sebBMswn7FYYpcQRisB+0A5A
	iaO6hNpMlpsE7vmZLIjpbQV8FwaByoE6PbZHwKhRf2++5/hqt+dB2t4K0GmR8/1AKao7bV8S43e
	FAjbrmI8wyrspIj3KTn6HI3BHyaZe/ez2thmK17PsUEqGnLRmVt/hnDfA3ipS9dETWd7DKA==
X-Received: by 2002:a05:620a:6a07:b0:949:a3e7:e0e8 with SMTP id af79cd13be357-94a746e25c5mr213206485a.4.1796300309977;
        Thu, 03 Dec 2026 04:18:29 -0800 (PST)
X-Received: by 2002:a05:620a:6a07:b0:949:a3e7:e0e8 with SMTP id af79cd13be357-94a746e25c5mr213203985a.4.1796300309612;
        Thu, 03 Dec 2026 04:18:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae68788sm1462800466b.29.2026.12.03.04.18.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 04:18:28 -0800 (PST)
Message-ID: <cca1f132-78b8-41d1-a2b0-92a4a185dea1@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 13:18:27 +0100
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
Subject: Re: [PATCH v2 3/3] arm64: dts: qcom: sc8180x: add IPA node
To: robertijtsma@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261126-sc8180x-dts-ipa-v2-0-e919ed1643c1@gmail.com>
 <20261126-sc8180x-dts-ipa-v2-3-e919ed1643c1@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-sc8180x-dts-ipa-v2-3-e919ed1643c1@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: kler4idp4LbScWcWO0Cs1VcGpiYm5D-P
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfXxJpIebJgMCqT
 y96fForEGF47L4KoTioVQC6NJeZtxZaLWBZhj8/j/qLto1NY6USPCDHOzXu1w7LIRm2lRya6933
 LRYyUcXFbLXM7qIMRPKDxuh//WId93ErFKVgL4dulSS16iS2MmK/8TYua0uammZHNOeGc8Tr8XU
 PeESWDnnka8i+AHd+JYSsJZ+UWjGBrx/gVtgEGjZp1G5tbytjlcuw1sWPI00CKSo5md6iFk0yvd
 5hzP5EbXIDHimJK024zSpu/wDhWgCOEkCKZgen59axFQ5vYCFbNzROBGlFtXvEAwGSfTPXwL0eU
 YOOPR5Y+KrH5Qbgu5Q9yH8aHzI06r8P0eaHSzz7Z/K2IzJ6Ox/OGVTBpgPtjyFWQPAmYhxVf9/5
 lqKZtcY5B+XovjXVdCyEmJDAocJ3MUkDTrybdnHBI7fA+0e+UH3LKvWhBRvfdoNHqKYe0TLtACK
 dLSKV0pxOusHmb3uXNA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0OCBTYWx0ZWRfX77wp9amn0/I0
 BppXs8GvsiCP/9ZNp25Rev25qv3SqT/d9WgDBaFKXwjSmxFAXgJMiQCdxxCDJcwJevpM94tvjy9
 g46DjBmI9mK62vKQHZRveWdCru/i1/g=
X-Proofpoint-GUID: kler4idp4LbScWcWO0Cs1VcGpiYm5D-P
X-Authority-Analysis: v=2.4 cv=Za+IpcVA c=1 sm=1 tr=0 ts=6b115e17 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=eaespEtqatY_W6lmoGsA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030048

On 11/26/26 3:10 PM, Robert Ijtsma via B4 Relay wrote:
> From: Robert Ijtsma <robertijtsma@gmail.com>
> 
> Add the disabled IPA v4.1 (ipa@1e40000) SoC node to sc8180x.dtsi with
> its register regions, GIC and SMP2P interrupts, RPMh core clock,
> interconnects, SMMU streams, AOSS QMP handle, SMP2P SMEM states, and
> IMEM sram reference so board devicetrees can enable IPA with their
> board-specific firmware and reserved memory region.
> 
> Signed-off-by: Robert Ijtsma <robertijtsma@gmail.com>
> ---

Actually please also incorporate

2279111cca4b ("arm64: dts: qcom: kodiak: consolidate IPA properties")

Konrad
