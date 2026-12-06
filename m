Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796553031;
	b=2mliIkzYE6i6iOornSJUCmocphIgzAs6l5mZaNNnalFdwaqNXSOARrAWNwO1ojIOI7yW
	 ws6Awhyf01ug+U4jIbr6MtbnYM0yNJjzNnzhyzByr6auOzECdPFdticolSneTVpZfevus
	 5QIEgId+00DIDZ1+uyw9rbuOxcQuby14cELXkabTtGWto5ZuskmNxPuIVcWCvnvorzrsa
	 nGuUerNR324OdhIHnvc/lX2v05drEoELwCiIyumE8h61EUvCdtaYlqhGwmtBPt0mMFr2w
	 nW04FT0khj9HSDiOqA3HcOGKjUYBxBsg44Ye2mX8F8DDAqPFwALEMyqbU2f/2OsRFhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796553031;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rpxxXTMawyuY828e2L5/Sx5THGcu4XuPmyg28YLUviM=;
	b=lySiuRDVqJVJIOuM20cYW6sM+aTbJidO0qTDW7QU/M02v0smUFZYIwtzbCztOr5hdleB
	 sfitGMyH+71UiOE7d00QLt9PGfU0XQ4iYOraWr6c5CGxodOKJEYUB0JKddaSc40oyCT/e
	 HZqvbzsApjLxmohnoUxUtSGQCEtv1k+pTSqvHBQ+2dt3csy0Av2KOmW/hWP7PdgCjfXSN
	 ClMyH+WWDKd3FAGbFBkhD77wACdYvmUm7CckPzoGXz5mgWBI+PYh8Te2lQtq9vtesaezr
	 8qEVAObn8OsUVKAPLSdtMlIGqlACN3k7Ab9HwWuz2/zbpxfA9/4Bmi6J4wHZRDQBQvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9uS2Fo3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lw2hSxUC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E931606A322
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:30:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E931606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C9uS2Fo3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Lw2hSxUC
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AL8tY1175786
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 10:30:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=rpxxXTMawyuY828e2L5/Sx5T
	HGcu4XuPmyg28YLUviM=; b=C9uS2Fo3Gs1mppA7ElM8kdG51T1BRbRIxaGtRLeY
	2TLoOPlYzHT0phN0mbP8XfT9fEf8mn3/dKptiIKyez2JrJ14qlAjv9mXFhGS4TM+
	1HpSO+XRa9V8GeNSeJJEYa/8yISRLvnKwDpKw+shaZOG4mWW8XHyLvhcblsgMe+Z
	5T0NDdAOmvjhrZrf2gzuhnFhefRjkTDawXN9onAZezlAAh/vn4Q2aOLUhNjmXkSW
	+7tHPJ4+nCNG3NExsVGSUESeUg85UG0gMiwNvCq1Go/CCnCsXTn+JXd0TpabU4H/
	icgUnxK+TJR328oTa5Ankf1ZulESVLtg29M6FYIFP0U+uQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbjh3b40-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:30:29 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-54af6c38092so29917051cf.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796553028; x=1797157828; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rpxxXTMawyuY828e2L5/Sx5THGcu4XuPmyg28YLUviM=;
        b=Lw2hSxUCNVeqXQkTwwemEd06TETunTh3bwoa+LUT75PGJ6OKVeaJemR2lJJ6DTxYSx
         78FjGG2bqCsKKpMpCPMJoiulPJNkRyZ61vwRW5ECV69uNFmMziILBODvF5eIS2zXasB4
         WeiJMl2yp8HcHmeFuAsFSbyWtj648k52WvdDWgrpNwp+zWZkGeISbw9xxx80dbVyRBwB
         AnwboEX2/OmPYz98iHJZ1DLHlHLFRZKhvQp1NG20qjhgzJMnCwymPYXSGED4nAadX/J3
         gnut9Kj2aYGOAWgmFGIuS6pK6Cvr2NNEu7fYjFVfrK4eqzot5ChDm13xYGOj/etOdSyf
         qwKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796553028; x=1797157828;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rpxxXTMawyuY828e2L5/Sx5THGcu4XuPmyg28YLUviM=;
        b=JguMcCQ+OW5mO9F9RTUnU0ff+l/fGMiLliHvuYSVAOeyY9Db15zA0o/6eYGKkQjwWC
         X+2pePyyrhZ1tjHr4Wg076cSvYJbYyBySMpvDut/pIKU8J229s2qb4DUlWYE4rwdz8oo
         KVWTDxEdl+Hvbbz3JNMnlm28kPxoEs96ilrazMoMISIbsizEZY45LrNCmmP3Ot7d8Dt0
         EsEqUDivBvOyilKQsE6HeLJnq1YN47NB8oFNXksMSWySeIuuwiW5c3dPPJ+7nh3cxBS5
         bTQFTMfHi6q+OhGWt0ZQDVg8m9JaFZrxalAFkKnIUcnveybzt03AH5Q5xMA9ur+yqhq7
         vlIw==
X-Forwarded-Encrypted: i=1; AL+hErGd95mtgNCbxoBhbRV9IzY7xXn/desp83bM4YgGWrw8+FICw5bBmN85vLnbZSvPKC5GlyX6vjyGKqB3sEw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9CmXgKaRqvAbsaKuWyuLlFokn8rvi+CqKs4eAilV4Q+nvh+Iof
	ndQ8hd8OcYBTlSL3xocTG9/Hy1mO1NtD27Ly44vzKx3HdgkKqCz8GhNAphP8FpTRtUFG0ATIkrm
	xmyAPkE/4CVfznllLCT9VjnenWR1vgSyUUubOr4/bupJKzgOGCbCiVaSwN9Xj+8Rs4nU=
