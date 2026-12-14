Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239155;
	b=3OnEYZnqccwH07jJagJNVfsOZ1DO1AbBTHoKFF7BUsm6v+X/rtRr9BjSANDFZ4TIus/B
	 0FQjo6SuQbD+8gO+/6PxA8qrAuL2Noos/1NyAR61/QjKicT2WXAyiMYi4dxtEx11keslF
	 nPXdcXEBjACtU2HKJGo+UGmpkYYEu5nRxK6MJlrnvnBjwu8vqqPmkIMSEOkGEqEOSRByS
	 ofuFHXrwIBB8xmkKrfH4cKix6teLHjKPxqaIQDWo8Jhc/1aCnoWVIkBvWLxwwL0S83bxK
	 eVpiq0xfZ9DkMn2NyRqRxBbLgTTyLlHIyorZEi3cLFPT7EjsYXzE/9yW8Je93Kzp6Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239155;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CB2wuJ8Xbh/i1iE/zM0XfyO1+9Mat2W/8EzDTxcAce8=;
	b=L57G/nSXdu42WFKZrIzuNsQjmuriUv4myJQNmaKocShBaeX9+WrsIGsTz6OimKFX0UeE
	 0N71f2hkR9pj+V9LEhx9oWRe79pC2DlahBOHcuVNJAHCouL8fWVzcd/9Rtt0Aty7Q6Xb7
	 KQrtkVR/gzwAh/Ao+82eHHVXh3po2g/oV4kSqBzfGmsFDAU5CbZ4nwznVV0avWN5hBor5
	 0ZoPOLfIRF/6AVfXLX7EloaAcwiJ7SA/4RjJqwFD0OOuToe0k2PsMxjaK9WE6xBo4vJST
	 fCVMUw8FEX7LNR/u1DHa7rve+oUrMvLdYbmAkCxU2PHE4WRgmhAqgVYA5+0OSzsGoYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdwlNegH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSYhBvAy;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B8E606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B8E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LdwlNegH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MSYhBvAy
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BE8oKQr3892690
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:05:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	CB2wuJ8Xbh/i1iE/zM0XfyO1+9Mat2W/8EzDTxcAce8=; b=LdwlNegH03RasO0P
	ptSeNCX1m4d7EimBjnBRbakm7EAsHheK4aIp06aO2T13ojgMymVL3xnaRD8D09sT
	OhHd4hLf8yO2Ab4zr7aSmtu5yI7ZLNGBwyGaU8mg0fENuOgpSN39ueeSi83wzC+p
	nOl1m++SeQQMRWUemO0tt43tH0lkR203DfDLd034SJj9n7sf1b0ZYpJiZBKy3iGE
	tkWaXiT9odPLAcQkPQY492UbccmueURQtRqoXbNECkhKREYtZiWTjtD1RdqCIUP1
	J7Is4vwGDH62/F8MNWdxmkSePRSPozeXJ5F7ivmE06PmzkfhIQUzxNofgsQdOpiF
	rDgOyQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjda2g20u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:05:54 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94b036d5778so7247385a.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:05:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797239153; x=1797843953; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CB2wuJ8Xbh/i1iE/zM0XfyO1+9Mat2W/8EzDTxcAce8=;
        b=MSYhBvAy2ODwF2AniQMxGzoxy0oR8oMKJu/LdZlZTpE5vwOQ0OsEwRPC1hrZZnUaj+
         p+GpJkwL34ymG43KTZ+GI5FpE0wJDE16lJ075mi0QJ0jalQTq+1YSgoQp7tKOnDpr9Ge
         pANUgxLOjFafJ9zWz7vBV/ba/I2cjXIZdOqgmJ9uteh8sVfNUGdZsJK5hrIUzG2HTuZ2
         bY2k+mCeq4NTQHlJIfVwKKxIDjnaF69VD1DfedItVh1JxBiEtHxOThbCBv0OStAQHnSA
         XRKmyE4yjIfsMOBc94/CJfQvQaA1suh8OZglF9qXqLEK4j2DQdT0ULPZeKfJ9FmoIoVt
         oXCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797239153; x=1797843953;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CB2wuJ8Xbh/i1iE/zM0XfyO1+9Mat2W/8EzDTxcAce8=;
        b=ZYf4G41hywEvgjPwji8K97un89KBnZs7lZ8BHGLuq44Pvkv7ZM0AS0FgljGQSvmMML
         Z4EbVnZTkW5jEJ9GxwR2pr029qyX4MkIy7gF8LROvP821n7Vemu7Rf3pFX/YTxOwMiqi
         VbIrKdHgllZj6SnEBf+ze9CeElwZFY8ztfeZscJ4W5boZqD72yt6GsUn36VuC+hjDfjK
         VDIO9+YqkUEZNZWSTLGcd8vI/rpO07pqYPfUkr5ZLHvyMpTE5V6CBvwq5OaRf/ektcAs
         LDyHktrIv3nPTfd0XwVdqVBN4S0OalD/uoxMPn46xmLuCbSczsD9bvxvyt4rzSRXszuq
         OaQw==
