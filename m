Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798009260;
	b=0TVn18i3+O5VMZ0eHk6sWd9Bo/QIfeixDzOFKaK/J/5i1zIYC3dg7BBrKWff5WFtZzuC
	 4hOgIiCxbJzxc6FijKtNo9s/c7rZb15t8+Yc+HBb59CJ2VGGTifjgUg+7duQSKLYs9PQs
	 Js00yRCsSupSUNtrzIurSfjZl7t1aC0zsldR5O1UWmPYOaqhPJ+ytxwS66vIqEpriRmhX
	 lyz/6j56bTwPlfj8MibFKv5oOyMAZbi04CI9Dg9N9duBFhoaOdTbAajIVgyZwBtyOzGzA
	 LuvolXZ7P+/+afhOd8BjyDaP06Vu3rog5o9O3n5f5Tp5DJDcRQrt/Ez2mJOkHsC2rJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798009260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:From:To:Cc:Subject:In-Reply-To:References:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=05+oaB24i/ahGosSyUK74jzO0RkOLLKItEKhfJTuK4k=;
	b=B/lAZV97O4uu4vf0PFbhW+W/R+4gqJYqn7T6xgiXx4LF5KZKdZg+nftPOVYiHno6TKne
	 e0Zt4ngCiniZZShei4E8S2+Ric8U7owQjnFlcsbbWcL/iz9SnHjQOc46Ak4Y6RZVQtaVc
	 gLT75Dz0p0Jxhs+iSXxL09PP9yVa2MGBvxotPXSnrVnT8cSP1rEerjxKY7XFqSvffsdS5
	 1KmQd3UiT0Qc5duOEJqhKPE2W5OdQkejvr8W7TbvlFr+AUV2fEel+5X5K0oxT8ZwpVp+d
	 WwGP18CBNQag+54NM4YeUSMq0R727fnCL/qkbJXYuzPDteLjgZU2oi24AFeEY/iJB3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IlG0d3ar;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TJljOyXK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E571606A687
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:00:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E571606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IlG0d3ar;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TJljOyXK
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN41Nsp355567
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:00:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=05+oaB24i/ahGosSyUK74jzO0RkOLLKItEKhfJTuK4k=; b=Il
	G0d3ar3rWllOaLHBsD53VLCjLOUwLY1LhS0leKHACkC+fpBBgxMBKh1wc/AjNkrK
	x/Hy/zvopvIaPo1gQOOMlomOYpiyrKX723MSwysUxne1fhOFJadRFnaoaD2/p54H
	R5fzFs/hRR9e/qB7FZb7Getg9pkfg+VWI4vitTIuojK7Yq4a5Isy0INaJ9c7OSEJ
	PHwZ3qnKxGIjIeHW2qojZOf2tNn28dPiECT45UE94WDZqA027SKprkP5UYvcc9t0
	ei5e5wEPzw0br/60Z9mgM61x9/LGZ0b9clQpch492meWK431xKwnr3x8zQLPjt7R
	C/huCKfbLm85j4lEoawg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj30gj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 07:00:56 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3bb6edcff86so2126109a91.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 23:00:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798009256; x=1798614056; darn=vger.kernel.org;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=05+oaB24i/ahGosSyUK74jzO0RkOLLKItEKhfJTuK4k=;
        b=TJljOyXKIMUPvnKWh+1PNY1MCXGbX8gUGmGV32Ubpvc/iAcLC/KL/K9lpb+WiI4SAI
         0yCfrhYJYzOr4Km/KjHP+tezX/LvNAHFt7UCcnNl+B1NQxr9IgVix3pHKcjkT+OIm/3h
         fFsz04b29EIX+H1bmDL3XBEH5SocrcESE5i6UBnwEohpFpta/no0A9I1KbHFykoN0qJs
         P+Remu2fcag6Q0hKfCEHogQT4ZHknnW4hVFOZ+3nKUeCWPgUAKX4Gc5/2H9YVJSRrXiT
         mxB9ps4ymKMHJGs2SCaq+z5tAhzvIHWIyJTsxCpiwWqwqMu+BZUTGHD4CYoeAregicts
         +NUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798009256; x=1798614056;
        h=references:in-reply-to:subject:cc:to:from:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=05+oaB24i/ahGosSyUK74jzO0RkOLLKItEKhfJTuK4k=;
        b=E6xTXNL9iITfWgvbbZ3Soq5h3qNifMqzyTydyakdIMNt+3gIzBpqXL19MGGc9Os6K/
         7bzmY58I96+9UnbNjSAJ4NlDI2neBxYzAAeVP4AZxd1cTBbvhMuYnfmW2R1HwdhL5p7D
         Wp4yWmLZMk4ZOBBe4aPQZyzShmnCmInnm2qxWuabuUr79C2nBvRhL9/c0KNcJnGzxIQU
         iBNBq6vmbpoWnT08ERKEC7OE8nNhF+S1hpm3yEkqcyxJ09bGA1qeZT68yItrNajzQfkE
         mXBXvFiFSl77QD6m3DvWGJm1e0v6equo82onvkwuhU6T1Dsl+oT96wL5gTC+PETESIw3
         5onw==
