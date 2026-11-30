Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796029216;
	b=J7z7Q0CGFDZoelsXwIhl7PrlLdhT9jXc77E/HvFf2ReMcC0I6wwOoj4ruUt1ivbdyr53
	 WivdDPw84hhcCdaD/s61n3cAX5chvWNBAktJ4mEj5F44sNEBJ0cjd/Aq4CStGJoW7Xwag
	 L+ngcbmX4GEzGIJo9dpfUNy24dIFUhFNiVOmRxtdf86e80o/xh3mx4ZkOY6vqL3cyU72R
	 /bXAF2Tu2TxNP1MFZv+PwVkCKFwft0gJ5F1ADt3HbL+OOMrzJBB7VSRZ3jp7EhFSDhsvW
	 lWnX7kA8wKPnGoucPWZM6THWct9mm7KtTSOVWUaxuvmj+8mQcis/AmKGW8QLCLS0LuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796029216;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RYOdWOclLCVI4zoPOtZ6bLvNXJ7VrZUC7yOwvCbMLHg=;
	b=fGD5gtK7SAuXx6uWS1UhEmGdjGKl7JVhonOsayvQ6JejTLN0yX3p+1Z6WwIngMuFg0B4
	 pd/MEIL6C7qauKNOLbBZUdCz6GeBSUVFyAwSJx4OLn/eziPtl6YhHsPuoCVjEfrv+Lj7z
	 b4wR0C5Xp4zK1RDP45Q3f1K+yo097gptvkRdOTEQIqgv+M3Dq/VR1ihfhGuou1Uo7O1BP
	 8zjyXUqFX9TxLELCs7N2EL72G3jNESi46LZZZ5fokJ3AHsok92HazRugQJ7SiM2VI3UMU
	 dmQ91auURt0Sswc+HXIjdckHbiEETX9PD9CLmb2HeivArgUIJnCcoszwxmLlE9JYnng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLha3CcO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OFuzJbSK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67416606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67416606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GLha3CcO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OFuzJbSK
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GI383991725
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:00:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RYOdWOclLCVI4zoPOtZ6bLvNXJ7VrZUC7yOwvCbMLHg=; b=GLha3CcOA3CErCKn
	0bmE+2/7VBkb5Q0yi6LGsog0hhtvtQqd/n9FWGyl6MBzL8dy7RVBObTsxlhC8qye
	WaAtQjnUu7MJHYXsf4b0lgz5sptEudwmOtWAwfhKzuiWoVUdRXj5XK9fTsRCtwQ6
	A8vJdaBUXtrzFmF4K2Rfvjt3qOYF7RobuYUVbyyxVk4KfHxkjxb5WqYPvnA0/1j7
	PzL8diItcaecpkkW9m0+A6aqFCabUnz9PKoCzPw0N/rn84gfHhjpFEHnguemetft
	3eTN6wavqn1+XkpeGUxZbb0AvFyehBlKwZd4PGfVJhkSlLDE6TkqyDNuMuN3wZ1G
	OgheWw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1s8nc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 09:00:15 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-92100ea3296so20840256d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 01:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796029215; x=1796634015; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RYOdWOclLCVI4zoPOtZ6bLvNXJ7VrZUC7yOwvCbMLHg=;
        b=OFuzJbSKkaH4qpQT0bbxkWtl2SyoFxqSRoHZfsGI1ikdvm0ttStEoj6K/mgeIgax+h
         BC74G5keJhRa89pH5NkgHIkLA9arIMP9SAr9IJXz0tfJYBZCSMHCIga7iawCmwEr2tVz
         kGeQtqnML2kBzi2n6CI8FIznI1tn83mZ2T1ICtNyN82nYXTr0TrDBNzXO/gPHTLNTiy8
         i2ubDYVgNlcwUyCBWKM4pmBNJV9qjX/zNU92gfNgFjHTabpKKBPTFfvecForw1XiKbgP
         KwnvXCawo0QA9KiqfYtDVBYy9sezzUWLnbihfRyJr85X4uag9MjJomw10YVf8xU4DNp2
         dONg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796029215; x=1796634015;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RYOdWOclLCVI4zoPOtZ6bLvNXJ7VrZUC7yOwvCbMLHg=;
        b=FvIlBOSpePy71/3RV5kRM0vyGBegrJrCmbKt54RemEB1xFm2qxxcbVLe/DBDx+8G8x
         LQyJqTHnrzoEGQNCMJy6uHxSH1VJO7bzoJUoISMC1aNWVc9rhOMVrcxBBWnZZipC7uuT
         eHlhfIK8ZXhIj3ALOguf+T6a72/NyD4pLET1J8CwMkw0M2LhgnVuI3u01EkChRAGUIYB
         EK4+VaGYwrVoI9ttuKSWq21kxiJsq+IOYT+bEqF09fsK4faBoghmBn1VL7XpaAj759I+
         rW6yQwG4zAqTmfYmm0k6GJqitku15QYOg3zRw4wbfD/dBeMJWA+0xMZF+HpruQdoLIX8
         ej7w==
