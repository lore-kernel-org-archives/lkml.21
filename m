Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570055;
	b=s/15M2JDrcY+Yc1QLA8ewXSXMNFfLFn+joEybyeGt/3YD1E1y+Z71C+M1r8870TT+GgN
	 fX1dyG7j8CxWt0ocR+jF3WwE1sjIUAozrlecDVXcNLZL1DV8CfFVCftOXlVuMSarxpaXS
	 1tYOTBa01FSgKZh8g3SwyP9fsswKFAQcsijKXnsfIK3ijsvAO83IRrFj/BQgHnnwIU7GR
	 Tqboc9AD/2+DtWwBeCF3kyTV+nAaYfNcVsseXnyB0fcFNrUIEj7lo+0HIDxtFQdwlyizk
	 yRTCaRd2SxdWI/K0f4RINFj/bm8le8emXY17Ch+O9Rr1ebsDXlNsEX5+pxaIoG/Lfsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570055;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=9eTAxTDssCwQoeKreKk6hzs4avb86C6/M2fwR3Xaf2g=;
	b=leBXZGWNnsERH+HXfc/bBL7t7HOac2WcW01Ftxlzzbu8ccKQm5rwN5jPm/9mzK8lf7A4
	 Qjf2YVJ2z246s1qa+U7C+he7s98TNMFMrEdEZCnXBm1svaH1ZJRsuCH8F+OQ4Ae59MqMg
	 Ru9g+Pqj2/aA78ux/8KnNIyvV0WhqCVSd96vXpfDMm/xakcmR3W7kfmSmWxlHP2fu0Oa0
	 tbBPF1isdhAUoQp1+5O7mTW0uEsIoq/SH+qqvwWurieFmGY89R4YeP6T4PQoWioBjvkxB
	 XHV0DxHqaBos1BtFe2cRfnSWfAT/VqnFDAyWPgi6vcwN+pexFO6B5fQOVe3+Bt5mwAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=equZgfg1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="IJDoVT/c";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 617D3606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 617D3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=equZgfg1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IJDoVT/c
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI4A7ko3608810
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:00:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9eTAxTDssCwQoeKreKk6hzs4avb86C6/M2fwR3Xaf2g=; b=equZgfg1KVA7BD8E
	tg64QfyxAJA9MwBES3joLgoS5uxtuIcR/RNG/Vzefs4c67O42sylLD1Ke6VP5gCA
	oJVz3HI6wcE1Bgudd9kBnS6n5wLu4ty8p70ufa5OYH+HjDPlGaoKLxWYTZS0l+vC
	qzkOGSokdhoBdo4cGweP6sUnEGkWVGai80QuA6XZuOHIBgBvh7Mt20jelbkLtLx7
	oorZvOFeJj2v5C8IkjJ1HRu7jZrC/6eFnqcX1q03GlKB4oEMTBdsgfgdEWA8Y/V/
	fTxIiXBdcM5A2Qw6uNJb+AMYmJVsqQH/LaATyZSMSHJh9Zgn4pakDiWsCG89ELgi
	hqpnjw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjp84cy-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:00:54 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso1446635a91.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:00:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797570053; x=1798174853; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9eTAxTDssCwQoeKreKk6hzs4avb86C6/M2fwR3Xaf2g=;
        b=IJDoVT/ctqPaYvD7aoW4+WhF9y7WEXf8BEt695uyODN/1MkinLOvioDRdgmAWNPV2R
         r4oIO1pxuRwarRSGmUeYb7tCFcXKUkxC40kiosuDS6GHsoxJGYSgVkroCLWDPDAWd+L6
         iiq0ysWOc9pyYYWsTIBtpbaWgFmpl+qfdx2YRFbn6AYF8aTu3x43W0UJjIjZmWPYm3wI
         Bl6ilC6AyU7rrvkytVdpb6HHchulZzYdWS4utbRZWKk7B3uGepmiP3e2bDf/6cDHHh5c
         ioJpFJ+GfYk1erEPLfGBvDpA/doE/oMLCva+lRjshEo9WBn92KKXc08fdXF0i4ULCMQ1
         R8kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797570053; x=1798174853;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9eTAxTDssCwQoeKreKk6hzs4avb86C6/M2fwR3Xaf2g=;
        b=kbJlSPNZzyA7wF6fiToNoo0A36xAjnK0eyI45rcSLTg2R9+K+lmMUueZsr+zP3w8yQ
         978KmoCvAnOBz2Zbb0PfvVXWE0uhFfq/CEvMdYO+BfUStz9zuZ9GUrV1/uKf5bxiUXiD
         GoFc6qEzb+EMwRkhvdXbvxjcpZfRdl15kPLLGzayBDVuxeiDodzRUcyiD0m4aIMxwivc
         uiyWBq2weiv4u5bHJ50SYW2/WRMv9mwAvKhfhloQCRqoUdV+g79ozvTvxrK0d/PKpxAy
         Z+K6S//CK7yxOrsr7IpacYmQiNEsVbUYq4/i+ZKL1TVU1Nq6mBlo08FOe88UrQfBzkOe
         zF4g==
