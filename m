Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831348;
	b=Qi4VqMlekwjHN+5Vojhjx1stQ/YRh70I4eGhrqha+NRetZGwCWHvDZnPZIzmHpc+XArC
	 JoIy6bOmNPyIoN6fBKVGAME4zrqJ9U9sM+E6Lxr4CYCFTK2LTL7K0orzApo3SIRFKXT2P
	 984DUHCv2mlZ/kWrNRu+qXTF28ZaVYbEAqiyHupCV4uYpChdWk4nBzOhIGnmzrlw/pXIy
	 XPi2fSNGlq88ImxcA0yNdtsu/fOVQhuV8jYQ40ZRgLSOLn7vt0WMI+IHwvJGs0NDL9gMU
	 TOZl5WBmYWUDGgTzYsuMnA1cg9XiKz7w835rlgZaKKyeJrACqCRYSWWiqW9as5i3jTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qdzgvKwJBMW/f7Qck6qc0IaSzKLqLZrP1fCam+V+YgA=;
	b=QxUgOH8+OAu6DbDDtCHZVftfQzPzGW/1OuG8IoC8gUz48DLNTaosNov5hCfRa1r26exk
	 vybitWbxSQgGsJofVBO9OJsjfbzbZ8aBfiRn1WTCsh5tELsaDkDYcnOx4Wb+peXFb4w24
	 nh2Cr751AtSTN/Zz7PlKqm9N5XHkfHmIkb0kQeXk+NyNnkp2oB0+YNKEbd2AhvIqEFoeU
	 g8szc1UjaUAR4u/XaoSKStu2k6Ienm8kylCw4cJZJXrcTl5nYC+o6uYMP3a0HsEKNgxNc
	 BhT+/8qLB1vGgfBzU2YsfKYPiKIRpgyKrmQb7Uv8RZyppCpqXa0rW4zBbEm1TTNU7mw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QODgyfsC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=InRp+Dte;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89F16606A32F
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:49:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89F16606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QODgyfsC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=InRp+Dte
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASjeG3088203
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 15:49:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=qdzgvKwJBMW/f7Qck6qc0IaS
	zKLqLZrP1fCam+V+YgA=; b=QODgyfsCjSxSnVfo6HaZXGimzuhdBC+gLR47+fmp
	N+vhum1oQR863+tDfD0E/WtNBe04XhySd0RUPGLY3uWvDb7OXn9sVnKAGs7RAcQA
	lhafkoyorKpC4A9N4bk1ytmMOh3rOH4khYMhJiSGp88QjERvhGCsACHyC5/g3Son
	XgApSVV6auP5DqCEagJlNhziPxA1q7zicPTgibRCUlZhmlub+d7h1OcRHON8aEKN
	C0gC1euxvfK/nwtKHhIjGISEfTjphBDINBsHcRsx6NTjdlU9fOL9EFjBfLx9k7hg
	c0qp1TTYkfF4vYa9lPFho7c988snPpx5llZxVBcyklLHCA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173tesw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 15:49:06 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93cb7f9bb86so187016085a.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:49:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796831346; x=1797436146; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qdzgvKwJBMW/f7Qck6qc0IaSzKLqLZrP1fCam+V+YgA=;
        b=InRp+Dtemo4JTzN7HXn+KoV8uoR/rHdUv7ns0tXAeJDmpKuGk/9MZi8UGSRGLnkPWe
         06/PTdmvTD4w5XPGRaHxbCkZNivl0IzSvmLeBVx1x+lNXapaMltH7d/hn11cS5663XQc
         Wh3GLl+dG/LG7UuAUZblSQRvdJnWTMu92IrY8Uf77aSd6f4PdRtdgecz1GOCEK+xvw4Z
         Bj4GY6jv5SsPe325kMkm7knLk3lkNCvlXTQPt7mFCOMkHemjJr925UviGkw5/KteZL9S
         9GT7lRgYXA+J8oOm3FBHDVzyuRBdvvLU8w6rVbKIZzDT4kvbXqwsI9BzLwKsDDiRBuW1
         9R3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796831346; x=1797436146;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qdzgvKwJBMW/f7Qck6qc0IaSzKLqLZrP1fCam+V+YgA=;
        b=djF9vvqwHVQm62ecmZiEiHKOOE0vDd0sIB9EJYyBdhTL2bQOwhOp0lPNLZWPYB59ik
         I8ykmEgzhojPFRy9jZ5rdk4cYwVSiZbKaChgyp8skND2bmVsUKc8X+rTcYcsbxZaIS6a
         hG2rKKQI52+ovNLd1ytfK4/gj+G4Buf9GQzDwajB8WfSFg/klyRLxOuLeSnLnnyGdTGA
         x4xqpGL70PApJSE02YwvxHXB7YP14zl4U8Puq3sKw/zsOheYZzBCjclkfvwSIOcaUfQ4
         PVXu7iU0LJhyyonUFnBw+7wF/ULYkKSCV6wMFXmmS1R4nulGzqdbdmmfwKR5zmzooOIJ
         ypTg==
