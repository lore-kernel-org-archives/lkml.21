Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640260;
	b=eeey9Qepx2uBL9Ph6Q97fTJPVB38bcHaWMKzRqVsHyZ69k79E/9gVkr8zIKtGJANROsA
	 BqvSr/GdA4PgI/+0OkIa5muHI6P26CqxgYLXIyhcPjFcCXFgDxebL7s0N4IjZhmcTwx92
	 BHvVa7hAxW7OA7/L4UTOhTLmzDL8qtZMUFuE9Kh/ilZtlbbqWQH+Th87pqHCO6Eukpu5R
	 tDm5FNJTrMhly3rJA2ur3BDTvyC76Kl+JCETBkXOYHYRtZv4zYr9MPsvBQ2RqcZQI0Ok7
	 vH1P+SFTsG+75P3XpmTRdjU7igDuWPmcILHkIUrcyYxVRJnC+X7T1tO6eIeBwQKRa6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PDRZab5zPP/aw/zjNFaLCQzgLdqaLYmDHBggtpFk6RQ=;
	b=1w+Ab4E4Nt7PDxM1z2JFNLxBY7paK78oI0g6nIhLC65az8FzFWz8HIwYbIsMsRPad/Gz
	 nkMqkUmAZGWtJG307hGFBcsOP1X3x8+6b90KG7q5trxVtDmsaEe1tm5tkkwxtVXAiHtjZ
	 IMRy5OL+ELYwIcHlHnWzVstusuLLDU0rPIInh1XRewMbjdPBFUobZFM6ZUeKA/zLwAQ7+
	 rSJtxpE+XU9ld3aoADQAZyRmmU6mdcjgwk2sOjwTYgUu/zZBfZ0JXJSTHyZTzPlFpc6Yi
	 ATXPRhAEWT3q+7F7VBr72LijCRIbleWvew7aqgHEareoFoLKpIHKL/F+Fh/n9AGj3qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aC0bJL9d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vf3nRH8c;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C27606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:44:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02C27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=aC0bJL9d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Vf3nRH8c
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQ0MK2875731
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 10:44:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PDRZab5zPP/aw/zjNFaLCQzgLdqaLYmDHBggtpFk6RQ=; b=aC0bJL9d+EvL5mj9
	3wALnAWcKEPASMiRamSvpeagEgs9jsao2GWe53vPJKdwODxsxbo8WM6nv3X4AZ70
	WxaaM/18JXrfQQFcA1cGcYM+A0PlEAHP3KZ6Dg8tABDkIdol9vMGvcllYRBweUjP
	SHEMr5zdNJ9Pay5XfS1siP1ddtloyJ9dA2KVnRcmeIrYJjXmaZdiFvKKYmo3O8j+
	qkZXk/F1hclaEjecDLrfFDLqyyCVLcQYk/GdRvmb59b2neaEZoTk88VzB3UPZu/8
	/nZEZ3KIy8uh2O1EDAKwp8KTtSH/O2ImlCSwaaUgrH18+eGaHunefyICbqTT3TjI
	rOgYGA==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtau87a8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:44:19 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-921e105aaedso7726006d6.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:44:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640258; x=1797245058; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PDRZab5zPP/aw/zjNFaLCQzgLdqaLYmDHBggtpFk6RQ=;
        b=Vf3nRH8cKMEhnfIb1wJX9xfiF3im9fHF8utTA65dRLqDm3IbruxQeAMQZvcnoo/RMs
         qfYF6wvCcqiioJzBcqUdU2WksFB9KmwJXZA1ZQ+O9seCmP5yrOK0MI9JHIjm86EPdwSS
         RvXqgoe3fQkXWNIvDTvtGcsNvDjnwgCbhVoikklEqpG1nFLdMuxyDWXpa29wGQS1iVEL
         /0flPbWKNr6hvMzwhjDv3EM+LH44y81oREAGeGdzQzGhO8Ip3eGZ8Gq6EEambbazIIy+
         AwOjz6yntR0Pe59daZ1okZzRXuZ+v3osSAoXjMdU+bUZzQFOwOlCmfi/vdcGkLNwgOEP
         9KlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640258; x=1797245058;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PDRZab5zPP/aw/zjNFaLCQzgLdqaLYmDHBggtpFk6RQ=;
        b=bFZmsHU03IenvTcBT8sLkGyaCB6UYB9cf4h9MGTpEOnBDykGTZKS5O6yxnSACA/mp+
         h9hCxzTazKr+lnAkgHuxFpXDR3uMwJKSZyZSRtgl7y1Dffemz3tjdwGyisFSxwSr8d/n
         cGcPOwK29GiamOqhWG6iPTN3bRcCu3dN/3LHsfDlJ5E/j+Iq8wg8yb1sdrd2e9vIBeuV
         hyT1bK3tOjhs+xm91OfX96k45yVTQZ2KVotDjYvVvKqvrr5vyBPSry/E3viQBZnv2m9x
         XOLWeEBTAyyshePeIgbeSdF998URkmeeyK+VGcA7lxf3ByBFHfwY7lCyxfN/SSZzi6mO
         v1Sw==
