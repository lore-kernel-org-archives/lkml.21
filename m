Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859096;
	b=U+aDtZjTJNbIrr+ViCVyAE9fFSPLM+2djrVOhacMth4dpiVFIMwp46KpiqSaBtLbTZqz
	 TYIGKfsZEYBb46wygAS+kYMSAQ1kkqNeiMIr9wWXahyfcUaOs+IGZGmQw+61h1WFqbnX7
	 v8MoF8desz8bCHqeNMB+qG2kVosiSgsNPWxWJp49R5VyihC3oAGdGNOGL5P/QcuzmX9ha
	 5WpPI4WExw1JOOaqxevx6wz0N6DapUpmqXN/rOEyC4sFr+koxlbM+VDwxzIGuZ+ysGgTd
	 uWcj4v1Dpg83wdmVF4fewElV3zTnj+8Mv6i3cogz0a16ipxO8WFMPAVUs8XIXIJRlhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859096;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PwZP8p2rnhnb02NMHbX5AsPD7025l1j1nghskCQBZGA=;
	b=KnXjvwamrrXT2eyT5/zBoc808h5G7E3txiKOE3uIoVnb9MaasEjPUSRHbZ0M76FVO38e
	 kbUwGDpExGsouRpbDjBq3e/Gkvbcom6c/b/XgBL4gaWejFqb0omaA8R1weM40jMiviNQW
	 7AMUpPctI1WFFNdlM3cFqscwKmvgLRn+Ej+piOQtXrB5b2zUd/X8TVWTFIwPNU+i9pvpF
	 9u4ne5djUFcFUOc1GoNqs2THlk6Sy/XgYG5570/X+A9p4YNUABJWK9x7yyz7vFF5iMcZo
	 3KO8fgPryhQsckYWSap7ZR3kD6Puk14iEZMIyI+7wwbUakZgYjZ18DF+3Ky1S/2OGXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gvqNxPF4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gnUB0nM7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E60E4606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E60E4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gvqNxPF4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gnUB0nM7
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUwxu1885947
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:18:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PwZP8p2rnhnb02NMHbX5AsPD7025l1j1nghskCQBZGA=; b=gvqNxPF4kBdxlkWm
	ueujidJbITLhH5QgfvkKlM9C56OU+AiTLy61nnoJmLBnDSBp03CRW0sugiMW/5DZ
	pPiRlXg3rV2uvPC2Ql+xV7w6h+cyFa7R+PYYxIg/E20W1q7RuLl5G7FiRupKqp8l
	QfzChHc/NHM3OsE+zjGcHgmTGT9Qd29e+o+D/eCBPmfCpu3lIxiQpiFO1PagBpFD
	glhaWu4ndNin+FuaqL6huNK/w8MJlC71BT9x8weUaZaOiWPiEpJ1CwFiaxprZoJQ
	wmIo7tVkbCsQp9zUKzLMetE30W+Xp5TePhOi1CrW710grCkyMsgTxffTiglYX9w4
	CmavzA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq16xgsx8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 13:18:14 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1e92a0f20so24622e0c.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 05:18:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797859094; x=1798463894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PwZP8p2rnhnb02NMHbX5AsPD7025l1j1nghskCQBZGA=;
        b=gnUB0nM7ZXtq1Is7NA90QxPlbQuwZKLlNIVHy/f/kcwD9WP8aGPVC8hzhlYfLe67NF
         H8cYPt/x4QunxELiA7aiAFfxDocfUxigZrDzA249ikjS0/N0kK7eGsQ/BYrisL0R+oCr
         yEcguuqF2UkLd86z3wXzpAEf4iSwGVgQVWRf+Dn6E0MtZWGsW/DRV+g9EQevuV7J8Q4D
         bDjNBhb9ZyNGTsnbf8jvF2q552KbThtaSEH3R7E0O/7WD+G4nZBPI+aK9X5Oq5oy1jZl
         /M9Zh3BfAaK5Nv/r4xVFUhHJKOJtK2Oer9cZvdComSflUaLIHM7sYxuJFUDG6EOhF63w
         E2mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859094; x=1798463894;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PwZP8p2rnhnb02NMHbX5AsPD7025l1j1nghskCQBZGA=;
        b=DQmLF7DkrDvVIi8UOMGuFvWDYAiTTWKjrEwKslxxZAiskmo02WjIdBMjBlE67yRFKu
         2yL/aiQTW87aDDw4fHmWsuYneVzCTwtnxiwQcmrt9KoA3ie0Nz2T7s7DnVoppmlMIMRj
         AQXedhq6a36fGV9U0T35XL7Qz8uF1rJOpmmvtWSBkHCxmb92VG7RM9t+lLJcAjmQdStV
         pwR5hm1XlVchJFLXR5rPM8kHMTZOqSqkHP0zX6ObpTHwVqb/c4I2X/qzaD7/66CgG6s0
         FXxUAGEKILp4gAZECcCW2NzNCVaecSBibaXCIO6nJZAezHG1g8OdVxI+0bfG6+wWfBcS
         9MXQ==
X-Forwarded-Encrypted: i=1; AL+hErFHOPu9nn+iYb1gCvdy4ezErlwUfrxen5cymaHoXKB59NzYoT7Xr6tDYBoimCy8onU4eCMoyTiWv2gXpkk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHCpLUfcBakH50ydpWxYxkKWlVilrLE1lG6MWNNgY5uZorQU03o
	WrjPzMIP7TisQ0Qz/b4KhWNhmDX5+1oNQKLNqdAIQKebWH0xNqVGWpAO+SNsZxbsu/ygk4OKbWb
	NNP/MA+AX9cEr/TnDQwPMFTcH4Zgdnf465NR+lRaPUCwH2H9YDF0ElV4/DjDK+fAdW14=
