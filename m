Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797595443;
	b=cJbrzN/U2UHRBt5rsmCJ9ypipdCuiTnChlcANJFfFoFh8dzO8wTVKhfhTz2zyFPIA6g5
	 XB93y3CoAxecRzYk/Ve2IJtI8i5oQBNlid38/SQBvMghnFTAfuSKLnkqM7aL1EbCUZ2Cw
	 TRlbfOe4dpX5PXTIaraRvVaRTHEh3GkcXL8lhLzOeDJmbxNQsGGnGsefOCeIBWxbMJ0Fr
	 aRxtBFYTCrrbxIiVHMWYAsYbQ/xcPj8YYqOeFm038p8DzOQ9rNYSXg2HzL9yCVuWRbt8A
	 t6L/aa16lIsxBFcFq7APW0f/4YNcKf3Hop0Yj3NbSS0OtyHV8GNEUrbtmWb2PkD8SQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595443;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=JeU9p7esfB9u5yNJ4LQMFzBNVOvVLzwNtKoyBHzOj24=;
	b=J+J72y7lC6dswbnTHpjBg4IU/ijXn/hHizbZK8amoZLKsHN6Ap7mGA62xklJuA8o2Cx2
	 K+6QQNcwGsLalhbtPi6Oz6JXY98UrGKxPRdp1ewIibWRWRUB35rM/yhS1DEJRk38JoALb
	 qJsI6F+XiBrvE7NYn0jymZKc0sHdiMytz1+r+t4myrc5tv36kWZQQ4kiBxL4qWm5j6E4U
	 /n7MOD0rMWawdMrz0qZkxNyaGeSvNOH+hjYj72Pe9vW52pCtzbNHGQHVWEncn6PUd16NA
	 Yl7lqU5Fx3X9caF9hv3pA/zWmxDI9Xio65scXX9lzgoL6LW5UHJOzgbaY5jM4fKSyJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ngvznobm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnOo18Ab;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F10C5606A331
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:04:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F10C5606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ngvznobm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XnOo18Ab
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsuF1523760
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:04:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	JeU9p7esfB9u5yNJ4LQMFzBNVOvVLzwNtKoyBHzOj24=; b=ngvznobmQPMV7XNe
	0rouBtN3VyPVYGIgePZVS0ZGwwBJJ8yNoMTYZ8ltNbJupIQtydlSEzpJx8Ss5pkW
	UpPyK9O/WhcvYc7GCMUe81A5Op+6SdRQNE3Frx2JoqJMeR/3V2kwWCsEAI+oX3pB
	2s610+miGI33Sc+N5sz+itQ/8yGtenCSrwqhiHLow7Da/QvXytCUxPfIs61cefgr
	CfyJ70fSIIoiVD0K3GDAK0Umr6MYCQMvxPSKmqToiOTZKPkrPiTHYOzKvEyiKDll
	161CHINEuGHf0cHhZpE7sgHMqS9QbG9yrnhGqhUgXuhSKaMZs7K8ZzFGd9DdxvdX
	PI+0zQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5huhr4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:04:01 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1c686e60dso82306e0c.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:04:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797595440; x=1798200240; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JeU9p7esfB9u5yNJ4LQMFzBNVOvVLzwNtKoyBHzOj24=;
        b=XnOo18Aby+bOT2nDgqDV4Gi4j6kXiEQglFP492rBa5QkTRU02YglchiPkzIzt+swxG
         PeL97+wxwS9pDPO82f4ZlbI0MrQijJsKRM1ls51AYYmo6hRAb+GdK2gICS/aaG7zB93U
         xhit3wIwSuBP0Lpd+DwsZ3twI+dcnbMIm67uE4xqdBjhCT3+FzbaTFez+VpSRnQGMc+Y
         Gb3W+xA2Sr+rceVwjwk7faFvFhg6BbQ54eWJZIsa3uaUwMJ2W93I7OCypneIlrw2S7DR
         qw3zg0UajOYxEyX/75UBz1mE04eV7kTQyGFUpSd5MXgwr7uZArpIhcHD5939QktGNuIP
         6aKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595440; x=1798200240;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JeU9p7esfB9u5yNJ4LQMFzBNVOvVLzwNtKoyBHzOj24=;
        b=K4ZwRlWncnGdI3vx1zSUVzvC8civMzp3ooVaYYWVwO/7gFLp2Wk/89S3BEQwH6H2xK
         Ua4GWa9U5fi5Ka+OC8gaek9iX+X9DaslwPdLHSxpEJIa4wiWbh26zPTIAhY635ONHoK3
         ByDozrbqM5d3bPgCPRIpiY5nrV6lL0vajopVvJzUSJbnGNFQsVw5XT/aBt9C+T66c0qy
         Y6PwNa7Ng2O//7TlXVDiJdIBeCXX7+uFR1990sgqk246+e3aqlkfIoh/4ksjs0EcMTNl
         XIm3uhdD5WhHOTQhP6EIaogE+fLPhRTECc0E8KNPD7qHf+vJae5QjM7pVSyZgY48H0MD
         +gmg==
