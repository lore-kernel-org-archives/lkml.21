Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268337;
	b=3eKz8WHTevPuuxhJdOa4NNxIV0WT0rEiVrhfCvD4O+SqTnThWmptQV6WndmNmcY4eCKT
	 jhD1qdAospVT3nNUYsk5aRo9hfZiD6eB3Q5PDPxXaQtcNTSgeqFtn2q3ZyAyXtNC3UEsG
	 ioUMt404vYh6HRI2qTi7stvfYuuy+Wb0LdVx4hrFYPy6H9L/Qvy3jQxutgdaN++BmjVAW
	 N1G6tp/ZiScMOz9fZK6R04CxZtiD87SFGv+mKMS6hVDlluEQ+o0IRDY8Qc3RGlr9GyUkX
	 Oj7KZaTw4KEGMfxWi7vmjwCiKmCa++0KrJ2SpACUdGG6foJzZclQGb5I/Fp/Z9b62Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268337;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WVAPvlKAiZqhHXZDwQEdzPrGYA/G++OJ65xnHxMBRuo=;
	b=ZIMW7TNzWEP9209J+nweXWJFhDluIB09o1HQWiq6/aVBWoBhNACeF+f2J+3qAezza1Mg
	 vtHX2OIwJADgMVkqI/dEt73xafhTAahVJ5SSTpmozSD/MvxLFTp69wTEdc6OvAhhY9ZVG
	 LDZkyzxrzNh/GQBKvZq43hr5xWrn3WOiEgfob7akY6pWrbi488N7D/oTFlLweTRLGTspT
	 9WyKBOwV5BHdAgPwx3ExXd1oDGKDuFRZefl3GrBDkGJ0WgL8lbR8b4gZQ+IdXA0nm4dP0
	 YVTXUI3z3Zz4inSMwL34dFPKeZGNxbqqpHi9y7ncrZ7P1hLo1QacDifbnCsq37ndFbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROWLJtyz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bXae0Woe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94613606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:12:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94613606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ROWLJtyz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bXae0Woe
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGAwmm1745098
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:12:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WVAPvlKAiZqhHXZDwQEdzPrGYA/G++OJ65xnHxMBRuo=; b=ROWLJtyzgvCeb0vI
	0ZcVENuawzh14nHYBLVHo6d9ghs31xwv934VVLlengzy7PJtGdA2xsptQoSwv5JW
	0GZQ83/ak1LRz6ontmM2wGIZKD9LUiwYFU5oGOAx8vHF7O++b3iDWBrZvz7TZUpP
	9kXxntzgs3RUj5k+h9k0EK3yUado6LcY4H6I+dqeq5t8NuDs/s43/slTegef7knr
	T8QcpDGJBEgeXJWmN//HOL9dN+V7Unc0uVmDpLsXBrZWMoZODeDdHtZ6khwOxszW
	MU+HKPfWMYaRPv5NodFFlwwrH3KEIWzYVr24NvgYE+6q4qeYuB4ixsP1e2Zrx1JU
	J1/Qgg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf8gsfwu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:12:15 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f17334f36fso33221925ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:12:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797268335; x=1797873135; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WVAPvlKAiZqhHXZDwQEdzPrGYA/G++OJ65xnHxMBRuo=;
        b=bXae0WoefJRg1a2hpl04RiU32kFxMnmibrcrJkbX3yK3VFZguMAmLqehdecf+lZstZ
         cGoRzmD9f0VGr3c8zo2JDKTyIxkuSLWePTH7cA+pRjkw8/DdcFXJBcPFqIuTcGi53tB2
         P0bHrifdZPZ6mkMKDJLO9eRSvcAW1UjU9smiGT7zSd2sElbU+HzSK5LHkZJDfK3kjuFR
         MN3L6ZtYet5SU8tck+ldE9PIDN8JM5KdTwgH2hDxXgyVtIOVL3I+98S/1XePzt8cxh4h
         pF4J5Rwb8UeFQwtjXzLOgzDfN9P79vVDBe4Sgl7LlcKVUbSBJiosvbFdhU8jPEIpr7Bv
         5cKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268335; x=1797873135;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WVAPvlKAiZqhHXZDwQEdzPrGYA/G++OJ65xnHxMBRuo=;
        b=dfb7HqxhTzo7cNLAG6FaNOIyC8iVBDfKebnb99vLfYvazFIrsYCOMPsSrP/0L88ZwW
         HutgObgR5rb4xmnQ2sYNzbLHlimUQfHx8qVax9KSYQFUYG7+/U0XCOyBGmqvHU7vPM8o
         USwNJAV/9zsMa3njQIX4WvjWEfhFsbxtdqQ9Q9Tk6kiglpy2gV/TqFtcNpZOkAUO2tud
         xh7DIOUNfIY/zD0IIMduZkuCpIZD/CmDeE4m+VtkH8Tj4I+64BxnnIfo9sVaBajvrCdK
         LRLUgmV9M4PP7pxpvVa5u6f07QTSPcugQJjiS6c+bkst9yQvwK/gOC4tHirUQVjpAE9I
         30/w==
