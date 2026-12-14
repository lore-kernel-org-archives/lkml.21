Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251892;
	b=V7s6w5xlFT3EF21sS932/IU7iTJV8HeAT/Z1MKMBH5mugfS7e8IOv6scAM2p8z/Q02rR
	 S6V/zuowiFqlHHTbIocpyqDISQozJRa78OZVYxkZKQspEe7BumYYGa90qrex1pqAAstpz
	 bHN2C8QIllqC3XjiQFkomni7joC5ZmRV0eEcrdoAQS40ZoBtUrl4C6hF7FQgziw7Hsagg
	 Zpniz17dDpkZtUbKEDrt1wOa8VruQKeWMVNammJ/vgXOFu4INjhanyVtw6MseW+sFOK8/
	 7Z6b/qAjLBom1RNxqxV8WAq25ri7T7OxnRtptzcsm98nDzpAhB9c5w2Hec265mrNNEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251892;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UVDyiaPxuFI1bE76SPFvRHEBmQVYRutIsOI1ltgLb0U=;
	b=dh1iAcByezFg4QFDYKDVuvD8COL5zn1LheqsUqT1KPPj0fxpATxHNjNOOHaYE0rPYV8f
	 9o3TZm9OVe47dzmCxU716SFkdQbQbLJy1GZIyHndVSrXf1ro6OdZEXqZOVITTKc8RjLyU
	 q3NgtxxEf64hRBkomghGjPm7AmCqRfz+A7s+zN9F02tbZtn6ib5BjrTjrSodKM9kSPQwY
	 +i7nc2VHeG1TAiBXsP0Hr3pQm5BRdm3+CNvahXaA/bsZEyEMbbt4CCSB0Fgg4duR77myW
	 0CDWAMFQIeFDoBMLJzSXgAAr3kQMu3OBiYNtlXSj40TuKXQUQJZAoA+0Mu3r7yi3bPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HeupX7GE;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HdbV8OLr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 068D1606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:38:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 068D1606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HeupX7GE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HdbV8OLr
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHMDY3345230
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:38:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=UVDyiaPxuFI1bE76SPFvRHEB
	mQVYRutIsOI1ltgLb0U=; b=HeupX7GE081BpmubJRvM0lIEjEU4yxkTIdSsTK0O
	VewMt35ubBOvxXQueR41dNwSrVGKcKmpkH19W5GLjo3SgbVkdvyFrboi6nrA6Yug
	YLLQoYxP9KUB4AkzgmLiEOskSWW3UcV2rn6UfmhhcbAbs/h2nU9dugHnUYxPN73M
	NpfjR4yyDag9UuE5XdnCRKKiceMjvZ5GD6tLdleHQpuScXYvMB33mX+bSJG+S2iR
	4bZESPzMZX/EO6kG8+x5+Dso3D5JLpLqCpKyIRRzDOw+kutdGphIU3QXwzm4FeIQ
	Xd+mdqpjm6TThRl5JCX5aGqfbYLSI1dBHSQLVzfr0IkOeA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1krbg9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 12:38:10 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55db3f05536so80288321cf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:38:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797251890; x=1797856690; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UVDyiaPxuFI1bE76SPFvRHEBmQVYRutIsOI1ltgLb0U=;
        b=HdbV8OLr9+bW4CQmkzCLFTesj9mkSWe6zMqhYHG4I1Byfq6zABLhKKy19nSfEq0YWI
         YOT3dLmgwslwIJaQYGaoaU+eiuLRYleU8Dpv4CghBC7y44AYbnO6bloQTZ3e+iHS5ve4
         sBLJnS/h7fjXc+aWsJgSS0lPNhZacN9iLL7u8jMlLSD3ddiC/cZI7rZWIbvL567ce3RF
         EJLjHpxsPJ788qynrurHW7Kka1Dz5dDwYUBbplYIC+JODkmDkIpxIpRUEDQNtw0Y1Uq7
         jJ70FGNmQ//X7ek4TZI89G7nliI59BZfC0rfp4kOiyO7kC+CMJN9MoVENlC7tiYG3u3q
         nwRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251890; x=1797856690;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UVDyiaPxuFI1bE76SPFvRHEBmQVYRutIsOI1ltgLb0U=;
        b=S8Do5idLj4Oe/if+IpqJcn5pjj2cUGlr1jkCJXdCQFtljXLKLI8YmeJ6Zljj8XKWxA
         Umi4b8oVtaVnw3gTYu5l4sugwge+7mjF96+ayovmsmTdEGrl+Pr69/kH8ChPK4g+gYIE
         S4CLz89R4dL6TOIB186Ct/I/KW3y6Lnf9fD04sE7LQs51xWY/DdE3iZe9UlX9Jg18+rE
         2kZNh91XuQOQ353xLYcEhZgtvsDyb/6WY8K6mQjzMNgeDLUXluz0MPkM0MQVMlM0Zqow
         d4ZsOmaHG+EbkBaeshOIOxFgxGDoDYpUPcAVlZzK4E47Hd9i6kV9kVLKp43xU8KAEksF
         CHKg==
