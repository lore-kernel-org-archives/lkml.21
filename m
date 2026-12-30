Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617240;
	b=pvcfu5RERBx8Ig9Gl5LW0XL2CCkMOg1ODDxvSPNhWGiyJgGG1nXNdD/sG+AP1CSDD1VV
	 aIEa8xhS8qZkoBOWi09gmZc0by1wZVeyMtjRPlDHUixI39aTXcQ9RZbbbrSGMw2NpJZcw
	 +19fN5DUa311IUmL6gsgpCho2AI+rbHIMF9E9TFm27yOaHYr3TpIvMjNmvbUIoGZ8lf/q
	 wicOslNVDlEARnYwz7wlRAhwRLfzS8Hhqg+SOCGdGsZXCZeastnK7Hx99x3UWhxcHY4Mb
	 7Tln61fmWkioA9uX3bJvsAP7lfodV+52NG7pPRJoHCBcrzwnuVfHChqCxRULZ0YiATA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617240;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R/wAOA3gf72x6u9TwyjNIcGKL3BeDtr5+YOrXs3DXUY=;
	b=Hx7WaownKcv6FQ6AQbQgehYyY3ADCiK+fa5jnEuSiHIQ2vlxjH3FlOTLYncK3GGHddvB
	 ZkgKo9p3E+yQ1+eNev2J5NCBWFHlrf2+RyOH1/T6yOeKoyCgtA7caqwjfL61nyz1LY5/T
	 I1Qs6/1ULpefyuFWfrudEAYc0vTLKs81rILvB3kViGzedJbBCPmklP0pTHb7SvLXhM0mi
	 CR3zM8DiLeXxrbHwPESbVR6zeSsWA9Q9KNoYn6eNl/kl5itkNMJc/8CUt0lZEp8NvjOud
	 BLQ7WzMSG4uPq+i0/BjTSg1nKl/QPgE7ZvPrZrhEkkTERAALYWZ21CLlKrVcTp9ls6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMJobYin;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQQw5nrQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E86606A683
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:54:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56E86606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IMJobYin;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QQQw5nrQ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU6a9Bw1467775
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:53:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R/wAOA3gf72x6u9TwyjNIcGKL3BeDtr5+YOrXs3DXUY=; b=IMJobYin4z6smkfC
	POFnpMGfGbV4FjIxUZBFsG8zh4FeGLcCu1NcolPMKCDKds+zHNKHb8srsaHJXHpk
	zevHDTkbxSpqbaxM4ARncJLDJo22BSwZLbbfk2uszxKrhwWOw8UvlfiGszVxN620
	SwqEocOdonaDIF9kt3m9wx4W2uvfZ5e6cOx13OV0FRXha6aBKSJvthoQrzwYKbkv
	Uiq1M4vUZbl9b/ne/cwoKUurboE9y+R7G41mKoocIK2u1+i2WAIerTVXH7g76Bt2
	v/i9dqPmHAIaq2rey7vaSx4aQ8J6mcTmLUDDSG1GN381DkaJG8kZqFxVb7RWVv1G
	+TRQvA==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvsa40w7h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 07:53:58 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f731a544d6so101450345ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 23:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798617238; x=1799222038; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R/wAOA3gf72x6u9TwyjNIcGKL3BeDtr5+YOrXs3DXUY=;
        b=QQQw5nrQj4c+GlIX2TfsKvX7ir2/c2B9keaROLwuGSNbhV7ljDSbqvXtWJav4likuH
         Vv6xiIj5AfwcFbmc6Q/6Qf57pGPaeXC+cYFmnQqYEqq+Rnoo6yKqRb36bLagtz2EQvKH
         mZoSBj+FGAjHeDz1RccGgL+TvtfezWP0Nwmot260ddmqiWGqyyF5EQd0kU3L7yuySGL+
         NbJdHUjAuLtlKUoqQ7MHLboFD1h9EHMpPmmxHlxGelMZv0NH2WdD7P7Lvy9A4tNDHTVo
         7qpz6MfdIYQvIWtT7B10RU8GRL7MDJkPEzZhHsWq602yywSXQ8+UIi9BdG4cldKxPoF8
         +dvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798617238; x=1799222038;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R/wAOA3gf72x6u9TwyjNIcGKL3BeDtr5+YOrXs3DXUY=;
        b=lOGnW/UpFM+d5hElTzFeY1cNfgDqkjptiL5q4Rc2B4eii71jl+Fh5bkAYZ08YDPI9h
         kCC1dgXR1bP9p28codq8unEovCnuBsJWeDQypSpDD7NmNQBfBNGYJO0809OsIccfV2oP
         GzXCowTWw7VTJAxqAghhT4hKmaTPGxMOQ6hfvy6/Y9wAbASicHGiSiLVKR17Q+O9Yc25
         4VEgOBguNm+usBNci+A2Wt1wQ2y5g73uEHWxCO8cRMZP4XxT1CJXgnBnNrNkXhP0bZhw
         uP3CvOfB7Q6ZDTkZ3AGwMytfnJDW1a7MyM6d5QXf8K03qQMMtehqH6MTJTtIqY+ueZ9s
         rUxQ==
X-Forwarded-Encrypted: i=1; AL+hErFupav6f+oQ7T4P90RVl3xQA02N+73ZRIut1W7jJLg7o1a4L6+x0CYP0gBo+wy1+2RxM069qkuWYnCYMpk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEmyrAJ1A3JxUIWRGNMuT9Z6RWdyFenUsMHDeTazfB6LnSFiQB
	G16A5hEj2JfJFnDFVcBb4ntOUG4llKRHXPh4sUUCObLOtNv5jFjw+AYAfGuqqUNrtvqWGydP+dT
	7y7X+dnb5i9SEEzryJwTklpa30sYMtVxcDODDeN5O839sc+ppqu3ayGBE332JJjaXipo=
