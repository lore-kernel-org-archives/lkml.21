Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591163;
	b=RqOeEvoqY6Nn5qbORciO/bpYySjr48rSmSwH1cpzIq5saSCp3EOEOIEThv1M0xV85mlX
	 Su/B/DUJvJg5PkyGckB+oGtCzlgDq9IvcrAlGPIcPcbnyYnc3YIG+ofjOshtCJJX0iHfT
	 kannL5lezXfMg1nMhVMqYpuDbuNZoHnw4YR/ZxnRA0dX2G9femCngcKR7B5BcOAAAygEF
	 FAkb+R38pDsnvq6Cm5zIkrEOJFUcLPLG1QXrhW4SISUAdsi+x122oU8aDzMBtatCee0bu
	 Yd464pphWb40Vsy4xGqmOfbfVk2f+e5lHaJObsn7MFumEpZiwYFFwJCBhY4ffUT1BtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=F+9xTBRONQEVKT3eYrqYbURCnRhbQ5onDzGoHrE5NR0=;
	b=moEgeWyst/nLyldcoVG9cJyT1ZIfeIaDLZNdt+TrjcVgBjYVnctv+H2c3cGACgH8wjks
	 9oUzXrQ7zEmJWi8HKOhmXCM7fY0M7jXz5KvyHW2Lbh96foT82hWxiEFJoBhzT9u7ohJyL
	 qQRa3eVhT8CcmWt8QowuRNQFCP4A7RcznS888OO622vCIRZPsUd5P0K4x/cebQn0ThT73
	 vav7wW5dyt1oQC72sPIOoo86AcKTXhSaRd5UIL6+DS0rDN1V+zyDi6g3B97wkpaHU4rF7
	 3nnlQtxFyEe2tLITpuG7j/eri8Qd6C5si/PLn7dLpWf/mC1SaJChSJOA4W1Slj4jByw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtxRyITO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="jIc91rR/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52993606A33B
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52993606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DtxRyITO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jIc91rR/
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q5Ig1844725
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:52:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	F+9xTBRONQEVKT3eYrqYbURCnRhbQ5onDzGoHrE5NR0=; b=DtxRyITOkood/ddh
	f3hcPYcMeqztUTguLvsVMYMS0BRveWWQPrjMRhvaOVtlCLlMBwrcvJnnuuvggdP/
	3doSuCOzl1LmDmaL4LcQTOqKpdMbmPl8ZcGXpvtTGR9lTFJOMCen68++qzOkpNr6
	jZIoYAAo5BzHP6AZUDR/VOl1ZfUUIFMxT+pMiNH7p3BPs/+lQcCq1Vy4/cZ4OfrC
	q2TrUc1GojE3L/6/NJ/Cyt+Aal92C4I9wI+3xytSGYV0JF8I2yTMzUdhkbJ4X+1y
	QCcI1tW5kMpOqLMotVruqDUxTTyH6bKynLF3yBBNxlksUb7yKhdrEkwXqu12achp
	VKIryA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp13ex-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:52:42 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94fd8fa45aeso23585485a.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591162; x=1798195962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F+9xTBRONQEVKT3eYrqYbURCnRhbQ5onDzGoHrE5NR0=;
        b=jIc91rR/+z9TyGstFkL1ozp8Wu0FL7Wrf2giRqlTgbFUITPUMBlYNxy+rx+yxo/1aH
         TP40+VIEgH3ezT1jyOmHGLWTSb+b9Ylad2h8ciwi5Dojg7sxhVHyaUx1c0zQnOd25NxH
         hJCY2a0IW/5r265pQV/F96CpZtKThHaOv158k3aBIx8XO/eIE8eU2ldowIxwgW0o6tdQ
         QPgrfNThqODQg8YWggUBdl1YoWJLlzwjSM6RJWLM1Mhuwhq1fmA1jg3oK0uT9NNvhCP0
         jLK+RHnPj+PLZs4Ung+Fvc+gjsRAtiyxj0uuZ91/AFZbFNdlNgkDwQWLgxMZn1GzSAqn
         raMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591162; x=1798195962;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F+9xTBRONQEVKT3eYrqYbURCnRhbQ5onDzGoHrE5NR0=;
        b=qAl9Ssj28bJh2lbcVD5Y/O+jqg4sUTgxutLc0s7m4mT3uTIpPUoE0I/fv1DDsQ/j+D
         u1ZM8LTnrMFBg53OAB1M2yoOP8Vhip5KUbSoXTm4duvHFulJWVFB5XjDsV8uPqnHTmsA
         14cjBfO+69ZBTgKmbkLu36cnx+HB0LzbOA9rU4M8QPq2z3KmX9n8wYNYxYfNGp32CkBe
         MPWiLHbIMNn/1E3XigR89XdFyWKGQMKpotnEd0TEsVOF6Mz1U992iZDFuGhFE5j0ih0U
         BFVcwJbiVrG1Gq+1HSPiGyKnIGHbX4d+Sy//Qw/SmE6ahfJ7HTB5KY0/ITS7A5xvedhR
         fLvA==
