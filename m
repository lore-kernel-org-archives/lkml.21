Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796900586;
	b=a41SBvQbjo3SMOTIKrmQmYieltrv5OBDM8NQXrHDlKkIos2zACV73l/pLcIV+AMAkPIF
	 KE4CFScFWqXVGTthgbuChg5uROBF8mnGRPzLj7KZrOChAnqSD5mpV5Wut49ojqaDcPEFf
	 iEPyEIeSf8W5bpzAc1+iETD6cUWMDg8p8AXean3oMqhlkZpAZubbqv2Iuh36VSJIEzx7d
	 3kJ/90F/Bg+eUwhRWJoQLpASFA9Qd6r0P4thjSaCAMCdgpOjoc4ENd/l9IcomebRACYic
	 cc/sqnLikUD3q/d2dIMdHMUwdUcR/h4NlV+i5dKxciJ49d1E2PLg/2qBfK9oZCgfYtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796900586;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/ilS5dFCK8V6Ra+WsYcAZ3kKy3hH0hFezoINMy9X2ho=;
	b=d/RtZuhaVnBnefls4KpLfVFnsicu4dxrjvKX9i0We65M9pqMOUFXYcDqJx+EpMSfz/2S
	 7XifItzKZxwnvQ++UQFowMNGUko5rrg9F9FKc1tnYgiNsvScJRlxJvkqC3NcjOzkvuKes
	 v0EISLFNNSIkVHpnNrkRsxw1KGcOGUszVVfLfneoVkn9w1SdjPuR73OdY5u9FXo3RNeXi
	 Rl2F4mCmlr/Mk0dXKTyFGxQ4CBCYF+cvRwvSaCM597yJ/TAcK0j7Pp5X16tEo91nl/J0K
	 bTPblgWqKV8a6lFTLc74BvId4e1MFp3B5rtIWV+yi9x4vviTG7W43uBAVYvjysz2cew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hjdZdB88;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fo4sHw04;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45E18606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:03:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45E18606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hjdZdB88;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fo4sHw04
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAK12V2669097
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:03:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/ilS5dFCK8V6Ra+WsYcAZ3kKy3hH0hFezoINMy9X2ho=; b=hjdZdB88CPzb1mNc
	iwpgzZ1aQtT6O205L+lV3b4bcyh/Uok6lFCcfMoAatHSKseBITXsp9377WzNUZcT
	G9CeveOoKtnCi1LyfrS6OKlIe0tvfuyYfmGBh2JdE871y3rUpMrw0Kpxsleucq+Y
	3sEuEQ5JCFduXNzqTZMGOJHU+glSLDJUlG/IwqFqnCVQVgmkSJgYN9qkN89hnCre
	eD0UERA7+jQ4J9FYe8wO7WwmNmgjh2PIz42WuT0Nf9dyA274bvpTMXBgMIbdVO1P
	uWUSJshNck23D0uCe259tyLBvCQqcdNYwqopd/Pmok4XYwbexYEEpY0dA9Edd6RS
	xTY5xQ==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s04n5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:03:05 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17334f36fso20255505ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 03:03:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796900585; x=1797505385; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ilS5dFCK8V6Ra+WsYcAZ3kKy3hH0hFezoINMy9X2ho=;
        b=fo4sHw04l1aNge9071HtEg6VSyXR9QkzuDQR5Q+YPF1mwJR96629v1NHUaGB9NBI67
         65ohCRnL9ALEK2D+9/m7SMiaeNVn6eO6Q9MxClU0R8mRPdv432NownhyyqlBiU+xlLwn
         UbnlBOyPgINQJ5+hOFaY9FBY5Ap5xfU35PRfej4gfed5L/ly2c5r4XqgAqd9SaoZKzsQ
         5jhIBUZz3PSs1kof4EUQFwmfCxQu9GikSmfzL1pQ9BsNDbTzgm137I9/cdDJK1oGzLSj
         nF54w49UKa7dse9muw8um/BRDwMZlP5iwhXVxDZjVMMfstMXvbpcglsNV8Nn61jhUH6R
         HY8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796900585; x=1797505385;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/ilS5dFCK8V6Ra+WsYcAZ3kKy3hH0hFezoINMy9X2ho=;
        b=W3/9WXnZBIZobvRxuzwIkAJlsC8NFmlPjjOy83/NbTz4I7SvRmYk7vHddy/Es3Aek4
         YV3nIzVbmeg089IsSOiH+HibxiogHuSkXsae39I5xw8E/wmsupQ09l2+5O5ooXKJfuKy
         1NzRUCLdnEjOSquy9Z1kMSVGg1c50dJ6aizrSGgnkkUMlo+14FpzSAnFJQPTBf+DA/bn
         PBjSrbbz0SfGAYsxYV0/p/MREe9MXBMBmUYhkMolg2R8UxkGPxDltHBvPq8slmk+dAi7
         gW7E3sn5RLkEUvGSBG7kAEJt00ZoK+4CcnDmAT9McqSJeZUBn/Vq0XND65xc32yIwxH3
         B8SQ==
