Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263259;
	b=KAJJCCDAEAODDcZAm3jeHfNCupX7wOyJG+2eBZdbrW5lGYeNqqq+oo1em2MRrIH7LgMz
	 Z4pqjeW6bSvuTu4ojYEQux7hQud+d+tdD7yMmf6+2O2r4i8f25YUnLUeGnbPqwnDnu+qf
	 qTGBKjQt6Q5+PDUPg74PnZMde8MUP3WkPiReus2J8AmRrJkSW6DLhkImIm2mP0YLtnFd6
	 NfQyWl8NAzB1cUPEVJ9WjQWTdz+T0IIjWFMUTATfw99aXegytvfD4Z1x/xiT0usx7QOEz
	 ZwMEWfxDScOx3wQMDTVEWfmwc6KL+4hEbWP46NJIx/mplMqpK28RrOALf2QDrH+M/QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263259;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=31DuUxu6gKFmGbQaea60n+yuIxcy3IvIuFHmZJpCdAo=;
	b=W0HrQyvzMlUy0M7mXrAk62cRtk+OsnAaHqPC9mM2owIOFsh6pm/kAC63stc5HsNQrVH2
	 gT1hrWsqOk+NXBWseGA7faN01Ij5J9dM9h/SB9A9lTjVXNleQZM+y4ZxWkp7IM++YU2ez
	 9XHnn/JZNT6S/F2+2gnlfylUfxNBmSJ2h8/xAkk3fdYm3aBZK0uGQ7QU7zqSd6WNpCJOW
	 prCCKRJHkJ0P6IILhsUTk/3n/sUaBmH3KN4eM5qcMAUHF00xP3gSYxiDT/ICBs0yNKRhj
	 em80LxrczyWtAjTmQTHSpjqu+h17lSjUzQ15HCdFo/tO8WQWG1PQruXHcnhsv52mVsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFIbLFJN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPKeb3uh;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 839E8606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:47:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 839E8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AFIbLFJN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZPKeb3uh
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjrl33671825
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:47:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	31DuUxu6gKFmGbQaea60n+yuIxcy3IvIuFHmZJpCdAo=; b=AFIbLFJNvOSbRhAO
	JEw/Yb2XED3YNBI+AQNNY7ZPKizkO7FO2jtrs+nKqn6gO/hd96JDBTl1BXE5WEWy
	bkfEvSVV8xrBSyVRP7V9DG8WN2VPAqXoXaBUELu7GpW3V/RC6C2GAo3fZJy4kGl8
	Kvd395Y3G1hNmx4RxWOeB0J4zh8lwMDWUJ50u9VNgnvrU1m/T0MiIXv8zuBoJFLi
	RyLrNgeA4Z+OhCDIY1/UnGNT3Oss8UKNV73k3ElowUTbug3sVA8wDBuMRxUkfIeL
	q0bAoTIYvHSclSGDZYqvGSwIT+dqIXr/6E21u67FAXyW5A8mQG3qVnGlIaBGAPVP
	sPUP2w==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ks4t9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:47:37 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f0282786c5so180576e0c.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 07:47:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797263257; x=1797868057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=31DuUxu6gKFmGbQaea60n+yuIxcy3IvIuFHmZJpCdAo=;
        b=ZPKeb3uhVW3lLA6XofEpJ0wah5VS8IxLvAoDo+HdRkUHJsyz4f8MSdTm6AMXN4c8ZM
         Zd5XaIgRzOybexM1eP0sKmKQuuHKyqC0nMkBF5DLgPP466bR3MZH8RNmqYXH8nqquCa4
         NcKu8k5PF4IxmmlyGyZq1fo/QhW9s1/Qq849GetbapSg02y3YaP6aIv//qK1PgGDgEtH
         VuvjbMgxNS431mqYPNa9Qg8WQWhnub3TshhY5oJMPv8WpW9hahTuNj4Q45AT9UC2QwV7
         FG2K++iIlzVbh8UuxOQPDveZdawxZsj0SM/1m6ku1+KLpGiwqLH4AZGNJWjo5j5/TQ3I
         h7Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797263257; x=1797868057;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=31DuUxu6gKFmGbQaea60n+yuIxcy3IvIuFHmZJpCdAo=;
        b=K0nzLnPCd6bDgsAC8+jGsf/44o21MKSsSGgcyQc4FaEo0Y6vYRMQ6aeAs/pJw3GW8x
         jhoqLmsKJzo3lPoL3A+uoZKNoBwfcoK5vLJBP0JCJvpDKAon3rE+pg8tmkP580qumME1
         giG0/n/jYPx8UvgM9IbMfLxElAyf16HHO4PFnCSkUxf79okUF2nd+5a1k3UEYCzcCrok
         nAYC2VpX68aSLzfB8Qn9saLtNiKY53TCDgrRzh4OvOWe5XfKhyD4+ppwhhQivmXFoOgR
         7XH84V0gUJAcLyV3DFRJWK9qjqxf647qhhVMLZp4Ww9r8iOAJcEzM5j/0LwAOtEGD5KL
         Py8w==
X-Forwarded-Encrypted: i=1; AL+hErE/X2H+E+2H8OcMjnWkYFD1LkP8N9rn/VrKS8W7VcyL3cPrdQlSY3sOINzmfTF2l8sbuF+pj1xHb8D0b/8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGR27F4RLu/TMuPQMAWmRkVZQG5ZSJvz6relN74hOBXR+x9LH/3
	BnXB3bnT3RZplBgNYHMT/H3Afd0OkT6k+DuVjukkEHoZXP+wdumykCUqYV4k5g17eoRUMWFP1BD
	HM1XRoH5bkRKnY/0LJJ/FMJzHCPNxucFDGoEL2IbaAE4NJf8oS1PKVYOaRakd+0UgC3Y=
