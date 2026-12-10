Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915489;
	b=raWTdOxmtRYVbapt2gbLK0r5lq0s+AeGq/g33e626zvx/gYd3MzwQyGdu65TSWWdq+TS
	 Rw/rO8zEP64iytz44gkFlYICx/FH54Zs8vMpX+3Tazw09qkEfgsMfTCBoPNbj800y/3zd
	 GFk20c+IdC8zpYJxBgd94DZp1jAJbEDyDivg2PM41/+swZbDywrFwAR2vSXKlCQ14BkAX
	 tob+xGVqFkk579T/taPnfKiOVHd6uHt0Dmr0A+3kP1jflvor15+gsHVjW227zYvWo00vC
	 lLqxd5rRxbCHmaBJSvCyXLEnxT3tUswmv1RSgViGhp8t2awM4RtjyOkH/GdlMKpLLHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915489;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XYCjjpnzWjUBcr07DqqhqHsYMkH4xdj0Gt5yu14l9ac=;
	b=a5zXtIlfre25XEZRFhgVVpFu4ECmjeUq8imHS+9UrWuUXzMPtsRjW0qO0DxbfSHCzayC
	 DXPWMBq76G9L7lXk1ire5w8esGVve+Dgtm2mIR0RNXfp6AZiFe8EMSue4v1pYHD3IYQlv
	 4E2g7NCLlhelBqUktf3FvKZ8N6chF6vRIyrEY3czVMFHqM9tMQpwPu/s1Ulg7iqL/b9vV
	 L9C/Nm49JZDfNx0CiWr9061xY3vw3r2Vl3+yikWH6ahFOJyJWapLSRots85JYp2KZd22k
	 t41YYUp1PHUBug4dXGm62vrdpeFODgcKX2tTe4l1DCCUEjPMP4eCx3sPEEysvz9UVDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=chiN1i46;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A9qz5eh2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87057606A331
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:11:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87057606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=chiN1i46;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A9qz5eh2
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAYOBQ2397323
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:11:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XYCjjpnzWjUBcr07DqqhqHsYMkH4xdj0Gt5yu14l9ac=; b=chiN1i46ppdQmjDB
	JGEuA6JGMHbAb+nunbFmu0XO/m2FbWNvis6txwbRvh4Aqe0/qWijEIniK6aOJPr/
	ATfFCpxJWi2xnQ+w8SPKsW38OnjSilXAu+yQNO1EGLJ4TaAa1bO7nR6oveUnE3fb
	PGci2NWFPdhSJ+fc3zc62hV9tWo1zI6nrgnhNUQe72H70/8pvvaEK1qVM07Rl2IC
	Xq7cJH/bHJHq6gMCe5UKbGKcUv4VJssXmmqWyAWbV2Jm5Kjfb+zyaZzSa40vUE2f
	k8iBK51QCzK9FCAmKeLx0rSwuhxT8+3bdct04b1r1ndN+KOivM+sc9cSDb1hnNcR
	KwBjQw==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2naajr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:11:28 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-573397e421bso468264b6e.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:11:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796915487; x=1797520287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XYCjjpnzWjUBcr07DqqhqHsYMkH4xdj0Gt5yu14l9ac=;
        b=A9qz5eh2dl0bBdGkhuUdhBXlVme8TGZc9JoT81ZvS0GqT3Hw/SspqkEN0LKvVFcOvZ
         Q7sQeFRaZG+ZTjJmKiqJVDh8m370+xmNP5IcQFhoi5e0qINqZk721s0VEWkWBthVHJiL
         0HtwXgf6ouH57WdAXkHDopz4UxMQQ4RmS9noT2boUZ1FpHZIG2r9tsXWSYs4Z8cQm2LP
         3a7gLntTXOC4ZSR53/NOn3SwV4bwxQ3oWk/vIO9MMDR3RGdcuY4/xqEOxi2A1gMHhV9W
         XL7/5COehxyCic7ORfSTTtHo1xDj+gMJ34bvUca7fQ5Bu6RmJXyjKvrQWa1QbyHiziCO
         nhRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796915487; x=1797520287;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XYCjjpnzWjUBcr07DqqhqHsYMkH4xdj0Gt5yu14l9ac=;
        b=1fNREvDBZUAxbdJEXHjrHCbwfpWnhyZ9g4zJvhX7T78cgdBgHawCJq03+0YhBgTyhu
         zJ4WzhLOVDMgBJSqe3eyixQ9npJ4zFsjIiOQUT2y0ao6qLoy6yboRbHZtcruB/FWQ8Cv
         WhBdpT0U8ratjiLSQd0TM86Whw8KzGXLZj4xh4RViFcZMV3Dbe9snf0kIYAColTpmFmJ
         o0aGM4/l7pMHF3OJd/gD4XOSsq5lX3haqIC0BU2zPn2FzWegCo5Y69MhSzbtev7ZfChl
         VFZp1QTz8E7ZSQcfyADEg1rmJM3vlVnrz0bk9D0DMszsQkl5PxuANz0Ctn/zSF5sA/Rs
         DDcg==
