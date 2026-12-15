Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797336080;
	b=Rg3Rwjmq9wX2Fk6OjWl2I/i1Beb207igj5ooPJfoOfYdZfO6ay9R2vUHtSUBmndCbZdU
	 v2aJBhyJ26NigvtVMC5J7dV6n71UkV8nQvks7PI8UbxwWaEtmwublx9Kq625oUR2iM6Ci
	 P+0pBn8USoDWceCikMJOrfcDv315I6V4N/qf75LXrZ5j+aTSr7Xgfiu9Cd7uuzUX33UzL
	 nFu2PjpDN0NFHnMm3hE+NWPlzstVEVSIvIF/vAZ/uUGm3psankenPz2FL8B8tO4nqUHCi
	 bGFprUVGUz0c7Wv1dMvYhQ7twgvazKXMjYmbuo6gDOfx6EXBRDHUft+juxadYuO+mQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797336080;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cOGWVqHkB7CZlNBv+PsjDcZB1oCCoK4kEWLrvSNZkew=;
	b=1wu4DMkFWDY9QEAvTuhlTVLbwOvJrPmW/JiPJC3ao7/JZX9lJLTzcU9UG0OmoF/ui96s
	 XqqKWtPi4f6VOsyhrkUBb6IX9V5QzQNi4kXfRXKRTUS4cz30+eNBaeXxxOEKUNx0KFH7r
	 t1YMtfZ/L6SFL9S4flgaMpyIifFyTX4hTlFGtJJbfXJ5q/MCRIGvoAHF5352vTq3RBBX/
	 5aLSxvpafcq1yMGvGPJp0cAScRKKD2zggH59pUzrC4n3ssjJ0RQRxKFXgTHGUzDp/iv0r
	 99kK+SfssWkTdJGnV00rsjaNQpypszDlGaiFJjPYoADPDsEliE+MlLyClojvg0kxB0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gSBMbBNd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="YvqV/uXy";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 163F8606A321
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 163F8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gSBMbBNd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YvqV/uXy
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U20u2433937
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:01:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cOGWVqHkB7CZlNBv+PsjDcZB1oCCoK4kEWLrvSNZkew=; b=gSBMbBNdDyZEOgyP
	KI8Gpz7vM2ySt8+0xH22/sCw4NgjE5DMVmB0Zi3Z8pAvzVwwvqhtZkBU1gTvBp7t
	uq5utyb2ifIRO1JtHfo/WXmEi/u0BHQD8I/VK6Iyk1FvRR1yYzjMCRnYSB54OibE
	nJI/5Ni4P0j6e8n6uFPGxM7vCPa1cyGjVlxTWxV+TL14gswrHA3ayavbTJP8+G+k
	05ia6VYuoq9FWKiHBpW3eLxORTv5qRO7GoTxxDN+RTWXObzmPU08jobaSQEqHa+7
	yWN0Mb3IpUiOfq5I1c6V664L9Idl39aLP5HRaRtbP2uXv/HULpZ/WWroELStOIK7
	Bzaqcg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e17xk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:01:19 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f0282786c5so26042e0c.2
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:01:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797336078; x=1797940878; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cOGWVqHkB7CZlNBv+PsjDcZB1oCCoK4kEWLrvSNZkew=;
        b=YvqV/uXyNz1BtY4wD7sR/LfanLTvvV1xhYEsYs7CMgeTwsgAoeKFKbcZ+D2RTTbLJY
         ziEh17nrvmzmwPbSqUkMODyVOA1hPd/a9QA95Vh2noQrQz0kdt8IBmm4Hpfe6ydm711Q
         IRafKXVxOH/0tfmUGhRQQz7AFl1woX48t1myaKICj464mKyeOi/jMEzAOYARXQsZnedv
         tlNO5uGwMrPGWze8ktp8IeOmhp8FtEHRHmU41KBV/WA8r5m2qyYcrYTmvpUZEpGQ0r20
         XJpk3wxZqQ7ApDCZyIuRmoKhCaCT3ihkP6DUmXnwSWywu03OBbXxSdWXmzN/aqblax72
         YWFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797336078; x=1797940878;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cOGWVqHkB7CZlNBv+PsjDcZB1oCCoK4kEWLrvSNZkew=;
        b=rJ7hjQ0JG7py4siXcNcPuIB4K25BsTjk9Z2LsZyJl/GZvVyc91mmzNXU19KGgjbRrs
         Sg8Sv1s3j2PBv0FeX36L4GMfUBukom1HkdegKuCQg5l5+IgDPr+sQSqCWjFZE2AIKsZR
         tXHoYlqawud/D5qGILEP7u5pOQ/d/IiTBiZTgIGVk4S0ZaPaHvfuZBHR3UrIXLOqjqpX
         SJ8QNu1YzU1atqWPk6oKg5FE6bAVSP09UDA2LoB7tvNDxtEX7t+Anty1g1qixkIQnEUg
         nptog+sTeaFdSi5/Sj3FzWEQDh3jgAythyaPz8GvVQJpqDMCTA9c77+3a4lPLKEjCbqE
         k2WA==
X-Forwarded-Encrypted: i=1; AL+hErECiH4840s8B2kxtkQy9TqOZ2mU98zx2cIrNeEymE6k+l/f/hq9MshxWsGBcUNXwvT9pmsCRqDlggN6cEc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHGaopfrvW27jNr2Qd4+9L6EM/3HJAnY7mCfS/tJ8UsYZJihVW5
	O2WxYAW5a++kJF1aRr3WY9z0q1Way4oRXAfmEIj9cv36EEzxAuJjOaZJSvLMJj8IQshRsQaJZS3
	PxxYkp8brgN288PzS0PQimU95xmuRfzFlrFfNG7dro8AB5I2zOw29b1OCCt9IK526m0c=
