Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590835;
	b=pOetL6nt0rJJAsfc68QjxHIqxODZMOwLwGg/Jmtm3G09k1zRtmjPSvDlgwo4kBjwxN5U
	 xpEFV5gFzax6ZFqZnomx/keZhCvLHy8iq7x4ESWc1KeXCjb6HbZ4s7WvFNQAtGR4pBvQ0
	 ARNiDAhmmKf5jO5HV1uMcIRqM3GwtUisXBOl8sAwDiRgJiWRZy5XbfpXeUlbwYxCyreSy
	 P0M4r+C8uWjgU60mXhpK0rbl5JXAHRpnVyegCR1VIBcZhJEA7CGKIUcgvcwmEJy60CKOf
	 aKSRP0D0pAcqzWXOfQG5bhSzns3ke3f9T5AfJ0aa+yxpAD766xB9GjcwPWA1UgkaURw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590835;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=51V12BYQIQkARvzCwp3qN4v9V2DW67JD+vhd2SF2dG4=;
	b=I4vQs3XmQXNNgnTFsCHAGYkLO0YDWC/yID7XuMHJaJYdI0m5brSTSP8njU2n/bXvPQJk
	 tMv4W/Pk1Nhg0tSMP7bSyudccvrrG9VbN/2aBVmPuybhbRMdExFe2k9Bm8cJnaGy+YgLy
	 LI+Ob0Y80ZpG3rD6MQ9x9xO6QlFJhgivi6aZspIRfY4wcHJkkDjKuBNmIYJNM2g3a6/ii
	 JBqu3hQm4T22KwuKB5S8jZ1OvceKMXvQkx9BTdhL73qAtmCIFpzqy1gLpMfwnQNxM1RGZ
	 IFeN1UF2Lm41c9jEX9vma5riDYsDK3bL3jzGwcrIWvFjdn121xX5PH2SKYbAZWpPPQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="QZpJR/gU";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dL3YdtQz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 464FE606A333
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 464FE606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QZpJR/gU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dL3YdtQz
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Pw191844581
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:47:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	51V12BYQIQkARvzCwp3qN4v9V2DW67JD+vhd2SF2dG4=; b=QZpJR/gUtEsDUIm4
	9h83WDrqJOfkrTQ6VZR0cY7E3TiwXz0JvMfk9EzBfNMjxvw2fS1Mr5UMvZWYOIUI
	KilDQRoXR7HQXYSSOw8IABO+uZqfUYKs+11p+rGWuTi9pRnlPeb9wmw/cLEf8gu5
	K5R7MWysQ8dnCvM++eKOJXySKZzI2aVE+viUodEn8eS+Md8dHI1vj8+ZhJ8Qyjea
	L1TCuksi/I5+ZKLrSh+puE+mxdHJZp3EArCgzr6FfKYJjgKL1WfbMQnZP8H79oog
	imMjeRaT2dPQpLRH6RTc+hy6ZiVR9/GXWaXSVYjuqwpxWPGuESxpTt7N1Fmy/bHJ
	ONl/Hg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp12wt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 10:47:13 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso1615826a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:47:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797590833; x=1798195633; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=51V12BYQIQkARvzCwp3qN4v9V2DW67JD+vhd2SF2dG4=;
        b=dL3YdtQzcZqGSet8JWZvxEMvJcz9ETX3qqifeU2NV35NUgTSGkq713fypTOVKZhzFf
         DuP8eFgUeNXEtbsAJkBAXTnh2I6oZNZ0yk1IKGuu6kbgPI42QqMzd5HhkP4C/yB+l+iB
         7GQDIHVamPo1tLdrpJQGIckXnTc4o3xttbSDSPnleuAhvurusHWKkJTP+2nlhuwyv2Xa
         /YBAEuf1GP1v42BBbhs6bED2cNVwHyS+kGVfedlFoEYwbYyOhQTZYG03PRZaOqs2sZjv
         8jIKN7LK2mCYEpY8ZHTCI6swVVmHNZzQlUg8q7eBGselzUEN7VXpwi3O01h7xi70kh9b
         uBnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797590833; x=1798195633;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=51V12BYQIQkARvzCwp3qN4v9V2DW67JD+vhd2SF2dG4=;
        b=sSeq76xUu5nti3GL4n/U3PAZz/pVRaLYG+oE9zIE2jy9Y6iSO1kXsiyZYcWcmTJkQe
         Pe60i2QJB2sXGIwfUIX4/+VScKljFcUPsh76yt+nsQNUjkWbewYgIGIlp49h0rLolyGF
         mFnnzl0tv2w8BPVYXv1fPdzVITCrJCfdfwrprtlmppCh3kbTASi/+8RkMArtF9Aq+zGZ
         mRh+pHw+LrfMIGUc7ZgQb3ENcbxPvODkESLM3wL49p7/sf5nQw0/JBpQUiQVEGEuywJN
         hedv/DkRsNMXh7K5b9HK6Dq6slFW/Plgyh9pjPSwrQWGDHp/M4fK9laWJxnHO4CAoLgp
         coFw==
