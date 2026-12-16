Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439143;
	b=wvnq9Yx+Sg2+pQ3gnXkHJqanfWIReyY46SmV47f/5jhHgq1ouHVTTH6J5vq3DEaYcuzC
	 SjREnCwrcg10z9Lc6SClPbErPbBPBdgk91iIx3GRHN0dZnzdaHIwarARTz2/2Ugz3Fl6e
	 mFWgq7DhYVxRyt5MYg4JiDejAGmwFtuKo8Fn73Sen1zw++0Su+RIE9bcnFCi59F6Qtxux
	 It/j/PYwuoCGLAPZJFcgGpSyQnM2zHbD+4QqBDtA1ERRBijxhnNT1GYtwjuOXAvWTf+NN
	 n2zIeDnOkyg7oxvhMTFmyQMCaz6SQZKlAMdno8KDF2ulTRw6OWCYr7DD78GbLaVXaMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439143;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yY6nN5Bu+GZHaZS7dccDowPDEQTRXCBEgD0oz5NA/jk=;
	b=1wrl9jRvacfFXp6eWW6raXrd51tepy4l6efnQ6unQcuLGtzfDFLWqeXQaDDRKqN8TIXX
	 HFW9alHoD175UysatakWg6DJzx4av+XnKeJgUAV2Uk13z/LbFxBw519HPJaZ9FB3Dn+We
	 KUTHE9qRVNyiDB2ZScIwWyI47c32TLlksT4aBYJvpapFrsGeDtcRzwljoTFwM5aDm4Lce
	 1NnuLArZo8HCJ9C6QkmsS33KtJ2vLv1mKPy5uDh/SgGzTU0XLoS/r9d7fdPjl4SOTmq/8
	 P5aOQmBC7NXUVfqhd8PFnEMAz3dpn2EXeAMBcNpGGsi9QaM73GUUBv9UJGdBLw8ytCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ant5H05e;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QJE3HHMr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E1D9606A32D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E1D9606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ant5H05e;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QJE3HHMr
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGFpEf82019222
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:39:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yY6nN5Bu+GZHaZS7dccDowPDEQTRXCBEgD0oz5NA/jk=; b=Ant5H05e+wdhr9Kw
	jaOOQpxIfjYuReltu+QVPOT8p833rfrSZSwH8a+5N6kap1mlvOB701oGej/enokk
	gqjCXbVMxGHu3fMcVVvi0V9RubuCWeE/NmCxxHWDbV0N9/gDnsdMPRArvb5/2QDO
	vW7EU9XCcKKpY5DIcWZLfArYl2Fbc6/1e2+p02cYfYE1o0rruOzBaW4Wk3ZMhgOd
	TTuZIeittymYqroY9+3VjqcOO0XcM95V/43pYU25Nc8sd4bDUFd+qi4U5uCrvFWo
	4dBIGhfB8abRi9wDMR2KbX7EDAq4M9PdRMcJJaOIPU/voWyaj8KzblnJgWvYogGY
	4Qt17g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse71d6c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:39:01 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-560471cf7afso3937241cf.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:39:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797439141; x=1798043941; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yY6nN5Bu+GZHaZS7dccDowPDEQTRXCBEgD0oz5NA/jk=;
        b=QJE3HHMrQY7/uMInjXsdXwAmQHiwwRxtzfNMbGNW2x4/49c6GTmWkkczL7lZlfSdlJ
         fJ8ukc+PJSN5tmcZzLkoA8Hs7CO4oHSIWs7UTrhcu7t7uWkLZleuE6rwD9Q2cURzW/lJ
         MTr3XHjiqgRWWRs9q+kC4d4nKT3uHTEl9bkjYGkluuAtl7b1NlzFL+45NgGM6P3YE7cr
         oujPTj+LvPv6urVskTvz+OdLfH6uyErtTe3bTjlxD5l0X5PPwvTQHBrGSZaPsHuEXQJA
         +WI7dg477pk47nel+ajTDMGt5gMMcocwTnh++untkQCWNz0fZyO84XD/9sZeoj7dzgGL
         S+vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439141; x=1798043941;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yY6nN5Bu+GZHaZS7dccDowPDEQTRXCBEgD0oz5NA/jk=;
        b=OZoegXxCR6dQM4yV9EfhgoTNmJUsAMkYnlXyZPG8AkEe78bpeutZUb29GMsPLbupf+
         M79DKjBM0HPJXvhzFoMnbtSFCghNJha9cGDXX7N2nf2yc0lZ3Wpo8V/TdLgHy6gvGXMx
         y4+fut7ihUvC7KqPvrRiSq1F6gs6aI00daaVa5uvvQK2+XepthWR0ohxeST4kf7befM6
         RWrFRczjSydTV1dM5YpixJLG2/Yle2SOlH51nxxBpa31JiR3/3yhmyOrdCD2ZLSXhoGz
         Jp0GwlaX5I6ERFVmxACqib+joErEbrGjYOu8qa5NcikbR/bbN6+v96ddKtk94C5hHM6A
         K64Q==