X-Forwarded-Encrypted: i=1; AL+hErEO+f+aLYfn74veJm91NXpJlVdoald2rsEZmzJ4Per3Zn/vxSOBhLjFWasQy7oAHXRPsOOvEuLapRJK+oI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcYRtRi+nnkgEZ5hFmXIUKyR7hvPFFsGmRxMrKhwexakRLJmVJ
	cNAuAxGTzkPYnUUtcDAqLKOPyRRnqbxNsEWFtbyvuGHIm2iJ1+XhSbRaXQeXb9bvK+CLYyS83TD
	Z57p+AebhtzAJJlToHTVy9hLg9rDN0TmMotW08zMPkst3IHptmFVeXWUgmumhYHu5bPc=
X-Gm-Gg: AZFdTZdgfgbOjVX5PIkimlFkkR+0dqQpoZcH50yNH7tLC8e3TMggWLHBEniej6xoHsd
	fUbMeYZSOS/OL4EU4ypASwc/2D7cV/wupaMJEGHVFVlU2b44AL9yoItGnOldvXlyaMyfPylhDqd
	11YmNKcTUeDbNuaPu/Yor4NNNnq+UiCxaQ7Z6Yqmqemmwe2ZnP4JhJdKyCoca3SroIsxMpiX7Pj
	f8cP4X3IbHfT6CsHeij84dRtx2a2CV1rbvaH8rUPhMYS4i/X/P6UmHfSzsOdjxAlPFhTlstxSdp
	9PBtriHHr54Kz7ICT/dnQsw7+AkEbRLuOZ9+JQQfqxfYLx/573CIqviZQe1flO/FEhoqbmJNltO
	Kabc5jhncs+PN9aOuTp4oyS76YT1wezVLXIFVTPKMr5XQFlASjBhVB7NSpHub4K1OXz9O1QYWt5
	WzWHrRlw==
X-Received: by 2002:a05:620a:3ac7:b0:94a:7c46:8103 with SMTP id af79cd13be357-94f0f51742fmr712293785a.1.1797591161461;
        Fri, 18 Dec 2026 02:52:41 -0800 (PST)
X-Received: by 2002:a05:620a:3ac7:b0:94a:7c46:8103 with SMTP id af79cd13be357-94f0f51742fmr712284085a.1.1797591159046;
        Fri, 18 Dec 2026 02:52:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c598ad56247sm5834966b.37.2026.12.18.02.52.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:52:38 -0800 (PST)
Message-ID: <adc67b12-b5e6-4cc4-9806-5e1858ce5c9c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 11:52:34 +0100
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
To: Praveen Talari <praveen.talari@oss.qualcomm.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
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
        devicetree@vger.kernel.org
References: <20261217-rb2-bt-fix-v3-0-e7cffd2cbdb8@oss.qualcomm.com>
 <20261217-rb2-bt-fix-v3-1-e7cffd2cbdb8@oss.qualcomm.com>
 <20a95d24-d112-44bf-ac99-59d0eeb371b2@oss.qualcomm.com>
 <8a66536f-a74f-44aa-8bfd-8016cda9c403@oss.qualcomm.com>
 <051326f5-ad1a-47a9-bcab-b2a60a60e155@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <051326f5-ad1a-47a9-bcab-b2a60a60e155@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: qstrLmxX-sV33khPSn6J-8GTXIRj_PyJ
