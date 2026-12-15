Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341948;
	b=SytbH6jAUWZjOnVD6Hjggp0BE0zDPkm/woHle1mg5lfPvoiZ2rVa5IPLQHSpcq5PIA7N
	 UrePNKkIhq8VEl5Eo+pNsm/XAKQsAE/R4m59pS2ooUHVRki0KdXZ466VdCoJ9eUGvWAkn
	 uf5ozL5xFU/dn9WGqDLeDslL9MjJ2J+DcWLK7be3Mi6o5f6QQiZhpWwfgS7QF9g7NAQTN
	 yTY159uY3swwJEntohr02Shxv/m4uKac5y//X3IXZpcTZOxiRWBKAWo00lyslFoYAZrwY
	 fAHRyv2W4ffDghPskBXEIaNwys0feMcwUqf95/rlDLcidDT/ECcCK3vIWhz50ublitw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341948;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JUw3A7E5/ooWbe44qOG5kV7UW8NCUBb+lIbOEDanZFE=;
	b=P7/qql12nfW0Um4YGb5cIGmqYw2DrwYwh1dXFNaInVV1jZBJHCip4V+YgPcUSOP1TPoV
	 EDwbNLJ+YD+d3koE/4zKFScDL5H6KR8S0fc5jbRl20PZ9qx13gD3qVIYGbZXsfyo6KvtT
	 h/sNGgup+WdTyl4Yc9U1TeLIVwYxxH9Hvl5GG/T43O82Xfr3oGyDMFidMYyBzpih1UH1j
	 89O/vfhsXQ2ln4WuqbSolNQZbeR2ZFEKSVpdHiD4Nu+GC236sSixOMlQSN8cqbU6x6TEU
	 hzdO0Gd+BTobofOy5e84seBBYlcFHE9KEXfQek+drHfnm+aYauDYbX7foK5MpE89Y6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VNOikNI1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hKRoYcmw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3356F606A327
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3356F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VNOikNI1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hKRoYcmw
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1bQP867052
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:39:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=JUw3A7E5/ooWbe44qOG5kV7U
	W8NCUBb+lIbOEDanZFE=; b=VNOikNI1qT0kZ4vOvHc0f/naskRggcu0tYkIA8GQ
	bFEgiFi69DrDjd6aoidChN6jq5QWrP6Gd6C8NnB14x24g4hnAD8I9QOZwH8X9I8A
	s/ePYJAQJIRrZpupdbkaxWidQRTqqq1BGACGE0Nh9b8mZgBUCTZRrP/GfHq+VACg
	MTyW2mFnMYHecPCtfXsY7Eq+rHBDrWfen+oUVDl6tP1XOh0BgPlfnRYPWMC9xj7A
	uJQdB25+wEA+HKrlS6+53au/WXvXoCudf3T2pl5ImyBsgwwK+xDJ1gjcVrmcwylq
	3OQQgeRa5JhjwwqwKIBW4Cl8MS7sUbJrMYTMzxWsyOGKyw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0a3gg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:39:07 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-86c3a053d9bso13960137b3.0
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:39:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797341946; x=1797946746; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JUw3A7E5/ooWbe44qOG5kV7UW8NCUBb+lIbOEDanZFE=;
        b=hKRoYcmw3qNn3+C/9gWh4247T6vl8c38ZQXKDYCj6leoSS4rOSVKbxCgDTER5y3ETF
         Q5ekx0x2lj7ic4+Sx+11DusTDSuOm/WVYKc+cHSD3zQWq9S+7g7epEA1hJUCPRB1I1HC
         aPrkeUnwV3YiIfgzCiKR8hum4F4OzriO19zLORULJhPRbPZDY/AJaJL/e5xNDTPAMk+m
         X/hchws1xwrDSfWOAtyDn4vBsUGwGHYCTirszlrr7lwF6/Rca6KliiABeAyJiNsJs7xj
         DnerYfO32cwBZgq4SHt8hIvkRfw6ZcLEtQ3LNgR015IqfWnXqHzuRoGzN1q9fCdnA9sU
         qBuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797341946; x=1797946746;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JUw3A7E5/ooWbe44qOG5kV7UW8NCUBb+lIbOEDanZFE=;
        b=ctohv1AusC7XoxqaqR/xAY9T/EXoIzCKmQKd0uu4+MppQp/Cxmonj8gTE0ASj2jpOy
         /l3xF544gC4klj4bX9xVhfDevfQcloPXay1RyNmo+cpgT+R34TadcNcidbY1PXkh7ef8
         jPfh7ddskDhuS8hlJzCHGOJuVfOT/ExFDLQoaayMizKsIdRsuFFtg/VMggIuSeDcPvR2
         ZJs8NGKzJcXwyIBdqHl7p1ezAAjX/uYq7JRdKP5RTOLvNVFIpQ0g0win/+0g57b6LL7S
         Q+p3LPUF0z8s38DNUw/lEcx0h+LHl/qugEldo3EMjpceyP2iykyZD9Z48nE3nVMs2dX4
         ClpA==
