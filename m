Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796706556;
	b=v+mloPXO1CmFlLHhSmhKGQCSWSTq1v5GGrXjxGJDiXEOxNe33T59qm0/Pi2gH1xoBOgG
	 L1Kobeg+7UDCg+uvWzpCB9Bl2Hyv4elY1v3pNodLLyF/ZGSX+zVlsvtiAWxUFk3m3ESHX
	 5Jh1m/D+kOe237qKaK373Goa3GsZp3f36Svo+bKdszb3nQk9CXXrMejmr1eSdDvOZ5wkQ
	 NnzQT4r5kqEmkuUvdNYdOLyRerXDjSNbNHXJK4ysdNfsNqL56Oqn1MROeybA+y7NLDWFA
	 8gwpNosnbgDOqu4zdX0zzgB0XMiNNggKw9lYBbSSM+HK2yq0Dculgr9/Nk4P+ky08RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796706556;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=;
	b=JCoRCwmx0ScgA3U/N1adOjdzJn5bsYeA0fNdqmReiCnkuPB1bvz7oNLTMYCVqUbX5P5t
	 NztXBzhYd8BAQhewIHEqEsavw1YGy23GKvbQ06Cm4knTgvl4iYWL1JnH70hU1eHRK3Z9I
	 Zd+x8LcP1Zz709lpl931FEmi8akTcqPhgvh7pEYNFky3T2ENfliTMdQkt+z9Lgx33tZTw
	 3WC1oRT9j4DdGrUWTraZ2ihupck9c5er3oviL+uC7C/60kQbDCieqV09SI17Va3wh1qT7
	 sIbS0SomC4iuBvH5l9gjjl68AiXIwbPMuDlTnvDZfR2GurFUndFHG+K4DmnR74pzdSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LCB6TLGT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y7JJOYbb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D03C4606A33A
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 05:09:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D03C4606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LCB6TLGT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y7JJOYbb
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDagZ2547881
	for <linux-kernel@vger.kernel.org>; Tue, 8 Dec 2026 05:09:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=; b=LCB6TLGTWPCmY9ST
	5TRKU5JI/x10/i8qQ8yFuICmmNYZ2whT34QImpbhjST5WEEB0hzLzb8kFLeiH0Vh
	pnD8YvhvyG+1rV7hwAjaAneXgkdsa6a3dahXy6gA/EIjwpkOerf06R3AE6NEkg+m
	k+pgLf1iJEF+uAy3QHnXK4XpBOWFaTFVfQ3SI/KwpkEW1d80BF+9V6ILHGMZhEkM
	FPLqcoDN60le6q/rAgAIXNhhXIOhnCNDBvetozgjbL1y8H1LK9f9ugSHDkRDbNaE
	8O4u/z9r9ahpgcoOizltFkfM8BQ4i6GWRvYgFZJbw5acA4B7VkCfc90A1KzNNrT8
	6uNNrg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je2j3a135-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:09:14 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4232374d6so6132282a91.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 21:09:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796706553; x=1797311353; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=;
        b=Y7JJOYbbHy3VnmO+rNnvV853Kz8wzKsHDwWMcrZOvTsGujeO6G6rwF0h3ZTqlYl4pm
         BZFxNeMYDQFN+CkRiogxTPP72+uDJVJi68JAYaFqiL3UItrcjwk2aLSO84TamSisxQ64
         wVsfisi3pQ/WWvrf0GNT80glYt3RzG7Cw4mwoAYNuBtcApwiavuSrcowqmYIrsQjXVvx
         aaJuPbxgm9Vs5w5Nz5PJEHkyqt5MBypSwEdvpKxmuNr78O3ZuchXc+CRpjuLVyWggxSk
         6w5qn+wMzoO76b1GRR/XmeMNO9NVJ8wqFBuzYTUgdyDSOggKZzto46O98ZYt9msdNYPj
         X3gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796706553; x=1797311353;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u2pnX2h/DcVorKRucBymtR6qo2qxQN8NnjvCzFXeruo=;
        b=TnpdXd2awxOsVMyj4DB88ZWda5nWtfG4fsZNoy9kNb70KuxsOz3udHo8w+zf4an257
         QGi6BbhmAML3yN+fbRZqLInQ7cDxSkslQ9oczoya0NKdnANgjSfSamiGa0sbqaLf6PbX
         K0NCUZQpkGeNXUd26kygkCc7K+m0sb4BtFpG/U8AkwdABp5wAncaUOh12TTqFAjBtgcH
         +e53FUPRWU4V6T9xj6s0K0Qac1+juTMC/WkLyFg0raQl8Xpy/8AKbLecdlxtcGc7tqvr
         YgiyBmppHc/EwjrAHAb24CsBK6mpG1oDtvQjwoWuGo7jVQG8cSyKMhY892Tj4WjZ3ubz
         j0/Q==
