Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797112716;
	b=QO4B9Ya4PMCRS6aZDZgszjQC+poo/ZEiANc+vNCQu8aPfYFVSLG0nt4We2+95Z8Rjzc/
	 UTclysvacpwqaXsEUbRPw8qpEZKpw3w3jkHNCNK233Epuz/LizzxO7wK2X2HME3kkDeKc
	 ez+hC4PDe9z+7d7QpPhvrbbkPIeTNpC5pFlBdxL+ezKjw3meBnsMwnVBsRNoR5igRMuYJ
	 ZfzaMKRT8+pA1PbLWimVLo+W7t42uZ/W5jD/0Ndyn8zuxKsupwFL9J1sRl9xBFpHXtMeE
	 fNp+ebpXEF76zyy+M1IJVCyEc4natCX78B+i99V01209nWtWb2rgGI1hs4gxX3L1qXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797112716;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/vkqK/Tz6AcOXojfyXQKnKzLac14AX4obzRuqKdZf+Q=;
	b=GMMWZaBpyPlliG9WCl+Ko9TsDnQ5409/Fo41CxAydbOB7mI/1OXnCwKAvtxzxLuc6h2M
	 LrJJsnJt8/5riYMCIP+pGXRDsHSb2J0IXRv+iQLaG7sTmf/h7c4cmDVPGQYNzOoPd/0Vv
	 551wjv7PVpCOlp6euq9XEgAs3fovqv0Lpi9EpEzUBzUnLEVVC3tVq3QhXsZWRwgztSpmU
	 ZDUlqtR1dcfo5dn+Y7KN8Y1JpPgaC1x9NnURw0JFASFNdRpVqoCn08mMsRg7nURt+Glsk
	 vhnu61MJuYp12iz57+m1XpfRHg6T4PMvzTTQWhHuohusHKJ6zu8iDf24mCj7HLTe06g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LVYpS+jq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SJ21bH5j;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 120B5606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:58:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 120B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LVYpS+jq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SJ21bH5j
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIaUiP4138317
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:58:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/vkqK/Tz6AcOXojfyXQKnKzLac14AX4obzRuqKdZf+Q=; b=LVYpS+jqvttT+EZR
	VjqmvRCLIsX8dwSGVZkWrMJVW0idHuPZ5fhJ//om+0+8OYJizjlR0xSI2h5QCnGH
	yuYrB3l2febzD+iYBwhne9vLJAtvMdzJ37M18fZvxcdeLd87mWWWRhdpcyPl1bsN
	50zHp58origVQFnBV+JG4JhGpcTLr9uiLa90Dy120uYAqxN+fEcd8Iq3Btt/1ZoP
	0XDRmYU6cJU4Cq5g6X237SsywYAxY58H5r9FKHMaPaIwriLBVmvDzbY46CvfrTSB
	x2GuY4sALrqi0dJxYX8XIXBJiLaXwKXMOTg9U5Ftwu2CpnzMfkvZGM3orTgqjeFP
	ONI7zQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj31gsx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 21:58:35 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55f25154c37so233891cf.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 13:58:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797112714; x=1797717514; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=/vkqK/Tz6AcOXojfyXQKnKzLac14AX4obzRuqKdZf+Q=;
        b=SJ21bH5jpGDZn8kBkJcpdFPtLebgHSQM4DgLPTtKyBIBH/Up+s0id8QcJmNypT7Ec0
         JpdaWCmtwXv7QAfTnxbGfY5Sp6lbxHnbblC/cXL9svBbOHF4m9iDfBzGAioWpJE4IhIn
         T6idKICW2/w9tfR8NJm7kYhemncQjFvN2VaAuGRH1nm+K8vLq/+rSVVCopfaO4w9XQFB
         and5s/WU3ueuLnn/A2BlxhGIKX00H4CWlC+Z2AqXuyUaToy8JAwdYe3oDA1TiE9k8+Qs
         dzYGvhric+9HKehuEpRy8+LC/DieC21YIRuz/ahAdrkBsi3Qt2Gt95Grst1Lqnymcne6
         rBUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797112714; x=1797717514;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/vkqK/Tz6AcOXojfyXQKnKzLac14AX4obzRuqKdZf+Q=;
        b=BVzKf+oizn32bey1qoX9n3oXZD98vwHbs1J0az+va1JHix9cgN6GrzWXIGG3s9Im9A
         LQjzDogPWimskzpdG1c5OTCJ2Usnz4MyBYF2caxkcs8oTwCOTndPodvvAwxdYn8nIPmo
         GhrnL9RwYkhSpdr8L2GxGf6sIthy7tZARFRrYKCa3G94V76Y9f0CVT1vRUBsvsBw0vJG
         Fr0v0HQ9SNAdi9iuwzKueX3sQ0mM4PeJaYCpJs+ehdusrU0YIFntmPh4MRhe6a14JY4p
         VaQdr5xNwvdEuyfnGmGvU8CL97ymU7dH1s9mMHaSjq7OoL+9wxw3VG4owg9LPZ4xi8ot
         iVcQ==
X-Forwarded-Encrypted: i=1; AL+hErFevykj+mAL6850f+iR9KUf0DZjHFM2k1uU603EsPGB7qUcQ+Q1qV2KpsffMetTuWI1SR7oZ2LFZ+u4wSo=@vger.kernel.org
X-Gm-Message-State: APuU4Z97/c/ofR/RhmcFfShBo5+6wHrpG2QeSwE+eOPBmhkyw2rYf421
	0p8tRFwgueL3YQvVBk/GucZiwbzy3ouhEgyVAs9G6w5R/tqbheVUab3eU9860OLcjaGm95oLyQe
	GNUQXGiJIBqecPupbLVuEiOTp1yNGPY8cr13j8vCM4/6rH2j3ofCLm+u43RxnkKij6AY=
