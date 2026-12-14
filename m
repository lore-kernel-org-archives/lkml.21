Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797247182;
	b=HW/nhFnUqDjApfkNb7YQmvJ1ZwCZXZU30sIDaWYqm8aJUJIuotfXdKDsfjvqvEarguwe
	 mrnWlvwC2+9r9KKop75Gk7BuaNbcBOxGeAn5Dl6DmTHdUy3YwAOuRV9AXW/G5FuLdl7be
	 0iCMs6249JJmqXVUX5PT4YQtTBNzIT+WsgM+XSUIH+oBOaHCzCIuy86o5NhyOlFWVzNJV
	 OZD/8LbHjZPdqgSHvhyvolPMAbwgvFk6u9FTs+tNB0z+1hFUm8UjYVlc1tcQ8Ompzzwn5
	 JVp03c+Ka+8Rf/BsbMRtPrFkHORy6i2KiOCunkMwmSntJ+GaRW7qu5SY4mSupdW1HhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797247182;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=erNtG8nDJJKTAcjiKe87pRCLNfU6xQSmNUDHso/H4Kg=;
	b=qBPrE6PYrPwl7IpiN2fDSpbMi4P0idVYfy0ErZjAZD6iQPMjiektCAdLhNYvkMxQaBCA
	 toES+WxQBCJcATGy3GkHFleJYPUXlIZ+Y2s0ERCF+WJtO8gyLuOWOToRdhJ3YDy7tJBgC
	 NsnSSrSl5FiNSXspMQrmJBQpxFP3qCdcUAQfCEWn0tRfWWGRBUWux1y/5dOfhfCrPSxpX
	 MW7BU6NrfLJpJbz87UCejH4Rj1Y/lvuQK3moCv7+CbjNFd+M6q8w7sFMK3+/+02Vzor9m
	 VWScUtfzFt9YnPUwH+VFuYKQfqLIczAbSMLDv3OJRvjTpM1JDEU9yVQJUbHpfq3rwiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HbfWyewz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hXRjlBbA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65F85606A6A5
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:19:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65F85606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HbfWyewz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hXRjlBbA
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHK46039206
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:19:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	erNtG8nDJJKTAcjiKe87pRCLNfU6xQSmNUDHso/H4Kg=; b=HbfWyewzyTACeVPe
	qAfCAjHTfzWXFbf06ZCKft0In15bIv59nL3a/NPHsCNud+LNbjMGZIDxuUdBP/3b
	tf7ANX/x+4HAvc5yy6ibzZ9MJclAZxLuD+hsy2IMO4pTaKj3GU8jwd2tLKagkmzM
	6Ocp5sIN1abRsReE0uQ/Jd+jqRLpU7SQ4by6Vh4rrCMMljnuQnHyn3MuraRq5EHd
	IWqfZmO89H+tjCCPQfHylr7Nx3mijOA9RMiTXnTTwGAHjcPeulXgQFMTVUmVhpre
	56mY2y/6a0/TrZpI5bzxxuryL4w0jVOZUYu3FQSKi0bNfHZCFOxtrnbvFueb2nfA
	Dg+XHA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2gk1x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 11:19:41 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso9863221cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 03:19:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797247180; x=1797851980; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=erNtG8nDJJKTAcjiKe87pRCLNfU6xQSmNUDHso/H4Kg=;
        b=hXRjlBbAhvxm6Ytzq4Gt4eI9SoEMj5sMS7YlIarcAdwMk+KnWOAkIJc5LEEzacyixZ
         OBWyDfeQ5u2ARwqR5cDkIf8pzyCqB3zpSMZT+9s7OHNgXmbEbs4vDOrzF2rDub1BIiRq
         FCQRHPdRzb0MCcf93ZOw6MZX0rDUc5jv2KFlsSJC6v7KX9I/FM8/BIe3D5x7hLpu0GEH
         CfnxasexdavY09fCPyszgAw4n77xBhQdmNsoLSWkczLHArgvoS7r4stXy1Okhx9JXext
         ABEN7LJjqX15xoEqPcMQ2X8vdTTHArEWL7ZRyfB2Iz/OZ2QNl8uu0jWD2NnETgJ1P+Ka
         xNoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797247180; x=1797851980;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=erNtG8nDJJKTAcjiKe87pRCLNfU6xQSmNUDHso/H4Kg=;
        b=DWgmV+seXC9NEykgAsWQtnGm/+c7qDLGvXaLFxdAAXgGBBgB10ME4PrgmlqbTf/18H
         JjdyXv8YaIimAUz40sQBmG+iXqTWdfxu/JByZotAKMBI70icoJBFRVhgNBb9bSA7lC6C
         ZCkcjmg6nzPxmxjk4W9D26KeTKIYFWtyHdMLkZi04R8QW+DMr1Fn1LDjkefUHDTi1lcl
         fFHj3FGjHVDdO5VHZYdGRi/mz7Kb+JpB6aZLWyeQey804vRH54b+3X4TPDiOx5VBIw1I
         MA8n3IFnS45ftvK8gGbEJiNjq3pM2Do0WYLDQ4bveGpdPAtbZ5WYp3WI/9Bm8/oDhYPj
         5MRQ==
