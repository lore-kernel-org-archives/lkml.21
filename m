Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679833;
	b=TI9XmC0y2RZSkR83QGgDj/pVCRHMjBqJO2qdi53ZwDZ7rYgvLUkMHriVnRxEIezA9cXb
	 4TyVhMeeZqeovxLWLvAN9YXg/gxC2JedGjzzZg6AA20RDbCOdVHbk7LzikLaT6ZXWlCUR
	 LHBiCqz4gCVcwoxnV2NlTXT91xL/8DaqET8PIM8JkhRe3nN6jb9B7vu5NDgHe4M8ZqFWK
	 3UQoLdUQQA/A7eouWHTGsXfTDxeKkFhxdmwIM+bfne6Y+CXIMFtaxHUfDjrXupfQsBpYo
	 xpBKRjR8DQIIMoUEvx2TqsXCsjQ0E8OAHXNzmzp34yAfKGFhfKLw4+f3xx9fOx6hkdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679833;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
	b=quKgsXEcaAnni8p63Fm2mz80h5oGD+JD5uKz+esB17ItW80SADjAmeiqv58wKjmbf/37
	 Nkqu4mAvPYB7K1TzZUnHTLmhqfudCpZxs9UtTA2mhFkLA2EnmizYPZmkyjmDiUtChMjJj
	 1IKYfOJxClMhEwIwu7vCHZfhocvgDkaifOGmsDmV6u0+MPeEP9EFGubvUdPl/YVRCmzLx
	 ZN7hOZq9uvmf0BjCAZA8V+s5rWXil62jDscApvhz7R4+AHhCbmkkxORJKblpjurbwA2fj
	 bLUrpql2v6W5zMS+lj61e5Bik70rxhNkfr7Tymogy/gxyEmo0zokIYFLDnhXOBGKmOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZkq2Eps;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ih7WOaZT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D090C606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:30:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D090C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LZkq2Eps;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ih7WOaZT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uI2t773958
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:30:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=; b=LZkq2Eps99vLfWri
	Ik9TUKFVOMCbP7AUSOFkRGDRYpckatHKCDFE6IvExpVnKMe/1FHsf0sqt2zp8AGn
	23SlzDrMgyekN7elfV+aBWx8IaO3Av7pRnBPKxVIVvKd7isQ7X7wxlhWBYT+R4+/
	fk9VcDnUWrRdNrQcjh5UNlcsw+Ht5RA1jh1bkyGTAzVnqvdpC8wB1Qat/v3ceBsW
	zl0TJ+KC5/qYiVdw7UMty80qAY1hcyJyM8gKYUd/D7do6PdGv5IDwU9LAtnCAfxw
	lavFCGWXi53Nsta6FQa130f7nXtHqWkh4m3hWk1hitoT2j4q/ync9g7dkwAQXQ0r
	ZJWdNQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes5t6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:30:32 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94e38b1d393so73689985a.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:30:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679830; x=1798284630; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
        b=Ih7WOaZTDnuLOwNGUe4HbwiH1VKzx24nhfnzg9scHb3/yXhbIi9rBa1XK2USG3OINx
         JHKQVM/ga9eqwhSlp0/b8nk505fyn3i7gpBZhjSUVkMdbTOh/DVjYxvA3rxQB8hoeKOO
         /mI8xMARUIXvzU5YBnMdu67bHjYdNS82CyMUUldo/rcSTItDHdDrS6fYAFN5RtwwhtIa
         I5MbKWkZpyiCxXQ1fzSVS2CIQu0ptIlCPP5YLU0eHdYD21UcPE/6nSnR6xfPU6/HThB9
         Z8eHNJLKuW508nXyarQDdxMDcRSZhC7wFKThI24umxv4Ilm2PeJqvuMYI3YNV3b1OLCe
         3C7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679830; x=1798284630;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YjqXPajprL0Dp0Wf1U1Ve77h9wgubfjNNIXkrHs8P5Y=;
        b=q5dawt1EQ7Y9ompUoaTbE2oZPlmavqXqj3jwDkMnMvyk3LVwjCIuAkMIqPmL15w+J2
         wDzfHK6XLLtU1b3q97AkM9uxGrPxlZl5HUa402y91LK/RpFtnS6c80mI7XPzlrCjjQG8
         yXjreM0o2mleumn2wOJuLgE26n6ziJ2N736QBe7IzymE8BpBpmQrENQ25b73VAfcEr9q
         0t3O0gsdOWCJwlW2muCrF6QRgKg7l7+8EPEXBVcYRDT9otlsqhNoBovAEnKTrAU2GkmQ
         GfB0EFx1wDBu4bxUq3haNJsws8AtydzGqXuZrzDdd/cKfweR32q1bSLRbaYZFJHlCvt5
         Itjw==