X-Forwarded-Encrypted: i=1; AL+hErHSqfEg+R0dAGYN4ydPr7Sg/iR4TgWW4KX6zh0nujLjJ8LCEBNLe5VgYJtD1uVB9elvNvhg3LEjVAqVmTs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmdnbFVCvBeXhLXq2RbIuLAUKkyEdgXhlyL0JspmmlB7IWlq6a
	H24Vr9QsgMd+k3jtdLI2w050aQ0OwF1waXvbkPgCsbwYVCVQbMG4a26WGaWBOXGBWtukDNKG8Yg
	AvAe1EUCmrPX47/2qUcXTINOWOVfBIA9XdxEU8LxZzdnM0CtG/Wt+Jf4TmQZqARWUVlA=
X-Gm-Gg: AZFdTZfxUGYkaPtBsbxkMHJeArxIFVX5oldJNr/3vAKxDxo1H8iptzZFNsnqQx/2qNZ
	ohCzKhmha/tAkbSz4GKwC1gYjZxFMqcl+iXo5hXR5zexZApDv6xJo3j3Tvw8hkk1pSqAIlKL9ro
	yFFZuZqO5agEgjcA8okgll0+rPfJXHvtdz0pljDJE2h9ERIVkhnzATnegNuFfqfqHNh6AqseUXi
	6jXNAmZ8uQi2RhDIzY9RwVNpkG1kidwy5sqB+J0rRGHOIWL6OZoyWL7+BDX53W1pbdEZYpIh5pn
	BQyTaYNxN2cB9LH8WclfD/0i/nfWJo4E9uCWu0w5zUt09rbp1r76bJCVCkwB6P131Z2b0u4fX5u
	xjnFR7QrBxPNWcuSoYjASTULEO2QaCCmdU4V7CiVNjQ8HZKKYAxMnIFGpZnVTA93A9ccDN1UHRr
	gpa1yVz19Z5X1y514UC1zBN+Dz9g==
X-Received: by 2002:a05:690c:60c6:b0:8b1:60a1:cd3c with SMTP id 00721157ae682-8b7a54f707cmr10890157b3.41.1797341946386;
        Tue, 15 Dec 2026 05:39:06 -0800 (PST)
X-Received: by 2002:a05:690c:60c6:b0:8b1:60a1:cd3c with SMTP id 00721157ae682-8b7a54f707cmr10890007b3.41.1797341945860;
        Tue, 15 Dec 2026 05:39:05 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8433823sm8766917b3.14.2026.12.15.05.39.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:39:05 -0800 (PST)
Date: Tue, 15 Dec 2026 21:38:58 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bartosz Golaszewski <brgl@kernel.org>, Vinod Koul <vkoul@kernel.org>
Cc: Bjorn Andersson <andersson@kernel.org>, Linus Walleij <linusw@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-sound@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/2] Restore LPASS SoundWire audio after an ADSP restart
Message-ID: <ayFC8nyr4ce5oNKh@QCOM-aGQu4IUr3Y>
References: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261214131721.52837-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfXxXgWRxBxDPzr
 l+Pejk48TzzyCHquV/F2pKSCg06uqpisHOVTsZylDByNnMRkmogyfQERWmK1sygXjYD7qOUjRXI
 zgseKAT9XpP+HFslQ6vrcp3XGGO35OC6SMC1JwniZ4XbddkYwAsIaeVvEdUCiGtkBhgToQ9oc8M
 XruSUX6T9Wzs3BA6KwouqGoFCbQ+mgxkBinqBbj0iWJOCZ8hNslJ/3Req3O3MPLs0S5MVQFPpxg
 p6qW66kiAFf4BQNruwFSfXcsW2nvsv6VtVo0gzTJ2u8svtk0nSrSPlwYXTpQILP2BVJVnr0GJB8
 HlhdMhja4Z6+9K3Izn+Mo0Y7T3nCdsTBB+3FF4AzvPyMGDWqDe0JaMwerGCw1zAv/OuT5AOPTlA
 1rIhDINXugCRPha+/i5GwHThoV4k0qg+nWpHyZl7v+z74IkNnNtZ1gEidMzPa7gc0X8hTr27RqG
 YfMAiaiJBQ5ku1DnIiA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b2142fb cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=uDwUz4wk1uoKJumUBCYA:9
 a=CjuIK1q_8ugA:10 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NCBTYWx0ZWRfX5UsiTn47nb7W
 MpL6bT/XTt+XA8/u+vzH9ISO/Sx4NcttGMmUbt6a48bQQAEzAFuD05Eaw9iUXW325k0ML4FGjeB
 nmESWAr0/s34WqO34QgouiIx25n8hs0=
