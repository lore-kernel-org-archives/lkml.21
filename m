Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546125;
	b=m+0X1wT7XHnoU7OWDvpTvSPuTF2/FjLQJZGP9C3s0GUiw5Rrs3b8eZsdXrKjrohj87ua
	 KRdC6rpN7WfzXwuyO5WFoCYXuxd5A4DaFZfVmDVoVEG8a09JrNhOygcJeeG1VQkgWhlZS
	 iSe5/Hvwy03xvtUlkErQZ+Vpev+sbKP5QqxE/KhPF0xZuaHICqPq3oeY7+0El37vBnsu1
	 PsV5IK/mqQH49N6fPRzBI3NlNZrH/rTVGBwx0Q5lRd6ngOcpr4/j3ZbYwE4PS2zzE2Znt
	 WU310E0MBLVuK88Wt87CzQRp8StSh9i1fUAxU89ktKIa5p4BTYOHYTsgY74TOMcdkXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546125;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=UjSi2GWULGzNVoaXJWT8+4xXlC6blsF3eXHK6DP3sJE=;
	b=NUEko0jC4CiTlWpe2H0OhzFF49QMv9PURy+o6pNd6GzXIOjAdYjBNPZgIAbxYbAaTy12
	 MpJMfxgeADMOEBzXZ+gyCXtIZ68pZKSmS3LQRwfbRXJopHoSE6kv9VHKhOPs+CeHUpTsq
	 ZwPXer5UdJc+jTI9gTD4y68UDbfDU8U/EqOeTgv+3BgqOpvfUm5EaQOY1iYdUFzNZL4py
	 O2hrLTOZJFy2Pi/fE4bFRjnKd/7k0Om9Bx3FLbjJWp1sYeO8IMDYNE72gXJ6T2GojoAXK
	 qSJ5+BO29mxLE/w90m0JwWh8Gm1KeSYJG4ObcIbAT5bEpCflNjmXDp7ngJd5a22EYSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMcDdPAj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KS1ukZEr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DF9606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DF9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lMcDdPAj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KS1ukZEr
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkmpD3794637
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:08:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	UjSi2GWULGzNVoaXJWT8+4xXlC6blsF3eXHK6DP3sJE=; b=lMcDdPAju+Hp1c3x
	N52NfzGZKBGKhzmiNRW0M9LOicpRvJbVz/1elP56B/UK6D0KF6UU5lKyy8FWzcQA
	cpQ1HJcyrBSt1UBs8EhK3Ih3AOClafTyDmL7GIL4ikTdTlGU6XojF7hFCXHbhPH9
	Cd396RwMRsdp6OemLuDY4DS0V21tjmR6aiFVbeMeuOV7sR2IX/5fPPV7vvFN5wTD
	1pT+9jLKxt70HB4Uyw2msUrCWJCLVL8hUPiUvv7NEs+xQJW3RiVy/mFtLL4I2NGX
	XLXwJg6BL1pCDpOpiHMOXtHpradQSmLFi2Pz9KRlOU4JSXTLuW81J3lDzTInhPcJ
	GEq6wg==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jv8kp8qbe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:08:43 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8f2b36c3cfaso2022875b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798546121; x=1799150921; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=UjSi2GWULGzNVoaXJWT8+4xXlC6blsF3eXHK6DP3sJE=;
        b=KS1ukZErz2XL/pPUjMc//SHF6MH/xIeTZ/t0Vc/I6gL4LkxJynXSZ3Z1HGxvwTVNJZ
         osXKaCvURK2pDJf46n/423FTYdK0mVJJoi6FRQaufEFloI4ZiD8w5bjyCIYPq9D/CjJK
         5Zw35YdDR/Lg1GQhohTplm08AibVNLkAIUzTgtQx+YySbZRH6QGZgkw6zFymx6lQLYDK
         tt8B3TW2GeVOVHAGfXI1OKBiyQoZVIFBBG+Q/m9MbmROa027Rk/6GAZSdCWK2+oXg3v5
         +Smqf2bM+jMzAG6NbgfJp3SNmBiFfmsR50K+W0OKnFhO1iliqEYSIWqlkpHVCR9MqbBZ
         qjgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798546121; x=1799150921;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=UjSi2GWULGzNVoaXJWT8+4xXlC6blsF3eXHK6DP3sJE=;
        b=K4PZZ9nyOjFGB1CmRyQfdHE9X0JAIiucgZkdrB4hZY7eQHRrxkOF7QGedti8iV8mo1
         Fb2KqSkKC/ZNeJUWKthc3bpRBlwgGM9IEgCSWcI1B/IFEiNtYK+FPaC87+FIsKRd7p9n
         Zj8ZpVxf8klrjM6slYOYU+Qn5SmGIsILhpV4KstaxXbbTyHUP/EBAcZTES5NKkcgD7rO
         qdU0bvChqc7ruSvljjn86jCTBKtCXpi7X4vfHHH6rg4c882x48pGW3Kbxb2Hm0xCZtgA
         1KxlgBrp5g/SDGko8tFN6IkSR2gh7iQ2jBkTTMkSrfbkxywY0ZcQytkX3UXVi8J1Uoul
         lYfA==