X-Forwarded-Encrypted: i=1; AL+hErEP51r5VtWInO6fBfQgrQmIyUP7vrT830WNXvEYjb26iw77O5Stk7ag/xXqTLVhUHt18LKU5Din3NlbVL8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFQpWZRt2hSLn9rtPhgpJjkyw3D8u5orNTpggGABr8lIoJRrhmY
	h+TiFD5tsiCaf0GtI+LFKIi1g3EBcno/cMMmT+sUkPdxszw+npJZQsj1eGTH9bW99qmGlr9Gmj0
	Ewst7J1C1vryDLGTJmSJE5zSbN/XNFrWfpkHa51yxByYa/48Y+a1CeyxkpgwksD8+WHg=
X-Gm-Gg: AZFdTZdR1etz7CMCFlxbkTKJAKByESHPpImziHh+x3Bs2t1ocOBTsdN7F2IKnu9aBRZ
	fUJRRLMwVEhWB59siORNRmNmQCSLu9Q75YVWjwNquesZ117bz85gwZG/eWBsa5JvF+PGuGCDXf2
	kCw9OIg3EGc15Iv1qRWVcHtMf1AjO4FU///2aE3rdW4XSGboN0MseSINWSomzHs3+Q0HBUfQG12
	1yfIolG3P5Vf7rPqLMUG7RzDseXuDVc/A7//3wjisHhR03TQBR1+lqF/APkjvRuxyzuzSAkdGDA
	vjkpxC45o1mAoE36w5AwBCnn4cnkg0jrC6G05dVNhXt0oeuPqCY53QgRiInpbMP8jayEwrjdOGS
	wP61cWTW0Y+c8tPGXw5KPpW2N9Hds/3ME8JBjR5hHBRdtZg==
X-Received: by 2002:a17:90b:2887:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3bbbb6bd52cmr3668035a91.44.1798009255397;
        Tue, 22 Dec 2026 23:00:55 -0800 (PST)
X-Received: by 2002:a17:90b:2887:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3bbbb6bd52cmr3667987a91.44.1798009254659;
        Tue, 22 Dec 2026 23:00:54 -0800 (PST)
Received: from [127.0.1.1] (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm4091304a91.11.2026.12.22.23.00.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 23:00:53 -0800 (PST)
Message-ID: <6b2b71a5.5afebdd5.260d3b.8136@mx.google.com>
Date: Tue, 22 Dec 2026 23:00:53 -0800 (PST)
From: Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>
To: johannes@sipsolutions.net
Cc: jjohnson@kernel.org, linux-wireless@vger.kernel.org,
        ath11k@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/7] wifi: cfg80211: gate DFS multi-channel combinations
 by opt-in
In-Reply-To: <6b233f6b.b9256225.2bf41c.7ccf@mx.google.com>
References: <6b233f6b.b9256225.2bf41c.7ccf@mx.google.com>
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b71a8 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=stkexhm8AAAA:8 a=9ixwO7orowKNaoYbMdkA:9 a=uKXjsCUrEbL0IQVhDsJ9:22
 a=pIW3pCRaVxJDc-hWtpF8:22