X-Forwarded-Encrypted: i=1; AL+hErFkXw/lcTcC6jJupIRlgT5WD2fdSaW1tIXBEzQ6HzUc/TEi0lX1qQvEVHtFYPd64e5BRdp09lsDRmREkN4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wkTSdnfWmk45l/FzSTMmwWloQarw8bABgoH6t2JYART+1yL59
	hANA7mwdNUdzqEHJOi4noZeUoInc4zFmNx/pPVwqceXifUo36JDJ5UrvDvUb7e9a2VRXWs0EwtX
	ZX2IkOkIXd6QgAi9arngIrDmgNTg4hToDk0QSOqGSscOtGeEUGJN4DUH/z/LjlMYBSuc=
X-Gm-Gg: AZFdTZduhwDvtT0BPYilS1EjltDrnGNcFtjyxKfbFFMYYMyYVRXyfGP/s8chUxzYxO2
	DYQFOASMXH/4dxh1kYdHvn/uvT3O1wp+aSik6bVbe/56jbuRnPIpI0bZPiD50plVlEDQBFx+cyH
	BXmdTs2jqijHYdCMMdhK07yZNmTeo715kiMc7ApzHCAgzCHLzu91ULAB/EUXfTLaUjzkWAAjfpG
	4w8hPiQZWM1cbmCGzlSwxMUuwmKBquJ93n0kLSjorAl/jwBuT5weUQnyiUSzu2KT/P7jqX2IG+c
	V2Xp7AEs0gdTYlxSJGp/BcQrZe77AQtUTrWaQRvPHew6Txa1BeAK4L559yee4ltWD3A56V8i9x/
	WZPIqRq1SCX5e1+SnqWJ3waKboMydNd/ta4IoyYGrfa0FeHmAEZcbaB81Va9D11tpz0Y2T7w=
X-Received: by 2002:a05:6808:2217:b0:4b5:7880:14ef with SMTP id 5614622812f47-57f9e52a1e9mr6549480b6e.6.1796915487465;
        Thu, 10 Dec 2026 07:11:27 -0800 (PST)
X-Received: by 2002:a05:6808:2217:b0:4b5:7880:14ef with SMTP id 5614622812f47-57f9e52a1e9mr6549423b6e.6.1796915486990;
        Thu, 10 Dec 2026 07:11:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be6a66ebc0sm1871718a12.37.2026.12.10.07.11.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 07:11:26 -0800 (PST)
Message-ID: <706085f9-ca8d-4466-945a-9d51aa7d9b19@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 16:11:23 +0100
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
Subject: Re: [PATCH 2/2] arm64: defconfig: enable the MAX34417 Power
 Accumulator driver
To: Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261210-topic-sm8650-deckard-iio-max34417-v1-0-602e53b62f57@linaro.org>
 <20261210-topic-sm8650-deckard-iio-max34417-v1-2-602e53b62f57@linaro.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-topic-sm8650-deckard-iio-max34417-v1-2-602e53b62f57@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX8E7zUW+jUry0
 oWJz1PZF0HvKJNm6wpb0pOWrYqCErQjkE+CD0ZuTXEwGJ7YgmBKzCa+k9bg4I2n2Tan7tcmb6qA
 J8dosK6tnDpJGC/y3LEMhPeoFCmpilPXWStCTjhftSKgDyB111G5ldrUS4V8/uY9r/oUz+dap8y
 Xt3EeUyCqUdGsYLUtdV43CKySiAlwryUgNiO4Oqy0ozrxLtsXjChfjUM3+Y/B2FCenTLuN1mmGP
 j/Uvldw5Kfa5JKFqzgtPZm8/Tvd3CKZTGEwfo68fAOp7CcYOozWaSANRBmh8dLbDPqb/XCuUyrw
 TmDszhg90nl/WebkMN7q0pQItT9jZ7a8MMFmQNyOBiiaVcdBtzC+FQhCFZ6A7jtLUdrKfhFuPUx
 5HuMMUfr/2k7tjx62o+mjAxcsUIATAH6zJRbG0e8/rB/IQ1V0K7aY44abc/5SMT2qSaSgisPdm0
 U9emJin8fuhm76UR3NQ==
X-Proofpoint-ORIG-GUID: Kz2r0v5zTElvg8f55gf5Oo4ZdbJtYwVO
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MCBTYWx0ZWRfX/peogqIYXb0e
 SGWkL/UwnPWW5mugopGb4tHy33qibOuyq8XtQr5J1DBlsmpnAmd17aLUAL933dk56J84Z75TS2J
 IwZFfaphkYy9JJclYEQVYFMBWrRj/6g=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1ac120 cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=Ro11qPXT_ILWySxYfy8A:9 a=QEXdDO2ut3YA:10
 a=TPnrazJqx2CeVZ-ItzZ-:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-GUID: Kz2r0v5zTElvg8f55gf5Oo4ZdbJtYwVO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100060

On 12/10/26 3:56 PM, Neil Armstrong wrote:
> Enable the MAX34417 Power Accumulator as module being used on
> the Valve Deckard headset to monitor the system power rails.
> 
> Signed-off-by: Neil Armstrong <neil.armstrong@linaro.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
