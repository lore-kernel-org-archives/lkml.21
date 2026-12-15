Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797322793;
	b=25tT3RShO4JIWpK+q8KN2xWGlc7B/WoaK4GTNAKYqoN7D5/bmNyPWp0zXOgIo7OQCscX
	 IAo5VppY65VkG/nzFwwJXue+tzkQYPcGxrWXz8K/ScB/Vxlum3E3EersW7Jb3j1fMgZ2w
	 uM7lfOoSwnVF4MgXpUgKXExU2cQXfpILO7rHESIVfZ+s0rVKIUFI4EBd06Ajc48/CEu2s
	 jUWSEvS43rrWle9zbM/zvTHl67pKi9qugNbnO8XJP3/BNgYoBLsfsl7mAyNDFuKnj+lt8
	 XUsX976MXow/SU4H8Z85L4Gxq810ePXPSn7uVxGwOW/ClKm0Yhwp9Ml46d6e4J9Na0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797322793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Px/9VJBS6mDsxb7te/EQd1nla8K6vUrzqGAwvXC0Grs=;
	b=UHATkWggmPpmD6kQsNv5BV+tt5uoSWgczGnk8cWLrLLNDSAdGHJQKYXf3SHV5azSGndd
	 DpiNThvj9kUaYbryY1RIBZ0Y8I+/a/Ze7yfyS6167M1B0gbU3Q4K5IoM/86Ik9Fz9NSy/
	 GvBjkiLn0udi0M2cU2xHSz5BxvIFqzqlxn01SrCqoSNFUBygdSt9Y0jbemQvqoabdE17Y
	 wzxLZnZIsodlRt613WhR89ZBpSzKTbGhdPEJh488FiDPtFLI8USEge2AmJuv6AimKcmXm
	 WkZwFeKHRs7Eoqr5BgiaY/vcIc8nEBJSPxWDm8fNaM8AdBB1DPKwKJeuwpuJJP20NNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Iop4zsPS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTf2wo1F;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0637606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:19:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0637606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Iop4zsPS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KTf2wo1F
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nGoR1748712
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:19:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Px/9VJBS6mDsxb7te/EQd1nla8K6vUrzqGAwvXC0Grs=; b=Iop4zsPSQ0RxUg/u
	zz2awY9+SlyJqH5RPDF66+t/8KVRCCnXr22tqLZTuDl+7wEOPfDiSzVjX0q/pzOF
	+4n2mpfClkx7bHR6QZCZ6JSaoLuz0+EQpyKEYGgvv01hQaaSmZ2iwUmGKG+dYTCF
	LeWlp7i1O5gXFlnxLoy+XD0Q8zgbRT9mWPpSn8q/w64RUhrveXVZKbPeeK4O2eFp
	dO5RNd87xHf6Zi7rwpEnsFcSHKzlaCRFtmi/8m9qF9G2LFqe3UIcRI+0ahpFbgXL
	+55dHumq2afY9oWYOqoJTsLAJMJkhb+CYuNpIx9+XNnmUu7xjv1mlrb6FIp3HTCX
	n5kAyw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0be8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 08:19:50 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94ca150e6f0so15545585a.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 00:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797322790; x=1797927590; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Px/9VJBS6mDsxb7te/EQd1nla8K6vUrzqGAwvXC0Grs=;
        b=KTf2wo1FO/LFjnOCttCwd9TdGd1sxpbJHxykugMYXYerqeNANY7B+Ei+EGTW3lsI0f
         tLiLFZC/7sQJcXRkXo5PxCQlb/DQmBmyYqRSWI/nXGxJeCh5DCqY1wSZHveKf7omTt+T
         0HVbMl8v4QelGVb+8zxcH3vD9a/G/vROpUmmLjxQzoh29YufcOJIughdQD0HJssDHykk
         lLIfdTGyrgNy4CrddUplZivWhpDgkL2G4ovxSZ5Fcchnl9CxnTnpuuXAiCVMhigX/+WG
         Y2Lnd+miehntwqLrXdAAVoNIqjZlRsOCgolVR0dpgckR/rnBhHiBsqp5DmSLD/MMEV07
         MH3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797322790; x=1797927590;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Px/9VJBS6mDsxb7te/EQd1nla8K6vUrzqGAwvXC0Grs=;
        b=sdeYB0Sz3YSDRiR3cWyqnzmYvp9OBnh7njUWTHXrwlBO0cwQjxA7XDf6rzza/e+fz7
         jwF+LpF8o9SjtaZ01HkBloiv6zfCU/0rr0gcTfSqz8EMiqdsvwyZP37nXgzINdE1HSjO
         XYUmkHnP2wvpDwvS6hnoWI8K7MbO6/K85mbxC2ybfVTLOG/shsoIPuUzQpPMlRAELJ50
         Ecjs1EnTCgV8dWMcCy2AnFlglERHxHZlQ+EP+eBnk75Ew6eoqgWjFb1prpp0pxOQZEzG
         LXAnT3/rwxcxpPmB8Jb94jrpzOx7x1VHOBWwZ6AYGd+SjsvdxMAh4kx9v0qlyu6GJr0w
         0f+Q==
