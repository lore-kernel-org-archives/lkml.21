Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797500001;
	b=XDMzKo8cN/8JyLFGt1cqu/H8noBq+amFgGUmWhtOu8x1FP3a1sqLvdZOakjkpzw7xgac
	 E4L1xnInMwZwrPuerHMOPRkd7A7BT4D4+foipLn6QOt5bK54X1tPaZZxruyGPs5cCuVro
	 zqivoKbDYtPpwoXhXvK51gsauNzjOfSe34di/ouC1uJzUdTCXhCgS7khScab24qWnAD0z
	 IsSMUEdavAiQamAOo/e+6QlUJQy8igEwZonTrJaPtai51OMD8GGCj6BDybovAhj/XwCuc
	 YghvT1m41oNkUrYbRUlvHg4iD3BbvW7VZNVB2VWQB0puftrC4G/tQ0XOzIcoQ5dimIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797500001;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=T+FhvkyXmxxq5HmMU27myIJtIfFOwnibHIW05B4peZs=;
	b=ySBAZIjZmYZyVC1LgBew8R4O5hrd+bm4ZtKHQsLMFmGMt0Yd2lAzgZU3aYq0Wu0F/fXd
	 Rg1QNB8K+6Bcb3UYS9JdPp7vLPUOftE5QUkTXgVfc8ICJ2DJ0B2gkQPsygvd2/SthpYuG
	 9dky8Sbl6d1ZqmnPyKlQgv30YvPYiopdv/PHG9CAdV01O/7SBWdNkOAjRC/W65VAze7kQ
	 alRERJBBTCaUJYDzSrPohmUjMb4B0FKqmXK+22Mudr7R2IxwZxb5risaTXFy8XWbQ8MC3
	 uycMkzT2TGASajF6pZGG+2++t0JdbmxbsDEIxoKSce8RSH11mgs8q5nVIc1x+hl0EnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hGx39sPB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DmUQioaj;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5FEE606A32F
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:33:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5FEE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hGx39sPB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DmUQioaj
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH9NCHY172809
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:33:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T+FhvkyXmxxq5HmMU27myIJtIfFOwnibHIW05B4peZs=; b=hGx39sPBVGjpHwuS
	GDn1DwpcZ1ds0hCVT5Xd1VU7L8KpPWMrSd6CoNHPMpeDQiVQ8B2bDxPNLdN4iHED
	yPzLX9+sDr1vHGXShRcxGql+NG7wRvyqrH4tksGUavYvLbHBnef9jxjnpOa+cuSV
	nT5nSJptf+wMpTUS63iAftOWSpWBUVrE03EN84uVH9dhS6EJWKvaZ0ncwvEsMVI4
	cNpG/OoyuxhhyeuiRS2KMqLgnkUFPrLw41jy3WMDRwg3D4HTXxR1Ddao+KfSqNc4
	m8QTQfj4NoOkyREtCaPKbkbF9XDmJr8TwLRtAiULWShTjlYoNPEyLpPbHVBCT5Us
	nXyZmw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmbb2rf6v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:33:18 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ea8072fc6so713601cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:33:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797499998; x=1798104798; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+FhvkyXmxxq5HmMU27myIJtIfFOwnibHIW05B4peZs=;
        b=DmUQioajNEmsASXPnYXvvvz737GaLhwoZQN82k6wWssgmtfNM4nLyavry2cDrPfU21
         1YC9OSRK3dikVwF/Ta4o68VrbnCAQrtvIE52UZcSED128TMM6K2H1oBMIMqobH70EGui
         i6W9CqvwBUYsbeLaOGXTkqgCs/Tyv21tVrmCQTBKSQKvFObG9I3+4bnna6EdpixijPlq
         GNFo6dt3GlJS5X64G35QGPdpN1DJ3dWf2fa+JNtenwEWeqAZl1VuxjZzMg7LBuDuVUzg
         eizUGE/eb7nkOMCe8bt0NP3RuesskcwlaqfEKEnTJj4GlndyItk+TIKrynWTWIpcyMcY
         2vfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499998; x=1798104798;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T+FhvkyXmxxq5HmMU27myIJtIfFOwnibHIW05B4peZs=;
        b=XZ+RIgmczMdTf8FIX6S6SbqtGPdlrRawH8CIJi+XJ+2i60vCz650XynExZi4tP1iT5
         6pcrzSaH0jbs2aUmVU9F7wS/KR18zCbDEa/PJCHiWqpjbFfk1EX+NEgQSTlZjzgXMzP2
         Aa7G+GPaJTnz3aYbRwA5L04BYqRtFgZprx6G0fUzDrUnDw/SqhPizSvTJyO7H3qGR78c
         +0zRpbstHwigwCkkFZaUPj7liPvheOS4V/cG5mWSPUUiiiP02aGGT/1xxMxsNXIzd8qz
         vvAE8YOIzHN9Th1Z7Kgq1SicWJO4yO9uiQXs8nFgsViXac8vlm0MZxLN2htT+nP6qVAR
         WOSw==
