Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796640491;
	b=kCvTxnACeFiPznGNAS7H+myMsqNpgD1n8rm1dcZsSXrAxoSaMXPI6QYMGl4U8UZzEOLv
	 QQ2rsldkwP+9BghjtKFC5mRUXYtZSnvZLdRw/u8El2ER5w/6mBgS1W5d1bLDyeq8xdoqt
	 4AociXf0DMwGeMC8w1NlnIvOLdF9MvAByXJsDxFkpHOH4HhODzC+Q4XBWS4nyNmj1occS
	 h2Ecp0U/1ym0H8lA3QHuWP+UOrnVrYZU4gJcmghzOHceHfeN1Nk/II/60hFXBpTxNAhZa
	 E3K/ncb4m03WcIa+TVmsakjYyLcbZfsA/CaVcMbGhwU5dZKcwoaceachjoPr++HMF3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796640491;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=72L4b+bnP/795LwZ1T4k9Ukm2MAh2c27708JIWOw7rA=;
	b=N/MoaDQYnpDK/Armm6eBZCIPZgHC35BhyrHQoGts1bc7RmWCO2TY26OdhJ3VqxN52pvR
	 hLBv++78UQEwX7NpMqogAOO5oLjwr1RKGk3rq2Rx95Vo6oJHswOur5Utd+IBCCn7oeZZx
	 XbN47oAoqFhydMTFMVlijnLK0UaJkD850UuaV6l3daYHQBBbiH3GAQ8+zoNtum85NxDQM
	 Md8+a2ZSRc6r5if+cYBcvt3mP6aXkuB/ga1gUYXKmPkmLnXve/GKMXVhRoBIxR6tlTUCK
	 b8p5KhvUbPR0SMhf5xVihRNszXTEYXvqKNbOeQqVZUCbveib90Ycpy5toXux8cXUB8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="hUG96t/p";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CraPqXqT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F874606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 10:48:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F874606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hUG96t/p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CraPqXqT
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQCkR2828932
	for <linux-kernel@vger.kernel.org>; Mon, 7 Dec 2026 10:48:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	72L4b+bnP/795LwZ1T4k9Ukm2MAh2c27708JIWOw7rA=; b=hUG96t/pLBKqBWIN
	Yv8l2PMhDNMmhtw5JnHMtViaKyLH9A4IDtozgH8VglOTH4INjEJSRj4NYXk/lc6U
	2G3uHKW0dFROkUlx8ByOGGOx/pr4n/nvdEtVYjHN2npM5AQR+nTDIiDfix9so2mA
	BOAtvU3OYtHkI98Hlii5cts6zUL8jDesnjCld5W99f+yn/Q+L1/LyH4hPl9cYJ3+
	TcCT+XMPSKnmqhe7mOdkL0D5fMvgKzTuqjIRPI8Lwlw8Y7SDIQscUoSSpQhHTTeP
	ExeWTOLWbkt6p84vZ6h1fGrnG+jjy0u+UI7aJOLcMo8qa9vwMlGKViEfNSG1Vr/B
	k70xzQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjs727h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:48:08 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-550b1b21674so5170751cf.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 02:48:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796640487; x=1797245287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=72L4b+bnP/795LwZ1T4k9Ukm2MAh2c27708JIWOw7rA=;
        b=CraPqXqTFAOsk/7VHJbBKAilDfx/E8UXrs4zn9jThvu5j8wvjUS3GrYj6fMWeXD4qY
         xYf3ErY52dR4Yu31XXujJNrc78UmHbCABuceELp3RkN4Lrsj62v31EPJLDtJ2vVI+aLw
         2OVt9ktWiShbGarI7qqMELW9l1hCmjZz5oQ1QBFFnZaSYDma+LjrN56zmOwEV3AJKMy5
         sRodofE4obC7h9V+VnUyKn7V8iLaK17Z8xHOc6xNIABY3APNPGa63prb2FPq2WMQa6nE
         FIYRmsiTSuGfteGfiBTB6eXrkrGx4s2qMxwqAjAe2piCPy2bsFdd/eJesUY88OkxVZzN
         G6CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796640487; x=1797245287;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=72L4b+bnP/795LwZ1T4k9Ukm2MAh2c27708JIWOw7rA=;
        b=QT3BMwtrUMjpNe0moL9qrsKMwYvQOBYrjo0wikxZ2UnTS99FwwuBm/isnshDmNp6jf
         wh7nXMhEL0sAkBWyLm8e2NH/ookYOyRA50pou8bQCfUhwMrfO4caEFSjdTbjgQxJgcwF
         EqlDOltbBpz45UM+QfRYBVLWW9XmKqBNFEHt4+AbWM4Qwc97mPh4mtsSLAkye3MviHiq
         Ok1t0N3iTG0L/9f1XvUskcdpufigAAIYiDsj5bBuBBiJ+M2Y+p3+R3UQL7oHLk3K2pLA
         Du7dSIX3Fp6Mh0/TIb0XgFlFj8mfi5onzn1XfrQfsy9q8LVb8sBI27hHYPsXh4XTOliC
         dU2Q==
X-Forwarded-Encrypted: i=1; AL+hErHmWsPoi7HrK6F5n1zQu0ZB3ZQSzWwhud+RLJlFY9/Oob7UZoRx73ynZmhismOFnnXfC5qEG5HGs1MOMvM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+80ASF9VDbqy4kVviUb3iUi/BbDFUDcRaRc+zu5GfgOw7ZAIae
	yRw8Mo9y/K9SWLCz2mS+6Z24bXlZHTgWWTxGVRI75SZNEPNUdHALdD+D6f6/IveK2QGmGFqPMnV
	F1RM/29v5DOwQSa3HH23gjFV30u19Ks0tokET0Y4laHk00zkI6tsW9ndKNT9mtBhjytw=
