Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796305316;
	b=oGWwbXtdBfa/QMgS5c9AJ1na6+CCBOcbepmZlHSinhpHaaXHxBrj+pSYKsgC9u62LAhn
	 oHxdmrIcVo+hH4zTrkrh9IGTWSsh28Tu6HbpHy+fl0EuMUiXdm8OoNrGFHTeLy8ur8wyJ
	 80f7FS5MpTA1LQOTvX9RarVYHD7AEKupM4aka+F7L4560o5kka3IEQjOQPY6+4tTGIInA
	 UKVRrmNgYgU5Z2PNjww2xHVbSNQB/cvRmGjTgHhLfdjFs0Du/XosnCnHkDtDrcFqeLx04
	 +mmT5K6A9jBXDM08tZnwi3AKSsgSzuLPNqNVElLGSE8Wku1nramxXJEll8KaqKie0Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796305316;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XgBhbFtBMSW6VZ2LjlgTAtr01R9CNuPvEXTT0Hp7T2U=;
	b=wjQ++sXJZ0qtZDM7EoYid2HPOw4ht9NP11vFT59DppJWzcWLx+VKt9JSCu0mTt6bJOLC
	 N1kNkKEB4hneIBh/sG/1/vTMKrLkVLcJNJXzk/aZlNPyPZSK8z+MLDmdvXHmGmleRy0Fv
	 Jp4ETjDFDu3Bxm7mDWdw6BZmvi1ThjN6eG2NLzCIWH0ZaUhz0A3Fezp0TauG+QINfqwC+
	 MIYpStDDRz3Ax3FACZ+CRlSwTOT+FVZrJt7NUo6NudlOgIU7zCDpH0hW+Nren+06FNJ6B
	 rCVxDuS8eV644CfnVL7080YX2kiZhdsgmCUv9TothL3QVdG6c65JxKXlfIA5mzIQmDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W9vXAYJN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QWrRSJVf;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1925D606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:41:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1925D606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W9vXAYJN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QWrRSJVf
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGBf14014725
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 13:41:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	XgBhbFtBMSW6VZ2LjlgTAtr01R9CNuPvEXTT0Hp7T2U=; b=W9vXAYJNEZFobMNT
	C3n/zM7/1DXHrwie7snhExkULgHLdQY8RWil+a47ffw+/3uEfM8BunWKWrDFIn5k
	kl9VUw0TZ9CjabPJOLBgt6GfFIxJE8YDLOsPkJtu+fulv9o47UUkkyFfFWuiPE4h
	tA1Rtlky6EjdAMBfNtyXp8RWsbvqGMmdpnmPuGm/2zrO8WPH9GQkH40DcZVLyiCi
	EvbErjiU5PV9yItUfidaz3LjOFHK8WjHdjGJgYBZr4jzs2IdAqSkw/G/Vgt0A6Aq
	Zd+tHKDuIJmTIkS8Di35/kEyIhK2BKHNl6F/5eiNQD7naJYgovIHkX2k0no/rRun
	P+WMAQ==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c99gnh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 13:41:55 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5ecba171914so783291e0c.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:41:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796305314; x=1796910114; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XgBhbFtBMSW6VZ2LjlgTAtr01R9CNuPvEXTT0Hp7T2U=;
        b=QWrRSJVf9KeWGaRtoZEXlxKZupfu7itdKxgTu0H4lPZJgI9h+0YNIYhEX8Z7P9fkPk
         ReCllPkMIY/xxw2EcISS2V6G4XIct23SE+OrW7Kc3mmgZ8LfxEUgENv+mOxhJ3dRnwnf
         i3UX6okXlNDEU0PIvp+VO3NCxgu8RvbkA82LxsEiWBmO6XDBpNFEj0eWo5ZR1MV5gAvA
         ubLR3k+u8tn+UXkTLKITsRFaq4bQN9FnqTKMyWBYVXNv04NYS3ztzoQ06DWawwNHGkE6
         oukZoU9kPohQFwAtgsEyc9Lrls/NZ/yWlpxQPlfPCHtt9Y+BkBUe/Wtdwcp7jcxG0XD3
         mfvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796305314; x=1796910114;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XgBhbFtBMSW6VZ2LjlgTAtr01R9CNuPvEXTT0Hp7T2U=;
        b=k3LcpY7g0WkSd1OjQq20tVVWsDG9F+27KzlGlfPXEnZbcY/akrqoEPqgpB/mH4evqg
         ZR0hM6CY42X0Kxuc2KpNmPmQVl3w4C4QZWNc5bsHhDnS3Osc3VAeriQNwDZ7y9q3ZD5u
         7nr44ols9kn6E6AgsMhbLM4NQ1FAk8NVozMMnaARzNnBHniyX2+J1nBnjzdkxd4rTMAL
         qzqY6K+1AfosaHWQkzk5jnksqJO66mxR6GTw54Cmzta91TYgiAtU3pf3Uob9jzV4dAks
         rvSi0Raxh2xHC/8eD8jrMJ1nJKNdKXCQ9ZIEGeUZAsKk49Ckz9xJNCJN2eSg1MSSwrNo
         UtsA==
