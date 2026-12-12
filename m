Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797117518;
	b=o8NiW0cfm0KvRZyJNLMgi1/JMAthbMoyiHZeeOXZqTk8AZ32UE0EmIWi+HY0mpjOkHD5
	 6aj+JcUmSWp5KxqD0WXLfHFOFSs0vGzX8j74Bn3WMe0shQkZaQdnOIlnprqmIZ6svYz/i
	 iK9ZgN+MsCioUrTNUQv3xbOPpTDxKc0lPYFCJZFrWoJKwGm8xZeM5lNfmFLkmueglV2Su
	 ZguARI9ZVgMHthUvDKYHy+qG316hulU0wUcQErAsrZbauCWIZ3HEK9ntQw6eZapWZpPHc
	 j5AqeUyKsMYeXSDjuMSHdTCIsrC+tvPmWMrg9GKrEvD8ChGvUFEsLgBA0EmJ8IT18zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797117518;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=1uUPRqKBeiQDUQh+CvlFlX/PO9mnqyMN7XE5556Fi+g=;
	b=LzbqoX8a/Z2yUYuuVcv9ifxw5y4tei3trdFaD+Z3qDWGQPkmYSnz5ngrrpFkPPPcbd+f
	 DIg/ufkHQYojJHnrHJ4b8QOt/AYzAmF5DSKcMmeooEv/L4pwHjm23izgTIu7SBkdKimV1
	 0IQBZTVZypeJoAjsqgIxzAkcPxguv5F7D4s8Cr8ixAuO27rK/wbDvRtqLJ8FI0A01RfWv
	 wPts9eW94Anl28GvylmBSAXV6CsI8BAcbckRklf69jJjyiNfdBFhq2ABuXHlbDPSMqZnV
	 0zvofx6AnYHlQ9HZunddxg8xqwYN5Cw4jtbwaV18IdzNgq5Er4xRs7uU7y6L096HJTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="VZmS2C/w";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="e9g1J2s/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 219DB606A33B
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 219DB606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VZmS2C/w;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e9g1J2s/
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaHDc3693142
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1uUPRqKBeiQDUQh+CvlFlX/PO9mnqyMN7XE5556Fi+g=; b=VZmS2C/wBBsMEdo1
	LCU9N6xwn4v/EmvvIDpq32c6Ai8jFuzF8sAJLmrdB8rK03Oli6+heMcgOimCMk2Y
	qP8ofHQIfVB8l6hBkN4w/OLZoQdySAnehahAWNiLAb0OjS3c1wTBop/LsWrcmuD8
	0ignPCIexK8XRG2ZTWwuf4nHCNLKiBWrCFGNw7zhGp4tK2X1w12ff49fIBmDqmNg
	2XE/Mm5RQRttd8pOXPry8esFZGPdELZonVfyfqGZVNva8GMPm7MdCNABfWeD74D7
	qp3Zl9j2COCorteH2cbLZoXB6sUolQlk+LQhjKBvwfTJvFiMo172OKcIT//V79tv
	OKm/hw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygt9nsc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 23:18:37 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2c49c3d9so32069641cf.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:18:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797117516; x=1797722316; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1uUPRqKBeiQDUQh+CvlFlX/PO9mnqyMN7XE5556Fi+g=;
        b=e9g1J2s/VibR5GhffxEZch4wa6Mw9bidPyTDk30ipNm5mdF8tC+oEv3ntBiWRW7UDU
         VIoUkYTeMmuM+s4NmzcZsrvqqdrEumtnjJzty0qXvZFk+/oqzw+1sahkOnv3JyMZbRHQ
         scOuYTQnsDG+LLNg5M6YfDNLCcyEOrnonC9qrvWFM7mlia2kUuLA3OEK0sTpId+75xHV
         s2mDf0qWG2q7+g+Ozhr6UcD1MSZUnv04sASfyhACE5hocYDGn4Jfw6X8u5ZhsA8PTw+U
         2jwV43zrP5aiCXOC40Up961Hbwue6efJj1JPoJRMw/WlHfOWgUYE0NNzVp2/zS7n4crt
         kTHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797117516; x=1797722316;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1uUPRqKBeiQDUQh+CvlFlX/PO9mnqyMN7XE5556Fi+g=;
        b=Cu1FdGmWYu/Zk0GRdvP9w5jASMWplU53i42+5hGdTGeuxTS6M0B7rBF61U+VqcYSP5
         aj0ZrXyMqBz1LvSsns62xrp39mfukub9lC1UanSQmHEHyGZfbRuc+pZZpkogMW+U4rjw
         KFd0jQ18tY7m7qdNUuVYi8nxQLaszulGKsU/dYqtKdp9g8bbU74mQ3eu6kY8AOUOz+YW
         84ybuYZpPI4+LfUeSKJtaCXybxz/XtyEoWPJCsukE75cQL7A4mkxw9HdUPEDR3I3FnEG
         YgjsUK3VRLdEVgRiHY06LGApBg9d1I45IT7apeCq9Jpv0dr4Yul9pupeBOXmEe/ftB7z
         cQBg==