X-Gm-Gg: AZFdTZf4IedbtM4tC8+E9E0hq96TCUBG5NRx/tN/55uH/q7LbhfTiXNp1eTFGILFm2t
	0LTVM5DkP/rBfJXX1bdPf0lUkJwjA1lAdSroK/elKWwJj6ucg7jvQKs38MUSRoczvildxB1gcTt
	IMBv6kEpwTWH5e6IzdaUUYDHBfgXIcERXhXm3lywVaRYUU8iF/0EMcBBwfAtXSZfkJUzL/vvXqF
	KRHUWoA1YiHVMWgpNircqmx0fJzew10ZqFLmnCM2zyBEExg1qIRrmnlz8sHL0hUu1iss3AxjscL
	3Xp77BkK/rJ41mb3sP7Z7huhZ8xLypXQnwHZ/qYKJ7tUbTK9PkVBFBLfYwwQMGgNAz114sEOLPq
	LCcA3GO6ceanly71xExFu9/EWDKQwif0kj6VhtGYe+YMBTmFSprk4GFJE4NIrgm6HPifpP4lnQ0
	CQ7exq4LMNuzfLa9GnlyvrjSqq7X9DhA1cUyFwbMRzuKJmWWUe4lIWiXbqHGzT
X-Received: by 2002:a05:622a:392:b0:55d:324a:81f6 with SMTP id d75a77b69052e-55e38969bd7mr108707361cf.20.1796553028288;
        Sun, 06 Dec 2026 02:30:28 -0800 (PST)
X-Received: by 2002:a05:622a:392:b0:55d:324a:81f6 with SMTP id d75a77b69052e-55e38969bd7mr108707181cf.20.1796553027837;
        Sun, 06 Dec 2026 02:30:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384aa38a5sm2272166e87.66.2026.12.06.02.30.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:30:25 -0800 (PST)
Date: Sun, 6 Dec 2026 12:30:23 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Jesse Casco <jesse.casco@gmail.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org
Subject: Re: [PATCH] drm/msm/dpu: link Glymur layer mixers 4-7 to DSPPs 4-7
Message-ID: <vc2mnxuy44c2oqhhobdxmfoh2n7poccoqey7etlelpxln7rx7k@2znuryauhdeb>
References: <20261127210857.65336-1-jesse.casco@gmail.com>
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
In-Reply-To: <20261127210857.65336-1-jesse.casco@gmail.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX+o29UM8+7kQE
 H11jkI2Xq8vJ+0oVR52WANgXgsTBBAuGfmULAsIi0lVrFqEWRibEp2REArbxj65viJAtZCDUSOU
 nkNIcXLEH0s9kIU9D+h5MyGTbpI90jzCzv7wOfkhzhMaXdUmdjWEnsQb67u1/3Y2jWtiaFCwLEr
 Ub6nReC/CR7KwBshEUV9jLkVB6CetFMLp9byx3ONc/d/BHFv0AJPVLthR8Hgy2Jx99XovQGwPfL
 HCxuBuwhg65RSBx/8P/6L3wVxm1MiJaArcuUAVWu/5m+wnyUfkFlZ37B6ni6L5VyjwenSR0yH7o
 FAToVqYHPrhJZy+m8AL6V6se1yUyrLJO6yhPOpPnYY83jqlAG7jzD9yx48hBsp7z0V/3WMskYj8
 pL8q5IEisKsg/S/MbSnW8PZGpb1NTcN0P9SbQfyblcP7ZovSqeVYubGSq8tYxspAVpXAM37THP8
 YUl8gzpcdShkBl//Q3w==
X-Authority-Analysis: v=2.4 cv=NYpzRGD4 c=1 sm=1 tr=0 ts=6b153945 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=fuAufeGScaSSvGG5OYAA:9 a=CjuIK1q_8ugA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: -UzfJTqs6wSt0pSDcckjg93Yn3GJ-l9R
X-Proofpoint-GUID: -UzfJTqs6wSt0pSDcckjg93Yn3GJ-l9R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNCBTYWx0ZWRfX8gPfDlY8P27t
 y14easxkZhcCM3V93/hVpM/SyPd0gobYwMO8ll4UWCVgg4yqWhLS6TYarx97xgBAUuT6JklX9Ff
 0i4cJYwlhRH2CRtMdbLCCU2KDW2PRYc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 clxscore=1015 lowpriorityscore=0
 adultscore=0 priorityscore=1501 phishscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060034

On Fri, Nov 27, 2026 at 04:08:57PM -0500, Jesse Casco wrote:
> The Glymur DPU catalog defines eight DSPP blocks (DSPP_0..DSPP_7), but
> only LM_0..LM_3 set .dspp. When a CRTC requests a DSPP per mixer (e.g.
> for a CTM or gamma LUT), any third display assigned to LM_4..LM_7 fails
> resource reservation:
> 
>   LM_4, invalid DSPP_-1
>   failed to reserve hw resources: -119
> 
> Set .dspp = DSPP_4..DSPP_7 on LM_4..LM_7 to match the declared DSPP
> blocks. Tested on an ASUS Zenbook A16 (UX3607OA) with eDP, HDMI, and
> USB-C DP active simultaneously.
> 
> Fixes: e2aeb8deddae ("drm/msm/dpu: Add support for Glymur")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jesse Casco <jesse.casco@gmail.com>
> ---
>  drivers/gpu/drm/msm/disp/dpu1/catalog/dpu_12_2_glymur.h | 4 ++++
>  1 file changed, 4 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