X-Forwarded-Encrypted: i=1; AL+hErE9TMURqzXRfMSa6cylva+YCzksKdnkfOvLQs8I+YSDcxT5dU9d/A2xjFrAdDZVoVJhk94lJSk/A9GVJE4=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jMoXLYakHGR4FMn2+X57w50GdxXKzAISlb/otkfKP0gXix6F2
	SqY7b4ARLzdl//bXhNVixZWSVh3W370v34KzKzvmU4wC+ljDcGuyTGOL8uzkehFhGjxH+lj5knj
	aMoBOncOzKJbeKDe5kD5fRMnotEF+6KokLFCFeqmm1wNl/L5qFt7pra+OSeDKo2iQlb4=
X-Gm-Gg: AZFdTZefWWjarh33jLZlGgZOzedCP6dGdrT1VsdiNmLCmSEF1UvGaxuH2MfH2thdRzi
	e6SCON4qZS06BBh7faPP1SHiSPHk0iqPekFkZfY3oea1RRZeTO3dNrHTtJwQWMpzKmb+Vu8wCVX
	Guu/3xBNkV3w+CHr/KSG2WzLG8b5zdvJN6i2c8QvwvCfawuQeH4ViUl51Qu6+6FMLt9+oWi6PAQ
	bQPclS1qPH4Jh7Kf9flKlnIniFx9wcr0w5DWEfWHvUpr0h4GH4UwiIWquffGnjcekL5kXP/mjV7
	NW9lVxDs3wALLe/hHxoSIeejscK8Xd1EsXSlkeRADeROXgWIgMPwKB3x1Y9Inu5jksv/AYdg/b0
	vC2eaLRZTx0iwb4CvFVxD0SCqKGt/fVQw0VQtOGfyhxtpdXfDcNOFwTLWwUxVwUDki7MgXw==
X-Received: by 2002:a05:6122:1990:b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f00f40add9mr1301567e0c.1.1796305314332;
        Thu, 03 Dec 2026 05:41:54 -0800 (PST)
X-Received: by 2002:a05:6122:1990:b0:5f0:98f:b8d3 with SMTP id 71dfb90a1353d-5f00f40add9mr1301534e0c.1.1796305313853;
        Thu, 03 Dec 2026 05:41:53 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae9f705sm1453673366b.42.2026.12.03.05.41.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:41:53 -0800 (PST)
Message-ID: <5188098b-a4e8-4e41-baf6-20d9543cc0e4@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:41:50 +0100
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
Subject: Re: [PATCH 1/2] remoteproc: qcom: change resource descriptor for
 sdm660 adsp
To: Nickolay Goppen <setotau@mainlining.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261114-qcom-sdm660-rproc-pmdomain-v1-0-980f956e5154@mainlining.org>
 <20261114-qcom-sdm660-rproc-pmdomain-v1-1-980f956e5154@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261114-qcom-sdm660-rproc-pmdomain-v1-1-980f956e5154@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b1171a3 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=MnTBj0CqWD5dV9O5OS0A:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-ORIG-GUID: VmrnGnBkWp25RP4OzPhYT81-WFZC1ydj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXzAAz2jG3jazx
 aRGjtg5NM4JWK8fCe4YQIWAdvRiGMREG9S7wt4ugg601z/7ctAhIfQvZxRKTwbJKg5xAaXMIw5T
 N3yUYCC4rjwjqySEc1ho8qH120o7hJ40rx1V/VfafY/ijqekFe1VeSJkb6gaIxs+g0mDA0jGEGT
 44MhN6I/M/GEerPTk9Z7QqL3f0wwGlvLgkZwENjd7Z+cD5VdoLH75XN2kD1G1D2LF5O+MBm2PGL
 Q905GXTgPlBfVzYEGochoCJ9ZIjMX9VgoIziYHQH+z3+t+WCLxcVic9nv+1BgubgYntiCNWCxA3
 tbBwZuN/21cFw31W+h04VR3wqZJ4PBxZQn6x2TZq4PP3JWPjWlg1h6uRunDo7dLmBaMBzXvkDX1
 ERBVHeixISenOjOy+nW+gLRafOT7UFIXnf4t8oTtuf6jKf1Cftl3ju7i6B/mywqS9W1TwcnqbqO
 1I5zuGRWLAB9cI2WuSg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NCBTYWx0ZWRfXw1Ve2CoQ92+I
 sfthkC02p5PSA011mQAXOjKZ8wPK3xnVJXLk3ubEwsQUQ7z5AKe9CGRohnTM1hmw2ZySwVZyI7Y
 fUCMNiqdROWTBAWbn8iBfr4q4Ypk6l8=
X-Proofpoint-GUID: VmrnGnBkWp25RP4OzPhYT81-WFZC1ydj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030054

On 11/14/26 8:23 PM, Nickolay Goppen wrote:
> Generic adsp resource descriptor lacks support fot the cx power domain
> although it is defined in the sdm630 dtsi, so change it to msm8996's
> descriptor to add support for cx power domain for sdm660 adsp on the
> driver side.
> 
> Fixes: a0a77028c85ad1f6f36c3ceea21b30dc43721665 ("remoteproc: q6v5_pas: Add sdm660 ADSP PIL compatible")
> Signed-off-by: Nickolay Goppen <setotau@mainlining.org>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
