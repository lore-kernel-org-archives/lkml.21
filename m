Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796813414;
	b=vIZZwDtFqW74kYHA2i4xwh2eJm3lnPPJK/+eipcIAJlae9FVYjvBC0Fw33BJ5hC/gM1U
	 FUJTPniiL1ZGJzE9sdkrabwoV+svpx+aqFzek7WICPAVnBBPBJoA+MQBYMerdh/2mHnb9
	 lsv7odQhq3Apqp6NqNhnIDjjJtGMmUDwunThpC8LoeihT1r1KSJEEE5rTKMsO18HNaJB6
	 Go6vkboQ9VfQavbGeb3VnaRSC5bWxhM81wBeshjsL6j6QeO8PFRwt+6og6K9t+QEBoffR
	 4zP64hUm77NJrO+lGIB+Q+d+aW56bYfV01AbP5eNB6xLgIoXcLEoxtBHczRRUoIIsJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796813414;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5Z4VJo8kDsTGuBQmq0f+djmihARtXNgOY08AJQRGrt4=;
	b=ZiGOgVEiJtEW8Yp4YIII26iQcwK+wQYiPNTNNCuPxz8ko4JDJWqcpPZVKHOkRewohhPp
	 wX458idsUMJoggbw62n1dIQbzynacgwBuW8n29PFDiImk6dFTLp7lAJlNORmTlbzsGOAr
	 Xri2SeAkzFT1khN177YePPB1wgNYM5i6Q9RSnxIV6SAQrRAUCqW+IusXfbT4yxxaUt4hf
	 DmlYJ0nzOsjA2y8nDWxB59C3LTMMyOl3fJzL9vBJp35Dch8urjnLx/TOG+NNOO+G4v3ht
	 4ncQpVDZsm9TVZvsatN3D3Z8T+474W+pfTTCj9WFIDvD0u5JUMt8KI6oCUIeF2XOXeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a6M3EWM9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YX5XKEEM;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0908606A338
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 10:50:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0908606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a6M3EWM9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YX5XKEEM
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASemR1407407
	for <linux-kernel@vger.kernel.org>; Wed, 9 Dec 2026 10:50:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5Z4VJo8kDsTGuBQmq0f+djmihARtXNgOY08AJQRGrt4=; b=a6M3EWM9yDtJcVHb
	9RHPAA25wuwTY8qxOnLKsr2JOY//81IAXlO1yenOe1j81pQTP3Frwl0CLXTwdhAk
	aC9bUIr9JLyvAm747fOVELU9FXUN33kJlapTfZYIh/vTD7KLnuF9/9myFlE2gctW
	O5Rt+hvFbz2G+doEbd8bXcB12KpOJMhkbIMMU+koJ7uhPfR+8vjS2+4lqj9cbOA1
	nV4Xf3JgQz9GYaCPqVqgU26JZfmxv3Cqmvgd4hp2xMvxIx8MdKJ92GRl9JjUyQYP
	njX8vK5kghXTY+a0EdngAu06Zx6NmChJhHMxhTzQetBzsvFq0FYDWkeUFatF66oK
	gwbBIg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jeresb1dq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 10:50:13 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55dc6fc65ebso1528731cf.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 02:50:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796813412; x=1797418212; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5Z4VJo8kDsTGuBQmq0f+djmihARtXNgOY08AJQRGrt4=;
        b=YX5XKEEMSiv+dRvg74g1uV/1pPcezIP8tVXUwzhafF15rZEVO/FwGuSaYX5KoIZI5y
         gt9QrtNW+faAYVXDuby1/v5Fp1+o9cf+uoLzR7PBesvpOgGZ9sig+7zzNUdTCb8nZVi+
         DmZ72LgLsfZ2G80Sex0rqU4JLtTv0lk4kEVfKqa8f1InUp71bufMkCd5MPT8MkOX1MX1
         BClrgVc+bd2iHKHQQw0xapjeJybDAUDVeomxap90OmxGjaPmg/3do++2U2Y6cBfCEMI3
         X0u4tXWTb41FU4VIoDipLVfMziVW5geLJrBppgsbkAkEa9bOfyPHxTWxd4r5fujJ6M2D
         hFJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796813412; x=1797418212;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5Z4VJo8kDsTGuBQmq0f+djmihARtXNgOY08AJQRGrt4=;
        b=XDAJl7GTc357HvlY/sD8MS+Xmz1Vfh8D7IgRF94eZoQqkAoMkFQOt3Go0YEtumLI9t
         roPp0C6m4db+BeMuzXgdW2gIr+IJfE/iobvdsq7PkxULzMOSxkjPGPMqzNIoh+CGqlzs
         6HoozBlm2wRj+93poFa8o2IJyxvOjnnc0O1aYr5PzYHum9VzIzdNNqwjuENP7FmSk7Zg
         /HmmUVwDZirIDGEaqoxRdoZm9cdYwe1h8T+fhXCFzxTXYflScuVWHz0khgz6mvOYdvwh
         4TSIXJcbpR3m6wtUohzYmv14Oze2VsuzPMUmvqO0PXfHWqKZ8k/E7Pc7t0ec1FEHS3e+
         DsKg==
X-Forwarded-Encrypted: i=1; AL+hErG8dF6hBjLoHIM8WcIP21KXHQBnZSJ0BHMqQWCtqbnbpyX6vsfAvnPsfnpS7qf5EUfs9bLgPCvENpIzFNk=@vger.kernel.org
X-Gm-Message-State: APuU4Z87Nbn0xf1k+3tu53nIQfADZQAHQXcbQcRadI7UGn0cPFaemHn2
	n50X9yVgWV3xLuTwCWSFrZc4qefP6ppYxmOqE30OrFTDDWB3h8nqDsJZKLHkCCnbCfNj7g84JJi
	PPV7QoIqDYX7tY1Kb9QEzy4C0UiNYnz/8fCvz0rvh+WyddgkczLRbIhARe9FK5+XQ7Tk=
