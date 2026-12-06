Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796553509;
	b=gfshWvj+R8Z+kazPt0uhCUPg8wj5bcLxl1gwB/rP+VeHZGp5G7beEFzpVxTNjVQ/0J2X
	 LwHrvM7Yh/BGrIpYRIPS3y2G1yfOxiSRSt52BogOae2VJo9oBD72Nhq3hosDnnZ1M36pP
	 Y2Q066tvzvKgYx5kcBQcKoflBOJ1Cx/xCzjtfWqGqeYa0JEiLGFm8gkIxj1J8axlVyEks
	 gkdGqnbMntReJxD3PC9rAd/sLoFfLwk8jdTb+p6JosBT/hovi6ojmzqjHUg4uWIbRI+2N
	 wL5DwiMADPKYVO53xfXo2SNcSB5O145+pk2Rr/gNdx/lFF1r6AWn548Ca7UYiw3Tmmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796553509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=06oQr/e/56dv0xxJKEPN3m8pUbFt6LEW2r3uwpEdsvw=;
	b=E1PUXeCqnwEK+4h5oT430h8WRzw3gfGlh0nkDgNt1zhSWY0a/nCNCuE0MIpIxajFR0b9
	 x8yXYegr5423k9gHISL86hf10QYTpIXgBHTIK7tVfvqdOi0Km3W1LRfzfp2vAAW9k63wh
	 Hq1S5A0CySqn5SKgK0adiNdeBDknB/3bwtQnhRl9jt2bBgOEL17G7xZ/sQz7bo4rxJp1Q
	 RhrDzu10XtJHY8C7hTpodNHeb6XWcS/1gu8RGEeTWLhCcL2EnLHzeDMUdTKc1gGf/7hSu
	 uH0JaH89e9DxrhuMzJPAQxKTEkgJWXn7FgIZXcVB+LudC64Kl/QCVdYUVX3RjdqnBwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kGyJaXEQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iVAbIjX4;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD5F5606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 10:38:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD5F5606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kGyJaXEQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iVAbIjX4
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B6AMM0j686712
	for <linux-kernel@vger.kernel.org>; Sun, 6 Dec 2026 10:38:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=06oQr/e/56dv0xxJKEPN3m8p
	UbFt6LEW2r3uwpEdsvw=; b=kGyJaXEQVxQkq/Dh/GAi6PeJCyl4QblZJkDGoC//
	WNzfqpNT6kZ187W7fD/rR5JxC/aY+AKz8RLEVxu0Yh6cxup70unPKxmFUtzaBt3J
	C1VqQGQSrO8J5uuM5aKaehpX1ZnK0DnVDL5/Uxy+5bDQrahh3/imZP6usVoaRrjV
	IsEYHExuYiCyvQlrv23gMmqERhj6E/ps7j3rZydpIYOaFZiaVWbAbxlhC/Nx2vCV
	6ZkITZThsTxNPYI0+pUZb9F8n5PhaFopwvekE6mScbm1ByiokPZK63Bpdb3FpfUt
	UalA1V/mGpcDnnk1ddgV9KhPilUWZKJqDjlsmgWX1UCNuQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbn4uh93-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 10:38:27 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f2373e9b4so266531185a.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 02:38:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796553507; x=1797158307; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=06oQr/e/56dv0xxJKEPN3m8pUbFt6LEW2r3uwpEdsvw=;
        b=iVAbIjX4XLQsxCpCi4HW5Q99MeRhKMiA08hb9KnKVn8zEIm7A9GOkFxvGT4ibMuPVv
         kauS/RJv9fa2UR/6xq+PPZoWw1sdSo+dKtIM5nRtnvAHL0yKJ5Y3Jthy/nYv/vggiLRp
         CWym/H0Wt/zdi5Ys1cZl0w69Fd2msGwKp2spA8QUFWUuC4+M4rLrbPTeeX/EXJpUvaHY
         p1UEJubG5bYPR6rJ7Xvrjb8JkYrsnXfvu/Fro6avjFMFO6aSApMzDZq8/oFyHl/0cbFi
         gXPzSyXOZ8ULQHsEJ8NHqfK+pti39tyXS9QeWx2owG9bc/0bZ+uDNYaoPLBGFccpAAbf
         JfDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796553507; x=1797158307;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=06oQr/e/56dv0xxJKEPN3m8pUbFt6LEW2r3uwpEdsvw=;
        b=A43x9IBBigX0RkQrxW4SvPe1HrRgCJ+8vdegX9TnxfuMSBbr1uxkR+PIYDqhgN0f7W
         IKOBrG291DFHwyEtIrqipiZ6254LMG9LD8uWjtHZOixG9ndVInfD+3eVtXhNi/eH+I9Y
         Yx71/ka7/QS7kr+ZA/UdssVDGr3enQSWP9iJ1f+v/tsNyXWk0rksf9qe2x73pB8D+1sU
         /Oa3bRO/EllucCXC1HTtJtQqvRLsKcKARRXONCQTli3TQCVn3w80QJ/Jnm7unRJNMotL
         kNiANBM3DndNSXFsRyCcYEPMqeSRonCeMxonqDkX08lCWi2eqZ7X7zi3WST3pGBzwmTB
         YRmQ==
