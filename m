Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025004;
	b=rBJjRuWSBn4XcwSh72mG9iFghuKQLzKTgED47HhXV3cqxntkgrXPvq7tPwY3FB4YJIxW
	 wSBiJRnxxV+F6KAhi9vs8V/YoaSbTfZ+s/palmZvrkzeSeeBeoJMkFgsIryT1tIz6MU3+
	 2q6s41SOBy8bHyVjMR7O06NQecOYq6TyfzvIr9fOXpayEz9hKauJlt3nEpSJuQR//Rkq0
	 f9NBUmXL0Ss9DEViPz8WEFuxLSU6J3uhur8/tcXUPnT8D9PRLN45EAYO0hGacD1Xmmxmy
	 kWrsVkEbekjCm95dB6D5J87WbPOJ+fgGvhvUEo2hV4t2Mgui+X/j/JV5hpbFtF5MDag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025004;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=8ILjpbxk/B2l36li+QMV9lsaHwqdEuJAaANNf5J67f8=;
	b=CI8M5sNzOjN2RH1WbgDL0hjcjoxc+qoZ5WG7eBSYO7t4NcgZ34QLeqU4irGy9ZA+49Dp
	 CxxoCqRwB9bFcVtqEAb4tc5jJ9glGhc4ofydQ66oanysRiMsLWLQhKVcazNHibsnGYwam
	 W7eLq51/3x1AYbtsH1HSNCQrJeddpNH95ZuEaeTCrdBPuHLCfedcUMk/r7wjEmoMIH+oo
	 fyvdjir5mnpqCSNL/9cOGCjiw7/gv9LSx7FhG5U+QIrLfieG35dCTFeh+wiCD0p30sOIz
	 2GCdZamSD8M8lMXIRHr05Y7in1nkVh+ERpMMcmtr7ER1WikM/numWSQePeAIbumFocQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QFwiFVw2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YGcmxeB6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56F82606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:50:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56F82606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QFwiFVw2;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YGcmxeB6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GV523992506
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:50:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8ILjpbxk/B2l36li+QMV9lsaHwqdEuJAaANNf5J67f8=; b=QFwiFVw27RgxfbIi
	9LxU+y8TfgRazcv5Dh30I0x5AqnlJPiCWcvj6vV1R/x32li8rut9AvBpD53tOjiF
	SfQrboOQ6O5gVoGleSnGX/+21SWYsI+JLZ85KHBWoc7vxfpxgI0dFTP0/CUxaaie
	LXtzy1hGGmMuJQo6ryEUn1R8ONKTarRy7OIJb3ddGR0xWnHJQ24EYo4b5ZgZ3TJL
	QCzbuI20JS3pTDG2/iABHv5QOY5AwL9jU5Aw2hpB6W6iw/JpvkN8xGbwy1CDioKq
	hIHKTkyvs9wICfhcPirM4w7IWh0JkbmCG7l2JVzfVJqwOjc1fZV1ri31fhDwoEQV
	YOY+DA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1ry70-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:50:03 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94964828890so92410685a.3
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:50:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796025002; x=1796629802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8ILjpbxk/B2l36li+QMV9lsaHwqdEuJAaANNf5J67f8=;
        b=YGcmxeB64nCOwvliKUHjfRIq/8g5gOZ26+uJpluu7vyT/0Qkw9HyDJzc3UXDZ26AtR
         j6cTG0lMxNJKQtdsU7HiKHA7AngzYEegMKa3VE/DY8/Fg3Q11lUgf4E0u+/qfh2pE9d6
         GDVv/2SEyVYhULpePx8rAQKvdnLuWsntw53IKS3FUAyIXtHUmDH2jXYIAEoed0idXwJg
         2W3l8/VyY4DcwV5vTER01pkc05XiiLXMCvlT8EdBVz+lFTASpcNjLzzd1sSwrgYK5diM
         2HuxP0L9usTV3qX2xm4H2h5TeAevC+gYzx7lXEWzg5H3C8p7rJ+020jQC49ZMfrEgtPJ
         YFlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025002; x=1796629802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8ILjpbxk/B2l36li+QMV9lsaHwqdEuJAaANNf5J67f8=;
        b=wEeRwJkePdvzirLlwNWZWuMYL52ZmJzYI9q333NaBjRlkQMkBnlQ4Zojs8UzDv0l3A
         cuLsVosi2vAmtjP3Kxovl1LdqDNXiydXcCWz983rMl5rk1E74xqx1AFq7iHIv/4x5QEI
         AaJF6yHj5VSSvtd1IuYY2vBWJm9xW0Zjhq2XD/mK2umMecOi5zv7KAkb0qBZCjho9XgV
         aRBTphBvjZVUVC4jQ8GRYGAPrB+TmFBQWRbRd+WIbafoksnV42gtA3UkxOcGTh7uoVuQ
         VCy9uk3QO4X+kXfiSim8uIFfoAc0rCJYg4BFz3erKF5OO14N3NzLvZh4j6P5JBlQU+Zy
         o12w==
X-Forwarded-Encrypted: i=1; AL+hErFz3+oX5Y7c5KHLYTl/pnQ1G3HTB9wVE4i7iKr4F4ECVGoNkqvksQzk/WwdZHU1lsIaw5vfZvzyim1SfeE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/nUXlAA5uiEmao2r6Mi07T7nJ86amPO0ZtsieBZKXFOl7EXPu1
	dhz3U75pOK+YqNysHlBigSuBTU7XyffB2E9Fov1MIcdQYyzPNxSCWLVn7VfYGiYDFQaVbRRLsQR
	AZ9lMUNwOXQ10JyNnj6yEKPCuuxVJ8TTu397wLuCEMPQ7mc9p+tEB1IZaCBa+9WmX1DQ=