X-Forwarded-Encrypted: i=1; AL+hErHQ4C7U3rJYPK0vw3mbUFT0BHowGBnVC6GOIOg6gJy+RNcvu/XRM18mEl8R41s/AIeArW4ktM+MXH91XGs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8a5GUC1JP1CGwdtRWRO0hvppkjPtsJO7Q6G7HSw7BveFGZSA2
	T+4EtoTKdyic6qTaGcRc0ywTGEbW7dyexvqgZyW978FJdgmYl7cnJfF0zHBpxDGjpdmLIicjsLD
	IviVZzDla5WB9OLNpXIP/mYgNuZcXYnNsqJWIl1czJ0S/dxWU3h4qOWDHLiHxIzCwm8I=
X-Gm-Gg: AZFdTZeW1GR06rVxNAQi+izz0GhebfUd19mKQ7bh6HjU2AO0eS2Kz/x7Q/UxboMULr3
	iwFpelOHDDJvUDb4xrnoDILytmyqE/m7CCqT05OtgGZwt9x2msv4oHds5ntMCgHP4VUs0tlklP+
	v9jUng2ThrmhX8kx2j+0fC0Mc776YTiKeRhFF91f81FmfvNBUoT8SJhA5BUb/ub1q3ckITYqVbR
	5RuWmZjG0NtQ23ZOWoTaU9ylX7mumTTDwCrtvwspJggMEl4TL4na3giwpRl6u/d/wn2+EULluJW
	BErDKKx8PDDHXa8sxn8nriO+uA4Zwq65AhS7liv7nmpmtJJakWJusy74mZNDTWOwHU7zMowITze
	u26SE+2Ej0VpEw6Ga52VLd9zLthaz3OVJH2QrheiOuE6GFUgQS7MdP9nz1VqhGLy0hpZigAJgp1
	F+iXgOx+KtznTHKg==
X-Received: by 2002:a17:90b:1847:b0:3bb:6577:5ab with SMTP id 98e67ed59e1d1-3bbbb438d7dmr17806444a91.20.1798546121338;
        Tue, 29 Dec 2026 04:08:41 -0800 (PST)
X-Received: by 2002:a17:90b:1847:b0:3bb:6577:5ab with SMTP id 98e67ed59e1d1-3bbbb438d7dmr17806411a91.20.1798546120861;
        Tue, 29 Dec 2026 04:08:40 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb8c08bab0sm27092087a91.3.2026.12.29.04.08.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:08:40 -0800 (PST)
Date: Tue, 29 Dec 2026 17:38:32 +0530
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
To: Adine Vikash <hello@adinetech.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Lee Jones <lee@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 7/7] mfd: qcom-pm8008: Tolerate missing interrupt
Message-ID: <j5tiepuuriqtwjuqqtjk3lhevkxmrw74acrsay55rusn2ukv6d@kkcge2xmdcmr>
References: <20261218-pm8010_i2c_support-v9-7-d2559081e265@oss.qualcomm.com>
 <20261228131825.26162-1-hello@adinetech.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261228131825.26162-1-hello@adinetech.com>
