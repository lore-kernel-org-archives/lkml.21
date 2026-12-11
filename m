Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004770;
	b=1d7tFPf12uE+XhGjIV1LxQbSdgLQ6l+CbH28aBzi8+dSgNIwofJV+5nifyK4zdBUZ1Az
	 6uxKX47Z+5xR9b4ErGu5xleMyIcg6o9wzKI8dpNC1AMewKg5F7cmTMvxvBmTZkobFghUm
	 3SeabKW/8jWOInqm6Y3My5TeXMz+nc6t84AIjf0CFpqyAbsNaGAAF3k/tU/Hb7zQyETW3
	 oXwFVL1gubOhS+Lo+d9aog9fikXHWDJ5uNZDEVR4s5CEXcCE+aU7G8P8yxJQUoa9d6kTj
	 OoMGPl9DTsZFdT1gT++7Yhh5IPDhhrxbbqrRUFW6k7zEA0tp/LtXvwf1OWuOmlLCdHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004770;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fkIKEMtCGQVVRnWyU8gylsDy2EyC1fV4f/RFiDLt2sk=;
	b=EyIwmPt3CpcapHhZz0xEiZTSBy06XcJOvog6KD6dZGajrDmnIamUBf9YeblKsji15Z+W
	 6rBS7Jy+W8UQcZkbxxsW1AKthUJbcl3OHZMF3NCVp3hDSwP4g3l2PE4LUI4PTnCJlWk3m
	 HPa3wVRKEj3uIkCczv3jq9yN0gOtIZpEaGrTm9bnPVp8li7AJrXup2fshxs0/dJIOIAq7
	 jP48p6p/fbfEw5rLjGXClG6dNjtK+BQiF3BLZYRpuNkmbZ3jRzDs+TnoGUbB8cauapEXQ
	 ImSVJpwNG0dpqNE3DYa22NEexgKTjMztRe5yVAcAj9QhERFArgtk/LO4XW/AArCkrVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pcoty+Zb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dOUJTHT6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79520606A334
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:59:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79520606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pcoty+Zb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dOUJTHT6
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvaXt140971
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:59:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fkIKEMtCGQVVRnWyU8gylsDy2EyC1fV4f/RFiDLt2sk=; b=Pcoty+Zb5SFVx8cS
	NeuEQbACKX3YvF+dY9ahRQcvFReb3Sw068k5jtdnP10VrQnzTnfxB3xi5oBE1247
	D3nrLdoqKJzr0ovGgZODvWQxnC1ecGgXu5djP/N3OGJUwJ9Oymkq1hF1jDo311ev
	R+affVveZ0DvR5vY3vPbya78KIZVR4CLhSDGo610CNgybgFAKfyS6bGWvrIo1hEh
	77xqOGIJBbCiZtsWa/ytcTO60gdgo1Ow4dS2IjfeSCQbZ3rTdjU8NyLm4JsGrQ1R
	z9ZyXohYSSpLf2vcFumVXWWNz3ZKqRSnmGyR8Gpy45f9CJov0mC8AHT10hYiGr85
	ENUdHw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdc2bf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:59:28 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-5476f5bd009so3989801cf.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:59:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797004767; x=1797609567; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fkIKEMtCGQVVRnWyU8gylsDy2EyC1fV4f/RFiDLt2sk=;
        b=dOUJTHT6qN3r3cprD3EFb4nq2mBCcwnMM2LWyty0sN7gWOo7Spq7rxnqr9JBmPU9/e
         FQAtXbArVBiMCCy9Wkd9U5sxGVwOeZ7oCD52Xg8pFf1trHGshJH7Bmgf3vIWKYE9u7ZK
         IhRowbHMDKSUX7YA9wbWMcalkc/MhkZsAiODNFHLhuNUuB3JrRE3DqfU9YHavHLn4rXx
         OweQE1+aI/CuiyYsS66FPZBIPmxYk7+E+yQL1Eqk/6J2jfukslCu1/NjjnTUAC9CwP9B
         bvpxkLjEeSDLN06akmDJTHadIdYd7o0MyGpVW9KD5EIAcbfi2edEsVG6FRFr4211CvpY
         4CBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004767; x=1797609567;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fkIKEMtCGQVVRnWyU8gylsDy2EyC1fV4f/RFiDLt2sk=;
        b=mO458zBywyxBz0epuQvQr5H2SnixivY/2Ib7337of5/H5oEx8x5ak0NTSqP+NZ3NMu
         h1YrGqIwxTExNDxW0esJHD+0Zk8fG/l7m5IFPw5T9hTUTtPskbx7oNHtvyLhtqVUXLwX
         p57Onw+ugrRPGnaCpAoQImBwo4HdnsNeZU4s7nWWynn61CSd8BaHEFbWWBf9AZNoTYH3
         StXa2QZw3zJiGQO6/nHy48xPOWpqxQlbatcqumSNSt/RUuJc+7hAS1kU7grvEDAdpK0Q
         IC/7VBYftSkxR0kMyDxLPLW3Mu/qjxBoHNG2fOrNx4c/trWDbF0IxoFV4VtGJuiDDzWK
         xqsQ==