X-Forwarded-Encrypted: i=1; AL+hErGa5RxUCf4jLxZnkkLPK8zZ3P25mWr4CwOZKUtflq5iytyaVuIrGY/aHZVnjijeILi+iU+MbDbkT6FgFpI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi+auL8oIwdx439qtN+oawM+LBVTK1TZrA5I86reMNlTIQVzpQ
	sn+UbcMnyUfgR4Iopg6Vv0Ntg3GJ3cbSO6+AP0LEwJsurDLhON3c1l+EQ9xBFC9K5yBs7IauDlq
	1/sRlPbaVUuFeYhFr3FYaZXN4axXiGPETvoNC17IQf2ALX7ODXS/XYuPSGHEWjMU5PtA=
X-Gm-Gg: AZFdTZdJGqwmfCd6Yrjq2J9tkvBvhgPwMMCVz5T+CgWjei5y95RneR8+6j/smkHZXul
	+P9pbCQNBOJHqS3pzoNxGIaRbrqR5R0SOo8ncxYo93K8yZCtWoFP+8XjpLeH6sa2aLk3rccPqDL
	QWsekZhLCdTEdje0jDtgtCWKV2f/+1dAkeJxgoPSF4qBFtjevbacWwLZJEXGxIVsdE5Qd5R+4kp
	owwmA0ECkOw8N+sRh7ZHESf/O4HNuv42VJUatQokYzk9ixzmVTMJ+bE4vqrOnHPkO6YVYtDs6Fc
	tdFjtnrQQ9TDhKOW/wExAsc4oeYrNYLd/IgLxysRe1h2JtCsnWGDlPa9HExCFD7XcC0htpJdlBf
	zC0r0DxJUdA+xiWujRoeITEI5kJUW3ZLkUFPxYnnaccWnDEvQJO6K20K/9en3D94r7Ma/mjeqED
	+6REShMCB7aEg6wQo=
X-Received: by 2002:a17:90b:4a03:b0:3b9:6ac0:de9e with SMTP id 98e67ed59e1d1-3b9701ce223mr2964020a91.15.1797570053396;
        Thu, 17 Dec 2026 21:00:53 -0800 (PST)
X-Received: by 2002:a17:90b:4a03:b0:3b9:6ac0:de9e with SMTP id 98e67ed59e1d1-3b9701ce223mr2963983a91.15.1797570052725;
        Thu, 17 Dec 2026 21:00:52 -0800 (PST)
Received: from [10.218.14.97] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm19565305a91.13.2026.12.17.21.00.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 21:00:52 -0800 (PST)
Message-ID: <20a95d24-d112-44bf-ac99-59d0eeb371b2@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:29:13 +0530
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
Subject: Re: [PATCH v3 1/4] serial: qcom-geni: Select the sleep state before
 requesting the wakeup IRQ
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Xueyao An <xueyao.an@oss.qualcomm.com>,
        Komal Bajaj <komal.bajaj@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-serial@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
 <20261217-rb2-bt-fix-v3-1-e7cffd2cbdb8@oss.qualcomm.com>
Content-Language: en-US
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
In-Reply-To: <20261217-rb2-bt-fix-v3-1-e7cffd2cbdb8@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxOSBTYWx0ZWRfX5LgGz5+T2sC8
 Sq/DWbv3ws9u/KhAIRfLk/jQKPKc+aaJzolRPQZwRDiWjOGPUnWoInBzmtEe9LwDsx1oJqGHxDd
 sl29Bq2vQkenFKvC7rV/ugnkZ+iL1f0=