X-Gm-Gg: AZFdTZctaa463Fpuyd5bu8X6UyHsxbstW/1WypA5A1xb0zo2AFxKd7kvSXHX/iGS+Fs
	QX5ED5b9Oybud0Ay51GybYyGwyoAeQmD4ITFzRGo4JxaanFejAg8DEAvXuulj8HOfzTuCeumHVP
	U+1dk1xI9OfIThvmeAbbQqZWz7DYqyQTX4+SZ9tbgFjIDEl41oV8vpEsk9W6zXAQ19QaHT1SYUN
	z8FFya4ujbKtueyBDHX7hLTa7vFSGywAYh26bVPcfsXiFUENdy+ioOY+GwLbn8tlvAcuJclQ8pc
	dcPMz1lMLboxRIh7ygDXZxcmtFEL++XNCNiX5yzDssggDqgPSduxkuAHgI0HzJqLatjqBYZq7op
	07RgiBKUKBept/x8xAHwYPDJ8+Uyf0s/o1MnLDKJqV2pNwQZkCVhZ9iluVjhBiP0ky4YaRA==
X-Received: by 2002:a05:622a:4483:b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e45fe39b2mr102346031cf.1.1796640487062;
        Mon, 07 Dec 2026 02:48:07 -0800 (PST)
X-Received: by 2002:a05:622a:4483:b0:54c:f895:e4b4 with SMTP id d75a77b69052e-55e45fe39b2mr102345731cf.1.1796640486484;
        Mon, 07 Dec 2026 02:48:06 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2b92b1sm413079866b.6.2026.12.07.02.48.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 02:48:05 -0800 (PST)
Message-ID: <601f6fca-7839-4a84-a885-9bcced75d02c@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 11:48:04 +0100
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
Subject: Re: [PATCH] platform/surface: aggregator_registry: Fix Surface Laptop
 8th Edition compatible
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: Maximilian Luz <luzmaximilian@gmail.com>,
        Hans de Goede
 <hansg@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        platform-driver-x86@vger.kernel.org,
        LKML <linux-kernel@vger.kernel.org>
References: <20261027-surface-laptop-8-sam-compatible-v1-1-022cc782b0f4@oss.qualcomm.com>
 <dcdc15d1-4e67-4e39-ba9c-9b20a547e795@oss.qualcomm.com>
 <54ac68b9-d435-4fcb-d059-430a9a36c289@linux.intel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <54ac68b9-d435-4fcb-d059-430a9a36c289@linux.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX6jyWYqhvcV1z
 cJJCJFPieo0FxSkgKGhHIKqGBAH9h4+RxIykXvefjjyn5tNFPpeOrK6wzBNEwLvMZNLVLfk4x5q
 Ux8W30R6fleVhlF1aGv6EeU7lD7rp5sw2q9+i2PUpvcTpY4ztlWwghuLo8/69icrljFLh6OhzMb
 BWmTHREmT7mgLypuApE4jG/QwZzEyKXeaJBuzKhuKJUawmciVQp5ITc3Rd54BCw16q1boiPs+Op
 K548+F/ax8eUpBZLplaSQ2ViDVAA8y6rGFvdSHgD3QblPO9Jkn9aqrIS7xFWuXYwA2GME3EpcDL
 D2Ns97WcGM0EbspVqOrRCQiWH/h/04VH9hc2ri/cG+3H/1wIC6s9s8dIjqxaiWWvxlCmJae6h1n
 gbqVkPRIbWSx2HNx9U9cgIC0lRHCAp2K007p14hAQTtIz5kS/gpbp61UfnU2l2nHbbzZFXoScPP
 U5Dl9HXltRkqTR/C6gA==
X-Authority-Analysis: v=2.4 cv=OqzaWC/t c=1 sm=1 tr=0 ts=6b168ee8 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=QV4Mz7Ye-qSaO53PffYA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMiBTYWx0ZWRfX1laMwb4OQzph
 +M3fI2Idw6G5UIBygkvLZGPX9Q2J1saoPPc0bFqjcJHh+LzQsvdcHGehFHiAVEuRjPLG5DTbfjS
 c9osi3QdMlIi1OojoJZa2kKFmRieEXw=
X-Proofpoint-ORIG-GUID: oddT83rgNYNg9nYdSqslIJETF7jTKlTu
X-Proofpoint-GUID: oddT83rgNYNg9nYdSqslIJETF7jTKlTu
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 suspectscore=0 lowpriorityscore=0
 spamscore=0 clxscore=1015 bulkscore=0 phishscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070032

On 12/4/26 6:48 PM, Ilpo Järvinen wrote:
> On Mon, 30 Nov 2026, Gopikrishna Garmidi wrote:
> 
>>
>> Hi Maximilian, Hans, Ilpo,
>>
>> A gentle ping on this patch. It only fixes the compatible string, so the SAM
>> client devices (keyboard, fan, platform profile) are registered on the Surface
>> Laptop 8th Edition (13.8"). The board does not work without it, as the DT
>> compatible was renamed to microsoft,surface-laptop-8-13p8 during review.
>>
>> Please let me know if anything is needed from my side.
> 
> I've not forgotten this, just haven't acted yet as nobody has acked this.
> 
> So this is now the right form?
> 
> I'm sorry about the mess with the initial version. I think I only 
> quickly looked that the 4 patches that looked so trivial I didn't expect 
> any problem with them and missed the replies (and Konrad's warning mail 
> too went unnoticed). It might be useful to mark a patch RFC if you know 
> when sending it might not be fine as is (but admittedly, I should have 
> paid more attention to thread so this is not meant to assign blame on 
> you).

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