X-Forwarded-Encrypted: i=1; AL+hErEFc7bT1YiJsjUvMjZm/Va155W3L8SQMwkf9ryP/F8cExME3ZDqUYGrQjCqvdsPb/d27HYVV/rm4fACbS8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrO20yjU1xZ/DhJoQWymW0otK9tnxp64tJvLu5E+0+VMJ72zgc
	aYcpaWKZQLbyc+hCcNb9KSOBVMj1ukCWstmXZt3lsz076RuhIjZV2uXvzfLpIOmvNTvhs3Cl+J2
	C8jUqapv88sVLnZD8aSOifzzwzeVoA8Q0tU8pEA8Y5oD3o/YV5Ud0lAJ7iTIt5xkCYjA=
X-Gm-Gg: AZFdTZcfENx/qIMRAOBkLKqPIN2nQAsL0+fLKUQdxCh5nQLaXqgULyfC9eAP+Al7hp+
	fB7X4Q4Xzp6D+lVpX2l1CMv26Xaa3SBuG+F6ijacs6WA+Jb5cocUMiegEKCi8+eGzN55tun6x29
	gWamO3G37kovYCM/Dfw5hznPQRWrzctTqoTw10ntXUjDSGpslC7xx+0GHl77tlWy7FXoi7kR2UO
	CXKE/WuNPYuFiNyf1OrDlILQJOfiyuDwgGTCMsORjTnwv6MAspDecgvwrZh/1UDM5sOFhUkLXmd
	qMbXkPu+aH9AGi1rt+B3uQd64rIJmhmkxvPShFYlnhQ9+TIIQu8UTBVQ0N4VLj0hK9b3eUo5kzD
	FaCa3HxdnAHVTvFljRge4jxMEMeQn6cXeKObvhaHy1CVOAdC0O1hW8HnR71gRio6QLMg6Yg==
X-Received: by 2002:a05:6214:5847:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-921f3fe2586mr98473746d6.5.1796640258360;
        Mon, 07 Dec 2026 02:44:18 -0800 (PST)
X-Received: by 2002:a05:6214:5847:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-921f3fe2586mr98473436d6.5.1796640257909;
        Mon, 07 Dec 2026 02:44:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b7624sm413146466b.5.2026.12.07.02.44.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:44:17 -0800 (PST)
Message-ID: <ce35a5c0-e12d-4cbb-8c71-168b0e525477@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:44:13 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: nord: Add ADSP1/2 SMMU mappings
 to EL2 overlay
To: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
References: <20261203-nord_soccp_el2_dt_change-v2-0-93a7dfcae3e0@oss.qualcomm.com>
 <20261203-nord_soccp_el2_dt_change-v2-2-93a7dfcae3e0@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-nord_soccp_el2_dt_change-v2-2-93a7dfcae3e0@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX3m4XUApvix5G
 hCPTaveJA4O29Lyb+r1I2xNTBGpxXNpW8jGfXSW09lfUYpvL0uwioEphKp8fh5BNIhzah0Yn3x2
 SAkfnvJcvZPYw6KMUhsZsVjy/qNmwSU=
X-Proofpoint-ORIG-GUID: n_hj6Ad9aPGOZr5IzSpQk-a38v6R8Go6
X-Proofpoint-GUID: n_hj6Ad9aPGOZr5IzSpQk-a38v6R8Go6
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b168e03 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=3sJBi7i2N7GZoAgoC_EA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX3UqsEF34iGMp
 KNeJU0WIk5xaueMlqyl+e3Dcfw9mGUDZoADtG5Fd97WsIUcC2XMf9Aldru0oSSuW2DXCs072fjH
 bdACh+G4z5hFYHcKeZXCVZd7r8/HE4Y3Uc4GNst+i1HsEalzFEDufsiQimvmy3awM5Uy4dLwgvQ
 C8B+1mCwc5brW2Ssej73zG66wSa80ihtpm3rLCdW0aRYSzz+QHhApFpDelETws4cMpDQD99WFQb
 6PuyHMsNvd7hG2NO6B3OGhqu0M7daPo7dXKZLojyFvb0dQmkKosOBQP2phJ2A5+aH7buhnqL8Og
 R1F4kBmUhJ90I9CmfkeNPadTfo6/G+hlLHEeALzr5R0HxESCxNAKTnvoYju01FkTBRXski6OiDc
 +vsfuHOa1j0c6ab5Qk7oupZLHfNGLeRMVT+rAnTQziGjDWlcXbcVnRC4j/ThN/JCoJftwuB9Vhb
 YQGZNPU4Z2jNu9Ou6wA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070032

On 12/3/26 3:53 PM, Anurag Pateriya wrote:
> ADSP1 and ADSP2 remoteproc nodes are now enabled on Nord boards. When
> Linux boots at EL2 without the hypervisor, it owns the SMMU and has to
> describe the firmware streams of these remote processors as well, just
> like the ADSP, CDSPs and SoCCP already covered by the overlay.
> 
> Add the iommus for ADSP1 (SID 0x0a08) and ADSP2 (SID 0x0a30) on
> apps_smmu_0.
> 
> Signed-off-by: Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>
> ---

Why is patch 2 a fix to patch 1???

Konrad