X-Forwarded-Encrypted: i=1; AL+hErHwtiM75FUQCKHZ4pMl+bAtZHYrBdUd0OQT9fYN3k1uF0vnrYlfx7wv2Jdn9Om2Txb9MedAX4sYXeXS+VM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFvWEEPbJ1FnK2PqjojLRwk/RqDJRpAdMa9qT/XYvTyF68tKHIy
	MgJv+AgeFnLdDROFI67sTe5Nhj/BG2X6LRfYhQgtSqRyl6Lf8OeYJrZm50jsSr1u8ANZcYHgVo+
	57zV1//FxKpIpADR0kqqpgSkv/JwxskGacyN+m22gKAbz/RQ0p49I0fkb0fcuIwKENUg=
X-Gm-Gg: AZFdTZfAbiF4wWJqNOXR6+7pss5+csbFp9D6rQGHXNGOzsxN8epdsqqbftLH94kWdEV
	8IIPgwLuWll8iJlknIqbmMfx9bDxDt7fU7naRYkpDkBhzG1hicrVvCEjr12+720ngEJoJk5XgQL
	wBhYMBpaRfElLulq6fX6pmH++T+bIYRCJ6afBPGcIfQyEc6wcP9mJ5uU5Bdks2M9R078QZBnRbv
	cqKsTr5Mt8wgd0d3F9CUyZCAul4VhX6+/293OOtYtpzX4KcECNNZhB/vyBqS21q1+eBa8SJLPAS
	EhoRVoJcVGvnqM+3YAZl7374/1GOQlpYWQegHvIWvdzxxJMp2mdZiAo4LTiDTZeASn8OBGdRpTX
	RYf3W6+oJWpoqJ+Donq/ucOSHLBMGoXJ2FFCmnyZWFxrPuDWME/miLcTNTFViI3jVhJRN
X-Received: by 2002:a17:90a:d646:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b5e0649444mr11951132a91.10.1796706553372;
        Mon, 07 Dec 2026 21:09:13 -0800 (PST)
X-Received: by 2002:a17:90a:d646:b0:3aa:fdad:7d6e with SMTP id 98e67ed59e1d1-3b5e0649444mr11951089a91.10.1796706552870;
        Mon, 07 Dec 2026 21:09:12 -0800 (PST)
Received: from [10.235.8.108] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd21117sm2213416a91.8.2026.12.07.21.09.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 21:09:12 -0800 (PST)
Message-ID: <32e51ae4-3c60-4be5-aa01-c8b69abd5b4d@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 13:09:05 +0800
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
Subject: Re: [PATCH v2 1/2] clk: qcom: gcc-ipq5210: add UNIPHY XPCS reset
 entries
To: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Georgi Djakov <djakov@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Varadarajan Narayanan <quic_varada@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Gokul Sriram Palanisamy <quic_gokulsri@quicinc.com>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Kathiravan T <quic_kathirav@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
        linux-pm@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261208-ipq_clk_changes-v2-0-0af7caf96086@oss.qualcomm.com>
 <20261208-ipq_clk_changes-v2-1-0af7caf96086@oss.qualcomm.com>
