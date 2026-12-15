Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337793;
	b=HD0A082of8f2jJG8xHRGlVMQTfv9JaCNXME4iVoj9Vsv3vRaSn3xgOi1ne3efG5Jy62m
	 ovpUk6/8lqKaOXYPBKUEQ0YxDjp0VvddPce/7mve92fV0JhMemBHr2rXdMD/5Iw5WIoex
	 yrA0xZ9+4ER4Xx1HLgCVzy0Xagtzk7o7dclVjftxawQi/jo6zlcr+/WE9e7szCPxU3twd
	 63cFAUNnDbRA1Rp6NRMcbrlKUJJaNtiAE+BM/jPOaZHRFve6LoB2RTdZGbfMHCqMjpPt4
	 Imt/6dAF19UfFLCmX+fSv0viHCaBrt9xCBKZCI/QbVXcIkKOwhYYboe7EvL+/ISNn7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337793;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=l5NQOFP5qYLLB4Nqx6KelFZGN1a5n1h9Jgko1fhQvVI=;
	b=0zuF34Z/dVsydL9yKxBCSvibfLE5v3i3+Mss96XgJrqxau9TQI4Ojt4o5SeNfhgflCww
	 ipXPxOr701lnB0mka9DJIQSMFekWA9znLrKjj2wYAIbNlFf2gRLGH3xc3uh4OlfvEEBqA
	 /D/WIOkjwp1Ucj+GN7m5DGj6aO+S4qMs1EVkH8lvLHNfkrmja5PyN5yd6oZQpw2zH6Wev
	 DiqNCWh73yKKH1rW690JIGOdOQbu7smzTJ2SaS2Q3Gc8EU64H0y6XuoYdj/JS49lTNu7i
	 1hVJWFwOG0AiQMcIrgsD2wxEpmNr2DU9JovVCl6rxOFltqGu1Vuoh6KdQkpeN+NN2AQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A1UZLX+f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="HC/ZSs03";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C49E606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:29:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C49E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=A1UZLX+f;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HC/ZSs03
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8sG8W4126544
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:29:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=l5NQOFP5qYLLB4Nqx6KelFZG
	N1a5n1h9Jgko1fhQvVI=; b=A1UZLX+f8KVbYzb7Uq182o1WQk17w6/ozF4mo4pu
	Fxqy7R6KId1EKGkOk2FdIaN/+xQFG8t3hR7bpiIWGnLl6VerupkMx00w0hJ7WNhG
	v6F2RtI4+IHzZwD0DDujkCoOUQsqe8xgOSL7SPyoUhywYJED7hVpnxB1Mj3A3u+p
	9Fl9BpMdyW2Db+/P+1n5wXJw7dKiROqVq/7H6wjlw+M7V8u0JbphmV35z3vb0wa4
	BG1gtIoktkFBFS0uTmk7gu7FrzTHfE9yyFojXnylz4jeCyVd8lSRieAsnAAZ1KPp
	akPWXHFKmohWRHBior4rTtrld9g0AqRAaqV1l+8w+JrKWw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf2t1e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 12:29:52 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55ea8213ca4so6525581cf.1
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 04:29:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337791; x=1797942591; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=l5NQOFP5qYLLB4Nqx6KelFZGN1a5n1h9Jgko1fhQvVI=;
        b=HC/ZSs03HqNCyxXWmv3CQWuL51z5onTJ5zCDv52r7Yg1qomEbIHmD3NrA/u6tR0hya
         8mwAFn26aN+1k07uwEB0O3rQVSYYAJy9AxnoWadYplvie64w5ANONm5sHaIo3YDk5y4Y
         k+47WxqpqLeMmG7kwSAJN9UYvIkO+54/WUTP0LjfWK6cqR1rFnblKSv30ue7Y0Yr29Dl
         5Pqrkr6C91TBCeorvYaYmmZr3q3Uku4oB49QmtCk3A1xmobpoSefSrD79VajUPm8eeP5
         34l6M46rWp6r1sQ2/cwBsLWnCA6fdL3GJaOCF0t36AcSaXSzQMEAaJgN7LZArvkjC6Lu
         9lpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337791; x=1797942591;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=l5NQOFP5qYLLB4Nqx6KelFZGN1a5n1h9Jgko1fhQvVI=;
        b=tDkvDg8P8n0QC2yWmXpNAoa9ON/XoNAEpNmsXq6zdz6rAQnkFxWuXbVTgW5ScFe1zW
         T61ioFKC7RC+EGvCc2eZrRusKg7JSb1zg8YczvjpGCbnN7Yvlv1UTSkAGEln+6gA71Iw
         WDPE1iyGgwXuNvbdsAPjHAt0MoFGoViqQ5JYeJ54EaMcUAi1CdMGsp3lw4qtU0/f/UQh
         md/tBzLtB9y69hyBJObdTiyjzNNmxRfzB7TgCVjJ41EdrqoDR6k0LI26tyXHzN9RUMnB
         A7Pqmj3YpbF+bvnxxwRA2dG7tx5qB5+5XS4ITqE9AEgEiaNUrE5Qx5ZXTetF9a/UmuWN
         TEnQ==
X-Forwarded-Encrypted: i=1; AL+hErEEvggZStYMPKHf5bbA9pE+Jhf78HHSvnWIyUlAX/9dshAiGDlhjV9GpkNprBDJhtEwq00KVNhiX4N+1bo=@vger.kernel.org
X-Gm-Message-State: AB4q+uFohCGI/aV3sSYhkbOTb7xGzy9d0/grx5YBwRFzN4yepkXTJ7mq
	4GMT/dkJRFwaBKiLUMPXwIuLhS4fsZYyABL6aOtSAZsOIKXzGTemUkoroPVWfRx3hQjSPFM9B3K
	iBBL5YOtZGnrDrK0q/u2CXmdtgQ0ArvWH6JRDNaoOQHzeHvrT5MI/qEU7OLKcKpdMycM=
