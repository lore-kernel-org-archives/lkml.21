Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432873;
	b=mKAbLJ0+3uLwDnPOJ3nSWorYpj4yOMfd3cAyyVmUCk0AfhSUQpBRIK/whNOatWuhL9Ph
	 c7ga+kx1bpxdwNK6MHHLwAH1EKWr4l2i8vk9UbfS+oBlmxkBy45J78OtmOmKYGE2MaabN
	 SAHKlQLk+tCKeRQh5KfpeDVeKUe/Gb6fmbPxBO9vqueqQFnmGrJg/w96OOvlt+uMYWHuc
	 WlG6L1qBwNHGkUEajMRFpq0BIoVlvHVUge9ZZoy7E2Rp1nzZralZ8kPQ+EGWWgQ7XGXXR
	 tBGEOJ9IHdOJ7vwHRLNJ/5K1G9JH1FSRzD9652MNgbB0Y/8O6x9ZQMuNO+DySWuLpmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432873;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=99/wJWU7aOAgbqAH07CakqHFhAsNhVSrkcBU64ASL9g=;
	b=swrait9z2iYLo6CbEBWuLtVe6USTyGffeUubngN6w5bOhzgWtflTR2cCxpOUiMDvx2rZ
	 6Aw1MjJDdeJm6230Fj0mH39t6e6MgC/eGWK6tB642w1urI9y9qzdJLuHUR86HSlXDgk1u
	 SXtRdI9Ot/zUL8PRmdQtKaEQX6WueOilrKipDNCyn6f5vesK6FOf7V8eUgMwdDizA1hnD
	 +D2dprxA/Q6Irx7fldoSte76WHaOqa5R2O+nysW2LQWe+YOc8TyEFGlcrklWgIvURUcQ7
	 K1mblQO9dXQckBB7v6/vJkecwyQW2O7ZDR/20cXnPFtM0WW8bDG9rJ9uV7JUzFYWONA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fSb8JBKq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aEFlzF36;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CE61606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:54:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE61606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fSb8JBKq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aEFlzF36
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGEHjEv1762017
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:54:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	99/wJWU7aOAgbqAH07CakqHFhAsNhVSrkcBU64ASL9g=; b=fSb8JBKqa4FaCCk2
	aoCPzotCyI8+qvkycchiUgQPVBYpeqfZK+unH3wZh42/A4eNxCbhZYH0D80XNHmr
	pwfO9LBayyGHeOpTSEwweIlopNZ4wJ/ao2EScFk8RlhVi8aCgaI/ZvCrjBNX8P4U
	8tAAiqHsT/7XVShlRUMLJ65TpXz3F/0F6B13Rh8VIKLO9YmswuFHHMgbQACT3Z8D
	VLn8hlBBHJrwkSeJTOHauvwx5EuWLG5ib0E8eV6ORq5NjbBqSorFT04p4r71ZLP7
	JxN+xYggPQPqNNYh3EGjWr5V7awHcUIBzw6SbdEc0aoYjAIfZTdutG6chzgLwA0T
	NuQGUA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h04ar-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:54:31 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ece5baa1eso2974081cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:54:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797432871; x=1798037671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=99/wJWU7aOAgbqAH07CakqHFhAsNhVSrkcBU64ASL9g=;
        b=aEFlzF367xmRMkr4PtbTDjfAsZU4luLgoRWkiQhE8Zs3hWy8KczdlB0TkczLMciPfg
         8hpKVS2+29L1kFIInT/D4LR1fWd3GQfS5S6vxsBcIiOEOiF27v1/tShPibHuNh5+HrcX
         mIgH7VNQ9vgXK+jfZolM91TBogatJ0xu43RVlOcAuNrdPy/oyRSrjoLJTV+cOtK3+85e
         9tk5LeTF9ipLj7ZCn62TRqUiaYmg1NcWrn0tUtL52pHIBOK0Pql+mwNEJzIf0ZzPToT9
         GoP2MsuTN0lz7HkWNJXKg/nxGQgUOfqqcfIJifGXHw+NPM7p5Y7BsWUVtd0qc/EVYAZZ
         I6SA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797432871; x=1798037671;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99/wJWU7aOAgbqAH07CakqHFhAsNhVSrkcBU64ASL9g=;
        b=wGqsTTUoqAc4vOAKenjtwBcI/ZYycXhsNYmZEKr4aN9PpLvturi2PZJ1zyQQYAz2GD
         70stW0526DDzAzyQuqlSlr4Vw5tpXxI5uhtSen4K6nodqBWkRiNgwiPHFKF7t47ommBv
         rPS8qhNwW0vctSMsNtHJyXpdt70eK6lhzw7q4TiFBCFMyLwD4BpUoKF11Hm6+iMA53Dl
         RdOEbrTXAvXehy+HRPypwUn9DTpffDbxLJz5ANjTFtWcTwb/QoJ0HfsTXJOUMzJEvn0N
         ml0YWov1Bor4Nn5yz3j4Yivrv/0i3HrGla4QGnfzFXguUZwiWsjIHa/VEdFRXJV+2h8k
         Q1Lg==
X-Forwarded-Encrypted: i=1; AL+hErHMg3cXKLWLm9CkNFVYhQ/SxmvFprYMYxBkQAiTtTo53Yj6AN0H6q4WJuQZB2RBskTPnNpM1rnp4W2oJhs=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSCOBepU3li3vCdT+cPTEts3z9pjjUqzsygq47rRmCALKHUz7b
	lsVCU2gpiMoGmIGkJwToiFgogmJfgpx+hnIsgN0+XW0+CSgxqPnPeq0cmayOl5nmqnkpsRDsLJg
	wWO6Y70KMfWGT4Ql7RZQhnHaCaPqWi1v90bnDNGYH1s4+DrI42U8A8geB/G419MQ42nQ=
