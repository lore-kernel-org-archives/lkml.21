Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267816;
	b=5om2Dpyjw9HDKSCVisP0wf5QHEha1vhzQtvm0qmPUdM81FW7jT3HQCgInD7BBgCTC+A4
	 PXb4ahyhF6ME8KJp0PUEkfiFwEGr5YJDzXaHqnikOWowsiZMfJq2z4uzcJjIviTBi98kN
	 1gFmaU2X8UovCn+o7D7VveGuTu8p2jGUa0BM+/csPbIlI+wUL1FpJKoqozGQmy8XmymA7
	 hpFoERcvFu9LAQm8QrN9b7VWTdzPjoplVbNkje8pD7vEAIuGlVpe1xnAs8qRv97ek5PGS
	 m+7JuDfdVZzh02hBesmSds3rsHLDWw44oh9X/ekhUrDpiauS4yVoVQvB8oCoLUbswbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267816;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=N3HJdf5MajirT01pfC31XCi3wsoCEY0++bmEKKalqbM=;
	b=WsveRpLRdcOLGqOWenyvMl6NLmf4z8EJdkHiKeINcvcN6BlFYnAz4bbj+sFp7D5V3EV5
	 5n+wVltwhFUOslN0plN0GrmfGLkwRSq1NaY0RDoA4oZnh56Y2VB8D6nH/6Lb8NUog+1KM
	 jfka84Ti2CHqpXseYCMBmSEgAO0zV6IMXv5ns45+y+o87WJqnQfmRaL7rrZf8NIOKZBe9
	 6Gvwsp/27sVr4famigQcDrSG42HSpTimmOARNWDdM+E5bjU3+HI18URIUSqWnYOey/5tB
	 NS2+3ZqqKM63aFW7k9Ff/QoQgD5/l4/Jml+yOYXLovE4ZWaC72KoFWmnXdlM/JHjldw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OOuPfkqL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GyW5S9OC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85307606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:03:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85307606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OOuPfkqL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GyW5S9OC
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGBOJ13451139
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:03:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	N3HJdf5MajirT01pfC31XCi3wsoCEY0++bmEKKalqbM=; b=OOuPfkqL8AygFZU3
	GQHdli/VyoEQTafIRRn8jaEvEfi7fveTX24HX6PtBuvV9Sdnefds4NCiKmKBfcl7
	7QsLmogBMhFJ3yXuyCf/y8sSmFnWf8FsbhTI1JteE8qYSs9LepkSjYpbjIAMHARN
	Smp6zVEDMMhOthwv9H23/ncHnj4npLHeqitwvL9vVsZbTBkKsmECIO+YX4wqgDhI
	krufFhiVCWmsw18c4vuOQfpr8QZ0SLDDzMPRJVSaVndiFSm8+y1Mm7jyTmpu8Jzc
	S8gZoe/4q9HJlocx4nMGbRBvhBFnxB3e++nf7lkGLlCm/dfyOfbo8FG/QcU6Bw/1
	UPlUDw==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfh3nu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:03:34 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8dfc23cde93so2718768b3a.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:03:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797267813; x=1797872613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N3HJdf5MajirT01pfC31XCi3wsoCEY0++bmEKKalqbM=;
        b=GyW5S9OC8Y2VWZVYxdN8Z62//Bs8cIqcvOPiHwrAcA2vIdz6y25ZGpiUlrhMpv/s3v
         LPox/xerUPLq0C69irSdjXozQQtKhb2xzMuTH9SeMae9tF538h+F2Iz94/1XrMiwTA+B
         x5mZ1Qc2DvHdZJZ8gRgPTwCL+G0vcX47AnjsbhwxqsbQ6l48Q02RFSl2musiHn6OiJ7E
         rs5rfwXeNAVbmu9xvPUtAGjKYGyAOHRD4N3bT55+XSY+dIpA9Xkgxc6BHjEgWJeL4Id/
         qad/beIa++WFB3/vvH47OrAft8X7mpSvGbicgGzyZaRTJWpoeDKItFPWaoQjYremOqfK
         ETew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267813; x=1797872613;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N3HJdf5MajirT01pfC31XCi3wsoCEY0++bmEKKalqbM=;
        b=xRk3rDc5g5nlbHVPBQbzQhHH0wb9afPTTnPpdductruJpDSSaBZFHbTWagK0MOG+jK
         NA8/4hR2C++3SBBTtAGuE13QcoufycQp+AbiOfPMOUq+gqh28Cdo0n3cHKwKJlwItD0W
         Dg58wdxVpykXzYBnw9JkrTNvboMBnuoK8UL+0FfL06ackHYT75CQGFQEDi5OuXqWdgKK
         lNEapLKI7loK7tgJdnyRjqxd3cDaY2QDUg0yWdnR0ML1jw+pVC7HWdg6CtqBIME6OFkw
         I/ypjWDhcaUd/t5g2qAanZ60myLuj71e027ZFHTm6Z3WoY+cxUe+klz0M+TC/lw0UIB4
         oLRA==