X-Gm-Gg: AZFdTZfQA1RX175hMAXVGnv3VxHwXHp8ENSQcu08zWU1Amk3ILwbTjXT7npGT1csRIc
	IWE/sFFTePIK9SEkSMuh/evHCwmqn9W/KVW1E6LFsk9/nJQJ8ttDzlvbMFJoh4qlwBMbJadKYDu
	R/dtIqGmurNl7Y/XVTIYaZxKnTm3pSlQ7qtBWwuXhrgHdeN6af0GbmWEGwdD2Uy8Ve7/EK6/31I
	NCXvOTUxSafGXgwJG2M5BttusfHqJIpv5XxdyzPbzCL/lD5uWR/OHyEiivVKV+3JoxkumlKOKH3
	C+KEeGsHBsC1FuLbuIkIm7h23xFlxPIHcajoKYnujymEcFcI7U1mEOxwvPGeJY9pkSWElI0Y2ZO
	SZlixb0o9R3hn1ZBHqed5Cn7KRXwOPmBATp6KsQLCuZSZ2mQk/2f3wr22Ud5Bb4NgLRYCtqLR5x
	+UGXoXJA==
X-Received: by 2002:ac5:c5a9:0:b0:5f1:be08:f35c with SMTP id 71dfb90a1353d-5f1d886dc46mr1761367e0c.1.1797859094138;
        Mon, 21 Dec 2026 05:18:14 -0800 (PST)
X-Received: by 2002:ac5:c5a9:0:b0:5f1:be08:f35c with SMTP id 71dfb90a1353d-5f1d886dc46mr1761330e0c.1.1797859093602;
        Mon, 21 Dec 2026 05:18:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c59d2ab1ae7sm38806666b.56.2026.12.21.05.18.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:18:12 -0800 (PST)
Message-ID: <b8f28524-c1aa-4de9-8c58-0b25d416409d@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:18:09 +0100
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
Subject: Re: [PATCH v2] pinctrl: qcom: lpass-lpi: Restore pin configuration
 after LPASS power collapse
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216131607.242430-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216131607.242430-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NZ5zRGD4 c=1 sm=1 tr=0 ts=6b292716 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=4jDCy1W9mg1DQbjohmcA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-ORIG-GUID: DvbDAc85G8vtqkPZPlY8lfw9oj_fzMVY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX6c/AKAc8Hc3s
 xccK3mIG20dbe0SonG8W+Gp3Sry431APDh4pCg8n5fLNLT13LdMg6mqdg4zQL+OaoZLFbwsxK/M
 sN+YOUQznIG/coCD8hUH5Eksiph8wgX2EssCaejAFTyGQDDZkGwtuAUJ9vkWl4N969wUADzjSMh
 cH1XZt9wfsI0OHqIJwmo22/Neay9wCrVMVakF/lr77S6SRWxgecPZEDV9nMsO+qOoyop/aNe4XN
 dC701ec2CiPWly9N9NNTF3H3sPy8xQidLz8YgZt7FCCSqHxnlgmqpWd+Ibsp3903szcYhA0c9fU
 cy0T4HuRZv69cfqClJ02UzkbGkUc597VmqFjmVtLnizI72rPJOblfgfWrvnIlXmsqv2z4yo6xM1
 aowfIj5b52bBekcxJLrss4rDV0IfPN/aznUmAKms0VGlqQEFv2Jmu0mw1oxxFmvSVp1NPm6XFO/
 sFftZpdMhnqbZHYjDtw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX7VKxzskNKp7p
 CKB6A59WjKTgFTM5OgGcx18EVD3dzw45APXP4rJDtlkZSY9zRBPib3RRVdlLS57fxXvhkl1Jnsb
 ozbXY+w/4S014tqIlIsye0qt24nXTOs=
X-Proofpoint-GUID: DvbDAc85G8vtqkPZPlY8lfw9oj_fzMVY
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 suspectscore=0 bulkscore=0
 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0 spamscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210031

On 12/16/26 2:16 PM, Shawn Guo wrote:
> The LPASS LPI pin controller loses its register contents when the LPASS
> is power collapsed, which happens whenever the audio DSP is stopped or
> restarted, whether audio is playing or not. The driver never programs
> the pins again, so after an ADSP restart every pin is left in its reset
> state: an input with a pull down, muxed to function 0. On the Lenovo
> Yoga Slim 7x, this disconnects the clock and data pins of both speaker
> SoundWire buses and drives the SD_N lines of the four WSA884x amplifiers
> low. The amplifiers never attach again and playback stays silent.
> 
> Keep a copy of the values written to the pin configuration, pin value
> and slew rate registers, and write them back when the registers no
> longer match the copy. Write the value registers before the
> configuration registers, as lpi_config_set() does, so that outputs
> don't glitch. Also keep the value of a pin that lpi_gpio_set_mux()
> leaves driving as it was without writing it. The separate slew rate
> registers are shared between pins, so only compare and restore the
> fields set through this driver.
> 
> Check this on runtime resume. The consumers of the pin controller resume
> it through their device links before they resume themselves, so the
> pins are restored before the SoundWire controllers restart their links.
> A pin controller that stays runtime active across an ADSP restart, as
> during playback, isn't resumed, so also register for the LPASS SSR
> notifications and check an active pin controller once the DSP is back.
> The pin registers stay accessible while the DSP is down, they only lose
> their contents.
> 
> Since the runtime resume callback now takes the lock, initialize it
> with devm_mutex_init() before enabling runtime PM, so that it stays
> valid until devres has disabled runtime PM.
> 
> Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
> through the remoteproc sysfs interface during playback and while audio
> was idle.
> 
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
> Changes in v2:

Sashiko still has a couple of grumpy points

Konrad
