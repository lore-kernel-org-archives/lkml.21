Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036979;
	b=F489/1WaKZfiCJB287on7Y4OS/O9YUqYF9A+5xzb01nRLXHn67qPFpVsH8GnMJbxGNcw
	 yl0y/vGD/tx/hhgcMRcjNHGc6aZsH6Hjkgs91qY2P+07EvLtqE3xJlwnwnE4p1tPYdxKz
	 XGg7GSgzwaDYfAU//CCm07dQ3L0o1g4yw8lVF/nUDrv6dEunA2urWtqLPJlN9RPD2l7o/
	 2RgB21l82GlEOf6zDji3ZfHj13O6+21Z7iqOb1MoHW0RNlhn4kIxXgNcDvgMS2FCBqrau
	 1o2+3FIO13+ZrdtLqMCO68iUeJATSex8tuPenLisFwT77VNLRZrCWXjZ3UmOTOQmm9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036979;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=;
	b=Lv3EdjsvFdTnEXTqLnZ4SqADWk4BeYfSTWtUFFoEpqiVBNYy66rKsgvZ9a6xFN41vkKk
	 I/iYcRxItHw/U9v0/eA0wC2Re9uUdA5qp/TkPYqLWIeGabjRj+y/dJptzYdiNeAq9F5Zb
	 87d+sjjnKIINQIN+cZDI1NRgobcvtr5Fy+18k8LeRFsA1Loc21YBatKX5lQP1ozEA9+/G
	 AX3BfMHkZZJ9QHMuGxlnsKjFnsqM2cNxNCVSN0MJq23xEUBqeFwimhnn9Koq2L0Goa+Yk
	 VMIDZ4/Wz7M53Bjov2sa4wYfa3QDt62BOfPXDSclL54Y0Z7X2GPkKogQTTv40qdTHDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzFpMcsB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hfo7uMPc;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4564606A329
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:09:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4564606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mzFpMcsB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hfo7uMPc
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Uxl72003997
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:09:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=; b=mzFpMcsBXDxtJtQI
	I7VlQ3JJlXRPqaZyyUdwvFpUVGoPIzzBOeno9MtChFTMRM7IFBN2v5j1F6Ym/uq/
	PBqBSPM5ldKb2cq3cLsYakBvxgecb2wfVIP8WCD86KrUTXQmnHwBm86QgZzoeSko
	WqCJiXD1LzFi8/lL7oZudh4yvizGJYYrQRU7oHWH86tFHL8daRU0b94zXw32aTaS
	V6Y4fBYNXUBO//dTwjP2LWbX0TZFsEkVyERITv5gGWhIkO6da4H9KnyFMSdFUR6g
	1qQNAPDlomJJCofSKlYx+wow5HwT38Tnh1KKbIb8ifbEdny7U2smOhIJIra1fVjb
	LNWXCQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477h190-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 11:09:37 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-948d83322f6so1002763985a.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 03:09:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796036977; x=1796641777; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=;
        b=hfo7uMPcs6gmokiXjneoiCv0Og9XzFRVb+WdFuPteln7rCZoEktKddAlpZOD3VlQkk
         JURrHQD0IdJ/Qh33CNMHxKHZCEZFt0OV2NsaHGdHiRetun+fv/dL9RDkL+YOdWR9Y6q1
         i6qGugG6/YrQQTpYeH+lhiDWKjHxqE54J5sagWGDtrepnenubbt+7wng4Dj6Ed44AtWI
         j+wbff76fuQqu5rr9iiAAZ+Kszukg+KZxhZujp03byuYjGbdagaYXlYKaug5y1ZPtuGA
         UtbcPUpngjxh83iz/5+2SMujWVZRvY5xDnxea7lZYiAgfsu/2lFs/9en84FG0XvEsOM9
         MN6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036977; x=1796641777;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=408NKKhNgrb0yBGuQ6vKRce3XTwq0yfBgT+apySdU40=;
        b=sUOT9m7UdxofqDHIafVUd02+AMU5SeFbvuBUk9wBxqOSUnJ/SIuLa0dz8ctNLkVVG7
         k51owbUCh6c/YfeiBNVFB+821qLnoSpx1BAiFuws7KIg1KKwXyTFPILpud/d17ZA3euc
         ZD4BP59GIipgErI99KyqUpv7IRyjgwc5FM73284bVZ6IH2YwIWySV763++Zq4Oo7fTdW
         14NCWirE5uGrgR7nNKvDnepQjav8uATMALErpODuvm7s3IIjQGzgNq06UuZvLqFDFp4H
         tRKRSHMmEQ7rUZF9eeP6AcgurSkVckRklwF6A5Fe/fCCiXxZ9clsgKKRmWimq71ip1eo
         4hPQ==
X-Forwarded-Encrypted: i=1; AL+hErGRavawuY67qVtV5UTG7nfceJpXIgtl0ZbOV/3CRJ3xXlEnfBuEsUw3at9651hSH60c3sI5XSLrsgzog8g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Gl7TMBYrCbsb5M6Tj9gXqxlpVYaLQcoh1+Sj7bMyizZIcZBbA
	a2rp1m7PsO0bweFoDoK57tgw0ZHmxizmyfPkcDtABMjt+9ZO0kKUpKNVk8CqJmC99J0dtgVUwSh
	sYpnw8E4G3W38wb8fCZX14Q3I3qeCL1WaPrdDf2nW2zyZ/aQVFgUjtYXwC8ka2k4b6zQ=
