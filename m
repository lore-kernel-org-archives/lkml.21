Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556062;
	b=u8PC4tn+Eq/13rztOmSZ3yeJlbBjDNMd8IWpIgRM8RyEPoGfpI4dhfwsApn7WRwMws3q
	 22DeakKC0GyiblAf8OLSLPfyQ+K3WJdyETkTT65ru8bJ1D27lzauTDEYwlTQYaXs1NPqs
	 OzMH4Y169qnbkePXDRVp/+z9NGwLdoFVlONZ3K0HIBzC9mTIEtvRnHpT+/a6rrd5euLsI
	 wuvkDoXSVQ1d0nQJhvpRxggbKcH2d5Kjdw3v3v+xhcO6LC55ztXHdQFtcbfr0nF1TiH6Q
	 2hrOjkHLEPS3tANbolujY+5XTBlGaHyLFTTsEQ+SRmhUQLT8fNwEmNyeWx2o71X/jUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556062;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+YZeQAC0NVNWovddawwewapL46k2aw2LR+W71iNWLTg=;
	b=dIk0DAX+Asu3H6mlXeUMwhennN417qVjiooqk5fCeckq6Nnzv6S5vqHw8VFkchSQdtsK
	 UDS+F9rAmtDt/upneKHuCkbE2sEEOpsZmA+GdoXgHlo1XwBNDv+TTRm8YXoJHTGIWLrH0
	 ReTjX5daXQRVJ8Q5nn7AHfs2QlSamqcW9B9lqtD45g414aLzJhXE38QeP87NUyaWONQMJ
	 OBAJZxFLgwhrgfOmRod57HNVWNiLM1o1JWP9WyY/aFEbHGaQd64VCujJzfrRh1w03CiAg
	 UpG/1xKVqGMrJA+jpLKw0AK4fe0x1kiZN6D2stnKe17RSqdaPMlSTL5os445cNfdlng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LbqYhZw6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=biHxtiTa;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66CDA606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 11:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66CDA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LbqYhZw6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=biHxtiTa
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6ALEww1937422
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 11:21:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=+YZeQAC0NVNWovddawwewapL
	46k2aw2LR+W71iNWLTg=; b=LbqYhZw6WEGSxbWC55/DTZGTSfCjGWHJwtdw4vFH
	s6zpI+WxXJSYajI8jVt72ljvkO0jereusqTPuBoPy4+byATMv56w/JHVbCF/b7E6
	6dSM3hhin0WgbmAawmVKYlKf+Xb8pHJybU6xe6ivzHt1S/hcRElHJLoa2tttiOzb
	FW9bN3NEtJjumShe4ZF9b3UQmQTxXTL7VsBLq4hFxq+jiAyp+6EPfyzVN4zShxj5
	jzrqgAtuaRNT+FxssdCllv6OLn3naoNEI3Fprm0XFPw6mMpZCLKDVrGKdQ1vyjkL
	A8XAOD2Hi5NLwQB8snziI/T9w2yFcFlPi12qO+sDhCRzww==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbpr3bdd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 11:21:00 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-93f37c94ceeso632459585a.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 03:21:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796556060; x=1797160860; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+YZeQAC0NVNWovddawwewapL46k2aw2LR+W71iNWLTg=;
        b=biHxtiTa7wRxOEWtBF2vBf6W6MA4RBNEfPl+D1dHfXyEH8eo3Asx7E3NuM6p6nK8Ji
         kB+xxydZHytR4qJjmp32cSei44AFwMWen52XhE+lXKm8sswxPemGQCRhMvNNz5shBLDp
         ihMQ/rAinvGbjoTp7+D4Ot2T64+vfvSPqcsoS+fhAY0368ODc2ThGCFe5CsNcFjyGZ3j
         q8CJ5V6RlcmftmJdfcjLwxIwbsulaOycoe3jPrGj7wq8FLm289kzPKN1eKigYkTVFMJo
         3+qWaMs/4pCCYxLy6vp7/uN5hn7MnpNpGjh8bs3+oskQaGrbxV3gpErOmjJlTHjW0fU3
         0G5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556060; x=1797160860;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+YZeQAC0NVNWovddawwewapL46k2aw2LR+W71iNWLTg=;
        b=2xejPi+9ONNQjim5f/I6tHj312gmZMdIJu2xTrxFUYJVFPwNDk8312E2pb9FW2IY5n
         RHyHpVNl+MlSE8vKU1UiqCxViZfaj3bYiPEMVc0bKjweEvXpPmVI+PIw9EePEGnSU4he
         b2ff8JEkaNlh0r1rQs/xaiBQGSUVL13vcq4DXlmzLzymJ/KewdN5OQKcOhubqNGpRXiJ
         QCtBcbpeG0GtoYSPX+Qu4PYLa2ZW9bkkI2pqjwpeK561tXvluSt12BhxQG+dyZP9Zbmt
         dsdFnrIdTjKJTV/2kCaQhz5nSVY0aGHfrLW0Yh/aQTIl4oHnyVi6aVzYHAgM5lkrnLVU
         KjWw==
X-Forwarded-Encrypted: i=1; AL+hErFdtncCG26K3wQj4ZBhfKfo5hKP7rVjkvskdTkoWv1hs237GJEWBbiQeePJl23w6Em1RAgREw3YG81UiGQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8vl/PYv12C1IAGrGCkE+2V4VnBMebizn8xy+EZzG+Y0IDH4uha
	Thc0ydQQauhcMvmLF4256PSEPJIPwSMkxFCR3VTlisqQ5FiDAU+xPh9qiKDpUGzkmLBvT5F8YDU
	Rr3KB65ol9CSZxdfsLcQBirppqh3QoJhF1koJR/k6zbJmCp23MScNd2t60nI5dg2ZG/c=
