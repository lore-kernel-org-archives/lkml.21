Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026841;
	b=GP2azwK4HE6MuftSHRA5IY/Irv3bcJ+A3UTQpffu1/TpK++RoonPVo3ZpBfA3yxZdU8w
	 vCJVkJ2pixErYBxsfrwt2n/RUl67D1H0zSM8RIUaVv3248TfjqfcNL6c2xoY+x1LO1Vxi
	 NWQin66vjlT3s608PxoDnZgjL/jYwzWiiOBGbhWlLL8JHh2aSdeYvDPQ0GDWGaHKMIhFt
	 63l2SY+dSNjlk31mOSY4aWjTgTTLqJeB4t1r1Gjw3jlHzu0DEboOwTjO31zDzMGNCuR6O
	 ub2gNOXi8CKacWv6XW5i7qyHuWsf93zdXmY9pLH/Y+vtUiGQH0DiRJdCMrdoxR/p0Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026841;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=baYymUqPLEJ1KpSJALPdlX6MD22FVysxZyzxOiRquc4=;
	b=qklxPgqmvXV9jvJOXojshgD1l+ONJkMmTlmrQb0TtTTK9stNtjJlvtQKt+4cEDlpYkMu
	 XbQwWTh01mHozrhnmclq/iaTL7KSwXub1GmBt9bmlXwfODck2bOBaZ7K7gGe1LDqZo/ws
	 nf1g9tG1lCBr85je38P6GSzoW1wBr3luK3/D7dfcaW0T15H/L+vex3zRT5UwPeiEFq2xW
	 GZVuk4jZPp3N7g/mXvMatBdchT1A7DIxgRvR0kZB8FqBB4Si8T69EbtOtofAaabry3GRK
	 sMztn7r3PPUlABbql1uA6qL5pOJNFYIsGGhBeZNRrHu9yIcavXSS/ooLFD/fE2Ubdhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IlHtOWQO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gJ6Zc9e5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D53E5606A325
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:20:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D53E5606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IlHtOWQO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gJ6Zc9e5
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GIr23991725
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:20:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	baYymUqPLEJ1KpSJALPdlX6MD22FVysxZyzxOiRquc4=; b=IlHtOWQOMxKnF2dS
	GMZSlxiY+VVyCmL09X36Fu9GZz+kNxymIGgb0ljz1rvATYxpeoJ9wBI0a4dKFtcn
	2kwkXVnGUT5sCPrPi/K9AweHXQl6GjoDOrXm2anNnHZJjDHYtdjI190Rw+pMEHx7
	WcyUIl5sdFI3PKX3aMI9pbP6f78/n0QRq+HeElxAyUsQrpJfHXhJCnpBJL9Q9blC
	2g5riQkRwVAa8RachExKZZMB3dtNQ46y38NW4YJJonhlk33um4pSyOG/eT/YPlxJ
	YCiLVjDseGLElrwsqPRu8q/D+sRTEK/X5aPJFFER6bSG4kpHC/FtZlFm2G1ZKdjP
	pnVQDQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1s2vw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:20:39 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-91f2e2c3482so10947826d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026839; x=1796631639; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=baYymUqPLEJ1KpSJALPdlX6MD22FVysxZyzxOiRquc4=;
        b=gJ6Zc9e58PCMy8Jpr8M1AZZrRWrj5xnLDDeZHoREH8m/oJIXwUh8GhMQvW3GvoBDAV
         UkHuQ1BQlbmJe9XF7p3VO72XERzBK5+Z5QYhp0FjMZp0gcy9DtzwG5A4xnN/aRJh0xcR
         ZpLwibdEMqwYkH9d4LlfO6SMSRSBKmT+jb9TedN/huk0HdPwcSwvWtZThmBjAVCsLScx
         0gt2s/OeAnATSzxxecCkTgdCpWTQtyhR8zLRH1TpDWrIk3DDmQPWTQdqzSiPetdeZrTc
         0HmVw7W0Z6pTOms+K57S97SA+eseG1JqosSie3OJuahj80Ee/7J7G2WiUPAOf8v63puy
         3plQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026839; x=1796631639;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=baYymUqPLEJ1KpSJALPdlX6MD22FVysxZyzxOiRquc4=;
        b=hyNWPNNJyuYnf3goTx7CIAQoIlltr1i4s0VSgBqypbJ+eo7Q/4oeNqYyNyLPlU2gNQ
         iQVLH8EarkdZ3yMsmNcRJ37ZY8RwM3vJkHHqEPzda0OIhvAZZO5YoCjOKjdqJrLhGEBH
         JIIdeSNhcVEtr6/yLqs93kEh4pU5Dcz3wYmBSLCqnLHkwP0TTDTEsQso5k9aKHbhOr2H
         Blf90B/bju9ivVSQKAnCHu+A4wer48fJ/zTXLc3xhiPBk/5vsfafHH1FZheqM1WfSy1A
         0SfURbGtd1WGWpGatrmDzkoZFeGXY/KezWhRi2Dc3HsZ0FmMGlyBLvk91T5wivdPlD8x
         Pvlg==
