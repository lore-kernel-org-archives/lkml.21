Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123351;
	b=im/kgA5w4CuWiq6TMYbL2nOZKKR6RA45z9m/t7qcO8xctNnGTtlCgpPAruYJHZu4hbmJ
	 k1MYkjo1VCWgr3/2ACw156ZhMylcM+Jti0KAaX1MtjD7g9rzRqUbLyuIdQXnBnFzbYs7L
	 vwNaXqUt9Tt0X2IVzf8mHf54JqROSpSM/jxejX4RajetTvJFid18XvEHjIBhcl24diEef
	 ioRZCIiZIi1/zxQHooaI56nJT060Q5cF9Ib1i6vrSAOd1RNvS/8NImHNnPp6CjONTQxTd
	 Z5HFqhmmWEDftGWj5HxyXPRJUZzxpILB4FkM4WNZKoaF0pIsH3CtzjTIASFvfqvZ4qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123351;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wxwgkjz0Af4gY7/S9VP+PXKf4Ty+I6HDYp8SeETwA3k=;
	b=lOs/Kr7s8ObU28jPp1g/iL78WFEhmgRqWMbUL6XsieohgM/Dz0Hv87IvdHtYh1hpvgmh
	 9tuBwgtlsmgHznv8GoeBRxT1QkziHY4h+eVo5VEESzdbY07E/xeJGdEPiDE59lQAUkKkp
	 LfK3kWp/tXEE7XEfbm9dZIJT6I/JS7ww+c6k6gBisaVvR9kr/ZYH7inknfOQlRagsxJAX
	 x3sYfbQXf4QHpf4/cIrwUk0iylqszh8ZaFa+JCRkIW68HCJsAsYBRaOzK6VG5p5a3MTeT
	 +vnI4zQ/bMCXLxrQGrwKuaCkvaUtY5ekcSKc1/h1rDNaIkUbjHdBGeCN6/Q51e+3u7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dEF6ic2x;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WSMdt5n+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E57DA606A32E
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 11:09:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E57DA606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dEF6ic2x;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WSMdt5n+
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ7Ni1722678
	for <linux-kernel@vger.kernel.org>; Tue, 1 Dec 2026 11:09:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wxwgkjz0Af4gY7/S9VP+PXKf4Ty+I6HDYp8SeETwA3k=; b=dEF6ic2xP0wf4gEz
	CzOE8RgP9ypCksyEsqV3qfUcd/3O690jxr6Y5/G9TWNCcuDrbQELQTbQPNhIB+Hl
	T/80uxsScnIMlOw44iNmW7yT22UfapEt+8jaUNSeS/boFKKv4eGyUEU6vSxKdjI/
	N9nGvEmKiOF8yCxK9cBazyNuBuNsyh+4f+8An2rHnmUj1rbHClgqSFL6DoVZLIPg
	2+QLgl8E8zKlBJhDywj7P0sE6ISChWmnbI8mQHOSXIjZ4pTM2sCtFsuqxQRkGCtN
	XAw/RIIlyn326rq1OYowJam7ZqyQdA8Mp5lSoRqKggT6R37Q8A6M5vmRQRXe4azL
	fkrqBw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadh3mx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 11:09:10 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93edac5877bso157270185a.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 03:09:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796123349; x=1796728149; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wxwgkjz0Af4gY7/S9VP+PXKf4Ty+I6HDYp8SeETwA3k=;
        b=WSMdt5n+4eRvb2mYzaWuD9ojlBbnawx2km5sPd7m+bm9iGLorN4Em+znOJaswtRgGZ
         5NmTnnESkB2KQzlX4chRp1VRwE41rlUkjsNUO23P+zgkl7ZEEMjF/EOHdk3UZaYBPIoc
         dp8eQN3HmVo6Sll9AYLNm8V9Te8HYUwT8ZYN3jJGjBykxYZIjMtKaKNAwNYJvWLkwwkg
         UQOkhW5wzm9OyfT3RdgOlImsvnBvosUd04t006jGxyATBZBI8oPugAInscyWUS8HQmPs
         QNL5ym6RsrAdBeqM05GTtMhh5BpPVfessYeYMN1UGZzdsjPQokO2ah08G9N5wJgKN2C7
         7EkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123349; x=1796728149;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wxwgkjz0Af4gY7/S9VP+PXKf4Ty+I6HDYp8SeETwA3k=;
        b=Pf2db2u8d4CWTSsmK1KO7frmd7SXk4siTHQQDUOkP/mh1R1mQUSJ7pF5+wspN/UlGZ
         K31yrOKsrKE8+ZnR+23+FVpfwRf9lQ0H47G7ISlo3N1CEjGcjsIR4u6TPjUmzI/PpQQq
         MQtvbVupYDBP77xu5AYizOsVv+knmMswVWz3F/uinonxnJbeVCpJnvrCUiB3ulFk3kNs
         /0XD82VxlWjhuqqnSk048cdMuScpVArgHMdlZeD+4RX6ZTJw6e2V9EdqeakBASxa9SJY
         EJZ8sNRTpW/kKDW66+R6lVNwcdm4aWRJH8pwLgxWgwOG2TO2aHDYN59446XoLHnA4f8A
         WhDg==