X-Forwarded-Encrypted: i=1; AL+hErFJSE/hMo196dJiQuhgAEcOT3feEEXNx3+/cr6NyAC7TjXsM/03NXYYMB2qTb7IMhcvxy0MokMDJec5ZIk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGuyji6TESxH/U9yYrJffYRZyE+IctChsSnvLARX/oP02+K/RkI
	mOiTCvhQ0j5GC8oFnW2VBsQ8AcRUJccxytb1Blo1RmNvWioq5nvnCfUTp0uegEhFg0vN4NtaQQY
	4MVNSQ26eusb29OMDGmPX6gijT81+Z9XSs4McsWx/0pExL+02ntg9tAiDITb92rFj0KU=
X-Gm-Gg: AZFdTZddOOp/GDikXvaie/iZZj3qvOnBIkTcwM80+bMypMl7009aDEZJlr/n2OFGw7S
	y5C5ZcoUZoyYr4pqmt0HFKg3OF2htWtU/O4GLEf5GIJwuQWDorf/pCxRAtGFjqmd5VceVAbCyEB
	VLthP5xeiv75LKSxNUJTDTJooZGAGTzoEsDA4dzrUuDjpskyVkhNepOv2uwrfIx+87Ui7AMqToX
	lVRkPON6ky5OzjHG/r016w97aIwBLi5CNYdTl9PsxMVioM/A9ntdN0peVWi+MNzCoxsfoAsE7Io
	s1fB0VlN4rG7xkCHMH520ZkYEwrDWYR8F3EQC7kYfE8hg4A9spfMbRlSGJIMkjEkFzZAyVpc/5E
	eZe69g1C8ZwcVbk4shczabVA/wBAnFmJlN8EKiIwBEyOdE65Q9H2ZrwMBgFGjif4b3lvizYjsh1
	GDJPTS2Q==
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr16925921cf.1.1797499998143;
        Thu, 17 Dec 2026 01:33:18 -0800 (PST)
X-Received: by 2002:a05:622a:a8c6:10b0:55f:fe2c:92ed with SMTP id d75a77b69052e-560508a1882mr16925451cf.1.1797499997477;
        Thu, 17 Dec 2026 01:33:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c569682a870sm53604066b.23.2026.12.17.01.33.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 01:33:16 -0800 (PST)
Message-ID: <77006048-bbd9-44a7-a468-89b4a97b534b@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 10:33:14 +0100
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
Subject: Re: [PATCH] pmdomain: qcom: rpmhpd: don't clamp gfx and gmxc before
 sync_state
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>, Oleg Keri <okerixx@gmail.com>
Cc: Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Rob Clark <rob.clark@oss.qualcomm.com>,
        Thorsten Leemhuis <regressions@leemhuis.info>,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, regressions@lists.linux.dev,
        Konrad Dybcio <konradybcio@kernel.org>
References: <20261021080517.2161-1-okerixx@gmail.com>
 <CAPx+jO8N4yLD8pZ2vr9_3MD9==FFMdvQG+=1JjDoe2kG7DR1iA@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAPx+jO8N4yLD8pZ2vr9_3MD9==FFMdvQG+=1JjDoe2kG7DR1iA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: rQ3CwIVTWGYELwBZffKTzpq2Ov-rwsbx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX2its2/IgtVhq
 hk/rk5UWu1Rj442qSw+O6bB8XljQdsh0/ae7FVDR/UjV+uRYAdaHFS+ihZ8cdnJLMPUPdM1wqvr
 ZsqYjf/5qSZctzktJkJbBVhWUidE70E=
