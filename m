Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994333;
	b=pOI2ixnP2T1dw2UfeiBNTqKOwbYK/xkwXXc/+HgZQ0iI2bcUed39+TG10PgtTw1AUArJ
	 lChOzYnKLNYtnfXn1ATijzXJuVbJ74MrYs8AkHaUpZf9AmN9IJzi7VIpvub1k/XP3CefJ
	 a8HPMWlDC9Or0AEQj28BbcybT5WXzaJlJOpEn7pNJxbr17CngQEYId66Ayi8dUV7Gi8VG
	 Ybt5N0fMRlbKGAcMBUYUUl7COkXaKUecAyMoYK2I39SRs/qWcOR/XxtZy82s6MVOJ3hfd
	 CH25zPVRG/3Ng/+jIfmLDRehn9YGh/NCTZZV9wBlWkP7rIghZVA0wivDzMIkkeT4tKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994333;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=d6nx41Mfqps10C/TD+x2OlyCZgD6Sz4p1yX1iMNkRCQ=;
	b=SM/++zklcd40UEIPrj/ruNH9Cg9cTGcxjaCDYH+759QY+zQ9BwRSi767gcS2+SBNTmdp
	 w6Moxp0LEwUVwND6BzFZlMaLo7y9IxfXXhO4CzrPpml41G0vSnC8V08s/BKTKpqSMNn6D
	 oIeKNJkAqN35Heww5lmbxcoj9IupW+Q2XqpUr6D7RqDq2j1sE4moUMj1VU8MqMnuGRfLp
	 oaVHYXfq6XvuxDBbvqTqG5QYsdW7edK688whW/5qk+DU2AyDQNHLb432AN9JIC+25MyQm
	 fQfkDJq6nOcYhK1T30K1fki6tOOMbf2QIu3C34RIEEutioA25T+mwvzQJ5aJBADYVNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZwOTxx5;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TJxzrdcL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6673606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6673606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZwOTxx5;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TJxzrdcL
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pAan074114
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:05:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=d6nx41Mfqps10C/TD+x2OlyC
	ZgD6Sz4p1yX1iMNkRCQ=; b=FZwOTxx5L/AqAaU6+9+05KXvJrybIKgYVzXR3xCz
	otl7kt7YEyPwivFZxfXT9XSB/8N98ToWvLSUMX3A/X0uoMWbjEuRvwlkXMgN5vVY
	kyAl2/skEdqeiQTguQLxSFB7RQ3fqx2pTp1+HU92wXkzFqJa7oRECIqakyJV/cR5
	YUUFn1FzQXK7T/HRL5R4Uq5QbmgoNzM3ImY8mRONttRxlXYlp6RmbV/vJ4tHUD0f
	AWeNjMG7IIxu/TXMb1qfo2UjmIQUSUeDoHVuVxBQ287BfP8QY/rG0eioSzD6u493
	MeJW7AqJTnt1P8Sf3XTole37usG81nKSdZraWY7lcbcAHw==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91ckp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:05:31 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99089f9591aso341644241.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:05:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994331; x=1797599131; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=d6nx41Mfqps10C/TD+x2OlyCZgD6Sz4p1yX1iMNkRCQ=;
        b=TJxzrdcLO4PUsNekoQQ75r1wLi6VrwjxdCo0vte9qbJ02UOzeGjeXT4TMphmZ3EjbX
         QtDNDkrnBwhtqb9aU9OKhNHHgg2ZQ+yMeH4cJRIv2sr58/+4s5ym1730UUCxqH/t32CR
         MkluYaW2ITYZxp1R2JVfFZR6o7/VI5iT5+1gXX2b8QzhslfvmDdpRCdXU6O3hHqnNXVy
         T+O+LFYY4lIiOGVgb7GovYLRmsb7nY6Pu8Np+khyhY0Gz+uZ7zjCs5M5tycq+ZhP5fG7
         HVV8T3BTYQ89dt/6UtWFJImyDwL1Pog/vvaK4gqo+WJVybYLemD+UYR4uU1XCqJoWO7j
         xgzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994331; x=1797599131;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=d6nx41Mfqps10C/TD+x2OlyCZgD6Sz4p1yX1iMNkRCQ=;
        b=BpnulivBw6h0FcDvzTPjqGt2luqIoNNOwZwjT/lovD8Jk2vjmm+5kyyyx5n+1cvgjg
         9lkNhAhZmm3XcRJbhS95bkvCusb1udHVVKHvAmxKjauf6xQ+A925nuzwpcVIbeHndt5D
         e+KWv/q1ZK4qyPoG1WuVlPbKdBYiXjaFdthPcC1KZdDvzBfG6jhKJnjv7udBAL3QFezS
         SRPuunf2C6HKQuVQ3tPr/lOysnzim9mzpkzPGYB8TFOg5WYIwJIWf2Gt5Vj442JRP67S
         1uynIfhCZl+nVMEz+At5cl/bYV+LjD9CIa0ovc348CbZTb+M9KuYOc+9YycJsDuGtjKJ
         ELmA==
