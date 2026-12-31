Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703236;
	b=1ttu1abu4JN1zFl+YmBtHFdjFJDBAmnyw6lrO3pQRXmKItkugK/w8ErdvrEHq0ifcaCT
	 Bt6VTJK51P4eDrAgYbCztCvNMgrjfj33kcoyR23GTeaBzQbSTumAjGa0OAiZPyLvWV9Ji
	 qGwwnnYwffdB5jGE3/LKw2k2ZdA3nIEgb+6pNzqRNUjHJkRa488iATXTIS94dXwWj1SlJ
	 35QQQzLfjVrqtqnfhw+T/FgO+Vqz4MXslykrYaiCKfqaotxY98Gu2k6V52ntBAxDPtweT
	 WijstoPYn+p9Bhbdk+mUF7uuL1yvUzlISneR68cN4zFmEBdS8MadjRj1KUvICRUxUZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iU/jXJX7Szd2GhZmBy29uUdYyz8NluzLlmPT+jUHAi0=;
	b=kuiSEsjU1iQ3Ok3gN/xwMqDpQLZyV/aSPXOWHOO4fLyqsNa1I4dnC1ce3FTZGTV4vyeY
	 3xt7qtahSjr6nj3mF2q7fwLYZTEiaWdyTZLUl4Jeni1xBZuuOz9nf92HJ0Bul043IPP5d
	 9T7ivGoUeFmPRanhwbmy2QZEXwgtK7zXxoGywFxrXtHO9068UbL+w5XOjdIVXKG0WO3lr
	 GS13gl+Tu6wPWKM4I5dbZzNikuqu3cpOAiZEDMziMsbssmi+29lYP1LladmZ3i+wpSRhX
	 VdSS5t2u3FMBIwOmn4UatHpObdvbgd4KwNlu4d4Vj+PMbmSbpLD1ZQnXMURy/gQC4kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+tdxEB4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TLFtg+ZL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D015606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D015606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+tdxEB4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TLFtg+ZL
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5ttZ83361612
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:47:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=iU/jXJX7Szd2GhZmBy29uUdY
	yz8NluzLlmPT+jUHAi0=; b=F+tdxEB4hhnTHHdk7rk8lMpqzXsz6jZRu/3VLWuu
	XUkLYX3g9KnU1AwVsvSQwzIya5qugoTs/7Coyrf4S0SlGO4SJwzNfHFQNhMXpnfK
	MkGly1wwNlNCXDO6m60WLr2kWr1FXypYKNO6pmOKmWpBdZDwguEpNWndeQyv8tKQ
	MZb7RairkpqpR08L0/G+pdyhvOwzPuYAQQa+NbUHZ8fthzOOtcP7srgcJbrq13Sg
	UzSYIrJxp3foivPbevKvMaeNRT842/Pbst8SZx+WQQgmw+LTD54ZGebL6lkU+Dk0
	X1EJKBwcYJYvH2zDVkz+ds/75REs3gkaSJCAneffzJkr/g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu40nsf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 07:47:08 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f78875d311so66165685ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 23:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798703228; x=1799308028; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iU/jXJX7Szd2GhZmBy29uUdYyz8NluzLlmPT+jUHAi0=;
        b=TLFtg+ZLrvVT2fHcIHP2mcXP2s1EGqL4epu1vGGlkisgoPgEwhRi9JE7SJIsZgP3su
         Tjy07l/Lw9F6qy1TFkn5ips2zvBLXGdXQOZEujQ0r3TNWFPrmsrh7v6JAxk/gtA2MWFb
         HpZ6FE8zCInMby1n3BiJtHjcXqQYmf8aeJNH7XBQvH/pJYi7MTfLstnEtuZrKAGIcpc2
         0ZdAIe6E2NKX4Bxvl3t+xYDJwmAkh7VCZXzSV+1QNiB9UcTY/E103Wgq5D7YdiouPAfv
         jw7SBVthRwRoPkqjeDJXapNDDUxL51QGLTt34xvyCQLbg11JARCRFx3XkJbSFPTXqk6S
         X44w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703228; x=1799308028;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iU/jXJX7Szd2GhZmBy29uUdYyz8NluzLlmPT+jUHAi0=;
        b=NbjPJIdnloaWSAZDdUvW8oAq1TYHHxkGmpIEE17uvUeUoB78up40iH0iNGecG/Jk8b
         CR20IFKvS3xYkbeRZiab50Hk8GbL1Co9X7Nc8sUcGf2C1NXaA7nfhDyRsJ1uJBbVpT1P
         NuFJJbDlKwEERdN62r46rljYAULge074kHv0cOgeQh1ltF4eyVRKLaEoITRdowla7VVb
         XwSzDjfnZoSZ62TerqqRnIrli+z1/hNQB0GT5pLajDVX2kPRsSSNnhIora01a6PX5cLL
         txHlIf3R5W0Jw7ekzIILTEnCSQMMJjKfBxx4LNUIrP5JjHrTnaeb3nOibGM86rl2xZWy
         66CQ==
