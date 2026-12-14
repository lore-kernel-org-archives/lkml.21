Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261942;
	b=DRnQofzTY2vqACJXloFZaoA+dQ+YbPNqsExHYWabd4Om2+SMiGofvm3ejfHrOfinO065
	 gPToCrvUoxuRi+SjCGjYt2C7sTtxJMjeMnd2mufpdcQ8tPtJ1RxodQoh4IEsqHzcJmGdB
	 k8cu56N9HI3vRKsApTTDHWt2idQn+5aQEVivkAvocCArM6/WTfRBHVSxuZayDcLkYNh+c
	 tPYU7FbQqlv7Xp2uJ048FVndavomARl9H47w7jUzj483XtY8HQ0Sg9lZtJkfdv4K9hGI1
	 5Kr0aDgqqpkYEwiRM1yAJX55otwO3b6alLi24SjmVnBogm/MFxa0awWvHZp0xqXVmtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261942;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=IFyE7BGHAdlMn9h6CxRhH3YbGdvavVRDiRTLifah60w=;
	b=BrFBc1eslcq6NYohVNK4knWurqDQLhO5b0ZSmy+u38UxrtuBbT9/oVkwDSb/EKM8b4g/
	 BjhoRjMl20hUCIPAwekbQ92bV5dtginAnYLpylKtO1jhrirz+HkB4NFKeia4CRzkiwBi/
	 x2mYl1pGXV1O9dnOah6jQ4IEItgNHzOMP0fEA8rwlMBsAFXSiYi8DBQCZ7QlufFcJrg06
	 UP+zMh5tPp2kbFFUN220+umCjcZTEVDbKBpCMH7STtgiwCl8VmRFwocf07D96zAW3pSnt
	 VRZK1sAp3Oya6YC/JKGa1awPI0A59OlL1SXxZ255pvjItDonh7NYcPpl5qNqpX0tlDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=blwevMuK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P1+vJ6Kk;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25641606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:25:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25641606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=blwevMuK;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P1+vJ6Kk
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDk7fo3114110
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:25:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IFyE7BGHAdlMn9h6CxRhH3YbGdvavVRDiRTLifah60w=; b=blwevMuKnjwDBBPj
	mLBWNgXgUsXuYbmbRGreh0crXYtZc+sRgib1EIDloPo+uC2k06Mrjy9bmz+ny91r
	zSrCoZhkje/qAvoplOssj2uf62xvN7/8zV1TQmX2M9bRKxF3fsT1jn3q8iNo/rN+
	a7Bs2ASpnuRSkMZsHYL/tRQFhXIEPPea8BolYk+UiDsTql4F6zjAe7avpIgnvnCy
	pMmZFv4RIPpXT5uQn6yNd9IN7P1QxMv/zJiJVx78m8PY63BmRQnV0qXmt2wOtqd2
	scoHFIneRxCRZ7wRZt2yleLzFz7n46ZyfRG8JQs8WIva68RMhmmkhenuQI+NoACm
	PF+Cbg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfgkmx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:25:41 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99f15942731so70052241.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:25:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797261940; x=1797866740; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IFyE7BGHAdlMn9h6CxRhH3YbGdvavVRDiRTLifah60w=;
        b=P1+vJ6KkfB9lcItRE/t7Xtas4hydTROEHjrIII+bblgQ7Km/sBfr5CLTcxj9m0k4jJ
         vSoDmgJ6JESTXXByYnihguZTv/ta1WvaK7ixVwtY3iQx1L0ljIfcQpQGqUznwC0KSCpX
         TRE6WO7xOnLm8gd+rIEVE1A3h4Tw+jtVkm9MJD9LuHXzKh6DBdhoqhlCjrR2yIhVGZ7K
         GcuAuJ+9HVhaMEVoe0xf7IV99wO9Cb6UQG68e2IbTFh8PZSXEG6iNf9Zc3r7I+ZfI5kT
         3cXKXgN0akAJZPcPipucNQsdWy+PBchEbwSSl0b7LscTKMyiEmVWGe+NWIcOhAXkVPDP
         RAIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261940; x=1797866740;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IFyE7BGHAdlMn9h6CxRhH3YbGdvavVRDiRTLifah60w=;
        b=o6JB2cgsRuJdGVeP1IuPBq0PvocZAQ43fIZifHx9r7NoMrsZWgjnUXFAv0APdXIMQG
         9CVVRMsPCD4RTvDv9oT/DECn4vUm4953HRp9xQ1iZggADnfikGjfeMnLHLi2ymDms9/k
         eZjaY6rL2ANsjhE8xztIoOvFNHKOdw22bcBpX8baydLGTrPNdTgauSHcGYCdF7KbLktx
         RikvmwhQxFr6Y1DmQlPNX1gjfitD7lJXxm+g2MGYQwylv7chWBx/pFMjt2XmDVN2Ke3g
         sH3P65cj7+C6m0PBTYl/ohDBuDHyqu1K9lj42rB5M6nouudKF6s6PrTkZ3hFZvwqNFHn
         KAvw==
