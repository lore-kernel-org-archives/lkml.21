Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117464;
	b=3L6rbJHTB707DcqpwaHNjZOuqFQ8DVe16kuKXdgic0nyVVeHS+DRoDtCXjfq1ht5d3NY
	 V68+lJG0B1RktsOmbctfZ9pFLX7xg/G/AleC0C2rn7RdmjLk6ta74PemqM38syc7W7dgP
	 LHXrZuGKgcszSO2Igt5IyDzGh//XzNCPj8c/vZG85JijebLMYiMO7kVzPeE1adSDk00nY
	 QH749DOdiZJE1m6t93lQamU8lLCASTbmn1t84mwMzvRQPl/U29Kk2EZ3nie/7VeFlED4F
	 TST5Ti3tQiOjmlT7Qfs5oGUnivu93rhMDE28Ey20qn7g6EGgGvo8p1FyNAb3yUnPXXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117464;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sBFnhBmyKIXQK9xArrl9ySWPf+HD0imkm8qj4BYYNg8=;
	b=0oQZcs1iLX638FKx09U51BEk4y6LABidyiieTnL94lMREbpu5e5C1FxHKYqei9nQrCHb
	 9YmL8uHmrRnJzkLaxbIcby/qPVmOlTUWEG4j3Yf+n+OHo362TwHPFZH+BJfjFCiUC5hpB
	 QTXjcvd+EmxiUByBk59DQhuB7qfCSAQnRKyd25K/pnjbqYMGd2YrGLs75rlM/EKtYcZxO
	 9w2sMfey9T9kMZUnHL6SEF3a/H7CoRAevoe2ka0rufqOXvBE9rhz56a32wsMny/i8CPgh
	 qxeZjz82eJ++3RlB8GNCtlAZCxf2JqZcA1k/MwR0x8wWCQr94y1PqNC3Unp47i+QzUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AxcfcFi9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJ7fzIQx;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7294606A327
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7294606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AxcfcFi9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FJ7fzIQx
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaTk43101184
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sBFnhBmyKIXQK9xArrl9ySWPf+HD0imkm8qj4BYYNg8=; b=AxcfcFi9t+P5NKMD
	BUhZCSWM85LHLLyLxJgK7Dp7Y3c45otmHYmKPS3JRaMao0ox0zm5LPOKWKG0MRb2
	BEztybU47IWmVnT68S/1aTuDzwbqzIehd2MUgJsXXQH59l8E9Yx85/Wxj+tP22zm
	EzmVN3PTPs4ML8FpnPNfjUm5xyKNN4mf0feDd28tIPmpAoQnwomr8Eoe2ny8F0zV
	uOaKONDzM9ZiIW5BTKMOcI+bleKu8QnqkZrXKAepyE+1fSHAwKmE89erCv7vqxyK
	+YHxC27kWgWGdo6DH7Sov5KnyCaK3nsuZdyi6bPmuoVhhF4lEUV0QQWlxrDEPHq3
	yXvT9g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjnsmrk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:17:43 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55ea074cb4fso20112131cf.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117462; x=1797722262; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sBFnhBmyKIXQK9xArrl9ySWPf+HD0imkm8qj4BYYNg8=;
        b=FJ7fzIQxws3Tlq1kyl6FMdsjKKIbkmyGtgXjsHpRBSsZeYBSrjsRBO0/36BoipsqoF
         ip8wRirCOCrLdSdkfSWK4mTXquggV2lKMD6Ev74kALXxZIxUHUq4fJaBU76ByAWpLUwp
         pBLT/CPH3TwKPu511itIPl/+tNjiGF3BwicOBBb79I5DBGaDrkVyTs/WLGP7FFpBxUn0
         WOo3ZRmJmIQHxgKUlfndIVGyi8MnHMjJ/42SK+jz7khss/10uUWOXVb1uWrzNmP9VSsB
         +xIk8QjUeyMan7miK7wGJtCIaWJas3yxyC4mZAOVw+r7/tIUuUCh4dGPGGEdB7XFRqiR
         BBIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117462; x=1797722262;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sBFnhBmyKIXQK9xArrl9ySWPf+HD0imkm8qj4BYYNg8=;
        b=SMMpWb7eimUKfws3Nz/K4aPBs7f7z61Mnughe+bn01D1GKeLmzz0nZudA4n6nAQcsb
         CIuaGQYYBxQ2n7pYaw6NEweihP+WdUTsGTxOF6Ou4nwbxwkRoQ3ujalbeDLNmC7f8jdX
         6uZksQlCtMb2xzMV9E6be+pBcLtD4enlNxoZ9q061gfQgq/VW90ohDhboLBjeq5ug620
         GaDWg63bFRwYLFANQ3UVpPk3Aic9cEFwvrcMPfKEGenCYG4h77xP1DJLQ8bK8GEIarfX
         ezgmJB/jwLcgXfpJ9kPj8hNikYZuKTQ5xMdYNEqQWAhlDPmAjkSVCwF+KH8W/qIcs9BC
         TYXg==