X-Forwarded-Encrypted: i=1; AL+hErEci93uSgOK9Z+kNTF5uGnDcC2QseNFVb6SR4yDPCHqU/kuN9UqKYpLRcJ61WTphASzFNZASpVWN+3cy4E=@vger.kernel.org
X-Gm-Message-State: APuU4Z/7KApG7k+lJqpR5zhU9eg1ckHy98Q1ZZkCvrpqEoB+Z6MTK3bm
	53nyfbdR4ubN6j9kh5wSu1IseaZuh+k1SSpiEGz10BrHp7JOfHqciCM1xOLiSHrhM504VxDIrcI
	loA1UoGaUrD481tocTj77HG+qXKqJrGXV52XAGsnYWG5/8CMJRUHA5zcTTvrCpajG28k=
X-Gm-Gg: AZFdTZeghyoDwVVCR6giqC9riA0fn/KtFkDKLFH6k9yGrbsI7pgENIXIGUktNYl9avj
	u3H1O2iBEBZR/6xJRArD18X327Q7CYEzddQD+Re5Sb1wUF+vSYx3Vo9OPQaaDwlemhN4+X8OfHX
	dG98V4ztT3HloxS2AtsxFVGp3iCgkpoLucI3bP5e/KdeHWu+IjsLA0cunNasfeTdWvarFRHIPPA
	u5cFvoUzZHLz72ugY2LIShk9T0D2Y9SWJIyOZrLjODVVpuIVv2R4Njng/b+RVKO7jb/Q/5J35TI
	gAddzGD8ebZMFSrUX1airVjFCUDvOdhLr7D5Yb11TH6vrFTnoQbS41Xb5AxjY3w5s4JJrSn3XHB
	kaAiGs45EknvJ+P86qv+552FZgbuDgAwH/oLKKH5h/8//0IO4OV2rJ5tIaBFgyTmuA4DxQfkKLh
	87GRPPUH4mzqU52T2dz/1DcwT+p6volYLehQSWr6O36CODKdSrbs5VHBv395b6
X-Received: by 2002:a05:620a:488f:b0:949:74d8:470e with SMTP id af79cd13be357-94a8268864emr1072215185a.5.1796553506738;
        Sun, 06 Dec 2026 02:38:26 -0800 (PST)
X-Received: by 2002:a05:620a:488f:b0:949:74d8:470e with SMTP id af79cd13be357-94a8268864emr1072213285a.5.1796553506277;
        Sun, 06 Dec 2026 02:38:26 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a721f4sm2205514e87.37.2026.12.06.02.38.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:38:25 -0800 (PST)
Date: Sun, 6 Dec 2026 12:38:22 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Jessica Zhang <jesszhan0024@gmail.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        linux-kernel@vger.kernel.org,
        Abhinav Kumar <quic_abhinavk@quicinc.com>
Subject: Re: [PATCH v9 02/29] drm/msm/dp: add support to send ACT packets for
 MST