X-Forwarded-Encrypted: i=1; AL+hErHhuf8yxPhoDtRMkdJMSQpLJq5gGui0SFknEAi+WRycrq6+hlftBiwFwndAh2pdhxwzMyw2nZVNHtdOl9g=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvsDt6BNf0Pd5q41gS6p3ngXmCdPLLBtRO0iC17itoFVPzDXo+
	MuY5o1Cw7+iPyY/h5Yto76XZAPVc/UY/HInVuK6zznE5on1T1cAmsghClMirgCWs3Txfh+WR/2C
	Y8H7QaolrhR4em2PnW4O4St2rZ7b8Ltxbl/lHS9HR/NoPm9ZHfE241A9f7//4pZ3840g=
X-Gm-Gg: AZFdTZelKOKCi8xQiuoPCy2fn1x9XStZBcqJgMZ3LfjRkgZXaP1DLTt5h8Jyxa3nyU/
	ERbaAWWm7RTUf4WjNztSkmMdLkBxbkubZRX/prNrbL3nk/8A74OuToyIHSh7EWNrnPx7pL303cN
	Ywc7RozTMlzkqffhwmJc44Icu2Q3PvMNr5bzOuk3l7kF7tmrf+5e5q8mAi0KSLyFfNGyEDyiAfq
	V4nQ+FMZNcVqNN4oxQItI8LVxsxx8E+Tudg7GdkYUy3+3MxTP55JKJtC8h4Ha7QSfvDsp91spy5
	z7KeI9iCUzrjIRCmNDS46jtPBwW8eGoJ31v47jgCUYWq/9t9eteztukX+JeD9ERb6PazWp2HhQ5
	irwnFkdmpxFY1k3biVDdqjTq+ZSze3j/Kn9xhLm4bD3DJQ0D+OO+Po8EOXzyXI9vJayDi4AaA16
	YB
X-Received: by 2002:a17:903:287:b0:2ed:83f9:bba7 with SMTP id d9443c01a7336-2f42c57bb04mr55951565ad.68.1796900584625;
        Thu, 10 Dec 2026 03:03:04 -0800 (PST)
X-Received: by 2002:a17:903:287:b0:2ed:83f9:bba7 with SMTP id d9443c01a7336-2f42c57bb04mr55951085ad.68.1796900584026;
        Thu, 10 Dec 2026 03:03:04 -0800 (PST)
Received: from [10.239.154.157] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5f2bsm37417295ad.39.2026.12.10.03.02.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 03:03:03 -0800 (PST)
Message-ID: <0c29f126-27d9-4760-b00b-0b84aa5a205d@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:02:58 +0800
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
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: linux-arm-msm@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-kernel@vger.kernel.org, linux-rtc@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
References: <20261118-gio-framework-rtc-driver-2026-10-12-v3-0-52d78a8f43ee@oss.qualcomm.com>
 <20261118-gio-framework-rtc-driver-2026-10-12-v3-3-52d78a8f43ee@oss.qualcomm.com>
 <20261205110514d8fe89b2@mail.local>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <20261205110514d8fe89b2@mail.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX5HvBs7wM/Ln7
 3mzo9+90uDHfVH2pp6LoCMa4syBzEwOZXeWHcSdnfn4mp6XWCIuJklsxR/iFzu4GNSurkjs1eD0
 LrQOvelW2HvV9W0fB1Qp5sNF+pmfHprV9sj7REpeBV/lmK22tmjb/iTkvDy96+IyG7kqlC8/TI8
 fpt1Ev4i35mcRE+fm7MnqGug4yu+kpfXQmxFfP48RcUNswbGx+kDgHasgt/ZR3WHJ3aKdIGOful
 yeY61KCNCCsz3Q1MgWavaGmwVX8ZDqDA+cTcPnIcLKPeRm9Zxvv5Sh8MQjBcePEoWx1cL2amIcx
 2h1u0YKZyL9iiVDTUS/yohmxLe0le51vWkO47uoAxdTjv4kxAvZsREzM/kGRZtXGJ9A0eF7Q9Ot
 c7ZIBQITZQarQQRRx+95rJ+x70a990ov1SCZ0uG/R+M6c2zkaNzn4n2osyo0o6+LHqetRU7kouA
 iW7gyzYhTJx3mImITvw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA0MyBTYWx0ZWRfX7iKHQrvbTudD
 GY6PtDrJSgGOo+bNAnM1rRfK6IoA4sKZWpHq3LCR5aC5Ebb120Vk+mgDaLzwybMOoqT0MNug+BV
 YkTWYqwX8cpzxDu0EWa2UCLcM26gjaA=
