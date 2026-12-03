Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796308203;
	b=kw17wdOMeV0iIITLj4kBzWdOXnHqRM9vr6SgEa10fdkT0jTcCLMSRuujzf40dJOeYtlZ
	 l+1MaZ9Duc0wmEWt4wcJZw6xOShi87hX+DJIXTsCuu7jcl1NZzNQ8aLQA0AutN5XG2v4Z
	 xOI62YrYQE8ZpHjfPFA14fiIQHhMyKo7Rpu75dylfdSry3evL1BwcE5Qv8zi2JCnZwYt+
	 zx1dnRGHE57p0yLiefHRGklGPHGWvQhZkyLz1yCOPxWnA4NPtBZpjmoiIX5Fpe6ItriAJ
	 yJp+vi4Ju8gcY3GJm7LeqTkveIPZDCsV3fbGcJLaja1QQ+dGBTwWDPNQ9hkf1zOUPxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796308203;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=yCDDaLNFY/to+Vs5cWZ35NhNxlw+XvcvdRIFr4JXzQI=;
	b=xzYCGmwh+fJ01m0q4TCPrvdVSr4a0TYcanWIGeXY7J3pnSiuPNpXgsurktIJLXWK75hk
	 BroeMA5g1yJnLw5yd5voWN4yHK2krZ9jeuLInTteo44/CKtDITpaX8TgWmntMZVUYvcVa
	 0ppdSzoBfUiFpsmuaariwY5jtwhLZEARkcBf0r5oXwGuBYdaGl7pq9QJanlI0XARCClO8
	 gSTjIQI4sHZeKc49SqoGn0popn1H3B/NEiiqKlY80cdBAQFTr53nqMcs/r3PwsD/Anoc3
	 HwmfNWD9iroTFutt6BAC+bQbAjGjemerB1nGYD2TOnVH5zmA63h+JgWoqNJR04MI+0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kSFVEYRM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kkwanugz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 136E0606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 14:30:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 136E0606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kSFVEYRM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kkwanugz
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3EAnl7309808
	for <linux-kernel@vger.kernel.org>; Thu, 3 Dec 2026 14:30:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	yCDDaLNFY/to+Vs5cWZ35NhNxlw+XvcvdRIFr4JXzQI=; b=kSFVEYRMsLRwrN1m
	HOYaTQb7PQureH/F2hMWg5vjZSM8Pd/QasCcDj0MJOm2DG9kjZF7UwB3nLwtgAyc
	iRHYn6I/HpkOaQ8cZIsvfMHp83PDjOH5+rltKGz0igjWgdulMHbNQO4D37/Zr5V3
	eQfiUQJTO99Gji3AWoDdoJwDa+DwAf4F/o3x4FfNLI5z3bYEzMOUiKtkdRqwDgxw
	AfKw0CC01keihoOxnLVIHWmfNO5ILUVTJ13IQaWfT+wEthn8igRYoR27RQTfxNrx
	XT8OLHd3ubC+gK5sSmu7GmfyKYf85S8xFvabp4LrkBupP049TRrTddPyY4iVPJjV
	yLEJXw==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb395hyg8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 14:30:02 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99e09f506e8so2459757241.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 06:30:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796308201; x=1796913001; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yCDDaLNFY/to+Vs5cWZ35NhNxlw+XvcvdRIFr4JXzQI=;
        b=kkwanugzlkPrrSHWxw3pCFcyfJ/UsRgIMxvwpFCgJnwZx+14GkoeIAiyNo7i+Bv2Qf
         RLC9CqdsE68nyOHdjbHTICvnDpuc94zeC2at1r+8wbMhtHKLQBPN82zsGr0lgeW9bJ2J
         /yUbEMd8KkdpYz3hErmE13rtOUzqNqayDWoTtm8ea5mMNbre9amgg3PUTdE8PR5BRfO2
         00Vyh3xPeGaCtGoev8LhjYGXRjXvOntLsNHj64GEoEzXAPl/XGTvbUeAL8eDi+eZXZzN
         3EsGCEU1WCdPmqp/tsfuFMgk4+WgmBhUYQjldI849NBUZNQMIPpbyqZKS4CYPo8OhZFg
         hW/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796308201; x=1796913001;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yCDDaLNFY/to+Vs5cWZ35NhNxlw+XvcvdRIFr4JXzQI=;
        b=sgyEqTkESmYM2zYHWHSfvuTKN94jY35ODY/eVD/SQ2jZkt3FunLfABchsn562iUxTK
         o6KEkhYpbcx7GLQYntnW3ETUhZP+AuWUwqh7UAbFI3USo1c+XPZL1fRVUMcwknjwXr4b
         nNC+kTTgxXakpxDIb6ftmgEdSvDDMUzFQtXFkON6tu4N55G+L4QmcI8rNww9NOR3vt/y
         EW3IPrAGoOUCrm6mivQx+nI28MyELRXElhc4JaFS2+7Blj1i6UOm8KBz4Mf19M7svNdY
         PBpqQUrYjmlfJrP7DramHn87r7d+Cx6imvD+oggeGvEifmkLbBtlvaiLYUxuoyg1fjT8
         IGHA==
X-Forwarded-Encrypted: i=1; AL+hErEJnlJg4AJRYFRVbd2/gHdfw+EZHL2zPdAlah9RqZU8H8Hqvgv8LYgC6Q84Tu9cvmc7BoHy1W6Fy7RUxEQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z81ZPT9oweS+LA/q/Fe3xjgah+Pqc2Fg/jqMPnyaWLQDWKEeKjP
	E3XKgvffC9ODV07RI+W4233/2oZwzM2G2zJByVmEcqa0KnTIIUg0Bonp39OHazIfouQDe2OlthN
	1me+lXo9U97UFJfxc7Fv9dRjwHKYJBzUhJEsZTgznyU4l5oIxr0igAEPWgjHDPIwuENrfyMXDwB
	h1zA==
