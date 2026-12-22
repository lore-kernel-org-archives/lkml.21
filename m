Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797950746;
	b=EYqBYN68gfB8CJLnEc5T+n8ymr7lCIPXd60vQiw/sZAu4NXZ9RzjudCb3WmMEllOVaSj
	 oi2qYskxMuJGOmG2uR1FDy3jjxzXpuoDjFCqlwiaTqvIV3Z++4Kt2W7H/1itEdpLzGOP8
	 mn5ATce3IQpfQW+gPQTCVL0q/SoDwBVzBM0owwt4tWxke5zV+p6T/ajdRTHi81vFFTVhZ
	 XDdWYXUDA1IknB5EFJH0CUPgtbKb9VtOZE3a7P3k5wtQZRcPQBdxSJLikvFfr5cJxRRJJ
	 d/6u/ALmemZh5jpBMbPA00Fc0vVdhq1XnD9JL+NU7mI/3vkwiFYZzy3xXCB7dj6sXlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797950746;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=LtZvMTaAH1w1Yzr94NiTasUXAxOp49LWoH0evL8B3fs=;
	b=i7Tgenlx5HN+Wu2MrOga8tmDQoa4Lx7HM/leAZuNOMBe63wL7NIIyACSvKsmfZVc3zCj
	 M58luno1im4Qs7ng1swfyeyWADDcpyV/i2zx1KoqZAc1uYZ+j4vrzOUk9L/QGI7dPQ7aO
	 MwBIIBqtPPv6zVW9WOfPsEnrJKNHpeWE2qTTpOdW/cVBbmxbnC0IN5/EqnP/NDJjoDhFI
	 PK42+Y5bO9yZ+Gn2Tbj5v08g+TGwmloLhXZO1FjSiHq253l24XEOXq26DBVj/xb6m1ZPe
	 Ezm3uXgnTx4wvuRckIHgJ8r8v0K5RS1nFK5GcaCWNJ+h7QrlVoykP+FkEXfxXs1IfTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dSKajSAk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NdwiJF4G;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 550F3606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:45:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 550F3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dSKajSAk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NdwiJF4G
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELPqL2665027
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:45:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LtZvMTaAH1w1Yzr94NiTasUX
	AxOp49LWoH0evL8B3fs=; b=dSKajSAkE1yV3ZncSKDw4OSABYyFLQmmoBAitG1v
	yXd2yTMhOD0TepKeDCRZQXSyF/Zw1UVmWJA+5wdU1SOBpgRWT+Eg9dGANm6qXBah
	hFa9nwdSxhTBiorBLLlXtNbq2a/5d+XECeoSaEYELyzpDRYZkz5RQpQnpWuP7S/1
	atcVZg104bOPVceGytga4zQkihyv304n5LqGSWCsT9ZBP6Vr9ZnLaRrtq7BBAvoq
	ufsT8gACd20dcq03j+ekQ1S5EwC5/gnC4Nkw+CzSLfQJgFeH8m+Hg84hW9AwzLvr
	5CBwFd6cCdUM8WrkgiZVsvVZAeb8Jd8+u/rlwAXTthc4Gw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr308mr3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:45:44 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d322fbso126023685a.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:45:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797950743; x=1798555543; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LtZvMTaAH1w1Yzr94NiTasUXAxOp49LWoH0evL8B3fs=;
        b=NdwiJF4G6FkShfiIAX4vr1urHZxiT+59SGnRWXn4b9EUbQfbqkWBJomByu9PVqEHR9
         zNaDWONPNU40TShrGCQaF8NyclMH5TNVwVYFV8qVZszRlFJoYqj7kZuJPsCawgXRbzOU
         +xLgSxhDIY+U5d+3uEjq5/ZeD1YRvj9dCxQU9ztcA2rEwTXJkJua5tzwc+QFs1WaBqnk
         Tg6AtAqmw+cpm+MsLx5sptxzvJLx9dt9jhY/4+nVFlu4r5MdEuv2AWngtQQ4AXmL8TTx
         mCr88pBTJp5V4Li7tcYRqPDun/K/Nyob0jHY9eOtmno1UGyvoA+Yei8yJvPhnN0fUH9Y
         zKbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797950743; x=1798555543;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LtZvMTaAH1w1Yzr94NiTasUXAxOp49LWoH0evL8B3fs=;
        b=DZ85j5saZJPDQihSxKEHcNowHCCHLRqs8FZ48M5x8tKQAO9iSYmCxc4G/si/PZcwXE
         OBzyJ7iBow6CHfgMTip19QFOEDeNRGdjZr7EndRfwAuzX7LyP0RuUd+gHZ1YtsXif9HI
         fungFT7n+AvzYOhPGfsuozjz281hVH8fdrxFZ6CNf7gcBHTc4qWqMMujlVmZqmxKJQ/P
         PxvvuVcIuNC7zlFx2YDZxne1Xu+fqdp/i2ZI1KDbMDslcZ9e6gQtGp+bkMk2FFad9QDT
         9zadH/HW5zrG9xMi/4dFOwMIQsD1z5Lp3iy9d8IXHob22BpCkI3EXKUd4IttlDiaxd2m
         tq3A==
