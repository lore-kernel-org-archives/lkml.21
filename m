Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028241;
	b=TvONZ8asMEqE1Kdza5fQD4oJzTfTlLeV/cbsebtnmJInVuCO+h4eaq3bSAYm8r0gD8ei
	 utn0OrxCm2Om+upFm/b+L5L4ZEE0MgNDauGqhnwTMO5GovzAuY1FIPMnwmXuZJ3RUszeP
	 YAklzyBwZmzAY6KKFmSXjl7Y3+mwql01C8f8pGJOzD7QRghwH6CgDnpHEkHR/YRuen1un
	 ojZllGrL47k3dYSm10cSM0QvHvprWQrQdk270B8pw9FQUoLhsO8QOL/sjFSBEn/0zDVvH
	 J2vkW0ASNa+KeoisZIeoPq5lhaEOIyydwrNT9MPhxGJ3QwqklIal5O09B8TBUuPoZGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028241;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FARC3ItaaBTrFgnSgCcNdQ8d9CEDAoyI0GS3PPjbLGo=;
	b=cbJJ1hwpXZafXyqMuZdw0Kk3Pj2wjIHvuQEUwuL/JAfnZnADr++A1vKmiUFX0/8QSlpv
	 zuCGiHoKgW9Dp9FD1vq5qbsAlU35wEiA+f3WafVqtd2SQyII+nT790+PoqXnuKitqOvwB
	 RLfAkgGmD9YwHRcN5EcONgNwZ4zMKRDH+IUNiaZXG79Q1NFnK+csknBHbf78SGIxG4gPV
	 y42sWTEd4jgO7zyovQvj2rm42jsYcKj1whdTRbvRB9Sm37NvWdiSCNcuvUww4SfpJP8M5
	 KjXru76Rni803DFBsyqaHKqUGRj5TwVnDEL3TmRuOGLU8IDTVpA0IicJph6vab1tYOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfBN9Orp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brrfVzUs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BA75606A686
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BA75606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YfBN9Orp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=brrfVzUs
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GLwK2039619
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:43:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=FARC3ItaaBTrFgnSgCcNdQ8d
	9CEDAoyI0GS3PPjbLGo=; b=YfBN9OrpAGh0hglBQ8C4+xsTkYRN3sS3tQfl8+oX
	MBPi81+aBlzQfp+fAwiwVVnj2ltMf9RHwwTZxVpucHwAOQSxBH3dFW8kC/PfV6eX
	evBpQW2A/cJHSVTgopzDJk7RkVtMPxEhDgqgvvR8Ek/YsSlh7KSrK4ECZg/ws219
	M3lvRxU2LAqzIg3bYUwnMsx6m3CMOciz0+j04qEU0LyQGdnZxbw7g81jjKiN3Oyj
	BwoSDvaDCi3aD+fHUZExBCMjj62dQpBBt2VPjowMinQgmN3Gp6ajKgTufvEB8HBz
	eAgg2sav7p6SvL8CjsEu/WsjvZk4xxa1BVv7k54b3CryPg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qurs3q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:43:58 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386b8624cf7so3465058eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028238; x=1796633038; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FARC3ItaaBTrFgnSgCcNdQ8d9CEDAoyI0GS3PPjbLGo=;
        b=brrfVzUstGNey4J7jQNRxx0IwR/XyurEJCloO+O/edAzotAHkGfxrKNc5WA2DGA7Sl
         5Wc9JJQ0fKSgceF46mL5vKL45NHkppp02bhIeWNrCnzFbQMZsCHedanMNDbKGfuegVst
         OdmpaMfALE5RvkB8CftR9NGyXWXx2/sDPj4ylxUiGuCtHy4ZQ+NR+KYWxFwZ2f9/viiD
         lrdCVTXSaYE5QCJrAR60rbRZ33Wsy8QzbJXITuW6s81gH5iZV2bgdJN7XpRYhRP1l2mL
         J+C6ZjAoiFUMv7z8NJGZ950LcoZRFawcIQlZ2Yv4tGZGF0ncImgVY142zJDG8pa87vHu
         P3DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028238; x=1796633038;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FARC3ItaaBTrFgnSgCcNdQ8d9CEDAoyI0GS3PPjbLGo=;
        b=SgKrBQ3B5V30oQgTEhyTaDVm3w+371dgOeh0OwFShtEpDFAYcKljbpn/HSjNqy8Z9F
         9I6acClCyhc2vXtR9UvQ0j5GtRc14LHZsnk4A7rQRCRX48LzTX0DiSBAvgajs6SkwjmR
         Py4oj2PhEqnbWH6C6nzQgCQ6KgVItCH0HTQA0mWokFV49jmHfa+8hc9EPUAhAMbQNNVw
         vRSFHwZYVXhwyH37jIKNO/OOUSbtKCHdpkIO8iOWOUwlceHfW3uYsvYFCBdMl5dPGlmB
         998B8dpsCps+1lcCwh41NT5pz1yR6sZT8vo+f8SpGIx59+cOkYdFIDgQPLmiaH69O59q
         lf7g==
X-Forwarded-Encrypted: i=1; AL+hErGadtxwe/jr1ND0vISo53aahRKYityIXWF1c+82q8Fzsr3mRkpoa0nO+fcKM8ikuWQmNe5d1HJsbbWK81o=@vger.kernel.org
X-Gm-Message-State: APuU4Z8RPxVyzIU4gxh/lpOd6hSaFVE9meuGFkBU8WmBHULEB4jkniPQ
	uzNMRKgRVUMZvesX9MsdLzBO3n01CR7M6FI/7DSDDx2082g/XGTss6/HmFIpTjaNM0rXk1S+IeD
	2PUn8kdTL/GitwDQV6d4UIwQuKknDNOZsgw91f4XAGz/V1JJ+E+WtU+7C812Qtmr6N1E=
