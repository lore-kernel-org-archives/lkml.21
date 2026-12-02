Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796213738;
	b=gdSARs4mtG405BcIY5TniK+oNPHWOgs3ocrsydD4N1oiLAQwJjTqfiYTAGIa3zLsakK9
	 YsGmjVr7y8QLoXHic987t5tRvIKS45fUPBTyVhEkJXNMgPP7gUKOUivmYYKeBPnqWkZpY
	 Cuhj66juSACgiJQzVql7op0SjoxDUteaKOZkvqpYmHyJL6FFL2uucgWHDBtpkrV+sbCP2
	 FD93CJIe+YEfyxEwOII832wlLtnA9S9rs1HusnYaphfbHQIOvJTWOBtx6ATjns1qsv+o3
	 iQp+00An8BSBm0ZS9bk7Fdfp6nqUQiWPweEmzwA7Xzav9TUNbEJR3JO/4EO1YYiuhnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796213738;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=;
	b=XOS9QFLECWXy1wWHXbaPakE05ySJLG32flQybYjGQX6YSDKR3BevMJ2lae+W5/YmJ2jr
	 a4P6tjXsqeXz5X8J6YQ775zVxcd8qooMrnaowmCR02e074fUXaW7L3Kg3h7+fUp4UnfYV
	 N3Wl47y8loOLDfFwkliOUWKxO9wEAl5pmqphhmau7i3yhH6ZL6Uj26vjUrMSBvjVzy0VX
	 eW6OodnTqJMOhDZKF5BiHZHEo7lCwrIX89temnSE+oI9Ditr1K1J7Hs0Gc+YzwASHdOzO
	 2Em+KjwXCUap139wBsui0uabqwmNFJrwN49XzWhBRGbdifr40StNGjbfhsJCOHxvZRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Us5G0nWz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L15qFess;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE5E4606A327
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 12:15:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE5E4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Us5G0nWz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L15qFess
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B5H254159827
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 12:15:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=; b=Us5G0nWzESAcMilc
	+LbH4zg2p/2T2xyBBBPZg6Sr18x8LvZ2N8MOKRaD6KSr58Nu4Deql2qZo9NGUWnc
	lfOzuDzPkecljmH+CFfz4uOcPDyKxmhd9LL5uIrxEGf4q3s8V1AVmAI4MSpIPPKy
	zbePtnE+s2FxoYI/5Hy5955G6WJ3foQawZhKxMjpYnYb3K96zRgrJs6wq9zASzCY
	qRtbYI8u+az7VZK9kAA7xTxAJMe9nQzDV+5xNcYct38EDnUVpOcUoA0K61W+nlmi
	ikR4EiC8cV2IRnwYyc9HrFNngQDiMWGvPXo7rSjJWba7JJfOzC50DTja00AQIq87
	rTA+Vw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a07xd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 12:15:36 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94965dfec53so129263485a.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 04:15:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796213736; x=1796818536; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=;
        b=L15qFessEfomHV/a2L+H6FfpF3nue7FofOICLrOp+DitayAAlD/ps1q0fudBWwupPW
         LcUD/y17Kyqweb0Exi93DaziKObU3h6/+S+AGD7x7aX9UiVTACcXEqaVDvYv8bhnz4cq
         GBCqHyDMIKtFbTpkORUhdC+ZS0S9+KIOnsebAboKC0aGjgUBHbFILhOwx4D7pTxT+lT4
         srlwpvvUSUuFKPDvhj6cIKTqvXYR887RP207VaMxHvXaOtsg0V0KeqSC5Agx+K2+sWb7
         hdxZYjq6LHCxgd/j57ru8vS7Q+qpyXf6sw+aE/rg4ml72zRaZNOl8lX0QB4a7iHSHQak
         FxFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796213736; x=1796818536;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cU05nhxQtWmggZbWE3FJqrfHjOBuzi8iRI0xlG4PBUg=;
        b=EC+w9MpyXlMjoNBI76bTsDNbQ9qqIauoc1l6qmen8w6mBnuzrQnzsmYeCB/18wfzez
         UKuVwJ1D73M5QpPEOFJsTxzaLAH6vBp5GvoSaGyZR1We3qK/VmDHlitUyBsVrO7YrSfM
         auddyhxEdMzZiO2wEzgz2dyA5v7lySfOht5aw/LAt92S4SUd5U8PenMfG8jK5qsWeBEx
         w8oj0Jb8V7xr/1koMVK5xJi5PPiQMsmvzQN2Kfume+AIrJWQ4k8J2bHHCLzW4WFfReoc
         j3LksWom1GLINXzVmLKE6+kl1kj8AW6/8K4zibcnDYLsUDncZp4y2L+gdimxr1qflC9t
         R6CQ==