X-Forwarded-Encrypted: i=1; AL+hErHN2zbPtpnDQ77UnZssAhCAFjEemk4G5F1CC3XGgy7z6kegdYJ4NfdMs8Pnr5z/Lb4SqPhSNTcNMuZ+vvI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGjqxjH4vOLnWdKzNljL2M1SxFsNTXpaObeMK/8R4K2K+BY9rlS
	Bu+VBIwvSh3CGpXlXsHgVE9zeDnIN2EJpQu3SKZtm6C4z1jq3tVZho5JshtLBhBA657/Vtkx8YV
	UE19VIL438Bj3UcrGHoGbivtKUMU4fOLq5z+3nXDhTHWhKKrpqGStiZB8dNzT/xEMAm8=
X-Gm-Gg: AZFdTZcflXq7jOhSQT/vFgmwgjSEv0VzgiqpnMqSAZFj3pkdgSRQL1/dmRGlkM+Y9pM
	y4TqHGgN8YdfZFxNP2Y/OH3kV5Ks9zi7tJiYFDhKOYMyrLHiF6Gd8N5jLm4vJqAehAywqzp+iLh
	IZ1tQASb/WT8mzmPAg2xbmrojPLKoQzycJ8bvJhVHbetywTgp5I0tSI1kXpdRCC67zh47lxN0z3
	yrCW7vbDKcTLFuW27S5JuU1g2oGHOZ1HAYg25neYqdznUmF48uynCeSNOdXVNnp3LhCvt+yqo5g
	cMTU6HJB96t+6m/KiiiEAUbFpm/C8NgSWgJTLJYEFEiOfDK3xiTARSpQerQs27Md8ZE97yTqREY
	MRBSmbKkLkxNT9UVWOLy4rWevi41231a8ok3zOegl51ibMKhG3vj7q036rMEbqeyU114u2eP8EU
	FeP3NitwELHkw+RnADqVE3wrk=
X-Received: by 2002:a17:902:e804:b0:2f5:2d2f:dc06 with SMTP id d9443c01a7336-2f772334c35mr238838605ad.42.1798703228058;
        Wed, 30 Dec 2026 23:47:08 -0800 (PST)
X-Received: by 2002:a17:902:e804:b0:2f5:2d2f:dc06 with SMTP id d9443c01a7336-2f772334c35mr238838445ad.42.1798703227554;
        Wed, 30 Dec 2026 23:47:07 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm166117335ad.47.2026.12.30.23.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:47:07 -0800 (PST)
Date: Thu, 31 Dec 2026 15:47:01 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] pinctrl: qcom: lpass-lpi: Restore pin configuration
 after LPASS power collapse
