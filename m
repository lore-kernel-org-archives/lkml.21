Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797427309;
	b=R672m/DIN2aOpmVGwi6AGx3wmvm/yML+qCdis+Ca1hqHzwyaja2r1tfU944Q79MoY+EK
	 egCCcHG+7n60vb9TZ3k2AiayiIBCRgzOaowVfggS2cV2cvUP+gWntlM9wNaUcSaqSYCpo
	 CVAF6olqLqSf5ylIybB6bg5QXmbhgzAuAO1FHSYnwMeOY/eub1IdH6moPPmwnNI4bTuSv
	 3G+JahriNWiHQOUu0g0hT9KbC0gdE5gwidPxUd5N4l+i29PoTKIXh9UuaVNvhnoWL4EzG
	 xhv40K6DUXU9LAGqTANhPPtU8wvosmLeiDv2n0UajsPEd2E5+jV4Q1FR70S7k1+16zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797427309;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yA5oxQD1sppHjxNY4/gEzFgcszqIKvzAfXEMURkbFaU=;
	b=p2OoUdZYqYJuvBXpnJdf3HOCBUR+/5v7FZVfRtPTcHGHd+24H3RTMkrNj9yAWaxzYUHb
	 NCoe1B4oz3+ceQLTE+w+t2XxRE0swXP1Uf3jE7Ke7vNQwsdJdPFLlah4MFXNWO7Itpo1t
	 yBVNyzOhOO73Pas8Flc77ppoH/0YIPUoiJm8oVcz67YQB9i9AnByYKcAnmODNE4se1lTk
	 0K9XJQbiX9FnuG+S7lOMe3U8iHqWaB5njgg6l47MDB1KsvqYCrBH48y42hNLrKgNHr8Zg
	 bgQ3fg2yGaxlC11UR6ZYuqjgf1vNru7+RgTPJdhE+c1S1uC7p79MIiV+DguYG5NfBwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ILO9Pnj4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YOG1ExCl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45687606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:21:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45687606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ILO9Pnj4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YOG1ExCl
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbL9S2331257
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:21:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yA5oxQD1sppHjxNY4/gEzFgcszqIKvzAfXEMURkbFaU=; b=ILO9Pnj4wJzWJVHY
	fW94XHS48ohucfucw2iOFTYTcDJxgFE2GWJOmyR6iQ5CyQeK7mi3frbJTh8tceHL
	XibLp3/Jei9ejZzoFKLb6vqevlkMGSrD+lKBJVXNmy+8HOilm7kCnhnBh1dKIs4u
	7Uw7vrPIU7Jx5KpCx2+nqFMvkGsmT6uZWGab2ecgyQPiUKdMZT+mvd/wCXyLb1oF
	0ECr8zKVyu6+ZIhDAXWIZ4QRN5Ogwq4Qq2zf0yxEDExkCOx2xQmOwJg5huXvEtF3
	5sCFwNA0ktsVxwrpDLXp4Tlufvqbfls71Bwvr5LFmGLkhzS3PNIQ+M/WmRjkgcjL
	cZUfOQ==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com [209.85.217.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53xts-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 13:21:48 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id ada2fe7eead31-7cc781089b9so29865137.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 05:21:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797427307; x=1798032107; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yA5oxQD1sppHjxNY4/gEzFgcszqIKvzAfXEMURkbFaU=;
        b=YOG1ExCljqiPtXDPQoJum4MVNBPIh7GyItS5k5ehe4YtP72U0NrSLGaLsdQvdJ06pb
         IOtBsBQfeHF9JQN9zFcIJLrjZxikI6ajVfaYUufvEMDRyLmI9ShN/WXyBGnrhku1Czqm
         TdPoO+knmcgJpTr04eqPPCHkkwt9/ZlEE28c9pFtATMZZqSqpsNy/Ad+1dOxs2JFTFFo
         ROtyh0rMVRuXyRgDZ1XUBAm3m69eoP55MPPgHhZXGjrjP28IZymCjXQfLjvqj/Vd4+bK
         vJ7st+epmYl4QY/86o5Z9WlG/vdA7g5I8ZKb8omx20KHuIdjvyBLYe+e8yTyr0pUNsJG
         p2mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797427307; x=1798032107;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yA5oxQD1sppHjxNY4/gEzFgcszqIKvzAfXEMURkbFaU=;
        b=Tv/KtpVzCli2QzQvheWiCfYePs72ylEoDCBpBe0pH/3mPRiaZIR7LHlvZa8voRhsXg
         TB3GS0x0It0Td/BZzsiDRpLk+LCnc+iZZBNatCp/aCayswiVPw69uwgfKOU7eUPBN1/Y
         xjvvVkxoLzmXUrhuTLI79IvKGuCFglXdpDk8zN+sNWJkg+CD4/Fg6QH+IhZrXbqTb9Ls
         vEdp2772FCIRR4SFVzFsFExXxekVquLUxpdbTpkCkkbjMsT1KPPLrWxohmCn/kIainE4
         Olv1tIN9TX2xqS6UiBhMYH01NZZsuasCxEOgAaA5E/jQOJKA+a0uR/lInLeAiNDFz5TY
         ypLg==
X-Forwarded-Encrypted: i=1; AL+hErHfzphcIxK8lgRSdSEn8dboqThNKDn+Ff9C7MQ+73X+UOX9p2k0gej/z0iBnlVXnSd6TSDNYayz0RF28eI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHTIFLAV+vrhsxaCgm1AXlIOQeBY8Lmq1LbuWLAU52AIjAZgUI6
	A6Q4T/N7gmWOST1wHB3jIYs/8Uf8j3EUD3WtKFsQDSuMT3TBzQew89NPZs1hLyI8hFxYDpLt5Qj
	BLZLHJAT05P1aR3dQy3ijj/q2+ggeuoYghlz6+O3V2tqbwEJbf6dxHRFEahokzm0TvNs=
X-Gm-Gg: AZFdTZdjl6jwvg8GFVjoozYAt8WsdkywP6hPYQVaXLIyFte8FmrvCIrtp8qLJ3mY0ly
	igzVR9dPlVXutuqWho4kpnaESd0YXwiuWzxUPYi0nElmg+gEN7RKJWxHtu5vdlIwvteiwrI+aa6
	fKtU5PnH+g41RNnZXGQ63vnMeWDTozgqI/O1yiILUTGAktsG3bMf5RDOyFZw79BA58vDKpppwYr
	fUf462d9tkmo/E/C4kvBNXybQgw1Qg+56qwZ/7Vw7Nk7pxf2qy5s+4tG6wtL72HY6Bd6AmtjovD
	pHrd25YxRG7zZhOGAFQ9jiMPRtqhJW+7vMXOQtCPLMcVzyI75Xy3sesHv9YjbIRmWAdVrKLGvZ/
	aUXHyj94Bo9AnEMnwF2sFX3XLqQ0inkyVEMlJs0cpNKpkPFAlx016ozm0httmEDeqdtZF7XRP3p
	w+jfJjow==
X-Received: by 2002:a05:6122:8185:b0:5f0:390e:6a50 with SMTP id 71dfb90a1353d-5f1ab3ff648mr1493106e0c.2.1797427307315;
        Wed, 16 Dec 2026 05:21:47 -0800 (PST)
X-Received: by 2002:a05:6122:8185:b0:5f0:390e:6a50 with SMTP id 71dfb90a1353d-5f1ab3ff648mr1493075e0c.2.1797427306755;
        Wed, 16 Dec 2026 05:21:46 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecf446sm77876566b.60.2026.12.16.05.21.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 05:21:45 -0800 (PST)
Message-ID: <492a3eb9-caf2-4769-85fb-47b192eb68f1@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:21:43 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 03/11] drm/msm/dp: keep training pattern active until
 stream video is ready