X-Forwarded-Encrypted: i=1; AL+hErHBs/N0gvZXi/vf/NJvNHCkvAHR5nYaDh4r2HebvDab+u8TzubBbotxrfkI6QLy99SOsSDrXUbTYiAeup8=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Sv/AYHp5TPY450AgYbnvJSlz4mzwov+dPbPs8BxdpsuFRtjKb
	j6fE19PLXkOgxEXBrjN/niZmdn0OJK2wwlsT76V0V3qsuDnt8bR2rMA/FJ9ufHOR2Cv8S0/BpK/
	SkNfnl1u8kMWjGSiDo/Pvvmass43JEyIX99HKWfvLHo6viXfTKACHQta6J8Qc7aFiK8M=
X-Gm-Gg: AZFdTZc42pPOvzNF4B3JGz02fWYDmSwUQTyeoMJzP57sBDEzQ577VkWq6+Ew/N4U02U
	0CqConpka00ZGWx4Vb5DWGIV603HwcMK54WZBn7phk/K2RrB1KJ8Ga4SKCD+8nLe8AxDqxCUp9M
	cxeG6qj5GLSdn3Sh2hvfoiJcFTBXnTCYftF2SGo/VefGdmj6OXrxpwevBEjo1HXDTHDnr0MBw4x
	YTFhnDvjoWTgsmI8VsYLkwBPOMXu6aB7A7Jib9zO743OIfHdwxT0B8euaXT9hAhqi1o6Ry/ovxE
	fXJYZNKyEQPcpd/vPrSmERYgmEqeMhvVIKG7+N+sEzWmzrOSiu5MBKwmOePWTwefGoG3kq5OU7c
	jY+iDlgL+xgIDIsbH5wpY7KKGExeo1q31gJ02JOHz++FCE2zI9cLMzdta4aGXZNnBEbSsb+k=
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr27703731cf.0.1797004766556;
        Fri, 11 Dec 2026 07:59:26 -0800 (PST)
X-Received: by 2002:a05:622a:a1a:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e9fb7b48bmr27701631cf.0.1797004763856;
        Fri, 11 Dec 2026 07:59:23 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d095085fsm94800166b.23.2026.12.11.07.59.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:59:23 -0800 (PST)
Message-ID: <f95c566f-b0cd-4368-a472-c0eadc456679@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:59:20 +0100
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
Subject: Re: [PATCH v2 1/2] arm64: dts: qcom: sm6125: Add cpufreq-hw node
To: Majid Hajiheidari <majidhhdri@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Roman Linev <admin@mswin.me>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261125215550.1834075-1-majidhhdri@gmail.com>
 <20261125215550.1834075-2-majidhhdri@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261125215550.1834075-2-majidhhdri@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: p5KKhNYJ3OpzOfnHqJCtoj8I6R0zs_3J
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c1de0 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=ophQJqPJKwR5cvLhMcwA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: p5KKhNYJ3OpzOfnHqJCtoj8I6R0zs_3J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX8hfVbKjMRaw8
 qWBFrx8NCTd/RhblpZps867ZKgAxlzTOM4LIjApPhHWKcb3P4d6fcpPXwhXMCtZX/Ld2IFwEmV7
 JlJgLZeivXQ6YINIdnhxiKNIS20/WYfzLcP0WSKWJqOf4MhUNk6WiYQBOXabTzqOt2IpyF6SiKV
 FpeXo9T9XARvIom5pNx9ikiL5tCG221YJug60S1efJBPVsOG5ZOxh4boBP+pSf7Xvm7nMKEYTOT
 dBJK6ejDjtKKEO4rhBU81ywCymQ1mHfEcfDEUOcZFg55Fva5oSE4my6zcyyVn52+WPPTqSmS+zi
 Di5YDhCZnwBL3WipRXcgBcs0uVD8iXZq7JulbqnPx2nBPMlEVc/5vo5miw/FexsbdhHiDuxysff
 FQL1Fv7+79bJs9uZoe0EU/t8yAy8dDOj5hvV0bew98yoY+oG3hMkmJ2Bpq8DioMfbK8hsbzz3ON
 1aVUDha7Cg9AvjhjXTA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX3z+0K6C8VuLA
 PRokg+mwd4UKK8umL5bdzXe17/7Tr4451oLs2zNACZVKnwe6kP0t3cTmHSf+FiuMJiskz9gOHF2
 o1El1oLYQEvYq+y5hYs1d7IfkYtDqdE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110063

On 11/25/26 10:55 PM, Majid Hajiheidari wrote:
> SM6125 has cpufreq-hw (OSM) blocks at 0xf521000 (silver cluster) and
> 0xf523000 (gold cluster), each 0x1400 long, per the downstream
> "trinket" device tree. Describe them and hook up the CPUs so the
> frequency can scale instead of staying at the bootloader setting.
> 
> GCC on SM6125 has no plain GPLL0 output; GPLL0_OUT_EARLY is the PLL
> itself and is used as the alternate source.
> 
> Tested on a Xiaomi Mi A3: policy0 300 MHz - 1.80 GHz, policy4
> 300 MHz - 2.02 GHz, scaling with schedutil; a single gold core holds
> 1998 MHz under 7-Zip.
> 
> Signed-off-by: Majid Hajiheidari <majidhhdri@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