X-Forwarded-Encrypted: i=1; AL+hErELHc6Ykjm4AePCy94cClT32SoLevSy+Wib7RdrTx9hB4uiZ8H1isdtS/eEgcDJhIiD8vZ+66IABlWbDEM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9hlSgpK31/1a1qm/DfuCqG1YjNxxr8HFqPPqZMXdwcv7JNvXSU
	T//ae6rkm91yV9Rfdl8bxy9YaLn9CFFVOi2bXu424e+bW0g7vwgeCL/2+QE0ETcEKEDLk6lrBLu
	Mf++i0Sd5ggfZtEJT1eq60z0gPNi70EFuIWPJi/Bd4EsCoXsZF8x++oFVhc1pJjmBkC8=
X-Gm-Gg: AZFdTZdY7E57/bm2GvlOwzmof1WXaATChW63M5vA3sMQ4/NDwK6eGDet5lGS1jMqQoh
	OOV2wFXzLgAm3WkHyXAMeqFLSsweACNex7h3bKW1VTEZWX08oS02aBR89umxVcAui4vf4eAVjOl
	A5oHdsjpHnIhY0Q+qcUC+5TM/QYI7IVQ3EX1TlAL2r/TkCYqOAq7TBldHkjKprocxDu46i5jVE6
	VRKfpE9+lZRvQnE8tGOpgh+kR5wYog/ePzD1+gYyPFRghd8N0AIvehwXG8n8b+pXWPBaIfCHC/u
	KxgG1qfDtDTVTHdPSdvWgK4am2d8UKkII6JLiH0Rf0XpvA6o6dTWOQoDBjjMLVsncLRJqoa8EBf
	cWM4EFVmPqJNtE6Uag072XJynz58drLjHRgtpXTkGneVA93Yo3T77xl8qntyG8Jm8ZlJbnA==
X-Received: by 2002:a05:620a:219b:b0:949:aa1b:1243 with SMTP id af79cd13be357-949bab2c992mr7022603985a.5.1796123349173;
        Tue, 01 Dec 2026 03:09:09 -0800 (PST)
X-Received: by 2002:a05:620a:219b:b0:949:aa1b:1243 with SMTP id af79cd13be357-949bab2c992mr7022598885a.5.1796123348671;
        Tue, 01 Dec 2026 03:09:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1240050066b.64.2026.12.01.03.09.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 03:09:07 -0800 (PST)
Message-ID: <ce316693-ce9e-4b7d-add5-f220ae1d8e37@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 12:09:05 +0100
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
Subject: Re: [PATCH 2/2] power: supply: qcom_battmgr: Don't limit the input
 current of chargers
