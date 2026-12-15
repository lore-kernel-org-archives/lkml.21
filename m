Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797346811;
	b=VcOTJYYN9A5c3n/5ek5kl7G6IuIRcOVFBgwJpj6FvtydrBbmu2FtlDwl/wVvHpAK9OXQ
	 Z9aKY7zaK35BZZk8AuuQdaPWhD4fHT54OxKCJRumZ9W+/VVJI6cVRq9Elg+RJ/bpDDDxF
	 uIC7zAw5dparH3vSKhELk9SHuByNUnYQooo1+bIpar+2qHPiJ1ScwUY8mL5zI30Zq4zA+
	 +ANoVL6QrJsdZBmOROcL37tOkEsIw6I/qTYYOpx91Ia7K5azEo1Cduj5oW5nbHI4JusKg
	 P8qHt08eXC+oDR+v9sLN7DK4Z01b480d+WwP56roiyIHCQKWBIvznv4t7Llqe5O3y3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797346811;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=deud6xrYGOZjB4kN/aj8xTu4r+mHzGdLkhJvDdrZMc8=;
	b=CTZDr+jAGQaPn//UqU3SW6wGn5i/QTu7Bw3sh7GyZxR4TROAW5dB+WMokYl2sJ4fxs19
	 aNC+2dFaX4em1E+ROZ1eALx7oGZCmBgVxF9XqSrDj5zJsfF7CNeITGDRrc3O2VxgJOWR6
	 uf2x1NQemSlyJ9w33SM/57a1PKIZ5y1jyEtj4BDcBi6dwQBIOy/f2Glt1N+4nt3P9w7Ev
	 n3o5XU+3nVm9EHEloHQ3xCfeLjzC26u9G77Q1CDoxpCc9LUOTLzOh5HDdaoVBdeeLcHIq
	 quGrF0P0/sxJjQzGeh72qTsGNPlmnomdDrWkVkbAexiVCsuCb3BXkLau/dKPFCu52dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dwOORGVS;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YfhwmlIJ;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 119E2606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:00:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 119E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dwOORGVS;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YfhwmlIJ
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1fvP867153
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	deud6xrYGOZjB4kN/aj8xTu4r+mHzGdLkhJvDdrZMc8=; b=dwOORGVSb3IXij6g
	eHSXoShHJQPzWs+pCqy2UjXelNcX63NgrvOhxTlQUKb/Al7cWgGQGZmkcyFz7Oqq
	PTcR8+xHuBy0BkecB1Cfm3AbcwDhG01UUa1KrPM9MskJS+AfK5oG3WBr9J3kR3lF
	vE/R/z4DndvcRJ+X8Pdk+nmaqTThJOJ2RyvqVRzKADElSxm/JFWzNPGyX01QITqm
	l7xzq5S8chwTPPSO/on7RlHoDIiKlqwXjGihKmWpN0PCrvH10Yy7FhBwhH+pyAde
	ULeatXmknhM9/EE9l+wqnd/whAbI0DwonGbCTCIe5j2ICiP3OZUcz9V8o8nG9qiz
	tQJw0A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0aefc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:00:10 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ece5baa1eso1002341cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 07:00:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797346809; x=1797951609; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=deud6xrYGOZjB4kN/aj8xTu4r+mHzGdLkhJvDdrZMc8=;
        b=YfhwmlIJrdEfspGg48kIvmUoDBcxV/Zp4rSyxoMhKkN7v13Quro07jZUAwSBy3IYZi
         xZWQ/4kV9xNnJ+Gazdp/JZSnflIBuipXr8jLcn6gxHIYyVSJpxRR3Q9tH1O/H6zfofsA
         LYsQtB9rVyxWgADAUuExY362gLeamLi7HXp+wNEnxn6JZFW9r1AFbPYBX4m4Ku+oahDw
         6jf1psm98Yr1OBqNDwUf6O1FfQkkdFI+jTlFS7xn77+alD77fn5wao2fGPxA6g5Y/xb6
         +vX5K24LyZGx5RjT+sFf39YQNKilt15hVVEgKm6A95jhH4c/Hpk1ItFWi9QKI2kYDUKG
         iEew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797346809; x=1797951609;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=deud6xrYGOZjB4kN/aj8xTu4r+mHzGdLkhJvDdrZMc8=;
        b=J7tm6w9ITM60dc8jeH8LLbBqvTawq17a/Pdxs0R/GumiG2sKIOcjD5MWa6/g5R6Wk0
         vM9E3V+1ZywPdn0fC303endbxOwUptOPocPep2zUEXzr7ArRXDGDUbButpTxZNQVS3sF
         jCjLb3F52zTBqNbW6q+lWWppbvKIlIY+84j34+LWmUqgzcxDQ5XpwZd0DRbM8jCbxnG6
         D+ULbeBaUXxrx7pTIsgDR5vWN8o2nd0vbdWN32W+4EEbg2bzqDuMIgkOBn3Z4HYlqf/7
         O2TeNVaAd7+iqivWP6eprSf1oT/zUWfvWoxScl3d5cBj6ogJXcHLuUfliQYjiSGVQyFx
         tWKA==
