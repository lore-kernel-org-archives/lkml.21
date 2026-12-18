Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601742;
	b=N6UYJV1oitNgqsvRp2fKmrnDx7ymzGWwPvaMBAyXYWjBI73snowvyEvFMKOi7tmKPKD/
	 JrLJc0TeUeWidOksgD7UHrKc3Hjw3AcnO91HOwZkPBfC8YUXJKr+Q8c/CoaubNqtiTr4Y
	 Z42fsCpEWn7NHYNXv9NRnrEw1t9icSQLshNCH8WlP7JzAL/Ma5ZhUvLpw5nnCAzkG69bz
	 V28AIKZdGNjcL6rlFn8uyCnzhus9nu4dLaU0XOnIuZxEtcl8MU/jxBKvqfuLVcDQ4oIV7
	 Xz83XoCisN3uD4z/FfOd8GYxFLZRhvl34XQSt9rGb9knQUdR2IeG1aLaQS1QAI5x/sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601742;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wqHt0I7MSB3WkojzjPMQB7RbxhSEqyfviVbKWHv33kM=;
	b=g2MZNGPU1ny/c9ufJ/OG/oMUT4NMdJcqqOhvm2jxenR4ENDgjFlByJuzsMHyACp9jxSF
	 nKuJq6yvbVybaK4jVmfnBTmwvAb4wlplSyq4V6QRAEWWMGZnyMqzMygve44ThfXhr+sfU
	 GG0EEnMOvrf1Px55LGqeJ7J4VhCYntIUOxDVzXT9U49PXhDP7h5LGRYmeUUzEmUllfE0j
	 W32zITMx7JxjQuUb64yckVa+UAxEQtvfSvCEP6sibQ1NaQY1szjYsUzrNVEhp4vJL2yMo
	 H1135lP1xlln3qf2+JTAUTnP46vyJx65nZw9f74mg4jcllqXKNz9CqIw8lwr2Zlsgxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eLZtHLaV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jHOYPOm0;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70B6D606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70B6D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eLZtHLaV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jHOYPOm0
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdl9471301
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:49:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wqHt0I7MSB3WkojzjPMQB7RbxhSEqyfviVbKWHv33kM=; b=eLZtHLaV4IEDdv44
	IWaeTf1Sik5ukKX4iRo318R9dElJVhHtGJJjMN1MiJfqpBmamG8c0fcyknFUZ+Nx
	2GOZsjZNnqQTx/lbAuOgTRxxOO1Bayr4Dxf1evd4QyTdTOaipJCZh0Wq/tKyh+3n
	H45yUZpiBIvp10U2OdForMgKN4K/YhNROKphlY60AWp3bmnvwRwPjo2VY9HR+bqc
	I/Hxqpr6POhpk8EtaCrHoGZLIRYEduVSx0gA2u0ZVosE0sbfyZmvAjRZIzVeWwi/
	Eu3/3KDp6WOSAJrB/S7mZ36rGikcrJ3L97VwSHfUrPBp8D7e+dBu5kjwXXxXjvGs
	yluFcw==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpa7yb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:49:01 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9833e1390beso41332241.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:49:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797601740; x=1798206540; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wqHt0I7MSB3WkojzjPMQB7RbxhSEqyfviVbKWHv33kM=;
        b=jHOYPOm0+rfKtYH2Y7QhMo20h63+N7wXGjE/DcvvPDPfQ9kBUZG4D3hszt5WZBIvb4
         NAt42VWTHjv7LEBQZrZxNjUqE4PbhwcuBgTLOP69e6NmMkrJhij1+s1TRXoaUjyGgVa1
         Ib+W/hBpIto3eKv3wNM9+ERVqyl/SHGhrdLOjgmn/oWM81CHvugf/mtB1OiY0OwY+8WG
         24wwtrMqVX3eLgdWS3NOJYMNrRC8EAevoJDZZaKr+NgYcnsU9qXLKBlQRYL6gx2wlwFT
         aNjgnS/9+zFmQ/Of+h0xtvKsKzhb8jwrcS1iUWeN0K7OeByREBX6BP2RskkJfb1+2s/H
         /onQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601740; x=1798206540;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wqHt0I7MSB3WkojzjPMQB7RbxhSEqyfviVbKWHv33kM=;
        b=Ha3R3T4xcbOcNJixZPjQuo4OtrMF1Be8FxTxT9rxzY3IQgcw1j29mW10HoOcyaYxBa
         dJjaGcta65JaB9NPuY9omk/Fgs3XmZ03MuhpwtPwlIWKSuxgFDCi5oeSlO1MbSERc20H
         h5Z9lvf6+OJQJyRldp8fBap7zxRY6657NdvV1+3FiavMrXjmdawpnKX0ul9a3xaApEpy
         STKRPGw2+pmhTa97b2s1g61YOPEyhB42A2mb9PGFPQ8ONH2eYtIxOlN/0E+5SWzNFpDb
         Ee9ucHvUHhf2aIakMWp59swYllFIHUulDugPiLOQ9hW1PRql/BkBXjxgv57pQnK+BGi8
         shuQ==