Content-Language: en-US
From: Jie Luo <jie.luo@oss.qualcomm.com>
In-Reply-To: <20261208-ipq_clk_changes-v2-1-0af7caf96086@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyMCBTYWx0ZWRfX94C0B47e7SH2
 jisl8TCU8zg1GfNeCBbLB97k+tBPqIhSjjfOBPaoU0pNmLpKZhnQvE1I9OlBw5Vo7Ak1esS+mwu
 wqkkLzF4/sCl1+q+b6qsUsUFkm1BL78FLwWpn/IOJJ8V/pjP7jDr5Y3hFzH2DTqerE1bQ8qcaUE
 zpwF41ZuZep7dw2U9N5O9hX2FvGi2AO2gKvisTJw+QKJBSayqHTsmel/PjTZJZC0PNDcGBkeKYY
 bkkEn67pWYFXGcBSG4bdKs/+uAIfctj45+9nrAJmtJoi12k6JcTOyy7gW27ieVXVDWDoIWKVkLf
 mo8J/uxaRsehML0sOoxbeV8y4UUbldgiIgO2AcshDCCNtn0sWfuwXoBf4BdeH59aqpAf4hXYuhp
 x2Binj6xRc0C7v/Aq47sK5BijiMWUaS2Oyve+geqI9AppVRa8OHazAYg7VQ5ANcmWxgu0SN28pe
 7Qu6lNawV5/Q8NeyPFQ==
X-Authority-Analysis: v=2.4 cv=JdspPkKV c=1 sm=1 tr=0 ts=6b1790fa cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=J7oy1vuObNtVuxo7EB8A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: olbKrHL0_XBhSJoftUsAi54U8fr4LtY7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyMCBTYWx0ZWRfX7yeZmeDgmZKx
 zpGJM7FMD8x7vSkjGswiKYtpmiaEUA6AbwHYiPCPuDvLGA/zn37k+Hkkd07kwvSG+BOFyMFOunW
 zegtDmtV/7lyDcN6RrRgyB8h6PTQTO0=
X-Proofpoint-GUID: olbKrHL0_XBhSJoftUsAi54U8fr4LtY7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 adultscore=0 malwarescore=0 impostorscore=0
 priorityscore=1501 spamscore=0 bulkscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080020



On 12/8/2026 12:48 PM, Kathiravan Thirumoorthy wrote:
> Add reset entries for the UNIPHY0, UNIPHY1, and UNIPHY2 XPCS blocks.
> These resets are required by the NSS block for proper operation.
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>
> ---
>  drivers/clk/qcom/gcc-ipq5210.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/clk/qcom/gcc-ipq5210.c b/drivers/clk/qcom/gcc-ipq5210.c
> index 76adfa8bf2ad..d15bcfff1759 100644
> --- a/drivers/clk/qcom/gcc-ipq5210.c
> +++ b/drivers/clk/qcom/gcc-ipq5210.c
> @@ -2601,6 +2601,9 @@ static const struct qcom_reset_map gcc_ipq5210_resets[] = {
>  	[GCC_USB3PHY_0_PHY_BCR] = { 0x2c070 },
>  	[GCC_USB_BCR] = { 0x2c000 },
>  	[GCC_QDSS_BCR] = { 0x2d000 },
> +	[GCC_UNIPHY0_XPCS_ARES] = { 0x17050, 2 },
> +	[GCC_UNIPHY1_XPCS_ARES] = { 0x17060, 2 },
> +	[GCC_UNIPHY2_XPCS_ARES] = { 0x17070, 2 },
>  };
>  
>  static const struct of_device_id gcc_ipq5210_match_table[] = {
> 

Reviewed-by: Luo Jie <jie.luo@oss.qualcomm.com>
