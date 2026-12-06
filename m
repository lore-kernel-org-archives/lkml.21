Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796555683;
	b=Cv1A56vEnkF5hnzUrrbZIVmSOyaW2xbo3NX2JnnUKlCDZk+BtxwQ1VvQwMQQhenWmcZM
	 irKFQ/O7MoKx25K6ifBscSAU/3bNb2HvzzDKAyksgtlQnNK7xTv4OiSSC4RFCc4XBnrTK
	 0fr4JR3IcqrGZorTyEZxpUUVsQw8sd1MK8BZZWm6xqBXBnLKu5fdipKPbp3Y7bc3/hTzU
	 DVSJL+R64RuTI+QLDDpKB76gC5bpWWiGtVlc9dYJe+6lruS70D6WgOxZ4GIxRZUkjpp78
	 0wvihDbKLiqoLWYxT07wnhK4lok/xG54nucC6cIS02e2vGNF0/vQ9wQHylZUD9okJZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796555683;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=XcK61PRmVs7cp0k2nqDaL8A8gKDnFL8/wyKAOutJYEY=;
	b=PjhANHmwUTB2imkf5/jZh/POWlLqmD/hHqTrwtpC9JTcCwAJIU16Nq/8xgUEqb3pn5yh
	 bIA9bDDO9w1vUaUhJ8yPsbnu6fD0mh5tBNBycfsbRgvhXoHL7/iZz1kbA5YKS8tQJHzzL
	 84hTDPSzt+ETuCqLUCDx/O25rUSs/owHxVDIV7I3AKMdd4FX8V1/H+F1sd/wU3oVzEDbW
	 OyLen6byw/CutZabf5nNONvaShnLhiNZcv+BDssY135rJXV7uvNp8rvgzFCn+KgAA+PaZ
	 ibE3Ay1OZUnvRpCv7L71AGyBBOQn5U5Ykd08vfJagSgWGDHu/Tq0hBwfOo9L7n1b8gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ia94itdB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avYjlFAM;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 570AF606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 570AF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ia94itdB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=avYjlFAM
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6ALEwS1937422
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 11:14:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=XcK61PRmVs7cp0k2nqDaL8A8
	gKDnFL8/wyKAOutJYEY=; b=Ia94itdBYJYn4N4imcpufM7fzR41YFfZULRBRcNT
	tFjzXYfiAxcnf2jDyzxLPWVzCVDMLik62aet9Iknma6VI2LvNJeDL/k0PWiEUaF8
	vOpozJqvQHDkl6m9WOqOAjc9M3Bs4iz56BaA1yq4h+AQF8zWSJkM1v0SHjVfdp0/
	zYksbJLab1xc6kTMYodN19WpT8AZmtmz83PthnDuP/LMtpJIvrFejv6AZiodmazD
	ZXVDd1bDliiNdFjog/rWQas6QhE0V+v/4vGVhfml+IRO113quXcDw4NbOKhwRO+E
	jmheHRr7xTuQKoTXrX7MBH2sRmz99IYgM14PD+nfasxV5w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr3axu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:14:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949dc497896so258091385a.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 03:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796555680; x=1797160480; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XcK61PRmVs7cp0k2nqDaL8A8gKDnFL8/wyKAOutJYEY=;
        b=avYjlFAMesORzLv20HOWoLU/U93eCWQB+LtO/HWKWmyJYK/LPcJPxeghkwa/USXJga
         5knPqe84hrRsCB6o6AxKK4NvlXweiI/1i9F3yo9CQemom4UyvhWXncXZ5SPGpd7H3OxG
         SCmMyMqh18taAXU+Py367OCilcm0nDOxdSBTk4nzxs4gkCw2j75p3smv5A4qIt7NSmq1
         fpEk+Cn3sKHF1CR9C6t+gNwZsBEkKbJE+ex2HbHik2vFpP0zoYlrgahcVPkKa78o40QM
         VrJlUkCcVm7iGjWHmxzjBCuBo6fYxzYgiilOHTTDNoLTQK8KledcHdkschrIXRTmBTQh
         QRMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796555680; x=1797160480;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XcK61PRmVs7cp0k2nqDaL8A8gKDnFL8/wyKAOutJYEY=;
        b=RU7qar3qPcod+LUuemsLlKv/H3XzcQ59Zt0UtaGjcJCGkCo8BhUf63bgTn3JWKxI5x
         hIWd9DGRfvQMrrNKdr8SXBqM6Gus6I5vDJme5PC4QuZZSQ8Pgck9cREQpUmRPE8+ZdZ/
         o/0LLPbm/Z/Gjo41Q8KnD8+UmiAXvjbj1CSZYdC8s4Px3cRdbfcrNN7J9uJl+9QXV2ks
         5Dez0kyUFzYyWHZBYQZWaFZG/LyLgulxvufHBjwOJbdybTjuHFIzTUfQMTO9dST+mbPQ
         AKm+LGWNllZLaJjeBc5Ic2WJjy7bkU7AmM9LVmoMOT824AaQIhAGsteL0dwR9/K/h3ID
         z50g==
X-Forwarded-Encrypted: i=1; AL+hErHrXERZs2gYG03RhE92hzoLgkB895folyXFd5jLNwX/6Fiv9Wp2SWSQF0OY2sIOgtlwCeVBG1u4XBqnarE=@vger.kernel.org
X-Gm-Message-State: APuU4Z+MA1E2QRtgpT55/kr5+8/+auTKlNAYyKkP8z1Vbanr9cdgWrL7
	jd+2RtemEoG25jIetR+tGkPSyYPNNIelN34ROTjXxIaW2/g+bDFJ5dGp3wTkPSNX/PJR3XdS+ry
	hJ5gohhqgcwro943/YcZ01nFIDlvSIpc/A+40dI7oDgwchEe4f2SrqARX0+2WSPdiZJ4=
