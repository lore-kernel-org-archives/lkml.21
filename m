Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303228;
	b=xWLZqz3YIQnjEKKkcV7BQ9noPUexgTmVT9DwDA9gK3qBDIufgiw0FI0Yhtw9325kK6Y7
	 171WkXvpHlwbjUbKKTfz5Nbxq7mjTsaZ/bxxerHh4czOO03+O9YmuyK0laKa8gyTwTjHW
	 icaNYW8CBjgKxFSZNlNnjTf4L9nzttNe9z0CYFLX33Ubz5Bj4wBKC67D6AB+6Fwo6iJKW
	 dzeI3sOMcxCoTHKnSPnlSvVPBqZXfTiqVacQZK74e4VFxrNmtJf68I8sEhvMA4GToApv/
	 F/lXVbUr9MP0CFlGvrWqCg/PVeMQ0EmV5CJNf5273ogJRz1C011jrJ53i1zVJV3gvjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303228;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PD3mcLVzklJJ23T/IButp5bNIl2U63oWmtcToQENXD0=;
	b=2a2tNn4NHNaPduC9IMHEAr91vKcijtU7vPIUsBzmlyuzFDXy6wuc/t7zxpnS+tUyZBFf
	 ZRye6BnH6A5lla5CEF+c7Uhu5AuD1ZTmtOoFdukiFiPa+p24XeJePX1YXkaB/0MaAWDKA
	 O02Vwu1tt63Cwxfzj8F+l4q4K1iMgZ/hYP9/w8r9swpoBelIUZMRtVqm0ZYGHiRlprk6M
	 OIl/ZswDzW+xDXURXURxzV7pPYBGzxP1mYoGkF4lyDoFH3YreMxnNp2hTwavZ7fE/NxCb
	 n6FLqJepOJQO+k1CrK7AjqEuvh+OT+WJO5i9zZkvI2Rhv/1c2pY1Q17CfTkYum60YTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="IM/3FWVh";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YEJzkPna;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 876FE606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:07:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 876FE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IM/3FWVh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YEJzkPna
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3BrBXR3390660
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:07:06 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PD3mcLVzklJJ23T/IButp5bNIl2U63oWmtcToQENXD0=; b=IM/3FWVhVyiSNRlv
	VfSQGDrlrvtoo3NPDvZI0PwfvQpg1tHnIgd48XpMXRooqxiBhOH8X2PWnMKYGVWm
	5F/G+qYY2Au3VfLvQ4VPM3kjtMCYLnLAEmyVTWo7C5tsMb4uWT/XPqjMOzIB+blx
	sTlQW9yI2jARtxx6h/BZt84f4SwXVHjTDkjO8E2ZdBwv4MIWeFUm7Cfa5M+2/+2z
	xx7VH6nJznUTWmqXw7EakJK7HU2vm/yJPv5u0AASLqB25SB/r0W5eoQURrmDBMRJ
	767Qj2x5daoecG4YLwrZA6DrsheS8BgZs6Z6XIAuVxN3AM3qwJV/GJxITw1oud6R
	gRjOyQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb7xq08g1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:07:06 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5ecba171914so780408e0c.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:07:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796303226; x=1796908026; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PD3mcLVzklJJ23T/IButp5bNIl2U63oWmtcToQENXD0=;
        b=YEJzkPnawCusXlj83XYRCHXJ2drxYKGgH/NjL4IZtW7tTUc73W1Rzk9KcR3zV49NbH
         vwFN4njY0cMhy1CuuVEkVmL/h/C5oLVOJLio45zZi0YEusF97sgz2dM+Qn+b3pwjlnUq
         x3TmBruWTlAy4ldeipSsLwvL153HhvJcZ/Z8SS5mY4wd5d5AQsoB+Kld/1Ksp4WjR7ZF
         yBypKp3w0fmdnjlD9eNDuaDSG3PxMHmmMfMAze4akytujyDwm5F6FmojEjdLfWu21/XX
         Ht2pLvzZi8c6qjgObQjIlQTgiUz6oaertWrTotBzUry/ypDhddRY/nb95px09p22t+1o
         E65A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303226; x=1796908026;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PD3mcLVzklJJ23T/IButp5bNIl2U63oWmtcToQENXD0=;
        b=DNA7cwR8LgdR0LeB5Wayua0pC0SjIPplLlIA+I2DhjxuZMf3m9An5xVOZ1VC/3oV/3
         pSyuSCtNEb7dG4cZNIb6G+utce9nTJIQ6Za3LyMJAi6bSUUS8IhqJYPrFFztKiWXghRW
         ZODmoTdBfYwkBXMZuIIcK1ip9qiTGbEhYBq8K5ffpjambyuRY6suwGZluW7cfTW/jNtS
         m+RRPfAs2/Wnk+BPkVIhUYiod8p9mSV798rIk/j+BlnXDS5K/Z+5YAoNe5ufRoFvmbyR
         dMDuZoEUKBpoAiwEdgvpGxkcLxYdwqbl4cSbVIWFGMZiJFcn1sBSwElaZ7OsDuRZdGXg
         c0pg==
