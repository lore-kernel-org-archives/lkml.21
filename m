Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336557;
	b=1k1f4f72gMIRz+OG66Mi2SRj1Zf2uqDEwNgFPXbqeBZoGOO4I9RUTptAIieUqVtw2zW8
	 GrBAeDDw44VuNGdUC5fyGDZjnBInjFDzA/TtGIL0A59Un9t8IS5HlBReb9Hk0p3M1UqEa
	 IfXHRtEIiYZQS1DAAHfW2TWwFu7gVwVmuCqZWoUbCu2NlUM1G1KZQ1ZQcox3Cp9ZSBn+/
	 aaH4cH+13TFH9vTHHoCIzH5RuDklNNNsIsuVD0+o2EZVmcWlmdRZNLNIwLe2GGyVJc+o2
	 xg5nn5tQRjGwtjdn6uiOjx0sFRf3O9M2yu85eklr4NC2vFF9eY7bYAyWU1bc6yqBUVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336557;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZGjKb+lqdHe/NxGWFIkW2HaHenNGTEIVmbtEIZBn/tk=;
	b=ocFDfUzwhPR2KDg0J0zHxLifqbHESlsprQOT6sto/jWX11gTmRfvKjP8SVKauX0Oc9bA
	 PtZJT5vps3cliqjdvmKyV2UQr4yC6y72whJIvY/aZtWY+xmII7tPSXrF0stn4b2g2rn/b
	 fXOMJ4glKihBjUufn5ngC+H7ER0A9WZP0sudcJEl8rKBt0BYXpXYttNlJWUI7fcycTaKL
	 2HMMW/6Mmsl9AVuTDVUpJu58l0q8Iro0YZWRnz+fYyokR/49qt4YpX55vn2IH0+/Th9yL
	 KNPM3GS0OZFwo7ByXVoBri/UkMTF82XG1b+EZ0mgLpxEvSwTznJk/iV7K94PHX24Vkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="f7/s1vmb";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmyV8kRA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14A19606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:55:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14A19606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f7/s1vmb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WmyV8kRA
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR0lVk4924228
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:55:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=ZGjKb+lqdHe/NxGWFIkW2HaH
	enNGTEIVmbtEIZBn/tk=; b=f7/s1vmboHJhTjGYgdU9BzQNFmmeGdJoTf9XVHho
	VwlEOWr6gHMgsLtSHOVks+pygrbCHpCXsokQ4TU7MMrkQmjufDIQVzkxzpxVUxnx
	N40VOHV/LOeIISU7iAN+oSpJxiWhs1Dd6hOC5o9kNA6Ex6Kzlnj4EzCFUD+r5hlk
	WkLA5zWJZ454yGovGtTZD0VywqvwJee2qe+rrpWGGWWwrauAy8tI8sNZNuXeIQYR
	QM67/nF8BAlvZcxGubvvIdFqkuuvAMzxeXzB0H3Ryx83Yw0iZ+w8GbRnfPPvRdXe
	YJbIdvXP360kDHLKtBI9ndvQk2T05Z5b0tJjobMN4x4czg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp1wwb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:55:54 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9531f865af0so816572285a.2
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 17:55:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798336554; x=1798941354; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZGjKb+lqdHe/NxGWFIkW2HaHenNGTEIVmbtEIZBn/tk=;
        b=WmyV8kRAb8FCjfyY53BiwvPMTmgBigK9pAbPJgNMxdJP2IyQtr8iJN7beLglL3xOEI
         bbxNcRIxe7mtD4o4LLNuC/7IIyEzcxy8adiQFpXOiWGnXPXpERzje0cy3h0nbfOsAAii
         /pbFgkyFOXtp/Y2K+HSEgtDquxbmMUZKW/HDcm6xMkXyW2Im4+pXb+YhRDiD/lyV4Fc1
         OUn7HYG45ovnlSmwuVOAEG0t+sQGwDrOstYG5M3cxsaoxQy+w4vy6s3cFkMKPKZjES0g
         UOAgKuZ/OhZb+RPD5c3k9FmxnoaSbEg85GcPo+JnBFGZkHixhzC5+F/jwz8SLkCumlpZ
         l8ZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798336554; x=1798941354;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZGjKb+lqdHe/NxGWFIkW2HaHenNGTEIVmbtEIZBn/tk=;
        b=Xk0fpyrZXGr8dj753szBn/GRaLNhIlcM8bZEqYIs99z/ZfosQ6HrWO2Wsl4Y2hH8SJ
         wjleI+CIZ9AMJ7/ZmYMLtbO+3us2nih3a8afaiWiL0zOZJhLKPvhS25DBiooES/cLw2D
         lLNzm7LkX8UzOWU6mgGhtceM/YHSWHmm1Etwh4UFJtNakPNbwyaWG27Puy+R2nlIdW9Z
         IJE+mpKBQRcgiy7lHREXlnaMVoZiDHmJWvDibnChDg0feWaPNHvF3lj4M65XVTM7mZbM
         PXSfJU7TVPkq00fmWPSBuvMaMnhVijfnT40NpJCmmzmgJo0Y6U+nKCz0+NYzWr5o1y7z
         z/UQ==
