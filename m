Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797412483;
	b=3TTZLp+aiCtNkOabC2ow+iFA2O/AuD3qCzHgkgOHwG5ddhnndKTEBixgSM9zxSGXUxzM
	 c2YxHoqrcVuYOTzHU1Ddy08455M56BchIF/KHFnAi7aAqOezcK4cT/K7HRMtH2IU9Lrz7
	 PMmw0iZzjby3ZvC3I8blBp+sBFH0q3JToINijpI2fusTNjeTqhOQDnv2MwRVxyA51dFzX
	 VPwHa7aE/PwRC8B0US5BrfuXdn++PJjz/0UBmrSagp7AQbomvFUO//45GvGUPbkQojvJk
	 AAjUvVSvw0ZlTSwTHwD0tYQrzLyx3dyXWEPIor2GGgoUzIDPR6IpYdk8t9F6fhfugdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797412483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZvK8GgHfEuFEjMUvRz1F0oEaAFvUhzWon2Cr6XWiyzo=;
	b=AprR7sk8GcIrdBLDNlI8HLYDC1WeO0o84kp63gwv+/zPHDVfzlKPO2xJeP9WnYNAoIs3
	 kJJ2Yd9EMESj5eLcSHPAI7OkXmbd21znDzXuf+jzC3oKMhwNt5uX7mWaOK6mTWah6o00u
	 9PWxBXj6bbzgYAaisk1LVSQk0IHr5foCTiDE8wZrPdafkpGu7321f5k2es6kKbnTmED/t
	 WBzUdRKp1auKJUs35xP65hChY7FPXkgeW+6n4NeVFZmgreDuPMpHx9D+2ANO5shhxnLBS
	 YspisWNExD5gnBILBi5E7prps6zlRt288ZKLAGLWdw57Hv5vYKOuD26Kd4HB6oJXwsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I3zDqYZe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZIDKb49r;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3DBD606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3DBD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I3zDqYZe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZIDKb49r
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BKNE3034828
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:14:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZvK8GgHfEuFEjMUvRz1F0oEaAFvUhzWon2Cr6XWiyzo=; b=I3zDqYZeoq5kpzn0
	rBFt1HBWwlp8FwIig9gQbFfpDc6+fAwdYkcJB2PetQtl6TDs2KjppUIH3LnQKv4Q
	885CnAHrNwwMaUF2yyQEkjudK2jQF5TgY3Lf/KWPDIooW45P17SUK7S9SyJ3UwkI
	kVHyt19HPckIzizCq3B8NlzySfc5izFrFVKj18mrMHNClwY/Ph+E5SvXz8AdxKPn
	FdjbRxrH7f1YlMfEoESLfiwzD8FbctSr5+8quUp2WwCuieshywcYhtEEnAV/s4N7
	ZuD1b+XnTXOTJ8ougoI3W0EAl40wsOwmGQru4Qhy0M5SKXD0lQXXt605Lnv2Nvov
	4Bn2cw==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7t0mt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:14:41 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1426c0ee8so25948605ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:14:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797412480; x=1798017280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZvK8GgHfEuFEjMUvRz1F0oEaAFvUhzWon2Cr6XWiyzo=;
        b=ZIDKb49r9wxrQVnhO8lhNnfCgTz0CQMPGigioOp9O1Hvtwe/MQbP9pXdAw7uppNRNy
         0X5Fezntw36NVEEt/qpYTIcl/GQJtncatfF//nfZtmLrKpnhw60ZLcY6LdiVobmMlgf0
         BdMh5aAow/JbVeyVVPnfTIQJHTEWoEwTqhOg1gziqwQCbHMmMxHHMnXvyapHN0G/BRN9
         WHzH1chCKuHNtZnrhJPH5165878X+cayMLDpQuapqa+cMOaJlecBdPbiqKSA/4KEx3qJ
         uKG7ZEmHCRCOCWSr4G7YTqB0PAdjsHnv1/SoeBUusnYUYtYWzQoejfBmul40X3In3x5c
         4YJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797412481; x=1798017281;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZvK8GgHfEuFEjMUvRz1F0oEaAFvUhzWon2Cr6XWiyzo=;
        b=MmTSznkpQJ4NIJMUslVNcuVtqibvUTw0tJIwxcbYHWkbkcOQSk9/TvzpRcZTyEXguD
         fBE8ahVgFKfLHfhoNMY7CVbMpjUjNyHlw0Y4WUZF+A0ZjP368FxfrsEWnghL6d23cy2U
         OgQXTRoh4o3D4Aoqb8GmQCGsfCM3TDJ46HadI9wFM9RE7toIPjMkPMuoYmGtFwjashZp
         84mwbn3D8yxRA7eC9GXztCrzZZUHqgs984RfbtxjjtXLpUO8wPCjsGukGLJEq0jrXRnS
         z4gCiqCHGuG8967YnlbZGvDaXOFA36SccFcfNAMmpgrEAmqPBfa45h47JMN8DqG7CzxE
         +klA==