X-Forwarded-Encrypted: i=1; AL+hErH4ePsTwzPA0jNYYzUXkKGrDyOrTdcr8LCLxbRtPJ8zcFTpNO3fzGHNVB/F5cQAHsJD1xSsYwH2hESB0MU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MMlY0hkhEE1zVLh5xDf5iOki1JSx5hQgsUzsNGg2hDnOyLX4l
	oAsjoZwjB/K4Ci74v04FmzxxOAvnC0qf5mLzYbb3N9iqyT/a3763n87Hrwl7sAq5tHSKPpRwhZV
	VC7wvJoXCYYQMws69+ss8abxczsk78hZO/v8MyAGWI+GmtIJCU3uTZnWUQW5mX3eexfc=
X-Gm-Gg: AZFdTZd6nwNRxd7MKR5wVauDSeAexYqCAc4gAvBYWGkjSxwRVl6zFkBW+lVf1YSAJT8
	4fxpRL3FDWfzOItb90lwoWZbRaNUwUw7u/x2CSjEwry7/ESdD8XScuoy6Wf/QWUDgEHLneORBR5
	ahNrqtogBhmTyU2uKePBS/+XeMvSf7CckdhhW0jLdJ91PHI9xcEOE75LimZuaQ+QaJGBtIY5WsO
	J8XVLS9O1vL0TCNu80acJHBdbQCU76sdeXvKzrhjCJgvc2Ic4zrxLvrFowxl2cZBMv2/h9hXY3W
	Dbaq7ibTAhR0ruOh3OfMbnGYU3sDZi4zVx2qhZW2xNKW0RMsucLXpnON3CFOeyGHdimJ/kUZrxK
	1yrq+lqHWyW/qUPC6L/VHN0E7aWvVZERaxl/N0J1ttXVDMFbtio10gISfQakVipyoMEkQy+s=
X-Received: by 2002:a05:620a:5395:10b0:94b:7909:b201 with SMTP id af79cd13be357-94caea5efcfmr214538385a.4.1797322789994;
        Tue, 15 Dec 2026 00:19:49 -0800 (PST)
X-Received: by 2002:a05:620a:5395:10b0:94b:7909:b201 with SMTP id af79cd13be357-94caea5efcfmr214535185a.4.1797322789379;
        Tue, 15 Dec 2026 00:19:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625f9fsm466333a12.5.2026.12.15.00.19.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:19:48 -0800 (PST)
Message-ID: <c11f48e9-9efc-4641-8735-3ece2cae2ee7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:19:46 +0100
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
Subject: Re: [PATCH v2 2/2] interconnect: qcom: Add Camano interconnect
 provider driver
To: Aditya Choudhury <mail@inferno0230.in>, Georgi Djakov
 <djakov@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214-camano-icc-v2-0-50874871a9c4@inferno0230.in>
 <20261214-camano-icc-v2-2-50874871a9c4@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-camano-icc-v2-2-50874871a9c4@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfX9ctHxkOzMV0T
 dTCVl79DHI7f2+mODJF6mC+xN2LEVNfLQ27D5E82d3VkjT2q8EcZ0XQxP6CJwnkZBYCrAVgrNq5
 Y8dV75ZUg8ET83sL/P7rQfk55PdGRRs=
X-Proofpoint-GUID: 6MIGjygqu0fxb2L0oGt_Wfs3qzmlWPv9
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b20f826 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=fHhi9T83INmymEYXuBwA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMiBTYWx0ZWRfXyGfzMqm314Nu
 rQwY7V1LxAJJVNpMdav4MUxzAbMmkTxZK+ODNJ1X2WaMs0c4Btb8Gv7ZI1ekZh1GGsQh9q+cIly
 ju9Lh8UkoR9DuiYhEHvopIihhmhc94lcYa6jhskDrxtFcRLUqAyseBpG7C4RlxJ8hHerblA2QFq
 UAJlPsjN+AXh4w4knIxcz0ndGYrZXABjhi0KzESm4riV1el2rwVWTor4zUIsmM8rhZtbqSVupbQ
 acju3DUjanKoi2V9He+QQk0iWNjY7IoYFjIPXt6/2StebsMyj6RyDuJrZ2W0LNfmq9yq39omBxs
 l/HIw53gqnD69yzo0oByTV5LUQUBSZ29BaYQgYNzptfcw/fySJ4XB9VmGA4Oem7PRfDQLdvKJGL
 pr/vDj0pfq/ToyFNVOyuBIiLWsvy8fstbUQAR5re0XW8JqDlOPS95Tcc1ATtmt++dhQXJh3twZd
 XEaV7pOO8GDUuQkq6Kg==
X-Proofpoint-ORIG-GUID: 6MIGjygqu0fxb2L0oGt_Wfs3qzmlWPv9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150032

On 12/14/26 6:36 PM, Aditya Choudhury wrote:
> Add driver for the Qualcomm interconnect buses found in Camano based
> platforms. The topology consists of several NoCs that are controlled by
> a remote processor that collects the aggregated bandwidth for each
> master-slave pairs.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
