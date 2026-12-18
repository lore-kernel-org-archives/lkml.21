Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797563036;
	b=sUucQdvW2knfNl4S5bb9i1piuyL9CR8aV4SVtoC0+UOd6v3eoIZuglpsT0CDLMN1DdEg
	 EnjfYwbkVZ7UoPCzTHhQUhRL58d67PsiuupaxQhcecB1W8vkTLlHv7oWOATHXu8zCclz0
	 7QsLC40Mi+iEluUKTKusXCPRhvJjiqKkYoVV8Q3p25053Bz4XVnJg+5G2gJ0BeNfPsA46
	 iGIsBtjacMkboZaMGM7ZmzyBBU3CjsqQ2CieZBda/BEgvF07E4KHz7vUWmeW2Gd4AyVjV
	 eO0hTXmu5oFkjCEP48/VnZuIcFseGCmDG+yIJ3EGJDkR2gE2V8AKGQDu+2Jk1GB7fvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797563036;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nY83SnPD2qv2q1XO5McOE9406lYOsh2yIzBOk4lDjyM=;
	b=MZsgZWS2LFJ7aIwszRL2Uaj8yEt679ICR1bslAmh7auQUfpdpfjKLlkXjatrNsfo35q0
	 bqshqaOW7YWUuYrX6jjDX3YFv1DUycdznpMK6s5vIQbk/8/tfKLS5LxZ3gqwtICA1s5Gy
	 e57X1A7Hyjr6nPGq0r0GPEg31sG02YfJbLm2nYqqqg3BR63GrIfsuEkBp6pkLonvq6LeU
	 AVSC8djHAwVFxce60vdqOWYBotlAcozA45q1tyktgyEOoMGn1yR917domFAD4oSZC5s0V
	 AzEL/kOq3hZGQZ7aK60mQ9BKLfBbewf9/F/l4Jwd/MP6CDXiajKkSiqjJ5QaZFPVQiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpJlNciA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JWjU0xgN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F3E6606A682
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F3E6606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EpJlNciA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JWjU0xgN
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHNu0854084107
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:03:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=nY83SnPD2qv2q1XO5McOE940
	6lYOsh2yIzBOk4lDjyM=; b=EpJlNciAfs7/5SzdJO0GCJnwxM2+vVWzQF7NH6bE
	qMpBn3W840Y3lPp7/vLsyF1fhwWN0d5waq+crw46ui8RFM5+mc3X2/Eum7NRJV8w
	QI4cqavJ10T1XpWfmMtm+iYxe3YXPzv/c+2mJFvtr/c1fSwhcJ8BMNLl1y98ip1W
	Yzmg9+tnyULnCDhaAZO0mWpV7+homD3o7oGuvy+0ClTFo3ptCSevQLmdnR6K7dZW
	UScof6tgy86jlxjSquSpp5avN4NESbysQmGj9MoxZrIO/S7zjY0BQUXi+lTXfAfa
	K2ccMsUG0XBuq3rWnjnMSaSH1S+IR2ZPy3fGlYslp+6t7A==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5hsgf2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 03:03:55 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f5844e383so288275585a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:03:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797563034; x=1798167834; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nY83SnPD2qv2q1XO5McOE9406lYOsh2yIzBOk4lDjyM=;
        b=JWjU0xgN9KaosesW7z8TNcWkVgyDHpoM1qwNLxnglvJfmWl4lhle5ckPjzHzCi9g2x
         5oOQYK6Z53XKZYp6QHMVTYaprS2Viw23F3fanqF3C8LzoExpSzqXa7cqWheESauZYuKw
         EbsGQTwf1yxu6y5dqPtBWT4S5jAsy0jOJD4uiW/t+Cu4C3N+2CiWrcXR/P+d5tukHQQL
         5d0PgovKPPBZUIXgTq3c6ddGulG3ojE/7y7gwkOYzPeKw8JgfzztiWaiv1c1Px8CPfcE
         C3slK2B/lCOeXDLMn2wfqz/JOgoJCczR0PMB/8g13aXD3D6jSuwOzzulv2rlYoKYaDkf
         HVVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797563034; x=1798167834;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nY83SnPD2qv2q1XO5McOE9406lYOsh2yIzBOk4lDjyM=;
        b=IUf7fahVhSGtfCxXrQjNBxSjyFQUAwlYXuhIc7u1RYsOQT5IceDiw0OQy+TEPf+sg/
         eXS7L+IFB9CYw9qXpqn88u0rwd1d6WNCM0Thtvd/trK5GDhP7WC4eG3uZNOO1L932+uc
         HAfXMdtuQBggoMYVjH4lD2uzIvEjCZm2zyHerugkJ1fdRuA9AXmxFq71CVvjQf4fdTFQ
         xAlQw6na/D/iT1ln8vYVXpbOVdSeK6HRuverpm3+J9olpqgl6mySh5kO6uK6vTBvik7v
         7lAKMHY7uk9DuRePH+twa2cqFmRTJESLpQaKy6HG6yQ/q+2Pdw4b+FH8F9sZOe7Ew44i
         DAFw==
X-Forwarded-Encrypted: i=1; AL+hErFzEcgciNO5A/L8WAU8+JMJbT9glhoDrd0UgDx6qBlgPsnp8jlWIcIRcIgSXCr8LwCFYRXgDv9X4DXefT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEA5H5sVDm8XsvlyIcMlPlyY5QP746Qwt252VlELga3P80QRbu6
	q+rGXWQ+oKU7f5o3bH5p7gR0MWdBzHI9WQOzyAdClhBOIp+yjQwXi2G3dIzwEcxIAdQuIAo2v0O
	AGk2Q9s5YjM3YfSNPPMyZD4jtycYWWvJsIcwUQoLSA9mCNVtQz/4TUkoW0wPvMAfSLdA=