To: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
        Xiangxu Yin <xiangxu.yin@oss.qualcomm.com>,
        Dale Whinham <daleyo@gmail.com>, Stephen Boyd <swboyd@chromium.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261202234640.9379-1-gianfranco.mariotti94@gmail.com>
 <20261202234640.9379-4-gianfranco.mariotti94@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261202234640.9379-4-gianfranco.mariotti94@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Uo6wTYR_90NW683XF9rYMmsRpUPchGfh
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX3DL8seHaU8BF
 YiFje6WarQhd48BryB6Amwvaaw0w97GseuUkZkNQLhM6VCMdEYBF5ZQlZ+kPNZwYdFX7MLzUJu6
 /d/6NeGRuSWubvbLTrh4CRkY0kS8Jlc=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b22906c cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=gxl3bz0cAAAA:8 a=pGLkceISAAAA:8 a=wgcyqc9aviVXaAF__poA:9 a=QEXdDO2ut3YA:10
 a=gYDTvv6II1OnSo0itH1n:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MyBTYWx0ZWRfX87XE4UIEuj5f
 kiJSH4b1sT+O5OTCGB4nLm1w+3WVQRLw8vt96Jam64gsJdpyhF512MZx3njyuTQJU+kUdaJJ8JJ
 D9oXXj9Tc3tAoRsSmnvW47wogt4zijPpL1fNJPDyylF51CwXfUKRInhfDN/eDkb75DrTp0Yu+jr
 /Gz9UYgZD8MpScTLpYgSaXsbt61nIEYqSeALmyuENiG0rjjVP0qQXG7wKe/DFUYHvZJVAcnM80T
 A2F3ZTGTPyfSDUtkJ3xNqYSJRFbsKnmiPt8d4np+lNlkQntAGP4H5CQTq6+i4WA4T4ZrrTtkPgE
 LyL1sxV/6A3nNJVusZQlGCLcuJOrBHpu2XaIE8Xd+nny+neSzWmtJLO+PDka6+Thiu1XW84/RxM
 QLqHUC4CH8FthBxDQCiYJ6BHWqIRS32QoVY6TntvQkkX9/higMxBI6Ihaata8ykHYzAf6H9KL7y
 +dUwcgVks8Lzk5cYdyw==