X-Gm-Gg: AZFdTZdzC+B5jbCOXC2ypviNODopyLsVcTdc5ZGMObeoBeU0C5NOkohTzrMEwM9oO3D
	CufM6q2eEca9py1hAJKtwN/frXbieA4jdMIuNDuFmLuaTf+CwyG5cglcO7wFPv5jzduSPJS87Nj
	FSVPtiYb5gi4+QsbneuHUdVxUHKQoNysDlIC9YlgETxC5YFGoA3jaKT6C3CUGbE4TncAYMuVJYm
	q4vRzbDB2CeigC187g779Btvu7i+3HRgqaJucyh94+FlpnPQHEHgItfWSykbmiv7q8MHQyWc00X
	w4nZ0eaE/R5HaOkZkDyaxzkZ76VFdg06Xs5bJihlmk2Ai+vQFuMOrwZM85lfHiNsLNfdkw/l7ii
	/qU9XfMGTErAa1Q4t+7IycgW25JuNpX8e+2/kFIVZZ4Io2o6gY0d3nIkf1unaUdiouSUFVd8LSk
	QCSS1FWF+KtLinV2I3ZKP0/TP09aFnfr8p/FGbR8V/uYxjjl+llTFl4jxVcZ73
X-Received: by 2002:a05:620a:370f:b0:93f:228c:52fc with SMTP id af79cd13be357-94a82ddabadmr1103676185a.58.1796555680523;
        Sun, 06 Dec 2026 03:14:40 -0800 (PST)
X-Received: by 2002:a05:620a:370f:b0:93f:228c:52fc with SMTP id af79cd13be357-94a82ddabadmr1103672585a.58.1796555680016;
        Sun, 06 Dec 2026 03:14:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa637dsm2168831e87.75.2026.12.06.03.14.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:14:37 -0800 (PST)
Date: Sun, 6 Dec 2026 13:14:34 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Ishu Brar <patches@brar.si>
Cc: krzk@kernel.org, robin.clark@oss.qualcomm.com, lumag@kernel.org,
        abhinav.kumar@linux.dev, jesszhan0024@gmail.com, sean@poorly.run,
        marijn.suijten@somainline.org, airlied@gmail.com, simona@ffwll.ch,
        maarten.lankhorst@linux.intel.com, mripard@kernel.org,
        tzimmermann@suse.de, robh@kernel.org, krzk+dt@kernel.org,
        conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 4/6] dt-bindings: display/msm: Add SM7250 MDSS
Message-ID: <2nkajkwoccmbisjgpxzivsa3wmnhvuzec2ugjjcopx6cu3ngnh@l4ueysk74azj>
References: <20261113-dpu-sm7250-v3-0-30bdec59d204@brar.si>
 <20261113-dpu-sm7250-v3-4-30bdec59d204@brar.si>
 <010601a1d9c69050-ccbf5313-4751-4845-9ced-1076e0a55e3d-000000@ap-northeast-1.amazonses.com>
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
In-Reply-To: <010601a1d9c69050-ccbf5313-4751-4845-9ced-1076e0a55e3d-000000@ap-northeast-1.amazonses.com>
X-Proofpoint-ORIG-GUID: WXgKkHSLKMBt2ZEXC13AsY-FlgoEiGa7
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b1543a1 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=VWk5luo3V2JT8K_T6cIA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX2cM50rRhIiTf
 PSlC2dI7y4OHEN595XyxakjL5JhAeFTSJwleMstRPIWwwpKU44qIyfUUz6/P00dSyuRq2+aiY8n
 II/1RmJ9BKpbKC4Qo+T0kn0kCExLaj5wFSl7V8TI8E/BeetzR+mTLbQGqSL93FQELsVrv9MC4Gr
 8MhF0ZNBHlGpbo0Sc8QfFuY9+GYFYSCQrnxhYI/04bej4lOTaSKqck+aDdamehyU7sQ9uPNeeGA
 QFsrqGN+/+hBy/sxXyf6t0+N8h1X/14FvkHOcpFdJJlM932T5NBMSGXr73mypPu39VBWNcNKasm
 uAlirEtpFiJv4ywbrpeYX/irA2IF0KJPkPrF3g4F51nr7gYXvaLzu4WP1g4J4FR0IZBXx9B8n0C
 plUS5sah9xYXH2Y0F43ncYGk5LrRbKOTNMCAhZbRZcTmnK/U4vKPbvC+zuhbChk53ARZRdTaW82
 iIWDomgOK5pXm7eIJOQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfXy9xxC3zTbjuF
 50H1B65ORtHLGP3vNzGfTxhqmoekiepA/xG0jsyRiwhqSbNlkzRtVpBSPS1wlN9gwqQoC1gGMPG
 eUuij+hlSEco42bWOuLB1691C0Sglqs=
X-Proofpoint-GUID: WXgKkHSLKMBt2ZEXC13AsY-FlgoEiGa7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060035

On Sat, Nov 14, 2026 at 11:17:11AM +0000, Ishu Brar wrote:
> Hi Krzysztof,
> 
> I forgot to carry your Reviewed-by from v2 [1]. Both dsi0_out and
> dsi1_out endpoints are fixed in v3 as you asked, and the tag is in my
> tree for the next revision. Sorry for the noise.
> 
> [1] https://lore.kernel.org/all/20261112-gifted-feathered-ermine-443bae@quoll/

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com> #from v2

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