X-Forwarded-Encrypted: i=1; AL+hErGzKnF11tuG9kmfaihc049sak3Zjt+JY/ppMMka3xpF5N6QWQ5/iUoIE4oMcEKqTSbEB2yu1SvyICHP/2E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHanF4T4nRBLdYNekAspAPaUbHAId0KVnt3SKmB7yFs3w5IBt7m
	PGIyfGCOAw+MMyfBd66Zat/T96fovrHNrJCHQYFrZgECBHHQc/+6RYytusBRvjdmfl7KlbSx1rf
	nwvtLE4OcinpmI/zTkkXNpSUmCWT4aVicOpvT8iSpP1A2VHBNpSy30YR2+BaXRSBYDwE=
X-Gm-Gg: AZFdTZcICjVUlo2rYHDzLhnSfODKT9/pr0PkuWz7BfL34xKvOJwC3hkP4s49jgiKwzV
	cuzAHqqXbHlaLLxQnZ8No1y1J9C2rOypcPtj3G2zBF/HcupaC0PpbIZUVDOola22Ej15JuKIYG0
	XYv7ZLCrucaurlLKgJEnLU9UEIHolUHuimFoE4yGWj5bkxAFlsvqnnUAgvmJTZ1DUpLUUwgxjqp
	zx3BPhM5paRongW3F0//zOBEKhRxOevNQiZMzuAhh4Y/pm0HJ4gxle80bSjhKrjdsZI/COy7wuf
	JqUOeIORU5XClyeuJmwXQz/MBPSI+GttOCt9cmCAG/5lltYCI223+Xeygq1tErceo3NQw2/+b6S
	Rz93ToscHTuMyPtIDVJHyPWCGC0RmPjhZpOlGumiwSkvaOVT/zQLei2hPKiDMf0w0UESos3N/X9
	yWmhEZhouAr3+w
X-Received: by 2002:a17:903:1b4f:b0:2f4:2c5b:81bb with SMTP id d9443c01a7336-2f49f544434mr55152295ad.30.1797268334803;
        Mon, 14 Dec 2026 09:12:14 -0800 (PST)
X-Received: by 2002:a17:903:1b4f:b0:2f4:2c5b:81bb with SMTP id d9443c01a7336-2f49f544434mr55152085ad.30.1797268334287;
        Mon, 14 Dec 2026 09:12:14 -0800 (PST)
Received: from [192.168.1.8] ([106.203.207.244])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b73asm49831875ad.15.2026.12.14.09.12.09
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 09:12:13 -0800 (PST)
Message-ID: <a4cabeda-fd02-4ada-9fee-7a3c6383539e@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:42:08 +0530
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
To: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261130075333.43354-1-shengchao.guo@oss.qualcomm.com>
 <52d7d6ab-bb67-48b3-ae13-8805f7ad7442@oss.qualcomm.com>
