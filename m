Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136189;
	b=jPESdV50I4HHZaaTCE6F+Pkzh/x3YpC0dvHTz75OeEwA6mOZ0gNHCbqM6TqmHu/02N3M
	 3Mj4xmgM2/nqSSoMg+coh4UeWf9mLqc2MG1Xkd9pBA8cI9KortBMUmIomZGGZ59iC4p5P
	 kLOGXO7k+StmU4qA33MZ1qreVhWOSstXq6jI52nb9fN90w2+DAB/+r3T3TbdEdBjtSN7H
	 USu6ZmmCZ0qDgWuV0dn02dlKOdEO/Gu5KeaQdOwnWB/G2p41MufqXVhV89h+tzqpfPbqj
	 e9EmWqFF8JVsqQHyHy0cA2TuNX7qboj7vpWRBXXp6zusuG0dLNzhAMI2q7doRHYYP0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136189;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Qzu0Dh0IQthe84pbZEWZg+T7/jPiE+4acQdAVnnBBFg=;
	b=uGSG0JEe4/TZ5cjchDOUlCybwIiG0Zb32rUcG2e5M+3QrX+/d4a7dNNMv36qPpgHCuYD
	 XD3+xHF3JYx9G6fcSbKdXRxdU3lBVwtHDVgXfFtj5Sdl9g6qJc18ZPfS1JsrDACmEAh0X
	 gAkM6yhuJonFyeULbUxah3BhD1uGpJ5ga2M7BlblTsg2xYzRHtCGIE5uKdBtfRphWQZvt
	 xhLZ97ORpP3JrkWq7LTNNvqwakMsx1pQpABeSHNjeq1usnS9EVZkP2GWIYs+lc1urJ2zY
	 I3pSyWxWEiuID56083i8cCP0Na4vL75NF0WXee7mzlL02UY2sEGwr7zP2Uq5f6nbZcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="gsJJrDT/";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GT+LBFyc;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D176C606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 14:43:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D176C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gsJJrDT/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GT+LBFyc
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D1MIX2654707
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 14:43:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Qzu0Dh0IQthe84pbZEWZg+T7/jPiE+4acQdAVnnBBFg=; b=gsJJrDT/B+FQh1Uv
	XkvYJdl90Ya2ZsIBZ5QFbgtU+OGOB/RicJk7aO8rN8ovoyhyt7outD6LaXvdQqqo
	lrV4gsGFzKYoZQfjFGk9SHXd3DdterLV92aArLKcj2km4BBzQ3r948NgrqhXIuKV
	8h12KVXAaXAhLIUZwyXUBT/dpmcKCbWbcxQ9mrdAlVSnFv2dG5LptdCu2+tEEvfU
	ZIyjUkPplFYOrIBwzP/ixvBQckZKI4Nn8xrRsP3YyicpSJjkKLAtwUuX9Lle7YXg
	zSMojXdFmf+mwtIze8fYWe3CN90g6tsaVXC/c1fNPQjYY4LDPvRK4wUgzcN2HKjt
	ZhE21Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb62trr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 14:43:08 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9460411fce4so71258885a.2
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 06:43:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796136187; x=1796740987; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Qzu0Dh0IQthe84pbZEWZg+T7/jPiE+4acQdAVnnBBFg=;
        b=GT+LBFycuQcWbIqJpHt8jTwVemkP9JCGCLDmTA7MmGVlINVq4eQPYS5mLzC/V2Iexl
         yHg2k9Xm8xNv82IEmXK/dABIsGVQ/s+b2jaupx5WsKweeEw03sUR7GajsgQ0xP9JNT1O
         0fSxZ+3KxnwlhuBgNQNG/R9srHZVWwmxbVVavDZz40xjMAJRuTFjKFboY1loaBF2UDrU
         IS3UXDD8AFeqSRZMcWU9T+7LBvZG++4bOzCdg171ud+Du6rmo3hN13nENltXhJyoHefK
         idE67ghfRGH73GV49YNTR0+elK9WT9eXkKWs+g52UGgAPP/qls/eSWXqP2lyFXwtk1TP
         xBKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796136187; x=1796740987;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Qzu0Dh0IQthe84pbZEWZg+T7/jPiE+4acQdAVnnBBFg=;
        b=eUctS/OWjR/7b1t+xdfinHPxhgGQ5jQUmyqH0m0SxeLOIzz1aeyNAa7Ehi9/SCAE7m
         qawyT6nlfPFPSXq5YMIZerqaAgsuy2i9vRpycFmUg7X8DBiPYeNdN0yafxOuzV8tQlFk
         Aq+bpptYZvmXaSUIaOaW9hRiRk94LyASEcSY2qK+c5jOScnEAwd87azwhnA1NRCfP9c+
         k9kBKFV6RI8zUxOsKU1Kfk+e5RHSBFwPt3ubb5Rqotsb6gplQceD6rjPL8/kpM2DA715
         DkxVbY8mIcz1FOy/51LARr/vYj5lLOSRK7r3hm6h/Gai97nvJd21EhpEnBwcdL4Eiq2c
         7/2Q==