X-Gm-Gg: AZFdTZdYTfjrBGOPdUvghyeDBFRLjGOkaJJJ9ICIQenwAHX7m+kemVP/LJnLD+ZxkRY
	CQ4238v2FCPmzwDCxDdcWIbVY8Y4+tAlsUip2lcZT7FMVuKMCTRPE/e2DMBW2wG8DW83jA6NSQx
	WaAjzYZdT3+jdBNwliWVa41C3YHUDftodZGQydunn8uo3kLohg2QCnzi9Q2DhHnqRXw/tsb+GNV
	Soyml8FeAfOR0D5sD7alpTZVIrgKiszbaCUUc9J0CDFKUU4sL1AK5Y4VWdZ1m2b1gNaO4+YT0c6
	6lbcerrB+OXaxbPR6gLdq1zN3HxXJXKTDvpZwr9j+SZ/QxfzyCgYsBSBrK6yz6FEAGmvLUZr9Jx
	fpAI/qBGRACZJzHirsRu8LflQT2asFjB6c0bR038FQp/K0cLaXxvbWkqz8GtixhQFnr4pLAhkT1
	BZX6NV9wEGS9/LqvEDfx7N3hEFF2K5XoyjbTQWO86JzE7g/oNw+GRE1eY5KANT
X-Received: by 2002:a05:620a:261d:b0:949:7058:dbcb with SMTP id af79cd13be357-94a7228f934mr1674794185a.14.1796556059596;
        Sun, 06 Dec 2026 03:20:59 -0800 (PST)
X-Received: by 2002:a05:620a:261d:b0:949:7058:dbcb with SMTP id af79cd13be357-94a7228f934mr1674792785a.14.1796556059134;
        Sun, 06 Dec 2026 03:20:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b0037deb88sm26877741fa.36.2026.12.06.03.20.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:20:56 -0800 (PST)
Date: Sun, 6 Dec 2026 13:20:55 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Burke Cates <burke.cates@gmail.com>
Cc: robin.clark@oss.qualcomm.com, Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Xilin Wu <sophon@radxa.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Message-ID: <5q53k4tfz6c3mk5sn3yx4euv6eprp42olmv4cnwgw3n4v2dnke@toqmayttlpke>
References: <20261104072048.3486286-1-burke.cates@gmail.com>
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
In-Reply-To: <20261104072048.3486286-1-burke.cates@gmail.com>
X-Proofpoint-ORIG-GUID: Y0LiJPArkOUiLElfUrxIslz5sYG3kODN
X-Authority-Analysis: v=2.4 cv=Aup7T+9P c=1 sm=1 tr=0 ts=6b15451c cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=xoDiPwRwF060LkpGa4EA:9 a=CjuIK1q_8ugA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNiBTYWx0ZWRfX9E40ij9e1cf/
 qWucehbEmMAAfi9JZhyuv3cng/jYgDEVOJHpEsxzMd1xuH5CnoKOfa1+mZjuDP4H548Agq5+cV1
 tsssPEK0r0jK68WcXkh8gcPyHUUY7HC3DqaUQN8MoGZKXokvo7blif5SUV9xl7REQF/1tOk7zyQ
 QmDHRecVsNr5G9sZ2Zu6mqa+abiEut3c1vThzk5nM9/P5/Lgiz18ofbalFOcbV3WhC6iNkRwFne
 W903Nxauzp+gwKNAKNUl74JUS/eldPvcFFwvURHXjz/winYCn5jZUHfaW3gqCZizt7jZhCRXzrk
 rlxG0lOrdUNELZIoxkMk+gtGlwtnqYFWbgYqv5ZhjF7OPti3a5fGFMB2O+K9yT0lWCh0eqRndJE
 c+E5hw/hJyr/8auUHW14unuBHYGuoJQ4MCmEtAswpjQ2pSMjTUINWZxLYrsWX1xKCMpQ9OLlD2x
 r75Jk6nnSr13SEFcGmQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNiBTYWx0ZWRfX0wLgYWfY1r3H
 qPwURJbXR03Nj+XrWris1+rApTfbNjBoxVy8M9ilNV8Mmzka44MEUQ2QYPq3TU9h63tebHwrWuB
 ALda1tAxZnIWbtv1l2HkixUFPJFLBRU=
X-Proofpoint-GUID: Y0LiJPArkOUiLElfUrxIslz5sYG3kODN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 spamscore=0 bulkscore=0 malwarescore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060036

On Tue, Nov 03, 2026 at 11:20:48PM -0800, Burke Cates wrote:
> Commit 1bda647ce61b ("drm/msm/dp: move link-level teardown from
> display_disable to display_unprepare") moved msm_dp_ctrl_off_link() and
> the PHY exit into msm_dp_display_unprepare(). Unlike
> msm_dp_display_disable(), that function does not check power_on.
> 
> When link training fails, msm_dp_ctrl_on_link() has already turned the
> link clocks and the PHY off, and .atomic_enable() returns with power_on
> still false. The next disable now runs msm_dp_ctrl_off_link() anyway,
> which writes REG_DP_MAINLINK_CTRL and pulses DP_SW_RESET with the link
> clocks off. On an ASUS Zenbook A16 (Glymur, eDP) the SoC then resets.
> 
> Skip the link teardown when power_on is false, as before that commit,
> but still drop the runtime PM reference.
> 
> Tested on the A16 by forcing link training to fail and then blanking
> the display: the SoC reset 2/2 times without this patch and 0/3 with
> it.
> 
> Fixes: 1bda647ce61b ("drm/msm/dp: move link-level teardown from display_disable to display_unprepare")
> Signed-off-by: Burke Cates <burke.cates@gmail.com>
> ---

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