X-Proofpoint-GUID: gbXCl8hbWb6meDZtafmw7qv1xoxNC7d9
X-Proofpoint-ORIG-GUID: gbXCl8hbWb6meDZtafmw7qv1xoxNC7d9
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b24be06 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=FTb9GO07ruh0pO3ez1UA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxOSBTYWx0ZWRfX+pM+OTMKoAnB
 GPa1z3m75OaGIbl7wJRyaOqh/BPrCkIr6GQ2zpYBLetycN494AQorUhfLXR5tnWvpqMRBhnX5Po
 7UET2dGkE+wxYeV1bQSbrLMctbZ5rvvhdJH/uHjf/014N99LPSMGjiWU6zjvB4P66aX/zIdloBU
 u0MI2t1UCJIKF4LMhYHVZENsaVLMTwClJhIcWRbGRiTXHy3QCR46vjtuczn0d6oTgbGZ1zCa5p6
 Z0iX3oWu8pRpqULjirXbQK5gGfOsoc3I31K5uVC2/RLrl7q6/lFS3+Y/xNAvtL4LEur3D7Vfuf1
 YkPFltMQD1AS7xNb8g8DKwRQCqwQH4WLFYwWFEFrncGpctQxgf76zOuotE2ES7c32usTUqm0upX
 TrQQUTGi9WLi4mRpeWiNGDVLUtelq0yL8z6nR1DRv0mZi+hEXhQSUyJiakpUUmuElt0G+6Sj9ku
 s/SSqyGHjsxK48fjmrw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180019

Hi Dmitry,

On 17-12-2026 23:00, Dmitry Baryshkov wrote:
> Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:
>
>    Bluetooth: hci0: command 0xfc00 tx timeout
>    Bluetooth: hci0: Reading QCA version information failed (-110)
>
> Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.
>
> Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
> considers the default state to be selected. Selecting it again on runtime
> resume is a no-op, so the UART doesn't receive anything until the port
> goes through a runtime suspend.
>
> Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
> platform") depended on uart_add_one_port() suspending the port before
> registering the serdev device. This is no longer the case, as probe now
> holds a runtime PM reference across that call.
>
> Select the sleep state, which has RX muxed to GPIO, before requesting the
> IRQ. The following runtime resume then switches the pins to the default
> state.
>
> Without a sleep state this would silently change nothing, so don't use the
> wakeup IRQ on such platforms, warning about it instead.
>
> Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   drivers/tty/serial/qcom_geni_serial.c | 13 +++++++++++++
>   1 file changed, 13 insertions(+)
>
> diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
> index 123d1395c7ce..6b476b0471e3 100644
> --- a/drivers/tty/serial/qcom_geni_serial.c
> +++ b/drivers/tty/serial/qcom_geni_serial.c
> @@ -20,6 +20,7 @@
>   #include <linux/module.h>
>   #include <linux/of.h>
>   #include <linux/panic_notifier.h>
> +#include <linux/pinctrl/consumer.h>
>   #include <linux/pm_opp.h>
>   #include <linux/platform_device.h>
>   #include <linux/pm_runtime.h>
> @@ -1994,7 +1995,19 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
>   	if (ret)
>   		goto error;
>   
> +	if (port->wakeup_irq > 0 &&
> +	    of_property_match_string(pdev->dev.of_node, "pinctrl-names",
> +				     PINCTRL_STATE_SLEEP) < 0) {
> +		dev_warn(&pdev->dev, "no sleep pinctrl state, not using the wakeup IRQ\n");
Even if pinctrl is not configured (is managed by firmware), the device 
can still
register its IRQ as a wakeup source. Therefore, wakeup IRQ registration 
should not
depend on the availability of a pinctrl sleep state.

I suggest checking for PINCTRL_STATE_SLEEP before calling 
pinctrl_pm_select_sleep_state().

if (of_property_match_string(pdev->dev.of_node,
                              "pinctrl-names", PINCTRL_STATE_SLEEP) >= 0) {
     ret = pinctrl_pm_select_sleep_state(&pdev->dev);
     if (ret)
         goto error;
}

rest LGTM

Thanks,

Praveen Talari

> +		port->wakeup_irq = 0;
> +	}
> +
>   	if (port->wakeup_irq > 0) {
> +		/* The wakeup IRQ requires RX to be muxed to GPIO */
> +		ret = pinctrl_pm_select_sleep_state(&pdev->dev);
> +		if (ret)
> +			goto error;
> +
>   		device_init_wakeup(&pdev->dev, true);
>   		ret = dev_pm_set_dedicated_wake_irq(&pdev->dev,
>   						port->wakeup_irq);
>