X-Forwarded-Encrypted: i=1; AL+hErGaXaH1Ykly4BDIIAMqDnRzHC89zwzx/LDTxnY1hOwUGhwUPxkH+ua8GGBjQYEnuWMjiC/KZWE5YLphzSk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8WzAndgZAYoOyt0n9LTD7zSA6SiBiiLHvVkWpd3hM1k4rKH5Gl
	vOw++M250Ixsel2VTD8BgVhnPDi8z2JyE49sxrWNSOYJsLNfBhYPNhz9V+xvYPIyOYzp9fXwZWb
	AqZh2S5ZIIF3PH6kqJ/wnNmafaEa2ukfxiPeeDV/iBdyKws6NreaJMYnR6NLeD1YbuF0=
X-Gm-Gg: AZFdTZdVR941OURHe/znSsTO9qFDwwPfCzA4MUuOP6qUDdU17ZvX8FNaee33tXMMVFy
	Rldzhustpmeeg1fD5bvCkTdGlwUq7Hzrk4ROIsmexJvd2Cf00q0NQQoP29vWm6Og32PiCwD6cut
	NvnJdBV188N2nyryKTfiWkZDwolER2ifaIZeZ5aGPEwImdYMSCNfJmP3yzIIYeT2U0LkPxHPV5L
	KrUbl9aMrzvHzKET1SVliAZX7VxeS5lwjAFn8pU4VSJHOOv/bVRQbockAiPjrWP9DzNUTFLijLH
	OWXVLu/aR6F0XxXr6l0XbZfiqNn+Pa91jkmS9HpJIyjYXcgpJSnvxAHQehWcfmXJC3F11OrWi4m
	R8FP59GrllSfzgMv032DMKPVgO2XIksFXdnl6DDHiVQpv9emJHzAk4fxPyGm0xKca9mZ8sefa
X-Received: by 2002:ac8:5f54:0:b0:55e:c53e:6b60 with SMTP id d75a77b69052e-55ec53e7134mr99033831cf.18.1797251890158;
        Mon, 14 Dec 2026 04:38:10 -0800 (PST)
X-Received: by 2002:ac8:5f54:0:b0:55e:c53e:6b60 with SMTP id d75a77b69052e-55ec53e7134mr99033071cf.18.1797251889452;
        Mon, 14 Dec 2026 04:38:09 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8000526bsm102961975e9.5.2026.12.14.04.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:38:08 -0800 (PST)
Date: Mon, 14 Dec 2026 14:38:07 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 11/14] arm64: dts: qcom: sdm660: Use hex for fastrpc
 compute-cb unit addresses
Message-ID: <3gvkzgzwanonh5yynrfrpzk5wpxgtgh53p3m6gbundh7sy2aqg@ttq5gismzkby>
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-12-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261213075441.37369-12-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX+dm/6IlVEOSu
 7k0StFBBkiSkiWSbGK6f9erjPyBFdfUYOFJEiG7g6N04G7nhxvebT3HB5aF9CRZ3AA29ULG/B+U
 QRoeS7GTG9M8RUCM8N3Sv5F9crSmfGPxNPmXP24iVyQQWAbdZaRdO/q9RK3wG+yHhivQkSlvau0
 pPniY9wAfCM4F0/mPZNFR26qjyREQjSWPuZsd7ofRrQ6+P5eskl4J08tWXNz/PDu9p9KmQvtpTl
 fn9msGhLFbKhH18e/xKxBDn1W3PmQukBk3cxTyPDwNsBFPxcks56AeEHjVfUpVAaRvCTNLUDzIy
 4kHb4g9Bu4HR/XOTNe/HeClGM9CQWlgZzaYNXHliFo6+OIeQgK4q/1zWS0boOEy363tDzLZ3J7V
 MrecQHUxl19Y83Mf1QD218UYxpxnG5OlMxTKk8GnhXGbQ/vZYbG45ohJT0V+4mGzr6YOTISn2ww
 +Xr+5HQCC/Gd9dh4uEw==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fe332 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: EZiFj6It9c3fLgYtUvGQhCcpB0d8lScB
X-Proofpoint-ORIG-GUID: EZiFj6It9c3fLgYtUvGQhCcpB0d8lScB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MCBTYWx0ZWRfX/E2wxcBlE+f0
 UwyvsijX2VIjlxm0At9+Y5xPDHVZWOttzsRk7+5ROb8rp+ZrKkBRqKozd0IpOeg6QpdTQRjUTam
 vL5wU8PLXOaVMIw1XjMMxtFsQ0B52U8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140050

On 26-12-13 15:54:38, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 708ab9d3bc5b ("arm64: dts: qcom: sdm660: set cdsp compute-cbs' regs properly")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