X-Forwarded-Encrypted: i=1; AL+hErG7wtx7moEkHohk6g8Jx6Erak8L4sJqJflLkEeyPJutm/wgdTG4wUAsGhokVhW026X0gsJGO656/pz1Gk4=@vger.kernel.org
X-Gm-Message-State: APuU4Z8dHSIiHSteTApU2/VlDMFgPcYCfLcOzt1kpQd6abZjqLtxOxc7
	e0TBATIPr7sVYqZKPbYsjmjBdRTwArhenCu3CWRxXN4SbGlUd2veqUeasbqPlSixmkSrcjaokiE
	YI9jgo4IMtkdZulqnZAB1XDcvNGU2K/p1T4t7RVNXe9hawr1qjlKRJ/XLr6Nebe5/Uj4=
X-Gm-Gg: AZFdTZeYckG4K7O7exAQhwnPfwoWrg0vwCdZFtlvFDo3Cf2dgEysDlKg0kkx1yOnqGm
	jwAjETiRMDwliOpfXPttV4Wd9QRPo8E+Smc19kQ9orQWZldFx0a353//R+bDG2XBeEA3WimToaT
	7HmMiToXoA5m1lTDbUVGQjncwgKi+sZzmlhfkFuUSrGAXktIPowaFWM7/ok73Rrq8r737sTE1Np
	4CG3ZcN1ypu1RzJW6p17uHo5CZaz5tRSIs+smlPocVWxfeXafZkkudTJ4Tymd71JBgn1Dka+PNW
	im4ekqPHipI45WpmIoa13SsXLHtIKLpuOmla8XvNDXlxX0gZT8KiGeHSylNJPjeGw/hSEEeYANb
	Am6IQ+9I8o63rf6yk+Eoz8DO/sUetOiRtU2YoJcI+zagYPba7kH+bT963v6x0KZFzy5OiK05KVL
	3xmwImtfsuwmdzl+mHe8lo7v6nTg4l/QLuubfVkL7KEwrN6FPCH/nCRbxCJzaddg==
X-Received: by 2002:a05:622a:164c:b0:55b:d65c:665e with SMTP id d75a77b69052e-55eab4d9e20mr43504781cf.5.1797117516427;
        Sat, 12 Dec 2026 15:18:36 -0800 (PST)
X-Received: by 2002:a05:622a:164c:b0:55b:d65c:665e with SMTP id d75a77b69052e-55eab4d9e20mr43504381cf.5.1797117515913;
        Sat, 12 Dec 2026 15:18:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.18.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:18:34 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        Joonhoe Kim <26rote@gmail.com>, stable@vger.kernel.org,
        Abhinav Kumar <quic_abhinavk@quicinc.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v9 00/29] drm/msm/dp: Add MST support for MSM chipsets