To: venkat.yadlapati@yahoo.com, Sebastian Reichel <sre@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, Joonhoe Kim <26rote@gmail.com>
References: <20261116-vantage-battmgr-v1-0-7b59157377b7@yahoo.com>
 <20261116-vantage-battmgr-v1-2-7b59157377b7@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261116-vantage-battmgr-v1-2-7b59157377b7@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 3uGiHKYFiSHB5PGl6yugp38a9qXY0qn5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0NCBTYWx0ZWRfX/x6Qy21P9xBS
 qqcqU3ruXngmjHMppxhOeGL2F9rsR8vYa118dej79A6SZvfvmN9wxDObWV6Wl68bt5wSgEnlkgt
 8G051r8uenn9XkOsJfxcqd3B4VPpQuEOqyBlS2d6Fz4DFq6i46IrGO37AVsAuZ9ZP4h5q/QllyV
 facLlWxvJmyVf+YVeTMGSZXRsO18H5uV7E85VPVVUDQrpWl0gsKfABz3slG+1ySfCBGQGxmw8m2
 24LO5iMnz4fEj1y3D7oNR4PuaUYcdM/iolIX6aEtrZCRI+MzTIlizO5cqvNXvpI+2MJcCDFiVIU
 H+857ibQAVpvju7DN0XSp9YdBkRCO5TEyvDN6zDc2EDdNHFKunSWiLwodHyeQiDoQY+b3PbK5dP
 x/xfuh80aJTrXFAEalQ6AJUJkRuQMzos7Z3kv4RTQirmHXoEnOsGKlpf9nXcS8OCFWYdiljj4u1
 dx0P6JCrsqXNdkFh7jg==
X-Proofpoint-ORIG-GUID: 3uGiHKYFiSHB5PGl6yugp38a9qXY0qn5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0NCBTYWx0ZWRfX9n6NMmBqtAXb
 2WQnUF095O1XWhCDDAXTqG4ZbANM9/uVijoQqZsWfY69gSXHH+Q5EdgEs3NNAobcx7+FgaWpmrm
 T6RQY4ZAQIUouBWQdomyoqeIKDgqtcc=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0eaad6 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=CjxXgO3LAAAA:8 a=TWAdF1c_HcVIY_oOpawA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010044

On 11/15/26 9:20 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The input current limit of the USB power supply is meant for the current
> a USB host grants, e.g. after enumeration. Like the downstream driver,
> only apply it to SDP, CDP and USB PD ports, so that a dedicated charger
> is never throttled to what a USB controller reports.
> 
> Assisted-by: LLM
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---
>  drivers/power/supply/qcom_battmgr.c | 18 ++++++++++++++++++
>  1 file changed, 18 insertions(+)
> 
> diff --git a/drivers/power/supply/qcom_battmgr.c b/drivers/power/supply/qcom_battmgr.c
> index fde9704d0acd..db117cb64a17 100644
> --- a/drivers/power/supply/qcom_battmgr.c
> +++ b/drivers/power/supply/qcom_battmgr.c
> @@ -1152,6 +1152,24 @@ static int qcom_battmgr_usb_set_icl(struct qcom_battmgr *battmgr, u32 icl)
>  {
>  	int ret;
>  
> +	ret = qcom_battmgr_usb_sm8350_update(battmgr, POWER_SUPPLY_PROP_USB_TYPE);
> +	if (ret)
> +		return ret;
> +
> +	/*
> +	 * The limit is meant for the current a USB host grants, e.g. after
> +	 * enumeration, like the downstream driver don't let it throttle
> +	 * dedicated chargers.
> +	 */
> +	switch (battmgr->usb.usb_type) {
> +	case POWER_SUPPLY_USB_TYPE_SDP:
> +	case POWER_SUPPLY_USB_TYPE_CDP:
> +	case POWER_SUPPLY_USB_TYPE_PD:
> +		break;
> +	default:
> +		return -EINVAL;

msm-5.10 doesn't allow SDP here. What's your downstream tree?

It also has a provision to reset this limit whenever the psy
type changes

Konrad