X-Forwarded-Encrypted: i=1; AL+hErGLPljMjKOt+RE9h2BOaYkzA+PE3pMe03GlCHdil+Jl6bM3o6tLLw6tJXLMKgK9jPaMXcxdJNq+nBUR7dg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzaHyP1XTI5IxJIE8Q1jX6/anDCs/8VVwCeomqtPEedPZAaRAJ
	T9I/TkxeaCHhowSO+yGbf89qDjXNOVb7lhfDnJ8F8VlOAqn74YRX3QFWEmkY9BoERI0uSmfmY6L
	APvHfUu8QR7TpqnczyLUO8pXpDgjpbu9JppJij+DMeMgq4jLJUJsGjJfeQaj4CPw+bns=
X-Gm-Gg: AZFdTZeDnmuRJTxE0KcLUD7uR7JQ32E4Yf/KH7ck6iQ8DNQoeyiZenKVfl3+OMn/5hm
	7ktxGWcpvC9bvvUyrnJF8za3o5kCWrW+QeVBl9Xm4u0yJosKPSBFDn6kps1qFiVF/Ek70HTITau
	+UZQZedpX4ww77PSLcDYS1R9Lmqk9DbldesKKvApGTjlPv1+9sT96BhC0rl3ErfB+g19s0az6Ly
	/GFeMD1eHA6nJHh/xnS03DuRI3GSOlPG52IcBBxWW0XcouRly0e8ye/HvuFV6Gj5uOuPMIIxtZF
	tqY2T9TFAbfJ9IxHTrMlMqgncsDHoeGGft53gvJGvNdwGlPadTRf8IqyAEFKdOAP2sIxZejGWur
	y97Kym30dkA6UspkAvA6/YMpMsFGHrff8opm6qChyO7GTz6W0VMsjj5RXocCRjKNqDlYL9WmM7o
	hYbn0RDw==
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr2803599e0c.0.1797595440084;
        Fri, 18 Dec 2026 04:04:00 -0800 (PST)
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr2803560e0c.0.1797595439613;
        Fri, 18 Dec 2026 04:03:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ed0da1sm259688566b.61.2026.12.18.04.03.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 04:03:58 -0800 (PST)
Message-ID: <ebb2d90e-b6c8-4641-95d7-d0a141500861@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 13:03:57 +0100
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
Subject: Re: [PATCH] pinctrl: qcom-spmi-gpio: bound the bias lookup of the
 debug output
To: Guo Zihao <guozh23@xiaopeng.com>, Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261218022408.137034-1-guozh23@xiaopeng.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218022408.137034-1-guozh23@xiaopeng.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b252131 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EgahoUkMAAAA:8 a=EUspDBNiAAAA:8 a=vyYoapnDgiOq7PsAugEA:9
 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22 a=D2SkTF70-_n5gOfERQdM:22
X-Proofpoint-ORIG-GUID: LoHjJ7ZISem1ucugYVfsYoGVCaaaweg7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX+Xhh03p7RrdO
 1yN/vEQctK17ATCYAt0O1omgfye5HUDQtG6le2kyOX9ZilFjad3WZdOBpDnLPN3kM+xMw4+AH9/
 h+6a/tkvWur54Eim8oe6p6y1/qnhP4GJI07MdHClTGAVF/gRM+vMCGHrY1WVQAe89S2WqNw5JQo
 6OWtbbbi6OIBcTMKsvMBj+tcLaMvh/ZSI295LRw3Q/I76G7npX5J+HDIJT0c26na/LhjXJYhX9w
 pxOsxMgE3D9fnhzs7RujIbR102W/fae+cqYxbNGtn6QBianJrEeKPfTuHS1C5Gwf0lvhNVLkReI
 4cmVQtMgrWQ/aXznROUIVTnlCQ8I9PuwyXAQHkIxuwT+NC0DHZPqMbxT8coDUGIjExalE90H1a5
 2b9nHngglGBUV4uS6W+VUe+htl2SCKzAqV4PZF3Zy51+fC5zHtk/NBkYR8D0bdIWnGf/xWUmrGi
 rgDBC2CseHFxtuXJ++A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0NyBTYWx0ZWRfX7VebAN4E8DCv
 7Xmvrzq3VQnNlyjoHH2fRIERcSfs4Tz592zcWfREPFOsRNlQT6wzYVlUH6HxlfdLX7Rf8yV69l7
 i715SekpR8INxDAhG5Nb2z8fo5a7syU=
X-Proofpoint-GUID: LoHjJ7ZISem1ucugYVfsYoGVCaaaweg7
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180047

On 12/18/26 3:24 AM, Guo Zihao wrote:
> pmic_gpio_config_dbg_show() prints the bias of a pad from a table:
> 
>     pad->pullup = val >> PMIC_GPIO_REG_PULL_SHIFT;
>     ...
>     seq_printf(s, " %-27s", biases[pad->pullup]);
> 
> The pull field of the register is three bits wide, so the value read back
> from the PMIC can describe a bias the driver does not program, while the
> table only covers the values it can program. The value is used as an index
> without a check.
> 
> Print a placeholder for a value that has no name.
> 
> A userspace copy of the debug output with a pullup value of 7, the largest
> the three bit field can hold, indexes past the six entry table and is
> reported by UBSan:
> 
>   runtime error: index 7 out of bounds for type 'char *[6]'
> 
> Fixes: eadff3024472 ("pinctrl: Qualcomm SPMI PMIC GPIO pin controller driver")
> Cc: stable@vger.kernel.org
> Reviewed-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guo Zihao <guozh23@xiaopeng.com>
> ---

values of 6 and 7 are reserved indeed

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