X-Forwarded-Encrypted: i=1; AL+hErEHcUDFMID1nKDMFaDRl6fdXsKI4/FqyMxOACobSK0SGpTCa0/VN9sypvCGuZIavWsg+VOW9W3Ni1Wn6yU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/wxegCIcc3jqQ9NoOKILd/1L45FacRkQM7xlTBuC9NGf+xU8if
	HExW9BPquhvm7GLxp+piSnrlit+Q/W2qNUXLA3fb7bTRXQ/AYw2Y8/IChsW0Q7YYGo6g/qRf9Jf
	aDMzafdjABxxcvJP0A8DwZgHZaxW1FLPgt7H4ljULV1DbXvqDGOE0WHCCcbpgGh3Zirg=
X-Gm-Gg: AZFdTZeOfOAXsi/uqqhTxGMkiKu4lM56a4QrLLPL5Hb3QDMinj2DiC9FMDHJqMIUUvw
	DqJxTPQPsgpr7PLjbkBN3MNWfE9zDJrgvrQ4dCR9sfU0ureCl7V7AdtWYwk4cRAv4DSk7GqdCEx
	wkwHkBFf82WndAgckh1xe5q3TrV3ieayM7hyT8U+Y8+z5qtEjqtYFkraDsdh4sodE2/wLF63y2b
	JuX7MOENZ0eROgrKheKiwOCm1ewuQdyOsndFKE+t2HLyDOQfR+enEwjcLipleHA/4Bwqq0/Jjpg
	fTDWLSEdScYHvrWcJsdXvcHSYhIyWZ0TGYMWaVzOH9dJPvpgRLBAl0+RLXIGgNBZXzxyhKLa4zB
	1jIxfoJwy/lj1t3gI9NjiteJ2FpYY2zEerQ5HnmUah5WRROF1tboRCn/Ot1zlYnuqKNjl7Q==
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7322639685a.4.1796213735890;
        Wed, 02 Dec 2026 04:15:35 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr7322632485a.4.1796213735416;
        Wed, 02 Dec 2026 04:15:35 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae65965sm1342496666b.23.2026.12.02.04.15.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 04:15:34 -0800 (PST)
Message-ID: <a37ac054-112f-49bd-b062-3a0c2b2f50a7@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 13:15:32 +0100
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
Subject: Re: [PATCH v3 04/10] clk: qcom: gcc: Add configurable PDM XO4 div
 clocks across targets
To: Taniya Das <taniya.das@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Richard Cochran
 <richardcochran@gmail.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-gpio@vger.kernel.org, netdev@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261124-b4-pdm_clk_gp_mnd_v2-v3-0-98db26a87500@oss.qualcomm.com>
 <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261124-b4-pdm_clk_gp_mnd_v2-v3-4-98db26a87500@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: vHfwB89WB9UVBw3TUbZ0tcAN-MeVGjsB
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b100be8 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Fd0jXNLfNPL6Mm0AG3wA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX3KzAXAGlLY3K
 AONbSjEl5CkRYxeuufnz8sYb3GzkY/tMom1InmvhD5yjIyhhL7pGR1ticrtxLcNPR+jPmpvGKxS
 MLW9oDIadBZX9BKb2la80n3PDNslTlUIz/XX2Kx6K8eo5kdX7hai6C6qBJS+3fq4UXaDkhYTYJx
 LLcESXbl8JVzGt1al1Ki4H4sM9wrcbMDzv150bGxtvrJVMvTBX8swnSzKx5Tv3SkmViVVwtzFMx
 MssO0eTJbXVZHGk0/0IcNgxjwR312jNjCM0FS2VsCKFt6qshM2UvCZQLQQvWi8LKoh/+B/3V0tU
 rSlXI9yUshs3tVrihwDWq67cmgKkUHppXO+vqHKVg9lB5Y+EG6dVNbAmeT0Btv7f1uWxsI8gCbM
 Ai9FkYasffmbDXNYoToAeMiBbH8kbx2gyLzq6nR3cvIQddlJVFG69JTPL+0jjvZo9YDZ51a4akh
 CDa/pJZKsvQzK2q3Rmg==
X-Proofpoint-GUID: vHfwB89WB9UVBw3TUbZ0tcAN-MeVGjsB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0OCBTYWx0ZWRfX3KBWTIcQF2so
 hzmc5kqXY7qQzt9lSfLIAJFK+h1MACV/a/pS9xzkj0EJUUzdL+y+XGsCMvN82fHKSXn83BxMPAh
 RttJ5ChwrzuMi2l1FF+LepnVK5hv9wU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020048

On 11/23/26 8:51 PM, Taniya Das wrote:
> Add PDM XO4 divider clocks and make the PDM XO4 branches propagate rate
> requests to them on QCS615, QCS8300, SA8775P, SC7280, SM8750, and
> Shikra. This lets GP_MND select the supported PDM source clock rates.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> ---

[...]

> --- a/drivers/clk/qcom/gcc-shikra.c
> +++ b/drivers/clk/qcom/gcc-shikra.c
> @@ -3191,6 +3191,20 @@ static struct clk_branch gcc_pdm_ahb_clk = {
>  	},
>  };
>  
> +static struct clk_regmap_div gcc_pdm_xo4_div_clk_src = {
> +	.reg = 0x20028,
> +	.shift = 0,
> +	.width = 4,

My robot found out that on shikra, the register reference claims the
field is only 2 bits wide

Konrad
