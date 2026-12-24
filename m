Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798140138;
	b=Hpacpq2TzMildsLxRX2M4B3MXWWydNd3D5eDL/yQ66QKDe877R74/KAyRKfybQEIyJBB
	 NCm5/B7WO4NtZ4uVVHh2UHI8Pufj7zLOo9wq0pNs9OedDLRO9DKg4u6qG66VJded19+bw
	 KZFK5zCbkNLXWXClmE6+E5yLegJPqvQFT8/VTtNnxZxcOCIeoFcxk+gz9CEkO7poICMVH
	 VgwGIjTROqDZJwWCYvZWybVj8bDn7NdtGzs+o0q79kq5Q1hHeUunS2k9rTZ5DeQG6hK+3
	 5bV8StRX/sm6dk2pONG04kEAjppLA1p4/qCk4z4Uw9fmS8ZmhDQGyitfeGGNZdwTaMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798140138;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S/3jMQROKpSxOsy2IcguT8ESbNwDa6i3diWVW2mXIBo=;
	b=ztEK3oigbvkn7/DagGebKhVxuR/u1xs7ZfrT9lbI44LUkw5l/PO1npJjCEezgmU5Mg0j
	 BwQsLBzws8gMmSZtkNcFWAHWzfMri22F7qpz2bYDZLBU1fE2kBTJfcXRvGbkZlQogkQMC
	 gIf5WLE6HXo+DeCyOV93GMvszQHpN3ScrtqQFnhCGsYVrk29lDiY92b1M0nGVdtwzzSkx
	 rxWCGYPBkCqnSUSNBn1tdWJsKGF43OSm2nwItaBqqohCb69nz6s6RHVNlY+kI0N0xGicw
	 YpbqqtGrvUlbSDqdndsMkOSqJ+YTdZrm1AVscb8yoIWm84Ea5vNoOh1ure8ODyfeUVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oKf0kNea;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jsZ0rVSO;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43C00606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 19:22:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43C00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oKf0kNea;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jsZ0rVSO
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOGQSRX2919167
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 19:22:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:date:from:in-reply-to:message-id:references:subject:to; s=
	qcppdkim1; bh=S/3jMQROKpSxOsy2IcguT8ESbNwDa6i3diWVW2mXIBo=; b=oK
	f0kNeak6USwV7oAs+93PdCNYv1o+RHWFBqfCdfyFSrlueu5/mqmz+RNQ/O1bY4nM
	arn086EGagwXiKReDTeNCFdjU0VuFWNHeA2ctNRwvX7F/8BiFnolcI/OsFSjHLOo
	M9JkT+5kcI7Cs99hdPa8thoycbJd6cv3FZRFeDH1U6DM/g8yFWB6DQHJWMw8q5LI
	ouqij8KELkysDx69LhpaA0NqBBFS6QQYl2MZkW0d4n2tpuYQzxZpMAepOuWIzTDo
	ysOMRdoPhkOR7i8OTfNIt0NsDyUar+XONXfdJhS+Sgw3l4IKdtwtWdAabAr1zVe2
	3Iiu6z53kd1LZctoUrfQ==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrrpdb807-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 19:22:16 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b0d978e4faso47675857b3.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:22:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798140135; x=1798744935; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=S/3jMQROKpSxOsy2IcguT8ESbNwDa6i3diWVW2mXIBo=;
        b=jsZ0rVSO/X/Cry8Hp58CYg8xPapUtmNEYlHK3YWuVeJA2R+sAMLaL+c4HWVbWftMx2
         y7dGZuqGIr3ZEOHawkgL6Kl4rBTQquDE/HUpK4FBUg+L385TLECX3VL5RuyEwMJegqsl
         Bj3FrLsX/WQuKg1L6BQiAIqxOY+Aa7DNivMrDw1HNPd2AoXCRiwa8OscQlU//JkEWBvO
         KHAaLvzhe7viIW+u7aoNghiRYhcDRsr2Wk4bmKt5b74DT6lwj47sSIkb577W9uheKxpD
         pbBtv+5pH8Z9lGK9OZmUTyoum5W6JEMqo++TWIk4vg3jw7hgxTwRnMxdtugtnmZuo2i2
         g9Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798140135; x=1798744935;
        h=message-id:date:references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S/3jMQROKpSxOsy2IcguT8ESbNwDa6i3diWVW2mXIBo=;
        b=lRMTpPDqkNNO4CYU/KLhN2OFVD4AuGyLvxnJ9Nh07tejM8SX2Kg5NI8mqC17/gD6m7
         rSI/uzdmMcHjtReWZTbfKUCCsL8KXv68yWFpEQh8cww88XfoKO/FAcubKhqcvrrzUSpf
         rSgfagb/mbaNuPChTTiEGjMlx6oLWiZocJ/p23hyinb7fTp5skVKSWmfy1L98wTEobPc
         Ji/Qa9ikWE+/wkKyQ4FFrooY0iE3Y912dYn0gWKl6jgAWSIzSyIMaxYxRRpEeKx08ZBe
         byRTp56EoAgth6XSdnYfsRY12sVC4I2AdiIsrZj72RKjd1A1KGei83hktfC/g21WV/V1
         u3DQ==
X-Forwarded-Encrypted: i=1; AL+hErHbkhy+cOAlzFqgNdfaV0HadPESYj4wCTo2+NfQh2SIt090txms2Ru3Nk3dIFb6lqWstOueDLIHKwcbWyQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHU6GBmhckFF7mjIU33586i3vqlDOa4IOjy9J5T+3ltmoBX4Ay
	v4C5FYVA7ral3ewg+Ld5/BAGeyp3nBmYNTs28mxVrZ3y8NC08SICkk05uOPVJXFBCUVeG6CL0fN
	QDFORPi+y207KH+6j1L3DWuKDAily7z9R6ox1gIZNi9MXmItG8aBkADJeP5BrtuQCgsM=