X-Forwarded-Encrypted: i=1; AL+hErE5But/bTU7Hgzg7HKmb9v5nXpldkiiwOcHkx/+x9aWgrGlvzGDHrbIjz16Kf5yrZO6smw/VjCoQ3xkN+g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9LZYWKHEU1YWwyyKUVUlF3rlIdGIpi+JlIoBhigeXmHd3NunDf
	3lK3Ep9iGEUvLxdvZXaIMAQ+EFYV4Q4PlxM4uHlZzUoe8PiGOKg+qRYRreGxPBojlx6BPzP2BBe
	hxtoYx+GFd4ZuKJffqJflJFIYK94xWvDTKYjENbNyKYJhHUmPLCR7JkUwQ1gcMGVM0/Q=
X-Gm-Gg: AZFdTZd7rcgFxiq1sjvZs5l92FduH8L9hvu8gNOt83KuM2xZe1gOWIgyRrUTjfE1nm9
	vCHPHItIh4WCVfkB/Q0lRlyeaI0TbD+oJswBxqKw0Ud2Ji0MAnEv1LglB/q0Krx/yjNrGsTAp5H
	RMd2DmLg0z7zv1GM7JsoibxHhk7BF9xbddKpC+5T2xybAZa+j+zourUKcbBGx3QF1DO7B/gBZSV
	rlDGaLgcOLXNkSx/hwhttJHQC3Pa01F0oYYdiEk3n52UHzHy6Idsg/ydX38tRKAU+2oulWsWUBo
	2qsqWkZKoMKZxl5QH88F16K6LQpPIK8St0QhQmFEos07Vy02wqpwRMjhhyzDf2g156xrt6yzZbr
	2SF5/uLcIcS53QgJrSIXSbJkG7ep7twlrtf2yOT37rjY80hXjJIqStVSY5jqifbGeLWylyZJccP
	4Tpm9Mm34QNsgoYDHQ8RZXypv15lA1qNyfCQo8/Yao7t1hmmZx/fcvLOQCBodiXA==
X-Received: by 2002:a05:622a:5c6:b0:536:780e:8f48 with SMTP id d75a77b69052e-55eab59009emr33602621cf.30.1797117462078;
        Sat, 12 Dec 2026 15:17:42 -0800 (PST)
X-Received: by 2002:a05:622a:5c6:b0:536:780e:8f48 with SMTP id d75a77b69052e-55eab59009emr33602241cf.30.1797117461643;
        Sat, 12 Dec 2026 15:17:41 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:17:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Jun Nie <jun.nie@linaro.org>, David Airlie <airlied@gmail.com>,
        Simona Vetter <simona@ffwll.ch>,
        Vinod Polimera <quic_vpolimer@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] drm/msm/dpu: enable quad-pipe for DSC and dual-DSI case
Date: Sun, 13 Dec 2026 01:17:27 +0200
Message-ID: <179711279341.3092400.16334801773121806356.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com>
References: <20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX9iGc246kvOn5
 0GAouR7O2pc4qoZCcLLIcKOClJyTWyU0QH/uufdFve52cbuvml4XUg72jQ9v2h1ACnM1WF99K2Q
 5McHQUFdFqNSyrqRCMqZelcM31+w582d17y+0bH+AwfbK3RccbbLKjg1iY0VxpFLb9p4j+Tx4v+
 vwi2yFppVMJYQPm7XNNfVKIGsLQtN++Eqdm8AB8Ikpr3s1KQ6IbP6kqbB9a/EMFQuWTUxSoJPQu
 /AexED7y77DdRrWwitEueXu2hmLQZa3tUAF7d341xi1FJJbDQ9WjSSh8SqJnGE0Cv01+f76x8UU
 qvQBsjOxMm0O21kUWI7VSA6nV8eFonFS9TaCOq2qRohdBC5HzhEARxhkI7fsNWatb2nyCtUJebK
 vHwzo7BPjDAj2V7REa6q/FWmL3eCocRYylLx3EkCKi3dQVc6M5jg/l+DnNY4HLHdr5SDgqDvVKt
 dizyGW8sIRBPOM0XbdA==
X-Proofpoint-GUID: Hx_ZP3NXHN_OGXffvrYqld_JeWcW4_ng
X-Proofpoint-ORIG-GUID: Hx_ZP3NXHN_OGXffvrYqld_JeWcW4_ng
X-Authority-Analysis: v=2.4 cv=V/joQuni c=1 sm=1 tr=0 ts=6b1dd617 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=e5mUnYsNAAAA:8
 a=jdTPj7A-KAqFjlUyv7oA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXxCVJcIY9wbOo
 wtwlqIs/5z7V2uW0b5KR8ixqpU9PMMQazBEoJTP7QV83mFrpLgLqwf7fSoR9V666Jf0+VotMmwm
 vSXGU478XHcB7u/cHdwskcM/RTUBBFo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 priorityscore=1501 spamscore=0
 bulkscore=0 suspectscore=0 adultscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Sat, 03 Oct 2026 03:02:58 +0300, Dmitry Baryshkov wrote:
> This feels bad, but I ended up picking Jun's last remaining patch and
> reworking it until it stopped producing issues in my hardware lab. This
> patchset is based on Jun's v21.
> 
> Jun thanks for your previous work.
> 
> 
> [...]

Applied to msm-next, thanks!

[1/5] drm/msm/dpu: don't flush a legacy CTL after its interface has stopped
      https://gitlab.freedesktop.org/lumag/msm/-/commit/2e1f5db7e841

Best regards,
-- 
With best wishes
Dmitry