X-Gm-Gg: AZFdTZfnmYjuH65EyKlG4gRHB6Rqxb2NNn2ID0BdkLHDioV1D3P2+RyhRuUX6BwIjBZ
	DnkUJuSokSdYzHEoFs+/0TczjcFeVWSa0IG4ul4p0bILARS7dNc2++yXTOedcYa/2zkwTYJoXbD
	DzWICeZIlHOOaPCaOefegF+lhtaXFlpdVIj1ANGZY1PX7S/V8uqEOwHzfuUamkWcaPXnOkjgsAb
	6HX3P/ceCD3jIxRGxOHOQGdWguSKQVO5j+IlMayyE4QipHGd7t8Mj3Zcr8jGrT/ZgjVv0GlzVh9
	gj40r3KpfHUX0aXtPnrfdHOCtqrhVOfIzTx8J3tDTSBYkY8PEzmHOJAxVHM3ykWe8G6U00iDkog
	wkfRf6vln93lJJnFGZYTF5O8Ptu0Y23KsI4k8MbL+6IUIKUKvyQiGFRa0dQ2/exO/k23jTr3CF5
	3KnSvqxc/liTx3Why+4bhdtfpA9+/YkCT408J6ax5A0VEpjQX3IIk9fSK/BpxSGg==
X-Received: by 2002:ac8:5fc3:0:b0:536:8d0d:2d96 with SMTP id d75a77b69052e-55eab5822bemr36126941cf.13.1797112714134;
        Sat, 12 Dec 2026 13:58:34 -0800 (PST)
X-Received: by 2002:ac8:5fc3:0:b0:536:8d0d:2d96 with SMTP id d75a77b69052e-55eab5822bemr36126751cf.13.1797112713650;
        Sat, 12 Dec 2026 13:58:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51afaa8d3sm335757e87.40.2026.12.12.13.58.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:58:32 -0800 (PST)
Date: Sat, 12 Dec 2026 23:58:29 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: =?utf-8?B?UmFtw7NuIEplc8O6cw==?= Miranda <ramonjesusmiranda@gmail.com>
Cc: Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jens Glathe <jens.glathe@oldschoolsolutions.biz>,
        linux-usb@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] usb: typec: mux: ps883x: Clear the connection status
 after power-up
Message-ID: <apgwxjb3l3wx6uxuk5srr3bvhtw4or5x6jjdxqz4neelf5yv27@p2gpmlbvat3q>
References: <20261212091405.4182165-1-ramonjesusmiranda@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261212091405.4182165-1-ramonjesusmiranda@gmail.com>
X-Proofpoint-GUID: W1CeLqXNfTnGpeFQnb0FlcmpJAwYFMck
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4NyBTYWx0ZWRfXxiwa1FaruO8P
 FCQN0zAr5R7jKGM71dGzk9vpXnZzKa8fZpetke+VRujZlzEh1LVnTUM3S99HGE0oXL7MJhHtg0x
 mYAkI6GPwtVwj8Or7M52f+WB8UhoU+H9IfRfQc2VWICnpqnnFSVIxsOjErBiy8tzhLPWXYvxmKJ
 JpQH0KLdYnDZbn0+AG+GvTl8vW0M+qR1gqsS54ZJi7RABvvEnVsYEBTIJZUdQatsjERGdt5A5ma
 l3837fG3dVYZT4nhzFKSxjREfycRFfZvoO6ADhO1JCj538H581jmzwLgV7FQvX5KJnGHRNryvwF
 21V+5NmgyOv3rK3493zaMUy7P9Cc3jxhWD949hFEPVMeTAoJNebAeIeBBC4DifBRFFgcAbecSge
 BglWIWQ8U6W3ryjqiq6u8UkDcesYpJX38wCrkblbLzzbk3nTGMSvXf+mteySE2G0O0XOVPfDC8j
 tJNehAlYa8Ub19BtORQ==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1dc38b cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=NEAV23lmAAAA:8
 a=pGLkceISAAAA:8 a=DbrfgMBqibiiUJuDqIoA:9 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4NyBTYWx0ZWRfXxk9GlNzvrUP/
 D5NHqGfZD45h9Dj6V8V/9lKqGiwRX43buSPkarcoHlV8MI41FttqcbmLIk2x+liHKlYZXNpumIM
 N4m3DQ0Dt8a0Lx8oR1dF32noOY5oZmY=
X-Proofpoint-ORIG-GUID: W1CeLqXNfTnGpeFQnb0FlcmpJAwYFMck
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120087

On Sat, Dec 12, 2026 at 09:14:05AM +0000, Ramón Jesús Miranda wrote:
> From: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> 
> Since the retimer is powered off while nothing is connected, it gets its
> final configuration right after power-up. On a Surface Pro 11, a USB 3
> device plugged in with the reversed orientation is then not detected at
> all. The normal orientation works.
> 
> Write a disconnected state and wait 10 ms before the real configuration.

PLease check that it doesn't break possible cases when the USB
thumbdrive is plugged in (and used for booting) with the USB-C being
loaded as a module.

> 
> sweatshopking reported the problem on the same machine and proposed a
> similar fix.
> 
> Written with the help of an AI coding assistant (Claude).
> 
> Link: https://github.com/dwhinham/archiso-aarch64-sp11/issues/42
> Fixes: b38fa168a848 ("usb: typec: mux: ps883x: Power the retimer off when not in use")
> Signed-off-by: Ramon Jesus Miranda <ramonjesusmiranda@gmail.com>
> ---
> 

-- 
With best wishes
Dmitry