X-Forwarded-Encrypted: i=1; AL+hErHLHfOWxry5Fut4F7totNj2q0ATPo3GkDAzg9F2EvOyQMxHhc506ZG7XlWTngZRx7r6VcXVe38qc6xvc9c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9E1XTqu8p6J+tataASeF3rSHJK2v2DSviPV8L7QltCDfKIdGc7
	cZJjsOgtYffdiIl3AvhG5c3K9jJhN0T8CqUV8X449uyk5n/VWYtuCXrmWMn6CsgNu+up/Ou8caS
	4jOipsSgPvlRdE2vwfBJUrCj5FpzL2osC1M2ni6vFuQATZgEIhEggOZogjw0OOBR+9Q0=
X-Gm-Gg: AZFdTZdCDDOW5eTlVXIcA9pU4gDNAR+JctPuuXRDRKjFVj3d3cPrkL9P30hj4oyAMCM
	/WtL8DvIIs+BmZuWDNX5FQZIw56rguEMk9Y3VrM9a5+5Grvs5j+NRgGF6Y9HSzyby/MBrwqgmzx
	8eW8o1KJ6RwDHp7I3IiW86owjru0ugkLSOGnUC498VA/FQW26p7o3e7b7fmYjgXwP+2XdoOA5/o
	0CCBFeTpWVx5VbtX+RiG8KUEkmesOGVlAXPQloNCTAjsYBQXBza3ly5y2QLfyCncaPSdIx2hzrr
	zsxH3VCaMduPSQorDSjZkg7ZnoyMU9TbryZb8SYYHj+uullAe+sCnPotSKwbbVJ9pZLsW5RoyE3
	REWBMUvvCNJsknF/OkleEZdWKaELxSbaxs/+B5xCrrNc1s5BbkX7lqTVEZY7YBfthR5zlG1s=
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr410122756d6.1.1796026839009;
        Mon, 30 Nov 2026 00:20:39 -0800 (PST)
X-Received: by 2002:a05:6214:246e:b0:921:7c5a:5791 with SMTP id 6a1803df08f44-9217c5a5808mr410122266d6.1.1796026838507;
        Mon, 30 Nov 2026 00:20:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm153870266b.26.2026.11.30.00.20.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:20:37 -0800 (PST)
Message-ID: <3d866e70-4ecd-4a7b-aec0-396a5b1010fc@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:20:35 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to
 mdss_mdp
To: Vladimir Bely <vlwwwwww@gmail.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261128235912.978710-1-vlwwwwww@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261128235912.978710-1-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d31d7 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=nPvSPaAHHFCVXu4F5jgA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-ORIG-GUID: i0N5QbHio9vyumv8tg14q31qIaAyKDe8
X-Proofpoint-GUID: i0N5QbHio9vyumv8tg14q31qIaAyKDe8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfXxMmlMXQ+lr+D
 R1F8sCifUyLgSTUpSN9Z5y28FMqIEjLWkGs4Lvzz8H0fmObFonq+WpMI4iMWQIBskX3QLCHiLfB
 ucgx9vM2U0Q+tZsQAHcTPIUaSu1dHd8vf7pygEgvlueR4VP7EyHVV9Y/5TyF+h4EJ1fSuXZ8T4r
 /OcyVllzlb7O3/rHwhvPTrA03SvsiXnArBzLliT7u0YuznCtuej9TEMGT/2jh8jm3+Gb+7ef6VB
 R+ZnKvuHJp1SuHmbMleMy6A6bIJNJZQTj0IPJBejbeejQeX84+v8hroLoJXJL8eWRQx0kdKQIkx
 QDrBKNLY8R9PRVFkbok1KUcE86O6s0k1tC233Zo3+fRtwNDy7GzsQ9IcHg2EKD0YyL6RYDCtVOd
 71agW/Ze2d/Zw9SYUdolyTadsjSBhqAYrfMkb9i6TnkmKAGAV/UI4o03sYNZdoHwGiqk/w1NrhR
 pxMqOjms88bftnk9RxA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX/MWVlSTvK8Yq
 idsKZMUan/7YG7K49o80xBvwK4OnxDzTSM+msHjPBp6yy1hV7HLmrq7hCoR51ZVXWYzPvWBLn1x
 x4XBurxf9HVn8upVgd6ZVbPKb9dPMTc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300032

On 11/29/26 12:59 AM, Vladimir Bely wrote:
> MSM8916 already defines the bimc/snoc interconnect providers and the
> qnoc-msm8916 driver is enabled by default on arm64, but the mdss_mdp node
> is missing the mdp0-mem interconnect path.
> 
> Without it, mdp5 logs "No interconnect support may cause display
> underflows!" on boot and does not vote for memory bus bandwidth, leading
> to display interface underruns (MDP5_IRQ_INTF1_UNDER_RUN), vblank
> timeouts, and subsequent IOMMU context faults under memory/I/O load.
> 
> Wire up the mdp0-mem interconnect path from SNOC MASTER_MDP_PORT0 to BIMC
> SLAVE_EBI_CH0 as documented in the qcom,mdp5 binding. Tested on Samsung
> Galaxy A3 (SM-A300F).
> 
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
