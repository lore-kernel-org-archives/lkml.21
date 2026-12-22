Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797951215;
	b=Yhya4w6OyeAYPCGy3KcuRYHIm0mXE71unpY79CuLdwMSJbT/CE+DFM+3Dl7GBXLC3BC0
	 iOAnqPz1u4u5KjUtSmZrB59qFUUxL+bihTJqgyOWXV3Hco43QmV9ENxQZHMja1TzFFZck
	 yLPAAi9r7WSOupiPoWr9jQ4X19oGki4aeWrCzO3aSQhtNyxHdckcrBU2cDAIvOsrcWFaI
	 kSzAdojkcDC1A6hKCI5uI4ZwtNmvAiOuWvKqqXh38b/H8Z1c5nF4m/JlAt6NQyhQZ3H7C
	 zOpJtaeRa4exVN69iar+UEBVtVnTAF/09Puaz+fyaM5X5ZSOST1036tJ80S+pw5jsyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797951215;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tuvlMJs6APm6eJWNh6dqYduwHHku7MR9K63QZGqdbnA=;
	b=NOcdIw9H0Io2wlH7DI/ZEo+c6QKOUKEYxmET/5iLGM1A7lcD7eWS2xoSryRtcmyMHbK0
	 QmNUzZv4pZbPBinkOk1bsq552lC836i9gzyfQI/hbjd2z0Fd7QhbavclblONXlWsXwG/V
	 BE+G8VUluT6jgwMpx3XqEoxZbOq4kN27jOUDNkfkJYQTogtOKPl1swEls4eO1eGpT3pbP
	 N1jOdmUzGkmCgnOgY+k2G4ehrzqOhLS7BFv80nytCB5hD40/PvLcTWuVAjMOzf84r8t4T
	 dYXcUx9JYIuR4CyVJV7PjVac/Yusi+9CIASE5PZOnF/1zzY5Yp5Ys35HZFpMA2DNmjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T50sZ8qK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAZ5YdHo;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B9C606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51B9C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T50sZ8qK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KAZ5YdHo
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELMr5705390
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:53:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tuvlMJs6APm6eJWNh6dqYduw
	HHku7MR9K63QZGqdbnA=; b=T50sZ8qK3ICdv2NttM3vSp4CpNFvvJszV8lEI6e5
	DitHt1F1bDN38LC/+iNDufkMaoWA6PpRDbLEP1QxGrvDMkyapQdHXfdCJLpQf2Sy
	c/AxwFhZNoeG0Qlly0o9/nlFkkGUWCZXIv4b6xJVbdO2yQ5+ccOr2SA2y5JQvg7D
	rgEVWIhYncyPCfjyoM7gAn6OusgEf1FFvg1uy/1osdAxHfBHgQkNS5AkFpB4ceOD
	gMZxwNbI7Abqaj88pyLKxIvk0+l6zWrZdKkRo4T9NrcIBW0waw5+c9eeLghBhYje
	KX0nSbE+cRiuFxsEurgJ2GwznyZ9QkxS/FdVhxE5dd0lBg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr0drpqn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:53:34 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-952cd9b0194so166668085a.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:53:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797951214; x=1798556014; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tuvlMJs6APm6eJWNh6dqYduwHHku7MR9K63QZGqdbnA=;
        b=KAZ5YdHoSJbbp13hCBrcud4/UJlBH2u8MYsWB2W1jCJ66eDhSkgp1v5mp/ALbEaXog
         MNAVe1lIY6iRIGmGd4Rjw1p0NYyEtB4eDO707MnIo9M6BvzT3OIQ5JBOeH2cyIxlfxmB
         R8OY+PwibYUjNH3vZH0sv29Ye7ySyadCP+aRZ7MSKo4o4HA3reGucXAjmSFM+D8hVXPB
         Q8R/joRyhg4SrxSnvPW+W9U7XNOMMz9untriOfjZ2BmCps/YLQDmXuw3HjxWpWEQL5fc
         tZQbHnMFSc0ikk9RvTck6Uz2AGGaTrEp7n+24oo4C70pSVKkznuVrdQkZ4PbfNHYFrz2
         BQLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797951214; x=1798556014;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tuvlMJs6APm6eJWNh6dqYduwHHku7MR9K63QZGqdbnA=;
        b=ZKCM8f3vCXo8Lat/9KlL02JlJx2dHwGUP24SgQXlyExaQcERYP6FVUmyhfXTc8UaFW
         S15e/ew6UXnGjcuBje+/vPnJERGXqSEOKxYtoGg30D65ScJ5HD11AVN4FAF9EtCdlqFe
         5QpuVeOVkEsfdBsD67G8zBmTj1h8N2o6u5JeWFv8VoGNfiz49Dd9LKGvDCdz37IKz2HQ
         6F53DFgoJEurnndDwiVUNOWIkhmF1rZu6DQnK1ThHQU8/DwqBLw2rpJVzDNrg69JU0ZW
         0ECW3LgoMBeiEhvwjOAd68S2cWXyFSeHZ18k3eP2FZH6LqgVnOND3puzSzE29AGRtVxC
         UvcQ==
