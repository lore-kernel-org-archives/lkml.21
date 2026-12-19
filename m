Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797679154;
	b=zE8HwBBsbPV133LNRC9leP1SanINvufA0hck3o78s9LZx1UMI/H4TolwuJF9dBtACELK
	 VF4pLi1WSbPcavZh0NFXbJyt5TsGgJozu/sB95MTx4mPIpYZcZkSYfjLMujnAY1qNcSPW
	 V3ho9x6ItMLmIh53Nyi79S4TodKBV+GgrsSI6NtRdForCg3vWXVwfgLaWuaOVLuIAZRKQ
	 E0KGyuMT7ooVpoDL++GiPf04oq3FeSmmU77w2WBpmxNkgUwAV7973NqBXiAi9WUkUQG5T
	 Gv0HoR6jrHw68BhzhijV0gWjJiD4R38tI2zuyBizqTjqIk2YOUHYHWkAcC/fCwWAdew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797679154;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
	b=Sk6UM9I6Cof4TItO2Xe5ynM26XFOIu8xOIWu6hDbeeHu32fgjaLELdghdUPySzafiAUU
	 8PiuBvkMvPyTgj8tgWOm4ysamXRm5EdeYgMI0VaMnFCrSg6WoGygcNO6p91x4I5Eph0nP
	 yAzsaQD3n89qSsHKMZCMAtO+dN5f1JYQ2jkC84NfWU7/HB7WMxSt+yqWS+6jqiadqqAR6
	 KIKrUwcjHzQbFTdZPTo2qhEESv2w/X1AyYO/9sfjC8wwIVMzZ/CDIa2LEWilxFHr9IdOG
	 GQEDcHVepcKtQBnu0k88eDFfbwYfPggiXTW3j7XnW+TdVPfwqwmfTeGSVmJ/obF8OnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STXh0im+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3mg7f4T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A10A606A333
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:19:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A10A606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STXh0im+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=N3mg7f4T
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uATs2072046
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:19:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8zdYCNymRG8+csWuN/eiLPDS
	YNhymLaA5GxguSDXOMQ=; b=STXh0im+q1Ix2wdWKNcWXr5OMDTk7FEnVytRlABd
	VEyFEURDJL5TdRHnv2XlUBihYIGYyI7jaiXtwEDylhYnlhPgWQ+wY0bHhetf01r4
	gPqcXVbGyIIGGGXyrjiRMqhw4wAhiN9GeXAYkRMMB48WZIJ3jBAbXN8ZzsVbz8YU
	XAAKnLnEnVDazKYGM4HnriaaQyiOqfHieeK9mjZZhZy0B4VmTwTmWfFe+XDyLXCA
	GowS2RMWG5Ig86DrQ+qzNdrQki8YLe+b2dOArkGb4vIXt2EfhHqceCi4ViRMxuF7
	BDQ4Mw2P4zrQ0h0CsPI1OXFPz9fd/5tTFh+msfCCJFK0Rw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k0mtm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:19:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37beso731705285a.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:19:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797679152; x=1798283952; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
        b=N3mg7f4TB88Cr6Z7RZUv9EeE+U6hLiJX5x4oZDU2VdU/p4XyREMeAfQedGtCMHkdhX
         Ojp5an6DPMsWY6ZiEL5OzcTaKIXwwlOgCz9O7Vr8H4RUlgWnWsmVAT9Kg80U6wTS1S+G
         6VAKcaMWwF62H5KhglzcwFB4VQMgaG02HPX26KS+XTUTJT0Pr1YCKYCOMkvQw+bSiEUT
         W/W+WuNgpjEnA2jc5G05zBlBrFXUDeHdRECZ+Vo9yuNpwjCtOEKOy/lxidyAdikrQs8y
         vFSc5virL3lAvI9fYPT8pKWtKgWTwbja9CBclvmPkDe1Ma3nQZZlT678xlLPSss8PQNk
         E+BA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797679152; x=1798283952;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8zdYCNymRG8+csWuN/eiLPDSYNhymLaA5GxguSDXOMQ=;
        b=aQYztVnWlP8yB/AV19S7Xtw94/q4PDI30Yzj3UI2+PSDXkD3AnrX6bwuStJY/fhLtt
         Nd/uapTiBaxdyriBmitJ0j8qcIL8Q5HvMRksEUJqxomZVNxvNgLqRTl0+3Ftw6XirgbK
         ea5bjKpLeFCc1OsOIZFv2dMyrr/rVqvTc9HoP60tHht/x4QGGIn/hvHakab0CB9eu3er
         jBmfgm50oDNy433KPI8v+Xf2sNU3h/ssorjpdP9sDSjc47pE2d41RFsiPb5Uo4PtyJlS
         a5dUUGbiYZgP7dvX7wp8QOlS7udkpVKw/fL9RSydF9Gj/GhoKpDn8ENaupox9+tyz87d
         Pu8Q==
X-Forwarded-Encrypted: i=1; AL+hErGsx+cMb6CH1C2U/AbYqPNjQVbejwPXS+Jm1kTf8gaXPdsiNsL5/94+N3B7eEaO/+ptM5KFYiuz3IHTVno=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3qzwB0lNsi5cn94WAGFdiX49Vxiinc7Usu+et0LcNyG5f8PBo
	TdnMbhoHYJw07Uy4q8nBG+NST1cdgAuXmM1+evQPyE0lLYj0YG5wTorjmVANFREb99zm9URA4Qo
	f6l8ULHzYXDyru+Ym+6+7nDMeyRnFCObqvWbnKs16j97oHOefH/Of60VKmD4773050io=
