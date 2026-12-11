Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797004363;
	b=CdeGGobbShS/I7F7va1JdnRSvYYW7kevjxJc74yiD+0sz5AM65D14NmjCzuse2FFnP+I
	 0DchQxXAbwXQv4EO+941UXCnMIGls8J8PT2Hv3tJquG8sOgpPfI5mh8dRJaDsrNIHvyeK
	 jIREVwUfe+4s1KF0VTzKKzdLWi7Whzy6xjqIJcpNLRh7r/W+UrPRY57fhfoLPS4RYsJ6f
	 a6CFT0+a0f7uNWb0pc54+N5EfRZV38a/HYJnLdX/2t/5FVFnenBk8DHmH+aDz1qaImWAP
	 gU4C+6WasKgIjjCz4JhPbYa0Q1DZ/PFLwAUu16+lUpRK94qzFR79aGtQHFOcKzruXNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797004363;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pg7nzZThboMVaCCFqpoqdLvVn9xVPLuskB8SGRA/dN0=;
	b=JY0xValjkRq9B3by4MJaXiiFaMc+tVkWDHCxZwMR91uPCype74KT4bGjTbVbW0M+ylhb
	 ZoTsqJfovw/oLpGM7OTiBeOiLiLUma3eU9Dw+VopAzE/kPgobmgFoAuC6NRZANOQnexIY
	 aEKkt9o7Lt9a6ciVzAvD68jc+VAuDegUQ03udJ11BGVzYik3FBxayE8xW3G519DvqSa3J
	 GTZ8tJP6Dx/VQDTRidQB2QMswwqO4VsnANQUZ2ks/p6Au2ZmOumQSEe0a06VZ94KI/2lC
	 07yWThKsZNw4mGxbXJGgh0YzGv8Hovk1hmSjMiFGLu0jijb+7nb6OIuC+i95y3oCn+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+4kLwGQ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVtbsNZP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D1A0606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:52:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D1A0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=V+4kLwGQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AVtbsNZP
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBEvS89946584
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:52:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pg7nzZThboMVaCCFqpoqdLvVn9xVPLuskB8SGRA/dN0=; b=V+4kLwGQ1IAYzG6b
	rO3VRkKJShgx7yzjEjjU0iPprZtrePV0MEslZ3PgNzuvH1yWbf0VMUjPreFjMPQB
	FvERnpW5+D3Bc7Gi94Qi2sLqLVM4MzyBE1Rwb5PJo0/2Ftd0talBQWwqLpzBISGC
	d2lhBfQj/uW42MxrhWaL1YR1mweT5I2G/CEaN2TOsj2kdzAeP7AjfxTdTQKV3pfb
	s477a7rwLBHJqHHRkDe5yyseGhhFsoYBCOvAXeg2rd8+jHcC4WSmusF0+OZ0JOrz
	PRx5AJhYtsGKk9hBZ3l9HCRvBBnFU9ThJugW6G5LBgIcuGSbMb1s0LdU5aovVHLD
	uzJgsA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8j3ad-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 15:52:42 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so65040e0c.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:52:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797004362; x=1797609162; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pg7nzZThboMVaCCFqpoqdLvVn9xVPLuskB8SGRA/dN0=;
        b=AVtbsNZPhV/x3p5VHHSx5iwtrQLEb7ncvyW0zCOuoJpW95iQ93lXlkff6hg+VahMsP
         wbMLA/r2fFdnIGYCR7QiS3uEdhX0q11OyTUk3e8hPzV6jjNAV45XdXawzrn39mmHRlon
         iMio/7xTqIV9CivH8jUXPd/1CJ9ALaMHEwYdGJ0L9i48YmO4nG2SX/6r5oih1AWDsuj1
         G/I3kk0svkR4FwJbEcWZsyGRiYdRFxZmCawnbQASsTddCo70+/vZFHI74HwosCZgqixx
         0Nr6TVb7FuT4cjH5+Gk+AeOu6lZv+YktSAvKXYgztR8vCsZKzREqmacau5agmyhhTZQk
         pU8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797004362; x=1797609162;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pg7nzZThboMVaCCFqpoqdLvVn9xVPLuskB8SGRA/dN0=;
        b=hJNyX+CIKEWXARsV4XtYl7KxbWO3ASzshFeYIRUfjGrbi3gmt2uhkyUJkRbR7Ru49S
         ij1ofLALhGNUztmvnVURfJjwtS2AXJFZgNvXxvPHe0anpZel8c+DP9DgWtF429ruTlbT
         1FHkp+vpqzackqViDJdIZ9+ty/PhLNP66dnkn8s3n4i7z9JOdR//qvj0UDoHAXz6rMIC
         flKGW3vNEu0SvYT+3NZuFYbMut3AAczh7CECcBQX457pfBiKgSNFthOPuaNHNhB78mNU
         ZKVBRMmBGLro2aIOaDthmDxDaQo5CDPQiu/OF+v4vkWdIwoYv5acjmtEupYl2bIdCi1m
         xZHg==