X-Authority-Analysis: v=2.4 cv=WrW+otfv c=1 sm=1 tr=0 ts=6b23ac5e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=uzq87I_vzesIHzksNa0A:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzNyBTYWx0ZWRfX32QyhLc6Z5z7
 llUxs03a/6sUDVFzSguFWFmCwXZ3O8pRhu+9t7auNmicZErNmI1KnVmkI0qxBMJMflByzPKwX+d
 +l4/SImGUUZd+7JYROglr7Jr8d69D2/7OzW6+xM6Ub3sLXgo0qQLpQfK99t7Ntg+e6fAM+HXft/
 C++fSf/wrH/RsZsjlfloAFeSnSygpLMaYKCqliG9QGmu4T3ZJV4ABls9omvRVoBBM1lZYMoGBag
 UiT5J+bvKd7tRyrc8WOx6HwHxjhlpxySZit+7J+CpjukKcJ5TrbrcN7rurughTvM4rjGz2GxliL
 HOjmtcKn/qeLlozgtVgOMlQKzSmER2xe9rAnn6s+zLcfoQrI9iJiomKSG+2BC2JrV2UXy6AOYag
 eT0kN1+fGwYv5wu3onztPdXqDSncaWXGtQ57XDRT56tFE76hg5cfr2KoyL71cfHbAyunfqhpsHO
 iwOHRUznaLZHU2GKd3Q==
X-Proofpoint-GUID: rQ3CwIVTWGYELwBZffKTzpq2Ov-rwsbx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 suspectscore=0 bulkscore=0 spamscore=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170037

On 11/13/26 6:48 PM, Ulf Hansson wrote:
> On Wed, Oct 21, 2026 at 10:05 AM Oleg Keri <okerixx@gmail.com> wrote:
>>
>> Until rpmhpd's sync_state every vote is clamped to the highest corner,
>> so that hardware the bootloader left running keeps the rail level it
>> needs until its driver takes over.  Nothing the bootloader leaves behind
>> runs on the GPU rails, but the clamp hits them anyway: the GPU clock
>> controller's probe runtime-resumes and suspends its GFX and GMXC
>> domains, and from then on both rails are pinned at their highest corner
>> until sync_state.
>>
>> On Glymur gfx.lvl has 14 levels and the clamp holds the rail at the top
>> one, 0x1d0, while the GMU's own performance table ends at level 11,
>> 0x1c4.  With the GPU driver and firmware built in, the GMU boots long
>> before sync_state, and its CLX DCVS calibration does not survive a gfx
>> rail held that high: the firmware gives up with HFI_F2H_MSG_ERROR
>> 0x007306c7 (ResMgrCalibrateDcvsLvl), the first HFI_H2F_MSG_GX_BW_PERF_VOTE
>> times out and the first GPU init fails.  On the Lenovo Yoga Slim 7x
>> Gen 11 this means the compositor cannot start at first login.  Pinning
>> gfx at level 11 or 12 instead fails the same way, level 10 and below
>> boot fine, and pinning gmxc alone has no effect.
>>
>> Leave gfx and gmxc out of the clamp: they have no bootloader-configured
>> consumer to protect, and the GMU votes them through its own RSC.
>>
>> Fixes: 93b6c8d10fad ("drm/msm/a8xx: Enable CLX feature on Adreno X2-85")
>> Link: https://lore.kernel.org/r/179248663855.32151.9955864156939592299@gmail.com
>> Acked-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
>> Signed-off-by: Oleg Keri <okerixx@gmail.com>
> 
> Applied for fixes and by adding a stable tag, thanks!
> 
> @Konrad, can you please confirm this makes sense, at least short term wise?

Sorry for the late reply.

Unfortunately, it seems like it does. I'm really unhappy about it,
but it seems like there's not much else we can do.

Konrad