X-Forwarded-Encrypted: i=1; AL+hErH//sEhqQeqFruRJtG7REgNr2Bx0HZDarl4AU82I/R1eZXVaRYiy3AAKy/EMe6oYCSQjrlmGNbsOpg1wy4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1Nw2qJOz2DfiVzJWjDYoPjVrmt2O/wiZNOh9um6hWMXMhMDUq
	Tz4eJe0jLVLCcbrR2zo8MJFEA+2JRkiwZr+x/S2U6ELcXw+r1Eah4v3YmxVEdlX6RvQPz29UNnM
	YrEO0jd1zgcpof2FRKARGgcwis/Q1UdCJsd90+oU7/C2yMe7/iDS28akmbBZaGOP2AjY=
X-Gm-Gg: AZFdTZcH6571dVQ6FzZaLMyynewM0xPWUfY47w78WXQBQK9zi4EigfRx3Kt4T5bQ79a
	fcjU5oiO4YtpjymZ/ph+PPJd4Z//cc7Qy79Ydnp8rzU+n4fI0yMMrrGIHisM/3mFHHDpVkj0NOv
	24s44IxSTwsWfZuXKOfDM+iSuGy9pcC072V1p5Rq5PQe7AJ0qk1EEPClXhOz1Yzx3Dj8xyeutAx
	nxjpVUjuVMGYdZ85MqP3qLD8a5FcRZFj2znQZZmiIWa+yBI9O62nY5JQAxm69qADA2HRvRwXgXj
	KQ4cO0Cm4WSt1JXyCHUo5NEGMO0/+YUqGlXJJBY105xi9lCUkcucGikip3gkA7aOIu7XIo44QpA
	dBNdZ2X44uJ+aSfiXDWxnxCHUUqxc1Z7AfibiujLwLNv3FSiTmZ/5kE7iztZLCweNmwjyTaT5yw
	O+87sb+zyjard1K4fdBRVTUE34BGlLb1t/4fpM3TE1G2xplpvrltU00dz9CozyurU7s3r2Nyy7S
	2UKPuXHWMaSdFYmSBN6cqdhCarRfe5FEpDj3jFd6LhvsnfoQsLqfq0=
X-Received: by 2002:a05:622a:7a8c:b0:560:43f5:bb89 with SMTP id d75a77b69052e-56043f5bd28mr24298681cf.66.1797439140842;
        Wed, 16 Dec 2026 08:39:00 -0800 (PST)
X-Received: by 2002:a05:622a:7a8c:b0:560:43f5:bb89 with SMTP id d75a77b69052e-56043f5bd28mr24298351cf.66.1797439140274;
        Wed, 16 Dec 2026 08:39:00 -0800 (PST)
Received: from ?IPV6:2001:1c00:c1f:2c00:fa97:33f5:8404:56d6? (2001-1c00-0c1f-2c00-fa97-33f5-8404-56d6.cable.dynamic.v6.ziggo.nl. [2001:1c00:c1f:2c00:fa97:33f5:8404:56d6])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90830sm96792466b.14.2026.12.16.08.38.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 08:38:59 -0800 (PST)
Message-ID: <f7df5836-75e1-4e61-8e4d-489510a22c3e@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 17:38:59 +0100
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
From: Hans de Goede <johannes.goede@oss.qualcomm.com>
Subject: Re: [PATCH v2 2/2] i2c: cht-wc: Add Athesi RT80 charger support
To: Kennedy Cheskaki <kkituyi@hotmail.com>,
        platform-driver-x86@vger.kernel.org, linux-i2c@vger.kernel.org
Cc: Lee Jones <lee@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        linux-kernel@vger.kernel.org
References: <3a4455ff-77f7-4c24-b1bb-dc4f9bf07574@oss.qualcomm.com>
 <20261215211327.11875-1-kkituyi@hotmail.com>
 <PA1P192MB32600499F33732355C63D98AB75F2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