X-Gm-Gg: AZFdTZdax+mFO2RL0t9AUlkNME8HxjeFQ4tvNY2ITIttgPOLN+zzhIiH2M8vNxMCkAw
	HLxfsZSVY5L0/0XsYzy3VyaTQ4HueeYQWWvEFas6YFlx36MUB9SrVgynsPZCbJAnlooLZhLzkXo
	zoGK0y43GTLfhK4QBMOxCwa1H+kDWRW6nB9lTlFSXQIwwEP3Ujrlnl6CWCWxVnCbebPzen3JGG4
	AltDKJeund573xok63lm/QaS5DIHjLf1hTw5KjjkLRYsvnXYr1PRVaFZ6stmbSoEURN8ma3a4e8
	g7AJAIL3Wq7n0nWPv6UsbpcgarrRKuXTC2s92XcHYtZKF6XgXamNl7+ljqcLCi7OvsjswNDc6+J
	/WL/ok1XIq5krf2Epdcs9VH6OjXcHmGXQchAL8r3fgDbDUnKh7pImHpHOpB1da6hMH4Z4vXCjF+
	7OoA==
X-Received: by 2002:a05:620a:a19c:10b0:949:bba7:5708 with SMTP id af79cd13be357-949bba7874bmr4219276285a.56.1796036976856;
        Mon, 30 Nov 2026 03:09:36 -0800 (PST)
X-Received: by 2002:a05:620a:a19c:10b0:949:bba7:5708 with SMTP id af79cd13be357-949bba7874bmr4219272285a.56.1796036976382;
        Mon, 30 Nov 2026 03:09:36 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm166201666b.26.2026.11.30.03.09.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:09:35 -0800 (PST)
Message-ID: <0a64002a-bf12-408f-bfc3-366e0fd182db@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 11:09:34 +0000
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
Subject: Re: [PATCH v2 01/24] ASoC: soc-core: always allocate default ch_maps
To: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261023171433.820092-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261122161437.5994-2-srinivas.kandagatla@oss.qualcomm.com>
 <87a4mrq6sv.wl-kuninori.morimoto.gx@renesas.com>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <87a4mrq6sv.wl-kuninori.morimoto.gx@renesas.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: xxdxuzKr-KC4int17wrhSTyCRS_ksukp
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX1qaYcjA8nJBF
 y7dxTrUZfnCrDZpGnDcocu8P6RAct6KaHw0u+OXG7yllo/m79VF96vVLPpOGAXLE7kADStH8/oP
 SUw6qRMrOrCBwDWBXY6XCEwIxNIxKVw=
X-Proofpoint-GUID: xxdxuzKr-KC4int17wrhSTyCRS_ksukp
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d5971 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=HGE-Ny2RMiq9GG7ijjMA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NCBTYWx0ZWRfX7qmBz/E+LRMg
 1rMQMdf8IkYqVegvqXUbEhyn7XORtfdvqkBKBSE8cBMDRe/JlfSPob57B5WM9DvHxahKRkWlh9o
 XDrdQvPgcBzZbFGYwBMx0p+tqlfPcWhKF+otZ1zelOajNs/l7z3qY+bm0BjLvT/4ooDrEByI5/T
 RpHa9DlzEJbxwE9GcdHKdaVCTptBT1d4CWX9ZNORCR9FacqtEUDT93OOYVzmsCFI6b6SvMZbKGX
 WG2tpqbR+dnuiojcPybJ4uAH3grAdkMIay1MaHdiUhN5SadingeetFK5F8dzNe+u+cqw6k3hedR
 bBgAe3tJTPTsSm1KuPTXitEz1JAyLIp+JCV7ACQq1+wroPVe6avSikzJdaZw+5rUkwrb4FzmJxU
 4wLfCry8Y75uYj/DjTAbIPMuvOELq7uLEmHjO5OJnmSdJk6+KNhCsLGSNIZXKivnXeak2pvG/q/
 Xa6bH+c3nigxBreNzSw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300044

On 11/30/26 4:31 AM, Kuninori Morimoto wrote:
> 
> Hi Srinivas
> 
>> The default ch_maps come from three file-scope static tables of twelve
>> entries each, and links wider than twelve DAIs are rejected up front.
>> The cap is arbitrary -- the tables encode "cpu = i" or "codec = i",
>> information soc-core can synthesize at bind time for any link width.
>>
>> Replace the static tables with a devm allocation on card->dev sized
>> to the link, and drop the MAX_DEFAULT_CH_MAP_SIZE check.
> 
> Hmm... do we need to alloc ch_maps for each links ?
> Except N:M connections, the pattern is same.
> We can share the same maps.
> 
Thanks Kuninori,

> Current size of MAX_DEFAULT_CH_MAP_SIZE (= 12 current) is no meaning,
We have two choices
1. to keep updating MAX_DEFAULT_CH_MAP_SIZE, in my case for 18 it will
increase .rodata by few bytes. I can get away with changing this for now.

2. looking at the users of this ch_maps from for_each_rtd_ch_maps, all
we need is an entry based on dai link num_cpus and num_codecs provided
by core if machine driver does not provide ch_maps. We can add small
helper to return these value for a given dai_link and avoid the table
and MAX_DEFAULT_CH_MAP_SIZE together. That is something that I can look
at if we prefer this option.


--srini

> just a temporary placement that I have thought enough size.
> If you need to have more size, please update it.
> 
> Thank you for your help !!
> 
> Best regards
> ---
> Kuninori Morimoto

