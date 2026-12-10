Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884889;
	b=VB3OfY0f4IbUC9aogyTR0Wd/qaudNbhMVe8sUSpen4GwWMo2aOv2+ptj8giaSi/D7UAv
	 tv+5vMyzmN3xRrf6yqzcpwt82fVrF2JGsml3SpiDC+ipXjAlZqZhnaxs4PZmm6Lv5lqf7
	 0kon6y5LJTS7NcjT9tDG5oA7YEdgjVkJqiiFzwW5RsC+yODw+lAmXeG2nsqcbVYHtOBtq
	 ik1lnhoCN/LPS52D8JXliWcmAfjIOqXU3T0dj3EFN0hJKj3hSzAHJnbjv6PY7HByK469O
	 0Awl/V1GSRKEnGT1IM27QIeEoeqteu1YpHUsB2Xwyu4aBTE7ZEZ0/pAky5jfyewo6yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884889;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=;
	b=XikjOyZ4bT90DPkKBO+3axZQhrR1dFsE535wg6judkSZm38gePyp5r19CuzRMY+AvhrV
	 84kg62r2pAxx5lFS4yR3r3IRLtTCIK7scF3qf2nLFCOPDTx9yRgZFuSy2c0gddyBkxAwm
	 leGqXVtA4qL0qMoTcXv7djuB8ny0RMyKxOYxISud3a8h7q0EFqMKaP7nEdTiH/SeXJeWO
	 nlLDW4jods3l5qIcN3jcsyqRJqIXZj/8QRjYttEsXlVVdXXABcSuuU2cuMXjD4t72Ta3m
	 WuKOi9sRWgsLdiC8U9KbuigLv/x+xsI5vYkBe6kaQ5QM2LaZtjSBgZ8t4o5UCjsWjMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T2EaxpSb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBvWjiKJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C54D4606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C54D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T2EaxpSb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jBvWjiKJ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9Nsb7d1062886
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:41:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=; b=T2EaxpSb2iDWrAdr
	922cXE7iqdP3hMwf3tQqHaHCeo3EW3MYebrUnnZW20pCXtp/sonKjuK6SS4wWi3E
	UqOi9WLTFj2XztA/ZBt2fr8s7473EfZF9Xnvl2+jv5Ytzv1a+lze9ZPxVkPvmnMp
	lC7xVg2VmiUuhZTMZGK4yNKyDDtjP6xFnETJHy3BFdHglszo27SkidWtnSUzxamX
	VRRGijXymn1TtnKJRUb/SriVvoRs6IVbLG5Ebf58vrnBujqjNst4Iy2JNPASmmKO
	iNVpDhqBOrYt6fk1ZpbJ4L5Edx+r4qvFJ7gUuYYqk39SsuvFZ/dWYbfLW3K2j1uo
	84l7hQ==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqvh44-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:41:27 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b890462b83so1261792a91.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 22:41:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796884887; x=1797489687; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=;
        b=jBvWjiKJ5rSh1i4vUleKk0zt22Tcnb4Z4ruhUaTOW9YuEhe2yvJ+UaNL1EEhfuNGZz
         bjFTzC6LmpJoVX71YXcyadE8oGacd5bS/2NScjtwvjSJcLa4MzcIPrbwR6J893qxHvkH
         Bap5YZcMnfNFi8Tsyu9+1CO2PRPibDaVYbRuhPJRYGI9OifeWli/Z/gPt/Txp7PTsal6
         6Kve5U6PmYdcEpZHd0h962DF6iG+ws7005j5vDqSAfahoaUPDm3OysCnphbWdLHulgNi
         Ztz+1jXrb3LuQ4irwH1t88hidKWpJOELHyYu5KO/myUscffBhxH7w1H81glbsk7oqFKr
         lwKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796884887; x=1797489687;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WmWaoQx1ZgVCkuM5cUE6C4jDv67Fd4eSFtiZWODy2S0=;
        b=P0JoGpv/py+gGR02Udm3RVvGbwNbt7y85uBAfFxKqivDI89vyoxITACu4DqzHDwS1Y
         o4vKJli5SLHnzC+4uYyjSu7/jEdUjHJshMDJBBcuqsLNM2lt/AAMJwZv3EpcHzK2/FMv
         zd7giqq2C3XUAWY4fJBkjyC6YyEiPv3nbnj0tD5fTvsUewwYAsDRwgTfNfJQ1L6TJcrK
         1/D1LI6Fnd4B/P+gY6NpssO6Z9J+slqthHDAp4BDxaEJgnHEMWtzt1bzyU2MVFDCDSRa
         CaN3pYeqQrX3sRcVktpfqxWYFj7SGSjO93YJdyOR14bnXPunMO/R3BxAOXCrl+0bk7Ul
         2FVw==
X-Forwarded-Encrypted: i=1; AL+hErG4cxY38R4w5FFuyHIphPkGDO4c9iC2WZX5zxq+LRgH3hYa+jzeWRDWFbH/DPgy0txPpWiq+IzWTDkswMA=@vger.kernel.org
X-Gm-Message-State: AB4q+uH7rLFZvJEi9dSLg7EaymX7SJ44ytzIUjk9mFX3cLK9HujH38a3
	b1XLkUw8ll5vPLohRrUKzy7bnoAluJnWiBgUKP5KBtCtMDerLn8RlgsEsMzv9VQPpwENUnAOUPq
	3RmcSAbhrH/OGLNalZGMBvJOhcwLngAwF6pLmTds8fJyXankEnQygBXv11jehc5QTSnQ=