X-Gm-Gg: AZFdTZeVGsdXNCb44D32zrXfVi3rpgUkAb5W5As5l2RO5apDynmifLFnhao7xNR+osJ
	tezzGTmG2T4FEX3F5eRs/ePZGZzyXMal2iPGAIcDAHpHAjGnfhzDVk0JUnZBjq2iQ6KWBYoPp12
	oDhzx+/9w5tUMNrcJtXDnlLm4aq1fp6mlCvlP5wdQbuih/hEe+JU+nqjYn3Aor1N9ISrHRB0kWw
	h7GaXeabvEiYeMxYxP1T2O6SLMQda9OtlNl5cSYJpmutkNbfs4iKnsY4OPrXTAWE49vrsemSWjw
	ppQW7XlKOm49sV9+RaYI78gIw2ATNfdgVYXcgryNdsqdGwJYSnHQgY1etPKNyRW13RRSc+KBNAg
	P4iHOJ4A4etZgVds/MYlMBOGtEursVK2Hl2ESPXa6iztLfY/zgkyABBQfq0cEFcvNQAww0PgVK3
	AwTiFiStwZViS8f+2m8NzbLLTvyPC1ZJy9JMi1e0HLTlfUgVJLHGm4q9o=
X-Received: by 2002:a05:690c:397:b0:87e:2404:6b45 with SMTP id 00721157ae682-8b91936a89amr31786897b3.53.1798140135163;
        Thu, 24 Dec 2026 11:22:15 -0800 (PST)
X-Received: by 2002:a05:690c:397:b0:87e:2404:6b45 with SMTP id 00721157ae682-8b91936a89amr31786657b3.53.1798140134542;
        Thu, 24 Dec 2026 11:22:14 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8eca28c3fsm72645947b3.39.2026.12.24.11.22.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 11:22:13 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Beat M. Liechti <beat@softbase.tech>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Federico Amedeo Izzo <federico@izzo.pro>,
        Zhongyuan Zhang <zhongyuan026@gmail.com>,
        Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 0/4] drm/msm: fix CTL/LM swap on color management changes
In-Reply-To: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
References: <20261224-dpu-no-resource-swap-v3-v5-0-986dfb46f037@softbase.tech>
Date: Thu, 24 Dec 2026 14:22:11 -0500
Message-ID: <179814013169.88784.17063309304028330715@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: wohSEMVxjYl2Zitgzl5bZh7XFAHV7mvU
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA3NyBTYWx0ZWRfX7f0VSHEAz4dh
 HfSS53Q7sKZ7akuGPS8R5m0iW4bLP6nTPeY3icABKxRrhEllFYjI3WQOKHolYDma3bpr/tD2v3B
 3R/CfAFLNLxkHRsclVBnyS5QhYi8EOyA2kzEFhwf4Uw1nYejZSzOLUVl1IEyfwQfkuazsAfRUZd
 xktQG6F+L1EY5/cNytT7PC4mv5Xem43inkyYZ6LEqXI2m5Mt7euJEoyZ8DV5i4UfH7jd7zU0sLc
 snASAc3grX/jjOzvR/COcICoz5oix7EfEl6h4HYLvliWiH5LLm4zWOsj9NXxQoBcz1ckpGD63vp
 VMzOHQ8dP2cKYhUzTwVmZlU1RaNIOgg4mUDMr0IOV7e6mUJzrpbtJXpiKjfD0+JJX/NardcS+6z
 X1cKUrw+83arbycc/B6E/fizxyM3b3N1BRZjH13FVZ/lbnH7cvtDI8bOCjaGUatKyp4Nz4PHaHu
 W2G7zZruSTz933jpJvQ==
X-Authority-Analysis: v=2.4 cv=ALtcAUhV c=1 sm=1 tr=0 ts=6b2d70e8 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=6jbKIeu7AAAA:8
 a=EUspDBNiAAAA:8 a=07e3Ecoj5Exw10aCqYUA:9 a=kLokIza1BN8a-hAJ3hfR:22
 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA3NyBTYWx0ZWRfX8IZYNQZLUp2G
 MX7LwZ9EehGe23bclN/XmKtpPIvANiWwXwlez4lL7zBbtHl/J0uu23T+eB1mcHMDZepqc/8Yl2N
 zoxRH3Wfzeiydu/vzl3aGndQwiO850g=
X-Proofpoint-GUID: wohSEMVxjYl2Zitgzl5bZh7XFAHV7mvU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 malwarescore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240077
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

On Thu, Dec 24, 2026 at 07:28:13PM +0100, Beat M. Liechti wrote:
> [...]
> Patch 1 always reserves the DSPPs wired to the mixers of a CRTC, so that
> a modeset turns off unused color correction instead of leaving it active
> in a released DSPP.

Tested on an Eliza EVK with next-20261221 and this series, reading the
frames back through writeback with MDSS kept powered. Without the series
a CRTC that gets the mixer of another one shows its old gamma [1]. With
it that is gone, and dropping GAMMA_LUT in a modeset or setting and
clearing it without one works as well [2].

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Eliza EVK, writeback

[1] https://lava.infra.foundries.io/scheduler/job/749265#L3965
[2] https://lava.infra.foundries.io/scheduler/job/749265#L5920

Tyler