X-Gm-Gg: AZFdTZdUY5RkwpWUFC5Sfy2GOcm6M59m1x8miba2W6n1pQOa54LZZt5utNCNdnPX0i/
	JH2OChnf2ULNYRNFbmih9p/++Ix4+qFFPM/0NC9Kr7N2xXSMGs88X0nmHodumPXbNoefA7gBCz6
	ewE0iGuEvrkBtBh08fJUarinvvSq2beTfq8S8+BLHdS9U0seBkJ7ZTskYqdt4esh+yWUgnJmCb3
	BlBF8FYg164vVWq5ORWLyvAgXibNpwrQ4M7FDhRJ1tmo1VU822g3hWyHyVpXJjQz2OIKSVFoc1b
	RgPcdpsnycJBuHS90rQ3uUgCcX8eo63dBPqvGoXF3HPOdxBsRS6JXWzZamMueeA+WrobAQVCs+h
	jm+MQzd7M2zylN5HVE0M6SQ1AdMjQmqHzHj26mrUcLyhcR2aefAg1LF9YPo8UVwo=
X-Received: by 2002:a05:6102:54a0:b0:7c8:1fd5:82b5 with SMTP id ada2fe7eead31-7d7394079c1mr23702946137.14.1796308200754;
        Thu, 03 Dec 2026 06:30:00 -0800 (PST)
X-Received: by 2002:a05:6102:54a0:b0:7c8:1fd5:82b5 with SMTP id ada2fe7eead31-7d7394079c1mr23702918137.14.1796308199978;
        Thu, 03 Dec 2026 06:29:59 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.170.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab658e2c8csm85651252f8f.2.2026.12.03.06.29.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 06:29:59 -0800 (PST)
Date: Thu, 3 Dec 2026 16:29:58 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-kernel@vger.kernel.org,
        Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
Subject: Re: [PATCH v2 2/3] spmi: Drop struct spmi_device_id
Message-ID: <liofhe3355fl6vupwwelveasjdjntzrgggrirus76c25mxelvu@jc7yvzaeb6kj>
References: <cover.1795703292.git.u.kleine-koenig@baylibre.com>
 <473f022082e95f68e4feeb49b98bce7544501d86.1795703292.git.u.kleine-koenig@baylibre.com>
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
In-Reply-To: <473f022082e95f68e4feeb49b98bce7544501d86.1795703292.git.u.kleine-koenig@baylibre.com>
X-Authority-Analysis: v=2.4 cv=DK8acCNb c=1 sm=1 tr=0 ts=6b117cea cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=bG8cwxxhOAmPmBb1SQcX1Q==:17
 a=8nJEP1OIZ-IA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=uMr1uQFKAAAA:8 a=IpJZQVW2AAAA:8 a=EUspDBNiAAAA:8 a=Jhcfc-bAY-jTHpbne80A:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10 a=TD8TdBvy0hsOASGTdmB-:22
 a=mA13xv-6rAYGTomVCS-P:22 a=IawgGOuG5U0WyFbmm1f5:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfXy22FYJLpt+C4
 Mx9TsuJfDasyK9URjR/xxzAvFkIy5zrr9Y+tN5OQLOWB0MhKPUZH56l9bP/R+JKSldKvfCJUqU3
 ARh8Bva2CnFlM55zUvQN1CN+QJSs17PUosOhc9bRpdSO8k+LbLacrqmFqtjNmW/kDakR0z/p/EY
 n3AFjkClVj0z4E+lWKBjBLt4Ft2OhaA20WjUo33UleNV/g2kqGWbKqLSfCPn0m+/GeggP+L7kvp
 R+dbbEeer43Q7CFsXlXM3JU5LLqxbEF/dicn1qcckyzo7zacGwVHAwmn6h0vWOvwQX9yjHi5pqO
 +NSzpYixgDzy4LPW9sMcD7OMXBlejAPa50hSt858nvr9N7yEqD9Gx0pdqQh7zVJUQK3+T63rpv7
 qhEyjX6lW0SJ6VAocJcVy/Ratwu+aClOJ83MAT9ErIASOX9NU6asA/QSTGNGlVOZN27OuaFT7tz
 k/GvLtvPwh2bOdREoFA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1NyBTYWx0ZWRfX94l+DdmHUF4I
 l/fzq1kAPLflh4oSMs0RlqMxweRdiJY0U4ZWfScNSxlOq4WpWvhZol68CarraUegDwFlnDUUwqz
 Eb2oc5+orrwH4TYNJjKuPlqNrQl+HR4=
X-Proofpoint-ORIG-GUID: zbCrkMFcekqwturhYGFhMTfL0OUUTJks
X-Proofpoint-GUID: zbCrkMFcekqwturhYGFhMTfL0OUUTJks
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 malwarescore=0 impostorscore=0
 suspectscore=0 adultscore=0 phishscore=0 clxscore=1015 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030057

On 26-11-26 15:48:12, Uwe Kleine-König wrote:
> This was introduced by commit 5a86bf343976 ("spmi: Linux driver
> framework for SPMI") in 2014 for Linux 3.15 and already then was unused
> and no user was added since then. The only exception was a usage of
> SPMI_NAME_SIZE that was dropped in the previous commit.
> 
> Reviewed-by: Pawel Zalewski <pzalewski@thegoodpenguin.co.uk>
> Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
