Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707936;
	b=3cdtNhGnE05Reupltg6Hi2w0T/LQfSngT1a38vNNUAklBYUhkUnDpe7E/l2RZz1uVjOm
	 +BVN/Nbbf6WNKQnqcpo7TfxT6lt6cS3nsD1qCJ/VTemLYaAhLsYiZDZV7sOAAaCPAlOsA
	 sbeTQ6IXAbXJReVPXu7hc86SApwOGRPq9lJSqgv2SkBaunbJkSk74tydu58vInXoHe6fV
	 nNjkI/ejKLMsGWkoNOZm0AHhk/S5fSqfql8Y5mcZ6wHolhDj8w9ckVMAvhyhyv+mq4bBa
	 2/+SfCowxLr2P8Lh3NgzOVaxI+jFGBx3KYJYZC8wI+iAJnM0ErplG24bI9wpwqFhXFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707936;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=k2A/M+4/ETWtLWjxBuevmxzH13jQ0v3Yv9an9TDCmQY=;
	b=A35QWI6yhTj2JcFan4/jg0yHt11zvZfpXcHsf43Tgl4a9347aTHgTozojawp7bhBT7sp
	 Qj5TdeNjXkZvGd+3Oi4mRM6TKw1TompCgi2tzpzGh3t+Fy7vMs3X8eaNjxz/FBuOhO5dI
	 RtS0irEr3wHiy116wZpz7Wy48cq3vg0EIfOlT5KzcIe+eZVDotrp/I4ivMksvxBaY6niT
	 Wimwj2RxPgL3siX7gpVIrWhvUowS0BqxMgAyMBIq1PDGqhyUqJm0QF/e75mLj2CmYE8Oy
	 75ZTI4lH9qkRXG0cSz0FHTFAqjf7ak6/e/gaGtNUgSd2vCA4sDWnKr2juivMYegdRyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVLVmqYx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V2cEhMQ7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DD7606A68B
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45DD7606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVLVmqYx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V2cEhMQ7
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5u5Kf1117818
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:05:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=k2A/M+4/ETWtLWjxBuevmxzH
	13jQ0v3Yv9an9TDCmQY=; b=cVLVmqYxdRHqgngiS8vquSy+eS7AC25CnaYW5R7B
	M3hcmLgBteJ3T/N5OJDzF5FD/9vlz6k/guLXa3Is/tnecQKjY3s5t3vHyB7oIWWY
	NuIKXj5NSDJA7s74ixI3+QIKnLApxAyzfahWbsMcPxkA0mYSDhYmR3CIclVE44RK
	k9U9EktY64wL5m00eja1L0qg6jRzKvzLdE78Y1GCGjCq8+3hua1WfJoN1vaHZHiP
	n6kHPAJHwM13bNufyHKJ3m9hk1DPtIYpIZVNQW/tlPXuL+7lzPRXArl914ozaXLJ
	PckiGWvzhQtjnJgOczwcU6PDxDBMPzrBGNpT4qQPRVZunQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m3adee-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 09:05:34 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce3e8479190so8130347a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798707933; x=1799312733; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k2A/M+4/ETWtLWjxBuevmxzH13jQ0v3Yv9an9TDCmQY=;
        b=V2cEhMQ71WGsQulcE7PgeJI67Vh+GNQH5HD7/C+vg7dSDXscYarwbT1ELmaIJ9/Qf4
         NY66KLUzcDtPsRTJCvYq4aDVws89mix2BhZS0CEZWK0SOmTBZRs+XjgfhrNf0L0gnu0d
         EkhaUBsjbhmQ9MlUxOhdTyrN6oWnuLxpPFhLebRDk2Gf2C56EqiKWOkIqjHpqdznyfuJ
         IFOEHxeaxpnFe+43qH7RdY06ScwdpS654JDhDtr+O02kut+JCO3Yk3Zo5RB+Iui+sPpP
         ++X42Sirfa8sPb+Z5HcGNUrlnGqHyzxzAUauLJxSQ4nh/LlxHlNOS9cbrLjLJM0xCdCB
         I43A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707933; x=1799312733;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k2A/M+4/ETWtLWjxBuevmxzH13jQ0v3Yv9an9TDCmQY=;
        b=xskAewDeI/ZP+3srGkZ0u9mdOJRJkuh4yaQNl4nB60ZxfXKG8tQrv9yzMFLQ/vsb28
         H3pnAvjEwEwXftw1t+r7JoQlcjU4Iuh8W7X9TTW1Av/u+94vbGisuvLrpA2CCTfIp5P8
         QpyAQ7scpnt5ju1G8nSVyqVIK8RgVQ0Rf2EU/bIYq+wFJIBUCvt50owTQ9idygUrVFPt
         S/vk/+tvcw0v37/9AgKh9nUY/rJFex+CXRUO8snXkTZ9RzqgvSplRPm5Q9k5tS+GIox/
         tsH5LdYNYGwazDISEMAk1nYHH+bqWylw5grOXXJX9jMyo+K1DCwGwBWYfyk9NY1DZ8GF
         Sp2w==
X-Forwarded-Encrypted: i=1; AL+hErG6BaT5O+tmCpSTX3Jmc+vQUormlaN7CAdAxY+9SQNAbsUaS3Vs9hxgKwpfDMYxAkjJs1ZMj4We/4y+xp0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEjutI5QgqTPTFX/FTpsnq04LEgBVidHLlag/GiNSyDdEuVsMYQ
	uxvHT8NEz/ohB2Lazy9gn+73UvNAyrokxXkTaBcq8ZQjPfC6X0i/BYqWC3ucIYTxqqa/eX7vtIN
	M3BbnrIIGijDcbgSBxBgkiXKIPHXNB81aOH4GmNS7RE5dpRTCayAC/n9oRutG9ndT398=