X-Forwarded-Encrypted: i=1; AL+hErFetj17AVjvqD1ptAn8HHY2q6/0Fcah+Sebt8DqXuJOM7FRgtDcFBBWWJCyGWIAmRKqte8XM/sK7FK2hgI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8PqXZOne8TOZXG3sqyWgfq+yoVdvkp2AmarPX9HZgIgSrsMuR
	sgRiT6xJPCaDn1TIQbWzZDXR2AVhFpP/9m416iXLadHUt8gYwomALkkhpKgpebWDKe5w6CpMzlH
	VhXD10jDTCohIxV39l/ffvhRE8WB0i7OZRpepcBhfsZQ4v8CnuyF2ce7VwtQuk0y3OWU=
X-Gm-Gg: AZFdTZf7hI4XoW/OWxNxjesEGcc9dyD3u4Kx0YAJSA7kE0fj8VaMJC9Tn2H+1gyXgPO
	rMMI/35C01fYds3mKN2EUXg6ZHlv/qM13sOwprFSeCrToIhFpKaJfa6oQyD3gUJ+2aetDmZBZiJ
	/4btmUxLMKWJ0FVj7QxG5FliDBMjViJKggY18NEJQeK7UE+tokn6gEBga2lOremgMEPtafV6YV5
	BpWfCKMhdosqk7sliCQblQtFGJVG11AZSjmZCE2jEWXpc7chtHuIrrkoYU2tAxbygkPYk0Ai6RR
	lxntQE9aHEZITw9tdumj/Qnq3GVx85LFdLDhg88wfUGviNtQnxPR+6eairWAwjAXMVWyVVb0Nu9
	LYRwuXC/29bxHQzMzqCFUmySOrPcpva1DaZN9l6bWNlEDIM6eNwsBBrUUPsw8cihPEHawFyCbHh
	klgGMYuKJ0+dQ/gh1SJZvzR1bgs4OR4ara7QJoiABUs7Eayn6CPlw55d3quvL/1aRUCM4k6XAD
X-Received: by 2002:a05:620a:a404:20b0:949:6193:acc5 with SMTP id af79cd13be357-9562b93e360mr1959128685a.74.1798336554143;
        Sat, 26 Dec 2026 17:55:54 -0800 (PST)
X-Received: by 2002:a05:620a:a404:20b0:949:6193:acc5 with SMTP id af79cd13be357-9562b93e360mr1959126485a.74.1798336553618;
        Sat, 26 Dec 2026 17:55:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e8d6842sm4395287e87.6.2026.12.26.17.55.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 17:55:52 -0800 (PST)
Date: Sun, 27 Dec 2026 03:55:49 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v4 4/6] arm64: dts: qcom: sm8150-hdk: fix FSA4480 address
Message-ID: <zrqlip7em7ey7hv2kt77f2x2hvdcegmsv6whwwa4jcqbxsya2v@qq75llsanjlu>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
 <20261219-sm8150-display-card-v4-4-693ea967f968@oss.qualcomm.com>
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
In-Reply-To: <20261219-sm8150-display-card-v4-4-693ea967f968@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: 5OxS8I-fUutM-Gc4D2mk7j1U86-RE1W7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAwNyBTYWx0ZWRfX2cCSEFQMAs49
 zwgOnITJi1wIc1AaoxbPxy8dIPSk18vo+K0f1oi7o/ETexmGWgLk/AXnBeuyuyptu2UQDwoYSsd
 aRX/GgPYdEcxt52yXBetJNOAmwtQm04f+i95KPzx4w5w7tNRFRFkGr0rJBFpZoqUl2WaENIWMXZ
 MiBje63AjZU0+K63/vWHYnY0xcRUGxs/phR1MVfbyoiWMq6Pv8FeRolTShyIHkMKgtqRwTCvPiB
 /ZuEBtT1iZxVr+8UsugvKXPgQAyfyhR7kNkC7qUh/eO1MdQZVCzSfoQ0MfXs7FiS41gUrPBG0JS
 1Gj8KqnAPfHv2wD0BeXCewC9vaKA6PHwXCxKi01ZXxpIcfA7xgJ8bLU1Jq55q/i5bTvq2rHoGp0
 eHdQkcH4mfOeHGHVEtagXBgfT3TBvfqEs8N24saVPS1ja+g9Bs47klf0Facm5YO2hpK1kMXUIYH
 z/4a1g4XBq+wty1yM2A==
X-Proofpoint-GUID: 5OxS8I-fUutM-Gc4D2mk7j1U86-RE1W7
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b30702a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=VwQbUJbxAAAA:8 a=7xGhp1MdaaFubPLcB6IA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAwNyBTYWx0ZWRfX2bdZjmeYbq00
 K3F2PnaVreiJ+gtrKw+nlMz6Cve77nZBbioTslKIFvxQv8Y1lmItHD40IIRKGqqpkajZPzTWlAl
 PqzIguM3NXbnf/+lBfMiIwGcTg1AYM8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270007

On Sat, Dec 19, 2026 at 01:13:00PM +0200, Dmitry Baryshkov wrote:
> The FSA4480 on the SM8150 HDK responds at 0x43 rather than 0x42. With
> the wrong address the mux driver fails to probe, the Type-C controller
> and the DisplayPort controller keep waiting for it and the display
> subsystem never binds.
> 
> Fixes: ba712fd55c7b ("arm64: dts: qcom: sm8150-hdk: enable DisplayPort and USB-C altmode")
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/sm8150-hdk.dts | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 

FWIW:

Cc: stable@vger.kernel.org

-- 
With best wishes
Dmitry
