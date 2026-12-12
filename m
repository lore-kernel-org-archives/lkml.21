Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117491;
	b=ix97tNSJgreht+ewYp8jtXVIZrYo9Fru0G0kndID85O0Z3LAzZxQXewSlTbqFaDJZNDj
	 qOICDiGnDRbjIotkcSss/t5Ua2AfTBuM9pPi4RPAKQWp6X/ge55iMeC1rNK0EDZdVwwjp
	 pYMTElF14YhG7N3RLpheLVuAulAGcmyyEHc6uqQnVbNPChptLAO6a+fxo/Zj2op0VVhH6
	 mrx1MTllYc1g2pfb3tgHsDhxgZfHfca0mZiFZ3YMUWQ2mv+3aPZh+M9Id17cWyyQc7utc
	 DrdEIipkgmnPQzVlDS9zOtQCmloJ/pdwhkb5yJ/X2p8pSZanAsRt9rshbY6iv0KqZIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117491;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+0q207Akv5VZKUKZYfanZXOQJtFafKZTp5RzLiRIyw8=;
	b=kqzeZlFocMKpcQh1PUHUq7sVBnz4hDE6O4X4ga08j+P4xvVDZGiJYUtJEIrF/t56dNkg
	 VbIp8GxNriFptK2LVroSC/lbboLpV0vCnhQZgX9rH2sLYvl1aDXOb+RoxlWeK27tEVhHw
	 7V2uzksK9KjHsGhT8NIdBh5sVd7iiL+8QUsUNhCaprSlmOYZPFsRfM99rGpIJZc2mhg0W
	 tPrQKrc7KwrtJ5DWp0HTHcP5AUajgIOOvmI/TAXJoctYZxdxQp1HPFChSyvZED2IJEd33
	 FnvJqcGxdp5CluljrQ6V/lKJerNEbD01J4PRfVdvx+PAYrCgi+454wlgTnM6V7LwTwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QPLScewj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mhwn2hnS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00C20606A330
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00C20606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QPLScewj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Mhwn2hnS
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaQO9864555
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	+0q207Akv5VZKUKZYfanZXOQJtFafKZTp5RzLiRIyw8=; b=QPLScewjt2odRdRl
	sUABCwauszpFT/NobldlbJh9EcjWkPcQR5g6JidiOCJykXf+0ryD9TUOD+10kRhT
	XtIKllhwvoPx33rtxO8064UzDD2VuSwWQTZuJ8MoIRqORAhSi+FzKyNvKFKoGMWq
	DD8lYWvc1LiLOyDhyWyp2BvusT+R4felNO+YK34SXfWEOw9YTgsK65qMf/Mkbdp1
	IAH87qcvjJalqWY2lx27vo9ggpr46laOdv9XrSCjgrI7+MfPZAkU23bHnb9LHCOo
	XimdC+J6psBw+DHpURdeDGi0UgPdIrvb7VLzY17Njn8U2lyn3MlgrCtqH5IHms4V
	jgqwhg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv9mc0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:10 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea8213ca4so8415151cf.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117489; x=1797722289; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+0q207Akv5VZKUKZYfanZXOQJtFafKZTp5RzLiRIyw8=;
        b=Mhwn2hnShKNYPa8L0OvZdXAtk2iOcfYVGlcrZpNO3+5lW16XMNCagP3ndDsqEhr74J
         QZilPm7Y4ECViFIvqtem5k1gwzPeGau9gklblTLcmxejXqp/Axu4LA8EvaktbB26ME/v
         PhLB91jkXDIlL84VUbIgjlUGNMg6du6MHjii/FM+/h0ZdVTl1XuS1nHrFDC+ltLXe2G1
         D6Rx3yl5vE3ctcBpGJ/Xrflh4RBt1UgdGYy/tsdLNoVhpJZ7sfxWZDq7nHOor9mnsuFO
         Km3YFI0TUIa8TSbJlfpYicoUxPWLzQ3P8mvYoqXhAorx0TdAMmzIY+zBzGjft64hrkfb
         WFog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117489; x=1797722289;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+0q207Akv5VZKUKZYfanZXOQJtFafKZTp5RzLiRIyw8=;
        b=CUbWREuym47adtss0/edYH8QBG8RwWHymiGvXLB7hTzSycxpwzaCRlDJmpEiqLhxk2
         fIX0TjVvf+0MA2WfuwTYV+hAGyw7ZBXYN3JxukdflwwFE9IRFSoKYOua9+bFBRfgaMco
         8//oav6Lmb8qnT0nsBcVO5F3sSs3hkOGaKky9nTLRjWqadpvVxLAs3B08NZsrmNRv4EH
         9VSv9lxGYNhOCpZvHH5zck6k0Lzd7JQ73VhD/wRdxzprzAsunJI63YqXWhEpJNOrFVyQ
         7cUdLHqh6FB/0TvyTwnpCGRgqHl/Frq+71Nv67Q0Z/lggYA5LbLUBqwNn/MO1RYWZBiT
         jc1A==
