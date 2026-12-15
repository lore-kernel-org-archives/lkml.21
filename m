Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348370;
	b=yh3/p4T+zldF6y+dXygETFQhCYBrl5dSGTbC7TiJVGR58wNYsXCNsk0QyPkpRmqC4E9u
	 TyCP4c5NYsnqgMGhGmpytG7knZsHL4t0tnEjtwPSsmrY85Kd9aWPluduYYSyuvVY1H+tr
	 B2KvR9Ay7Recil8udJ7YtWx/U5efwb+oNKGUyRfXkSaPWUYzxayKFRDX2wPDDAPIzh7O2
	 zeRWmQx628scmDTQNL24Rcc44uAN3i201mz6Rwxav7mw/1ZUisVbgqXvgH3F5/V8NQmaG
	 9bWaAuJWZKwhhewR5D68sP9gc7pZhkUXB2Wwiz1icivDUtKWUNOGxTaZ/690J0sAkQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348370;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
	b=tdBx9C+JnMgU3tX08ftr8IZfFsE3lxheXsMbnPAwu+hwR7iYcpajXpyabdsozY4dv1te
	 wAmmH8RCRnil5vqIyG3SOtriNn/dnMkOXMiRX63VeZ/y0FW+/ML0HlPT4+koWYE+GVXL7
	 VEORHw3fILurQnm6fgnro70RscMqPlzNXmJq7WdVPV3vYfEBRqWs4LUNcX43JdK9Zdae5
	 guXd4uY3pRVIjunqfrXN6jp6OnOub2RVW15KOREiQTE/9TOp98oTWHNS77sYrUXVfnlM5
	 wKjPrQlIUV7OGmLQmlxZVR8iL8FbrUx7gEkJ+XQ06uFM+QzaKq8fe4l65uG15WyJb7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYuZIYXm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IT2wqEZF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4ACC606A324
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:26:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4ACC606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lYuZIYXm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IT2wqEZF
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD15TR3191582
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:26:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=; b=lYuZIYXm9bGTCUL2
	lCTMbMFgPFDfv+rBxtvp5lOsSC8arSgFru2iqa98ZO275Nd+zy093A1aXttenzm0
	EuzhTSBOIMZh0hqrBJIU5ALAirHC2JSXqsQOOWyLCHKStZT6sgHcrZd+962+lgPE
	rgCQVOCpgxgU4zoScQqTh/T2rUnaYrO6ktgL5+3is009Ws1itQUkQZtpEoQCOgrs
	kbj1kFqYr2ZPesVi9Ml3MK8Wq/QHIWZ/vAXK/w8A9uvp094PUW141MG2363u7jcw
	nVI0kJETjDJ2FgPvWWH31yhUIk5yTGrbMaGyn/dwY3wXMcbGBO298A/cL6Vzla2/
	v1KOLQ==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e239v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:26:09 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-864da3bbac9so35889a34.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797348368; x=1797953168; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
        b=IT2wqEZFTHGmYmvu/G1GpGlIxlQ6K8xCRuoQdhgO5pQQwFu3kKL7BkOssG5+yt1rZE
         4iTm+TpeIE491Z3MYY6Br3FDFla7WHLYWmsP9cPxUdduLTXahq95NZDwNUlW8OVagC7p
         sNN60fGHc/gmihPf3MmpVlRALbfmvqb8GOQq1HWEWduYM91odpmO36Y3FhOjtQRFef3+
         94pOxOvofaycY0EUCmSx8cvvtlPHPj03R0miaI9mCCKi5+pxVTmeg9uRaUM0ry61MtXK
         rSgUxpqHqqhHthE8UXfBHl8Qs1SsSEwN8JeI3ZpN96BVLnMyomHpiZqgpFmWUmSuNsd2
         eKRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797348368; x=1797953168;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJzHVocfHmToBz8Nzz+zcVYpd6fnrT3WWrwIH1KULiM=;
        b=uKcw7rCVclgev+sdJocLGH8Bi0GpvagFihHB307yrJJOlHxpZY9k8EwEObYTiX6y6C
         oTGocY5Q2rv4Csb9BpoNqoRIuVOk4P45VEK41X6d8sl+PhlMkUSVtWXIm0KtwJw6/RnI
         sOZgl2GFDd9UDJoI/q3oKS3r5fTbdIBhm3WaaRf7EAsc57lEv8Tdtguw/DxpKayyso+A
         rSLJjqLqC38bApRn84pHQVmYb8AubrEISleFMXwiLCnBakHNymUqIESzmku8H90PxR7x
         Pp5bfG9ZmGp2yprlDaBBM1xN6qGQkYDZZoowFRZBM+QzQluQo3Jkq/X5WCa47amaoG9u
         CUUw==