X-Gm-Gg: AZFdTZe1CpIETzO6Ld1zsv8VMuXYRyhR3j/4Dkw47i0yFD6DFXNzIZXcVO6Hz7FuUo7
	uY21k4mrbNmKds4IVpmO5AYGW7aTkeuK3WsEC+AkKQrqCd7wSrHA3beF/tt+ws1QyjTjzmL9jym
	xECyRLXQqk5Zbd3xIkYpTGQI210uLPWJKZ1FU8NDtwqPw1d9DkGsaBaLeSNjwu0gnhjGYyOfqS6
	lphTErnk8S9iplnkpeCm2pMQSRsE3nvEtYU5771c1ep0IwyibEXBZZIMnjuRbh3Il4kynLEv0i0
	eDFVYJSpHXWvmFbKLSwL43xofMC0X+k48mWgo5/Z8IUZsqbzQIB5+hE5z+iqlP50ek30X1k6EG5
	cqqbO5EO5ZfFzZsJGVY7sTjKveZglNXhp0w4AzZwd8GnPDQnup7dXd6/Mi3YTYmn17NZdIm4=
X-Received: by 2002:a05:6122:1061:b0:5f0:4e68:ece2 with SMTP id 71dfb90a1353d-5f06c798433mr6260135e0c.3.1797336077597;
        Tue, 15 Dec 2026 04:01:17 -0800 (PST)
X-Received: by 2002:a05:6122:1061:b0:5f0:4e68:ece2 with SMTP id 71dfb90a1353d-5f06c798433mr6260107e0c.3.1797336076961;
        Tue, 15 Dec 2026 04:01:16 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578919fasm51735666b.51.2026.12.15.04.01.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:01:15 -0800 (PST)
Message-ID: <3db96831-745a-4159-964a-026c4b7fd97e@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:01:12 +0100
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
Subject: Re: [PATCH 1/2] pinctrl: qcom: lpass-lpi: Restore pin configuration
 after LPASS power collapse
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Linus Walleij
 <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
 <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214131721.52837-2-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX43xahkd4Q2zN
 0uPaDUgebDJlpI5CTujvkYPLsw+Fc5RbTaKBlKhYEy4hN9VIHUrwhtMdHa3If0VgHXKCpaniD1i
 GIz5G2yiat9UbLHHDIaSo20MdC89DEY=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b212c0f cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Oip5T-LCDctqVLc9nEwA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: 7KuL3WFgr9cCaylj53AjB7rXRe7560sV
X-Proofpoint-GUID: 7KuL3WFgr9cCaylj53AjB7rXRe7560sV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX9sBukQlHzdiy
 ORkKVk38/MVwGH0zT9a5NDug0sNTcJkaM1wdlFW8GWOiO8QV958P3ce5L/GxNJm1dK4ZRmSyPwE
 WZSPDaWjmkhQ1Aq4Cz7rYtn0abyy5ysLRUEtMiZ6WqkihZafr2e28ib2Fi3kmaTWeo1wkx3u07t
 1QigzSjPWuSh3T/tUg66ksRJEcRlBvgMrmyEXvDi6XieUIOV/SQbL6EhSjejoUh+KzJvRq9UppO
 83kBCPhsTy8lWGHarHr/27VkrkiQR8uvvstPFTOTuuMLe7yRkQXKpJQRj/nidWHiXLHXzu9gkxx
 ZIWGyfV1FNAcn2RQP8qpDtcbTwMkxsW0yS0LOWYj77xZwDvDBxqRhAy7Xvt1iXObLqAfvNwlwhR
 zG0zn/hRj4oMkqkldOoz5wpaX11I45yclv+UropgsgIq6kJYA0IEcom9FAck0+cxNnWwaneB3u7
 drNaCek2wSrQ4G7mnlQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150047

On 12/14/26 2:17 PM, Shawn Guo wrote:
> The LPASS LPI pin controller loses its register contents when the LPASS
> is power collapsed, which happens when the ADSP restarts while the audio
> blocks are idle. The driver never programs the pins again, so after an
> ADSP restart every pin is left in its reset state: an input with a pull
> down, muxed to function 0. On the Lenovo Yoga Slim 7x, this disconnects
> the clock and data pins of both speaker SoundWire buses and drives the
> SD_N lines of the four WSA884x amplifiers low. The amplifiers never
> attach again and playback stays silent.
> 
> Keep a copy of the values written to the pin configuration, pin value
> and slew rate registers. On runtime resume, compare the configuration
> registers of the programmed pins with the copy and, if they no longer
> match, write all saved values back. Write the value registers before
> the configuration registers, as lpi_config_set() does, so that outputs
> don't glitch.
> 
> The consumers of the pin controller resume it through their device
> links before they resume themselves, so the pins are restored before
> the SoundWire controllers restart their links. Pins are not restored if
> the LPASS is power collapsed while the pin controller is runtime active.
> 
> Initialize the lock before enabling runtime PM, since the resume
> callback now takes it.
> 
> Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
> through the remoteproc sysfs interface while audio was idle.
> 
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

[...]

> +static bool lpi_pinctrl_lost_context(struct lpi_pinctrl *pctrl)
> +{
> +	unsigned int pin;
> +	u32 val;
> +
> +	for_each_set_bit(pin, pctrl->cfg_valid, pctrl->data->npins) {
> +		lpi_gpio_read_reg(pctrl, pin, LPI_GPIO_CFG_REG, &val);
> +		if ((val ^ pctrl->cfg_shadow[pin]) & LPI_GPIO_CFG_MASK)
> +			return true;
> +	}

Hmm, this is a bit of a nuclear option.. But I suppose it should only
take a couple dozen ns..

Konrad
