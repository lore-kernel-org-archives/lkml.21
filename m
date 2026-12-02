Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796209551;
	b=UwGWPFJqIcIVnhY0FKDjVDE9DWlhn/4VGfCSbjlpJUiEEZRMhHAWGBD18Rt25inLwNQE
	 OGC4HOxJeDcTOrkmiolgyHUIrQtuyNNdqvgihrC026bMBsxfw7czwQ5EKHz7RaF/22RFv
	 +BlAQk3r3/lM7ucmJTtHWtBwt2U+FM+rcRm/wvLj5Gy9a1wkw5APfnaH+527UV+MMKq2c
	 3FQSf+C5KNBiqujja9AP7+CiwQu5MEcY1ERdqYTZ6KIiOvaDnBp/34AEuHrbPgwJn6/T8
	 CeimuDVX5pLdp6yl0CYoucp/sSPl7EYajUNtNL2bsqXnsrM31xyFgyROt3oVjTJKNXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796209551;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IF5HJnIUHn6kFy+C5kb5WU8/hHIgJlYPVpyH6sgAZFM=;
	b=5qZOxfZS5ZFx+db3r2p52jAGu9QNJ0GJ03xtFr4Gj1WejvWFOR0N7N0sTd2opzd7NFbm
	 0gMrGl4ZpceNIdrXXTN7tZmocqff27q967qhvw9vDpJfNJPiYlE+3OoRN08owsOuW3h7I
	 G/sPmcA/7nqcjYD8Uc8kmRbF+D6M9dXbUm2fWkEWiWu6WAW9UUfHL6BGSfzY7ZqGPsVeb
	 2F33+g9OuhzqjZdn8utWP6HOFfQvYgB/oJeic9l0qrSmtnJP/mWJpB1Eh8AxLqOSV7la0
	 erTV9JxcAhKwiSaOvKiFbdS0089E7WpudJVEBJvTLjvAK1H3xyOo+GdjLFpmFBxA8Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FeKcBYhW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="i/a4LoSG";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E749606A322
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:05:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E749606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FeKcBYhW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=i/a4LoSG
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6n82382946
	for <linux-kernel@vger.kernel.org>; Wed, 2 Dec 2026 11:05:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IF5HJnIUHn6kFy+C5kb5WU8/hHIgJlYPVpyH6sgAZFM=; b=FeKcBYhW0iI3x7ew
	mMQo+yPiDWcNY0w7fX9jeVVB559BobTWQFDgcmlSAZD0QclS04YXlexiyJjJeQqA
	ZiakGlvT0zpy/xyrt4pjALyNFUytt4f01NKHEAcM+YuX9G/6cJQxP/CuaKakN3VY
	lgETeZQVK4RzVsJqd1+70cXqTu2aovRI9jrFXiC0Z76SkXD6Ft+tGckrpPqOa+UJ
	Cl7DLP2UN87sL8FQEH6IvPatDUCuL7Yak8rrDgbAEMm2opDgPpSEPx6R27gTR2ZG
	2PCjkGlSL/Y7hYOf41QzxMXDJq3uUOHexofiIj3omSa13TN+JihqZ5kwdoLrx1MY
	ud5plg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9k10m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 11:05:50 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b421417c3cso11249533a91.0
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:05:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796209550; x=1796814350; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IF5HJnIUHn6kFy+C5kb5WU8/hHIgJlYPVpyH6sgAZFM=;
        b=i/a4LoSGqp4/dqbfApk3608H4TIaRk8i3AG97baUOWQdM3bMPBXTwTKxJo/mM0tXtR
         VZ+JyCqqxjcHvM0chSWM05Tv6ERkMOKsQzZFonGeeZHl0eHQZFpzrD6nHrn78SRPhOQo
         Cl+C5gueyBZWaBHZJQGeCKew5TZsvwLHtfVnZhW89cT7qkzVLwY778mSdy7n8QhZLs6D
         ksPequyb5rnDXisgG80zYuS21gzf61IiNKFMO4f6bk8OJmrLwkwqV3oEeB8YsmbB1Tyh
         db/mt1T6qe6z1XAGpQhD3IWLFwNmcZDawKyPfAXBPuyLJi4EyGuvHDZQ66875JaJzAAk
         pvXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796209550; x=1796814350;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IF5HJnIUHn6kFy+C5kb5WU8/hHIgJlYPVpyH6sgAZFM=;
        b=PU5LRSGRqSM9RANeXAayI9grdzm4oXUqLlmqjpkleS2W42RWQuwAScMiecxFc9hrtA
         4IyfsWw33qao5eobcHmMhKpmS7ACs7+Z6vbnUWiKiGU33trVNQNI80laG2Dn9epTTa+x
         cDcSOTC+5kQ/3oCbbSSJds7ZTBW6xhNITKXRFIYNt+4oDMspYJMe0fyCyNhu9veOcx47
         YIP1LVpfZ6a7P94pyjeDi0eqY2dS/XrhBSm6S6QumIwsrDp/dWLqPSF6zqEIt0K6Rux+
         D7p1jqKO+oy5qn8dWx4VlQw+KxzFSYqZbZvFSCP1zEumMu+zFfjLM5n09j148Uj9i/2S
         0xdw==