X-Forwarded-Encrypted: i=1; AL+hErEIp/rcPG9WtbrIKiTyZiVwZhlqMnNOK1ZZWRosruyJn0EWqgL6pvhHMTesvAqyRut7co8grTHtz17fM7s=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4t0vnaAd5zsukHMXEwoLhMxNdHNhufyuPYXq8qMiYFinC2soL
	19TUBeZrfN6g5328ursTCuGofXlKfXm6LWsEmC/XSDxMhA3aeFIocuHrza7NokRERlfmobqs1Gq
	mkpjl5n5Qqyfo/ro6cKQTEjc/pQCxwwKkj99ohypR/8YnCMcptCSOcHxvVzBaegXEMWM=
X-Gm-Gg: AZFdTZdRf1xvQlPhUpwDmzX8vsKFar9HY4ziygr5pyuwOo3Q0Ry5IAf8tTdAhL2Aj0P
	oplSzz9DPnhjb8FXaxo4XbBEE6faqJv9o6EX/YzkzavZy2ySEWSfMmr1Yn4BF5VX+6Q3xuEtPJJ
	XSnzgYPZrUNJ6FvoJjqq9chjtYTKEXVPUwN66oZkvVHir9demBhGIepQldVNKzP+Bso7uLAgCE6
	0ne6qxWJnxuPWzXAa3XzJoKeWGW0t1WQq/DehwfSTnc3RghQM4SSkHcFla3SRFgd6dfeURQzyFu
	zg+JMHSjq1r9s/30dQcs7CeTZc/rEzuCiJRcbj9mH3JWlGiqDZB/EaCa5o9oYODA9tMTbtbSMAC
	K4WI31wFWjBpQFHxZ5JhIQAQwD9VZSRrLXkvJN8t0sZ66T4aC0W3qFatiK620RBAwqy8GK/foc6
	HbpA0Xgj6K7OHQNQ==
X-Received: by 2002:a17:90b:384b:b0:3b9:7cd6:c9c9 with SMTP id 98e67ed59e1d1-3b97cd7007emr2920507a91.59.1797590832853;
        Fri, 18 Dec 2026 02:47:12 -0800 (PST)
X-Received: by 2002:a17:90b:384b:b0:3b9:7cd6:c9c9 with SMTP id 98e67ed59e1d1-3b97cd7007emr2920490a91.59.1797590832258;
        Fri, 18 Dec 2026 02:47:12 -0800 (PST)
Received: from [10.218.14.97] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef799f8ac8sm11001252b3a.23.2026.12.18.02.47.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 02:47:11 -0800 (PST)
Message-ID: <051326f5-ad1a-47a9-bcab-b2a60a60e155@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:17:05 +0530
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
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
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
Content-Language: en-US
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
In-Reply-To: <8a66536f-a74f-44aa-8bfd-8016cda9c403@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: 2sGfXcZaPTDiU9T4viMhQs0__BnSjAhP
X-Proofpoint-ORIG-GUID: 2sGfXcZaPTDiU9T4viMhQs0__BnSjAhP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX8Ovw15NsoWwi
 VsZ+frWLDs2ZaPm4iwPJ6xdq4DARnoA3DYR+j9bJBeZgT8V9FOwxml7p15MWnn1NRXuB5gpjFnq
 OPQR2Cnr9ZkFxjxYGb+iPeWH6K2ylJFwGQ9CCsrhBikVf+Rw5ra0niTGRFPboPT6cTVWVYpqskk
 WevysUA78VNYDwtBxdKfyaysf6QPhuGwY2LtbBDS4IL/INetJrUR0+pXEWrGOZCHcTDgAXk3hU7
 kUSuBqWEA3ZwIiMhjSFj003pu+O+8INIGcM4y02HfhkZQHrmdiqPSHfiynLafU4z6KrPefwdAk8
 FW0ed18PxMwPtXo3p0diiSY6cDOuwprSMlmMXtAWd/t6ZoJNkw+qk5sPDxX9vbvv5lR59DLCjLY
 Qi9xTu1+yd7wsCbSF4gR9zenoGfK2rTYBRLu6PfE+jF05lPJwH8ArcjkGWj1Os9Px6UEFut/4zI
 ARsiTnxl8B6r0G6WswA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MiBTYWx0ZWRfX/Auqsx26jNgx
 b0c2qis9dYYOQbv3uFlNEZBg06esB5xgUxYG6mxhFF2ZMtGdFyLIgkXFcqrEPSWW5YmodZGxLLE
 QnqXXxR99sTuxP4Br0dLTrMnLrR/jNE=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b250f31 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Xke1-38LR_j8iaCn3OUA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180042

