Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590732;
	b=rfXxZhLdPdPZ8f+MIbi1WDY+OZD6JCuZ3dqToD1EfzImdw6YEZxiMmECkXEoimsDCF6E
	 1VRz8+P1iPoVUQTA8lStYVNQ+WgpSAsi/5JywP55+exzrD7+F3nZBtxxx5eTP2kWanU4j
	 5QDt1RZNhxlECxvhV+jHW2K6X8mzC4tmGDwBP0E9I1MrIsC/cUUqKJ0GEdxF4tM00qZZZ
	 eBIjxlztG5jtEpFOfCZV5WCbjOPSuyrTbtwubClht0EqxjWzCE5QvuPyNoHe3NFgNFL/L
	 aXafC/V0VUcsODEOAdu41PZY+TvAos4upuW+ECVdyTcnNWiGMSe3aaagh+s3ZiGTgiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590732;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Organization:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S/R+w5073lDXxJdcQjswMJWlg/WL9tukcwFO6yF+aKc=;
	b=fi2z3O6l1FvP1aYqM4e1NQqBxAkzUhGt6ZuxXth992DbNc49eSDwcCVOoA5L8jI4Mrel
	 ObchhVyyAN4iHjINqGkFPe0B6uQvl6XArxWw0su+JAokyVU/9UNmM/1LxTJ4uCJqrpIxi
	 C93iKHykIhKyYxxNQ+940BhTqN4jPp0eNGMqkF/la8FaPedJQ7J3rNlcjdqnUyZRFesAD
	 C+ijo9Ue7buj7va1fZWelEmFxzpPAaRMcjRRzIrUKRsAJKi48J92rL9/veDzmI6a+j+jB
	 d8/xVxf9S0w1FYDjYgAQPEqDWH+7vRZJgnCc0PfHpNFoi8CBRfK4vKuQd0svj9B1adQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=liJLJYZ4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dzOxH0Gc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E7AD606A684
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E7AD606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=liJLJYZ4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dzOxH0Gc
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Psji1844289
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:45:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S/R+w5073lDXxJdcQjswMJWlg/WL9tukcwFO6yF+aKc=; b=liJLJYZ4c1+5bjXL
	xkz3EenEcSM2kz1Qfp6lEajaTXA28bUyTaCd9fxpaZdJU5C1NjsPe+x6OunhaICo
	XZKv/PhfW5kEKr7dULI/tnUPGrKo3pAYBk0qMOAAjPLQmzZRR01S7qrQtAv7Eglr
	lT7yOluLo7ThV/fLxvAfE7ri9wiYDA7Lo7h4nmk16+nHTrzmWRyYB68oU5rKYFLW
	pl5YGgjJqgJSCioCq12D74bsowgd936ykybRuzauiwOBT7Pb9amLZdtNYLWLy3om
	gYDT0ZFA2Y+QaFTKlmIDfRTWdRll8rvAm3/C3QPo6LtiQQtgFJh4PCSpGcoOzQH7
	/Mv/jg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp12qv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:45:30 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b960b7c547so1835633a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:45:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590729; x=1798195529; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=S/R+w5073lDXxJdcQjswMJWlg/WL9tukcwFO6yF+aKc=;
        b=dzOxH0Gc4uWsT+LVcPl2tTxGFTOwVZERt46xY498LMn0Ey8g7xW3IGWvPU6SSOrgeO
         cZSe6+wtxuwaau30YvcNzYHVicmd6jNQM9AQN6ganXfb3veYwpxUGWM+5jdjEg1EWuvO
         aAsFTFV9gyfn8Q/Hq+TH6pHHHhh7YXY6/zscYWVuS2D8JEw8pfq2Q3Y0fMvbpAV4jaS4
         PgTtgNG+NySaJc+zcY49hR9xm3Mz3m7XNfmzFKE+IGt2SObaUX+/H9ENHUC3uB2zNhqd
         dloiuwruDAGK/b48suQvBt6at3hM0g6MQBI5BdOmJQ/hWZx0kfigTB89SWpEawkBYtSZ
         zFHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590729; x=1798195529;
        h=content-transfer-encoding:content-type:in-reply-to:organization
         :from:content-language:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=S/R+w5073lDXxJdcQjswMJWlg/WL9tukcwFO6yF+aKc=;
        b=IcYZOvDOtjQC6laAQTmTJ7EITGsALi+zEeqqBPbYeZ0SzQlTAiKK/qtBMJNsOD8UJq
         RH50kBQ3//8nWA+0B7/XJsrno8KNCiBtZyM9W8zqtjuW/e8VTJ8KoIezY6C/biSKeH8h
         4ZKE+k5mRpozj5vaYQXftvFDG3FqXcrsmlr98MgSlCkl9Uwc7GZ4pe91mNmIPbj4tT2g
         IGCPywi4weXKWl84RMa0XkIgdmbdD15Fz6Isu1W7RG1CouUerqaiVKxkltTtUDQDoCz1
         2QbnKv3EsApLSDip3hKJakq5zUWBZ8x/N7xsY0QLGvt8eSh7JSaFqy60eyUbC/SyBm1H
         WuOQ==