X-Forwarded-Encrypted: i=1; AL+hErHM31+rZGaUFSLb5OdUDmVB+CEUsQ2hc5EuTJkhzFq3MkcVxSm9UpiMgvtN27nMzN5m3ibI0cCP1Wxuj90=@vger.kernel.org
X-Gm-Message-State: APuU4Z+G8yj5T9/XEWWLjpndlUmy+j6UDQhR2CGhcChg3LROR96iV+qS
	UbzlY2N9Cg0hNP+dzg4e8G/QdaW/vE5zCmIPnNA9bBKsPXA7d3qoyoVGxpWp9bs+3JV9i6GsY8u
	tRLxvlGOvEvJ9jthNmo9Y4qv0iCDklOjmHP/ROuj8QazicMjXZEk5KgBZrhp3Zqe4T+w=
X-Gm-Gg: AZFdTZe/KshvBL5PvklndKlMDSVjfdeL1xvhOqEXtKLmiSS9QLv6shqy4bAyBrDZgQD
	F++k4PV95sj4Y7RE3zvY6DGHZqpRxjWBlmtbpr2MPI6uUU6dnokvcQVaHpU7xRVPQCB6NA41vkX
	GMdONNQFivrtzm+vHft71nQF7JbPg6Xi19SsFa9YilNbSe1xGyJSVn8ejdYMxS22W4fSfiDAGAZ
	M7LvJZjt6mIEW9wbJn0m3INDSujaADPJcQgcmm6bU7/sPCMOGqyihMjgojf0U16fUsMhEuqZy8c
	QX8+KINu+YqE+s0b/ldgnpTA5kO25z6lwFzpKf3IAeVTu0rGcJupKxGfmMxbIQvvmZICOJH7IT2
	rG2dejcF4F0jXfkUzkotm5HyNucZZkIt/ciyYHnKwxXqX17a+qG/vp0tuII8stCRz1f4Z5w==
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr6979844185a.4.1796136186987;
        Tue, 01 Dec 2026 06:43:06 -0800 (PST)
X-Received: by 2002:a05:620a:a786:20b0:949:6e6a:e85c with SMTP id af79cd13be357-949ba997457mr6979838585a.4.1796136186417;
        Tue, 01 Dec 2026 06:43:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae68a9asm1274291366b.30.2026.12.01.06.43.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:43:05 -0800 (PST)
Message-ID: <3b66cfdb-708d-454e-984a-e8d4b48edf83@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:43:03 +0100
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
Subject: Re: [PATCH 2/4] arm64: dts: qcom: x1-hp-omnibook-x14: Add the
 DisplayPort audio links
To: birk.skyum@pm.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261201-qcom-x1-laptop-audio-v1-0-d0b2b8b3a38d@pm.me>
 <20261201-qcom-x1-laptop-audio-v1-2-d0b2b8b3a38d@pm.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-qcom-x1-laptop-audio-v1-2-d0b2b8b3a38d@pm.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX0iVrFso+W0Pp
 XMtdnL9W77c6riP5cEt2KVlunJrvX5qy7mmi5AZM6F96p2uvs5gUiTlQJRt180U2T6+rwV/72/R
 mOif8Dvm0ZKIM6x+M+NOiUjTBmAffmQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfXzpU7NmJ46l2n
 FMTg/mlbrHyn6Ug28HdqdRafEMOXf0O6DhRvAIinqOoAutHToYJYDoh/Q6vfmwkPDEM4bG64R1x
 /X/I51qi1w1qBtJ8giWKFunRKF/vfdHUrBRrUsOqQW6/oTp0gQtBFJyqhxU8ozlZbfpnN9sXO2Z
 8Cz/pCRMMXjUCLu3OvAzQqRQg9ksHBghsJtevtbVv9gCmCx4Ti2eeBK9l5XU24Uw8y4ZMrcjGVG
 C4kxZ8Cq9XXxROONuo29/5ZoCqkr+G//B+AJfAl/U3ycU/EYaBHUYcNq1jtLOuta5wvWruAHX0V
 3UTmk6sKH/tNMmM4o1ouMcyOpOXqno5mAhKlXj5bR1nD7sCgRtx93JcJe3kTiQvAlePIOvyUdsX
 mg9lbrb9tiWtkDUklUl8F0Euv4mMySKdixzsNXXOI1CjgYZveTwsjSU+yNUOzdGgfZdJtF7KZv3
 MDBAjA0x/ts2rDN949A==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0edcfc cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=mghyjnV4glCbU3Pce7oA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: hHrVTstjEX_Su1bfuSmFIDSzHWrlvIjQ
X-Proofpoint-GUID: hHrVTstjEX_Su1bfuSmFIDSzHWrlvIjQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010058

On 12/1/26 12:36 PM, Birk Skyum via B4 Relay wrote:
> From: Birk Skyum <birk.skyum@pm.me>
> 
> The OmniBook X 14 enables the DisplayPort controllers behind its two
> USB-C ports, but its sound card has no link to them, so a monitor gets
> no sound. Add a playback link from each controller to the audio DSP,
> as the ThinkPad T14s's tree does. The laptop's topology in
> linux-firmware, X1E80100-HP-OMNIBOOK-X14-tplg.bin, is built from the
> T14s's and has the DisplayPort graphs.
> 
> Signed-off-by: Birk Skyum <birk.skyum@pm.me>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