X-Forwarded-Encrypted: i=1; AL+hErHAypjDDKJO9ObI9EtRe+zImQGM/txETMnMDm/yiKAcPZVWsZeFTWNIN26EoPCSYSVPnIle8lAWq4XhH7A=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mYCuvOIZ755GJP3Q0Mu0SxFWnPizqk2KuCY/w8U5DEA1xx5g4
	rVr4JCXfKUhj50LgRqAETPyt+KcCnMeEBBqoX1cptAikGRJd1+d3IeQF+VuFYc86znXZv7f1Y0N
	H31drwLMp4rUOp66sbaywhbv4gxq2xCibpll9wy9tt5KWyOesYe7xaJXtpOUOk8FfaAA=
X-Gm-Gg: AZFdTZfn1ovAgY/gAP4B7p+XX7fp8dHPpK6zmjVijK6mTNLlhjg0U+4fvX+aDMNfT7f
	IBE4X2ethCLGpSN/qm1Rg4Kbq5rs8mROgha0N4roH6glitFwE54mB+UWAVK/IWvs5WI6v6MbTq5
	h7o9w6AuoBHdVHeU1xsLjOU6EMrJVyocOqJXaQDGZFbq6ed5UlxDGmiQO/qqyvSPLOAvTpMUrS0
	4nJthLSIgfSQ+rfUafYcobTM3MleMXtMp776PE2GxP8952ev0CguFuGk5FvsaQVc2NRmANGKDmf
	Xk7LF06/uid9/9yZHRrQBmpRNlfnXloVstFtNVQqkGJeF2lDCxWc/wwlv3HTbJ8ObbJ/BXl6XPg
	P3qyh1zq+VGrUgI96BZhiDLztpwWFZWUCEqQWolvBWDSJcrLYUDH2wBzNLEuN93acRnrGFAK2+b
	BXcQv8wKua0oUk0S4DV9TPubmYVvMpjl0PeWTd79hXYCFAoH1SOaiaE/7F6o2h/g==
X-Received: by 2002:a05:622a:1a92:b0:55c:5ebd:8824 with SMTP id d75a77b69052e-55eab5e141dmr37266741cf.71.1797117489118;
        Sat, 12 Dec 2026 15:18:09 -0800 (PST)
X-Received: by 2002:a05:622a:1a92:b0:55c:5ebd:8824 with SMTP id d75a77b69052e-55eab5e141dmr37266351cf.71.1797117488711;
        Sat, 12 Dec 2026 15:18:08 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:06 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Michael Burch <me@michaelburch.net>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jun Nie <jun.nie@linaro.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] drm/msm/dpu: count the pending frame before kicking it off
Date: Sun, 13 Dec 2026 01:17:37 +0200
Message-ID: <179711279326.3092400.11752584656679931505.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261013172703.12273-1-me@michaelburch.net>
References: <20261013172703.12273-1-me@michaelburch.net>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXz+YvbxTcOAkI
 qFXa+rsKYjsJCNjJKT4xMXbej/hP4VT2thpW5coMzU3o+0PfaVjyDnq5XAROzYZcyt7wWhueI5D
 TUt71sy/h7jVLZLOFDkFUiM0kNBgmGQ=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1dd632 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=e5mUnYsNAAAA:8
 a=A7Sr8COCatPcUnOWD_YA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: M6w1qLk8C8V2bEAbYA_NPprBK4GVll3R
X-Proofpoint-GUID: M6w1qLk8C8V2bEAbYA_NPprBK4GVll3R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX8i4gjwZtrARu
 YUzEV3PzjKV+R6FGbbJyypmSFtYlkXsv0nhcdLmOPaBA0lDcD+Q7BFQt2foLxSKLATMXwFp7TVY
 scFcMol0zkeXpNDJm7DHNCZsSaFZqb/Jm46g8EEf3JETdgsAy1EyZdJl1ibiZQzu6senbN7WeBm
 2IslADPHH0hSpVFCxO9/btmaSptLTveDeItzREc3AYKIGlmgPGqjgqPfcErisx1GAQiwNKAXLvQ
 CvNi8/00xzTrEZkOYe5vvCiOS+S1Q6STimceWDSsk9tYa0PEWTn18arazEQkPLwhJVATIz5gmRE
 /Zp7ue56CYaLFCjs7+GjTROR8YjYP6/KCsA0RAD3zkdAs1vAZsA2Smv9iwya/kAcS+tccu+rffx
 omRGDfSgEIWGm7dui6T1xqXHiKSwYfNbIrE52iibADpcQ42hleKuHUY6+YKBH/9dw8ZQRKV1e9m
 YO38zkqHZf6CoGxQaMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Tue, 13 Oct 2026 12:27:00 -0500, Michael Burch wrote:
> dpu_crtc_commit_kickoff() increments frame_pending only after
> dpu_encoder_kickoff() has sent the frame to the hardware. If the frame
> completes before the increment, dpu_crtc_frame_event_work() sees
> frame_pending == 0 and ignores the frame-done event. The increment that
> follows is never matched, so the count stays one too high until
> dpu_crtc_disable() resets it.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dpu: count the pending frame before kicking it off
      https://gitlab.freedesktop.org/lumag/msm/-/commit/656e6073024e

Best regards,
-- 
With best wishes
Dmitry