X-Gm-Gg: AZFdTZf9NSPOA7rxA6/dqPDHn2QcmIH8yPiWI2QfE43hl+YVxlSwe3CFumfovyr1Gad
	aQZjTXAfg/65bHJQpWkYp+Ub1zLDHXdzVeoxOSc/F6ZrAf0PowEdIfBrOpd9+HZCQJoufmYmK6N
	fx9VHAmQ5mj7F2U25fAH3UqYAwoPR7lZ3Ng+7ze5hvKEJV3ERbWvTGYmmN6r4/2+fOULiJT//HD
	H4XboDpoW51ifvClGO2WoeqSy2aYMHSJYpyE4bsVO/S3YpVTaLzws+Uou6x6jvo8l8IrqdTdXkk
	Y14zSWZdeZ32tn8EurbYKZCdz5/X9eCVO0xbEIgBjQMfPuhwp+Onaj/uNUDrWztd7LrZ3Hootsp
	aHcj6wTv+ZqN+MFrT3NEqfzsaNLytbOren5WSIxZXQzEhnnSER/dbA6FV/MQRzPXi85BQ+qc6Fj
	8TUCy4ydD2MpUqWtutTj+6Kq0XM4Fl8+YLFSmoD5RTt9oIdJJStDKF7ziwgj8HbZHh2JM/2liJ
X-Received: by 2002:a05:620a:4809:b0:94a:d07d:2503 with SMTP id af79cd13be357-9504dec2688mr201771385a.59.1797563033609;
        Thu, 17 Dec 2026 19:03:53 -0800 (PST)
X-Received: by 2002:a05:620a:4809:b0:94a:d07d:2503 with SMTP id af79cd13be357-9504dec2688mr201765885a.59.1797563033133;
        Thu, 17 Dec 2026 19:03:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b9dbaaa579sm16232581fa.4.2026.12.17.19.03.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 19:03:50 -0800 (PST)
Date: Fri, 18 Dec 2026 05:03:47 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev
Subject: Re: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit
 restarts to ten per second
Message-ID: <4hfjpprl4k632op5y3lr2qoykkqdyialfcg5qq4dqh26xdz4is@u5wllvvcqw2v>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
 <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
 <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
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
In-Reply-To: <e20b1fcc-5ad3-488e-a1d0-0db0a8034130@sirena.org.uk>
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24a29b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=_Ve3lMYfJlmxjfdNtfMA:9
 a=CjuIK1q_8ugA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: wXPVEZMr2IyjdGJf7qEoDtoTVQHfdBaA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX5l25TtvbnFk0
 rvAw8nR3Qu7TYh5K8iU3ICImbmuL14rp3/1KttnhkTGO4FZRTp7RZJ18ERNLSdGULb7hosEsG7x
 U58SZkyGlmHJvt9BAcqDkCLVycy+EBf4KNzkalgYwBef22sfppSMgg6essP9gWYsWWjcQc29FKi
 9GudjuLkJjjLV1n/Us9cT/jI+YvSFsnGfdb1/kA4YS9Dzum+8gcNsMnNxuKQaIPVyzV1uwwfLZ6
 qCKSJIIfTdOPKoXYFxTkjEX9TNINZHH8UykOXodEH/RoHsdoKRJAEmRiZWmLfuCjkepKhHcYHsJ
 87AYYWCCRUYIb49M9f05mEDewujB19AhznOW/kqfE4u4SX1u3JE8uH0mBCIh4/6M294vFoSr5NN
 9FyapM6xiZkJqGM/YC0F2LtyIYXquVEAuIpstAYUX8aLbdYHPB9U/2OY/y945nAkYrglF8wtOzy
 jR0gsXERmOFxiAVjCnw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxMSBTYWx0ZWRfX92taKVWBZ3xV
 TRDEbhHL4jtjfa4LJuMYg8ZQUXtXg1xf27YipSd9l/oBsvy5kvRhkkqc1t3xvcOBH8nx+H1F4Y6
 E++fPQ+au4n1gpTUfe0UHLY4MErPocI=
X-Proofpoint-GUID: wXPVEZMr2IyjdGJf7qEoDtoTVQHfdBaA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_07,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180011

On Thu, Dec 17, 2026 at 12:51:39PM +0000, Mark Brown wrote:
> On Thu, Dec 17, 2026 at 12:08:58PM +0200, Dmitry Baryshkov wrote:
> > The short-circuit handler is meant to restart the module up to ten
> > times within a second and keep the outputs off after that. However the
> > window start is moved to the time of every fault, so the handler only
> > looks at the gap since the previous fault: occasional faults coming
> > less than a second apart, e.g. one every 0.8s, never reset the counter
> > and eventually turn the outputs off for good. On top of that the limit
> > is checked with a '>' before the counter is incremented, allowing
> > eleven restarts.
> > 
> > Start the window at the first fault only and stop at ten restarts.
> 
> This looks like a random fix that's mixed in with this series for some
> reason, is there a dependency I'm missing?

Sorry for the confusion. The LCDB is used by this panel and it was a
part of the series. You merged the version from v2, but later I checked
the Sashiko comment and implemented the fix. I have been testing it with
this panel, so for me it was easier to post it as a part of the series.
If you prefer, I can send it separately.

-- 
With best wishes
Dmitry