Content-Language: en-US
From: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
In-Reply-To: <52d7d6ab-bb67-48b3-ae13-8805f7ad7442@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX4qekB6hKN41o
 Gi8iVfIO8SOHtPQjcfInr8VSjcS9wSlNTOlIwfIz2ZM3A6qTPjf3zG614SMscQ5jzEBHkQcpMXL
 Dah6NyPWJ7X6Q1fhdEr9IUvuvngSR3wLAae2Hgeu8nSmLKhqO4+yYqphlBWE4p4KQ5z8QzqA6oW
 CCW3M4naIMhk1fYBOwIYAqSxzZC7IiGX4iFL+HfqVQTBske4ak6CRQ/TBcmuX8mK6rlt5lsoacq
 my0r5r+OPK0AzngS/ekEx+l8aTdfzQb85pUTOkJqmZ05aMdV5xdRxzEkuewRRyDcoAil49/CFFg
 u41XiiOuMKgWI2DmdfOWnCibtRFozoeq7jr6C7EWXwIxluLAphHUlzd1v+UZdrmkv68VJxGkFf0
 R+2XtK+1F07BrYJ7lwatVzsJSQ7YFVFBYkfSjpvmETDiF3dH/lhoCsCCUENe9dSJulFlp3TIeI0
 4hkWpwJEeAPveUkWb2A==
X-Proofpoint-GUID: bQpUgAiezck-ne9B06N6iHl9eCE_65Tu
X-Proofpoint-ORIG-GUID: bQpUgAiezck-ne9B06N6iHl9eCE_65Tu
X-Authority-Analysis: v=2.4 cv=L6eI0OT8 c=1 sm=1 tr=0 ts=6b20236f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fKaJmuHPCQaIh0XIkxCUpg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=QwiPgxN6HhJuff9hbYgA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2OCBTYWx0ZWRfX4mFb+6uplAYb
 vUMut/GXPGLNxRL0aPz1ONs8vNS4gcXiBvP2nvUn9guFinDfsh/rA4iGTFOrwQz7Rvo9B05E7Pq
 YEYWImFLNamZaHews0aKoOKlKk0d0F8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 impostorscore=0 suspectscore=0 adultscore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140068



On 12/1/2026 11:04 PM, Srinivas Kandagatla wrote:
> On 11/30/26 7:53 AM, Shawn Guo wrote:
>> On Qualcomm Nord, audio does not come back after an ADSP restart
>> (echo stop/start > /sys/class/remoteproc/remoteproc0/state). There are
>> two separate problems:
>>
> Thanks Shawn for the patchset,
> 
> I tried it on my Glymur CRD, i get errors, are you not hitting similar
> errors? Are you using any other patches along with this series?

Hi Srini,

I saw similar issues when testing Shawn's v2 series on Glymur CRD.

The clock-controller device survives the ADSP restart, but the SoundWire 
controller loses its hardware state. I observed link failed to connect, 
followed by -ENODATA during post-SSR playback.

I worked on the additional SoundWire recovery changes and posted them here:

https://lore.kernel.org/all/20261214-sdw-ssr-recovery-final4-v1-v1-0-79dcb5b3d7dc@oss.qualcomm.com/

I also used Mohit's GPR callback-registration fix (2/2) to address a 
separate probe-ordering race.

With Shawn's three patches, Mohit's fix and the SoundWire recovery 
series, I validated four consecutive ADSP restarts on Glymur CRD using 
next-20261209. Playback passed 20/20 attempts, and capture worked after 
recovery.


Thanks
Ajay Kumar Nandam

