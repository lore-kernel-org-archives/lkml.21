Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015832;
	b=41+xM0kgecJPzzi1dyDoNpECqxG9euwjS0cHZLNcUAbvPuBftu+E1u/VZ6Buwy0Z5P5p
	 RtcJ9hrddK20iBCpIoLtP9WW/Q+VrUH1tTXpb7NDLTSAZftsb9+8Jx2TNG8wsMdc7nmPU
	 k+Ps6INcm1xxNZJ03DAA+o/aqphQWxZR79To7HIWsQwkdlFbhnUqJX2QUm1ROaY6HEn5P
	 LO5/QqvpQXD4m96+CxbB4P18+El6jdgTISwtgBjVDv1BWNCaxAaIJMa4UbTwGhpAa8dNk
	 e9cN4013q0czjfV59HZqJ0ONmMgccw6xoxHHXyaPN+0On2lEZcPFSfGU2DzVAn6uPzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015832;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BdRuGl8etGN+UsBG6j2SFnJWmfkzRUGZQ3MMX0I3QD4=;
	b=rC8TzdqJvfX1LQRDfIKOqyH+sYkO6YwR6RNkG3sOPGQRLSkbIdCZYt9gsUZWU/8fF240
	 lRPGh/nkSC3qOaUYrv8igPR5SubHGC9v0jk5hpXBreelI8+KknRCGzYmePWKcqQ0Wsfwp
	 C88Lqs6A5yk2tkYCVg9piceaca7h7y09yK0fDsZsRcZdebX8b0471MfUzfGBOanSRtWdD
	 9oN3JiAA9yh1ntctBOZ9Qv0Y1DMmMAoA+MPfYXAYYNVWsx7o4i01/kNdTNdT8o0ZjifAD
	 PJcpuZmvS10jLrmZ9zpzR5x+dpyobemjDadl1SCSsbY7Y2o4K4lPE+DcqcSGnyMNxyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nmpbs0Hv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iRs5goqr;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D29F3606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D29F3606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nmpbs0Hv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iRs5goqr
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5Ghgw787188
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:17:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=BdRuGl8etGN+UsBG6j2SFnJW
	mfkzRUGZQ3MMX0I3QD4=; b=nmpbs0HvKiUlPjsb5Fg+8HtoR4efAt1Ci/rTKeKz
	eXeWLBWcZzKcewZ3mlCg5fVIKElGCsLjuzK9pH1SwIt0nqjTbLmdTMRNbLjpvyly
	Vxi3APAAxlIygvMVuekcEUvDiBFAuuCQjPvv4OVTXyjTGRInsTbZYbunxzVU3sn/
	24OASqVPVF1RlnfeV/mUAhXM580fHeBys+gUQNVMRxk5HUS8DCaH2UH+aXWxaQ8t
	0Hr/vkJbRRLdKeRDpEgk1wd04k8f9X+bGFlDIV3U/L+f9ZNk7ewfCOC3wWa6w1tR
	mC9/AeQIi9ljv0SAeZboKLbQqyjTyw/BEyeGALZw9hPzNw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7r89cj38-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:17:10 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso15420192eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:17:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796015830; x=1796620630; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BdRuGl8etGN+UsBG6j2SFnJWmfkzRUGZQ3MMX0I3QD4=;
        b=iRs5goqr4jSsr1PUS0m7B6dMr1/fzR5rG5g1c2bVNXO/88htMZ0672CDqNm4D0GeFB
         0xIl4jiORHShKWmp3+RZooNd362JT2nsAdsldR94nTpNHlbdbdQmh2vNVPwE9p/WpZVy
         lOiuPFwi0VDVlqm2CfO4GDLM+1MYHTKRSsukeqkB6TvN9jRp7jMS9pZrdyUlpmp8fKwm
         sRln41uTcPeZDaNGnCviUolcDEdlKpRmopY9UVrq9S+Z1cZAxcA3vAi2peCDuVmYsT1K
         kO+3Tf84KUG9KlO0H85JNiRE2hOpEfn7ldM27TfCPw4renbBvlnqUVbEX/MXz0OCCuKb
         aq2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796015830; x=1796620630;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BdRuGl8etGN+UsBG6j2SFnJWmfkzRUGZQ3MMX0I3QD4=;
        b=JwfW1Newe966h4MXuq4fEg83OM7pXKneTWQO3efWzHYKDN6sSERiHFd5thsB/qXeHE
         8ikmGT7pYkEaOjbMUnjga9P85xYkzPVGnadggHjTZYvOJMWYWtmrB2B2bYTLlKHfhgPJ
         LUQMd78yGwh9i52Lg3pA5UolYwxhTZd6LnDNuZJF8CQjWIDPkrs/wGspRHXHM3h3bMPd
         eMT9camp+XfOqGgxq2OVgveLYoYsBw+CpWNQ7QP8tG7VWC/zZjO9aglQRDjzGgAEk0B9
         lt5k2rgP7GQEIKmqXopyy/wi9eF8lMx6XYU0/nPykwkb+ciqkh451maZ0AZfSNvNb0V6
         01eg==