X-Forwarded-Encrypted: i=1; AL+hErGpwMQCRWeiUQoElpF4cgbPVOlIqC/U9tIaOSJNtx2kplwcsDmWFxC4Kr2YqJxULxfPSnenKytWf0/mSA8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuvnzEhCpvTUN39qvxN9WanpHrVPZyrfBLPMky+6W2da+Yzo2u
	kceefUVhD3gpkCAWr3ChSQCRs/DNCCFxvnuxtd01Ua7TPJcPJo1MNbpj1jKLx/F5vFXduS/eAep
	m0R4jY3tRhZlqVSbYmZ4axVy4pCPb20HmjMxDDBGYpmsP+jwtLIr+/RNHPzlNwpPR2mA=
X-Gm-Gg: AZFdTZfVR/M8W3Kg/CQyPE7hQFFFyLgyNFSBMoY6M4N1akMDyHcpqrE6AY7VT9EOJVY
	yjkUMTE3lj4xRaAIRWaPh4LZi8zREkCbQQpDSgfgR6oJUvtuqOlzt9iyckXDWXDRB005NROn++d
	b6rHx699Jp5kAPV+scBzA0/VJdhvxt/wgrhi1oKXngVroz9OqFlXSudHBktINHz9QE8yH1vJSR1
	b0n6ticpsIM4F1R8mB7IZE/mbe6gaHTaXD1aedix9rdXCFPPjdSjbW/2/FRkYQ16/rIpTxOW1Ox
	1NGx928wP9vjencdXaE2WdG6dMjl0ywTDYK1vp861Re9gh6SRV2hD4+byMPVCZP7XzZCBluTQS6
	2BQUuSeU6TT7YIPCoarT0iOnJ/sGYjT2LJ5tS+OenlI2y7xJ94Zqnf9tiKENfvXddU5k6qY0+sA
	EgxNDYCA==
X-Received: by 2002:a05:6123:420f:10b0:5f1:b04d:dfbc with SMTP id 71dfb90a1353d-5f1bfaa977emr2794581e0c.1.1797601740448;
        Fri, 18 Dec 2026 05:49:00 -0800 (PST)
X-Received: by 2002:a05:6123:420f:10b0:5f1:b04d:dfbc with SMTP id 71dfb90a1353d-5f1bfaa977emr2794567e0c.1.1797601740001;
        Fri, 18 Dec 2026 05:49:00 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe36sm264460466b.25.2026.12.18.05.48.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:48:59 -0800 (PST)
Message-ID: <6d04d81d-55ea-4493-92fc-c100218d8cbf@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:48:57 +0100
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
Subject: Re: [PATCH v2 2/2] arm64: dts: qcom: sc7180: Add GPI DMA
To: Erikas Bitovtas <erikas99876@gmail.com>, Vinod Koul <vkoul@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dmaengine@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Erikas Bitovtas <xerikasxx@gmail.com>,
        Vitalii Skorkin <nikroks@mainlining.org>
References: <20261218-sc7180-gpi-dma-v2-0-60700ae295c5@gmail.com>
 <20261218-sc7180-gpi-dma-v2-2-60700ae295c5@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sc7180-gpi-dma-v2-2-60700ae295c5@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfX2F4txeMmypf5
 VXKk8p8cYVMwcOzute4RqTwN4lv9AtBQLWN3Wn7qDB+Wk6ZejtX0pQZUmHWoPQlyUMkkvhqMBQR
 RhgjETSsLKLR9mdXvZ7R9eS8PRr2MLE=
X-Proofpoint-GUID: Bbh3IxLzMrTC2zUiaHJqwdirEzWBBpfB
X-Proofpoint-ORIG-GUID: Bbh3IxLzMrTC2zUiaHJqwdirEzWBBpfB
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b2539cd cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=OuZLqq7tAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=gFhkZguAiDnkHdPgFZwA:9
 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1NCBTYWx0ZWRfX/rnRkDfaPXxk
 czFpM1cJnU4+XDk8lyIg+PHDkfsevuAmbl43whkAHkY3tfLC96p2t0OsVDGGMDG7CPHRIXxcncI
 rwqFaSN4+DfuuTvnFPPiSSekn98bMFbVKKrHkNYUaiY9tU0ZBQOD4rftnzT+Q2gE9s83EKxi4TX
 D/qyUcBMQApsOPfSwEBVoFXcxzPJi8slfFJRQUNGk1zx8bi7NIHvFCjuH3Xsv0sygI0CON/7KKb
 4c0eAKEyfN/O171pYSpOKNGRxlZE+zqvDUxdvnvkqja67ntWmdp4OMbnUCrv4m72HIX0Yomb4Zq
 SzkX8rH1oHFp0tD0URxeGJAv1sNd2GNay3cax4L5cpfJx7KQe6k1h5jDHsac38qrX2gwlOc9xQX
 AbV9MZ+MlIwNXEDJV1b2Wn4MRspeN31lF12Nlol+h3d2oX++bbDA4FhX0XiZDHfTZAwOYWD/gOE
 ehs6qR4wNN0sItV59+A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180054

On 12/18/26 2:40 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroks@mainlining.org>
> 
> Add support for GPI DMA on SC7180. This SoC uses the same GPI DMA as
> SM6350.
> 
> Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
> Signed-off-by: Erikas Bitovtas <xerikasxx@gmail.com>
> ---

[...]

> +		gpi_dma0: dma-controller@800000  {

My clanker only found this now - there's a double-space


otherwise

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