X-Forwarded-Encrypted: i=1; AL+hErFxT9RyGhWpxtHUXTB4fXA5IgQH0RuivCajJHflqnOwZ1QTknb4GUwTSA4saXYnTQkzGLuM9BdA/5PDuUU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEm+cjm1h+mewWs1fD2I01/x8enUki8iZaCVJvKwHWpXSGhBNjJ
	cPUpKFAU7jgvp4QTQ0WW3dd7VfXkboEG4cHsNaGo+c5xyUzQnZjeP4NmcBmxHTIxdGbzFFiAFiu
	b6HUTwNKJIMwTP2RDzYxVFSEPD5D8yd2JFVDlnOBdiWsZFqdKa4QAajh/xNp7jFOskPE=
X-Gm-Gg: AZFdTZdsn6MHbLnXkCAC03wkPjJVJ1zPSxb2RTRrwkqR9c87q9F74XxpLYpOcit0AAj
	bJcdzsxaRqw05aFMDrPv8fFywxOq5w2TymcCGTcgorQdkvTsvNOBbq9o1nXLN3RSiJbASxc9wFO
	nC9mDwzqrF8eTxIuqdeEwtGLBS1/gZdKPFwx+5FMLq32rkItphhJmf+Wti1mnWTM5+lnZt1hF6b
	JLwfvmsJTH0GlAJW3Hw+uVhbtyoqibXiteqx67gDyZOGmnUyvxleFAyHy5904F0bpyozp4X5gpJ
	8H0Hahu+LdGZOsB65zJb05NQ1JZTfiTKH//EbRevfb9IYdCwWOcP+6KTJZXXH9VLxBy9BHL3yWd
	4WSlqVuOOY4Tk9FSFuv44RhWbnfJ/RcMLMicIzt6zE55TQt3aNJSxWelwFR48j2B6BCD5EczeRq
	Yp7+hI2Q==
X-Received: by 2002:a05:620a:574a:b0:94e:49e3:cc15 with SMTP id af79cd13be357-951ddda0c7emr280370885a.2.1797679830120;
        Sat, 19 Dec 2026 03:30:30 -0800 (PST)
X-Received: by 2002:a05:620a:574a:b0:94e:49e3:cc15 with SMTP id af79cd13be357-951ddda0c7emr280364585a.2.1797679829625;
        Sat, 19 Dec 2026 03:30:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce4434e7acsm344781a12.14.2026.12.19.03.30.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 19 Dec 2026 03:30:28 -0800 (PST)
Message-ID: <ca42ab2b-dbe9-47e7-8e94-1c0f22e712d4@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 12:30:20 +0100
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
Subject: Re: [PATCH v16 23/70] pmdomain: qcom: cpr-common: Make the quotient
 fuse optional
To: dmitry.baryshkov@oss.qualcomm.com,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar
 <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki"
 <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-23-34de6f321794@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-23-34de6f321794@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: _quB3MHjNLFIJArSvSwQMncM5QDbSs2Z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfXyHDoD1o9ZrNJ
 d3oYYh2XGkjYYMvcziBecJVOzDSysZlVYCTcY0k7sdh+Z4U8M/uOAcG92+EsKfnqR4MIg5t+Q0k
 Dg1W3cS9E5H3M9+0YC4BYKA7Fydw2S7/ct1iJyFPBLFiGVZEaE+YxnypGB+H8za1XoX/bpQiGKD
 ckjI5NhHb8WQ4dKOmh4Onp8vmQZAbA3dUSkVcxGojcspVXIyuhctPqbbPFRw82b36FkLBYuwbHG
 /UIVfPOOpO2xkryrKXErtn55gOzgD+thiut/UWdpbWKKgcKCWN0XeI9BdEexpdOJUCfnmj5T5AG
 oYMkzZA1xuBrZYXOIR/Hz/iVsm1VBwJeWIPyt1VRlb0O6dblvMnx0dTelrJZ4QPSSgbuHUxDSXz
 2/JkBg2somarlBlkPexBrKP9RzF+5J5aZcXgwSTfAeHaoob7BxnXVPqJ/4AiSWQx3/hIrdQJk7g
 MtxRYVzdg3W33GwGvfA==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b266ad8 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=QUhLDBbEkYlL_dhBqScA:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: _quB3MHjNLFIJArSvSwQMncM5QDbSs2Z
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NSBTYWx0ZWRfX92RvZLC1B6i+
 d9xn3lgBxLfXQR2+YJLgdXfKT5HNZvyfK2bMYbWVKhQBr1m2un8akZv3vlGIMhvHknqZeiNncAs
 OdcWTc6BJwCpOwdc4NlKEDBFwPF4XFE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190045

On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> 
> Not every CPR rail fuses target quotients: the MSM8996 GFX rail only
> fuses its open-loop voltages. Skip reading the quotient when the caller
> gives no cell name for it, so such rails can use
> cpr_populate_fuse_common() without declaring nonexistent nvmem cells.
> 
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