Date: Sun, 13 Dec 2026 01:17:48 +0200
Message-ID: <179711279303.3092400.332896956024885385.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261119-msm-dp-mst-v9-0-ca61be4edfc3@oss.qualcomm.com>
References: <20261119-msm-dp-mst-v9-0-ca61be4edfc3@oss.qualcomm.com>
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
X-Authority-Analysis: v=2.4 cv=FayiV5+6 c=1 sm=1 tr=0 ts=6b1dd64d cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=e5mUnYsNAAAA:8
 a=NtFGmenAaefONujONKUA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX3zMSO4UeUuX3
 ajDyg6sM9qckOct8sr9XWlUy4v/Ts6NRBwXN+0nytACKkXCc7N4/kEWnygk9nVnLffw9fVZJvse
 9mdCnUg7DJGagWZQYxBwP3yFeA8QbL3paIWX8G7vwSJblYsu2zL9KRDEXjchhJLN8irKTsdsWwb
 8s6GXmlEaKh0MAeS+KEe95evlDYJE5d63GnAbGTBcGm3vxXxH24UgzFscOm5/jWEufW4UIw5UgL
 h0M9YpI+ZqAdolQlz7SWjV1UrPTWNtm/hmkoEeXuafPN3ChCa/N3QAOCTn8w67gGyK3hIQzmQAH
 8DKXCvizrAXXhQ+PESBZ2Oh3Jn+y/hQ2VSojAmmRTDtzbdzbHWMhvc1ASyrZlRMgI7RtYo7BVJD
 VOYURY86bA9dpvnSJiVr2ki1cH5CzmGAJEoFchOXZfU+Hd43iq+fEjDNblPDQkEdfAJouhk32Dg
 WBb/n6EBM6Dc0DheWRw==
X-Proofpoint-ORIG-GUID: 5EGckflV2R7qQSxkT5lqb-H7SAaYaMQs
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX8j2lunVtQZyx
 JV2XbCOZEZqy/HOh68iLwes/tJiRedga3OnnGwAQkCSaoKM69DC+dnerqa21JvH4hj4rwIxToH7
 W0ke9hbIFuJdCrhkc6BGktlNjaHEuXw=
X-Proofpoint-GUID: 5EGckflV2R7qQSxkT5lqb-H7SAaYaMQs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015 suspectscore=0
 adultscore=0 bulkscore=0 phishscore=0 malwarescore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092

On Thu, 19 Nov 2026 16:24:02 +0800, Yongxing Mou wrote:
> Add support for Multi-stream transport for MSM chipsets that allow
> a single instance of DP controller to send multiple streams.
> 
> This series has been validated on sa8775p ride platform using multiple
> MST dongles and also daisy chain method on both DP0 and DP1 upto 1080P.
> 
> With 4x4K monitors, due to lack of layer mixers that combination will not
> work but this can be supported as well after some rework on the DPU side.
> 
> [...]

Applied to msm-next, thanks!

[01/29] drm/msm/dp: skip sink requests while the mainlink clocks are off
        https://gitlab.freedesktop.org/lumag/msm/-/commit/316f1496d730
[02/29] drm/msm/dp: add support to send ACT packets for MST
        https://gitlab.freedesktop.org/lumag/msm/-/commit/5184a90f5e66
[03/29] drm/msm/dp: add support to enable MST in mainlink control
        https://gitlab.freedesktop.org/lumag/msm/-/commit/53836bbfe77a
[04/29] drm/msm/dp: no need to update tu calculation for mst
        https://gitlab.freedesktop.org/lumag/msm/-/commit/bcc173bf2243
[05/29] drm/msm/dp: always program MST_FIFO_CONSTANT_FILL for MST use cases
        https://gitlab.freedesktop.org/lumag/msm/-/commit/978f164fef69
[06/29] drm/msm/dp: add support for sending VCPF packets in DP controller
        https://gitlab.freedesktop.org/lumag/msm/-/commit/3040f32d9188
[07/29] drm/msm/dp: add support for MST channel slot allocation
        https://gitlab.freedesktop.org/lumag/msm/-/commit/6250e7c57ff8
[08/29] drm/msm/dp: replace power_on with active_stream_mask
        https://gitlab.freedesktop.org/lumag/msm/-/commit/5fed2bc9bdb0
[09/29] drm/msm/dp: factor out _helper variants of bridge ops accepting a panel
        https://gitlab.freedesktop.org/lumag/msm/-/commit/e2c94867ec26
[10/29] drm/msm/dp: add link_ready to manage link-level operations
        https://gitlab.freedesktop.org/lumag/msm/-/commit/15d4c3aac359

Best regards,
-- 
With best wishes
Dmitry


