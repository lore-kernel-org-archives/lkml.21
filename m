Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796074772;
	b=gAl4i3Gj+PScOwoC5VuixLawUW5cU+4j46EAGGGp9lvqAbAwz1fUtgjW2pivf+rP2z8E
	 TUa1AX1Gbs13y4z1cHPlpQVQk9kIL3rtXW5VKrSj4TkraRaFVvay0qCm+n0gvxtT39MJW
	 2h5O3CCNLqkuG98IMl0srcuZflrM9TiDnwsugFOMoMTYuK3J0dDX/jaMYdGphb7cRdC1s
	 C5FwMr87RAVXDRkGlJ+OI4GWZcvyLeDOwrK9a2oOCfXaBagymcrzrJL54Ji87WfYbvPDj
	 GZ5IbgiZnRVz7hZ/St6BV+8m8dhEXOkZaBHaUkQH7fMGl1XxDwu9aUrg5dH1ynEKCSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796074772;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aK9WmvSRwLHlOLkcoCjcUYw12shTPpiCYfjlHUSPAkI=;
	b=iNgy7EceUFkg1omIz5B7+H9HsP1ftdgm6h4lpf7FJR5PyaLsNeH89NCpd89rcqiiPF26
	 WihkJaWXABWdtKXYz0wK5OfjAB7NQI4lRg6jFtFSyfBc4jDCljHGm5luVmtOtT62tHVPA
	 x/SL+xM0goke4GQGbrVcif/UPXNC78UF/N+pcBoUEsodJtjPtcMGQ7cpROvRTGQF6fxyU
	 gz5ZjxWyk+kt1RiORQyLw3WGtdbslkm8L6V+QZx50F2o/vp5KgtneE0n784JlqL8XAHee
	 Ofv6mugkydb7kqjcO7QW4wKdsITjjLqYx5ZxKDm02G3bPoEZiDM2A8v+HBSxA6Dv7+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FsFLq2Jy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjzdy3Dm;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBC7606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:39:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9FBC7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FsFLq2Jy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cjzdy3Dm
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUKQf2U3186964
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:39:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aK9WmvSRwLHlOLkcoCjcUYw12shTPpiCYfjlHUSPAkI=; b=FsFLq2JyxbENBGsX
	VcST7I+xi5nCpfJXXDEAn0OScGxeAreBNdtwYKxVQG/aGJkRCpx0JSosNTu0RFtT
	/fUMbv4oAjPvxmmyk6FVAUMFdpnn9OP8nXFu2iKn0bSXud8Zo95Xd8lF/IefHw3m
	yapWtMIPhDnr0t6s9EoCHIARBWEBRRNfmQt3F+h7BQnH6dBIZ5BymLgedgJM53hp
	mJ/AdQN12vL1LWHpJgnJ43iiJTaXjdgsQz2d89c2fg8HjmHxIZ9tcByCliNj9dAI
	No69uG13qyu3eaRTJjb5Lo6XxhiZeLyApAfE7iD+HFOGxNYXTGj7dJPhqlDBcDem
	+fEuCg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfubh8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:39:30 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d322fcso173786185a.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:39:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796074770; x=1796679570; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=aK9WmvSRwLHlOLkcoCjcUYw12shTPpiCYfjlHUSPAkI=;
        b=cjzdy3DmVLKIEf08xP42/+IysxXBBUw61IdC9RMyS0Fgh2r6m1pWv3mWruy8lGFYxa
         IUuvmM/eDpSC/fiGNoNrMTk41UY7+5SdM4eBoRPLHdJG7H0P8ESootMU1f+gv1DdC7JP
         tlsWSnwKz6FGUhMv328500Hr32Bo4OdDlA1rP/6vcd8JUSB8iIA7yud82bP2UQ+zdZqM
         mF9AqoXv3tDKMX98Zb92XkME+jAFI6Ai0yyyIe4k4WHo59Xbtr1nPv+CegJMgQ4VVayo
         w78WAXuYMCl/Ualhm71MZQIQjqtm3a1V1b3tZzZqVfDzznyYaWzQ8m7y+Ka46NSku/3a
         xMgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796074770; x=1796679570;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aK9WmvSRwLHlOLkcoCjcUYw12shTPpiCYfjlHUSPAkI=;
        b=W5Z7A3P5Fr/GpqC065NnQGvZuWwIN0sTKBblvAoF/mC4iJJA26JrrZcsrdeMVSm3so
         Q0gnGW2CEe1bb6FcGkZnJG9dEK1jrDaye2baczDHvc/uxYzV8j7LEQVneyeaECMGaoe5
         ILqJyIrgfx4hs56as+d8wa6r3s/gfm9YbXGPQo633Q39z6vtiP8JjTVsivYPtv0JtQhr
         ANQaN9GgliH2B+VU/91iwZCc2/2k+HAqaL+aaue3JvqUsR/UrNvBl7JhjqzWjzJBVH64
         X5gKBD8tvVdxOlbQQ1SPstd9Kt+McvC0Aylz2LOyiJEwhTPevcznN0GYmAlU8cQzReGg
         Zp7g==
X-Forwarded-Encrypted: i=1; AL+hErEZu0fFYjlGwjO0bMb2sb0XtxHxvov+Go0WRP2LfEp/MfmONWm0MBzdXq5r5gz74aPuXS/N/qbH/hWpTWM=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XVgY3Ppxe1GowlpxcQRbTVbp0KQcTh6/H2t8L9y97dalB5fQL
	Xbx3Uidr44vzhffJ9nlhmKKAADBwcPeq3Q81GzKvkN5Ul4DBSSRfIq+q4GgocVQk20T5iV4vP6s
	a3Hw5YugaCnchIZLupdklgYiWDysE7Yf73nwTl1Pqnfq2OWlxjJw/e1IlByhWVpQC8/U=