X-Gm-Gg: AZFdTZcRjmSmUYI9EG+cEPinU+pgvdUoDXwRcAyHKaYtHths99zpAawzOs9VlAX95Z0
	W7AaO8o3LNj1LGbsYZlQo8gd9lO+nimRWNk/Cp+YD7V1YsreYFTsjmvfj7y0H/ID0d/gMN99/WK
	97sw3QsD6lKlyMS/VwYnsVsoRheaNfxIUSQCb8MeSBsCHXKhvD/1dpL87t/LxPgcz1hm9OzpsRS
	ww1CR6XORCBMWLHZwEHVwD8/galgqlIwVakK7m9FRFTYLirO5tatvTApvwzZmR21WafFWqNxUf8
	qNc21OSK92QWC5YqMjAWC2P4ATUX/tBLTW1JMJCEBMrLaqSR1JdkGlgl6qqn4ipJnU3efPhoXp4
	QGtWaaC+oxc5DP6ed3XnX4TtvNVVZ8t+cyKxn9ScMSm/TxOJY2YyWMp+k4HSwfBuiVQqa+IrtTz
	ITSLU5j38Rr+7l2Fqal4Kv3KYOLRzxMokvaaSbrMs=
X-Received: by 2002:a17:903:46c8:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f7722f8c7amr218333185ad.21.1798617238091;
        Tue, 29 Dec 2026 23:53:58 -0800 (PST)
X-Received: by 2002:a17:903:46c8:b0:2dd:b795:9cb6 with SMTP id d9443c01a7336-2f7722f8c7amr218333055ad.21.1798617237588;
        Tue, 29 Dec 2026 23:53:57 -0800 (PST)
Received: from [10.133.33.92] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f756f6f561sm188281315ad.20.2026.12.29.23.53.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 23:53:57 -0800 (PST)
Message-ID: <6ba496d8-d255-4f02-92d3-16f13f6dcd6b@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 15:53:52 +0800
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
Subject: Re: [RFC PATCH] leds: rgb: qcom-lpg: Keep glitch removal on for
 active high-res PWMs
To: Jizhou Tong <fqwqf@fqwqf.xyz>, lee@kernel.org, pavel@kernel.org
Cc: griffin@kroah.com, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, andersson@kernel.org,
        abelvesa@kernel.org, ukleinek@kernel.org, linux-pwm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <010601a2c1566d76-b22f768c-0750-4a5a-a57f-6ac1cca2bd57-000000@ap-northeast-1.amazonses.com>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <010601a2c1566d76-b22f768c-0750-4a5a-a57f-6ac1cca2bd57-000000@ap-northeast-1.amazonses.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfX8Mk7okDwTa6N
 DOBcQ1B5hI9VDzbaU9qSjU8aHNV/UoHtGEIihjXWV5K1Npfot9Tr+LXOIcg9GVZd6p/cxA2009J
 mZ+AVOvFHypUdp4gzTk9epz4V51zPnhoIVu1cPJsRNzhvfanRcgo6FmaaeB5wYMtmGEGOUNMFeb
 i41EzjV7FzneRHyw0ZHbJAlFqWn+z6GcqYYf1vw/rGDhM0mGJndGzf5BI87OoYQfCBTDN3nRGyp
 Cx2vAWQyqG973605jIHpEEQGVjUxuYMy5IBVi5M+82tfOZU3FmF1SO7mAhG1qZi4k4LREJnSMeR
 30zgoB8cgU26+gkjorNYrifyeYDAxpO+zLqDevFktjs19UxnIpTZd9U8ZgPWzTirE9VkQ+GHZNl
 x4T3zzvoPr78gsSagJ5us3BRNSyxJEMIfVjbnuBu73S7GbVhlc5ZkUGrEytgeA1oLS01DrPOyis
 o4d84/gHD2lE0CB3qsA==
X-Proofpoint-ORIG-GUID: ON9ACa4OXzW1iDu5GpVDs1qGDPdBQgil
X-Authority-Analysis: v=2.4 cv=GN2dgeNK c=1 sm=1 tr=0 ts=6b34b897 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=LZVrzZBjqlptdMPy3MAA:9 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyOSBTYWx0ZWRfX2PqRqOgQGRoO
 zMpSX43Z2TNn4oDHNoTG0ZBgW9BzPuz8BGekPX4bYGCx1vnYEWI4Q/NRAlBWl1Lv1bUjVwIgMMV
 sH24olfUSW1SadnTYw3kaaLWmrMJlXE=
X-Proofpoint-GUID: ON9ACa4OXzW1iDu5GpVDs1qGDPdBQgil
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_01,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 clxscore=1015 spamscore=0 phishscore=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300029



On 12/29/2026 6:26 PM, Jizhou Tong wrote:
> @@ -796,7 +796,10 @@ static void lpg_apply(struct lpg_channel *chan)
>  		lpg_sdam_apply_lut_control(chan);
>  	else
>  		lpg_apply_lut_control(chan);
> -	lpg_enable_glitch(chan);
> +
> +	/* Keep glitch removal active between high-resolution PWM updates. */
> +	if (!chan->enabled || chan->in_use || chan->subtype != LPG_SUBTYPE_HI_RES_PWM)
> +		lpg_enable_glitch(chan);
>  }
>  
I guess the expectation is, always enable the glitch removal feature
when updating the settings for a PWM channel which was enabled, to
ensure that the output only changes to reflect the new settings at the
boundaries of the PWM period, regardless of what type of the PWM module
is. You don't have to check "in_use" flag either I think, it should also
apply for the channels which are used by the RGB LEDs.

Fenglin