X-Gm-Gg: AZFdTZfTMCMLHnl/AsQ5Q9s4DN4ryYEiqBh1V47msQ0ZgLbuynW45oPqVsrP2ql4u+u
	fHYwp0zKYHU3FpgIgYJK3nZ66chWqEGJDPHdR4ZeC7VbMGs/FDwLi5ngCvhltvRAYB60NLwstpI
	6lwyyrejYoh+VR6kbwi+n1Qrdo9qUOxSmpgr8ewSgIcaiflpmvuQGKetu3hAjOaTKUtnGeoC4K+
	M4lvjJ5QvbzF60dLUin7xq5YE2DwTXUGiN9QOcef5S9IUs/o559HoDq7+OaqHLrKWnbsVFrBHGW
	ZzD+4kGNAmu9yMnvWy9Z0sFiiXQzY6ymX9JhNbKFxZlkz1yQwadMABsQlhSD7HhWXgTwr5ExJCM
	P2djJflfbsPCn8DYYnEoY/9bZQrL35QPR5DxjoScrDJkpWry097I7jB4smD27Zm9ykVeQtWBqW0
	laKw9NOA==
X-Received: by 2002:a05:620a:2406:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94d45546220mr467483185a.2.1797432870703;
        Wed, 16 Dec 2026 06:54:30 -0800 (PST)
X-Received: by 2002:a05:620a:2406:20b0:94b:d007:1d15 with SMTP id af79cd13be357-94d45546220mr467479485a.2.1797432870181;
        Wed, 16 Dec 2026 06:54:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5403f2a07sm1276559e87.28.2026.12.16.06.54.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 06:54:29 -0800 (PST)
Message-ID: <22af7ccd-9c2f-404a-a49b-a7362a094cfa@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:54:24 +0100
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
Subject: Re: [PATCH] soc: qcom: smsm: propagate -EPROBE_DEFER from
 smsm_parse_mbox()
To: Djebli Zakaria <devopenm@proton.me>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261208-b4-smsm-probe-defer-v1-1-617956f59a78@proton.me>
 <b6150061-3333-4e65-832a-053cce744576@oss.qualcomm.com>
 <_haG1p-aJnFt60rAsIITTtMkvqIrwFrU1kQx7C56JjttUiBSiYP_Aw-8KF-vCJzIeAvwO1WxPzl359dB6xXCU4tMe5_fNxkyFPmcc1aOQcA=@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <_haG1p-aJnFt60rAsIITTtMkvqIrwFrU1kQx7C56JjttUiBSiYP_Aw-8KF-vCJzIeAvwO1WxPzl359dB6xXCU4tMe5_fNxkyFPmcc1aOQcA=@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfX1UVdf4f+oGBx
 cFt5yuEdW3/GVdYK6RlQGJ2AJKX9ttB1ywV7VnQoOtwKRRrutiS+P/KXnRikuTMRseQ14nzWM7d
 +LA+fFOzcZpABQ2tUagTyf3iBAqLbHMDZVDMRwNS0yCMIVbDiaisKm3r3sY/AiQFRWVAFoWGNN4
 OKcqMzncO/v7grpM0zjhjoDHu90FqCWTpG04vDhod/AoG6eYldYgBbtsP/zMre1TPxR7wvTo6/1
 E2HMDdR/PlSMGBtyuDAd8VkOGKoVfNAdEQLHjUyxnBA/wwQuxltUb+6mjL39nwbvvOvmO4V4V6w
 94MsfUnQ1Ym7+1tKrFxUSEtmFes8l7qCpoBzV+VD8np/Fjir9gvJ7rAmNc21r51sbRto2F67mj8
 aNmeknW2O14LgbeNssrfo7Hq9bx+m0ya14OrrWIctzX0eDmo9v3nxXxRKulOOzCL4GGA3zcQn9t
 FhOsdiDHQ2BRHVvcFXw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1OSBTYWx0ZWRfX2Av1qym4WV/f
 3VlTV9km3sLl3EAt4KYXbOw5V22Tdm3htWk92pbUbB9OmcufFs6WmKZTP+3VFjd9LPfMEDVsYfQ
 mSI5fKPZDdRI64BaYOKHEl1NusSiz9c=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b22a627 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=Knk3v0qlAAAA:8 a=EUspDBNiAAAA:8 a=-JOVYErtZKmUE4GZBK0A:9
 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22 a=L2g3GqtBoyQv0ocsUjqh:22
X-Proofpoint-ORIG-GUID: W0jJln57Ig3i-d5xIiE1R5ymihmeCAVg
X-Proofpoint-GUID: W0jJln57Ig3i-d5xIiE1R5ymihmeCAVg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160059

On 12/9/26 8:06 PM, Djebli Zakaria wrote:
>> https://lore.kernel.org/linux-arm-msm/20261203-smsm-null-mbox-v2-0-b4b6e224b127@atlr-engineering.com/
> 
> 
> Thanks for the pointer. Alexandre's v2 series only updates smsm_parse_mbox() to use mbox_request_channel_optional() (returning -ENOENT for NULL entries while still returning PTR_ERR() for real errors). It does not touch qcom_smsm_probe() ?
> 
> When mboxes is sparse (e.g. <0>, <&apcs1 13>, ...), fw_devlink still skips creating the supplier link, so smsm_parse_mbox() can return -EPROBE_DEFER for the non-empty entries even with mbox_request_channel_optional(). qcom_smsm_probe() then falls through to smsm_parse_ipc(), which returns 0 when no qcom,ipc-%d property is present and silently drops the deferral.
> 
> The two changes touch different functions and apply cleanly together; I am happy to rebase on top of Alexandre's v2 once it lands if you prefer.

right

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