X-Forwarded-Encrypted: i=1; AL+hErFXBs/NHLSZjLiRzS2zJzEwHFShCp7TRpk/pRxVF28TrefeysUVkE2s5cpdsa9cTxsASqgf6Vadfsjarac=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfSFyNt4CfXBy3JbkD2bJMaxMZz/1e40Qywsh8LzwqKbFa8uXy
	1BM/Q2iIEWL7WzSCeWX364FeOcqcQBhHDgoOjq0yqUOtUbWlI6PxDpwkwvOVmrEBhk6mqVsLHfN
	ZnNW0oxFKUJ4ZyxEC7D2N40STU6d3loiP1StF3PxuDUtujRw/3c1AD+Px5OTmekrULFKs1Ytg/v
	4=
X-Gm-Gg: AZFdTZeYdfpDV0cmC2BqeKMLcydBBf8459WjvpjEEhcCPpZhcH0Vp37RErP7SLuiKe6
	/TgZBc+q5p+839LkBRS6/SsyeTTXECi6+vDzToCAlhNpPbfChap7ynOiFuUNRAyJiIzPuamd8gg
	kdgT27o/Fwn3NRIt6FRh+gkRZANypUKjBAeOfe8s83YJ7r2EsUpeAaHGXTEG49mFu4gu9sLBsgW
	jdhnmVHLpXqyXGFsFGFgc0h7ulNtiRbYpLPBTKLBISUUkvdXHVHclYKgyAlfBMvN/IwZefHiJCp
	LF+rTczNlTq2nBbMKwM5IgSzwvxaWsJgulrbCopPL6QQg3AKNvCE7WVHhVEaDcCDZzOutM03p0X
	pnr2Qdnxmp7zjsvsOiM99JgLPHDlgm+9y29267ZzD3xT1eA5aIhfk/y5ghLZKj/9y1G7b3RM=
X-Received: by 2002:a67:f0cb:0:b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db874cceebmr3352041137.3.1797261940402;
        Mon, 14 Dec 2026 07:25:40 -0800 (PST)
X-Received: by 2002:a67:f0cb:0:b0:7db:13e5:bac5 with SMTP id ada2fe7eead31-7db874cceebmr3352015137.3.1797261939921;
        Mon, 14 Dec 2026 07:25:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c5c026d322sm1242231a12.15.2026.12.14.07.25.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:25:39 -0800 (PST)
Message-ID: <5df68925-04b6-4559-9026-d796b59fd45a@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:25:37 +0100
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
Subject: Re: [PATCH 1/4] arm64: dts: qcom: ipq9650: fix the TCSR mutex address
 range
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261120-ipq9650_various_devices-v1-0-14f53b84c42c@oss.qualcomm.com>
 <20261120-ipq9650_various_devices-v1-1-14f53b84c42c@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-ipq9650_various_devices-v1-1-14f53b84c42c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: GyqYdmIIBNqc-kN--GADsTMMUTcPJ-Ik
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfXzTWUL2XF1h+W
 8rdMGg2QMBe1UJ1t/5SZckLEmQBb1DNutacVMz7jDKtsmsT4j0gx693afgc+o/zsnYXcgsB4b8A
 dsPIRjQ9zcKtpmGjP3vL8CjHSn6yujSfwYZqdhG2WtINyzbUe9ZvrpYKhnAuILLMKZ5j4n0e9sC
 4JQzRVn+CKzoy1fqxYKdHH0kdTNOV+gyEgIXArXkEPdgfsjmQSD3vNRD573pcykVmvkttnRfEcR
 F2TxclnOv5LF+wSc5mcvZ4iKB46qrj2CNtYSNe9g7vnX4AUtLAC/klV+UvLox9MOWovNja+qZ9F
 clgKLpXEwrZe7AHG7wOrKdppadTaSptobdvKYkh7GcwVecTZm2FyUH/Wr8P2sVAJJVetddEmguY
 8YsOvdCNCuEy1lqbDeNnNtfRTUbAWIVL72l7h2WpHinX51eX7Qfd3YtyZQaG51PnUKcxc9DIG4H
 UYRtihRHcxLyRbeUMgg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MSBTYWx0ZWRfX+LhHZij6xY99
 xcDUR5mEslWluPLYQI89lWy74JziRQ2WmujXV4NG6Gvcu11rOcjbw16JclaNgveRRMrdqJlS4Kj
 GL0IqDNKo9fSdUuJ8MKlcbSxKZAcGZw=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b200a75 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=iO7Z9d539XdOpRfm4J0A:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: GyqYdmIIBNqc-kN--GADsTMMUTcPJ-Ik
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140061

On 11/20/26 9:59 AM, Kathiravan Thirumoorthy wrote:
> TCSR mutex region is 0x20000 but it is mistakenly mentioned as 0x57000.
> Fix the same.
> 
> Cc: stable@vger.kernel.org
> Fixes: 8cef25a0044d ("arm64: dts: qcom: add IPQ9650 SoC and rdp488 board support")
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