X-Forwarded-Encrypted: i=1; AL+hErGgQijZ3pxNrq9d8YO2m+CfCaFt/g3wqRgsZLiFAwkKLPckL0yEB9S3wyahAw9gctWsRV8MbaEBOCQIKoA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvEQTa0PCvolAMTQPWPzOUI6nX7YNLjZ1jbg65JxSvWbZDS3Pf
	GoDJCUNMDj0bt9PtN/tzd3gTpIfr/GlBjKNcE8GQ1YI4u7AohI78KalAoOzincUt9Hf2VjQ8gGy
	UHhx10s1j2QY1z1ffhuYgg+VV/7woQxusrJN10ZmYH1cyPXA3SKlRDHIq1/GPnYjQu48=
X-Gm-Gg: AZFdTZeO+/W3LoAoc66Zd0H3IVJJjNALMs9XxMAKP/XkqAFjKfGhfFzT7iDJlmRYeNc
	z943V8sgQifIicwypYLDUqElh7ezevnSwR1KPwcOOWFT9RQeSUwBRrtTRb3Jo8XkSoxQKY8Lep8
	XYpU8VbYP3gsOyTgA4UTDp0vzPNaKMWqxFk6/fzMMFc74nvE5sETCyKtE0TdoIv+e2TyJG1S5yR
	RNQQT+SYR4jef+pMcz3Bwdjk2ai67XcMK/h6Tsu60ko3hKu8WCdgrJu8/v2FCmuzk4QD1o06MQN
	L+WB3RbY84upaP31FmFmkiLyUzhpJfNpTNq22Ut7PXhvN0IaBZSzIjR54J0OQEYDsvpbIhOFBRV
	ik/i4e5YbPOM7q0OmbY0U24vcjrOpWUJkMZR1VPM0grNZLEqcfnEaGk7b4lnZsYOUw8DusE7M8o
	tfiX4dc4yiUrw=
X-Received: by 2002:a17:90b:35c2:b0:3b4:12a9:2dc with SMTP id 98e67ed59e1d1-3b96fe84cebmr3854955a91.8.1797590729062;
        Fri, 18 Dec 2026 02:45:29 -0800 (PST)
X-Received: by 2002:a17:90b:35c2:b0:3b4:12a9:2dc with SMTP id 98e67ed59e1d1-3b96fe84cebmr3854914a91.8.1797590728291;
        Fri, 18 Dec 2026 02:45:28 -0800 (PST)
Received: from [10.218.26.96] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98db76246sm1448318a91.4.2026.12.18.02.45.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:45:27 -0800 (PST)
Message-ID: <ca0d485f-8fa0-403f-ba72-ae9667788238@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:15:21 +0530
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
Subject: Re: [PATCH v2 4/6] tee: optee: Register TEE devices on the platform
 bus
To: Sumit Garg <sumit.garg@kernel.org>
Cc: Eric Biggers <ebiggers@kernel.org>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Neeraj Soni <neeraj.soni@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Selvam Sathappan Periakaruppan <selvam.periakaruppan@oss.qualcomm.com>,
        Basant Kumar <basantk@qti.qualcomm.com>, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org
References: <20261111-ice-migrate-tee-svc-v2-0-29d19f6c92ab@oss.qualcomm.com>
 <20261111-ice-migrate-tee-svc-v2-4-29d19f6c92ab@oss.qualcomm.com>
 <179757968833.13118.764308325163513742.b4-review@b4>