X-Proofpoint-ORIG-GUID: qstrLmxX-sV33khPSn6J-8GTXIRj_PyJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX4seqlsfLuq2H
 f70Fkeecg9viSJpGOV/+y6nHnnaqMv0OtSWXKR8gMhtskzsJOivgR6VnBUFUOxSaHmWPddBOAJi
 9k3qjHg+u/3j9hhALE4K1H9A/W5lBfyC3MIcUz/duFjchlo53idaF4eCHJ5MGkRrCM9CXhp8P4g
 wxhiYh871utprZbbEPhRyfqkupkHnFqoIQN8OFrNLRHVrP8MtxAPBMml0qXXbaoZxi+iJUaGwxv
 pMw2HzwmdnJvVeNb1eg8aWs/D7LzlgzV2KAOPy10Irj8NZeKraEMRE1t5/b5Sp7U/ma8AN36tdz
 PgE/k05e8nLRRPiAKe1LYVdyewXre+/IueGxvDuyav0mCIoCeKD4AU0AAlTAKvKmJDrN24jVfhA
 qkMa+FUCZCFZlrIrBrFhu7z/YQ9gKS8+Jnv0jfyJQvdw/Cf6F70LZNbp/vPYlyJqKpDBjs0XKEY
 dLIznKcp1Wa2KY/GnGg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfXyFe1OlTHBA4j
 iL97Yeze6iBYxSdQQwrB6D7q+hOFUUpSI9m2WTY/z9+GajAieQutzYfrDj5l2YoqD0ftoFF5dVg
 xZAQzdG46qKM37E3s+OUjbVSvjhNp2k=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b25107a cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=4yrI1F8Dn4W57O4727QA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180043

On 12/18/26 11:47 AM, Praveen Talari wrote:
> Hi
> 
> On 18-12-2026 14:16, Konrad Dybcio wrote:
>> On 12/18/26 5:59 AM, Praveen Talari wrote:
>>> Hi Dmitry,
>>>
>>> On 17-12-2026 23:00, Dmitry Baryshkov wrote:
>>>> Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:
>>>>
>>>>     Bluetooth: hci0: command 0xfc00 tx timeout
>>>>     Bluetooth: hci0: Reading QCA version information failed (-110)
>>>>
>>>> Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.
>>>>
>>>> Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
>>>> considers the default state to be selected. Selecting it again on runtime
>>>> resume is a no-op, so the UART doesn't receive anything until the port
>>>> goes through a runtime suspend.
>>>>
>>>> Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
>>>> platform") depended on uart_add_one_port() suspending the port before
>>>> registering the serdev device. This is no longer the case, as probe now
>>>> holds a runtime PM reference across that call.
>>>>
>>>> Select the sleep state, which has RX muxed to GPIO, before requesting the
>>>> IRQ. The following runtime resume then switches the pins to the default
>>>> state.
>>>>
>>>> Without a sleep state this would silently change nothing, so don't use the
>>>> wakeup IRQ on such platforms, warning about it instead.
>>>>
>>>> Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
>>>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>>> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>>> ---
>>>>    drivers/tty/serial/qcom_geni_serial.c | 13 +++++++++++++
>>>>    1 file changed, 13 insertions(+)
>>>>
>>>> diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
>>>> index 123d1395c7ce..6b476b0471e3 100644
>>>> --- a/drivers/tty/serial/qcom_geni_serial.c
>>>> +++ b/drivers/tty/serial/qcom_geni_serial.c
>>>> @@ -20,6 +20,7 @@
>>>>    #include <linux/module.h>
>>>>    #include <linux/of.h>
>>>>    #include <linux/panic_notifier.h>
>>>> +#include <linux/pinctrl/consumer.h>
>>>>    #include <linux/pm_opp.h>
>>>>    #include <linux/platform_device.h>
>>>>    #include <linux/pm_runtime.h>
>>>> @@ -1994,7 +1995,19 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
>>>>        if (ret)
>>>>            goto error;
>>>>    +    if (port->wakeup_irq > 0 &&
>>>> +        of_property_match_string(pdev->dev.of_node, "pinctrl-names",
>>>> +                     PINCTRL_STATE_SLEEP) < 0) {
>>>> +        dev_warn(&pdev->dev, "no sleep pinctrl state, not using the wakeup IRQ\n");
>>> Even if pinctrl is not configured (is managed by firmware), the device can still
>>> register its IRQ as a wakeup source. Therefore, wakeup IRQ registration should not
>>> depend on the availability of a pinctrl sleep state.
>>>
>>> I suggest checking for PINCTRL_STATE_SLEEP before calling pinctrl_pm_select_sleep_state().
>>>
>>> if (of_property_match_string(pdev->dev.of_node,
>>>                               "pinctrl-names", PINCTRL_STATE_SLEEP) >= 0) {
>>>      ret = pinctrl_pm_select_sleep_state(&pdev->dev);
>>>      if (ret)
>>>          goto error;
>>> }
>> select_sleep_state() is inert when there's no pinctrl-N/names
> 
> Agreed. However, port->wakeup_irq is set to 0 when pinctrl-N/pinctrl-names
> 
> are absent. This is incorrect for SA8225P, where GPIOs are managed by firmware.

I think we can leave out the first added hunk and correctly error
out if there's no "sleep" state then

Konrad