X-Forwarded-Encrypted: i=1; AL+hErFauJacOSsxSp8HTq5JSTphz6Uhj7ai+HsM5EeC7jQI49Z2g1uylL6MKkyojuXYpQ5m1qgGzfuuEMTCKss=@vger.kernel.org
X-Gm-Message-State: APuU4Z/a/1KFPXxo9DxWlOD/YkxfqFbMI8l1JRThvkxq6OAVwiEO3Ghw
	bPTvncNOWysSSgVTog7iCiPtyv8xLgbi+g7b0zmrsMu3uDo8FnnP51nGeDOLycaFvX41nv9o//1
	VIol4ola1FxoH2lkEMrtW1WOBxtlOJqXK4vs4qoHWrEbsdA8qbcc7w1Jgqh9s20sVFpO5yU29cA
	==
X-Gm-Gg: AZFdTZdrP4qGZP6niXk9gW0+DmDepxN13NLTovATfwEnIOkXRsX5Qso2ikPVL8ZfETO
	JKRqzCqzkHEGX3AkGe0+pYNblbuKlYb+nwbwqU48KeCJNURCWBvkgY4Qwzl/YfQ0SZPH5FQyjx7
	38v8HmEOaYeT+kF8Je5QVYU9jNv0lyqNGxFI/8h2Mh6wtwgljLPU67FzeT/YWxc0eBz3OGaj1Kv
	h9GJHuTNcpOlrr8mB/FU3qUqpFAs9iyR+LkCbuwOrTcX4AU7aZEREFOSeftlymi70VaOWAbrsuj
	TbnmQ+o/s4nxe4SvvMVF3iljiKaKqobad1Ek2tIc1xCPoGhEZzEod0ABcEwZoAFkrPBJ4r87FpE
	TCtNvCyVS0BbMtFJf9RY5RE/BV+9kG9qcXtlNlCccWEEamOBcTvKiYzIVeLgtnD2moLHoWP29CB
	L/iD2qALOo5KsW972wWtqunSQQ3kWZGNQj4vi1+tRwMlJGBBJmyQUcUEC2s85CLTBv
X-Received: by 2002:a17:90b:4490:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b41c7b606cmr41189677a91.7.1796209549825;
        Wed, 02 Dec 2026 03:05:49 -0800 (PST)
X-Received: by 2002:a17:90b:4490:b0:3ae:a531:4e73 with SMTP id 98e67ed59e1d1-3b41c7b606cmr41189647a91.7.1796209549240;
        Wed, 02 Dec 2026 03:05:49 -0800 (PST)
Received: from [10.50.52.154] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41aab4729sm62023023a91.0.2026.12.02.03.05.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 03:05:48 -0800 (PST)
Message-ID: <9324857f-29c7-4bac-92a3-51094bb46fa9@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:35:45 +0530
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
Subject: Re: [PATCH wireless-next v4 03/21] wifi: nl80211: add SMD BSS
 Transition sub-state STA flags
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261106-smd-v4-0-62e39487f51a@oss.qualcomm.com>
 <20261106-smd-v4-3-62e39487f51a@oss.qualcomm.com>
 <3fba8cce0b09251c7d88788b531ffbe12a79307c.camel@sipsolutions.net>
 <aeb887e0-48c3-40d7-8e93-951231dd2ed0@oss.qualcomm.com>
 <7a83c6576a0797cfc009066ef768e2828284c212.camel@sipsolutions.net>
