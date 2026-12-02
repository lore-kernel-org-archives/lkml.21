Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222683;
	b=CDMCfd7IrGyGGK4y1HFPCZjlTXdKdS6A5xrmXD8g7WKnZ6uqGwFxfNA5Een3z8TQD6FH
	 aKFYTJONR2lE19RVhCmljdgsYpEzXXEPIt9JsryyTC2NyXj4EFdMgzaQSDoZvGsio8ias
	 VsIL6ebmiIMuRQ0vOLEgmZyJtliWIizM+nnOTKQlgjw1jV8nk9GX/7lHUyjZZyJ3GzWNn
	 mpo8jz3HwgNSVT7mBnzJoFtSga0y1ga44fqMHxQNXhwYZMpd1+pDZqWq/ZrQOD+43nNQB
	 BGHP1ElwO7gzeu/Hy1vL5juCMov2FeKEWj108GFXlc29AYygkfwOQEj63guD32VNLvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222683;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9l5UNLwIz2/J+bL1ADAXfTBB0y5NMLg/mGUGItAVtRo=;
	b=X9y1ttyku9SFu0Bz/KdAAmmsp80Ye9rRW9WqTYYf0/7fIlWOcRWxVQ6HPCUPELa2qqyh
	 WXwVt/Lp3Z0J0lHxLcrsEDr8WlA9uNOrSH+d4PJbtDPcAhV0WTaffS0Podmb4dYVKXw0v
	 aAuJWOVvy9ijY1KP/BTKK5VODZPdQ1/CErYyJ04E4gm44sK87oJmzgkfiKKyyAVHpsrDG
	 D6DQEvxloFjPRotyd+RQaDBwwgYsjKdnbpvGy5OhxSznt22E1ky8iMPI4rBT07/LWwXXJ
	 hpZPbZMW9yB8I7hm3ms17hP1V4SCOCR7XFPZkxNeLhz+2lCODN8oHRE04Ilq6cv2EBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fCLojHJ6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IvMSJ1VJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27E65606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:44:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27E65606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fCLojHJ6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IvMSJ1VJ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQD621304554
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 14:44:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9l5UNLwIz2/J+bL1ADAXfTBB0y5NMLg/mGUGItAVtRo=; b=fCLojHJ63GNyw3QZ
	Un7vrRRE93Qz3wRnLE8nl9aQJVES7U/yor+br2cTbM/UdOE5FQrwu+HhW11KKUca
	HnZO9N56+WfR9UI8Mps/a0wthfesChfPQPkHZ/8hAqxsbmZcg7YiSeXhX2KcU7uJ
	cItNXLcnc88KJfde1GguacX5ls82DT4OkDmR/96j9wdfq2NkBdFXZL3oPEsBdqSm
	mF9Mv/yQw1tQcbHoEp7UjiFLO/liRKZhtVK8K/ILb59mBqa6kXYvKl2aMxCND4aW
	xgHveNV7r3T5xuMiirRbxj6bxBfi/hpchnk8oEEr3VQg+/eXxDohwxUOORP0MQ7M
	M9wGPw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj430v39-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 14:44:42 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ee002e05f9so549690e0c.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:44:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796222681; x=1796827481; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9l5UNLwIz2/J+bL1ADAXfTBB0y5NMLg/mGUGItAVtRo=;
        b=IvMSJ1VJMtS8FB3zH2T0mcpSb+fIUXqZG3ur2JW5/rJKjG+Hy17Io6HAlki9+/fSnu
         +6WYXXOP5LUK1SsCGLmsDqQ7aG25w+t2TT+74iQvpiNDgOOYLObjYTgVwTHSiiIjQoes
         edE0MDTVWCkPyoyh55h59rwYt+EsGJuYALvl7SV5PEfp5ATZd37QaPNTY+REwXYNDE2E
         /QwyGMfEE+KqM/yraTJuV+GF2hMVO0rZ8KrOIQgOYY/hjeXHAVMU/TVqeuYig9wcAlSf
         n6OhjmkQIgvuCwaiCJT1D1uJXPuzvz7A20qObr3R+w38IJTDwc9UQKzkx/EqX9CLBMG+
         GEvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222681; x=1796827481;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9l5UNLwIz2/J+bL1ADAXfTBB0y5NMLg/mGUGItAVtRo=;
        b=weYLeO63BeeMRzMVPAHwaMhC9mpEUN2itQCdTYOiE61kUmhPc7howRVnZUrMMBksoY
         nPalKMv70WrxmYp9SW3VXjV+1yf4D/Jh+yV0425pV+mfaEfok3MbxTe0jvCT20hDNFdi
         PwJwPRVFfWf/bpHi4OjLoCOcZg1kVQ2FWyufzafyA02Ry6R5Aaff7EQNCTo1IR0w3JEw
         V60G8MPt3yWK5eRjX0KqTDnqjCydSdtJ0kW0lkfJEJbc2reO+RFIQM7rEifL6X+QTJQR
         V5kecdYSTrj6ndzspDmEmFNCrfX44s+HlhrIS60V4Xv6JN4AWh83z1LWhDrBYhFXhyKE
         sfcg==