X-Proofpoint-GUID: BiSpvEl7kH5eCbmZadvzgpzS8hkl9tv_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0OCBTYWx0ZWRfX9Cvp6Xsifxmt
 8ZKq6Jd8jPaTnkgMTK/AZFyunCA595gC1NIYFRuRiolbB6LTChcGoZeCi9JKQYJoysqtu30OAvi
 DbaKHDPdqgvDPHGQQ7v1GZNFWz9zVu8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0OCBTYWx0ZWRfXyO8BKYopL6OP
 9ULfeV0ZcRC960T4UCx4obDkGzfaTpVnxrQLqRxJMUYziBVY8IXci/enrxCPIqFBDp/2icDrAc2
 mfP/cWarh1gwYFVNApVZLxKkismW5ZgYhdWQkqS2uoMKFF3r+/h3psHkLabig78LKDQob9t9XcX
 PLc5TH/stdIdgGtDq8zQrV/fuY5f6PxJVpBHd/JvHj68w6P0RdgMz9/PGOlKu+Ol28xfChY7rvA
 rrF3us+ec3XJVCLS3jlXDIjSV4xccYPEoHQhmtoInNTBLnftWQ5qqdioidoTB/aDJVYYGpUSTWb
 U48gO5msKVsnQqosGGb7bzt2fdEg2NQi6bDkU4Noo1bMOb9oF4Bt4Mei15Yr+bJIWt3RyZfjFQo
 R1++OejyJ0FYrCZz/ZQ41c35XYpUMgYoa1gdoFmtkIVeQjLVTJ5dqYP7Rx2ZczFF0RUZzFgSg6i
 lNqyzePpLbIY+OecOpw==
X-Authority-Analysis: v=2.4 cv=bZr+w+PB c=1 sm=1 tr=0 ts=6b33a2cb cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=BGDOunw4AAAA:8 a=cAZxvivzNSbeYRfRGcEA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=zc0IvFSfCIW2DFIPzwfm:22 a=Qvf6fRXNrUag_2cH1x3C:22
X-Proofpoint-ORIG-GUID: BiSpvEl7kH5eCbmZadvzgpzS8hkl9tv_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 impostorscore=0 phishscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290048

On Mon, Dec 28, 2026 at 06:48:25PM +0530, Adine Vikash wrote:
> On Fri, Dec 18, 2026 at 05:14:06PM +0530, Kamal Wadhwa wrote:
> > From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> >
> > PM8010 is often wired up with the interrupt pin tied to ground. Only
> > register the IRQ infrastructure if we have a parent irq.
> >
> > When there is no parent IRQ, also skip adding the qpnp-temp-alarm MFD
> > cell and its IRQ resource, since that cell depends on the IRQ domain
> > created by pm8008_irq_config().
> 
> Just adding a data point from PM8008 hardware as well: the Realme 8 Pro
> (RMX3081 / SM7125) wires a PM8008 solely for its camera sensor LDOs with
> no interrupt line connected, and hits the exact same probe failure
> without this change.

Thanks Adine for the independent real-hardware confirmation (Realme 8 Pro /
RMX3081, plain PM8008, no IRQ line) — good supporting evidence this patch's
approach works beyond just the PM8010 case this series targets.

> 
> I have been running an equivalent regulator-only no-IRQ fallback on
> 6.14.7 on RMX3081 (registering only the pm8008-regulator cell when no
> IRQ is present), and this patch handles the TYPE_PM8008 path cleanly as
> well via pm8008_no_irq_cells and regmap_irq_get_domain(NULL) returning
> NULL.
> 
> (Minor note for completeness: on TYPE_PM8008, pm8008_no_irq_cells also omits
> pm8008-gpio in addition to qpnp-temp-alarm, which matches skipping the IRQ
> domain.)

There's no pm8008-gpio MFD cell in this driver right now — GPIO support was
dropped in already-merged commit 4a1d9b4fa4d9 ("Drop GPIO support")

> 
> Reviewed-by: Adine Vikash <hello@adinetech.com>

thanks for this!

Regards, Kamal

