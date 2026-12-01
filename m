Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796125000;
	b=YGJE9KTAGnnxvx7NhDJuSjA8U1l+UtcxvZT/mwbS9OBfdc4mQBz8fF1aIM9/uh1M8Ixu
	 ADeJvQuqrcu/1/AfhdJT53jc0T6oHZSAzmDExmSVqj+x581uQwr8r7crLkUlhP3oBJ98A
	 ub4VqGJJFTWuZMywod9p0xlxHalfuow6PGeX+jtHjGNByh3XrgsscSxHKYlFRaAFQc0TN
	 Cd40n5uZGKixGM9Wj+ltMyQyrgc6jqEQkNPIdG2bMGS2M+xx/FU8ftxNt3OlFQbk9vQbX
	 +8nrD2iF+hi7VNAAKO+yYerlXX23T6NFDbgtZln4D0PVGNK1pKTfShQLqcY4GdQ8ptg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796125000;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=L7t6Su6l9ztW+AmHnC08Y7nnnGXWQCOAn6EPdCLaMho=;
	b=Wn69jqONIcc7WjdaRmt3xhnUuluHGiE0bgrkOzVNEj05hXR5Gij/Y6ZDl3Y1AvY8QjGC
	 vwTx2FlAqDTOtgGaqQNt5EHKtSn6BDgU0WGB+U3mMtznobxAYTayHAzUqPeIaEKDYgqND
	 lckkMeQOx/JbX67+OsTsJSQnG4xI35F7SUuGRwDwRVK6CiA/kdgFRokYLeBP3zKKCF2HM
	 Rg0FFXZvdiKbKL+elg+6yz/tyS0v8YE0pj9NJO/MC0eJSrCOY8OxbphigDgmg5N5Ufu64
	 wdMOMNGLx+May+TE8EbrAUeKkSXqV8nOOLRV2wy3HPuspgFWmn9yTVssQ7N7fgR+FFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o+xgAgx9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eaf4Kd7C;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE731606A682
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE731606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=o+xgAgx9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eaf4Kd7C
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AsOGm3716704
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 11:36:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	L7t6Su6l9ztW+AmHnC08Y7nnnGXWQCOAn6EPdCLaMho=; b=o+xgAgx9tXodjki8
	QhL0EGj9kJHe7OXjeugV4vfKLOi4D5g+fWl1ur7YMBVKgvb13FFc2dSxdktbI3Jy
	9zKva/WcHyBAGSlGMSfMcbPOwkv/KX3ZyNnnSvtRBiz4q6qA4cFQ6GZRRNXXS4md
	iJeIKFVugvXdOheWIp654Acx4L8DHaW9uH6VzvZe7s7aqW78fnxJ7W7BNe0Znzc5
	mz+OMbtBoLIFlJiE/zovoyiqISZ5EhAFqYG9kqg+Dq/Vcl41vt+P9Eq7JXRDU9Ck
	J/z5ZvgdrmbTBpHLIJQeVa75ZhAjXB9uMO+/s+V1w5BCQcx4OlPGw2+OFUPahnVA
	GzrzGA==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw7850g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:36:38 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f32050e72so2526029085a.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:36:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796124998; x=1796729798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L7t6Su6l9ztW+AmHnC08Y7nnnGXWQCOAn6EPdCLaMho=;
        b=eaf4Kd7CwaC1J5+7VBaHpMuzZckWwdEgKmq6B2/8fOvyDBIp28IMthuL10GIvI82Kr
         ByfEcJED6Hh0wN8nBVeMpo8PyjGvRlxFhtSb18pq1bur5Ix+cNPq6ItyGxjOtVvPdDTK
         e0tL+jqP6jxPGwVjDSpG2sNOzm1otLb279TXkh9Sz5Wo6ANINbZ+WJWLR9lDqUgP1+1v
         AVu/zgdtnG3mY2EtPPzQ50b7KUM11Y86UqtxSX1xP0zcfOEPWm5OP1+2YY7/xLSZaKxk
         XLvMrXaBO/bS0EGaD/YM0dniSmp0ZUwVH8lRaXXK3FScCFjgW4RSJGhYcOPjldDX2srq
         av3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124998; x=1796729798;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L7t6Su6l9ztW+AmHnC08Y7nnnGXWQCOAn6EPdCLaMho=;
        b=nyjMJND5rZBcNszPF0txQxFxHwIvbxY2I+sK8WrqvtPtOeHI1VVoM0T1drQ0999Cjg
         lFTl04ros17dSPDXrcrsCYpQ13eRcRqLMdpreB0C0ASRRFnNtcEGDIzBGDOgNOgp2TTT
         u6901MtbF3WZuyN8WCFOtcX5gW2AQZ0mStPWKG4r6W8+N6iacrFb0eZcU569Pwx0pWX5
         imTjxj10GyXCgiYAe+Nd5wrgRtO8SjBTAKteTNqkvdw+mVxBJ4oWo2qGMHDBHTOB/j32
         HJoprhTsIX3UmG4m2ak0go+X2lyX8QacoYbArdIPsB4slWPvJPDcY524SpxM4yNgGJPy
         Fu9A==