X-Gm-Gg: AZFdTZdb5Z0ig0PIpNkzqY3e66FFAfYbKIYm9GdBNeTITA0JUPljCUyuL6CL24yMFl7
	bar1xwXV+SXxhI32ZlVakwUvqpKA4EASTbqMxzlGUzb6vUX3yFEbR6whuXgIZFhKB4bVtQmoehV
	eO9aKH7722sNsQ7RA2SWS/6xmpGNAH7MIBMYdaP0ZQplsbaVYS9g2SOMtZx2zCNni7OKtOI1p7g
	aNjRzmkrGFn9aaxrA0BHXPeIIThOS/6ebl9DTHcaeHgy0Uhal2H5323e0prBZ5meO9uJiKW/vj0
	tw/GfXEbcx9upM0QQubuHHsDA7Bgn7gS95EvPLyHXpWR7vWCAgN/AzGjCkgmuyaxVkyH7FDYvtD
	HiUGOcCyQo4BfhC+9NioJXd8IBvbbuSkGZo8COyBA07alDNlOiRKSVxmLMP/FgKzksB/1Mg==
X-Received: by 2002:a05:622a:6841:10b0:55d:36b1:9291 with SMTP id d75a77b69052e-55e84ea277bmr10078321cf.0.1796813411873;
        Wed, 09 Dec 2026 02:50:11 -0800 (PST)
X-Received: by 2002:a05:622a:6841:10b0:55d:36b1:9291 with SMTP id d75a77b69052e-55e84ea277bmr10077661cf.0.1796813411019;
        Wed, 09 Dec 2026 02:50:11 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc70e0sm67014466b.22.2026.12.09.02.50.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 02:50:10 -0800 (PST)
Message-ID: <508c4ad6-5582-43a3-8d44-ed514d4bbc08@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 11:50:08 +0100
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
Subject: Re: [PATCH 1/1] arm64: dts: qcom: sm8750-lenovo-elden: describe
 camera PMIC inputs
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: andersson@kernel.org, konradybcio@kernel.org, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        abelvesa@kernel.org
References: <20261206140441.3420706-1-xiaqinghuan@mail.ustc.edu.cn>
 <20261206140441.3420706-2-xiaqinghuan@mail.ustc.edu.cn>
 <6da2fa7e-0952-4908-8445-33e0b6720417@oss.qualcomm.com>
 <179679625835.4019180.14963105166187788552@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <179679625835.4019180.14963105166187788552@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfX/qXZ4/8evbJD
 kgDwGlOO368E10owCJaYlDptb2NzhPAVRXMQxdPpWgY/zcOKAhET/JdiderlKpY7as3UArtSWyP
 rp1pc3+N8Ysq1LzbEAq8S13s59H8g5A=
X-Proofpoint-ORIG-GUID: 4kYoAXHOTqoU7y3LUG4vns_33-qQck0P
X-Authority-Analysis: v=2.4 cv=brvZl0ai c=1 sm=1 tr=0 ts=6b193265 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=u9x6-gheYYajJZiUJiMA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzOSBTYWx0ZWRfXz5wWciEhzGzN
 liwe1AHE0F48/38DgYSwzXveRODqqvkSkf7yMtyNt/33x7QayjNfaqtrA+Z+AGct4iYvesmPaKX
 d2ZW0kyqAwH75RGVGDjpIxDgIVUWQUja5GCBFQuKybT7Y2ozEtklsLrh44BR1n46ZP/8uh+NEzj
 fhxCmVW0d1/Mjxi278Cl4FDZMTR8YYknnaeILEtArnaRSldL7+AscT1Uo3CwdI3pOkKxq8wo3MZ
 1wa9B3KSAidk3o2gF5H7e435xUC9srNiyWg8TcLzJIZbmlgh/Jby3uDr+wpzo12PpJQCh08K6Kp
 9SzenLepyd+EWe2U0yvBOUGacURzbJWYr6/0vnFYnc0eqKFOXhXE5brGtumFBnMhdsIiackMDIP
 1UvvzQnyuCZBFQbp+3Idli73BTLmJB7Yb8QN747crSUsAbZs1IfkSfvGS+DjIR3LpKpz7EwV3m+
 M+7l8Xqv/E9vCfc59fw==
X-Proofpoint-GUID: 4kYoAXHOTqoU7y3LUG4vns_33-qQck0P
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 phishscore=0 priorityscore=1501
 lowpriorityscore=0 bulkscore=0 impostorscore=0 adultscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090039

On 12/9/26 7:04 AM, Qianhui Xu wrote:
> Fair point. I tuned it on data: 10,000 recent LKML messages, 2026-12-04 04:55 to 2026-12-08 03:33 UTC
> (cut from 21,208 pulled off lore), split into human / bot / ours.
> Where we were off: cover letters sit at the 86th length percentile of human patches, replies at the 71st
> (median human reply is 7 own lines / 277 characters), comment blocks run 3-6 lines where the median is 1.
> Hard lines now: reply <= 12 own lines, no greeting opener, no "hope this helps" filler;
> comment block <= 2 lines unless it carries register values; cover letter near the median.
> Each rule cites its percentile and msg-style-check.py --reply enforces the mechanical ones (skill upstream-kernel-style, section 7).
> Written by me, reviewed by my coding agent (pi).

Good, thank you. Your contributions are very welcome, but
the untuned model was difficult to work with.

Konrad