X-Forwarded-Encrypted: i=1; AL+hErFjwqrN5Ebxl/UvSUL2wZsnUj6Byyp0dpNq350872sNKmhJlX5b7ALh/rott8dvYxzC6b1MfDDozjZ9zfE=@vger.kernel.org
X-Gm-Message-State: APuU4Z8pv9W6mzjmdhtMof2ZDHrVYZCCLpmQcu7WxT2J4iMaIez9V0gJ
	VCV2qZelPUspss0w78ohwbJYiYYF6gHq23Qq01Tm3koyogwjG3h6vYkoJwlSxrjIq5fOYIRZc5s
	ICAVJLnaUUPUvoMGKQwlO61bxwPzIi82c7FPSIzr40yFtSJwaQgo9O5crFUmYa52JDHk=
X-Gm-Gg: AZFdTZdxODHVghRyHa/K0FfQDe6izEwxFLgc/1HdZsw1wwfW3Aizt3pMnPkbooaIh1S
	QOcFl9gEqRnA4nHe8uRWKrM/aW3YZ0KWP0yILyfVfMPFLyTlRxTxTxhuIXh67von64Lgkraw2p8
	OSA0yMumHIBXlvgXqBbEbWtoX8Ewvyk3PetAdK1nMynH2X2LuyQfP/DMmPnagExTyMPA5MbL3bt
	b0QQy9LJPBqTSA4cKReI+uGw1HJygqSdsuM/5l6DK0swSBzZ6mwpfIuIEYARakOpHD81m95vbLz
	A3tLHrL9ZiAvOcV5kiDFPQ/pqR3IRFHY0IB8T95D7Wlcqz8OH/v2h0BWRtl3/WgaslRIwpMZ2CH
	FyoujUmLtcMxasndY4UrXxg438p4NIzHx5JpcU0Ug523keBUAORumA0eMpz14tIOB7ijsEA==
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr32888832e0c.3.1796222681285;
        Wed, 02 Dec 2026 06:44:41 -0800 (PST)
X-Received: by 2002:a05:6122:680f:20b0:5ec:b145:889a with SMTP id 71dfb90a1353d-5ee8aebba7amr32888799e0c.3.1796222680747;
        Wed, 02 Dec 2026 06:44:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51a161e387sm849412366b.47.2026.12.02.06.44.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 06:44:40 -0800 (PST)
Message-ID: <4789523e-5b65-49ea-80b6-e485fa10c685@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 15:44:38 +0100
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
Subject: Re: [PATCH 2/3] arm64: dts: qcom: Introduce Seca SoC
To: Yadu M G <yadu.mg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <cover.1795517711.git.yadu.mg@oss.qualcomm.com>
 <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <d92391a0b2ec19bd4d8ec0c4eb988cb0c8176b28.1795517711.git.yadu.mg@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX6vDz4CvewNL5
 aoYqPi3WktyxaTBXQ4u1EYrQ37YD3bzJIfZXPrPXGhDnHFjdaX7+RIzoYlCey+VL9FHnJ+xkYZY
 o/wKPjOv66QZRZxM+OFKJfK9hIRie/wF5puZRtylxvZYSen1/rZMMlU37oFKdJVOZ6tYY0k9jIi
 XnGSeRND6m1Y59iO8ILlQ2xOjUyOnPZ6Noq1nbT130UEfeM3tE1apjdAXdxPWsU3S5vidyQmqW2
 KWbXJpCqARs6SDR2EXxE4g8gc/NXRM47f3ayF/A+0SCD6p2D9xcHq9DagvGvnCuFZKa1m/7epD+
 HUR9M8Ucqgr7eU28ax6bmBQI5fmPAxvnVCVkFb244R72htzTFce+g9Wpypq7mMoOjw7uLnB7Z5a
 lQIlW5irN636m+/nAR+rBFEqP46uNSc5uG6i3AczPpG2tDvHtaBrB7a8BmfFTexP0wO+IXXumBV
 amBSP5QShlUwlJjBS/w==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b102eda cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=G7WNpuDq-IFSHzVXpnkA:9 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1OCBTYWx0ZWRfX0vNXRsRI5vZ3
 nOT84TIu8VqrtvRoMzAG3XdaANPG30wvkdxNOZINqW/uIbkYaQ+kE1BNQIpGxUP/L8KsoRYovoT
 CA5ZSup7mw35/faCzSg8Yyk3oeuR630=
X-Proofpoint-GUID: oQEpFuFlfYDGC62q-qm41aQ-ryt6Kmn6
X-Proofpoint-ORIG-GUID: oQEpFuFlfYDGC62q-qm41aQ-ryt6Kmn6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020058

On 11/24/26 11:55 AM, Yadu M G wrote:
> Add base device tree include (seca.dtsi) for the Qualcomm Seca
> automotive SoC describing the core hardware components:

[...]

> +			cluster_c4: cluster-c4 {

This is a CPU state, let's reuse nord's label here

Konrad