Content-Language: en-US, nl
In-Reply-To: <PA1P192MB32600499F33732355C63D98AB75F2@PA1P192MB3260.EURP192.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfXzm6s2nQeWSGS
 ZPaleMbHe/m2go3FG0gHr6Lisb4rAmmJXjjxnFdzN5u9nuydFfE23RPF+gw0VIKiAPJmQiRHE+z
 YW9DY2sVly58OsBMWwVPjS6Ls7pykOA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA2NiBTYWx0ZWRfX4ObAT3ASv6yE
 PJuyT1jBZr85xnLiOuXydq2p5LbtpYJRE/2V2blxX9WNbh8nKmungkBBKtOkHaG1q1L00IWIfaT
 2a1egDnONIPopiVmwCxDpfs420tpnp6lsU4t+rHiZgyZL5XxTmomCdx5qSxsNADAmfJDAg++Ti2
 a51bvxzNRPpgNB2hTlvasz5rsFSDYpLQX+KSrRPlp+kDvx7ji7EAlI0mrtsf9j2RKSy2fFqAzOE
 Tw1rKc0QqQROw9k7CCXu6FcgWbv58R8zyyZZGo3t8PZVgOZ3+OxeRTdlwbrwcrFA8Cl4dyog9ty
 OyoFllIhgLnheXhwwBbboThuXH+NQ32tJWE7TSzGPBJnUWy4O8oFtCL+vk2iUsTbwaguhAtvhon
 aqlaC2/fLjEBYQ0fftfHURZ1M8bGQtzGz9wSU1DgkvRLrTdh8k8jcMpFuo0H7kJ54tdMELIAxfx
 CGamgJ73q9uPtyeyK6Q==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b22bea5 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=69EAbJreAAAA:8
 a=EUspDBNiAAAA:8 a=QIHj-IAyOSTKkVzlpXgA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: us7KSARZiX5QfAl4kTqoz4pOSjLjh8dS
X-Proofpoint-GUID: us7KSARZiX5QfAl4kTqoz4pOSjLjh8dS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160066

Hi,

On 15-Dec-26 22:13, Kennedy Cheskaki wrote:
> Instantiate the TI bq24192i charger IC at 0x6b on the Cherry Trail
> Whiskey Cove PMIC I2C adapter for the Athesi RT80 tablet.
> 
> The Athesi RT80 charges through a DC barrel jack rather than a micro-USB
> connector, so no "supplied-from" ("cht_wcove_pwrsrc") property is set;
> the bq24192i hardware defaults to a 2 A input current limit.
> 
> Signed-off-by: Kennedy Cheskaki <kkituyi@hotmail.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans


> ---
> Changes in v2:
> - Match INTEL_CHT_WC_ATHESI_RT80 from intel_soc_pmic instead of using
>   dmi_match() directly in i2c-cht-wc.
> - Drop athesi_rt80_suppliers / "supplied-from" since the tablet charges
>   via a DC barrel jack rather than micro-USB.
> 
>  drivers/i2c/busses/i2c-cht-wc.c | 20 ++++++++++++++++++++
>  1 file changed, 20 insertions(+)
> 
> diff --git a/drivers/i2c/busses/i2c-cht-wc.c b/drivers/i2c/busses/i2c-cht-wc.c
> index 1111111..2222222 100644
> --- a/drivers/i2c/busses/i2c-cht-wc.c
> +++ b/drivers/i2c/busses/i2c-cht-wc.c
> @@ -423,6 +423,23 @@ static struct i2c_board_info lenovo_yoga_tab3_board_info = {
>  	.platform_data = &bq2589x_pdata,
>  };
>  
> +static const struct property_entry athesi_rt80_bq24192i_props[] = {
> +	PROPERTY_ENTRY_BOOL("omit-battery-class"),
> +	PROPERTY_ENTRY_BOOL("disable-reset"),
> +	{ }
> +};
> +
> +static const struct software_node athesi_rt80_bq24192i_node = {
> +	.properties = athesi_rt80_bq24192i_props,
> +};
> +
> +static struct i2c_board_info athesi_rt80_board_info = {
> +	.type = "bq24192i",
> +	.addr = 0x6b,
> +	.dev_name = "bq24192i",
> +	.swnode = &athesi_rt80_bq24192i_node,
> +};
> +
>  static int cht_wc_i2c_adap_i2c_probe(struct platform_device *pdev)
>  {
>  	struct intel_soc_pmic *pmic = dev_get_drvdata(pdev->dev.parent);
> @@ -505,6 +522,9 @@ static int cht_wc_i2c_adap_i2c_probe(struct platform_device *pdev)
>  	case INTEL_CHT_WC_LENOVO_YT3_X90:
>  		board_info = &lenovo_yoga_tab3_board_info;
>  		break;
> +	case INTEL_CHT_WC_ATHESI_RT80:
> +		board_info = &athesi_rt80_board_info;
> +		break;
>  	default:
>  		dev_warn(&pdev->dev, "Unknown model, not instantiating charger device\n");
>  		break;