X-Gm-Gg: AZFdTZd7l7VYNTnX30gmskxlo/iMhRuoYG634g3dLsrDK0ev//gJ7nnJGS0x3mY7BG4
	esZ48cTyrs2suRgbLN2EM3eh9YI7JwtSIUCkEwhMroMm5mNwriyIImJRlho/kDWiZcferKvorIn
	TA+t+ns4/YjZ5t+5fyGetx2Ur9V1C3Tn6furaTDBshfmresJuSP7Jtlue2351bk89003Yi8nhof
	g1vSYv4rxBJfysIttx9vTuITkfSS4uacIluTTCv2h6w7XnhpIbXLJVWeakiKRsmotXwb+3X0sbN
	OgOJraOabvSc+tglFw6AJx7Pp629cOG0DnjmMrurDcf23Ls21dtXtc41B1RIg20MUCO7tpTnoHm
	6oBdHe3tSveHj3/u+ET9KvjosWpXA1IyJepW0wUeiH6IgFf4EToBHWqkQ0GFYGJzd54Z0ZI4=
X-Received: by 2002:a05:6122:801b:20b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5f06bfc3aa7mr4875805e0c.2.1797263256753;
        Mon, 14 Dec 2026 07:47:36 -0800 (PST)
X-Received: by 2002:a05:6122:801b:20b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5f06bfc3aa7mr4875747e0c.2.1797263256165;
        Mon, 14 Dec 2026 07:47:36 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c560168162esm187126766b.4.2026.12.14.07.47.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 07:47:35 -0800 (PST)
Message-ID: <95c1b75d-cc0a-4c2a-8ebf-f22cfbd0b858@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:47:33 +0100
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
Subject: Re: [PATCH v2] mmc: sdhci-msm: Disable clocks when runtime resume
 fails
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Suyuan Wang <shyckless@gmail.com>
Cc: ulfh@kernel.org, adrian.hunter@intel.com, linux-arm-msm@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261127163447.238-1-shyckless@gmail.com>
 <CAPx+jO8DLDVBFiCJLWauiekioMYYOdaAtpvUbfrQ1wgR+0jZ=A@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAPx+jO8DLDVBFiCJLWauiekioMYYOdaAtpvUbfrQ1wgR+0jZ=A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXzF7MmBIOqzT1
 Vx3bBmNbjp+OVKb+9/kw7fm4e1jl4Jb9LH7XblnnCZxd7he4Wpzv6daoOHtkQSbqYM6neRCQCeO
 /bCzOHmrqqpe7c4BdeumofChQ3N/yohZknjVwgSZbYOwiZAG/2nvB7hSEOXtNfBpko1Es6cnYq4
 wpnGP2GSpVrvTk+oUWaxJxVRViTJYiGei5OK/E/AC18c3atTMni8Wf9f5Y044mtRG7BXaE2xoHi
 TY8i/vujorBslCcv6XXB4cRRX+1eQ6HMjvuPahnFGT1j5QllMsm8eWCS99ofBuhHqZWr0IFf0Ot
 SIRz9z0asiiXvWGq5zxwt1aUPVETmlyteq3e/0U0Z0xUgDykokkDd5Mk/LuK/IyFnMygZjBeI4c
 +hdPJqMlglh+GIld4Bnz21aHpN3kwCNAVi9HoFhNIh7PRBbBDv8QKGtRf8WgSN0clLVBEV4E7wR
 wy5HHwIMsLpd2q5RDFg==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b200f99 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=kR-WNK_Q60tKsscz2CwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: xw9lQUYp1fIQSgl7oA7Ggn8I-R7Lev-1
X-Proofpoint-ORIG-GUID: xw9lQUYp1fIQSgl7oA7Ggn8I-R7Lev-1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXwjG3dbExSqW/
 4OMBvb7W+jZUsLyJZ4xARLzhBNZUtRwAsna3ffosV/4X4WZMLNEyXVK5v0aAPggHnX5VKmuSsa5
 fJWtT4cNuzD1JTi8vLfYifO9+2XxYuk=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062

On 12/14/26 4:16 PM, Ulf Hansson wrote:
> On Fri, Nov 27, 2026 at 5:35 PM Suyuan Wang <shyckless@gmail.com> wrote:
>>
>> From: Suyuan Wang <stevewong@hust.edu.cn>
>>
>> sdhci_msm_runtime_resume() enables the bulk clocks first. If restoring
>> the SDR DLL config or resuming the ICE fails after the clocks have been
>> enabled, the callback returns the error without undoing the clock
>> enable. On the ICE error path the OPP performance vote also stays in
>> place.

[...]


>> +err_disable_clks:
>> +       clk_bulk_disable_unprepare(ARRAY_SIZE(msm_host->bulk_clks),
>> +                                  msm_host->bulk_clks);
>> +       /* Only drop the performance vote once the clocks are off. */
>> +       dev_pm_opp_set_opp(dev, NULL);
> 
> Please use dev_pm_opp_set_rate() to be consistent with
> sdhci_msm_runtime_suspend().

No, please don't, that API is horrible and should be avoided, as
set_rate(dev, 0) drops the OPP vote, keeping the clock ticking
unpowered. Here it wouldn't hurt per se, but I want to get rid
of it some day..

Konrad
