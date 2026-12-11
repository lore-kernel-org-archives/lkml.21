Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989932;
	b=xkdwBH7gULEpMCY/ww7woQ7a3y9j/+b1jUZKH1iMXvdtgCcyWJ0rbdNaVeTULYc2WJm5
	 eMcDRkbI/heKzJHThTsk3jezN4NRcCiJz9kOFKW9Bt8h0i2yJQCw1bjTgHmdzSo4YVM9T
	 P13U0PhD0DLv/u4N6FPKulOMRPqNAgIkVfKRpSFqcoKGg65/5xC9NigqZ/C02WdgOFpFN
	 y2fnsN6dfZzYu4myPBoE4K141L/3VR4ygBjRyxYZZBDFOnZ3SGh6BfL630hg6P+PnmpI0
	 fSDCP1ADBvHtuHpJ5edwuEvQytcg0svRwAMWGHHB6DCqIyFI/6Q8wGu890kFen9ktnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989932;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=;
	b=Dd43Y27VDx2gnd7HNmWw1RFRee5/qN/KZKy18Ch1Fr3f6PhLPumAKAx4/UpBLVEzXYzP
	 zVwL4/eItIchjGyy6GhqoX2rF1kkdXIf9fD062pv6NnjSzqIn05qGp+rLEkAHcCI3eRKb
	 WSuoymCZR3kZW9yV4TPzIT3YcBc+wzGGD4lqfNc0Nc6hL+qesl4Ih75GKyJIHPqnUqWF7
	 wLNAhX6qhgCHRPhbaw+GpJrfg/M7MmLTiAuDiQj+UlAptYtIY8om8ceIdsyck+WtOlXH8
	 DkarqXQyEKqsLcLph808mG2p0ryDV7K4OL1Lang8le5TxR1pK2+0uuSi9+VK8fXk1+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lb9vOPRT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YUsEadOk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2E90606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:52:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A2E90606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lb9vOPRT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YUsEadOk
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pG8G3882448
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:52:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=; b=lb9vOPRTCFjNJG6w
	yBj4xEYHpiPyOHfVf352dPjF+Y+KqlP8F4DjBZzjMLxsZBF6FnyPQt/OwY+YD4Sv
	QuLXM9ezJKBvJ8/+ab3GlY4NLAjytCWOjGXrnpAIh4lmT60Ue+bV7+XpnnacwZMr
	pD8XnpFDuyElRYOfiSz+z1SzZgU0meBbPvZ+qXhtmbtKYSrfECO6OUC8gYNRkfFV
	SF1mW3bkfSNKoR9hqm2+MAor6XJ7gZIZ/plpqAmdcgdfjNijN27pPDzUbzFmNiwH
	QxD9qfjXB/Ucy/bjFxFybFNxgMHELn/Hc4QDXSdKI+T/05k10e1OpvQeh1TLUqU/
	24E+Aw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv15v7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:52:10 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d3ad11f50so1811321cf.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:52:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796989930; x=1797594730; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=;
        b=YUsEadOk55C5s4p2m7f082r/v1ISRRAK/5tu03McsksxDRNXfDllhaMjM6y6dNYN+x
         uQrGT4vfkJoVAAgChOJMpPp8wn+8NRSadS7zFmJ8Eg+2kwo41p+HxdE9epU2Wc4nI9Vr
         tIVsN+mBN1eNOvWWTLzqibWcqV1avgJBKC96KCgUkgyG6q4F3BsaaYRItFSnlYnjcGdy
         GHVjgzQWxudsD20+b+WPTSj6ZVBTQme2BstkGx7LUrvRWJD4YmEjYu4GcQwRWBAsTw9O
         H9RpyIivnR1QYwDKBFhKg/599g/foQeU8gd/Vw/9PWuKZv3lDGGgDY0QptyVGFX4WxcK
         vccg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989930; x=1797594730;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=85e0WOyI7iCyhfeHGpsNyWl7v908EnoSIQiP971CJhE=;
        b=AyGFM3wOkXbmOv3xMRv+MTMzi3mS/iNLQ08zLHtAsGrHabNtSpRZD8a3+HzCS35xkw
         9EHAz7MkEr7PrI0VZ8YVZmJDFJNXdo5SLvG0BLj7f0NwdFa+oAGwAHwCNLtbbMh9XIZs
         Px2V3CZqXQ2r+Mh0sJ2Ghqc5k1dSzKnb1/D/5qnE47VKirEXPQfKc2he1xZI0NsZrgAf
         4650gOhWLM0PCnXZ91yV7SSamkjDgwLQqOiHZ7pOGmkl2TBZxD4qGEvuonJhlbj2VJ8/
         +3HLBueMq5G6dHqdnGjugS23YsdJ1c8SeRkf2ohcBIYIAhogezGYCvkIxvXgsy1AYbZs
         dFYQ==
X-Forwarded-Encrypted: i=1; AL+hErHDcrVgjOM/vR77bdhY5fLzusqo5n7ySksl2jnXIMzJwrHuUdIq+rq8omt6NPZ2V+f2mcR/sL+lrIMB4n0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/6GfvsSbaqu+xjEX/g/z7WjUhdhnVRp72i9r9FTdsViea+iD0Q
	TvOX3cZkeKAwpDyinz5lxXrRm+1ibDShrMOcccmAKr71lfS05GQeazaYJEThwGtkZBYLD6luEsP
	rY48WXf60A7w7/g/XOwjy1EZJn7sYlAW70w3DKIak9l4p2bkRJoDNYvLBgsUmnlxDwj4=