X-Forwarded-Encrypted: i=1; AL+hErESvwXbzlppjaPR4Bw4c21FHA2K8ZpHf5gdoSndbz2+WJJkSEP4UmavPfG+az2QKCtTYftyJ6KlW29AZNc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlN9lQjarhOG7DDFPrnUM70nQuZcYdbr3szkIXXYVGGtIWF/0x
	b2jgeoWpPpkgAs1tgoKalxeVS0yOvXjRl5wcBh2kZ/hUV91BQErB93ql3aZ9HOm0/ZVoAvMQ2mp
	VPOEXjzoqzRWcWaJiHaZklbjaXXBW8PJ4AzxnAfzycCfKWzZe5BV4kwMK0JarPhm8dfA=
X-Gm-Gg: AZFdTZda35Q9xuLCZ5Byb04ZWS+AyY5aB7TU+QC1a8U9vF/g2SycIZMQR+xOHZfRXWU
	eBqioTWxS9SbJtN6zaStGcX3IYL4cSi5d3mJlBn6nL43ta0RUEUrgQpj6PXYdbsWzXelgP0k3HO
	jMBpSVOfXzKMUF0BhTWLjkZhvAm0/gw4o+FlxJEtX3uUy+hTRLIb+DlgqGfWwWmVMulB9JA4DTr
	u8/70akZPy2E4YXjrrVjnx4aTvhhij2LcXbpqMg2kzfLhYXdjskTzJpoSZ5GH3bYmJ2sPz3vRSn
	inIUGmJ9/PLWvTu2H+HVY1PpeysxLheV+dVvgKRNrPSxm+OrjAwYi9bBG3IRgJUTdOJ5H+hx+D/
	cFmlUKUTSV4Kq6tt9Pm4dnPdZLPPk8qLAWkmVQp9n3jYXJivjQHvfHNjf8OLXHlq9/moZLuk=
X-Received: by 2002:a05:620a:561b:b0:94c:9c7c:ab5c with SMTP id af79cd13be357-94c9c7cabaemr183133685a.6.1797239153075;
        Mon, 14 Dec 2026 01:05:53 -0800 (PST)
X-Received: by 2002:a05:620a:561b:b0:94c:9c7c:ab5c with SMTP id af79cd13be357-94c9c7cabaemr183128385a.6.1797239152499;
        Mon, 14 Dec 2026 01:05:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c40e0f148fsm1920212a12.28.2026.12.14.01.05.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 01:05:51 -0800 (PST)
Message-ID: <e9602a66-914d-4144-aa76-97fd0d9826f7@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 10:05:47 +0100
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
Subject: Re: [PATCH v5 0/2] drm/msm/dsi: reparent the DISPCC link clocks at
 runtime
To: Krzysztof Kozlowski <krzk@kernel.org>, Yong Zhang <zy349931@163.com>,
        robin.clark@oss.qualcomm.com, lumag@kernel.org, andersson@kernel.org,
        konradybcio@kernel.org