X-Forwarded-Encrypted: i=1; AL+hErG0MA9l7sAJ4XYQPnmqmlzcBtoEPkIfjz1a3i5SSrZYcbGFIsS2xWD/3yD6fPl4cOJ5bVvtKVPaGKO95VI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/oWfQWHjGjNfo6HJTD1uao7HoXhcABaIeJVm7v1Lpqano8QuNI
	Jd4ds/neUpVEQCG++3TWPNUWZtpuIWhixckHqlGQ6TxEH+wVb/Gvoas2kiaj0WJ6VjGDDq2jYvs
	GRuHLRUTwkHXQydoYL5wFfSgoQUc6vrr78HH2oRMXNrKitHWRsyX98N2OKXXYdw6YfRY=
X-Gm-Gg: AZFdTZedszm1scobtwHEFt941aC6QQJwKcCxHTiuipBifYp9doYAEKrou+Bytm4LeUD
	iSPbWmEBmTE5GETwkJ+W57paSRtAV2ldzOsVfoXQ7VapLwiR5iQHCLwnTGOLFt9JuOojdznkINl
	3sSU1QzoAvGmR9wr4GIf3AEqNe132oyxbW8stPpEO+4aa1mGuNVFEKGfFpeHvuhqFfm6hHVxj/K
	7sROQJHvPDEcneBt3KG1oSdDHY5H52qJ0blxekNDc0qVYYhtExfi/zmS0lUfZnVDFbG3bgTS3jE
	chnvXEYXZQj/wzMFLri9rfN9VSJgMWhDSQ//cxzl+vDydlC4KyWWCzcEE48X6q+W+wl1TNOh/aL
	vGsrOdVgqF9Tyc3WwJPTkx4BPxz1KiWS87mSecIeH6AR330KAOwJEd2VmbmcJJ8c5wQu+eQ==
X-Received: by 2002:a05:6122:8f87:b0:5ec:afc2:c0f6 with SMTP id 71dfb90a1353d-5f00f51d511mr1132961e0c.2.1796303225721;
        Thu, 03 Dec 2026 05:07:05 -0800 (PST)
X-Received: by 2002:a05:6122:8f87:b0:5ec:afc2:c0f6 with SMTP id 71dfb90a1353d-5f00f51d511mr1132885e0c.2.1796303225172;
        Thu, 03 Dec 2026 05:07:05 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b003eacsm1435772166b.81.2026.12.03.05.07.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:07:04 -0800 (PST)
Message-ID: <e4466c82-a2eb-41b2-9330-0003a4acc677@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:07:01 +0100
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
Subject: Re: [PATCH v3 3/3] rtc: Add Qualcomm GIO RTC driver
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-3-52d78a8f43ee@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261118-gio-framework-rtc-driver-2026-10-12-v3-3-52d78a8f43ee@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfX/ovmKWsGlm0k
 trM/FIgwaiRpVsb612o6NzdG2NnlFhy4m3Ynz2PTgAnnESrppnZ2UJSVXpo1400zsr9aOm0za8U
 G4/YHDni7fIPTSkGYl6Ct0NqwAF09sQ=
X-Proofpoint-ORIG-GUID: cFErbYZZhdU-05a3C5eB7Fkvo0D7_zG5
X-Proofpoint-GUID: cFErbYZZhdU-05a3C5eB7Fkvo0D7_zG5
X-Authority-Analysis: v=2.4 cv=cMh1IVeN c=1 sm=1 tr=0 ts=6b11697a cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=t16YV_a8hP9FzNboto8A:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MiBTYWx0ZWRfX5LSoCd7ZpEBe
 ZC+qniwVLPQavOWR8n96DhMyScNSa+1FVJuOOktRNpn2yNB/qkx3CWMYc43Jd/Zt4x2SsJZW3el
 6jS7fKGUgYyFTKzshrqxb69EZKomw0ygvNW3SSiK30ZYds02U4R9CEaMC7QI3xwvTkWAJgSTnVt
 93VtNRStcl5V/op5IO368sjtEoyR1emFXzSzHJNdipfBE3M+FDGMByyeyDmKXtKnd1Tnu+MvuoM
 9tqQLZximQEzNdmQtywRlJh9Oykx/S2cSTtlA/zc7QMmCmjn0jaATfCeyujriOExaw3B78LG4Ss
 xonkkDsnoZqQIPI4AWwIOBw8rVk4IWRAKb5VCCqJBiCyKhZTbOEvIGTvWAK/wcyHgt90JbWHIY6
 oamFCAwmtF9kjIJjLML3Q5ZKMj46RNOdlunnAv6/dlgpdloiNtBvwUEy+DY3A6SMdHbnZeOVPc/
 dD5BG+mANJJXopiPs2w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 lowpriorityscore=0 phishscore=0 impostorscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030052