Content-Language: en-US
From: Harshal Dev <harshal.dev@oss.qualcomm.com>
Organization: Qualcomm
In-Reply-To: <179757968833.13118.764308325163513742.b4-review@b4>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: VSIvon65w-jO8985IDd1PU4_rwsCaTm7
X-Proofpoint-ORIG-GUID: VSIvon65w-jO8985IDd1PU4_rwsCaTm7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX+0XBIoA3gHZM
 dO6wkdfJNazfqvZ7P/p0aw6fYn0Q8WXCGUkHetB5BLWnTPLgfdr5saDzemcj3dlvLwlDZCBGdte
 FObF48WNqmEspVtlOqWqE3/K+IeZeCi3sVNcYVIC3fH6eIc1oSI5FUBu/OKdlSWSCAWY8SBhXx0
 THBgXSzuMPdvyZGAZSAYpaZ98zsObEVm+YyurQNyzo49HQqS+23HfIsPTKrFXrZVL7d0Cp3NEG/
 eqa6SyFa7WLqihxQuGjFix02D0uv3QPqEwCZyACNmn0D1xsbs642oO5eqohmzmBHfQo+pYlop0h
 RiJzZaa+TwcVhPg3EVN8eRmqrGXuKdWRai5eZd5tzd+qFnC7bKMh7gXgaQviJo8PFT0chXMOcAt
 MgDwrBcRzG2wSGKPLQnDCdEGuuXS/2y5BxAnx0qw9IeMjRtsQHdGbTIvkJ4zWL9h6ZD5PeK9QSK
 gKeDXIDSxTbEaiP4XPg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfXxJLwfwI5Nqna
 XYQi6doYQx2ho7kn7n8BDfNdYKs31Zqfev/9XkoXnaMkUVpYmGOLXaIco4Cy2abuqBYLQt5IteK
 CjUZKddF7SJBejCOfxNpNwXJ4UQMnLg=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b250eca cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=I-NXzGQ5lGgM9EOJLe0A:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180042

Hi Sumit,