X-Forwarded-Encrypted: i=1; AL+hErHNRezFFEb31JdHudKBw7U+o0onGd5p1g5sHrl6pOAaWoKTNp1bVbm7OrPHKIdTwEZ/SZN9fQ2WUAKvUTU=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAe8ahEARGmTB/qeTPvM1xHdDDOS3Ox9TB21i0KtlK2t5ZENtu
	du7lhsqvlIuz9SyzEV4/wIKdwolJujjcJOTAHzoE4/0cmnM1nafstK04YD+QRy5QSm2VnE5NQFt
	s4XANA1cKzjlDp/Lrf1qLofUKsAMTWgAS974IFlcso9vGVU2P+YGLG65vvnvY9pMJtmk=
X-Gm-Gg: AZFdTZeiT8DozRg6kUb2pFciwI8GWmr8KTR56ojQvnVXL5HSZMbn4pSL5Nue5GgyEB7
	1wSbeRpho9s4qI2o7vM3CALKR6vBfDVyShfHV/X/GbyWZGBlmyVmSKsZOsah2NwmaQsKN6ZFddg
	CnKE/U3oIpPUrJRyvqZT7yfMBXaY7nbsEpR1sIKoNr0pONS9UizRHVurcToF3xtsY+0NfVCb+lk
	O1NHMnFpMXUlMDq+/rcj2iqhK3oaTJvtwm0JsJHe9CyYshrM9/WL01kq6UCeXMNucznq3hWHhUy
	Yy2L35bfh03HPOLETi/P53CuSRIwn9AVygB+fnJR4gLmcBacK0phOoG5L6vRU+V2nwVbKEpk9D0
	Iz5PcmUIXCeeSQNBD+UXhcEve6IQ4eRUrhDCu7+EoljLpOrn/Rufp2QE5AhlkKXn6Zz1boaabEU
	AyZb1g+SvhsL2V
X-Received: by 2002:a17:902:e951:b0:2e9:4175:3077 with SMTP id d9443c01a7336-2f52122d730mr16974835ad.15.1797412480504;
        Wed, 16 Dec 2026 01:14:40 -0800 (PST)
X-Received: by 2002:a17:902:e951:b0:2e9:4175:3077 with SMTP id d9443c01a7336-2f52122d730mr16974555ad.15.1797412479937;
        Wed, 16 Dec 2026 01:14:39 -0800 (PST)
Received: from [10.218.21.189] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509b9f049sm44393205ad.47.2026.12.16.01.14.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:14:39 -0800 (PST)
Message-ID: <41a09053-3409-4cf2-a17e-e5713cdf7afd@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:44:34 +0530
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
Subject: Re: [PATCH v2 0/3] ASoC: qcom: qdsp6: Fix audio after an ADSP restart
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, ajay.nandam@oss.qualcomm.com
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
In-Reply-To: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNiBTYWx0ZWRfXzd4v7SugdUkr
 pU96na+dJN7pB8ZZCiIFDlTUHPVYiawaAbS/f/KBUSV4kDKPPtpLsb7GbIebsqwjSKCJwj3UUlG
 Vi+DkVfSxW10kwBECtmpFTnpt7qvomjwRNqUvkbZGapKiPUrsn+S1Zsfx6+4GVNx7lb/0FXV3eq
 n45bIvWPzTIcuTuqpqOvBV9UL342jiPSBKEaNTsnPk75rt+VBbJDi+ft4AydNJhnhNDPJHfyJST
 F2ptXnG6ivkPnSCjAVBjTxKOiJvQ8kNDm+JPr9qM1eClJyRIiZ9W18KsxarZkhgRboRqj7dGurt
 NG5KlwH1Khksm4GCuAa54X7/kTlcq2Zn9VzV5bcP/ziKPLe28YEEe/XfXSMJaoWkg6udjnGpOUE
 PMdyPLYBP116bNEt9AVrfQ+faA67IElaNvUuAZc98oHlRWqMjXqRvykzy2Eztvk9uTfKe6S2MlM
 IqojOlQGhZaa2T5kNOA==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b225681 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=zDu52E-jlhwVyFZf42IA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNiBTYWx0ZWRfX3Mis/gd6kIIW
 7cBx40/FqH8zKLpgX6xVyq/Y5MELZWVL4YLr4a+85T0illeOKvcs/lXmRhJsHaAioGT8sbLhDs1
 QQt5gUciGVpQ84Ovle+kVagDFu7pbHA=
