Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321065;
	b=NX/se2GK2g44Yn85kllzKD1Yv75kW7+tt5W5g1o49ZOAFEw2qmz7zyCxf3AhtMSOqNhY
	 5doBvJnAru2RtlBwIWXaIMvp7xS4zDId/PG5WtQwjidIl7wKswdMu7tQK6DlRO7wAOWnf
	 LacAijJ/vhZLidaWXPOacBlimO4aakAX8okjsiP40hRUM05WDJg8Z1VQGnvzBEIwbBQDd
	 DYm1f770YLeqE+7ORxKmzpAfsZ+66vGSAPWSd2fFHTkFzq+bDPG5DH4f20+6PIh2zs3hx
	 er0cd9WQh+KN4HaKnH8f7uCT/o3cF3GppRTHlr+sXfF//V4uGhXCXLgaWeTRcmY0gCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321065;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gKeO6w+Jgn0w/kKIGPIsfRBg0bkm2nc+kLBIxz3EyyA=;
	b=fxvOyyxlKHnulTnHWP6VpLSwT+yBfcPe3CeG5ol/a7ZRqohUN/ty8QvvhAd8xVIeIjmd
	 DOtCltKPCv8oeHYrO7JRFuvNh4qkzlsj2NR7oWpJl4247QD0OEbGVTZRknkezJY5ZYzZa
	 ekeYnNK2EzTWQn0s1ILkhyK8ZLa1AqjkOJwHAAQF2WN4gdGxzYgJmKPskowD1XJOsnNZs
	 VZf4jzZPUAYPs+8v08cFi8VJl/UHG2urX9jZSetsxrPRe8bXbyAzDthSu0eSclaKdg6Ue
	 N6KNg+7YO+mtxIskMpR5a/O6YcApDn7qVTifsCrgNLQAz6l9Rnz8Y9qysc1wAlK+rSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIOQ05S+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="b/gCxwIf";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D23CF606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D23CF606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XIOQ05S+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b/gCxwIf
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF5Y35g4029583
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:51:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gKeO6w+Jgn0w/kKIGPIsfRBg0bkm2nc+kLBIxz3EyyA=; b=XIOQ05S+npAv2J2V
	5osUtuaWEo5RVu/PLNC/TQ/D7ZQF3rf9MPKumMadneiBNYpzR8ry/BPWuDRznc1U
	JgWhrvJenbIBskThhJoWwldr9qXHrt/Qmx8jZxL8OezK6Gwk1V9CWIcSdKQU08wH
	u+YTnA06IUZOXxmTNIJtsh93ZtqeDdWIotnVi64AFZlSo5hTWdjW5uBCQTveIp+l
	qMlUGJzm2YJ0vgSUMgMOcHPXHZRqGMcvNcm7w4oOk79wIneua7AkSJsh+YuQ27Q2
	24pk6W7vtnXiZ4fAEWYqGep1wuFYcme7SRB2raSMNqFrH9tEYLFnXCgjf57mnYp3
	beCqOQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh08fxn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:51:04 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b59530b9beso424778a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:51:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321064; x=1797925864; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gKeO6w+Jgn0w/kKIGPIsfRBg0bkm2nc+kLBIxz3EyyA=;
        b=b/gCxwIfaSy6ppU4o3FZe9k4UHhGUlVo0i941m02TvVoe7mRExknniQGwhPgYK4tt2
         AN7l8pitcTE9prAGY5jM8xJD13tKeX+HAVbbSPdH6fVZ/su9qd3XFi2grR3sZ5E11xOV
         Zf5XxAxmxL4XIP2WEyHOIKI6VpSV02wc6RqXyHB1dYyO+j7SPRgQBeRD8U63W89PjI2F
         Oa/K/vbFLXw5n+B/ULepYp/hEOmRpB5boMIJsbbwYjxKce8vUYxJpD03TefPH1+byiZl
         vbRy9plBUZOwrdSbwcYcgTNGrBmFpqBXkBhN/lecuopKzZ4YSv0QMzCAVwudZsTjL1ra
         4lTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321064; x=1797925864;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKeO6w+Jgn0w/kKIGPIsfRBg0bkm2nc+kLBIxz3EyyA=;
        b=uVtUcbc56X8u010WR+x7NF5ZuD/TVy1QhZD2YC6waHwUJ56r3a9dMIpVfJ0yFIzz33
         96axhHTsu+FYaEOA/VmmVi5TEM8ImmnHDtoOA5AnzG+f7xt2HQUaOXmnFSZmYL9NNMJO
         +ZCiovbzglNgti2dNbv5lIhFmPQpK8xkzHaOXqhSHc5dwEIWv/qsO6mqtf6j6r/GuDSz
         63TkgIES8glVw4Q9Wllm7RhyN3iU/99VHoq8xe9lMaxtXkBgU4Lzx6SnJxehhSZPLlm4
         XyQK85rUeDyz85nJd7C2O2MRLz1r2GO51mJfWGsw+hiPwl5PHksEmktZxaeGez97uRv6
         AKHA==