X-Proofpoint-GUID: J7lxEMJU5cxoAxw_lBzNmCrJVuM5jvKE
X-Proofpoint-ORIG-GUID: J7lxEMJU5cxoAxw_lBzNmCrJVuM5jvKE
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX/OZRQLePkV/N
 uSLptK/6XnkB5XGk5PhEv+hFGNUzj5e/hSTtF6BTsFjAIabLMb6RXkFKk+VICPpGNsFghrnx7F3
 YeY5C7MZhW3oV1TuZfwDmIxqn2Jxkx8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAyNSBTYWx0ZWRfX6DRzi7RLnLdz
 tDesZyKifHMyf/H0s6BvP8zXgHjZzuj22nAP4437+Q36xWONowbgm39Yyloe68m9fxWfbi15xX0
 /BNOchCqW6JkDJVUis9T1Nn9ZHqnkDJYNqLYbUI0CKPBxemVoP7NKc45XrGMpfwVOLeHV9NulM1
 9jfNgtzLV4o4IXXV5xJJrm6qZwCKlja1eh6RQ1Yuf7Zgyd3ep2oeL9+mEj2Ea8yCEboUJ2Eib4d
 RxKc20CFleef7sIMHH48WQoaP+BCmJpB0+Lxfisc4bYYZ1hUDo0PejAKKjOILxha77+SgyUyZZm
 ZzqTMDBnSoiHsq7GdUWkf7LyldaFFbrKZAeR6pTu+2aqRv/7osDMm/Maa2GrwybL34UWVUykQEO
 oJFh1Y/ma19XSHn+tuGx3Bn95a8egx4Pkf76h77bcIkBzO10Tz1WkWkTIQJk5N6Qxl/8LDECRod
 dRntUFw/Zhtg9fFinDg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_02,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230025
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list


On 2026-12-17T01:48:27+00:00, Hangtian Zhu <hangtian.zhu@oss.qualcomm.com> wrote:
> On 2026-12-16T10:43:09+00:00, Johannes Berg <johannes@sipsolutions.net> wrote:
> > On Wed, 2026-12-16 at 13:27 +0800, Hangtian Zhu wrote:
> > > wiphy_verify_iface_combinations() unconditionally rejects combinations
> > > that advertise radar_detect_widths with num_different_channels > 1,
> > > even when a driver intentionally supports multi-channel operation
> > > involving DFS (for example, DFS + non-DFS AP). This blocks
> > > registration of such valid combinations.
> > > 
> >
> > You make that sound like it should be obviously ("valid combinations")
> > but I don't think it is.
> >
> > Cf ETSI EN 301 893 V2.2.1:
> >
> > 4.2.6.2.4 In-service monitoring
> > 4.2.6.2.4.1 Definition
> > In-service monitoring is the process by which an RLAN device monitors
> > each operating channel for the presence of
> > radar signals.
> > 4.2.6.2.4.2 Limits
> > In-service monitoring shall be used to monitor each operating channel.
> > In-service monitoring shall start immediately after the RLAN device has
> > started transmissions on a channel.
> > During in-service monitoring, the RLAN device shall be capable of
> > detecting any of the radar test signals that fall
> > within the ranges given by table D.4 with a level above the radar
> > detection threshold defined in table D.2.
> > The RLAN device shall conform to the minimum detection probability
> > associated with a given radar test signal as
> > defined in table D.5.
> >
> > johannes
> Thanks, "valid combinations" was too strong, and I will revise that wording.
>
> The intended configuration has one channel requiring DFS and another
> non-DFS channel; this is not intended to relax radar-detection requirements.
> Clause 5.4.8.2.1.5(b) allows simultaneous transmissions on other operating
> channels during the in-service monitoring test, but the applicable
> radar-detection requirements still need to be met.
>
> We will share radar-detection performance test results for this concurrent
> configuration to address your concern.
Tested-on: WCN6855 hw2.1 PCI WLAN.HSP.1.1-04866.5-QCAHSPSWPL_V1_V2_SILICONZ_IOE-1
Setup: DFS AP on channel 100 (20 MHz) with UDP downlink targeting ~30%
channel loading; non-DFS AP on channel 1 with continuous STA-to-AP ping.

Radar: ETSI EN 301 893 V2.1.1 Reference (1 us pulses, 700 pulses/s, 18
pulses per burst). Generator output: -15 dBm; estimated DUT input: -62 dBm.

Result: 20/20 radar detections. Channel 1 ping continued in every trial.