X-Forwarded-Encrypted: i=1; AL+hErHLrj0A1XM2K6F7H3WYhdl5xHptTgIdkiD4/3ru0VhajlCCUnDZtTTjX4jfvsGS0EfeVd8KWqyMHq8l8xc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/vFUv0zuIBvXEs3Y+LDW+ieqzf279O5XHHMrh1ZC3N1iQgeMn8
	5/CVAtFkwocTUPZpQUmEpD5+m6RuPj/R9uHBW4lajPdzhsocp5VZEYnfbekvJpXRyMFFWzF8GFQ
	4YCE52znGuyIUedLbv2foAREum8FEmw0GtFjA4qDbX0V70eRPPVa8uwHEuw4OHk7IXbM=
X-Gm-Gg: AZFdTZcW9yIa/UlBuYMF9pJM2ZVhuN/hQmGiXwjk5qXWEJNL+SrE5kK+K1nNlmoPiRY
	t1+RtuvA05hJ8gHyyrokIFlKmAgq3NusK/NlGfemwutVlMu9/ayOUuUltmOmvBZjbfp9w9c8zyw
	F5Pckf7V+Og63vL5jGSpbkMBSQgdwisoK0kp2caj4HNZ5znu0CcsDVRNE4qJsHCXes/Ql23mHva
	3EXxFgjysnhVtPsqVL916DfdS1GpTjGB/wrfCmgXTaD9ekfUOiZDjsT4ayw4Eg4NkzwBK8Y7bnq
	utFDMMJvQZouLyGGDzvoOWnDtIPWgCIc4PIGm2l8/gwKBdfgOL7JUwahWTL2nzWA91TESL+dPaq
	cTw7sHusTlKaRY8uht8U4+KhekFknnd5bolDOMpoWLVwJB2gv3l8aPJOHEthzD+Oottz5I1s=
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr128704221cf.2.1797247179890;
        Mon, 14 Dec 2026 03:19:39 -0800 (PST)
X-Received: by 2002:a05:622a:aa8c:10b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55ea6aa3ce4mr128703691cf.2.1797247179122;
        Mon, 14 Dec 2026 03:19:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a407fsm164485566b.36.2026.12.14.03.19.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:19:38 -0800 (PST)
