Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421689;
	b=k6brOuI8Nr+Gl2rJknEGmtmNe+wVsW9oRak+YtOq79Iff+h1lL72/SRH2ZB5yDObX97x
	 FWiaBG1Mf+VU3Pp7y7OnmjAuU/RfQVEfptrgnG3WA4R8iQcAU7FTHsR0LV6tTK67zAxwO
	 dtDfNCA+AoxksIDPkEkLYtH4C71oHk8/mr4Fuq/oPyr9c/c64tlVGfwpyfCfjOK9cHCYQ
	 N0ce40aaWXXbeaZgPnZLj0wRtszjabLbZ2xnfIXwvW30AcMluRGIMkF2h2MeROuO9BScV
	 aC+a2LL/GEfj79dDEp8jOf6Y5gaEgUVFFqhr/wKhxo+CHNaxSrmwJ6/xJsWuX7K4jcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421689;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=;
	b=4LTaWi7dAuw9avhR+kwkacOhRabwdO4z2pwfZNehlH6CkbnA82ckQipeOdFoO0XhKiHM
	 0BmPK1WmdY854FOLZwIYok1+RUt2Q+9mq3NeGMHajVvdo6xnPvyzDv476b05k4NcjLmAi
	 WU4GsPW7ZiNkJEYzcr6ZyedTBIZkkI792QjFk1N4ohahydPCAo/FavO9ltHVdgmvNngjx
	 ODG1kLmEI4BoTAo5yDBbcdJJSnP8QjiVFSMkvXVLswweUyWz7nyngV3fiT9h6MXlZZUOv
	 ryYXQJvFhs5htjBG4BDA9rTwGVvBrsUrfcLVIJy7a/ny+bHP9MCKSgIjK68IGh/5Irg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZZclCSZn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iYtZnVj8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABEA6606A324
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABEA6606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZZclCSZn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iYtZnVj8
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBcH7t900897
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:48:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=; b=ZZclCSZnN7fa98Pf
	ZjhqVJv5v9oUM6W4PTB6UNjQAUCAvg9iaRzqhSlzlMowfuN4M38RePuMyo0CVQ+Y
	+4TmTwPIiHj7qxfGuRJMkVCRUFbwCT9npf+oCvvqb3RJilb6HY1YeBwuPMtxDye0
	aa0Y/e+dJ9zS0B3WgMeTeMw1YKnsMdOoE0Tcn76Nq3iAfBDzbwbD1G4iYeU66DuL
	vK7e1nTDBIGMLfRX7Z+BnaBpf5BfXkO4ssWKAXKNTL4zlDm2+foJdx6qtThuMXIO
	WEpzGNfE15JYQ5JWhTi5e0nej8ctoja/5qkQyp1hCXG62tu/0MEKYxptFRjay7XN
	kd+M1g==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1sn37-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 11:48:07 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-56033a7dc23so2297741cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797421687; x=1798026487; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=;
        b=iYtZnVj8003mykADjWg3xxsf3oqTnC2f1lHRnXMTbSkuFqCO/hJbit0MdILhZqXxQZ
         AZPvN42NL2NHgb3hFIpFt3uX9db3cQFORZRxIGgl5aif4sizSViBVbE7gokDv4fOt+FC
         ltrQjZJYac5qlLizaLwU+t5zr3KRu+3miEKH4CqbfLNTwoE+CKl5eqPQgQpXBYZ5SLsP
         OfNZ+8XC2zLVclYF/00gnTRIH+WuEbDqulN3ku5wu4O/88BGQSo75i6pW7CZG/RrmXWv
         m1Pfxt0Krm8NkcY7YzkXqgB6W+8YzfyXEaLmUe3n0r4QCj0Xv5kf1/jsKL7THKeF7smq
         I7qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797421687; x=1798026487;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p2MRL81xe1fchMnvU8LJFEYakLCaYe8L6d19VdtTE2I=;
        b=zJj2zejFswd7bupb+kxqNKdkuYK7lss45xAhqkfELfHI67mKZ/eeIlSwUtU5AUZhA9
         7RHdXKTgzX3AWRMqwHnURSnTZ9nUYE+lhpE/to5xEjg3znKPAzpFYuBzCIyGOD9Hamhm
         ot6T31VJ1HGjLgXBG9XxP9Ue9+FgvDKu7iRprPxTxin/JjbPcLpeeLJg/VBoJs1eH9gT
         /VyCS1gh8SmIcZ7UO8LfagKzV30lfhS18DwMCGFhPTsOFDyw+QRUwLUh8T5hBsLQS1i9
         QND9aMHBrvfDsnO4MrUEgN52lhFaOWTGyVryK+y4ynAr6MdD1TB8lczn79CZiuXPMYMI
         netQ==
X-Forwarded-Encrypted: i=1; AL+hErFelJ9Bs0RXc+oLu0tOcBoF44XuZYDkKWzBJ2qqemoW0bAHD7jiWHqgf4ijuOXTr0L9nAXqm9NtazZJ8Kw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXYqS3HkF4/MZOBkcDt2dxg4wLIBOl8tcfg5njbgT3y7NDMc7l
	BpWUnmAW//o/yNM+OX5NClTk6uufGSbxZxL3IqM4PEw2K6yl90us9vdPG/ncCIf3SBAWteHeULI
	S1k1xfVsov8ufJMcvwqJOEmNOvQ6CK04Lj5/iAfNUV52jN3OwaaoGJgjkDxgm4FgAHB0=