X-Gm-Gg: AZFdTZcH28UWVbZZ7lxhVBgAG4Ca3d3tJF9oh6I7j3QxnUwxgVfYktG4oS5he39kZCX
	k/Bds4w5SByPp1Da96S4iPnzGflQZEQOpf8taFj3F/P7q5tarhwE91be/ukWu1s+z+7sfpya0En
	zmb8hsNTSAEFZmNwtDk/+WhpFefckrR7xVWntYm9ZSKhk6/6dEoUQefQryZEDIIrd/vdGuTKVff
	6f/wzk0gKPkwKY8Lt58VxP/zT1kMkJ4FrzlmgnW8cnBLmtOkEosQkbLLo+WLQ2enSzVosDOwB2v
	4bbC9oXIacrKqDlBLY3zkJgVxUGvfTXl1yUoGLJ5sqg5sMuXxbVeVDoxHLkwpIbIGjQJB+ejuVp
	lHHKacLpZmHZzk/qm2xISb1EzecGHgU7wQzbL6CYqqdhPhxq+0noc4Hr0vtntyiFHSnIhaGHPWg
	==
X-Received: by 2002:ac8:5a4c:0:b0:534:e675:4712 with SMTP id d75a77b69052e-55eab5b39b3mr138825121cf.52.1797337791194;
        Tue, 15 Dec 2026 04:29:51 -0800 (PST)
X-Received: by 2002:ac8:5a4c:0:b0:534:e675:4712 with SMTP id d75a77b69052e-55eab5b39b3mr138824621cf.52.1797337790452;
        Tue, 15 Dec 2026 04:29:50 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8968fc11sm68620895e9.0.2026.12.15.04.29.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:29:49 -0800 (PST)
Date: Tue, 15 Dec 2026 14:29:48 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Tapas Rana <tapas.rana@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: qcom: qmp-combo: tune glymur USB3 PLL bias and PCS
 power state
Message-ID: <zib7lnrpjafilasjnzjobv3pvqjxiglvoseoo7s6jtxjkganzo@kxbqeulm3w3u>
References: <20261211060824.538995-1-tapas.rana@oss.qualcomm.com>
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
In-Reply-To: <20261211060824.538995-1-tapas.rana@oss.qualcomm.com>
X-Proofpoint-GUID: C0Ejl1HQe0zfHIrEfQ2zak23UtCQ1iJ9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX+TUlHS2PSnfd
 ttbpScBLgk4sYvqBk5YZ+DqkpLk4rgcGuVvWXpV7gB2UKUOVu4hLvt1DQqOELL4Vg3/nGMf9T/o
 ohh1fsDPyXXLBK8Q8RkbbvXyMFzLIusZxMDb66/DS3lcIhTLewhNvmCKBodPs5s8f6QfpQpgVFd
 Er1GKHNaAuQqVFXsYwICDoNchCs0MWhKM/Dd58Vt+tQC+ZhgyV64EsCjuX+1IFCsghhLm0DKJZC
 UqpatrJESxr2j9MtsEWHCt2tAs5AiU/k2jtyrwcx7EJf5bj7K9u0mfJuOdeqXROrzOYsezpMjEw
 yWMWqoicDuzB7pPE2yNbR5VPkxZ7bYJQak+qi/kUaaLIYgCQEacy+wvhG/TcODbP34i+Y4YuCRF
 EOIXOQFQzGvhrzS7oPzc6wciC8pSJQ==
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b2132c0 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=XvTTbcG2mKdhg7I4BuYA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX6SvCjUZO5EJS
 Qcit4k+5bhNA5ZedsyI2fA2AmHkssGVtWg7FJ0FSeuV6EfSHPmi1+71d8Ufzc9cD9qulnuxGSzy
 71DhBFIBVybF53RYSOJMf7Pa+rEFyJ4=
X-Proofpoint-ORIG-GUID: C0Ejl1HQe0zfHIrEfQ2zak23UtCQ1iJ9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 phishscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 spamscore=0 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 26-12-11 11:38:24, Tapas Rana wrote:
> Two registers in the glymur USB3/DP combo PHY init tables are left at
> their power-on-reset (POR) values, which differ from the characterized
> targets. Program both so the PHY runs at its validated operating point.
> 
> QSERDES_V8_USB43_COM_CMN_IETRIM sets the PLL IE-branch bias-current
> trim. POR is 0x20; the characterized trim is 0x0a. At POR the
> charge-pump/VCO bias runs well above target, shifting Kvco and
> charge-pump balance off the characterized point and degrading PLL lock
> margin and jitter across PVT corners.
> 
> QPHY_V8_PCS_USB_POWER_STATE_CONFIG2 POR is 0x0d; the target 0x3d also
> sets G12S1_EN_VREG_USE and G3S2_EN_VREG_USE, sourcing lane bias from the
> shared lane LDO in the G12S1 and G3S2 low-power sub-states (P1/P2)
> instead of the always-on analog supplies. Without them the PHY forgoes
> the lane-LDO power optimization and loses the margin downstream blocks
> expect in those sub-states.
> 
> Fixes: 5b289913959b ("phy: qualcomm: qmp-combo: Update QMP PHY with Glymur settings")
> Signed-off-by: Tapas Rana <tapas.rana@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