X-Gm-Gg: AZFdTZfoyY1sFOvQPdxDRAS6c8EBttC1Yj08Lsa4Z4ZEoW2pLUG1rTEUmgcVFjZmI8h
	iR7y6NMyHy2kAeOwQtUJrW0t2mvxUKA2mMH8jfFlcLDhGWUuVYzq/gzWozBqlvoXlDK+7JiJd6l
	rILYcqvh7JK2KaPYT1JqIliYWIGhREOl7Snu0iMZUSo9BUfHZI7SWTMec1VsqoHqb9b3zZKzEq9
	UFkFIT6b1+F1A1jhiBRM9h38NuAFkMUg0OouEMwUjiRFQu5BB64aKKMSBrlpodT9ejQfZhpovA4
	w63ezTK2sIC6A1S/RD/nfPQ+ujzqnzus4HBzHpfCl0o1jAu7k24uupLPN1L7ciznhNEfN30dmZj
	NCJ8ZvMymN2qCA4+B308NE+tjQpNlY5WzOd+e86S3clgK7NiHI3U6410jL5bhR7JR9xFnujzNK8
	+kITyBFOwUkz3KYEQr
X-Received: by 2002:a05:7300:2290:b0:379:24d9:cb98 with SMTP id 5a478bee46e88-3856925c033mr35980795eec.0.1796028237779;
        Mon, 30 Nov 2026 00:43:57 -0800 (PST)
X-Received: by 2002:a05:7300:2290:b0:379:24d9:cb98 with SMTP id 5a478bee46e88-3856925c033mr35980763eec.0.1796028237272;
        Mon, 30 Nov 2026 00:43:57 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm122322024eec.11.2026.11.30.00.43.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 00:43:56 -0800 (PST)
Date: Mon, 30 Nov 2026 16:43:51 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
Cc: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        mohammad.rafi.shaik@oss.qualcomm.com,
        bartosz.golaszewski@oss.qualcomm.com,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5] ASoC: qcom: audioreach: support multichannel PCM
 formats
Message-ID: <aw03Rzw8n36kNFtQ@QCOM-aGQu4IUr3Y>
References: <20261118151847.2702711-1-zhangfei.gao@oss.qualcomm.com>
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
In-Reply-To: <20261118151847.2702711-1-zhangfei.gao@oss.qualcomm.com>
X-Proofpoint-GUID: ByO1L0WT538P3O_A-zySHfcr68Ei7gZp
X-Authority-Analysis: v=2.4 cv=C4d8WgP+ c=1 sm=1 tr=0 ts=6b0d374e cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Wirq7ww_2wIBFH4XvEAA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX4hUpMacNS8KB
 +XfpeGfhyPw1hXk0zHb3AdEmQesWnUGxk4MxFT/Zp4Lj5Vzb/PonHEsUQyH4YnQLAlBEi2fQ24o
 n4zkS10C9FEhj0MFvsjiwyiGPtzrM+xbbVxuQWHFFGFfpQVZOU0y5cgUZR05aKiVLD2fQY0YnDK
 +a0Fv+0vEDpecSktMnVwyB2St+pGhqXgbMGk1pu0Ef80CDCamJruJgiCs7t3z9kYdzEAUx0fDRN
 V0AteiHREhsPCqonlc8CXPAVw4tPlZJ+J9W+xqsHLxxRoWaEzWwlAYXAHVfmMb8xjlhWnR3O/c9
 LS4tDP1ZZtTSRAPBCsHK7ZXgmaiwQQadyLVkToHvWCROEgeclXCDhwA41ihg/Xe7V3y3YAiBfKP
 tKygPoqyaiizxGSddFQmJfcpbg/HHmG5ojycItINApm1qoI/tcpO6bVYYaryK2Ywh1TPrIaaeal
 Foh+w73yeadicBqEMvA==
X-Proofpoint-ORIG-GUID: ByO1L0WT538P3O_A-zySHfcr68Ei7gZp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX2p/HNgyuv9Sn
 o3KLuqc9sWUUW1o03mdFCxQB5Mt/Jqin+l/EB1RB2lD4Awb/BT5DShWZAaSjidBpzGBZRgD1Pw7
 Yi+fiXtRRKhphhLHDgvKwdByqBf00xQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 spamscore=0 suspectscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300034

On Wed, Nov 18, 2026 at 11:18:47PM +0800, Zhangfei Gao wrote:
> AudioReach currently rejects PCM streams with more than four channels in
> the PCM and shared-memory media format paths.
> 
> This prevents TDM links that expose more channels, such as the 6-channel
> playback path used on SA8797P Ride, from being configured.
> 
> Reuse q6dsp_map_channels() to support multichannel PCM formats and use
> the common PCM channel limit definition.
> 
> Reviewed-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
> Reviewed-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
> Tested-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> Signed-off-by: Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>
> ---
> 
> v5: Rebased onto sound.git/for-next at fcfcd6db32adbd and resolved the
>     conflict with commit 347e02073b08 ("ASoC: qcom: q6apm-lpass-dais:
>     Reset the codec DMA channel map in hw_params").

It doesn't apply to next-20261127. You might need another rebasing.

Shawn