On 18-12-2026 01:11 pm, Sumit Garg wrote:
>> The Qualcomm Inline Crypto Engine (ICE) driver is an independent platform
>> driver which polls on availability of a TEE interface (SCM driver) before
>> checking if the ICE secure service is supported by QTEE by querying the
>> qcom_scm_ice_available() API.
>>
>> The TEE subsystem currently does not provide any way to notify regarding
>> the availability of a TEE interface, i.e. whether QCOMTEE or OPTEE have
>> probed. And so when migrating to the TEE subsystem via an ICE TEE client
>> driver, ICE needs to defer probe until the OPTEE ICE Pseudo TA becomes
>> available on the TEE bus. This means that for OPTEE builds without the
>> ICE PTA, the ICE driver would indefintely defer probe and the dependent
>> UFS/SDHC storage driver will fail to come online.
>>
>> Add support for optionally registering the back-end TEE devices which
>> represent a particular TEE (say OPTEE) on the platform bus via the
>> tee_platform_device_register() API. This allows drivers which poll on
>> TEE secure interface availability to be notified even if the TEE service
>> itself is not supported.
>>
>> Signed-off-by: Harshal Dev <harshal.dev@oss.qualcomm.com>
>>
>> diff --git a/MAINTAINERS b/MAINTAINERS
>> index 1d0896c4bc8f..b3458213848f 100644
>> --- a/MAINTAINERS
>> +++ b/MAINTAINERS
>> @@ -23017,6 +23017,7 @@ L:	linux-arm-msm@vger.kernel.org
>>  L:	linux-crypto@vger.kernel.org
>>  S:	Maintained
>>  F:	drivers/firmware/qcom/qcom_ice_tee.c
>> +F:	include/linux/firmware/qcom/qcom_ice_tee.h
>>  
>>  QUALCOMM INTERCONNECT BWMON DRIVER
>>  M:	Krzysztof Kozlowski <krzk@kernel.org>
>> diff --git a/drivers/firmware/qcom/qcom_ice_tee.c b/drivers/firmware/qcom/qcom_ice_tee.c
>> index 694aa05847f0..39f7094439d9 100644
>> --- a/drivers/firmware/qcom/qcom_ice_tee.c
>> +++ b/drivers/firmware/qcom/qcom_ice_tee.c
>> @@ -5,6 +5,7 @@
>>  
>>  #include <linux/kernel.h>
>>  #include <linux/module.h>
>> +#include <linux/platform_device.h>
>>  #include <linux/slab.h>
>>  #include <linux/tee_drv.h>
>>  #include <linux/uuid.h>
>> @@ -22,6 +23,9 @@
>>  
>>  #define TEE_NUM_PARAMS				4
>>  
>> +/* This represents the back-end OPTEE device */
>> +static struct device *__teedev;
>> +
>>  struct qcom_ice_tee_private {
>>  	struct device *dev;
>>  	struct tee_context *ctx;
>> @@ -281,6 +285,18 @@ static int qcom_ice_tee_import_key(struct device *dev,
>>  					     lt_key, lt_key_size);
>>  }
>>  
>> +bool qcom_ice_tee_is_available(void)
>> +{
>> +	/*
>> +	 * Paired with smp_load_acquire() in qcom_ice_plat_probe().
>> +	 *
>> +	 * This marks the availability of the OPTEE interface informing the
>> +	 * polling ICE driver that the platform supports a TEE.
>> +	 */
>> +	return !!smp_load_acquire(&__teedev);
>> +}
>> +EXPORT_SYMBOL_GPL(qcom_ice_tee_is_available);
>> +
>>  static bool qcom_ice_tee_has_wrapped_key_support(struct device *dev)
>>  {
>>  	struct qcom_ice_tee_private *data = dev_get_drvdata(dev);
>> @@ -398,5 +414,30 @@ static struct tee_client_driver qcom_ice_tee_driver = {
>>  
>>  module_tee_client_driver(qcom_ice_tee_driver);
>>  
>> +static int qcom_ice_plat_probe(struct platform_device *pdev)
>> +{
>> +	/* Paired with smp_load_acquire() in qcom_ice_tee_is_available() */
>> +	smp_store_release(&__teedev, &pdev->dev);
>> +	return 0;
>> +}
>> +
>> +static const struct platform_device_id qcom_ice_plat_id_table[] = {
>> +	{
>> +		.name = "optee",
>> +	},
>> +	{ }
>> +};
>> +MODULE_DEVICE_TABLE(platform, qcom_ice_plat_id_table);
>> +
>> +static struct platform_driver qcom_ice_plat_driver = {
>> +	.probe = qcom_ice_plat_probe,
>> +	.id_table = qcom_ice_plat_id_table,
>> +	.driver = {
>> +		.name = "qcom-ice-plat",
>> +	},
>> +};
>> +
>> +module_platform_driver(qcom_ice_plat_driver);
>> +
>>  MODULE_LICENSE("GPL");
>>  MODULE_DESCRIPTION("Qualcomm ICE TEE driver");
>> diff --git a/drivers/soc/qcom/Kconfig b/drivers/soc/qcom/Kconfig
>> index 535c8619197b..8dc75c252f52 100644
>> --- a/drivers/soc/qcom/Kconfig
>> +++ b/drivers/soc/qcom/Kconfig
>> @@ -296,6 +296,7 @@ endif
>>  config QCOM_INLINE_CRYPTO_ENGINE
>>  	tristate
>>  	select QCOM_SCM
>> +	select QCOM_ICE_TEE
>>  
>>  config QCOM_KRYO_L2_ACCESSORS
>>  	bool
>> diff --git a/drivers/soc/qcom/ice.c b/drivers/soc/qcom/ice.c
>> index 452896b1858f..4844621b7497 100644
>> --- a/drivers/soc/qcom/ice.c
>> +++ b/drivers/soc/qcom/ice.c
>> @@ -18,6 +18,7 @@
>>  #include <linux/platform_device.h>
>>  #include <linux/xarray.h>
>>  
>> +#include <linux/firmware/qcom/qcom_ice_tee.h>
>>  #include <linux/firmware/qcom/qcom_scm.h>
>>  
>>  #include <soc/qcom/ice.h>
>> @@ -132,7 +133,13 @@ static bool qcom_ice_tz_ops_registered(void)
>>  
>>  static bool qcom_ice_tz_is_available(void)
>>  {
>> -	return qcom_scm_is_available();
>> +	/*
>> +	 * Both back-ends should be available before we check for
>> +	 * qcom_ice_tz_ops_registered(), otherwise we could pre-maturely
>> +	 * assume that TZ does not provide any ICE secure interface.
>> +	 */
>> +	return (qcom_scm_is_available() & qcom_ice_tee_is_available());
>> +
>>  }
>>  
>>  static int qcom_ice_tz_invalidate_key(u32 index)
>> diff --git a/drivers/tee/optee/ffa_abi.c b/drivers/tee/optee/ffa_abi.c
>> index 702da7d98fbc..2c0065f3d9e4 100644
>> --- a/drivers/tee/optee/ffa_abi.c
>> +++ b/drivers/tee/optee/ffa_abi.c
>> @@ -1177,6 +1177,14 @@ static int optee_ffa_probe(struct ffa_device *ffa_dev)
>>  	if (rc)
>>  		goto err_unregister_devices;
>>  
>> +	/*
>> +	 * Device should only be visible on the platform bus once the
>> +	 * child devices have already been enumerated on the TEE bus.
>> +	 */
>> +	rc = tee_platform_device_register(optee->teedev, "optee");
>> +	if (rc)
>> +		goto err_unregister_devices;
>> +
>>  	INIT_WORK(&optee->rpmb_scan_bus_work, optee_bus_scan_rpmb);
>>  	optee->rpmb_intf.notifier_call = optee_rpmb_intf_rdev;
>>  	blocking_notifier_chain_register(&optee_rpmb_intf_added,
>> diff --git a/drivers/tee/optee/smc_abi.c b/drivers/tee/optee/smc_abi.c
>> index 51624443359b..85ee76173982 100644
>> --- a/drivers/tee/optee/smc_abi.c
>> +++ b/drivers/tee/optee/smc_abi.c
>> @@ -1920,6 +1920,14 @@ static int optee_probe(struct platform_device *pdev)
>>  	if (rc)
>>  		goto err_disable_shm_cache;
>>  
>> +	/*
>> +	 * Device should only be visible on the platform bus once the
>> +	 * child devices have already been enumerated on the TEE bus.
>> +	 */
>> +	rc = tee_platform_device_register(optee->teedev, "optee");
>> +	if (rc)
>> +		goto err_disable_shm_cache;
>> +
>>  	INIT_WORK(&optee->rpmb_scan_bus_work, optee_bus_scan_rpmb);
>>  	optee->rpmb_intf.notifier_call = optee_rpmb_intf_rdev;
>>  	blocking_notifier_chain_register(&optee_rpmb_intf_added,
>> diff --git a/drivers/tee/tee_core.c b/drivers/tee/tee_core.c
>> index 1aac50c7c1de..0d3c266b29c7 100644
>> --- a/drivers/tee/tee_core.c
>> +++ b/drivers/tee/tee_core.c
>> @@ -10,6 +10,7 @@
>>  #include <linux/fs.h>
>>  #include <linux/idr.h>
>>  #include <linux/module.h>
>> +#include <linux/platform_device.h>
>>  #include <linux/overflow.h>
>>  #include <linux/slab.h>
>>  #include <linux/tee_core.h>
>> @@ -1225,6 +1226,26 @@ int tee_device_register(struct tee_device *teedev)
>>  }
>>  EXPORT_SYMBOL_GPL(tee_device_register);
>>  
>> +static void plat_tee_free(void *data)
>> +{
>> +	struct platform_device *plat_dev = data;
>> +
>> +	platform_device_unregister(plat_dev);
>> +}
>> +
>> +int tee_platform_device_register(struct tee_device *teedev, const char *teename)
> 
> I agree with Eric here, registering a platform device from the TEE core just
> to signal that a TEE driver has probed isn't the right abstraction. Also,
> the OP-TEE SMC ABI platform driver is called "optee" too, so
> platform_match() will match it against this device by name.
> 
> And this approach isn't FF-A ABI compatible at all.
> 
> The alternative you proposed with a reserved UUID device on the TEE bus is
> also a hack, devices on the TEE bus are meant to represent services that
> clients can open sessions with.
> 
> OP-TEE enumerates the PTA based devices synchronously from optee_probe(),
> so once the OP-TEE device is bound, an ICE device missing on the TEE bus
> means the ICE PTA isn't there.
> 
> I think you should rather expose an API from TEE core to check when the
> TEE implementation device (in current case being OP-TEE) is available or
> otherwise defer probe until it is.

Ack. Thanks for this suggestion Sumit. I will try to add an API which checks
for TEE devices registered with the TEE subsystem.

> 
> Also, the TEE core, OP-TEE and ICE driver changes should be separate
> patches.
>

Ack, will ensure I keep these commits separate.

Regards,
Harshal
 
> -Sumit
> 