X-Forwarded-Encrypted: i=1; AL+hErGG0spSK/29DfK3Uaj2SUfGouCCu4XBRizF2mdgJ8YCj8VIcSlSOTNzwBP9UsftFMQQbw2voAdWef2zVpc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGgz6Wj5wWmVUcCt6G4RFgJprc/AadgYdBg9G77Rhmg0ZkBgo4o
	mrhtlkQSUAb3cdun8rf3H4JIIHvEfYLqwiE6fxt/4wFInvIQ0L4CEc79X2akqAR81PPVLSDpvSm
	4OK+sXbYK4bUZiHXxQeFuL1ED69eYjLyHnpj7XfJsklLjdmhHvGG2aRUADajH193GXqk=
X-Gm-Gg: AZFdTZeqRaCXrjwiVcYDknlc35bMIyPd6Koq86eJSXdXtg10bgi6zOXt+gtcvNk4dEh
	yMiMuzO0LyIsyY4eTPBkWw2pPVGcy3iUBRt89ibbc0iPQfosckCCdBJ/nGK7+FiNoSwD2lutM4f
	b2P5Ex8YrXjps4xAZOPDZbRxtrQTF7u/j69qI5Kqfrw17XoBNnFwZcEo+UFOuncWvp+pzRAOnrn
	1ZQpQ6dGYZ0DO8yC1VJD/61iGAYO4uCUdL8MP5QZ6oD/5kdbk4ektaCNI09ldrOgnGrzSQJ/YtC
	MO/XQbN84QyhDdgQ6l4oc4A85KkGwTpn1lW1OxPYGipIUJKJ7EG3Glaq4xS5RaMw5s2TaoV1Psc
	199iuSEWeI5wzafC+bqMrBnLohLJtCA40GfQhH56S4HpEWvuEw+YScTH/6+49YqyZWKSbnTQ=
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr240267571cf.4.1797346808841;
        Tue, 15 Dec 2026 07:00:08 -0800 (PST)
X-Received: by 2002:a05:622a:a982:20b0:55c:c4:1f20 with SMTP id d75a77b69052e-55e9fd0e90bmr240266021cf.4.1797346808054;
        Tue, 15 Dec 2026 07:00:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8064d77c4sm756132a12.30.2026.12.15.07.00.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 07:00:07 -0800 (PST)
Message-ID: <bf747ea2-a53e-43ec-95bb-a0fe7791fdc6@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 16:00:02 +0100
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
Subject: Re: [PATCH v2 05/17] drm/msm/a6xx: Clarify RPMH dependency vote
 variable names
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
        Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
 <20261215-hawi-gpu-v2-5-25da554ab8bb@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-5-25da554ab8bb@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX1oYpt2iEAew9
 UKnCxsMdtSf6ulfalVhPTJGcM4rLeUVohzLnxNOUGSlsLaMve1/JqzliwC+Q0HHVRnF+4S4uoIS
 0TLhnCD6nISqT0YkkmpqeJY79O9M1jWk1OPFv/kgjqAu3lYx5MzbsIzK02woZxD3pJlAP6XRmg1
 pE42p1lXdSncufeogThPgAPltczOI3LQfXjnjog9yP0WzkM0c1/RoaIc/xyu7Pm8pTdiT2ntFs5
 o4P+ANs2QNtkOYwiCG5rZ53lYBKmMHBM79gKx0HoRHxWsCHi+cMv1G9RWqkBq0Lgx9umHs6DPUJ
 h/DV4WcTOrptnLMRTalsM2+58lyyatpzowKnvTq1pqtnN/se7L7JzAkz/gfdGivY4IhXZ7cr8iM
 +g30BNAjNBMvvNrhgVLtb9JmJ7m8ofTKex5+cu+v6V+Xv/Yy7gWymbZjpnGDfp0ckYmrU9DU3D1
 oC/twPYSaajIdjCh0HQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2155fa cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=HSqLHJRYVueDq9Qs-28A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1OSBTYWx0ZWRfX7j1BceYzq8Je
 xzV1+wAfPoKaUPylLj5Pak33vNMtRfunR1MfyxnSYi+hMlfKdIAgR8w9HF9UypGUYAsUtVKBK+r
 roggmxKAVsBy8XVcgoKb4hwPzFpaVKM=
X-Proofpoint-ORIG-GUID: Tvb6MwG-GAYkU6Hku-bO2TZMupLf77sk
X-Proofpoint-GUID: Tvb6MwG-GAYkU6Hku-bO2TZMupLf77sk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150059

On 12/15/26 2:30 PM, Akhil P Oommen wrote:
> Use mx_count, mx_index, gx_index and bx_index to make each rail's table
> entry count and corner index explicit when building dependency votes.
> This makes the complex dependency vote logic easier to follow.
> 
> Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