On 11/19/26 7:55 AM, Fenglin Wu wrote:
> On the Glymur platform, the GIO (General I/O) interface communicates
> with the SoCCP battery-management firmware and provides a set of TAD
> (Time-Alarm-Device) registers for reading and writing RTC time. The
> platform also includes registers for configuring an alarm timer and
> initiating device boot-up into different power stages, such as:
> charging only or fully powered-on system, based on the applied power
> source (AC/DC). However, repurposing this alarm timer has very limited
> value for an RTC driver because it does not expose an interrupt when
> the timer expires.
> 
> Add an auxiliary RTC driver that corresponds to the auxiliary device
> created by the GIO driver, "pmic_gio.rtc", which manages the RTC timer
> by accessing to the TAD real-time register block through the regmap
> interface exposed by the GIO device.
> 
> Tested-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com> # Zenbook A16
> Signed-off-by: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
> ---
>  drivers/rtc/Kconfig               |  11 +++
>  drivers/rtc/Makefile              |   1 +
>  drivers/rtc/rtc-qcom-gio.c        | 153 ++++++++++++++++++++++++++++++++++++++
>  drivers/soc/qcom/pmic_glink_gio.c |  14 ++++
>  4 files changed, 179 insertions(+)
> 
> diff --git a/drivers/rtc/Kconfig b/drivers/rtc/Kconfig
> index 73ec9230edfd..a298f7ae68f9 100644
> --- a/drivers/rtc/Kconfig
> +++ b/drivers/rtc/Kconfig
> @@ -1863,6 +1863,17 @@ config RTC_DRV_PM8XXX
>  	  To compile this driver as a module, choose M here: the
>  	  module will be called rtc-pm8xxx.
>  
> +config RTC_DRV_QCOM_GIO
> +	tristate "Qualcomm GIO RTC driver"
> +	depends on QCOM_PMIC_GLINK_GIO

LLM suggests we can depend on QCOM_PMIC_GIO instead, which will allow
compile-testing with less dependencies


> +static int rtc_qcom_gio_probe(struct auxiliary_device *adev,
> +			      const struct auxiliary_device_id *id)
> +{
> +	struct device *dev = &adev->dev;
> +	struct rtc_qcom_gio *rtc;
> +	int ret;
> +
> +	rtc = devm_kzalloc(dev, sizeof(*rtc), GFP_KERNEL);
> +	if (!rtc)
> +		return -ENOMEM;
> +
> +	rtc->regmap = dev_get_regmap(dev->parent, NULL);
> +	if (!rtc->regmap)
> +		return -ENODEV;
> +
> +	dev_set_drvdata(dev, rtc);
> +
> +	rtc->rtc = devm_rtc_allocate_device(dev);
> +	if (IS_ERR(rtc->rtc))
> +		return PTR_ERR(rtc->rtc);
> +
> +	rtc->rtc->ops = &rtc_qcom_gio_ops;
> +	rtc->rtc->range_min = RTC_TIMESTAMP_BEGIN_2000;
> +	rtc->rtc->range_max = RTC_TIMESTAMP_END_2099;
> +
> +	ret = devm_rtc_register_device(rtc->rtc);
> +	if (ret)
> +		return ret;
> +
> +	return 0;

return devm_rtc_....

[...]

> @@ -338,6 +340,18 @@ static void pmic_glink_gio_init_work(struct work_struct *work)
>  
>  		pmic_gio_set_state(pgio->gio, PMIC_GIO_STATE_UP);
>  	}
> +
> +	/*
> +	 * Create GIO consumers after PDR to ensure the transport
> +	 * is up before consumers use the GIO regmap device.
> +	 */
> +	if (!pgio->rtc_aux) {
> +		pgio->rtc_aux = devm_pmic_gio_add_consumer(pgio->gio, "rtc");
> +		if (!pgio->rtc_aux) {
> +			dev_err(pgio->dev, "failed to add RTC consumer\n");
> +			return;
> +		}
> +	}

LLM:

There is a teardown race with pmic_glink_gio_remove(): if remove()
runs right after init_work releases pgio->lock, remove() sets
pgio->removing = true, transitions GIO to PMIC_GIO_STATE_DOWN, and
blocks on cancel_work_sync(&pgio->init_work), while init_work
proceeds to create and probe pmic_gio.rtc during parent removal
with the transport already down.

Konrad