X-Forwarded-Encrypted: i=1; AL+hErGiA7wS8AsX329fiQzL+P/Ws0x8x5+gIVUmVe+RBpxeLwQNgItslD5SIzpmsX5jFu3uQTYvyRMPb/XJ1IY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8hp1zYUPtAUyQ8r227MswGMwZRQkVRNoUM/rVCKpr0XoGZQKt
	RlldmHGoEPEzbHvpw9aLlzpU0lZg9nuEdjUdkORfCIsJNby36elCusooOdXZR2/9hwf9rEKcT/i
	cGrTrUfR1aVyPIHUkHjgFGluc9d7/gjRiUA3W/oY8ilHR8vtJBvmd2eoofur2f3txVzs=
X-Gm-Gg: AZFdTZc3i9/aNGHYR4UjB5dCX7wPsUuiCKdmPfgpU0sGwMcE+eiy2oF4cd8qGJ/MAXX
	L/++KxdQRGhyBOToiyipyU8a0XZnYtmTS3o9spoJM+JRjiVIJREsCFcpQ4QJhe10CszwHiEo0py
	OesLTx8pnsJX4tfo/tYNaLaqBOe/hrx58+q+76xKHqyzVypHYxNNgqWlJ58woLeQoP/Oj4xuDOW
	x5fX0mBgvRenK+86U2iw83nonS+1vTbQPSYS7dIvYCTbqy9hq0bjN4437wwERmZRnO0aBSdaSRP
	rPxQF6jzrcDZxo7b9IdaAARncC00eW106JDpUZcrfPOaDyQe5iw8/JNZcLhjY4+HPWXHDXP9C91
	fiOn2I1Wo22L+2GQrdAaNXzId8r7Ekj6YaMsi+VOfxrc1FsMNQxBuZK24XFEyXcyEvTrd/MG1Cw
	==
X-Received: by 2002:a05:6102:943:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7db732087e3mr2090302137.14.1796994330637;
        Fri, 11 Dec 2026 05:05:30 -0800 (PST)
X-Received: by 2002:a05:6102:943:b0:7a6:a24e:8140 with SMTP id ada2fe7eead31-7db732087e3mr2090236137.14.1796994330097;
        Fri, 11 Dec 2026 05:05:30 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27c0cb9dsm59564095e9.2.2026.12.11.05.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:05:29 -0800 (PST)
Date: Fri, 11 Dec 2026 15:05:27 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Zijun Hu <zijun.hu@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Baochen Qiang <baochen.qiang@oss.qualcomm.com>,
        Zijun Hu <zijun_hu@icloud.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: glymur-crd: Switch WiFi/BT to
 pcie-m2-e-connector
Message-ID: <scgkm32n2lt2ca7w7yq3zkavnwiffsjl4s2cbzqezz3a5upvve@chqwaq2bcxu3>
References: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-gly_cnss_dt-v2-1-50502d595cea@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX00futlSEdUWQ
 1o3itIpJ0PNsmG3GnEwbcTsmub25/1B32N682KU4OmvkljoHDdsBVXwJnRT1DmjP8VbH23GPM2L
 cCxJF5yZ8q5YLZyDahEaF/6CfcX2GlE=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bf51b cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=rMxW1l5hdUYzPf63uicA:9 a=CjuIK1q_8ugA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: zudwSdW1rk0R5G1tPNYjVl_68aJGA5tX
X-Proofpoint-ORIG-GUID: zudwSdW1rk0R5G1tPNYjVl_68aJGA5tX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXw4TT5iVfdEKF
 DVSFH6EnDbMHhT9gg/WoBYzVMVMjtSbjeBnof3Jrw/xqyFY5iVGcaaodwrYLlZADxz4HmxBaR+6
 qOV7eQWT4IhgKiUUWWMNA/jSkpADUBKq+3xpOZJ7KAFESzxwz4nKi9I5DN6KTbq0scq7VLOhrOI
 9ncyBj/5z+kkjK+H7KDayHEFqLH7H2G/7LGDklugN1P7ZaDtQ0rDO+hBHxh8RSvSYHXFL9wpkkc
 8jiz/V61+P79hoP5N77/BZzzBVBDcWwv750KUYavDABjcpx5Bhnys072d1TiYDYXKYXHyL3bnQY
 cz6+EFEy/+bx6ryBM0rh1NRCV+dNb0QFJIu1Y+CpdlnWZzfzZPy7NUL5u45lO+9bSBAeW+/h/Zv
 RBTa0GrZ7R1aXDs6lOL41UNcFh5WqrjWEMcXEGR0GsukGS8acaCud1XhuvCwtte82pLeNor6hqw
 4g1CsXiaORVzZJVNqaQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-09 21:14:00, Zijun Hu wrote:
> Glymur CRD and all its derived variants attach WiFi/BT via an M.2 Key E
> slot. Switch from the fixed "qcom,wcn7850-pmu" to the dedicated
> "pcie-m2-e-connector" to support more types of WiFi/BT cards.
> 
> Signed-off-by: Zijun Hu <zijun.hu@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