X-Proofpoint-ORIG-GUID: Fho8y0Qpg5nlAfdnhuwihsgCGv4JYcXh
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1a86e9 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=lOWzw_heKBaF3dMzOvYA:9 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-GUID: Fho8y0Qpg5nlAfdnhuwihsgCGv4JYcXh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100043



On 12/5/2026 7:05 PM, Alexandre Belloni wrote:

>> +static int rtc_qcom_gio_read_time(struct device *dev, struct rtc_time *tm)
>> +{
>> +	struct rtc_qcom_gio *rtc = dev_get_drvdata(dev);
>> +	struct tad_rt rt;
>> +	int ret;
>> +
>> +	ret = regmap_bulk_read(rtc->regmap, GIO_SVC_TAD_RT_ADDR, &rt,
>> +			       sizeof(rt) / PMIC_GIO_REG_GRANULARITY);
>> +	if (ret)
>> +		return ret;
>> +
>> +	/*
>> +	 * The firmware may return valid RTC values even when VALID is not set.
>> +	 * Only print out register values for potential debug if it's needed.
>> +	 */
>> +	if (!FIELD_GET(RT_HMS_VALID, rt.hms))
>> +		dev_dbg(dev, "RTC registers: ymd=%#010x hms=%#010x\n", rt.ymd, rt.hms);
> 
> Please elaborate on what is the meaning of RT_HMS_VALID.valid RTC values
> doesn't mean the time is valid e.g. when the time has never been set, we
> know it is not correct.
> 

Thanks for the comment.

Ideally,the VALID bit should be set when RTC time is set correctly.
However, according to the firmware team, the VALID flag can be
intentionally cleared at the firmware side by enabling the
force-time-valid-flag-false devicetree property which is a workaround
for fixing a time synchronization issue when handle it over from BIOS to
Windows OS.

In this case, the RTC time may have been set correctly, but the firmware
still reports it as invalid to force Windows to synchronize the time.
Therefore, a cleared VALID flag does not necessarily mean the RTC time
has never been set or that the returned time values are incorrect.

I'll update the comment for better clarification.

>> +
>> +static int rtc_qcom_gio_set_time(struct device *dev, struct rtc_time *tm)
>> +{
>> +	struct rtc_qcom_gio *rtc = dev_get_drvdata(dev);
>> +	struct tad_rt rt;
>> +	int ret;
>> +
>> +	/*
>> +	 * The firmware requires the whole TAD_RT block to be written in a
>> +	 * single transaction, so ms_tz/daylight (which this driver never
>> +	 * changes) have to be read back and carried through unmodified
>> +	 * rather than writing just the ymd/hms words we care about. This
>> +	 * leaves a small window where a concurrent firmware-side update to
>> +	 * ms_tz/daylight between the read and the write below is clobbered
>> +	 * with a stale value; accepted given the firmware doesn't support
>> +	 * partial-block writes.
>> +	 */
> 
> But if we are never using ms_tz and daylight, do we actually care about
> having them set correctly? Or rather, shouldn't we set them to know
> values so we know the time is UTC?
> 

That's a good point. The intention was to preserve the existing ms_tz
and daylight fields since the Linux RTC driver does not manage them, and
firmware requires the entire TAD_RT block to be written.

However, I agree that explicitly initializing these fields to known
values would be cleaner if zero represents UTC and no other firmware
consumers rely on them. I'll confirm the semantics with the firmware
team and update the implementation accordingly.

Thanks
Fenglin