X-Forwarded-Encrypted: i=1; AL+hErEHY1c0Nc6a75tBrfWHP8I9E8XJnnCOmusJWGN2mn40ODnvRyEK+FGmkohX5vd1jpGaAyCKmc0Juazl+fg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/HA4fa23O/wc2+IPjGpGrvIyhMFG9RBYUDGHZSnoqoKolNG1rM
	4fizEDrW5jn4mna8fOlfmIA3MzPhgam0hShLi71ZeVAbiyTFdvUxIiavL6TbC8wYuX4LIGxsezd
	7oe5wLV0J9dsXnK1SS4HJ1b79g5va5luyPYk0CM33KFuE9AACd/SQ/483dFVUFu/7G4I=
X-Gm-Gg: AZFdTZeGbR5L69+s6OStWT8ChoLtnJoxWmnZ+Fpvk6A0JQM4/X7fMfUJKKRcLW++bk8
	7mDFe6R0zH7gvuxcMYqRYdAtmn790Oime/k0Wd1SfpSJCrd0vRV69WWXA5MzQnFERaZXtY2LdiF
	U0PZt/A+FOdWurRdPWzVY9QVXaVaREsf8FYhNL3S1Ahm2XFwyiBPeoOQfxr3plG/QFPHhoHkent
	n87gn/5ItOym4KbsyhPxOebCXdntQQnwYxp5VYQ8Rlwuu1wUzzRcPyRSqY8e1loSt+2V2ZP/9CC
	0p8XAyVrG8uOVbR/ol6zzEaUmFBz/RP8O6VIgpFYPuNVbVb3RdQDLOfF81zELYZ8vGdQTPYqdFy
	WOBmdFd1YBQpY7UIhLhlEUSImtz1w+GIrpLU759CsQsutApnqTE/MWJGWV/7sRdpnVwZQzLUTbF
	f4ZRq89DMAoFbx
X-Received: by 2002:a05:620a:6607:b0:93f:2c95:658c with SMTP id af79cd13be357-949ba99c7cemr6486648785a.14.1796124997854;
        Tue, 01 Dec 2026 03:36:37 -0800 (PST)
X-Received: by 2002:a05:620a:6607:b0:93f:2c95:658c with SMTP id af79cd13be357-949ba99c7cemr6486644885a.14.1796124997396;
        Tue, 01 Dec 2026 03:36:37 -0800 (PST)
Received: from [192.168.25.64] ([94.155.124.210])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb853c9170sm1060616535e9.14.2026.12.01.03.36.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:36:36 -0800 (PST)
Message-ID: <962202b2-f33c-4c16-9383-b2d613be1e2e@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:36:35 +0200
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
Subject: Re: [PATCH v3 4/8] media: camss: csid-gen2: Report the hardware SOF
 timestamp
To: Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Cc: linux-media@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261127-camss-hw-ts-v3-0-e4b6ad98ce9c@oss.qualcomm.com>
 <20261127-camss-hw-ts-v3-4-e4b6ad98ce9c@oss.qualcomm.com>
Content-Language: en-US
From: "Gjorgji Rosikopulos (Consultant)"
 <gjorgji.rosikopulos@oss.qualcomm.com>
