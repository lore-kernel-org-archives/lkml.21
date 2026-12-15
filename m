Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335849;
	b=dxQs0kyEpXmYIpdD+RxK4ugahBehdsv5+la61ZP7MCYzPvrYKS1a6q474hv0KGf6loTj
	 cooFc6pCpiTvEg7UlLyi5IyL9Yjl4NntSsTVQdSf7LTosSyuO1Kyi84EOu1APy4v2HKEv
	 vJBE/3btoaqtfrjL4MH28pkc2WW5mNzkBNa94Q723ORrsNdRsmlCehiG2K82kSn5NDZna
	 X6c91qa6Wiz9iU+DSYJJGakhrFC7POwvWZGyORWVGalT10xpmoksq4KH9nAx97ZSVM29j
	 ileiznbWD94NZlAgrGYdqerH1sESNbzFi2ZT/yjIioznRPgcv3NwxN9JsoFt5sknPNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335849;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y301VoYuRe9ucNwRpUEJmTNZlDpWg7idZO9dVvd8h60=;
	b=lf3bhUG8nCZyWIKwGT/Q7PZW8f9DIrxmel0EatkkhrGtBtPLgbZg8RjGnaXFVQR305kf
	 LOnG4gHcx5ImtS4P2RBuxiy2eSU5dBv89J5qNpeiE0i7U8rguucN4+oDYwDvnVVbtUuKB
	 Lyi75BR+uTa4FTuWkhkM/XKW2uq+3nhUJ/8X6W2JxtTFJMER8bZEcNXwE6F8WYLQebNc1
	 /XgxtvQ8+u5JDiRmfth3q1H1nXK/5PRXLj3/QBzN1b/d/O3Y5WMzAESfT1DinN96/LR9q
	 RD3KUQrZAz76uEM8P/IgjOVD5tfsYOrV7+pIvgBqJOwYsWJdZc56kRhNKa9QAtOG4iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dmiz9C8l;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A2C2tcS8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DA5B606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:57:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DA5B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dmiz9C8l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A2C2tcS8
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cujN3917717
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:57:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y301VoYuRe9ucNwRpUEJmTNZlDpWg7idZO9dVvd8h60=; b=Dmiz9C8lYXZkzZ+c
	+vM26fZ7cpIfxbnL+ZiLPj8dGbB7Y+z2NmJTQvwIH1Ns8a8iJumOqawHSLBR4L74
	WUTGCm19s+2ZSXK8rBUxUHE18/CzTEdtuYwKWWj3zneKwnKWtvsbFtdOruJ3IEbX
	XtRR1WARskH6FyW3kJ4Da/8voIRAe0xN/n5vJEn7v//KixqnRjNcXo8zkuAtvdQL
	C4FAXSEuFJccJugsjf1ldaU6Mu7i6Xk1+nXc99G3C2w/RQFtQltjIMfAVeuJa1GX
	b05/I8b6/lXAC16PrtcaPBDloEmhIxzTLj4ZhFgRWHGpXS2PmQl2EFCMDPvhBc6Z
	9HZKnw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgs6qk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 11:57:27 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-530cd3dff25so769231cf.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 03:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335847; x=1797940647; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y301VoYuRe9ucNwRpUEJmTNZlDpWg7idZO9dVvd8h60=;
        b=A2C2tcS8wRNnF4k9Xw2PNULwRDhXsRsLZYOAj1jwsUwsa5+iluGEJTduOfNPzGwv2u
         zoKqJDNjpjJwG43sABFKsFEc/X4Rc0dDreflsrUtsMYSvNDBDgaMIgiEeoFobivF5nZY
         w9NDLUIKHx/fXtq+N0E/HkKaGif82pEKSatVAvMPTF+PhTWnZd8r6V0F9ncNY51hggrm
         FcYFLBveuOe8ge335GY18iB2lKfIPJV2ICxflZYTMSS8+siQSdimMJSzC6lLsO+Hu6VP
         d8QyxgmufDLuAVeQVVvxvDV/ztOWJ+GuGGGOStbqobbLwHn/CYBurG+s/D3SY3N3yzCB
         RFcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335847; x=1797940647;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y301VoYuRe9ucNwRpUEJmTNZlDpWg7idZO9dVvd8h60=;
        b=mDgK8819q5oXB2TH9kkgJ7WucikL5MzsHgGdzhX+45rXWh4NFn8a1BJPEhqFeWBl69
         kN3zFLNJ8XN6ar/4glWZAiGp3xt6aSlFs2qNy6pLgaL/yzGrWZC2Ofr1zDFuEqifZ02e
         STIqDOHoLm3co7sOoAntE1ynTw8tIwC8LS/NbvDrqaSmVtWZ/xXBB6hkOeEEWIs8h7le
         2hOXDKIGcZeJ2ehtWa/LfYLvxAacv2xO26KBOdytBaV0bofbidce2pYecK/zgAR6VNFU
         qKXW9GHlXBOZKrf70ljDhzQaKggdP5QgIYsUF8RZHtUwDI1Ovh2wC3PBSqX1/QFTuT4I
         Uieg==
