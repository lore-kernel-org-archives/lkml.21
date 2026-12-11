Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985320;
	b=p6bl7gWSMGNLzzC6XDXhjfBy5Tz5tKd6MnKCPXAMmePfOcnzVxHqpvwWtc0fmIzWjUux
	 3xuRS0216R5QibW4Rx8FuhhxUjnCJEY0tQ7A+pszc8lqysAvBWGoZAFPtV3Ycq7neDlNp
	 sOLUXrtjb+ouDvlWPaSBXoagl8BIgey2JsUFL6OK08ckfq933ADsxx+ty5t1ZzRKvt1lN
	 429d6hdm1Krz6e+zwxAiwzDyPhnP26luqRRB9j8AAbjjI/HuZgCLQL09hAZPJdjdPXn6H
	 F3Nww6m+efqr+57GnIQF1sn+Dt7GpAP1d6RXFxQDjuPptMQuIeQbBzNdHIxVii8T8Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=EF7vsyDSXWuyiyqpYBEhnO9CbYuSbEe6QjhkTzGeBpQ=;
	b=S+vQDdeHHrcMMPMK6lT/kX8cmiQxn5bWqb8hXnkGu2887e1LiATWX4jxerUcMcmwyxXL
	 XTiotKADWdLKibEWW3xKGtrYTy1klCR7VDUF20uzK8DEUNNlIOTmxM0XsNdSXC+Sc5uHd
	 O0Uti32bY+NhHooulTjjHF2x8wd+hCHTnMijKdP8CTAHZx4ZjX9DSXfKeYVFf3D/r8yks
	 AtvbtRrT7/jNBq6Fu7NeYg14RxmXBYKxZM+m3axw5gIlUh4/+Yybjnh4uM3FLtWz3BMj8
	 vedk4noN1fyGcI9wbkDXS3OhyJDw17FL23nVd5x/00QsY2j7jlkywaMcN+DYIF+GUwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L0iqDWfw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLvsuRs2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22D33606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22D33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=L0iqDWfw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RLvsuRs2
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pYtP2019707
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:35:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	EF7vsyDSXWuyiyqpYBEhnO9CbYuSbEe6QjhkTzGeBpQ=; b=L0iqDWfwtfk1FyUu
	xNdLPtQgqhZyL7AoPpovOjbkWv1XDVAG9HC7nRP9WFLJQ88xk+KbD60zcNuqscoS
	60zyAY1Z7kfkUJig3FBtLqCCDx/cMZc7hCdGLyZ+rDz5zqW2n9ZKSxrwUhK9mabY
	mLuzuNlUrCwo5YHfkoY8uyO38LdqcT0Fs13Y0nmX9W/3Z1iUoVR1r9tu88vkG+YS
	HPXmbgUo+xC1dFPbvMITIEADYPWV+kOXUeTUitjS53Day2zvhxa56eToP2H55bjG
	u0dpKPynkZhJKh6+23NIrJXvvZBe2J4fo77ib38e1+FB2ijKXofB4XmlLLRCPZnu
	TEHb9w==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1txfq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:35:19 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923d08a0c21so901516d6.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:35:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985318; x=1797590118; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EF7vsyDSXWuyiyqpYBEhnO9CbYuSbEe6QjhkTzGeBpQ=;
        b=RLvsuRs2xL/az9lWelqHy8G1cx1jfSLLpbcu4xqVVpwGf9pGmf4s/Or5m8+4u1TPmC
         Cttxhso4JziPRy43OjPV/TSrm7eSQZLmhlCak5c035wpJ8AyVS4+qOvP16JqSEbMHwzk
         cq7B6tcKr4m7v8Hq2hyhhofwvXEeX8756yyabE7pgIwXda4nvT3xtEBy4ePaV+JIkxXU
         OJAcra4+b+jVnA/GevivYchf8Ac6wzwW/GqiO0Xjqlf/uicTU2UKQAXU/OhdGtZzjXrn
         A66e/J7IEAQ/389iFjLhjov4yv5FLPFbvLupQdfj9DlderQlL9FjDzMTC4dRUQiZ2WBV
         686A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985318; x=1797590118;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EF7vsyDSXWuyiyqpYBEhnO9CbYuSbEe6QjhkTzGeBpQ=;
        b=0+grwqxrOfo8pul/NyACZdOiE/CpGsNQTr7gZpKMA6OEJCf5i8+nz77amoOXosjlbF
         Azpi9M4MmrEDR737Ao8xVuE/5iK/we7OyGAx2Yvexm7ZGWrUPe15cvjwdyZiBePihMa7
         A/E4TrGtabMmhnSn4y2kVyPa6W9s6cJpUPxYcF5Qu7kkuPLroCqlr3Upzl3tkWF3kUEC
         KzDdP4vRtOdWD5mlOkKt49UoHEoDOXpbtHpNlWygGQBRWoajPJjA9bq7MiyP6NHDf8wb
         ia+ryAYT588lSkvOgIpjLnrxwGHNDA5V1NzqBwWqsUJLFgoQhcbddX9mm7H+5QhVgGDd
         Gm1g==
X-Forwarded-Encrypted: i=1; AL+hErGR/PsjLIIpMvVtRXcIBGeH1EFC7eWRr7JIS3AYgrqG9m3HSkWCubwlcRa61igH7pBTZOWfdncCPoRelOM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oHaHTi96feDFkxTmFXlI7VUM6KvcgkoSZWhcwADtDVJehAqsg
	LOTRXYkBUpJI0qmH8xb7DJaD4GkKroTEe4aYxkfRHZuiOz3IYe8++Ydj7teLY4VS96XnpgwxM4y
	7vBDafoPDm5qPjmiinM+tkxk6NUBmb281z3yKuFA/MwPXSBYbXVKMIQNaEwlnamKkJJQ=