X-Proofpoint-ORIG-GUID: Kof9gu0JR0bvWwPMS6wsRnQIUE5P-w3j
X-Proofpoint-GUID: Kof9gu0JR0bvWwPMS6wsRnQIUE5P-w3j
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150054

On Mon, Dec 14, 2026 at 09:17:19PM +0800, Shawn Guo wrote:
> On the Lenovo Yoga Slim 7x (X1E80100), the speakers stay silent after
> an ADSP restart (echo stop/start > /sys/class/remoteproc/remoteproc0/state),
> even with the sound card back.
> 
> When the ADSP restarts while audio is idle, the LPASS is power
> collapsed, and two blocks that the speaker path depends on lose their
> register contents without anything programming them again:
> 
>  - The LPASS LPI pin controller. Every pin returns to its reset state,
>    which disconnects the clock and data pins of both speaker SoundWire
>    buses and drives the SD_N lines of the four WSA884x amplifiers low.
> 
>  - The SoundWire controllers. On resume they only exit clock stop,
>    which can't bring up a controller that was reset, so the link never
>    comes up and playback fails with -ENODATA.
> 
> Patch 1 makes the LPI pin controller keep a copy of the pin registers
> and write them back on runtime resume if they were lost.
> 
> Patch 2 makes the SoundWire controller detect on resume that it lost
> its state, and reset and enumerate the bus again in that case.
> 
> The two patches are independent and apply to next-20261211. For ADSP
> to stop/start fine and audio to come back at all after an ADSP restart,
> they also need:
> 
> - [PATCH v2 0/2]  misc: fastrpc: Fix dma-buf use-after-free across channel removal
>   https://lore.kernel.org/all/20261213144138.99522-1-shengchao.guo@oss.qualcomm.com/
> 
> - [PATCH 0/2] soc: qcom: apr: Fix GPR probe callback race and teardown UAF
>   https://lore.kernel.org/all/20261213-apr-gpr-callback-races-v1-0-64cd546c3a65@gmail.com/
> 
> - [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
>   https://lore.kernel.org/r/20261130075333.43354-1-shengchao.guo@oss.qualcomm.com
> 
> Tested on the Yoga Slim 7x by stopping and starting the ADSP while
> audio was idle: the pins and both SoundWire controllers are restored,
> all four amplifiers attach again and the speakers play.
> 
> Known limitation: if the ADSP restarts while the audio path is still
> runtime active, i.e. during playback or within a few seconds after it,
> the LPASS is not power collapsed, the registers survive and nothing is
> restored, but the link doesn't come back either. A later idle restart
> recovers it. Handling that case needs a notification of the DSP
> restart, which this series doesn't add.
> 
> Shawn Guo (2):
>   pinctrl: qcom: lpass-lpi: Restore pin configuration after LPASS power
>     collapse
>   soundwire: qcom: Reinitialize the controller after it lost its state

I hadn't seen Ajay's series [1] when I sent this one. It went to the
list a few hours earlier and fixes the same SoundWire problem as patch
2 here.

I have since tested his series on the Yoga Slim 7x together with patch 1
of this series, and the speakers come back after an ADSP restart. So
please disregard patch 2, I'll follow up on [1] instead.

Patch 1 is independent of either SoundWire fix and still needed.

Shawn

[1] https://lore.kernel.org/r/20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com