X-Gm-Gg: AZFdTZeJEG+D5VSCOLbjTpZI70OB5HdG8wHH6hDkvKLp+vpdW5ctzcSqdA90LsIo0Iz
	JTBXenRF8naU7yxA1dhOVuJMYmBEyhgvHVwjeG/rXkbMAoB3fiM+gwV5NT46QEbg7DyewciTm3g
	QOLVIUDoqfZARPxy+6PnVTK9PyrEDFUNdvMhn1MWviUVPG8qnXKIlSq8wO8aLlhXR+2rb8EtbFh
	ThHwYQ8OdjbdMKB3LuYL9VmIzhv1EGVrq03sPYMVIi2DxsxvxzZqObziUQk1dk8Rt1ucMPxImfN
	RT4EVgMLsvbRevkQJFAHzOnwke44fNZ4G3JVhvJXbbjLruH4JGeupFcEvK59CuPhFuCHig+A3eC
	WkpnnmjNTaY8HyFKTWoA8nKyHoh7YvTnkNM3+WASKJ9Qewg/cAvT0+HjS1P1xiM1ZO8a4oUunXV
	rB
X-Received: by 2002:a17:90b:4c0a:b0:3b3:c04e:4b74 with SMTP id 98e67ed59e1d1-3b86f35a6bcmr5716003a91.15.1796884886728;
        Wed, 09 Dec 2026 22:41:26 -0800 (PST)
X-Received: by 2002:a17:90b:4c0a:b0:3b3:c04e:4b74 with SMTP id 98e67ed59e1d1-3b86f35a6bcmr5715975a91.15.1796884886233;
        Wed, 09 Dec 2026 22:41:26 -0800 (PST)
Received: from [10.239.154.157] ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4fb7aed95sm3214811b3a.25.2026.12.09.22.41.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 22:41:25 -0800 (PST)
Message-ID: <262e632f-dfe8-4504-b6da-3183d3a9c9b7@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:41:18 +0800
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
Subject: Re: [PATCH v3 2/4] leds: rgb: leds-qcom-lpg: Fix LED color balancing
 in HW pattern mode
To: Lee Jones <lee@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261122-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v3-0-f911edd40a31@oss.qualcomm.com>
 <20261122-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v3-2-f911edd40a31@oss.qualcomm.com>
 <179568561811.32537.12779758747288611716@kernel.org>
Content-Language: en-US
From: Fenglin Wu <fenglin.wu@oss.qualcomm.com>
In-Reply-To: <179568561811.32537.12779758747288611716@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b1a4997 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=oKQXMmSqJLTsqkdCn-IA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyNiBTYWx0ZWRfX5xHQTkLi3300
 DltJCR18Wut2W7uE9U23HfKngpNIWni1f6Zxqn6qjpny2lsSBiuqUMxSmvCV7lzudUxdFhXxW/u
 tUJStUhSU9LFMfXTh3BwwiZJq9NGDzw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyNiBTYWx0ZWRfX4S2pj774FY1f
 0af+lBsKqxRM1yCzW98wFRtho75hHAX1FjJ5HhEibu2fAjGmGNrfmmTEmKV4Kk/9+CdYB7sXUhk
 AJ0e3Tbmd/xXHiGDk1qEjcudfbrddCqYxuMv9BfNTAhQapBSMmSHfnfi4xTldozNnDKXvwsZDG5
 Rw7DTxQ1gaTx/l1NUgD3Mhv/ye3wpK2jpux4iawEiE8TWRNYh7SYA7kIy+TU9GfTUyqh2Ed6ln9
 82JIicDvatWxqQvwtCh7yXgDQbwYnvBxsKOaF/9HP0iVtHJcRZfz6y0SaJg5vQ2MdYBM76jeRSR
 uRThw0CjJ/r4cO5OQyhWNxSK0CB4yPDoLAywoHifR1tuyfBlOlYSz4yVl84ajqSyQ8gpplprlyr
 P5hy5XOJrgwvPQp+AfisEKm6LO/mcJt+sCrsNJhaZV07Kp6Iik/ofynAcw9FqZRSOftN8oXoZZu
 Kq3b1SVDbWwWI3D21mw==
X-Proofpoint-ORIG-GUID: 0ugOAm6nsn5A34a9ghUXOj7yc0oRkWll
X-Proofpoint-GUID: 0ugOAm6nsn5A34a9ghUXOj7yc0oRkWll
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100026



On 12/1/2026 10:24 PM, Lee Jones wrote:
>> +	for (i = 0; i < led->num_channels; i++) {
>> +		chan = led->channels[i];
>> +		ret = lpg_sdam_configure_triggers(chan, 0);
>> +		if (ret < 0)
> 
> As above, etc.
> 
> Below too:

I will change the rest except this one, lpg_sdam_configure_triggers(...)
function returns the result from nvmem_device_write() which returns the
number of bytes being written on success.