X-Forwarded-Encrypted: i=1; AL+hErHQFKhF16gLCfkZ6vm9mhCCdsKZ6f89Oy61bIcbszUm1aBh2G/6iIyRXe5aj4RoBl4UEM3EX4ilfQHiXPY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ECYHW1GNTeIQgfmE/GUHhpcTmwpE61VvLg/KStczD1kjNHaMe
	y+5UrCwLDy1IFT9FdKxcmA8EAexFBy7FNwXciN0/dsFgiAm7SuPTd229P+99seuLasU182++GS8
	ujPVT1KlS6w2jgnhSzxlE29ZFy51VDVGu6L/Ejrk3EozGRyvCtPktg9tRnI1MtU6sqGw=
X-Gm-Gg: AZFdTZfNXh0U4ZTShc4AJxEjCYcotPHiQV8Do2cmh178vGUJmqHMnDLXSLLh/Cqo7B+
	fI1eyGbGp4cUCxdwaev6Z5TE7LWEXKfLOU5uVYCc5qrcVnym9mTPwM71B7dIm9PLVZotLgBpuKW
	kodBmLXQefY6lJrDLSIKjI4rRrHhN2BHq0Ix66nvkPA8GvwxgWiS/IZnILb1p00Nvc2prmFzObi
	HWX6zJ+lIzZjfrV71dn8RF5pVR2DJLTYWqYjSd5s1qZJGSlq1+4lioi6qOe0fCqz5WU/vuqzbQR
	a8BbDE+QijlTPW31/4NVRw3cFHphYT5VkDSBHYUGqBtvLTrGFZvK5+HZjpzrT8yiOFZeikRAYtj
	tQDgECiriAamIIVM5vpPsSVbLiGTCVLf8GS3HLD4DTeGfFCERwirtxU/9/v+l4X5R4EN8Nuo=
X-Received: by 2002:a05:620a:72b5:b0:949:ee76:cfe3 with SMTP id af79cd13be357-949ee76d22fmr4049796785a.0.1796029214597;
        Mon, 30 Nov 2026 01:00:14 -0800 (PST)
X-Received: by 2002:a05:620a:72b5:b0:949:ee76:cfe3 with SMTP id af79cd13be357-949ee76d22fmr4049784485a.0.1796029213988;
        Mon, 30 Nov 2026 01:00:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370fa8a4sm13950758a12.21.2026.11.30.01.00.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:00:13 -0800 (PST)
Message-ID: <f4a7758e-463e-487d-bcc5-c0dd8765ee52@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:00:11 +0100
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
Subject: Re: [PATCH v3 2/3] wifi: wcn36xx: Do not enforce interrupt trigger
 type
To: arapaille@atlr-engineering.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Luca Weiss
 <luca@lucaweiss.eu>,
        Eugene Krasnikov <k.eugene.e@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, wcn36xx@lists.infradead.org,
        linux-wireless@vger.kernel.org
References: <20261130-wcnss-series-v1-v3-0-d8fb64bd551c@atlr-engineering.com>
 <20261130-wcnss-series-v1-v3-2-d8fb64bd551c@atlr-engineering.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-wcnss-series-v1-v3-2-d8fb64bd551c@atlr-engineering.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d3b1f cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=Knk3v0qlAAAA:8 a=tb9nwaExClVePTS4VbkA:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-ORIG-GUID: 3nRrntxLzlPTjoc6n__Z-ukKTolG3ajz
X-Proofpoint-GUID: 3nRrntxLzlPTjoc6n__Z-ukKTolG3ajz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX6WFbaa00iMjU
 jAwU4v7khPisergiCH3YWVd5qS6BRJ1s4YDREjkLXdR3VPe6h85PO6zMDOLPAE6yc9zBUpoHRCN
 k2orH3S2tH0Ow0/INyLbBXpk6NdOMwjnNUOUjaauMSTbkbk4xVw73bXiBodZiXHb+SGrnOdNS7B
 Sdju2VcUO5MrVo4C12E56g/3ONnhkviICbO17y3CnCxtSygsaaw3Z4gWC6AgC15EYfLdmpaw5S0
 Whu+FnZ7QZslxiQAiUsbopQzfToTIruZHPfI1Jgzue3Rcdc7f5plqfTpIdbRxFEVZ2bvltUFymW
 CMXoYjiyiL/BaFQGAVqw1dcgV9yCF+v+Y4Y43kcqc3fjlvhHTDeL4yXxcQyPxNkbT6NpOA3NNHw
 F4Dv5/igNSL8sQgEv64uBAQSXMwOPXL60bc6VNL3xX3HGxwREIJG5yM+Kn1GlAGf7wHEApBnmJU
 nVSwFIQgnPE2k1CINtg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNSBTYWx0ZWRfX4qXw6tfOmRq7
 DYs37mj7hlMtDzYc1Jv6mKhhcWzQm+5nilralvGh9YxjoyJTxJHgfwO6nT53YCslotBDTlx4AZr
 IEl8pk2FTRJXDbc2uFLH3FBJQ4yniEE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300035

On 11/30/26 7:22 AM, Alexandre Rapaille via B4 Relay wrote:
> From: Alexandre Rapaille <arapaille@atlr-engineering.com>
> 
> request_irq() with IRQF_TRIGGER_HIGH stores level on the IRQ mapping,
> which outlives the driver, so a DT with another type gets "type
> mismatch" and -ENXIO on the next probe. Rely on the DT, as ath10k does.
> Every other in-tree qcom,wcnss-wlan node is level high; msm8974's DT
> fix goes through the qcom tree.

The last sentence has no business being in this commit message
(which persists in git history)

Konrad