X-Proofpoint-ORIG-GUID: O6I2sIpFFx4ses3FNt2fefbeuFGGA512
X-Proofpoint-GUID: O6I2sIpFFx4ses3FNt2fefbeuFGGA512
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160036



On 11/30/2026 1:23 PM, Shawn Guo wrote:
> On Qualcomm Nord, audio does not come back after an ADSP restart
> (echo stop/start > /sys/class/remoteproc/remoteproc0/state). There are
> two separate problems:
> 
>   - The sound card takes 5 seconds to come back. The q6apm GPR service
>     probes about 0.5 ms after remoteproc reports the DSP up, which is
>     too early for SPF. SPF drops the command without replying, and
>     apm_probe() waits out the 5 second command timeout before the card
>     can bind. If the card binds earlier than that, its shared memory map
>     times out and the card fails to come up.
> 
>   - Once the card is back, playback fails:
> 
>       pcm1681 0-004c: Failed to enable sck: -6
> 
>     The q6prm clock controller is a child of the q6prm GPR device, so it
>     is unregistered when the DSP stops. Its consumers stay bound, and
>     their clk handles are left pointing at clk_nodrv_ops. In addition,
>     the DSP forgets every clock request and vote when it stops, so
>     clocks that consumers held prepared across the restart are no
>     longer running.
> 
> Patch 1 polls SPF with a short per-command timeout before q6apm
> registers its component.
> 
> Patch 2 makes q6dsp-lpass-clocks track prepared clocks, and adds
> q6dsp_clock_dsp_down()/q6dsp_clock_dsp_up() so the DSP service driver
> can mark them lost and request them again. On its own, it does not
> change behaviour.
> 
> Patch 3 makes q6prm keep the clock controller device across DSP
> restarts, parented to the remoteproc platform device, and calls the
> new helpers from its probe and remove functions. No DT or binding
> changes are needed.
> 

Tested-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>

Validated ADSP restarts on Glymur CRD with the additional SoundWire 
recovery patches and Mohit's GPR callback fix. Playback and capture 
worked after recovery.

SoundWire Recovery Patch : 
https://lore.kernel.org/all/20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com/

Mohit patch has got merged so not mentioning the link here

Thanks
Ajay Kumar Nandam


> Changes for v2:
> - Rebase on next-20261127
> - Patch 3: Explain in the commit message why correcting the fw_devlink
>    supplier of the clock consumers does not help (Srini)
> - Link to v1: https://lore.kernel.org/all/20261115032027.414953-1-shengchao.guo@oss.qualcomm.com/
> 
> Shawn Guo (3):
>    ASoC: qcom: q6apm: Wait for SPF to be ready before registering
>    ASoC: qcom: q6dsp-lpass-clocks: Restore clocks after a DSP restart
>    ASoC: qcom: q6prm: Keep the clock controller across DSP restarts
> 
>   sound/soc/qcom/Kconfig                    |   1 +
>   sound/soc/qcom/qdsp6/q6apm.c              |  50 +++++-
>   sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 147 ++++++++++++++---
>   sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h |   2 +
>   sound/soc/qcom/qdsp6/q6prm.c              | 190 ++++++++++++++++++++--
>   5 files changed, 350 insertions(+), 40 deletions(-)
> 