Message-ID: <azYIdWo-l4U7beu-@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261216131607.242430-1-shengchao.guo@oss.qualcomm.com>
 <b8f28524-c1aa-4de9-8c58-0b25d416409d@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b8f28524-c1aa-4de9-8c58-0b25d416409d@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzMCBTYWx0ZWRfX97T7HBPp173w
 UqSNnp9zckbFsS8G3mcplEoheO+IyE7Z5gvaJPaR34njYfEroNXC8ElfkcmDzaGc6xGbj7HnTMX
 kubJmttHOO6ALOVtvjTK1Gn1eEBd6xA=
X-Proofpoint-GUID: Uy2UdoURdy-zqu75dFBWasV3MHA95fKl
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b36087c cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=OwtPhaJV3-HZa36DDScA:9 a=CjuIK1q_8ugA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzMCBTYWx0ZWRfX4/wSGBfDP3jd
 llFyXms4UXl9BWJdJgmXuC7VMApziCJY/pugHNku1hG8rhIey4ZWlnNqvDrr9knp99wnOMi7GjW
 ShMuj0bvn4qkb6oilJzqI3dlaW/9zawcIAX906pAt1OTQPajPz1RoFYLfSuk6ZqY0mP5UzVsoNq
 5QBPSDRT8PrB3I9QqwT03qK4JBHkb3UzOy7m/8ixkjJ5bnuSUDOUv4ImCXDIlDt7N/YIa1yFUTI
 wc4zniVMkJdncb5GVSjjfDVHpzdO28p4CIkDzoG+Q29k9MqWA5Pw4jSVSMdWksUAEehvtt47pj1
 MzxKPce+dyhbP5iymn9PgYHpM+/akMGH3Mxs5nlPC53gHiNLEqOtwsQjMIMD3pvoD/ZahbRPFeY
 PkfiEq9oDtMidUSc2XxhBLS4+BXtM+fyMdDb7jRCi32oKMccstnL5DF1Azj+c7unqJHxTcB5WyO
 1ZrraVpqVFbIKfuJ6Nw==
X-Proofpoint-ORIG-GUID: Uy2UdoURdy-zqu75dFBWasV3MHA95fKl
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310030

On Mon, Dec 21, 2026 at 02:18:09PM +0100, Konrad Dybcio wrote:
> On 12/16/26 2:16 PM, Shawn Guo wrote:
> > The LPASS LPI pin controller loses its register contents when the LPASS
> > is power collapsed, which happens whenever the audio DSP is stopped or
> > restarted, whether audio is playing or not. The driver never programs
> > the pins again, so after an ADSP restart every pin is left in its reset
> > state: an input with a pull down, muxed to function 0. On the Lenovo
> > Yoga Slim 7x, this disconnects the clock and data pins of both speaker
> > SoundWire buses and drives the SD_N lines of the four WSA884x amplifiers
> > low. The amplifiers never attach again and playback stays silent.
> > 
> > Keep a copy of the values written to the pin configuration, pin value
> > and slew rate registers, and write them back when the registers no
> > longer match the copy. Write the value registers before the
> > configuration registers, as lpi_config_set() does, so that outputs
> > don't glitch. Also keep the value of a pin that lpi_gpio_set_mux()
> > leaves driving as it was without writing it. The separate slew rate
> > registers are shared between pins, so only compare and restore the
> > fields set through this driver.
> > 
> > Check this on runtime resume. The consumers of the pin controller resume
> > it through their device links before they resume themselves, so the
> > pins are restored before the SoundWire controllers restart their links.
> > A pin controller that stays runtime active across an ADSP restart, as
> > during playback, isn't resumed, so also register for the LPASS SSR
> > notifications and check an active pin controller once the DSP is back.
> > The pin registers stay accessible while the DSP is down, they only lose
> > their contents.
> > 
> > Since the runtime resume callback now takes the lock, initialize it
> > with devm_mutex_init() before enabling runtime PM, so that it stays
> > valid until devres has disabled runtime PM.
> > 
> > Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
> > through the remoteproc sysfs interface during playback and while audio
> > was idle.
> > 
> > Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> > ---
> > Changes in v2:
> 
> Sashiko still has a couple of grumpy points

Indeed! I will address with v3.

Shawn