Hi

On 18-12-2026 14:16, Konrad Dybcio wrote:
> On 12/18/26 5:59 AM, Praveen Talari wrote:
>> Hi Dmitry,
>>
>> On 17-12-2026 23:00, Dmitry Baryshkov wrote:
>>> Bluetooth fails to initialize during boot on the Qualcomm RB2 platform:
>>>
>>>     Bluetooth: hci0: command 0xfc00 tx timeout
>>>     Bluetooth: hci0: Reading QCA version information failed (-110)
>>>
>>> Qualcomm RB1 and RB3 Gen2 are affected too, but recover on the first retry.
>>>
>>> Requesting the wakeup IRQ muxes the RX pin to GPIO, but pinctrl still
>>> considers the default state to be selected. Selecting it again on runtime
>>> resume is a no-op, so the UART doesn't receive anything until the port
>>> goes through a runtime suspend.
>>>
>>> Commit fb47423dc7bf ("serial: qcom_geni: Fix BT failure regression on RB2
>>> platform") depended on uart_add_one_port() suspending the port before
>>> registering the serdev device. This is no longer the case, as probe now
>>> holds a runtime PM reference across that call.
>>>
>>> Select the sleep state, which has RX muxed to GPIO, before requesting the
>>> IRQ. The following runtime resume then switches the pins to the default
>>> state.
>>>
>>> Without a sleep state this would silently change nothing, so don't use the
>>> wakeup IRQ on such platforms, warning about it instead.
>>>
>>> Fixes: aee1f94dab13 ("serial: qcom-geni: remove .pm callback, use runtime PM in startup/shutdown")
>>> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>>> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
>>> ---
>>>    drivers/tty/serial/qcom_geni_serial.c | 13 +++++++++++++
>>>    1 file changed, 13 insertions(+)
>>>
>>> diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
>>> index 123d1395c7ce..6b476b0471e3 100644
>>> --- a/drivers/tty/serial/qcom_geni_serial.c
>>> +++ b/drivers/tty/serial/qcom_geni_serial.c
>>> @@ -20,6 +20,7 @@
>>>    #include <linux/module.h>
>>>    #include <linux/of.h>
>>>    #include <linux/panic_notifier.h>
>>> +#include <linux/pinctrl/consumer.h>
>>>    #include <linux/pm_opp.h>
>>>    #include <linux/platform_device.h>
>>>    #include <linux/pm_runtime.h>
>>> @@ -1994,7 +1995,19 @@ static int qcom_geni_serial_probe(struct platform_device *pdev)
>>>        if (ret)
>>>            goto error;
>>>    +    if (port->wakeup_irq > 0 &&
>>> +        of_property_match_string(pdev->dev.of_node, "pinctrl-names",
>>> +                     PINCTRL_STATE_SLEEP) < 0) {
>>> +        dev_warn(&pdev->dev, "no sleep pinctrl state, not using the wakeup IRQ\n");
>> Even if pinctrl is not configured (is managed by firmware), the device can still
>> register its IRQ as a wakeup source. Therefore, wakeup IRQ registration should not
>> depend on the availability of a pinctrl sleep state.
>>
>> I suggest checking for PINCTRL_STATE_SLEEP before calling pinctrl_pm_select_sleep_state().
>>
>> if (of_property_match_string(pdev->dev.of_node,
>>                               "pinctrl-names", PINCTRL_STATE_SLEEP) >= 0) {
>>      ret = pinctrl_pm_select_sleep_state(&pdev->dev);
>>      if (ret)
>>          goto error;
>> }
> select_sleep_state() is inert when there's no pinctrl-N/names

Agreed. However, port->wakeup_irq is set to 0 when pinctrl-N/pinctrl-names

are absent. This is incorrect for SA8225P, where GPIOs are managed by 
firmware.


Thanks,

Praveen Talari

>
> Where this would fail is on platforms where a "default" state is
> defined, but "sleep" isn't
>
> Konrad