X-Gm-Gg: AZFdTZd9/Cz6+zg+fCFDfXtTd1Z9SadJhGVlDGLLuFhmxpD+RH/jKsFAJ2FdkUg16yP
	DvReFgSV4njPwLQ8EmfxHNzzjKCZ0IXPe52v8IwYxZXkyZ3I8QDTvb5mDvG7YA1P7eRAtaICMYu
	H1SbyJvhYUwQhf0t//2vr8J8z84WQqbd+HZuJtkScG3P51T1oKNK0QJ9b2Wl6ZGY0mqe+zEKnuF
	RSiUqtFQPUwQIXvrcKvUt07Vp2LQXrqhWPjLYwNXeQzfL6gWgKSuYB0oe/PWfSv0vnID3JT7Bc4
	YVps4jxKQnkH2lMSAatiP0C0snXcAvcLSTrF52owWTTQqh3DWvlB2ftKUJ6CZ+Wluz8pMi614DW
	NZQXCdwX2jA65vjJgWMmkdZjGfsn+XJ/ZsFfQXw7WUzc3o9b1BYaVeK/UJ5dvi8alL+AymlSevJ
	WD+bR/5bLKNwAuOOkizPBortquz99ptieFQQ7pjAT7EoBaTqF+4A1yjPfLlmA6S/z2FASf0eWu
X-Received: by 2002:a05:620a:4483:b0:94b:a2e:7d6f with SMTP id af79cd13be357-951dc72b461mr242062085a.13.1797679152479;
        Sat, 19 Dec 2026 03:19:12 -0800 (PST)
X-Received: by 2002:a05:620a:4483:b0:94b:a2e:7d6f with SMTP id af79cd13be357-951dc72b461mr242056285a.13.1797679151923;
        Sat, 19 Dec 2026 03:19:11 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6842sm313327e87.6.2026.12.19.03.19.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:19:10 -0800 (PST)
Date: Sat, 19 Dec 2026 13:19:08 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jordan Crouse <jordan@cosmicpenguin.net>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Jon Hunter <jonathanh@nvidia.com>,
        Romain Gantois <romain.gantois@bootlin.com>,
        Robert Marko <robimarko@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>, Lee Jones <lee@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
        Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
        Yassine Oudjana <y.oudjana@protonmail.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
        mfd@lists.linux.dev, linux-clk@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>
Subject: Re: [PATCH v16 11/70] soc: qcom: smem: add a helper to read the SoC
 version
Message-ID: <chshojjdefsvvgy46inisjodfermv6giyb4pcs5wsy7v7ormx6@bjrej37zexvf>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
 <20261219-cpr3-gfx-v16-11-34de6f321794@oss.qualcomm.com>
 <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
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
In-Reply-To: <de37765f-3436-4a2c-a708-01853d0fccaf@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX4Aq9BX16HzAB
 hkE059/h+68diwlKGep4VfLPEKDSxBXeSPxEwY95kfQHE/NKALyR5ixwhZCgJ3eFgDx/A0waMvX
 ULBujAmWNvjCiqv+35uxEhHYchSbJe4=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b266831 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=b6oOg5BEd1VyfTopL0gA:9 a=CjuIK1q_8ugA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 20W85tMGyT7KdOjasFvc-TWnXxeUiBYj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX/uRcmrNQqLcB
 MyilYdOyNAMtwivJe6P8maF3L5BLCkai9fG38ZruCBu0Hhun/iOERzhjkYTjbRHboxSahDlVpnv
 4SmcMJ5QWKy90omfnYdVDR7SS+e4uSLNF4wUhATjy4ou7tx/wW7lESb9UTaGwumzYq3LqduGIot
 Mg2uCCjV/EAVSggPe/EGp9Qsw+FsSvLIbahbfueF0PYAqqbnTbkX6cGxiHx+l7EpcBmt5y443Rb
 tPp+eqU8zQ04UAvCoIROguoObqSwIGZ0gGbs5M9QmfOh0mDHj3sPfx0QpJHVfWmeInKFiaGxaNa
 g3iGYzlK8P5+ZpXMiP8RMCgoOhTdYG0J+e1sYUXIiVc+sdLSeTsE2RWgpOI0itVXCBEWnE4DDwl
 lvsoCoLmgGsVn7ac9chGMVf10tPoIutOJSi7tTiD4ioE/AK2j0yV5j9YzlE+92DDbo1HmJ87YvB
 HojyAscSoQ3+/ib6tjg==
X-Proofpoint-GUID: 20W85tMGyT7KdOjasFvc-TWnXxeUiBYj
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

On Sat, Dec 19, 2026 at 11:52:18AM +0100, Konrad Dybcio wrote:
> On 12/19/26 12:11 AM, Dmitry Baryshkov via B4 Relay wrote:
> > From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > 
> > Drivers can read the SoC ID from SMEM, but not its version, even though
> > some SoC revisions need different tuning data, as MSM8996 v3.0 and v3.1
> 
> I believe 3.0 is pre-relase and we can drop this

I didn't really care about v1/v2, but I don't remember if v3.0 was
something used in wild or not.

-- 
With best wishes
Dmitry