X-Forwarded-Encrypted: i=1; AL+hErGgjsePOjDsyKFY1cFpwCgAXLmoI3jx8QFYTTH2rONNRDfkpmMG0ad7L5DSzeWBw4Dqeje5hQEeS8psHF8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHihDoxmH5LPj37qywbnE1AxKYz37bumb6ReCrMXqlkb3nyazTR
	M55eAg67nGsU2ZFnFewN8Kl/a5vvaJ8oA4JOpKgEUmgdkSYK+KC+Ta+AkO9gyDBMORsSxIsQCh+
	foD62U4F2o5CzwjQ2neKCYiz9fNxjZeAllvteQe968ZiO8jrFf9O6Wvk0DI+GIxzloH8=
X-Gm-Gg: AZFdTZezqgmcBgHBw5BMEWny9es1j5NZnFfZzy5UVsignvjnHD5MBA0XwWQq7lWGGiA
	03h2TQMRWAVTsvskazpxxnCsMMBHpI1I2M/rQcEdxS4mtvXxWBo7oZ3kbqsco4v/C/vHQ3w4dXP
	sZRyZMd5/HX7hTyVrGVcwyOmaNaHE3PUpV5W1zba8aPFOAy/i8O2eO9+7jDMyVNiEgQMVLzdioT
	u9tssAoNtRWIa0Yg2j42mq2jeAGVuapKQgDsP2RL/mqdg7x3YPl1UwdwfM6sCTVbgtHehAjcA9D
	qsqSqVz9yAzfH2+WxieXYiNLDrtP9zDtBXF+jF1VzqMGsrVJskz/6D7oYXxe55OK0s+cReZW/qe
	oVSDZ7uLr3c+5qM24ZgZtKFIgxYz4MAzQJIEGtXuwoIbx3qCCitTp9+VahtSsFs2eO5ZF4k9svE
	yY8NYna4I8/HQBzlF4G+EDZ7bTTBJ3GQ2qIkc9/iOupKdG9koDBiFdgWu4+u1zkgqfMUFeu9zu
X-Received: by 2002:a05:620a:400f:b0:94a:7a0f:e844 with SMTP id af79cd13be357-9562926436amr356091885a.1.1797951213637;
        Tue, 22 Dec 2026 06:53:33 -0800 (PST)
X-Received: by 2002:a05:620a:400f:b0:94a:7a0f:e844 with SMTP id af79cd13be357-9562926436amr356084885a.1.1797951213087;
        Tue, 22 Dec 2026 06:53:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm26247811fa.16.2026.12.22.06.53.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:53:31 -0800 (PST)
Date: Tue, 22 Dec 2026 16:53:30 +0200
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
Subject: Re: [PATCH v2 7/8] arm64: dts: qcom: qcm6490-fairphone-fp5: Add
 Pixelworks PX8618 bridge
Message-ID: <hjn2pom3t2vw2tz54y5tdu7bozft7ixfrsaiqtibwbi3v2qjus@pbynwr3j2xco>
References: <20261222-px8618-v2-0-5b8052d07339@fairphone.com>
 <20261222-px8618-v2-7-5b8052d07339@fairphone.com>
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
In-Reply-To: <20261222-px8618-v2-7-5b8052d07339@fairphone.com>
X-Proofpoint-GUID: qnq8VXOobR8PDKwALoGbbHLrCCFcQ0IK
X-Authority-Analysis: v=2.4 cv=Lq0HWXdc c=1 sm=1 tr=0 ts=6b2a8eee cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=6H0WHjuAAAAA:8
 a=EUspDBNiAAAA:8 a=09Yf6ZCghIuzbm9d4P8A:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-ORIG-GUID: qnq8VXOobR8PDKwALoGbbHLrCCFcQ0IK
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX/gdnob8S4A6q
 Z/AqKsCMIrf+nNlR5AogE3yggTu8Xnl1vHwktlojBxHoRnuVNcAgEhaK/t1HTRwFUXhAUZcZX+J
 XGa5d28iqjAgGCCrKouhxVIpcYXa07k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0MyBTYWx0ZWRfX48tD121Dycxt
 ntJPiaFZKP5ixMvWHS7QLIGTCx28x1q5W0LYssEM5ocUKyOv/vYHqIo/SItQVeXWRyIVVYSJFT/
 9++j8CZ17WiZpCUP7R4UOM3yZF41hBlSTpzqc80ehPGZoaXDMjZx0OpJxEt1Zv0C42+ZUSPvjfS
 +CypjZWIYw0reQnGPudU6SE3pHMktBnZr21d2xPLd7txtyKHib181ntJWv0UoM9HZS4+z0Ut9tT
 doLkpLYPYFHojTrxhwEZxy2NvZP0Iw2qT6OyBCw1Wbr1nUeteYyrrAa9y70vej0AB6wnFO7CDV5
 oC+qmLIoDzHk6b3FYss4pJYH3KTbU4faBiU0lAPXEzxzoisjW5Z1lWseZWjzo5lLbNtzYjbRBZ5
 91S2FNBtN3Hl17Pqv8rTzfN31ujbe54KWpPqZr8hvDRXt4yDbW+4o+TBU6yQ/9Jd+ouiAK9XnYf
 5/4GMWR+xwPWBF1MtZQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0
 lowpriorityscore=0 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220043

On Tue, Dec 22, 2026 at 03:32:22PM +0100, Luca Weiss wrote:
> Add the required regulator-fixed node, enable the PMK8350 clkdiv clock
> and hook up the Pixelworks PX8618 bridge, which sits between the SoC
> and the display panel.
> 
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---
>  arch/arm64/boot/dts/qcom/qcm6490-fairphone-fp5.dts | 103 ++++++++++++++++++++-
>  1 file changed, 100 insertions(+), 3 deletions(-)

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