X-Gm-Gg: AZFdTZfpEOMlkcOMmc1NJBJ9txYu/HrfH27BUNIL2vbBj5V1xzOPjbgjXK0QGhY37nP
	pVJuHEyrFrTxQ2tb6nwRhYk9EUizV1Ju3hjO49SWBNh4KLd2ptOEpUMeenFz6yfz2AiSO9l9qpi
	kLPudL6oYhcaH73b6q09zMRm0oJMPUO+4VyaBEekn4lsii7o/9+vbTdYoSToFW0fAyc3esTbJh4
	yGTfkF4gMnBLJE+v+AsDGQczGUGQHp7Bmf/ZoA2/K1hzhbI8CGhIEQ9Jk8pey+hS4OkRm2kiUPS
	0c8ezWaq+frAz3GkdLX+0azyf2uDbrBoy234PaK9AGS7Nwryy2tqI3Ikj/ITugJ4UckeOZluauQ
	TnIiH5tAr8ipuNb7nQjyHq5hxDZq6ooGGR0pliVcN0xgGHMLaiVovW5BOvTlNuD1S31EQGtg=
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr5962259785a.4.1796025002498;
        Sun, 29 Nov 2026 23:50:02 -0800 (PST)
X-Received: by 2002:a05:620a:8cd:b0:949:821d:98 with SMTP id af79cd13be357-949baa042abmr5962256885a.4.1796025001984;
        Sun, 29 Nov 2026 23:50:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1116011166b.62.2026.11.29.23.49.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 29 Nov 2026 23:50:01 -0800 (PST)
Message-ID: <161e50e1-64f2-4af4-a24a-32df539e0908@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 08:49:59 +0100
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
Subject: Re: [PATCH v3 0/2] ASoC: qcom: qdsp6: handle SMD FIFO -EAGAIN in
 q6asm playback
To: Vladimir Bely <vlwwwwww@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261129011802.1025539-1-vlwwwwww@gmail.com>
 <20261129092028.239529-1-vlwwwwww@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129092028.239529-1-vlwwwwww@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d2aab cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=Lc5amvE8v9ijWei5-IEA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: lrROyZkL1HAWYDIb2tXzpjIAH5WYVGac
X-Proofpoint-GUID: lrROyZkL1HAWYDIb2tXzpjIAH5WYVGac
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMCBTYWx0ZWRfX8wml8xhRqgmL
 BJ1+VY0seGMGpHzm1AYuPer479am6e5H1d+gy5DT0JWz1IwqXopxC/eOgptxAJ1NHbmIA+G8rzI
 4FUiEkYGD3IU/q8WvVPqzJwnxOGT1Bk5R94CGRO5B8EAao4UkL+dVSTKX/GCk1yzMyuG66fP2d9
 eDDY9pQb8fHb5PmOery/RfbjPINW91vxsTuRH873Idgduo2jtkrxkSvJwyjrO7JhRaaKA4e73E9
 Rl6Hlj/G5gqGt7pKTwLbyvCh8Wbt1hFXJTA8/79ev1jjwFAeOnT1SCehslleMVugYBxseMz4q4j
 S4/LTJThBkkysMisIWBjfUxlyN+XMjZbc0wTYQ/qIV3F1fL6DfjxNUpmfzpH9egZBMu4oXsGEqf
 a1EAYz0qwcEEutvAjKsEhAiOPEMfFzvxXf112KOU5kUl6AsHZEmYaxMDiGAyUJwZuVV96FS0YNR
 jh2nsbLrUlRV9aSFT6A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMCBTYWx0ZWRfX/y7RfPa1fGXx
 UQn8Pj4n7Wn6p0k+WJyFTx3M4DGqoAxA5l4+/CZHXejCCi+oz2wFhuaOgzLoWQOXa1meVfy6EOG
 m1jK2fG28Tngd7LvzSNBl/37bz8t/9I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300030

On 11/29/26 10:20 AM, Vladimir Bely wrote:
> On SoCs with a small SMD FIFO (such as MSM8916), a playback burst in
> q6asm_dai_ack() can fill the FIFO so rpmsg_trysend() returns -EAGAIN.
> Today q6asm_write_async() still advances port->dsp_buf on that failed
> send, and q6asm_dai_ack() fails the write with -EAGAIN.
> 
> Patch 1 keeps port->dsp_buf unchanged when apr_send_pkt() fails and
> protects port->buf teardown under ac->lock.  Patch 2 defers queuing
> until trigger start, stops cleanly on -EAGAIN, and retries on
> CMD_RUN_DONE and DATA_WRITE_DONE under the PCM stream lock while the
> stream is running.
> 
> Changes in v3 (addressing Sashiko AI review):
> - Patch 1: fix Fixes: trailer subjects and add Fixes: fdbb53d318aa.
> - Patch 2:
>   - Defer playback queuing in q6asm_dai_ack() until
>     snd_pcm_running(substream) and queue after q6asm_run_nowait() in
>     q6asm_dai_trigger() (with CMD_RUN_DONE retry) so a full SMD FIFO
>     before start cannot fail SNDRV_PCM_TRIGGER_START with -EAGAIN.
>   - Combine snd_pcm_period_elapsed_under_stream_lock() and
>     q6asm_dai_queue_playback() under a single pcm_stream_lock_irqsave.
>   - Fix the Fixes: trailer subject.

Friendly note: Please don't send new versions of a patchset in reply
to the previous ones, that confuses people and tooling. Please also
limit the frequency (1 a day is a good rule of thumb), as all the
maintainers are under a flurry of emails anyway

Konrad