X-Gm-Gg: AZFdTZcCuJvWqiEI3lb4qj97K8nwcmspQchhzI4mR1fv6tM02gskyATNDJXU+CRTDac
	Fm9m5IPE4KYPuO4oz8R9yMJWSjCVgeKyPS75JLCTkPRzD76hqKxYlpFKbA6kLlAxrdNE+126KKW
	hYvVGpv5hMu/rW8JRwUdkYWj3EYz+PGZ0Hl4Mll44IDHrj+Q+45+83Nv2ni8bfRIxLDUbdzGDYp
	gUWG8nWLURyUdnt6sFnOii2Xob//rugwm3E1657chnpOAPDbcMhYtbDRWfo2ZgCZvDfH+HA4p/5
	UpNa3vU78ki6sn6PTOKLoMD8EXyayr5t7CWCv5xiu/uoisepn8y9+PfhYkJLh/5r4OvqUCdY9ZB
	Yhs5UmyuA4ot+uvBy4pMVXkfYjXl2sMjxe6kgJtwpC8uc67IDfdPpMGr5OvVfsWKdyM4lemE=
X-Received: by 2002:a05:622a:94c:20b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e99144fe9mr38329301cf.5.1796989929859;
        Fri, 11 Dec 2026 03:52:09 -0800 (PST)
X-Received: by 2002:a05:622a:94c:20b0:536:61d4:cc80 with SMTP id d75a77b69052e-55e99144fe9mr38328971cf.5.1796989929341;
        Fri, 11 Dec 2026 03:52:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d098560bsm72353566b.43.2026.12.11.03.52.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:52:08 -0800 (PST)
Message-ID: <2dd48696-ad11-43a1-a873-5d06707c97ad@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:52:05 +0100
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
Subject: Re: [PATCH v4 2/4] leds: rgb: leds-qcom-lpg: Fix LED color balancing
 in HW pattern mode
To: Fenglin Wu <fenglin.wu@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        Lee Jones <lee@kernel.org>, Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Anjelique Melendez <quic_amelende@quicinc.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>
Cc: David Collins <david.collins@oss.qualcomm.com>,
        Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Pavel Machek <pavel@ucw.cz>, linux-leds@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pwm@vger.kernel.org,
        linux-doc@vger.kernel.org
References: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-0-0c26c69df009@oss.qualcomm.com>
 <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-2-0c26c69df009@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261210-led-qcom-leds-multiple-fixes-and-pwm-fm-support-v4-2-0c26c69df009@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: 2UsdYDUsVDlYZPJyjWXs_xNW1rGRMENs
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1be3eb cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=TquoZpFQlUlflV0ayeAA:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX2ipvsEdpVpRk
 Ia2m1fUf+jovPbqjV1rV8IdLwL8Sdn6g3By3DoF+i8+VKopnH+stYOZYUlU4Pe1AZMYLqqTslo5
 8Quw1Nev4/LSWftrnufyNHnVF3juIBmNuQn1jwosdcP9Jxit1L0GzaFZqNbmDWNT1Rl8YR2IMvQ
 3dAtFDwFv4qqjsFtB3RvU8LFZPqLTzR28C+fV9qQ60aNG9SaHJoElrD8fGRViWKibv+z2Xv1QFW
 o1kETzMXv2Beo6fo6f9C132JOKxdNxAHTGi9XdGX6QgcYBqiuYpzuElwCICh9cybdFlBC7VURpR
 WHsWflUSBwxMsZjz1vUQ5PeTyO3ysV1ClNjqYOzqNFHZUjHmmy35LZyVNNaGf0sdL05trwquvBA
 ermlQ76uzHuBqt0JC8PySH3WpCRI9Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NyBTYWx0ZWRfX5kWbpOI4/pt2
 Wb/weOlWHzJjSStU6Dbsnmjm6qRzPGbiP9pEvxYhSRZn2CNisKTeGIgVS08qUucLfPhr8bkJ189
 G/9rnv+bqeDrlWVAPDAFS4d+8PmpNJ4=
X-Proofpoint-ORIG-GUID: 2UsdYDUsVDlYZPJyjWXs_xNW1rGRMENs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 phishscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 malwarescore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612110047

On 12/11/26 7:34 AM, Fenglin Wu wrote:
> The multicolor hardware-pattern path has two related issues.
> 
> First, lpg_pattern_set() programs one unscaled LUT and assigns it to
> every LPG channel. RGB and multicolor LEDs therefore replay identical
> brightness values regardless of multi_intensity, making the output
> white-balanced rather than preserving the requested color.
> 
> Fix this by normalizing the requested pattern once, scaling its
> brightness values for each enabled sub-LED, and allocating and
> programming a separate LUT range for every active LPG channel. Stop the
> channels before replacing or releasing their LUTs, and roll back all
> per-channel allocations if an update fails.

Sashiko points out some lifetime issues

Konrad