Cc: dmitry.baryshkov@oss.qualcomm.com, abhinav.kumar@linux.dev,
        jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
        airlied@gmail.com, simona@ffwll.ch, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213232043.9933-1-zy349931@163.com>
 <c115e689-f39a-4a7c-951a-37a8906b2726@kernel.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <c115e689-f39a-4a7c-951a-37a8906b2726@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/mI0OT8 c=1 sm=1 tr=0 ts=6b1fb172 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=yVgkzcpbXMcUTM2A3iIA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: g7r_eS-ZnZYJEH1PI7mxbmyt3vwjDeJj
X-Proofpoint-GUID: g7r_eS-ZnZYJEH1PI7mxbmyt3vwjDeJj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX2lsmsfnRbQvR
 T959xJwSpXUcZWF9bEwF93uKpo5Rq2qdcmKUzDdFMtBuM9rC1TqqL24OavMep1+mXJiTSUluKLy
 s9aIPdKWrnZY9EEkCwsjW72/yU7p2NKmNzlVnqphWqwmQ2PACA1o5M+qwwJhp4p10w3Gc3Flhlb
 kTxu5PXJ04JU+PvUe4BDJfEJ2RfE+OSnRq1JXFP6dXhve7RN5U1d7+4GNhlXtDWpLbrOVeaOm6T
 X+I7q8afvxuFyUbl+LQqu1PkdLpfOXzUfQexeeXkXS/dpXnSkX62+hMgStAt5TMXN6h22Jv5Xc9
 F+ozkswO9+bt+8gAA8Sb0nJgR+Mi4mH5J6CkQQcd/670CMRcwSA8C6bLL6IxDvo4fQtHKerwf5F
 Tqpr7n6z9fOLSau+MUdgvEjhY1VlJMKjay+I1jemubOkp8QOiB3rz47ms9f5b3CzDLDHTEHlkZC
 iG+HcoA74BlW7TmC7dg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAzNiBTYWx0ZWRfX8Bi9chFSmpHw
 ZjsFKVZ7AJEYwjbGtoARUvO9BcQkLN+sRWXZUNAmKl0JMH3xDUXmrO4h0BJ+E+WSTCIB29Ke/VY
 ybcu6z+b/S9uWYaSY/GCM42aIX9Duak=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 phishscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612140036

On 12/14/26 9:51 AM, Krzysztof Kozlowski wrote:
> On 14/12/2026 00:20, Yong Zhang wrote:
>> This series makes the DISPCC byte and pixel RCGs reparent to the DSI PHY
>> PLLs at runtime instead of through assigned-clock-parents, which are
>> applied at probe time while the PLLs are not running.
>>
>> Patch 1 moves the reparenting into the DSI driver, after the PHY has been
>> enabled.  The link clocks are not enabled yet at that point, so the
>> driver prepares the PLLs around the mux update and the rate changes and
>> drops the reference afterwards; the link clock enable takes its own
>> reference.  Patch 2 drops assigned-clock-parents from the DTS and passes
>> the PLL and RCG clocks to the DSI hosts; a bonded slave takes the master
>> PHY PLL clocks.
>>
>> The clocks are fetched optionally, so platforms that still assign the
>> parents in DT are not affected.  The new DT requires a kernel with the
>> runtime reparenting; the DTB and the kernel are shipped together.
>>
>> The dsi-controller binding update that allows the additional clocks was
>> posted separately.
>>
>> Tested on the Xiaomi Pad 6S Pro (sm8550): the display and its clock tree
>> work, and no RCG update or PLL lock failure is logged.
>>
>> Yong Zhang (2):
>>   drm/msm/dsi: reparent the DISPCC link clocks at runtime
>>   arm64: dts: qcom: reparent the DSI link clocks at runtime
> 
> NAK to all patches from you till you slow down and read the docs or
> tutorials how to submit patches upstream.

Likewise Yong, I'm dropping all of your patches from my review
queue. Please have your LLM read the documentation thoroughly
and have it scan the last 10'000 messages on linux-arm-msm to
adjust its behavior accordingly

Konrad