X-Proofpoint-ORIG-GUID: Uo6wTYR_90NW683XF9rYMmsRpUPchGfh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160053

On 12/3/26 12:46 AM, Gianfranco Mariotti wrote:
> Commit ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two
> parts") introduced two regressions on DisplayPort re-plug:
> 
> 1. msm_dp_display_prepare_link() called msm_dp_ctrl_on_link() on every
>    prepare (even when power_on was already true) and unconditionally set
>    force_link_train = true when !power_on, causing
>    msm_dp_ctrl_prepare_stream_on() to immediately re-run link training a
>    second time right after msm_dp_ctrl_on_link() succeeded. Only call
>    msm_dp_ctrl_on_link() when !power_on, and pass force_link_train =
>    false to msm_dp_ctrl_prepare_stream_on() so it only retrains if
>    channel equalization was lost.
> 
> 2. Splitting msm_dp_ctrl_on_stream() left
>    msm_dp_ctrl_clear_training_pattern() in
>    msm_dp_ctrl_prepare_stream_on(), clearing DP_TRAINING_PATTERN_SET
>    (DPCD 0x102 = 0x00, which re-enables the sink descrambler) ~45 ms
>    before msm_dp_ctrl_on_stream() enables the pixel clock, programs the
>    TU, and switches REG_DP_STATE_CTRL to DP_STATE_CTRL_SEND_VIDEO.
>    During that window the DPTX remains in MR_LINK_TRAINING2 transmitting
>    unscrambled TPS symbols, causing SST monitors to lose symbol lock.
> 
> Move msm_dp_ctrl_clear_training_pattern() back into
> msm_dp_ctrl_on_stream() immediately before DP_STATE_CTRL_SEND_VIDEO.
> 
> Fixes: ca16db3d18cf ("drm/msm/dp: break up dp_display_enable into two parts")
> Tested-by: Jens Glathe <jens.glathe@oldschoolsolutions.biz> # x1p42100-lenovo-ideacentre-mini
> Signed-off-by: Gianfranco Mariotti <gianfranco.mariotti94@gmail.com>
> ---

The code has changed a bit since, please rebase

Konrad