X-Forwarded-Encrypted: i=1; AL+hErGxGe+E1UKz0qGIx95bud4Yd/DkW+GWyT7ca5qz2Ac8H/MU6QLC89FqxBd+LGN8WD7EEkf3OvtzgWm9FVo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNzFCsdRKKiAYhvboYFmboQT9j/Ty+GomE8Y1PV8LBTEGvUtDn
	FB0qkM/bG4/wzhSqKJOkJ8evMKHtuywN1oL0soBbPRut5eZPp+/OGSQojGNQEhqZKSLi4TGbhcZ
	BBoMqE1a8Ui+O/BwLf4Jf5mnKPqAloUwQsQoZ9PzspfLvpWSZzI/vexVU1XyrDbhGNtU=
X-Gm-Gg: AZFdTZcECEQYzlfU3H2eM+Gh2MUuyKMUC+QIzJQRtw3//Y6zKKDN6fGrccpOGVvOehH
	Nztk+WBxVYodKsOyhB+L+8gR0rpFc0GFNVuol3NT3lIx4IetfBrqGS6Zg84karEcBnNcmCHy+Mt
	mbgZJ+dKik904HCew5eXcRUqFZjfwgdS5EzdZjW7i/za5cml+FI+zHIK0o+g1qiHZR1Fn/hK0hh
	v56Ck032AZvD+uXBhs2sPukvj+6Ctx7JHyZEYqYb54x+8y7uyiuv/tBckR2qlIghIWwHxDA1fff
	uX0kfnlbzKteEUtFe10BzYZmDXRzHOb3/pxQn1l4VfNJwdx36Mfzka2fyLDJ7bcJG8bB8j14n+A
	Yabh4RCiyXO++z6QGYc3GDvT3J26EnxtpWyYuOkZqklmOBxa3QUwU+8n7bC3FVDcjf7BxJC6JGT
	J39BkVUWSOx9xL
X-Received: by 2002:a17:902:e5c3:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f4a93dfb77mr57297945ad.37.1797267812929;
        Mon, 14 Dec 2026 09:03:32 -0800 (PST)
X-Received: by 2002:a17:902:e5c3:b0:2ed:1df2:8b35 with SMTP id d9443c01a7336-2f4a93dfb77mr57297405ad.37.1797267812304;
        Mon, 14 Dec 2026 09:03:32 -0800 (PST)