X-Gm-Gg: AZFdTZe+4B+T3uFZ2asWPBd8tpxel5Wq/rfIaWRFZW+ykGwwNV0qTFYKNSygt4um+nF
	Ob22gu2UqYZfkNTtR/RJufcDv9Wa8Q1KrTDZ/En6S7ZHTK+P3MrtcZxMWaEpurNoVsJEWcedeAE
	rHDwt1HI6REs2Ag9OoQ7K8aSr30LwlGGYH3oS1bY3qT6h5wsKzCq3uRme4SHKd7uo5REMRGKEQu
	DQyfHBotkARroisV73lRDfn4AEZYFWffLs6ZLlECjbJ4enxxOOqrRXzlRXwoIns6zizOJn2J1cc
	qf6KHUD0GDmkdLorkaZitCzGtCm4bL2K4kBa8WpweWFPlw9A6TuuUO804MFe92RLPROXzoeqDXh
	9WvmoJvLVFwT77io+J/Ldr3tOmVyRUSezA/IcJKV3B6d2arKEzGMY70gGrQWZdHlrXA6aCaU=
X-Received: by 2002:ad4:5c63:0:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-923e5743715mr41995076d6.5.1796985318339;
        Fri, 11 Dec 2026 02:35:18 -0800 (PST)
X-Received: by 2002:ad4:5c63:0:b0:921:f3fe:2536 with SMTP id 6a1803df08f44-923e5743715mr41994666d6.5.1796985317890;
        Fri, 11 Dec 2026 02:35:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0985528sm65548766b.44.2026.12.11.02.35.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 02:35:17 -0800 (PST)
Message-ID: <baa0c715-db59-4eb9-bc03-84cfd8a06a76@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:35:15 +0100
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
Subject: Re: [PATCH v6 1/3] dt-bindings: display: msm: mdss-common: describe
 additional block resets
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
References: <20261202090933.3989092-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261202090933.3989092-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202090933.3989092-2-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX7LMOOgr8C3z3
 c/HwW3ooQq5+dy7TU7neBAMLwM4NDMsAPfPN8ZCejqG6pxseJ1CgJfm05GFljaPEDSyekcqdnIy
 QTU5YDw/dK2I8AEqJC5R0Haax0MiRTv/kYrzwW8j/v3LvVZO8eWmoZ40OV63fc5Ld3JwhISVmm0
 re6HJt3chLQrM6/NmbASgvAZTBc4y4x92mAQAJ3wldtIJ38b4wsqJ4xZxC0+d/20gJgemj/z9c6
 t2czBPnSBTMUUt1+kvEWYIbiANDxVUXypVRqfeAYz92YHKYDn4T4HDtaiyMugEx/pTDXmgJruTH
 P9aGyy4MBtL5BaM/mTFx0/LYNcyMNJ5AQAmhQIXLgzHjYgO8MPIt02wb+kmJTtbhR2FtTy4L1Mk
 AZS91weHfb3Re1hnTDCPFt2TQepjUg7MUU+GhItbCV4LJAgEJA4Zha1h9z32OPPPz78rgt1LJIv
 Ns9AdCGUm7y4e3OiPbQ==
X-Proofpoint-GUID: ANSW81fkqV4lunmlARg36W1uq0Q29__y
X-Proofpoint-ORIG-GUID: ANSW81fkqV4lunmlARg36W1uq0Q29__y
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MSBTYWx0ZWRfX7MXshYZ+GTiM
 ASymZSpE2JbV2nPaOD/60gNq463i/UZlQ96COvmvuYYT01O0TSsR8eXuNu+RHZfTfKXCFAWFnch
 yXkSBGl866PmWuU+cwuL1Uk2I43d+IE=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1bd1e7 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=pmH0eLSRch3y0TGSWkgA:9 a=QEXdDO2ut3YA:10 a=1HOtulTD9v-eNWfpl4qZ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110041

On 12/2/26 10:09 AM, Qianhui Xu wrote:
> Some platforms provide more than one reset for the MDSS hardware block.
> On SM8750 the display clock controller exposes a second one,
> DISP_CC_MDSS_CORE_INT2_BCR, which belongs to the second MDSS core domain
> that dispcc describes with its own GDSC (mdss_int2_gdsc) and its own
> clock family (disp_cc_mdss_mdp1_clk, disp_cc_mdss_ahb1_clk, ...).
> 
> Allow the resets property to list one or two resets, keeping the MDSS
> core reset as the first entry so that existing device trees describing
> a single reset remain valid.
> 
> Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
> ---
>  .../devicetree/bindings/display/msm/mdss-common.yaml          | 4 +++-
>  .../devicetree/bindings/display/msm/qcom,sm8750-mdss.yaml     | 3 ++-
>  2 files changed, 5 insertions(+), 2 deletions(-)
> 
> diff --git a/Documentation/devicetree/bindings/display/msm/mdss-common.yaml b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> index c6305a6e03346..51ef4cc74e818 100644
> --- a/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> +++ b/Documentation/devicetree/bindings/display/msm/mdss-common.yaml
> @@ -84,8 +84,10 @@ properties:
>            - const: cpu-cfg
>  
>    resets:
> +    minItems: 1
>      items:
> -      - description: MDSS_CORE reset
> +      - description: MDSS core reset
> +      - description: MDSS core INT2 interrupt controller reset

I'm not sure the INT here means 'interrupt controller'.. Dmitry?

Konrad