X-Gm-Gg: AZFdTZcI0S7JhSH4btqIFlWhC9iACye2VsKCDW44ubaqNCoa8SkffN+fqGfHUbup23X
	VBd7yhorsTOCw99PpBUZTMUOtcjTsFg6Ucga8MAjrjKbgb8GIR7qFSN6csdElY3WdqqeVT78qsR
	bJumhZF9umMyWn0popujrsm7FE6rHrnPO/TYoHNkOSOGhLfzBXeZ0mtY555wktKOAoLTfIEByfv
	eoJDKpzgPpqugFj2B79cFANPh51XsZmdAGtgtiv0cP0Nghxonf+XfR/vFa4HdkJu2y2qF3Kl/kb
	owHt4x+9J3/7J8jXjbjutH+FGmFuvEoMXgI4DSPQQPQ5xmCtgxT7N+F4xqDtwhUiqhITIKHNrAB
	0CiWIbkjY0padwG5kk/VVpfXEy2y25gllp/jPG3fyNI56YP39BqDIk0pbU+HAPz4FSmQ2ojZoEN
	qa/A==
X-Received: by 2002:a05:620a:4443:b0:93e:c12c:f121 with SMTP id af79cd13be357-949bab3e8eamr6397888985a.77.1796074769512;
        Mon, 30 Nov 2026 13:39:29 -0800 (PST)
X-Received: by 2002:a05:620a:4443:b0:93e:c12c:f121 with SMTP id af79cd13be357-949bab3e8eamr6397883485a.77.1796074768973;
        Mon, 30 Nov 2026 13:39:28 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4ab6ae2dd55sm65436818f8f.30.2026.11.30.13.39.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 13:39:27 -0800 (PST)
Message-ID: <61429a6e-0bf3-4b1a-bb73-f02d345ffb4d@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 21:39:26 +0000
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
Subject: Re: [PATCH] ASoC: SDCA: push port+cluster caps into DAI driver
 properties
To: Charles Keepax <ckeepax@opensource.cirrus.com>
Cc: Maciej Strozek <mstrozek@opensource.cirrus.com>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        linux-sound@vger.kernel.org, patches@opensource.cirrus.com,
        linux-kernel@vger.kernel.org
References: <20261130121702.321036-1-srinivas.kandagatla@oss.qualcomm.com>
 <aw2Uew7C7hJe/ULL@opensource.cirrus.com>
 <aw2W/2/bGC60CdFG@opensource.cirrus.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <aw2W/2/bGC60CdFG@opensource.cirrus.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA4NyBTYWx0ZWRfX/9fIRScVUW/H
 JgZ2G4fAAZUZdx2pGKxxSt1bLqN/dWDSpSNZasoROwJuj2CSfZMGe9uUX7aA0M4iPgVB4P6taAC
 fZAUTEK4lmYcUHzAj4RqchwXA/oV30M=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0ded12 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=O_li1I8OhTR62LOTP_IA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: r6KzXDIDc7ocQDcIfp5rVdSkOk0Uv4yB
X-Proofpoint-GUID: r6KzXDIDc7ocQDcIfp5rVdSkOk0Uv4yB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA4NyBTYWx0ZWRfXyxkckHrwKp4j
 KHT8DVC3yxVroDr9rfUvRnwT//jP58vYXV3vLS9E2PLlyb6P/yyUxnz3vwDcq7p2St8ldx5FwSY
 7l92XGqnXcCxcW1gj/ilfR1kJHCApJbHEMGqTX8YJFL3wHQCoPdDoiz2zA9VoZVzTNCDro0KlUP
 LpAmL26Llgw9y0J738rbdXxqDJC/3HrOmxIMtzpQJqAHHEmSYI03KnXX3ka7ny4n9cDsVDJqNOP
 1HvaS7yt8FDPyOgXGS+ywznBfd4Q4RaqeyZvUmx4nZgwRmy37aDoy3N4oH5Of7DAy96jbl4l/QJ
 e+yg+ihFXF2lYGu+7rCMzD+QxqtD9P1Q8fmyk0YrWDhfBmcCq4y22/tQMC2oYnZO3ZORE+TVEj9
 SvyQp476ISJfXU2gU7vS+hp7OngE3wbm5DppMXDCryskEc59IJjDnTXkh1gUePbjFFpmzRrerWz
 k0XpUUiUUmRfSezuMkQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_05,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300087

On 11/30/26 3:32 PM, Charles Keepax wrote:
> On Mon, Nov 30, 2026 at 03:21:31PM +0000, Charles Keepax wrote:
>> On Mon, Nov 30, 2026 at 12:17:02PM +0000, Srinivas Kandagatla wrote:
>>> @@ -441,6 +428,11 @@ static int class_function_probe(struct auxiliary_device *auxdev,
>>>  	if (ret)
>>>  		goto err_pm;
>>>  
>>> +	ret = sdca_asoc_narrow_dai_caps(dev, core->sdw, drv->regmap,
>>> +					drv->function, dais, num_dais);
>>> +	if (ret)
>>> +		goto err_pm;
>>> +
>>
>> Hmm... I think there is a bit of a problem here, I might have
>> missed in my initial look. We can't really assume that the
>> port assigned is fixed and available at probe.
> 
> I am kinda wondering if just going with your initial approach but
> with the addition of a FIXME is maybe the way to go here. I think
Sure, i will send v2 with a FIXME.
> there are quite big problems to solve here and from our side we
> only really needed the port constraints for the bit depths, so
> losing the channel stuff isn't a deal breaker.
thanks,
Srini
> 
> Thanks,
> Charles