X-Forwarded-Encrypted: i=1; AL+hErEh0RHZrTrHe9YeCQ4G3MLGdQ564WusoqfHRjK/n/oIS+8NBJZXAXAfLsuaLxZGX4ggpMFPC9NlyASNptA=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaI87Unx6R3lDinHwAqpKGrZw6jNBuAN2E6aZZPz0enOA/9WxF
	v0zo+MRgcvuNiwCLo9iloDPMbsMcvGpE585DoU968M+aotIJQZkxAKhcX/gLeLjGp+ihjLzecc+
	tFni/RTapz3cxGglB07U6ZMsXKVC9dlGwJl5de1ilrrxjM7iGl5GfFWYcQEYpkzB1jHo=
X-Gm-Gg: AZFdTZcpblO8EDs4NBFfmpLvggh9v6KUDHZgnT8VQjvOP74v4dImijxd6zKfYPWqioy
	Ilu70pLnd4rSsSHo4sATzA+MBPKgXpZb0/ORmJ2BH1MusOOVdiVFTaaVgMfNzeGULNjfMCzUX2u
	bZ3hFRzBqyuSbDt1sbh7rUecEaBssK/MqbmcHpcmIZZVo325RpuL2+MzyWLVyJnQwYIUVQ5XWel
	LJS8+WuUtPq9LfsHZzBiuKm7nT5GTv1clE7qU/KnplTdyVdFgT1hnf0CNbx7vYBYBxpylz+fBui
	P+g5QAs9xwyDMBMHjPj/6eIvWsRbHdDFWbUEv8eRTlRQ6QIf8XhdPgqX5hlI8EhMosPLZ3Z5lhv
	6XtDoEfAjW3t503eMLU+6MAGToXzTE+vc5yTfdutOTP1/9DrW7dKh8yNg9h2vcrTJSgt+vII=
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr35363441cf.5.1797335847363;
        Tue, 15 Dec 2026 03:57:27 -0800 (PST)
X-Received: by 2002:ac8:7655:0:b0:55e:af8b:e726 with SMTP id d75a77b69052e-5603022d7e6mr35363031cf.5.1797335846818;
        Tue, 15 Dec 2026 03:57:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657893dabsm51415866b.66.2026.12.15.03.57.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 03:57:26 -0800 (PST)
Message-ID: <009c242c-d108-472e-8cd3-1007fd88d522@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 12:57:23 +0100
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
Subject: Re: [PATCH 1/2] pinctrl: qcom: lpass-lpi: Restore pin configuration
 after LPASS power collapse
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Linus Walleij
 <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
 <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: x__8v1VMTrZGUefR-3_1kQ6BowMhnE_G
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX9x1a8nrZEWW9
 1dymQpPQo2lKJ6DvoL5bdVWiTxMX7Mci5G/js4c0zq7OM4hMDfLMW8JcbI9YphFxGs5TnZTQ6My
 cEbe0XZLGgMYMpvBXKLkY8TojG+y5dQ=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b212b27 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=n75Q-Wgg2xP2wtmNv10A:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX77tS0DcRZOir
 GSVEXfz5j3Cq79eNyOUqoZz+pO20sQepFOI78N4aLhgfkkavsYOeSHQx6NwUJUuI7/1clqdAGWG
 HzedOUVbEnTaCyI4P4C5lwYnTsmb7DSUWYa5qCervM7cJH28yhkYIABxLPPLc4sUU4c+6IaWQy+
 6LMS3nX4+LWPYn257LQ5fJHl8O4ZULXZQdZQvCPxLpQx9vLZHKLevAdS0abzU9pJfR5q/pZO0Hb
 fRECWBfUqUYIMLcRpEIffBHE/Q04w0f8z9PSJraYwc2JjXO1vLUrUA7Z9YBJrXx8Vg++dXD6sfl
 2tCP7ZIP0AdgLoxM60t0haMt1GB8Wh2p0U+0HV8QWqVKJfInR5+J5CZV2QZJwWbBxiSvrqAk4F8
 f+Vj0zhfHQ6ldvrqm+mE+ox8nabT1VLlnikpZWUriSUQQFqEhXU2wJTUnTJmeRKQ/PIqFHv6qvO
 2iLmKLnEFEjVi749dng==
X-Proofpoint-ORIG-GUID: x__8v1VMTrZGUefR-3_1kQ6BowMhnE_G
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150047

On 12/14/26 2:17 PM, Shawn Guo wrote:
> The LPASS LPI pin controller loses its register contents when the LPASS
> is power collapsed, which happens when the ADSP restarts while the audio
> blocks are idle.

This is *very* specific - does it not happen if the ADSP restarts
while audio is playing?

Konrad