In-Reply-To: <20261127-camss-hw-ts-v3-4-e4b6ad98ce9c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NiBTYWx0ZWRfX1NzRmRs2gEVh
 PM3W5Uwv5ST/yVbNGrfoVff43LNiMYmLgI+YEQdViWZ10Zy10yByhcQyoWZXZnOV86LCksOrTJ7
 Fqzv8dJSb0VPZITmwFgZ63NjmPEqv4b2LtVbRvcfwebXzp0DZyGyY3CDTaJ4B7aAkBX8RfZdEP2
 vuksjBraj8jKQNO4fa0imm51OiThEKRom5rgqyz8SgADQH2EeM9w3kzGp4oARa/Q+X35E+pRVt1
 FF0nWeJR6GwvYqw4M793ovgLr29YYY/dbxZ+5I75J7koz2YkK2fUmCynM2hXU3zd44VigOP51vy
 ljwMU7uFL0kNYtyrgD12mryFlhY0Xm0vzioKE0iS3/I0YzGkth6Zyk2iTXNabLFoqAL0bjgD6rC
 y5GJqODtRjZRH5IzKAMriAy5ctlQW6JiFEtNUtyBLxR3SPBesodzBKaHNzKUqdYO7xUpUOM/xDd
 iQsCIjBSZgJJcuEGxPA==
X-Proofpoint-ORIG-GUID: WN56a7dj8snN7qE2wTkmZCiWOUXqJ48s
X-Proofpoint-GUID: WN56a7dj8snN7qE2wTkmZCiWOUXqJ48s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NiBTYWx0ZWRfX+Su7LOHIp/+c
 xVwoGDlXHVJgIzEsjSDssx/lcET+ee01Vm1EGJ5eySW1Q6Wip+TIL61kNfgeSQIAFX//qV8Q1XX
 szDSlioQNZasG5A+bioagH59f5XSBjw=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0eb146 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=eGCDHFSXubCXFTSSGhjuOA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=C1iuyIOyw383eEmvdYgA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010046

Hi Loic,

On 11/27/2026 6:11 PM, Loic Poulain wrote:
> From: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> 
> The CSID latches a free-running timer value for every RDI at
> start-of-frame, a timer that keeps running across system suspend. The
> driver already enables that latching, it just never reads the result,
> leaving the frame sync event to be timestamped when the interrupt
> handler gets around to queueing it.
> 
> Implement the sof_ts operation to read the CURRENT_SOF pair
> instead, and let the CSID core put it on the CLOCK_MONOTONIC timebase
> the event carries. CURRENT_EOF and the PREVIOUS_* pairs are left alone,
> following the reference Qualcomm Camx code which only interacts with
> CURRENT_SOF.
> 
> Upstream CAMSS uses a fixed mapping of RDI to virtual channel, hence
> VC0 => RDI0 and VC1 => RDI1, so the event id indexes the register block
> directly.
> 
> Signed-off-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
> Signed-off-by: Loic Poulain <loic.poulain@oss.qualcomm.com>
> ---
>  drivers/media/platform/qcom/camss/camss-csid-gen2.c | 15 +++++++++++++++
>  1 file changed, 15 insertions(+)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-csid-gen2.c b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
> index 85e9eaf78df75f95d5f44f83b45dc7a3633401d0..47b0881e9c9942eeeaef53d8aa6b466ca21a366a 100644
> --- a/drivers/media/platform/qcom/camss/camss-csid-gen2.c
> +++ b/drivers/media/platform/qcom/camss/camss-csid-gen2.c
> @@ -376,6 +376,20 @@ static int csid_configure_testgen_pattern(struct csid_device *csid, s32 val)
>  	return 0;
>  }
>  
> +static u64 csid_sof_ts(struct csid_device *csid, unsigned int rdi)
> +{
> +	u32 lo, hi;
> +
> +	/*
> +	 * The pair is latched on SOF rather than counting, so it can be read
> +	 * one word at a time without tearing.
> +	 */
> +	lo = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR0_SOF(rdi));
> +	hi = readl_relaxed(csid->base + CSID_RDI_TIMESTAMP_CURR1_SOF(rdi));
> +
> +	return ((u64)hi << 32) | lo;
> +}
> +
>  /*
>   * csid_isr - CSID module interrupt service routine
>   * @irq: Interrupt line
> @@ -459,6 +473,7 @@ const struct csid_hw_ops csid_ops_gen2 = {
>  	.hw_version = csid_hw_version,
>  	.isr = csid_isr,
>  	.reset = csid_reset,
> +	.sof_ts = csid_sof_ts,
>  	.src_pad_code = csid_src_pad_code,
>  	.subdev_init = csid_subdev_init,
>  };

Looks good to me.

Reviewed-by: Gjorgji Rosikopulos <gjorgji.rosikopulos@oss.qualcomm.com>

> 