X-Forwarded-Encrypted: i=1; AL+hErHcwennxTawoHrf0lx1D9Rs4UMAjqlOh7NkI6kht3wSka4RUOUlgNddk4cViRjLzHeBLmnSENnO6iwsrME=@vger.kernel.org
X-Gm-Message-State: APuU4Z9l2tRxiTahffcvNzdhHv8eXJeWzXUNQa8R8B8AuDymdG0k/7F2
	TCHyTGcEJ/P7GALVuNFCFxUeQMEGZ5HzIrLSF0a2dJiYoXs9fbI1NmAxJAZ7sXxm86RI2JJhzh4
	PcQvJfigHW6j7TOngqJpFk39I6W4YSKOv6bVT1lx98NCvT8AVxyn47glsir2IGbF8i4E=
X-Gm-Gg: AZFdTZff6syZgo7gSOUfrLiv8iQfYg1miah/79RDzfwOPHwMO55XERQ3WIHRPdcttV5
	k+1Cf/Y80s3awS+xyR0nGISPPYfFiCwW73+cjotXrk86di2ukaBwtk6HoiQQ2ZDKYe8ehQnZe/f
	wv5uCgZkxxUCbiz+FGoJ/DnSTdfHwCBfitfDtYIysjzdqHfHFCSy1GJlrvWiiPk4Gl4lNzk+rSq
	vIkVojwhbFXSynvwcqCOHgRRRxTjJrx8LVsVK5tIDrqEWsh8f+aL1dWVTEjKWEyn3SoxsxxGeLT
	ElEgxdpAIQMesNyUFA8Lc4VWTo7BxU2uu1R1GRPa70o54JW8ophaufR92aShuwBwsJbUGb8Fxcd
	+5ND67r19whcUF1jWv6YNn+OceOJ64R1I3l0JOsagEXOmt7fCQ3ah2q3kADb1Oh6wWsuMksuCMr
	ffZKIc2Vb3H6hqQ4S8
X-Received: by 2002:a05:693c:69d4:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3856c6b41eemr30924532eec.4.1796015830105;
        Sun, 29 Nov 2026 21:17:10 -0800 (PST)
X-Received: by 2002:a05:693c:69d4:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3856c6b41eemr30924516eec.4.1796015829643;
        Sun, 29 Nov 2026 21:17:09 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm83461007eec.19.2026.11.29.21.17.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:17:09 -0800 (PST)
Date: Mon, 30 Nov 2026 13:17:04 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/3] ASoC: qcom: q6dsp-lpass-clocks: Restore clocks after
 a DSP restart
Message-ID: <aw0G0EFUuE8D0Xtj@QCOM-aGQu4IUr3Y>
References: <20261115032027.414953-1-shengchao.guo@oss.qualcomm.com>
 <20261115032027.414953-3-shengchao.guo@oss.qualcomm.com>
 <179570543630.142532.4469079087447157143.b4-review@b4>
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
In-Reply-To: <179570543630.142532.4469079087447157143.b4-review@b4>
X-Proofpoint-ORIG-GUID: U2JJVJtPLJnrm3aUlGAHZMibOwRcijbv
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAyMCBTYWx0ZWRfX3z/r64P0/q0R
 DezSyiI1fNyhrxqZ5tR71cLGAnR7biulUgFSxqMTC+0SJaS3PSbsGNqzwU1eGequ0OyWZUAMxHs
 siYGhXDRki16FUJbeYKrYmMOYQJpJ2o=
X-Authority-Analysis: v=2.4 cv=Eedd0/mC c=1 sm=1 tr=0 ts=6b0d06d6 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=4Zr6LbBPiZVBqX2TGIMA:9 a=CjuIK1q_8ugA:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAyMCBTYWx0ZWRfXxbtqIiprucee
 k4KAaagUTYhDKCg2oiXcQs7FBiJcCgz/DQ5dvZ285TQwO25j75EWtlFiucfQWVCa4c17E4VvCQB
 GdKLITIszfBwk6tH3DGd4SJb/bqVJT2y6aE0iUOjTNKke/TJGeAdJls+5CqxyckikVZwaO8KPdu
 hu1skZ1c7yK5B8nNhJEmsLT3E3hTQnYDADDLgPZBZVe/ou6aA63XNcLeMmeHejK4bVQIuAfzeyU
 ui5yjZKFufKCeLZ9VwUYTndWzknUNGpjk3zggjjJ/Q14IUGo8htRVSTzobuA73m4ZX8ovoyuWkU
 2IjH5mZTWzQTFLvMrMtG9Tu0vzjL4GXb82V2iOUbWrPx8/+JEw49Kb9fc4sbSlEVvx/JPC4SDgc
 ipeZMwL0Q+5e1QckaDT5o04uLxmFFoalSV34wBvV7R/Tj/v3D1lQvQ6Qoe4K9oUoLaXqXlN1MUi
 XXQ7q6nUp3BMycCVYug==
X-Proofpoint-GUID: U2JJVJtPLJnrm3aUlGAHZMibOwRcijbv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 bulkscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 spamscore=0 suspectscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300020

On Thu, Nov 26, 2026 at 03:03:56PM +0000, Mark Brown wrote:
> > The DSP forgets all clock requests and votes when it stops. A consumer
> > that still holds a clock prepared across a DSP restart then holds a
> > clock that the DSP no longer provides, and its later unprepare releases
> > a request the DSP never saw.
> 
> This doesn't apply against current code, please check and resend.

Thanks for the reminder, Mark! I will send v2 with a rebasing.

Shawn