Message-ID: <64f2d219-3050-4b3f-859b-72f59231503d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:19:37 +0100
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
Subject: Re: [PATCH] regulator: qcom-labibb: unwind failed OCP IRQ setup
To: Yaohan Li <shunsheng1218@gmail.com>, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>
Cc: Dan Carpenter <dan@pereq.eu>, Dan Carpenter <error27@gmail.com>,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201070615.3115855-1-shunsheng1218@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201070615.3115855-1-shunsheng1218@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fd0cd cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=OHltUTHLaB8TlQOubOUA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: Xz6u4SGLOJzFvJH2zd_oxjdEcDfxTMYx
X-Proofpoint-GUID: Xz6u4SGLOJzFvJH2zd_oxjdEcDfxTMYx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX2/iZXtTXxMb4
 ShdzEQxfGs6K/YvNIfPkDGmLaAl9SmB7UskriQwc1H8ITUWWpbrhIs31CsrN+QnMdupr+/YO3Zt
 InAtrWNvA08bl64g/UrLOVwNJpm5QvytuOvoHFvL/+iD/ju806D8+9dkF7IKvSfSBWZCdN+qMT8
 SfP/Q6n/7XXDmsUetP59ZwW0n6cnFf1J7dbLp0akrDgSOk4JAIhqIkfuo3mjmzA9dFMnKBm//Vi
 VFmw5yu+4M+jeT5DbCzaGoNfT6P/oyslnOOjI2HtRwfopYAFrOkB23z06W8fpIg5CgBPZN+TGkJ
 NKnWJGee048ZdejWKDeto/OiEEsrHeVJeoQ5VGhox/pSztWi5CIb0TeeWqThea4nH4WLJhSQUDa
 mRiopPUYaYxKJ/S80ckVC0IFrKcDMlEujeG1k/NWZbc/FlCswNMsslJyRW5kcUZ8iS5P5kUH7fl
 ERKVNgsLiGHvvXkAkyQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0NCBTYWx0ZWRfX9b9qhdm2nm0E
 dJODXyN8jjOHFWl5KoLqLLYlXwiOiB9BPU23/RKqY8hWTCCvrKhiU14PukRHfaP+t3ZDB1Cp5Bn
 MeUiInP8FyGx3Nk2VwJ5VOWghCh9+14=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140044

On 12/1/26 8:06 AM, Yaohan Li wrote:
> qcom_labibb_setup_ocp_irq() currently requests the over-current IRQ and
> sets vreg->ocp_irq_done before calling qcom_labibb_ocp_hw_enable(), so a
> hardware enable failure leaves the IRQ registered for the devres action
> to release later.  That triggers a Smatch warning on the error path and
> also allows a repeated call to qcom_labibb_set_ocp() (when
> vreg->ocp_irq_done is already true) to call qcom_labibb_ocp_hw_enable()
> again while ocp_recovery_work is managing an active OCP event.

[...]

> +	/* IRQ polarities - LAB: trigger-low, IBB: trigger-high */
> +	switch (vreg->type) {
> +	case QCOM_LAB_TYPE:
> +		irq_flags |= IRQF_TRIGGER_LOW;
> +		break;
> +	case QCOM_IBB_TYPE:
> +		irq_flags |= IRQF_TRIGGER_HIGH;
> +		break;
> +	default:

I guess we can drop this entire hunk (as a preciding patch) to trust
the trigger type provided by the fw


> +		return -EINVAL;
>  	}
>  
>  	/*
> -	 * Enable the hardware source only once a handler exists, and turn
> -	 * it back off if that failed, so that a later attempt can retry
> -	 * without leaving the source enabled on its own.
> +	 * The interrupt is owned and released by the cleanup action, so
> +	 * its name has to outlive the interrupt: devres would release a
> +	 * name allocated here before the action runs, while
> +	 * vreg->desc.name is owned by the driver data.
> +	 *
> +	 * Request with IRQF_NO_AUTOEN so the handler cannot run before
> +	 * the hardware source is enabled, allowing local free_irq() on
> +	 * hardware enable failure without racing with the ISR or worker.
>  	 */
> -	ret = qcom_labibb_ocp_hw_enable(vreg->rdev);
> +	ret = request_threaded_irq(vreg->ocp_irq, NULL,
> +				   qcom_labibb_ocp_isr, irq_flags,
> +				   vreg->desc.name, vreg);
>  	if (ret)
> -		qcom_labibb_ocp_hw_disable(vreg->rdev);
> +		return ret;
>  
> -	return ret;
> +	/*
> +	 * Best-effort hardware disable on failure: a failed regmap write
> +	 * does not guarantee the hardware state remained unchanged.
> +	 */

Please have your clanker grab the last 10'000 messages from the
relevant mailing list and adjust its style and "sensitivities"

Konrad
