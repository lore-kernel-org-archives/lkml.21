Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797154241;
	b=QBi+ReIQgjGXouk9mi9VciaM/T9cI1P8OpLYpZnGYWeHilQXdC3L//W2lh/sjWgMF+Tj
	 45jkw74hOb7W/CyXqCEua4p9jjlyfVgINC15K9r9xpDMCqmg7XXwGKeB8nVYAAqoZtO2e
	 E9zGW+kc9rivjZ58WpxrEFJf96Z9qTrnbBmBQy7jHMKpgcKolcxeCk0s22yxaTw8763U5
	 c8ulsaACse2+yzKzU/gAclLshy+OkX+FnvduRRVCuaDO8RxS/1lqH2mV1ZGyGOZRKOl/b
	 7OrDvuqBTTdXklsp26WiU4ypBf6BoJb0X0k2lon551/nyWtfqTc1Z4wCdpQIIaeu8KQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797154241;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9/3jV59SJhqoXySuc+BN1naV3AXRP+SWg04H2DLxWIY=;
	b=smYKXZRbtc+WKyr2IQk4cdVisOXnQaMjwzPIAtCJOAauKws/VG9o5Nw9BgfqhOvolgy9
	 LQWY0LHlOtTkHAXrdJ6+7s+96lAt8pjTRnMaJvLhOzxCmEaxBrUMGXyPGmoY004kfo2zu
	 rjrwx2sXi/7YeCjUrb5y8+3cswN19nlUNumXz5y50fD/0QInXUdIZLFvfTFiVMjHmY9+w
	 WnY/DB/hM8WJKha0CM0lV7zPauOcv3eWVuslHkMixpg5cDdw+EpnVbXPnU1+rQi988c1I
	 TD1DGO+vt9OetnnjR9onLHHH+SUXs46Yv5FmKe93ucx85Ejfx6R2Bhky32v9Mg0UpYg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CtB4FEUl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=krdXZZAb;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BED5606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:30:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6BED5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CtB4FEUl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=krdXZZAb
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCKVwdD734213
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:30:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9/3jV59SJhqoXySuc+BN1naV3AXRP+SWg04H2DLxWIY=; b=CtB4FEUlAN0EAtes
	Ig3iDoqL9qag/9/lzQ1WuZgd4Kd15UQk2yEcpWt01QmPqDI4RwUY3Hcc5FTaNyy5
	gfSp4NscqslrGmNbIpi2jRuODaDsR5+suTsu+bcXWQX+azGLJs3dEXie1+aTSKWO
	vYu+mT16KtUwQeOhUWmx83LQXkUkAkXMogmv3dxylLB1WCad+TQP9Iq6+QTWYWUl
	qX6TS+ix+58ttByc6MlJZTYHVek3FLvN0dzCLPB8UxLXV2VIJG2c1irJ8TEXZCrV
	9nPgtUr/+iiFwb1GBS3/7AdiwM1iRXGq2sX/JTjpozzWXDpK322y6PWB3gh8iEsA
	+2nTIQ==