Content-Language: en-US
From: Pooventhiran G <pooventhiran.g@oss.qualcomm.com>
In-Reply-To: <7a83c6576a0797cfc009066ef768e2828284c212.camel@sipsolutions.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0ffb8e cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=Gkycd6XYTMEWGFjlTm0A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MyBTYWx0ZWRfX0ckMrsJovZbS
 91YII2jvWqmrUROnsWospSAQzdIRTxNKVXduVmb21j9zEnApj6K9aVW5c0Z7ItcK+BLELBd8R9p
 NAxXeRMGZVJDPrJjM8esbfDKUboHwH4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MyBTYWx0ZWRfX89KBJRVuI866
 CVYaDF4QvzVTcdPeWpyLe/81A2zIN2zRigIhiD/Al4eIEC/ak6WRmtfQf+Jtd0204ieWWDP5B4b
 KKBrhibmzfV4iQxYd+vRF4kxrXe1xfj7B2A6BymJbuX0WLBhvL162oE7pWk/pg/uXdM+EXio0Li
 SdugMMpy85KOwMpkxG9TXdTbNR1V0UnAqd9tPi7+MrezpNbsOBzrm1xVbmVQIfqg0dPYhDiC4Se
 ZAskKmbRwiTBs0jNXcFYvTOuzckiEHL3wwLqyXdhQkDc1Wa8gHHLSCQiI5nl8Hn8BphfkOtRVyn
 59i2GZ1QSWZOh9gyaIP4JPWvCJj7LkS+FfQ1ccyCC4E4ozH77YwnKLwjoH2gOgQ2OXhfsdp6Edu
 G4XqtbWxB1DS1fww6ED6MVV00hlT9SnqoYdDGZzVkQdOdGqfjeu2/6yPmOGcowOqoLhX19IDyjt
 iRQyYlBuPC7yewJq3Ig==
X-Proofpoint-ORIG-GUID: q38QweczFsuffrHsnmQTfn1jknBpILDV
X-Proofpoint-GUID: q38QweczFsuffrHsnmQTfn1jknBpILDV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020043



On 11/16/2026 04:20 pm, Johannes Berg wrote:
> On Mon, 2026-11-16 at 15:51 +0530, Pooventhiran G wrote:
>>
>>> I'm also not sure why you need to distinguish between the latter two at
>>> all, hostapd is going to send the ST execution response and immediately
>>> transition to DL drain (4c) or back to 4 anyway?
>>>
>>
>> The 4b/4c differentiation is needed to resolve frame filtering (especially UL
>> data) since the requirements differ between these two states. There will be
>> some time here between the reception of ST Exec Request (set 4b, communicate
>> with the target AP MLD, and get the confirmation back) and sending the ST Exec
>> Response to the non-AP STA MLD.
> 
> Well, technically yes, but there shouldn't _be_ any UL data (from a
> compliant non-AP MLD). If that's the only reason, do we really want to
> make the implementation more complex for effectively non-compliant
> stations?
> 
> I understand that you need to get the ST context at some time between
> those points, or already have it attached to the ST execution request
> frame, and then receiving and accepting UL data from a non-compliant
> peer will ... break things for that peer after it transitions. Actually
> it's broken anyway, regardless of the AP dropping the frames, since the
> peer continued to transmit. A (buggy or malicious) peer can already
> duplicate the frame on the DS by just sending it multiple times. In your
> (planned) implementation, the AP can't even protect against it fully
> because the ST context snapshot is at the RX time, while moving the
> state takes a hostapd reaction, unless you say that the FW also has to
> move the state when it takes the ST context snapshot. In the case you
> just discussed with Allen, you could move the state before taking the
> context.
> 
> So ... that's a fairly long-winded way of saying "is it really worth
> it"? It doesn't seem to buy either side anything if the peer isn't
> compliant, and has no effect if it is compliant?
> 

My bad, missed to update this. Apart from packet filtering, we need to
indicate the states to driver/FW to update the TX/RX queues for scheduling and
RX control (as discussed in [1]).

[1]
https://lore.kernel.org/all/c0589fa7-3a15-4f33-adf7-743d56f13daf@oss.qualcomm.com/

> johannes