X-Forwarded-Encrypted: i=1; AL+hErFkH/jPz+KHxDFpR8czcR4NMhxoIlIhMgDTbCCWjgGnczuPlVfb8F3Wz9KqHh37UFdzhvJlbdJLpgjsb4I=@vger.kernel.org
X-Gm-Message-State: AB4q+uETQc0m9KBx2EyKcwUDPSdmKNrMy4lK50JH17rAUY6gxoZuWOgN
	DVmY6tR7RawboGBKwfQaPcV4S/zxURc71jM4SdY7qKgpbXf08iPLLm16/XqnQAFSJbu/OC9oEha
	8ZE4nNyJ95vj3zOZrnqclo0nF5z+atSiEHpBOd0vB3Zt7Ds4AvipHGnSNLk33lPVWSbQ=
X-Gm-Gg: AZFdTZdEpbaxh1so+Snr0fpOyYbXgl6c8fimIqYgIsO31/YlCLzoHwGoaugD+YO5ExR
	HvXzodsy1qT2qiY8VkLfUX+PGRH+bey4tFZrcSKZcxdHjcV5vTUy00ZzuXl0uogkPMsvog43PJN
	mB6TxhawBEbi6KW6ACqVlItVsrhU+k1Z04Hg8GjLbjxqh5/AeQUHpSRrQVPppQCYxfyL96Y41L3
	xJPKuB6YJ2LvpL2aruKfOjm9v3WPUblzO7trirbfQSxwiMQgr2GAGiM8dq/Gvtahugg7pRuJTMV
	z2DFRYDcRXlB+Lsqql8f7MMk8zTs/moIW30cNu7aGOMM87Lvf6iTYY+K5scyr3uDc8XO2jAeIBD
	K2K9E29ZaMOdELj6yAmwLKiLQz/IiCIU3pqJ0kt8u59t8Maq4r+zxJfKlsKkhqdoOwbwPhgqshW
	3fjMwYSGwmH9GJWGzAGPcMvVDtwnW360vWq1XmJKdxw31/KEM/H6iPR5auTIFid+LGqRSTvDkR
X-Received: by 2002:a05:620a:1a23:b0:952:3d23:56dc with SMTP id af79cd13be357-9562b268fcemr424300385a.14.1797950743523;
        Tue, 22 Dec 2026 06:45:43 -0800 (PST)
X-Received: by 2002:a05:620a:1a23:b0:952:3d23:56dc with SMTP id af79cd13be357-9562b268fcemr424291185a.14.1797950742986;
        Tue, 22 Dec 2026 06:45:42 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a5b6sm2105501e87.73.2026.12.22.06.45.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:45:41 -0800 (PST)
Date: Tue, 22 Dec 2026 16:45:39 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Luca Weiss <luca.weiss@fairphone.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 2/8] arm64: dts: qcom: pmk8350: Add clkdiv node
Message-ID: <jv5lreg3r2t33uw35aneojnid6vuh4hmtwz7hp6ekpyqfm6td4@jvz7oc76zdp2>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-2-5b8052d07339@fairphone.com>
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
In-Reply-To: <20261222-px8618-v2-2-5b8052d07339@fairphone.com>
X-Proofpoint-ORIG-GUID: L7vMwQLnXoJDb90WaduXYYsWZ2jJqi_N
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MiBTYWx0ZWRfX8IR1hylFHYjn
 /BvZprL8t/uBs1ViUGG4iFNPDrbwl0q3XdxCeygussPnMnTxUDFqdRCY7MUyngcXcpN6d/34o/8
 sIg9N05wLuz3OqdtC36aswNOmcDneG0=
X-Proofpoint-GUID: L7vMwQLnXoJDb90WaduXYYsWZ2jJqi_N
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MiBTYWx0ZWRfX5TV4RKSvCtjr
 /N7i3D2jTxdu6rVYHVvFGOjPlaUDYvL2WfnTW5vWdPuSp6XjmO/mM/8agm/lfaeu+l5phoRghI1
 aZWV5GPUw+6OtVv4sQWKnFLp1swOrq1emgVKsLQMcHBXxaeefdtqkGTzH1/7jCnRIcDEtLtoEm/
 e+Y6x9DC27OBVK8oI9XVaZzi6krc36odBMCIm/XXHZxcRjoE4skowGCU12IV4FOmfQ7C7lx31my
 qjuIyQBjJLZVmcbNZaT/8PKaPu6qyIn4WEwzC1EIaMlSLVwXGwDzly0L4cqCsL9GPKoQ2eeFQnK
 wxDcMzvijq8iDavAWTPd3Yf1JQ4zazXFCSbPfa4cJJ8h85enXNC5vhau0bs2FOCAQNvTFBCEknH
 ru2p70+zu9I1NkoTTJH1cSvk8CSG3AE3XSvbY8lJBR/AOmXmxESVy8BmiJUVMCId6rau6R5E+8U
 yfR0cU7cabY81Nj1ZXg==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2a8d18 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=6H0WHjuAAAAA:8
 a=EUspDBNiAAAA:8 a=V7AilBcXzoWRsOkWEVQA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220042

On Tue, Dec 22, 2026 at 03:32:17PM +0100, Luca Weiss wrote:
> Add a node for the DIV_CLK1 block found on the PMK8350. This clock
> output can be muxed on GPIO_01 (special function 1) or GPIO_03 (special
> function 2).
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/pmk8350.dtsi | 12 ++++++++++++
>  1 file changed, 12 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