X-Forwarded-Encrypted: i=1; AL+hErECJB88WZckueNZZkyPxxO0eJA2nf63JNDPNx5joF0zJHgymQirQSb+6sLncJh6QfNEiGolLiTgn7zYoEQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFhAwHyj6uxS9j5PiFl5xVA4Nsx+cEQz7MZQOaZGCMIh8n74Scy
	mX84cbjmz1jw5dDxdxqZbik5FqX74jbI9LotACUibELhv4OBgm1s5aGNkZIEvQCvTqbe22WGz+v
	sGRbA8ivi36Zs/M9fOKK7KT/spUpifS2dBbA5Q2cujuZsdeMQBwv6sOgtWFTrxjYMc7c=
X-Gm-Gg: AZFdTZdRUt7V46v+guMvMHgKQ0gYGUq/Ug4Vdt9Xmd3wBQ7DO+MSkTMJm9FqJEcIFNg
	4Wpypl8gdFT84KdOnFV8eQj/LoJC47NcA+w5HI2ny1vuqwYwo/9+zVODLmDH/IIQlaBZKEhp+7N
	zYjLyXt8UN1rBRWpimJEnS7sZS9C8M7tfMtE8uWbEl32w+VPPcJLA7yuR8U+l7WnuQ7OEwV2Jrt
	vheyQrMj30DlnrEMTduYrLltwP7S6ul94NT8yDyTslj3ugjMRiuasuVvvagLn75LoN33+jMkRGc
	5kEzT5yh5nMjkscd7twVFSM2uHMMxZspiMSXkjVbwlqKSPu1RZrKdfLJ7kFXCUXlQa2l8mwk7Ip
	6xGsgZMzOkgefVQU7iJgk1K/duhJ5lx9EX5jc6MHr0O5DSS1+m/Hkn6kAfDf00EwcH2iPMoY=
X-Received: by 2002:a05:6122:6844:20b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f06c0b0380mr1080685e0c.4.1797004361459;
        Fri, 11 Dec 2026 07:52:41 -0800 (PST)
X-Received: by 2002:a05:6122:6844:20b0:5f0:6027:a2a4 with SMTP id 71dfb90a1353d-5f06c0b0380mr1080670e0c.4.1797004360965;
        Fri, 11 Dec 2026 07:52:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0aa9a06sm94267266b.50.2026.12.11.07.52.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 07:52:40 -0800 (PST)
Message-ID: <cb307493-e82c-49b2-b351-31cb4fa23734@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:52:36 +0100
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
Subject: Re: [PATCH v2 1/5] usb: typec: ucsi: glink: Handle a restart of the
 remote before the work runs
To: Vladyslav Tymoshchuk <tvlad744@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Sebastian Reichel <sre@kernel.org>,
        Heikki Krogerus <heikki.krogerus@linux.intel.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Joonhoe Kim <26rote@gmail.com>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261129134442.579-1-tvlad744@gmail.com>
 <20261129134442.579-2-tvlad744@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261129134442.579-2-tvlad744@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX0dS987nnCcaB
 77zGW1E3QSEDSwrczdQGJdIeGSFPJGB2tR5QIf9A9uKixcgVCsk/y1dYzdylkUCfuQw0zZNVLar
 lFxxJ8fcWqdfwjlGKeWxVRKP5RcouM9dTxw01nbJ64tv57tnk2LYz7efGKmr5EfcusaI4YdB9zB
 vBDu2cZL+vTLZz89SK/mXNC7YvDIpwbdEIMllIn8IcvWUvqtpVIbvycqabCvTBaoCF04nR0JjC8
 u1Gav7IfALLzk63jLL7+dDj6AI7Fu5nX+m26Qw+zB2S2T0A8q5WpWraBSzFYpPr3Kt3fIVIbyU8
 wUCJGX73D1mX+AnKWdviR/KFT6Bicduts1oIVnzvvHKv2qfRbKB/f28/kop+3P/PEh71bPw70Ux
 UKPYcV98HgnqkdaKOuSwWokoJMZA5guyLtKcLezjqWUV2A4DuxPEzy4njVXQh4fN4aKgfyC7yTg
 mem0Egbkcaxf6JvRltg==
X-Proofpoint-ORIG-GUID: XrYSGS1haKSaQRXEktIpyVOHDPEu1hqB
X-Proofpoint-GUID: XrYSGS1haKSaQRXEktIpyVOHDPEu1hqB
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c1c4a cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=8g8cvIIJr64e1QiM:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=PPf8kqn2ulLSSKh5dDIA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2MyBTYWx0ZWRfX/PQEkqqNRb3F
 rIgW75esRYlTQSCg2nRTxttX40jbHLgZ0T2xMiEuGluEYSuUSyk8ToHf863oGnMNRYgtxNO6Bu5
 B8tkJMEUG3PAH/sW7SJv9dIzJGY85W0=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110063

On 11/29/26 2:44 PM, Vladyslav Tymoshchuk wrote:
> When the remote service goes down and comes back up before the register
> work runs, the work finds the service running and UCSI registered, and
> does nothing. The restarted firmware is then never initialized, and no
> longer reports connector changes.
> 
> Remember that the service went down, and register UCSI anew.
> 
> Fixes: 62b5412b1f4a ("usb: typec: ucsi: add PMIC Glink UCSI driver")
> Signed-off-by: Vladyslav Tymoshchuk <tvlad744@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