Received: from mail-ot1-f71.google.com (mail-ot1-f71.google.com [209.85.210.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykt2d2w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 09:30:39 +0000 (GMT)
Received: by mail-ot1-f71.google.com with SMTP id 46e09a7af769-863475627f7so2799268a34.0
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 01:30:39 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797154239; cv=none;
        d=google.com; s=arc-20260327;
        b=MNVto2C7BUJuRSufc5AFXwNDIF8x4Yydivu4aewsnNSCuoOici111acatF2vfTLoEN
         NINM4QQPCywcT6P/js2lXxfZRZBNDzUst/BSwWW+/DegAQgzoJy0IV7eYLWfG+JZ0IxI
         kutAzQX+wyLD+laLYZKN6gH+CGJMdXr2K1BkP3yn6KGSBwoWGFgXY89aOeRGafDxzgEb
         ndBP2cMDi8HleAKxlhDMh9EkaQJKYeDyal7FLUxbgz4j1jgsngCl039fnZeJ4jY7z385
         lJ7Zdl1cO4a2rxspypbUPIQsXavYkXvkjNCuGX6eOQ2CthyZRG+Ebo0IXtcU6ZIe4DM4
         88ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9/3jV59SJhqoXySuc+BN1naV3AXRP+SWg04H2DLxWIY=;
        fh=yxiJg9S7y1oiQhHbkSdwq8/0vyZJkyejP95tjkOTX5s=;
        b=I+lRtUJMNzaHhk3EXMd63pMgLuxaPXjO5ya96Z+FkE5pPQB/O74Qy9Ml+SkvKdfQzf
         uYNUU63k17Cq8ZpxY5n+S1+T+dgsemxX49nKkSDaQvQhdfPix8UEMaj+tXdgQUKjEsyd
         jrDBk2w2unnkq5WqOlda3o5qPLYFaqZSAnfaBOJ5uC1Z6ZsedL+wgSaJ+zv55Wqc6S91
         HsrQtbhwHVsnkR4BxSI/wDK1a8zrz0UoJ2XQFRn+I63mI3+kAt9FWe55DmO1JhI1HbNP
         Iqx0xhtcOHxy2Wf119Znmg11tm3QWKpbIfnyo0Rhzfi2yH8xUuUSLP9KA0QLXxLuG97k
         7+Sg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797154239; x=1797759039; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9/3jV59SJhqoXySuc+BN1naV3AXRP+SWg04H2DLxWIY=;
        b=krdXZZAbPwbVv9zuB5A1IQCL9bL0WdysAPBbHoDRfBtQZaULtbbNcVyeOpRxggqRua
         7uaUDaVoDZKOlTTyJvkEv6nRrg7L1Lomm0f7kSBoED8NSnoRFCBU529FMsfoP2C2Hqhi
         6S6T3LyD15VijbleOqWZSC18dBDlwD9B3Uvp2z1psOE+n57vYyfUvz5SfkM6UuCDT9RW
         w1Kofr8akwwgY499UaJSKmGfrWNjlgZaQq08EAiVWKe7K/OFsKBht0N810hvE2gpu+jX
         qc5qFGw6VyrkzgpWwgtMYvXsfvSDIaumarkR331GPQzo/lcrsC5mfGfHf/CLyL8Kpume
         fAhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797154239; x=1797759039;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9/3jV59SJhqoXySuc+BN1naV3AXRP+SWg04H2DLxWIY=;
        b=SgbpJXeGy5TyVGDWBegKThfxE2ZiO8ljhPhDOo4AKIIKjMGvsLZR8pmzAGgktL1aFY
         1gp3l2ZAONcAV65lxdl0zmaWY97Cw310bQwKslGapkRGs00P9gcpSMWfSkH0r8nndZPj
         EhQxTO5XFW1CBWkuAvkSlVCyQGy4mga+3TnN5wmi+kRP+GrgHBs2XH9QHqBYWfEnDYSm
         7poPSrexRSp3WE8nOdLIDJyekxdWVqyo/RPg/oczv+x2bW1jPbQVp+gBK9xLMKkvcYWX
         k9FIA4TwIhcr7f5RkE+uZ6ZWf2UQEiclNpsWrOuogEqk7r+UY30sCdoU8TqBFM+fI9HH
         2FYQ==
X-Forwarded-Encrypted: i=1; AL+hErFhYFp7VeLmIagGNRcnE5IkGOdNPGwy5TRFsImzoZnQzjNsRh0z9NYpchMux9Pvfekg0WYIrwbEoRwkVyY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8K8A/PMO9CcqPo0LdAambO4ZyA6hiboOjIWaWCyXKpJMk3xF1F
	/geci71RCKcRcqSsOS+DIC/NOOyefeEl3lEI3elkhJFXTVH1VO7djXMOBlZeM7zABeOAD38VWrB
	NI3wGQ76vngtaQNu+mkEinKUJID92rvsSQUO3XdNge1AQllqAVI183uhjOhuEpWO6Qdsyo2eFxX
	fhsKNN/WpPsGhe4Ce9PlL+hbDWlp960JiztyOLGcIcPA==
X-Gm-Gg: AZFdTZf6NRaNdsH2LlPWJm2hj2Ti80G36BTNVaEF47WgU/yBj2oLsOxmY5SIFuy9Xvx
	NmwLIe1iqEVIAj+vBM/IRcIcN3l37l3V3t9Omn132SeoMoMFM5YgYaf5j+66fUHtkuz1DY2GzzD
	Z2Z0aWAAjHx+mGbETrAcKpZN56F31kKrkvfO4InjH/CtCDkhzP3DwI+XRRb06rmtlKq5GuMzXPZ
	pGPI1MjB19LCYSGPkPmvgBE3O2TOgHYHc83iUrlRk3z1DfMq1TmE6yNRSeSdls+1atTp99FpQQ9
	X7sRUE+3Hc6AIjn0nrq20CkfgS/3hgqqr6w6tRg=
X-Received: by 2002:a05:6808:c1b9:b0:576:1161:cfeb with SMTP id 5614622812f47-57fedd1e135mr4161547b6e.66.1797154238785;
        Sun, 13 Dec 2026 01:30:38 -0800 (PST)
X-Received: by 2002:a05:6808:c1b9:b0:576:1161:cfeb with SMTP id
 5614622812f47-57fedd1e135mr4161527b6e.66.1797154238404; Sun, 13 Dec 2026
 01:30:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261105-camss-fix-dma-v1-1-74e9ec56e518@oss.qualcomm.com>
 <03d17da3-a7b3-4945-b5b6-fe7f65f6187c@ixit.cz> <2827be3a-e506-4b86-83f1-41a0369db5c6@linaro.org>
In-Reply-To: <2827be3a-e506-4b86-83f1-41a0369db5c6@linaro.org>
From: Loic Poulain <loic.poulain@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 10:30:26 +0100
X-Gm-Features: Aa3M54p14iLGLXklkgv0xuNpdKSb6_Wt6tvPpffz-Pzl8Wlyk3BhpxNo3QNGoyA
Message-ID: <CAFEp6-3++EhtcvF2w-7tbjCiiURaU1HVDLf_ZQq7S-xW_gisWA@mail.gmail.com>
Subject: Re: [PATCH] media: qcom: camss: Use contiguous DMA buffers
To: "Bryan O'Donoghue" <bryan.odonoghue@linaro.org>
Cc: David Heidelberg <david@ixit.cz>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Hans Verkuil <hverkuil@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Allan Siriani <allan@fatecpompeia.edu.br>,
        phone-devel <phone-devel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Zs14uN7G c=1 sm=1 tr=0 ts=6b1e65bf cx=c_pps
 a=OI0sxtj7PyCX9F1bxD/puw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=KKAkSRfTAAAA:8
 a=EUspDBNiAAAA:8 a=R-VElGCreOk-GbRkLUYA:9 a=QEXdDO2ut3YA:10
 a=Z1Yy7GAxqfX1iEi80vsk:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDAzNyBTYWx0ZWRfX6nRP3Q2OZMNl
 x1iY4ZDkhWOQGkaLx+cr+oL7OhuGIysCCi8FEBdrMEmLdpz0v//vhe1mnL3jtQKXH1BL6jqcKy7
 xt3UXXwv1U9sGF7kjhuoZDkQ8qj3v2YxyW+1aAjkahZknt0hDjiTYX3RQxUmhmX1mFAdqzEbtVG
 rCZ7jTD6ODab5Ly864KwWSKTG+dquC2Np+3LPVERdxRBlMGme5AlCr6vJLuGsvAkWMJqC/X1QHB
 75jeOC4H0Xy3HqIYjPwswBDW6c3dDEVibc3UcFuqhd2wsIVeHgXAMiPTEcvqd2hymW+30dshHNu
 LhwDyijKnxPNIVOJ3KmnedXeisSLr1kcpsANT5SrfYkgjAs3iXnzS1gJ/MrlCTjWlYwH0CWnwsB
 3M/CkvbM3K3gQgVbXdR2pjNhscplXnmUcpB6p9pue8Kmqhp90c5AXgbkVvTcOSDSqJGQgBodeGY
 ICNbKNA6jKoR3iiVzfg==
X-Proofpoint-GUID: 9SvHYAOyZyI98txL4vj0ekYkXycnsB4b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDAzNyBTYWx0ZWRfXxfYrqCkrrwfv
 Hqk/eUOKMR6hXTNvqwjJaWmW8I2+W4RhNd0Ed6OxrGZIAGRDnm7z8nEZfa+JZAmbV5psAz+Mqia
 Y7RHmDMD/WUIqLuy4MRqAnoKi/w9+y0=
X-Proofpoint-ORIG-GUID: 9SvHYAOyZyI98txL4vj0ekYkXycnsB4b
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0 malwarescore=0
 priorityscore=1501 spamscore=0 bulkscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130037

Hi,

On Sun, Dec 13, 2026 at 2:16=E2=80=AFAM Bryan O'Donoghue
<bryan.odonoghue@linaro.org> wrote:
>
> On 12/12/2026 16:41, David Heidelberg wrote:
> >> Fixes: 0ac2586c410f ("media: camss: Add files which handle the video
> >> device nodes")
> >> Reported-by: Allan Siriani <allan@fatecpompeia.edu.br>
> >> Link: https://lore.kernel.org/all/20261104202313.72494-2-
> >> allan@fatecpompeia.edu.br/
> >> ---
> >> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> > Hi Loic,
> >
> > I'm afraid this commit made a slideshow from imx519 and imx363
> > (downstream code, thou still, not shiny ccs driver yet =F0=9F=99=82 ).
> >
> > --- LLM measurement and reasoning below ---
>
> Too much LLMing already not enough animal humps problem. Simple
> reversion is the wrong thing to do.
>
> "Sorry, Mr. Kim. You may be the Captain someday, but not today,"
>
> - Check the DT for the presence of iommu
> - Set flag if missing
> - Use contig ops if missing
> - Else use previous method

I found this nice/long thread, I think this matches what we want to
achieve: https://lore.kernel.org/all/20250102-b4-rkisp-noncoherent-v1-1-bba=
164f7132c@gmail.com/

Regards,
Loic