X-Forwarded-Encrypted: i=1; AL+hErHp6jvw/GGRIS9uVfNr8HEKyXgrc1iVSLRTdmsMQbwaQl/aanhIWqYXotgc8xLF6rJ5hNHwv9WX3Xp4eZM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNe8esI3uZ6z6ISd33kIiSNEFc/3SB3EBnY4VRsAhwVwtHPuGr
	uQ7YJ9B1m4Y3hzhZrZTShKcvqFlAXdmzuUnV9BI7U3zd2GUj4M36nA5IR/6furupd0A2wTq9w4A
	UA7wytCc/4q8SpOH62eUgUveTh+PEUzl9iB8/bg+BRN3E0Vr0XSwyqHQpdABUONVzI8k=
X-Gm-Gg: AZFdTZcuJvptsRHt4Z0eVJ56b0kIZ1yarXusucrn+Ak2qN29nISTk87IIPF9i7V+2hq
	AsQ/oM/Xzcv1Uh7lV3RvouzAi1w4Jy8ayrcdMLxg52WfaBAAZf8rDJKuwyx2NOdJjGS7EJI2VTp
	f/BqoWiQD08wr7IU0jm1Yv322TEpi5PcnV/KeGYPnIDUud2lvert3lsjCAa0UYrCe1ZIdBOPJuJ
	1yMm5ahbGsRr8JNpUFH8j83s19x1B7A1FOSBV7Ta4B+tGkAUXc4PnSlgEmeavf84w2oT93ATP1Z
	3XNd1OM6V+kdCNBdbd6D60D8Vq21OiFpUf7wk5VzdsKQcmwg6/MkDDVZ1a+64RYmqXWj/y9SWpr
	hedGaxPfvzYmdGLNIklzBAhGRrXAYT6VnAOM92eaO/2IKZC/riHrTYAN4ubzuWoH5hrUAbHbyde
	k8ktXSLXGhPivW
X-Received: by 2002:a17:90a:ec86:b0:3b8:9bcf:29d7 with SMTP id 98e67ed59e1d1-3b8e9fe99b6mr6663306a91.39.1797321063399;
        Mon, 14 Dec 2026 23:51:03 -0800 (PST)
X-Received: by 2002:a17:90a:ec86:b0:3b8:9bcf:29d7 with SMTP id 98e67ed59e1d1-3b8e9fe99b6mr6663276a91.39.1797321062724;
        Mon, 14 Dec 2026 23:51:02 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm13532789a91.3.2026.12.14.23.50.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:51:02 -0800 (PST)
Message-ID: <6f22ad37-03d4-4bcb-ac37-519868601ce4@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:20:59 +0530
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
Subject: Re: [PATCH 14/14] arm64: dts: qcom: monaco: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-15-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-15-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMSBTYWx0ZWRfX9VeJeEatEgRy
 kxkv9H8auaqx7s8zE7QptekaDhryxM1+e1yesd+E1kmG1Mr0bUW/HtzcLRcOQRxMkswnJkoEtcW
 SX4khr3ZxUPQ4GHnlomLAUoR+u/oUu4BgVhYNEogh/vwse5Gw5XvFgMfMM5O/FoJHzqk/LiG3Qc
 t2lze0ph5v3gEU1Cl5dL2I3ZAauenVPaNcbgWyd4AvJRJ2V7drQJzz1Bi9zypotfhZQtnfVp0+O
 903Ns5qbtFz92haE0L2n461hbt3sH8gRl8/tI7Fw9PQSSnUNi11UhhvKjJn5p6y9zPVidQCVvVj
 g2I9GYwajFEP0AigGda3gssXkERVjXy/IckBo6WfE5mqjlHzJ0D/Rj27jFyWEpZ43uljCzwlX/L
 k4xsmlsvo3axbfz5dxpN1iK9iTD3y3ys0XqFXsjnZNcLOcYWasw6sBcq5XJ0mThIGFJRwU62q9f
 FYol3P/5cYIP4m7BKbA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b20f168 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=UnmyoNk_uxlNfbwS11sA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMSBTYWx0ZWRfX2XVo9qJeFDsA
 BIWklHlp9sPz1Q08Yx4UZzcG6bgMwUt5xBYHkq8B7UqDSC4tC5Rr//D5IKkEQBmhz7P2ZOAQKuu
 aVcp0tZ5gxC/VBK94tQPQhEhkRgfY8M=
X-Proofpoint-ORIG-GUID: 8s4N_pJa-TUDqhhM2toX3rJnzHBjdrz_
X-Proofpoint-GUID: 8s4N_pJa-TUDqhhM2toX3rJnzHBjdrz_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150031

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the CDSP fastrpc node
> names context banks 0xb and 0xc compute-cb@11 and compute-cb@12, which
> doesn't match their reg values.
> 
> Use hex unit addresses for these nodes. The reg values are unchanged,
> so there is no functional change.
> 
> Fixes: af0d19ea5a31 ("arm64: dts: monaco: extend fastrpc compute cb")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