X-Forwarded-Encrypted: i=1; AL+hErFjEUN6o7T/xNuzVdb4G6bWKPN+cRfPctCNjSZTYuThudrs22+cQEiF/pZBWd6/qwyvAZXoT2suBS406Gs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHA1jzJHzpuTaA5tFSF8IWv38VgkvtHl/c0LGzWRk7i+ka6l/Uw
	vyK6tqC1OFtK9uJOu2NVe6ke4lJ5bN+hSyK5iDBV+H4tP1k0ycVk2PttMvG1aAmFxLT0k3Rj2LQ
	SrT/qB3e4osY6XgzGd/om80rR/PIDYE9CJ0ZYTOW8nkMOIqNNB6bQmjSvrSIpTZ21iv4=
X-Gm-Gg: AZFdTZdHOYNvkAQ4lAJ7Baxh6aH6peCzId6GPQ59Z63TUIhNKoN9Yg09XGyHVg1GWf+
	a5QKr+bh4hbxt3BRQevn5pV+RymOaMLdIkxv7wHOB2T05u7+2o5fqwcT+7GRZrA9IFJapzB2u4n
	TDJWR8iukpnO8cKXirltS4PZjsjtDlU6Qmhw/cKnHPlSbipCa6e9x116ww3iAzvVS8vvwRzHkDP
	08tWORzj9LVxSGy00KVBC+aLh0b4Adyntq+X+Gey+ghs9oVUj5nmwj4TKMaBVgUop4RdAbehN3W
	IcXBfCE72wvkLJH2WBfsHsv4q9u66sS+9ostQdtddmGoC+UGID3Ykq2ynWZfuaNfDc9GkwNwknN
	hpJz/7L4F2gdxhuDql0SBhchIUMEF0LhqI9FviBHqRP3KuzPTpDVTALzzEA6I1NBGPveM
X-Received: by 2002:a05:622a:58cf:b0:55d:535f:fb26 with SMTP id d75a77b69052e-55e7da2e688mr41379051cf.40.1796831345779;
        Wed, 09 Dec 2026 07:49:05 -0800 (PST)
X-Received: by 2002:a05:622a:58cf:b0:55d:535f:fb26 with SMTP id d75a77b69052e-55e7da2e688mr41378411cf.40.1796831345182;
        Wed, 09 Dec 2026 07:49:05 -0800 (PST)
Received: from mai.linaro.org ([2a05:6e02:1041:c10:2e9d:5648:516b:2d75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11dad07bsm38123945e9.13.2026.12.09.07.49.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:49:04 -0800 (PST)
Date: Wed, 9 Dec 2026 16:49:02 +0100
From: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
To: Pengpeng Hou <hppiscas@163.com>
Cc: amitk@kernel.org, thara.gopinath@gmail.com, rafael@kernel.org,
        daniel.lezcano@kernel.org, rui.zhang@intel.com, lukasz.luba@arm.com,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] thermal: qcom: tsens: select REGMAP_MMIO
Message-ID: <axl4blpNm_j6VEE9@mai.linaro.org>
References: <20261130131553.81434-1-hppiscas@163.com>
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
In-Reply-To: <20261130131553.81434-1-hppiscas@163.com>
X-Proofpoint-GUID: A5TupMAP2c3S0irW-01qGDalcavL_xbd
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b197872 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=Byx-y9mGAAAA:8
 a=QQHpjBfj-xLNFNq_BjkA:9 a=CjuIK1q_8ugA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfXxdXC8CnGXfAm
 qmryoloZRUBOgZptIc5MSSVRP9YPfxo850rTEJN6XCB8OqQnzJ3V8Klcgj1Z/+B4YrUoHeSGp3B
 z096e8wb21g9tItjWvr6A6KYejpMlM4=
X-Proofpoint-ORIG-GUID: A5TupMAP2c3S0irW-01qGDalcavL_xbd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1OCBTYWx0ZWRfX1Yqz7h6sIfiM
 cgKxwYIvekal67JJRumV6cJzAOJXDCiL9Ov3brYi7jLkkfgGqz+WFT6UgWoAFsnBK0rEhMBT2Ha
 QlrFgyvsVGuVkDdzT7Ydk99+gSLDBn6JmbnLP21uxQYx63A55u2zixbaa2ZpIBy7LrcPQBh9/Mm
 6y2HB/NH52hb/UAfSfAi5yeGJTWaoOwxLexmfRfKAAM3NsUltjCCVVYv4G9Rk6OiEmJnygApj5M
 fqLiZa2/TvX1ipOBV1GkGAMEhX73sLm/LcvAO4r9QXU3EcgfQkoCLCLhnXNpgtluw/zzuibKAeC
 p0H4v7lv/Rt81iKztdfYR/Aiejwf93B30n81NACIqekpQRmJAJFjlwV05AKUU1EVWgWKaTF5t93
 T2liM94rnFT+vrtkGcYoLguNmBDU+MCj+YTyozHSLGjRMCElFOEYFv06utpIVALj2sKal7teylX
 +nv2ao3VZVzqBE+yq9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090058

On Mon, Nov 30, 2026 at 09:15:53PM +0800, Pengpeng Hou wrote:
> tsens.c initializes an MMIO regmap using devm_regmap_init_mmio(),
> but QCOM_TSENS does not select REGMAP_MMIO. The driver can therefore
> be enabled without the required register-transport implementation
> and fail to build.
> 
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
> 
> The issue was found by our static-analysis tool and manually reviewed.
> 
> Fixes: 9066073c6c27 ("thermal: qcom: tsens: Add a skeletal TSENS drivers")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>
> ---

Applied, thanks