X-Gm-Gg: AZFdTZceGjMmIjxf+uc4vPVgRJHwm8j91Cw66AGwKoMG8etZ1kcWazeR/3j39sWa8OZ
	w2hahiL3EBAwesRYp7/7B+hEZI5ie0ibeM68bdsAkHmyGkxumZPnRMNjwWW/p/QrgL8tQwN24kG
	eXQR693KhidWidLr1jtVuzX/y2iDNJnzdS5nHrT8uCAcumHbRgo5LFU9RBXJZHdNGqitqr5gRBf
	zVZZuQ9eVWwZhZROp4zM2bNrUPg844Adgtcf7DD5vTqMpge9zLLEByc0gp4pg88iYPQO9yR3NtC
	o52+PLJQbfPP+SnmT1bswuq1F8kG/QQRphIG4dMus9UOjb4e5N9te2jLdzZrD8g2QYBO4qv5+ZN
	dtgQ7CRPk1i8AcK9QclAkIup5XXOa7E0eODTDrca38zat1/P6iAnki1I8SzDHAvN+KFcODsnqVa
	i3yI5Ruw==
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr55039921cf.5.1797421686929;
        Wed, 16 Dec 2026 03:48:06 -0800 (PST)
X-Received: by 2002:a05:622a:8c6:b0:55c:2657:9cb8 with SMTP id d75a77b69052e-5603de02fa0mr55039341cf.5.1797421686346;
        Wed, 16 Dec 2026 03:48:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae31csm73179466b.12.2026.12.16.03.48.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:48:05 -0800 (PST)
Message-ID: <66b06433-3463-4630-af91-db5ec9cc4bd4@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:48:03 +0100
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
Subject: Re: [PATCH v2 07/10] media: qcom: cam-icc: add the SA8775P data
To: Atanas Filipov <atanas.filipov@oss.qualcomm.com>, djakov@kernel.org,
        bod@kernel.org, linux-pm@vger.kernel.org, linux-media@vger.kernel.org
Cc: mchehab@kernel.org, andersson@kernel.org, konradybcio@kernel.org,
        abelvesa@kernel.org, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, loic.poulain@oss.qualcomm.com,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Prashant Shrotriya <pshrotri@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>
References: <20261204075339.4077387-1-atanas.filipov@oss.qualcomm.com>
 <20261204075339.4077387-8-atanas.filipov@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261204075339.4077387-8-atanas.filipov@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX1HPVsylutb2A
 2x7Yw+tzkML/zUiTJck1vGrQiXnvkIWitmfriUsN+uSu79VbyHhSHGGFkr7h/IOBB5Ncq77BxHk
 A5jtJ+et/68a1lVqvNpldYnhuXGPjKhbUBwF8cQOUBFPEngoc4VLNIBp8mJ7FjAGCVYzL/TJCOi
 Bs/hhAgIstQUQjHjxFaYTnX9G8TiopaCQW84JaNqHW2SDb0QJuotN0qXl2pTjc5Jz6x2z0rnKC/
 G+1BcfsDhVOK15/ziGkC6jl5s8gMN2n9/UKTwiH+7SGvSE15un9pTzozSG8oRBVZafhIbOi2zVP
 SIXJo2daa+bNhATfLK5f7IYO5z6HibXgVPPHbl7oWxNhvjabS3n2YSMJzZK/lWte2b4RjRANj1V
 oGhGrKmt3g4e9PFacLTcFamIJlQvrl8aRZPyH2AJ/TOyUWp7xCv8r2NRVdR28rXc8GVvjh025hH
 +xsIv9vThXULrFkly1Q==
X-Proofpoint-ORIG-GUID: c4Fp1lH9QDDETpfizzYOHK06XxCJjhyV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NiBTYWx0ZWRfX78Jp74AMcm0U
 /3hNPaZB6xqTMoiVZuV8aCrHkyU1yGcGc2C98DPfQ4l4hTdtJikYLRagHXEqIKBZAJhNvR5utZI
 WbvWMyUaO6flkX2ELNpF140F67/LypA=
X-Proofpoint-GUID: c4Fp1lH9QDDETpfizzYOHK06XxCJjhyV
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b227a77 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=QK44UmQ26xBUvoXE8iQA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160046

On 12/4/26 8:53 AM, Atanas Filipov wrote:
> Add the SA8775P camera NoC nodes, MMCX and MXC rails, static QoS
> settings and error interrupt sources. The port list, the rail levels
> and the QoS values are taken from the downstream camera driver of this
> SoC.

[...]


> +#define SA8775P_RT0		0x6200
> +#define SA8775P_RT1		0x6400
> +#define SA8775P_RT2		0x6600
> +#define SA8775P_NRT0		0x5c00
> +#define SA8775P_NRT1		0x5e00
> +#define SA8775P_NRT2		0x6000

I think it makes more sense to keep them sorted by address

Let's also match the names - 0x5e00 is NRT_1_NIU_SWID etc.

Konrad