Received: from [192.168.1.8] ([106.203.207.244])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b2031sm47352965ad.30.2026.12.14.09.03.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 09:03:31 -0800 (PST)
Message-ID: <72f07481-fa66-4404-bf8f-4b1d40e9315e@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:33:25 +0530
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
Subject: Re: [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>, Mark Brown <broonie@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, ajay.nandam@oss.qualcomm.com
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
 <e6afc75e-c599-412f-890c-649049abcf32@oss.qualcomm.com>
 <ax-JWLN5Dc_jIU6l@QCOM-aGQu4IUr3Y>
Content-Language: en-US
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
In-Reply-To: <ax-JWLN5Dc_jIU6l@QCOM-aGQu4IUr3Y>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: zFoISgz95nm6uPQcQ_aHW5PGrHDtdH5X
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfXwKbkrDUwauiW
 tn3UJaTzVW449uyPCI43nHIVVIsGxLrO5/mCi9MLuAtnb//tFitAaH9f9X0Avk9wOqAA3sLGJZ6
 9MMCSCda+o9MSFbHyt6LHaRL2HfNhrpeculJAjWK7NgHbaArulepK6gHaq+hzk28ZQoWgqmV2GN
 Sy+k+rLQYRLq7uL1uLoro1amyVjXNuvUePmlI5/tvLjeWvM890h+/Jq81UfcLFQw0EIW6w3tzcp
 wqLTRKSeQO1RLE2Zj3DcVZufzjzn7nNObRcl6wq57Dc9BMstcidnRcmBXqk4hnhql8IB3VfcZ2z
 zo46Mard/E4++3GqfLaI/KtZAwFXhMPnPbic+m0tWVII8129Jyl9ovhQ0bk4KZhdPEABMCJByHJ
 0VbmmrnZvalg3WmaAS0jF5bSp4tZtzt3suAdBRLRrpr1mWuYdFPbgN0TDnJ4L2/XiiehzthBfmc
 ivZ0C1DX1tHhxfBVzRg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NyBTYWx0ZWRfXxs82jdk4eQ9F
 RBgjoLv9ff6rzP9sd/Yu1blBDpsieUWt+2WocK0ICkSFYH7xmTVGw86xmsQVw1JFHDstIztG/kt
 UCFC/FecrBGt/dtgMvOR0GzAgnEkSuE=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b202166 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fKaJmuHPCQaIh0XIkxCUpg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=dJ8ox40NMbwIYoQYuVIA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-ORIG-GUID: zFoISgz95nm6uPQcQ_aHW5PGrHDtdH5X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140067



On 12/14/2026 11:44 AM, Shawn Guo wrote:
> On Tue, Dec 01, 2026 at 04:25:41PM +0530, Ajay Kumar Nandam wrote:
> 
> [...]
> 
>> Hi Shawn
> 
> Hi Ajay,
> 

Hi Shawn,

Thanks for testing my patch on Nord and explaining the behaviour.

I went back and checked the device links on Glymur. With my patch, the 
managed links created using DL_FLAG_AUTOPROBE_CONSUMER caused the linked 
audio macro devices and LPI pinctrl to unbind when the clock-controller 
supplier was removed. The SoundWire controllers themselves were not part 
of that unbind sequence.

The earlier validation on Kodiak and Glymur also included some 
additional lifecycle fixes that I had not mentioned in my previous reply:

https://lore.kernel.org/all/20261203-ak-gt-reset-gpio-aux-recreate-v1-1-7795ec3fcbd9@oss.qualcomm.com/

-  controller lifecycle fixes on unbind/reprobe

https://lore.kernel.org/all/20261203-ak-gt-soundwire-qcom-mmrole-rework-v1-0-046ce68c8b0e@oss.qualcomm.com/

- recreate auxiliary device when backing GPIO chip is replaced

https://lore.kernel.org/all/20261203-ak-gt-wcd9378-defer-scp-init-v1-1-33d834e8d307@oss.qualcomm.com/

- defer SoundWire SCP init until attachment

These addressed issues encountered during controller and codec 
teardown/reprobe. So the earlier SSR result was with the complete patch 
stack, not just my local QDSP6 device-link change.

After reviewing your approach, I moved the Glymur validation to your 
persistent clock-controller implementation. Keeping the controller alive 
and restoring the DSP clock requests avoids depending on consumer 
teardown and reprobe.

With your v2 series, ADSP stop/start completed, but playback initially 
failed because the SoundWire controller remained registered while its 
hardware state was lost across the restart.

I worked on the additional SoundWire recovery changes and posted them here

https://lore.kernel.org/all/20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com/

With your three patches, Mohit's GPR callback-registration fix and the 
SoundWire recovery changes, I've validated four consecutive ADSP 
restarts on Glymur CRD using next-20261209. Playback passed 20/20 
attempts and capture worked.

Thanks
Ajay Kumar Nandam




> Sorry for the late reply!
> 
>> I have been working independently on the same clock-controller lifetime
>> issue after an ADSP restart, and I took a slightly different approach.
>>
>> In my case, the clock-controller device is still destroyed and recreated.
>> During the new provider's probe(), before the provider is marked bound, I
>> re-add the consumer links using device_link_add(...,
>> DL_FLAG_AUTOPROBE_CONSUMER). The links are therefore dormant when probe()
>> returns, and device_links_driver_bound() subsequently picks up the consumers
>> for reprobe. I have validated this across repeated ADSP restart cycles on
>> Kodiak & Glymur setups.
>>
>> I saw your comment that you tried re-adding the device link but the consumer
>> was not automatically reprobed. Do you remember where in the provider
>> lifecycle you added the link? I'm wondering whether the difference is that
>> mine is added from inside the provider's probe() before it returns.
>>
>> below is my patch so you can compare the two approaches.
> 
> Thanks for sharing the patch.
> 
> I didn't re-add the link from the provider.  What I tested was the
> initial fw_devlink link pointing at the clock controller instead of the
> remoteproc device.  With that, the consumers get unbound when the DSP
> stops, but nothing re-creates the link for the new controller device, so
> they are never probed again.  Your patch fills exactly that gap.
> 
> However, it only works for consumers that are already unbound when the
> link gets added.  With the stock fw_devlink link to the remoteproc
> device, the consumers stay bound across the DSP stop.  When your link is
> added from the new provider's probe, device_link_init_status() puts it
> in DORMANT (supplier probing, consumer bound), device_links_driver_bound()
> moves it to AVAILABLE, and driver_deferred_probe_add() is a no-op for an
> already bound consumer.  The consumer keeps the clk handles it got from
> the old provider, which are on clk_nodrv_ops by then.  On the next stop,
> device_links_unbind_consumers() only unbinds consumers of ACTIVE links,
> so it isn't unbound then either.
> 
> I tested your patch on Nord.  The sound card comes back after an ADSP
> restart, but playback still fails:
> 
>    pcm1681 0-004c: Failed to enable sck: -6
>    pcm1681 0-004c: ASoC error (-6): at snd_soc_pcm_component_pm_runtime_get() on pcm1681.0-004c
> 
> After the restart, pcm1681's only link on the DSP side is the boot-time
> one to the remoteproc device, and the codec is still bound to its driver:
> 
>    # ls /sys/class/devlink | grep 0-004c
>    i2c:0-004c--platform:sound
>    platform:4c00000.remoteproc--i2c:0-004c
>    platform:f100000.pinctrl--i2c:0-004c
>    platform:regulator-3p3-dac--i2c:0-004c
>    platform:regulator-5p0-dac--i2c:0-004c
>    regulator:regulator.32--i2c:0-004c
>    regulator:regulator.33--i2c:0-004c
>    # readlink /sys/bus/i2c/devices/0-004c/driver
>    ../../../../../../../bus/i2c/drivers/pcm1681
> 
> On your Kodiak/Glymur setups, are the consumers actually unbound when
> the ADSP stops, and if so, what unbinds them?  I'd like to understand why
> it works there.
> 
>> Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
>> ---
>>   sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 53 ++++++++++++++++++++++
>>   1 file changed, 53 insertions(+)
>>
>> diff --git a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
>> b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
>> index 94d96130245e..3cafdfee4e7e 100644
>> --- a/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
>> +++ b/sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c
>> @@ -8,6 +8,7 @@
>>   #include <linux/device.h>
>>   #include <linux/platform_device.h>
>>   #include <linux/of.h>
>> +#include <linux/of_platform.h>
>>   #include <linux/slab.h>
>>   #include <dt-bindings/sound/qcom,q6dsp-lpass-ports.h>
>>   #include "q6dsp-lpass-clocks.h"
>> @@ -126,6 +127,55 @@ static struct clk_hw *q6dsp_of_clk_hw_get(struct
>> of_phandle_args *clkspec,
>>   	return ERR_PTR(-ENOENT);
>>   }
>>
>> +/*
>> + * Recreate provider-owned clock links after an audio DSP restart.
>> fw_devlink
>> + * creates these links only for the provider instance seen during boot.
>> + */
>> +static void q6dsp_link_consumers(struct platform_device *pdev)
>> +{
>> +	struct device_node *prov_np = pdev->dev.of_node;
>> +	struct device_node *cnp = NULL;
>> +
>> +	for_each_node_with_property(cnp, "clocks") {
>> +		struct device_link *link;
>> +		struct of_phandle_args args;
>> +		struct platform_device *cdev;
>> +		bool refs_this = false;
>> +		int i, n;
>> +
>> +		/* A disabled node is never populated as a device; skip it. */
>> +		if (!of_device_is_available(cnp))
>> +			continue;
>> +
>> +		n = of_count_phandle_with_args(cnp, "clocks", "#clock-cells");
>> +		for (i = 0; i < n; i++) {
>> +			if (of_parse_phandle_with_args(cnp, "clocks",
>> +						       "#clock-cells", i, &args))
>> +				continue;
>> +			if (args.np == prov_np)
>> +				refs_this = true;
>> +			of_node_put(args.np);
>> +			if (refs_this)
>> +				break;
>> +		}
>> +		if (!refs_this)
>> +			continue;
>> +
>> +		cdev = of_find_device_by_node(cnp);
>> +		if (!cdev)
>> +			continue;
> 
> of_find_device_by_node() only finds platform devices.  pcm1681 is an
> I2C device, so no link is created for it at all, and the same goes for
> any SoundWire or SPI consumer.
> 
> There are also a couple of more general concerns:
> 
>   - Even when it works, every consumer of a DSP clock (macros, LPI
>     pinctrl, codecs, and with them the sound card) is torn down and
>     probed again on every DSP restart.
> 
>   - It walks the whole device tree on every provider probe, redoing in
>     one driver what fw_devlink does in the driver core.
> 
> That's why my series keeps the clock controller device alive across DSP
> restarts instead.  The consumers' clk handles then stay valid, and
> q6dsp_clock_dsp_up() requests the clocks they had prepared again once
> the DSP is back.
> 
> Shawn
> 
>> +
>> +		/* Persistent managed link; probe ordering only, not runtime PM. */
>> +		link = device_link_add(&cdev->dev, &pdev->dev,
>> +				       DL_FLAG_AUTOPROBE_CONSUMER);
>> +		if (!link)
>> +			dev_warn(&pdev->dev, "failed to link clock consumer %s\n",
>> +				 dev_name(&cdev->dev));
>> +
>> +		put_device(&cdev->dev);	/* of_find_device_by_node() ref */
>> +	}
>> +}
>> +
>>   int q6dsp_clock_dev_probe(struct platform_device *pdev)
>>   {
>>   	struct q6dsp_cc *cc;
>> @@ -180,6 +230,9 @@ int q6dsp_clock_dev_probe(struct platform_device *pdev)
>>
>>   	dev_set_drvdata(dev, cc);
>>
>> +	/* Recreate links while they are still dormant for autoprobe. */
>> +	q6dsp_link_consumers(pdev);
>> +
>>   	return 0;
>>   }
>>   EXPORT_SYMBOL_GPL(q6dsp_clock_dev_probe);
>> -- 
>> 2.43.0