> 
> root@qemuarm64:/sys/class/remoteproc/remoteproc1# echo stop>state
> [   71.732839] qcom-sm8650-lpass-lpi-pinctrl 7760000.pinctrl:
> __pm_clk_enable: failed to enable clk 0000000050f780eb, error -5
> [   71.732862] wcd9378 sdw:3:0:0217:0110:00:3: IRQ sync failed to
> resume: -16
> [   71.732872] qcom-sm8650-lpass-lpi-pinctrl 7760000.pinctrl:
> __pm_clk_enable: failed to enable clk 0000000050f780eb, error -5
> [   71.732881] wcd9378 sdw:3:0:0217:0110:00:3: IRQ sync failed to
> resume: -16
> [   71.845564] remoteproc remoteproc1: stopped remote processor adsp
> root@qemuarm64:/sys/class/remoteproc/remoteproc1#
> root@qemuarm64:/sys/class/remoteproc/remoteproc1#
> root@qemuarm64:/sys/class/remoteproc/remoteproc1# echo start>state
> [   78.314896] remoteproc remoteproc1: powering up adsp
> [   78.317251] remoteproc remoteproc1: Booting fw image
> qcom/glymur/adsp.mbn, size 19781592
> root@qemuarm64:/sys/class/remoteproc/remoteproc1# [   78.736970]
> remoteproc remoteproc1: remote processor adsp is now up
> [   78.737837] failed to announce new service
> [   78.737843] failed while handling packet from 5:-2
> [   78.758165] qcom,fastrpc
> 6800000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1: reserved
> memory is beyond device's set DMA address range
> [   78.758218] qcom,fastrpc
> 6800000.remoteproc:glink-edge.fastrpcglink-apps-dsp.-1.-1: assigned
> reserved memory node adsp-rpc-remote-heap
> [   78.758405] platform
> 6800000.remoteproc:glink-edge:fastrpc:compute-cb@3: Adding to iommu group 36
> [   78.759481] platform
> 6800000.remoteproc:glink-edge:fastrpc:compute-cb@4: Adding to iommu group 37
> [   78.760363] platform
> 6800000.remoteproc:glink-edge:fastrpc:compute-cb@5: Adding to iommu group 38
> [   78.761047] platform
> 6800000.remoteproc:glink-edge:fastrpc:compute-cb@6: Adding to iommu group 39
> [   78.761748] platform
> 6800000.remoteproc:glink-edge:fastrpc:compute-cb@7: Adding to iommu group 40
> [   78.762390] platform
> 6800000.remoteproc:glink-edge:fastrpc:compute-cb@8: Adding to iommu group 41
> [   78.772502] PDR: Indication received from msm/adsp/audio_pd, state:
> 0x1fffffff, trans-id: 1
> [   78.772557] qcom,apr 6800000.remoteproc:glink-edge.adsp_apps.-1.-1:
> Adding APR/GPR dev: gprsvc:service:2:1
> 
> root@qemuarm64:/sys/class/remoteproc/remoteproc1#
> 
> 
> 
> 
>>   - The sound card takes 5 seconds to come back. The q6apm GPR service
>>     probes about 0.5 ms after remoteproc reports the DSP up, which is
>>     too early for SPF. SPF drops the command without replying, and
>>     apm_probe() waits out the 5 second command timeout before the card
>>     can bind. If the card binds earlier than that, its shared memory map
>>     times out and the card fails to come up.
>>
>>   - Once the card is back, playback fails:
>>
>>       pcm1681 0-004c: Failed to enable sck: -6
>>
>>     The q6prm clock controller is a child of the q6prm GPR device, so it
>>     is unregistered when the DSP stops. Its consumers stay bound, and
>>     their clk handles are left pointing at clk_nodrv_ops. In addition,
>>     the DSP forgets every clock request and vote when it stops, so
>>     clocks that consumers held prepared across the restart are no
>>     longer running.
>>
>> Patch 1 polls SPF with a short per-command timeout before q6apm
>> registers its component.
>>
>> Patch 2 makes q6dsp-lpass-clocks track prepared clocks, and adds
>> q6dsp_clock_dsp_down()/q6dsp_clock_dsp_up() so the DSP service driver
>> can mark them lost and request them again. On its own, it does not
>> change behaviour.
>>
>> Patch 3 makes q6prm keep the clock controller device across DSP
>> restarts, parented to the remoteproc platform device, and calls the
>> new helpers from its probe and remove functions. No DT or binding
>> changes are needed.
>>
>> Changes for v2:
>> - Rebase on next-20261127
>> - Patch 3: Explain in the commit message why correcting the fw_devlink
>>    supplier of the clock consumers does not help (Srini)
>> - Link to v1: https://lore.kernel.org/all/20261115032027.414953-1-shengchao.guo@oss.qualcomm.com/
>>
>> Shawn Guo (3):
>>    ASoC: qcom: q6apm: Wait for SPF to be ready before registering
>>    ASoC: qcom: q6dsp-lpass-clocks: Restore clocks after a DSP restart
>>    ASoC: qcom: q6prm: Keep the clock controller across DSP restarts
>>
>>   sound/soc/qcom/Kconfig                    |   1 +
>>   sound/soc/qcom/qdsp6/q6apm.c              |  50 +++++-
>>   sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.c | 147 ++++++++++++++---
>>   sound/soc/qcom/qdsp6/q6dsp-lpass-clocks.h |   2 +
>>   sound/soc/qcom/qdsp6/q6prm.c              | 190 ++++++++++++++++++++--
>>   5 files changed, 350 insertions(+), 40 deletions(-)
>>
> 