X-Forwarded-Encrypted: i=1; AL+hErF9zqo5X4w0TL55ronLL+wl0ojtKTxjs6RywmRj++oXKSL159UTjqOC+y+qGllHqTSIvEF71umqOaFut+g=@vger.kernel.org
X-Gm-Message-State: AB4q+uECKa5+5p09TInMprOdOeyjbIdCR94lFZcX64ddUizwoQGJi0g3
	WzyIzyNPzmKE6AIqnPhC7NcNuyQyj1nDT/sHfj6giF0ewJH+FKbFFKgqU1iMo8vYLZjFSFtMsZ/
	53PUdxNAt9x2nTPIBWh2EcRvs8bU7zGJeAGM/ppT4xok9hXGGNv6e+Pnv8PTLgHl4Egc=
X-Gm-Gg: AZFdTZcKjuY/3W6MoFvhz20dmCHGj9d1Z5CnE7brUWDZLn0Yi/AqHn35b//q6nRzpFd
	9IwU0PdVozeGYcZIPZenRnf2aXzFQCtzpfr1NYgdACaWaUpOtbYMYw9D+9MGn4lc1TvA9mfGUR4
	CnjFPt8GIe1btEN581YeTpTreRsV8T/bWCojcwtGRk5L9gvyAMNBjoi5yVaVtwAuDLPtrhg1GWu
	0rYhpka9g9ZJjN5dOeSqA4R3mVsYmZKBNnGMbENuoGX6vbLSh8DBNhuobf4XtPz5T34PzCNIDR8
	GWy2HCCU2oQFGBS5ZBk/CeO9ylrVAY4msnI1fqbj86U+P99r9ojsUYhjRmDWqZjnan3gSCA4ljq
	o/LzSFa2sB8sMJt8xRr9xEWlw6fjET+/gtvSJaWnvuAaNWDuVWc/akRRxIqXC1UEtC8+dh3w=
X-Received: by 2002:a05:6830:67c8:b0:805:98ae:2160 with SMTP id 46e09a7af769-8657412ce6fmr3681169a34.2.1797348368210;
        Tue, 15 Dec 2026 07:26:08 -0800 (PST)
X-Received: by 2002:a05:6830:67c8:b0:805:98ae:2160 with SMTP id 46e09a7af769-8657412ce6fmr3681086a34.2.1797348367550;
        Tue, 15 Dec 2026 07:26:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d477fsm72529466b.72.2026.12.15.07.26.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:26:06 -0800 (PST)
Message-ID: <6a648dee-560b-4a37-b45b-8fdb6351f562@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:26:02 +0100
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
Subject: Re: [PATCH v2 13/17] arm64: dts: qcom: hawi: Add GPU cooling
To: Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>,
        Haritha S K <haritha.k@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-13-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-13-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfX8/IdrJdwtaP7
 SkQC7lx+7yOL2pRKYIZ4CRjFNITuXHvzG+pleDHPjzXdTpppib6h4PUgNdT4WTOaI4mYTzc6f1v
 AQlQnGjdC4EirdFLaUu0r56mQKmDfDY=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b215c11 cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=3W1yRxDTcY_M_aWfLUwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-ORIG-GUID: 5CPi_-IUy8ogUz5nfLmM33C0YlyBTryO
X-Proofpoint-GUID: 5CPi_-IUy8ogUz5nfLmM33C0YlyBTryO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MSBTYWx0ZWRfXwptv6N+xJ5ZA
 auLrsX97RUs8w9IWDyXf96D4iov3VKPO6B/ILY7JrakeL/CUhjZbV+6A+sEAJ6DbR6tla9tEbT7
 NeB0ZVXAynB7sb2aUvjgCjUB9IAsmE8JkYGIGeIqghyBSBhvsuajkxjx0gNY8TJHQ/p858e6Np4
 aHy1XVM+JYAGoD5Btrz4xXVe/5jmDJSbc2g6bqmHUBW6ocvhTF+d9d04v4CvSDhEfUM9iInnb4k
 EDEtXpZGMxmT3tzRwm4C5hnFTR8xXyokBcMBoWVzl/TwSwpiSiiPeM5QqMRoVJKKv3owKDIyHm3
 HSA0SE65E+mvd/p41jxQIBRvqoCqjp+ALE8nU4VtR6YRf3eh3Z/OPmIMzBHP8YxhnJQmELdy3sj
 IYdeKKIVK/beQ4+ddgRlfw3axYandGmBxXrcIsVMGzMm0OPd3iWw1qfWtZfq4dgJYWNLDWdDnOp
 Yw9riI6VhThvWUCPmVg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150061

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> From: Haritha S K <haritha.k@oss.qualcomm.com>
> 
> Unlike the CPU, the GPU does not throttle its speed
> automatically when it reaches high temperatures.
> 
> Set up GPU cooling by throttling the GPU speed
> when reaching 105°C.
> 
> Introduce a passive polling delay to ensure more than one "passive"
> thermal point is considered when throttling the GPU thermal zones.
> 
> Signed-off-by: Haritha S K <haritha.k@oss.qualcomm.com>
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