Message-ID: <4fwzyimpuiwtkq73tfnta5g75ny4c4s654cz3eusbt4edosuog@64lnjtsmxsp3>
References: <20261119-msm-dp-mst-v9-0-ca61be4edfc3@oss.qualcomm.com>
 <20261119-msm-dp-mst-v9-2-ca61be4edfc3@oss.qualcomm.com>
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
In-Reply-To: <20261119-msm-dp-mst-v9-2-ca61be4edfc3@oss.qualcomm.com>
X-Proofpoint-ORIG-GUID: mCi8C3UoOX3mxAGyZB2slb1Wt0KeEelf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfXyx3CA9hOWwaQ
 +qcddahW2XSApzdcNGlIq6tcVZD7amxO+Tp5Sj+T2jgxhp7YPcuGWuKfRGVc9TuFfsJSY80eBmC
 lU0NwoUiyw2wWQazhPlgMgv55FAzEpM=
X-Authority-Analysis: v=2.4 cv=QvLLTlyd c=1 sm=1 tr=0 ts=6b153b23 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=COk6AnOGAAAA:8
 a=EUspDBNiAAAA:8 a=CXPGfuEPe1jOflqu_poA:9 a=CjuIK1q_8ugA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-GUID: mCi8C3UoOX3mxAGyZB2slb1Wt0KeEelf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA2MDAzNSBTYWx0ZWRfX+wPtIpfSA09I
 y4QHAJBrLbFV00xlkTi0vyd7QnU93eVkShesTCCPcaNOtjaNbjrNUb6HS5qPvbuxpQM5Np34fJE
 Qkvq2nI9+C57BHW6THz0wMa9NSv19JBvgU9DthIHjAJbmAD7IeJ8mMvKZrJtvTNw+TTEFe6djV9
 t/KsfQgaSx8kCPJrnxdGuwZQx9S0vF7KYhPhgGBIqpDeH5pk2UTpamqNMtLK8WM9FieJxFxpClh
 bYok6RGzDBuiyN3pMxosqOJmPsGz/vSfYTRVFCbVkqZvyvMEGZpFzUD75RnO1ODHwHiHCY6c6Mz
 xVzxDwXd2Y2RWVObwbnoquVSf4lCHnvwmo52z11AO7jgjNUPoQeRUq5cmhMvh3hMBC6UKmNnIpZ
 HyBAODtAfZJtcYD5DckYZ9vZ3EEnB0P4sQLjgfFvI5S+7t2equvVbdnYx2mkf/bJvR45ZM8U2M5
 D+5Shi460lPJ9VcGu7w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-06_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 lowpriorityscore=0 clxscore=1015 suspectscore=0
 phishscore=0 spamscore=0 impostorscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612060035

On Thu, Nov 19, 2026 at 04:24:04PM +0800, Yongxing Mou wrote:
> From: Abhinav Kumar <quic_abhinavk@quicinc.com>
> 
> Whenever virtual channel slot allocation changes, the DP
> source must send the action control trigger sequence to notify
> the sink about the same. This would be applicable during the
> start and stop of the pixel stream. Add the infrastructure
> to be able to send ACT packets for the DP controller when
> operating in MST mode.
> 
> Add REG_DP_MST_ACT, the ACT trigger register used by this sequence.
> 
> Signed-off-by: Abhinav Kumar <quic_abhinavk@quicinc.com>
> Signed-off-by: Yongxing Mou <yongxing.mou@oss.qualcomm.com>
> ---
>  drivers/gpu/drm/msm/dp/dp_ctrl.c    | 50 +++++++++++++++++++++++++++++++++++--
>  drivers/gpu/drm/msm/dp/dp_ctrl.h    |  5 +++-
>  drivers/gpu/drm/msm/dp/dp_display.c |  3 ++-
>  drivers/gpu/drm/msm/dp/dp_display.h |  1 +
>  drivers/gpu/drm/msm/dp/dp_reg.h     |  1 +
>  5 files changed, 56 insertions(+), 4 deletions(-)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>


-- 
With best wishes
Dmitry