X-Gm-Gg: AZFdTZdUAe1Hkt1Y0A2X7w41gwKaVRI6KrVh2BlGF/DhR3fXkCwiQ+W0ugviYRS1pyt
	+vTFgTAw8Jz0tv6Zl+ettQ49KMY43uUx87dQP6NNfW9wJK3yedJd5N1J7fTFPhd9PxzBHzhLwsX
	9mCRxyDMcwfoVuIJxk6wKef6jgvHqAI6P8bvqz0jPZLNPSKh7Og5QDc/SJYcaVewaPSDv7XsNCa
	CWfB3hHnMAtuQN60oB2cgGJXRgwnwHVgUy6bsjGJwuvGWsj5aS3wwW3MB4l+xABI6F1UVPFctHo
	d90XiuJVDTk9+p6PJDWBKWHyyo/tZcViV1SWxftZUBis5jiAp3LKCz3KZFnVWhcF43uH718S8V8
	nHuy2m1Y6YWFMF95c0FUXegct70H8zbD/c76Mrk2EcOeF9KK4IEbnJMumR199O9IYEXj5Wy+mPX
	v0NnbbuomdvD7UHNj6LZxYdIk=
X-Received: by 2002:a05:6a20:3d19:b0:424:9fc7:c5cc with SMTP id adf61e73a8af0-430ddf0a3f1mr27109150637.57.1798707933201;
        Thu, 31 Dec 2026 01:05:33 -0800 (PST)
X-Received: by 2002:a05:6a20:3d19:b0:424:9fc7:c5cc with SMTP id adf61e73a8af0-430ddf0a3f1mr27109125637.57.1798707932759;
        Thu, 31 Dec 2026 01:05:32 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm9952867a12.13.2026.12.31.01.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:05:32 -0800 (PST)
Date: Thu, 31 Dec 2026 17:05:27 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soundwire: qcom: Don't program port parameters that were
 never set
Message-ID: <azYa17VJMVmUAhR5@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261216133836.242910-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261216133836.242910-1-shengchao.guo@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=KLTPn1Fo c=1 sm=1 tr=0 ts=6b361ade cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=1vXn9F-OUproeNspORAA:9 a=CjuIK1q_8ugA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzNSBTYWx0ZWRfX+xIsScqW1aMp
 fD8qQIO26cnM0CREvhyrhd95H95u7Uvf+ZDOPa0fEJSCQC5zc3uPiasdh09mJjAUSFCnZg79DsW
 I6JauFKbPkE6f4PlWf1mGFtQ/+bGMps=
X-Proofpoint-ORIG-GUID: sPG0eYZj5x3R5nTASr0E4WZnDOQX5mLO
X-Proofpoint-GUID: sPG0eYZj5x3R5nTASr0E4WZnDOQX5mLO
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzNSBTYWx0ZWRfX5ZAk+8w0q7Ap
 JhdU35fXH0+Xlo7YXK/PADMxtzeIC12Ap2wNW/5uNA3m6nscpsVr7/lD4EUnL2VA2vKhtI5zJaH
 PHhZdhePzhDz26FIg/POXah5xMgFFYNV9RiBiIefJsqze12/B09VWesjLO+BTkjWdMK7AkvceMD
 WfvG4Nrp0Ven7m3hsLnDxxnXsptkEVjIEA4Rxp+UqgmyVKFdGc8kdT3H8x3DAanrjMsJDcDGNFc
 cowtMkduhTJU49tqkOJ1JwPvaY+PxrL0KgvI7WdpZdzCs+qBmLECLltnrysELc3eM/5PTWVoQNg
 ohVJRRVslNE5MBogWqgtzE8O5X7h+UZmRD9g70c9GCLEDP4l6VofBtTTcTIiQy/KWjt+Uc5Vki3
 r6HTElIWFbSutwBe29JcSf1/q1C0lpjX21R6KCikAi+cctWOwQTcw9zGLa8OoTBdbpo6e0uOCdM
 mnvsrtDz0wtowjrHroQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 bulkscore=0
 suspectscore=0 adultscore=0 phishscore=0 spamscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310035

On Wed, Dec 16, 2026 at 09:38:36PM +0800, Shawn Guo wrote:
> qcom_swrm_compute_params() only fills the port parameters of a master
> port whose word length is set in the device tree, but
> qcom_swrm_port_params() programs them for every port. For the other
> ports, it writes bps - 1, i.e. 0xffffffff, to SWRM_DPn_BLOCK_CTRL_1() of
> port 0, which is the register 0x100 below the block of port 1: 0x102c on
> v2.0 controllers.
> 
> On X1E80100, only 2 of the 13 ports of each WSA controller have a word
> length, so this write happens on every speaker stream. Since commit
> 55207a5b6959 ("soundwire: qcom: add multi-master support"), it also
> triggers:
> 
>   WARNING: qcom.c:1234 at qcom_swrm_port_target+0x70/0x88 [soundwire_qcom]
> 
> No other effect has been observed.
> 
> Skip the ports whose parameters were never filled, which have port
> number 0.
> 
> Fixes: 128eaf937adb ("soundwire: qcom: add support to missing transport params")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Please disregard this patch, as Srini's commit c447280e4d58 ("soundwire:
qcom: always set master port_params.num") addressed the same problem.

Shawn
