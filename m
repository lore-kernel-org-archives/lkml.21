Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851802;
	b=r1XqC33hCcaCh18mew9zBKLnRnC0JiwQ1FLuNwet+NHWkrEX7duNZ1U3DZHBqgqiQRsb
	 Tk/nY+Fzy9rhVZWMe2PnMR6m9jfCIIYLghfpIrgqt3WmjV0MUF+Sz2LuLbHorPAEmywJZ
	 IBuvb4q3ix11oDQhK1Vhj9RuNBbqHwhepTyLlmXiWPqJnNyECK5Zv4vyi5CT7W6XBvKfe
	 sc2Tr9ZSNkx7Re/+YCeMj1FTqX4caTrYJ9AIoZX0sFloK8ZrzuDl6NxBOmytlCj5BOHn8
	 11hwM8AL8fVspbaKsuaSW0dHFPYnnLS1tDWisIrU7jwvMQrIUwf/htRSvbmVXkXy6CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851802;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cLP4ORCw7CAm7jvIDlNko2/Y8tF/K37I0t2IZLE7TTQ=;
	b=LdkxUMWIoWaHFNYgr5DU9FbQLvwkWXRYipD9pFgFLfdvoAGFKoSYlLQvaZdm6wW78xMA
	 lGbDnoAtcHKI5Ii8CcNIdSaUnr0GBtuWHrYKFuMJkXbkdQK1QjCwcRMjJ+qALm1ShkdRC
	 qF7Ws1uN47NqljML6LUPSS3oqMFFQbBOr2LPslka6nBxxzltp5wuQgzN6djN+gLYc+U89
	 5xb+tWRmVquX2Q3jJCaoBaxekpBaPcHHP8WtsogYmic9yX1ZtViizBHHFHHPZ7mJshpOo
	 EVlGBAfqc6M1xnD5C18rWyXW77PyRCGWL69PzJewL8aordCEyAkMeMZBZfbKzA0vazA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LlyrAkjP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TrJ99YTI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EC2A606A334
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EC2A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LlyrAkjP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TrJ99YTI
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL9ndBD2119849
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:16:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cLP4ORCw7CAm7jvIDlNko2/Y8tF/K37I0t2IZLE7TTQ=; b=LlyrAkjP7Rk/SFkH
	5l6OnJ8fbv7Zv2I7VEqADFWXpnAlhfXa0iVPvEMBmShIzQV2dPYiuFyBNSsdUPje
	ZO0UII82Vku7NVrhbsSrPxo74C0RD6PDAlQbMb65a2+MLkbKFYzTeONpZeLrL1Cw
	+fFHcHDA0igwTcSAXlFh3YlT77IWnR/U0g6jfvAvmP7qoZQXxegIm8aPOGwt2t9K
	G2L6lG80tObFU4ytbAnSunmK8lTI8sUJA7eIvAx+MPj81ZISyE1D0KUx/5/Q/gkV
	4wLVow/NQPpWuUCCvP4L++2yroQJi74Kge9NLbRibI6AVQaW/yM7igOQxdf0Wr2k
	JXRHLQ==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j8y0p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:16:41 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9248488b4ccso1004006d6.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:16:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797851800; x=1798456600; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cLP4ORCw7CAm7jvIDlNko2/Y8tF/K37I0t2IZLE7TTQ=;
        b=TrJ99YTIq4qQmN3vY7xrxLZ8Ytn1yfnTdyz5AEMxHqsCNy3z4ZCyTCrx5RVjrW7J3g
         YVgRWw9k9hiVT71RXinwy+sLPPWMz1iPoO00DDIfuXRu7Ud+KDa6F8gop2luyHUfRp+A
         4MiDVAZHuYlbiVn77xe8+5HJv4t2yGoo8Zm9sMH4cD3euDF664nl+kCnu36UO5mwLGlW
         +SVkoWM2bxBpncbX5WsZ9c/Ten9fega5KJsdLcBd7Hd2AwjAuvbc1x+fx4iF/SZJuTMV
         LsuMIcPW9uB18FzGS1Pbtw4vgE1RKSHdewlIvoXbFHqRtcNo/F9mRkysXfI12yj1DoAy
         ez1A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797851800; x=1798456600;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cLP4ORCw7CAm7jvIDlNko2/Y8tF/K37I0t2IZLE7TTQ=;
        b=1v6+zSfI/ECFJvKB9I5s649fgRAWO3IrkT1veBiTCzo58XRphtmIIFq/Fi+p7+36qF
         w0V7r+/CoN1HIZ4+u+Erd0EFaMh+xFVOBrwXRnOglWAJ1cHGKs95wivSargFowriC7a6
         d+9fEACltBa23tE7AP1BwLYfkpQG7vF0bb0ZNBiDxn/g/oHiDsy+Vb6QWdJqoCC10K7V
         JmWEggHBYtNzqlpw5ldat+HEOctmpw/f23g9KmncK8migqBuoL0C6Z0DFsCeztoibgvM
         0QHwjJLjQkeTp4KDSKYTtvUlVwA10H+MG9FaCaJlJV4G4hF6zaRW/3ir1y5cRMyK1jyb
         eh0A==
X-Forwarded-Encrypted: i=1; AL+hErFSAQuuNlfYkVbR/xZzi72S+JPTMeps9M9x3VufVsAPMGlxpxvuJd7XjYj1xXGqPWfW/K5jW9koZO3No4o=@vger.kernel.org
X-Gm-Message-State: AB4q+uF+DwHbEZLgivFIdMb9bNZBAaj35f8ow+nR2hQAvcqo+FGbMGyR
	wMjxD82w8pKiyqI2JJyzXq8iyGj/K5t+gmQi/Jg3Bd2ewIWNgGspc5ZxbuLTMuAHPtOzm0yzpYH
	sioc8nc5ANXeswuWRLjJ4TJ/JkUtEH45ZNDVSyrViHOFCD1XyHq+4ERheX+Tgm3JLndH+jxOzCB
	4=
X-Gm-Gg: AZFdTZcQ5vfsTFyhBra1N5yqvxmU1ExPgBQIDiystsNV0jFrfuG50fa26337Ox4CJXO
	l6L4m6toMh51tWzDoGRXO5mjkxRSHOyktOkLw22bujwrORJfS1bu1TbJGMxNlfp2MGpSSU6WxCe
	19FUmgLy7tljB4NcLpaKp3mgxQGoC+8de/AGwlTW0LzltHlcGR+HoJ6DtvHez6onUvWQ5LVGQOY
	YTqFvgr3e5YGsnyeGx7BLnYEwpOhxj05nziwJZP3Dess7nHyKoqCmv8ZlNEZ95ohjnYz74xX26K
	CCyw7BcMtlwlM0VS5kWIg90MBphnEDevgAQokmjyONL+XQboQ7GmS0zfvYsGYqErfWHlYFu4cMz
	zYQFojN+sWYDSfoImR0DQgRJ3Xy8IkjWdZD6RfD7xTH5ISWVfxV2wEmtP0A/z2Obm+gxIqdJyy+
	1deIr33A==
X-Received: by 2002:ac8:7653:0:b0:560:25fb:d98a with SMTP id d75a77b69052e-5606a639e75mr125697841cf.2.1797851800171;
        Mon, 21 Dec 2026 03:16:40 -0800 (PST)
X-Received: by 2002:ac8:7653:0:b0:560:25fb:d98a with SMTP id d75a77b69052e-5606a639e75mr125697511cf.2.1797851799570;
        Mon, 21 Dec 2026 03:16:39 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb48fsm163416766b.16.2026.12.21.03.16.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 03:16:38 -0800 (PST)
Message-ID: <01b59b62-1dbd-4a51-9b7e-0e3e4f13204a@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 12:16:36 +0100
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
Subject: Re: [PATCH 1/1] arm64: dts: qcom: sm8750-lenovo-elden: enable iris
 video codec
To: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>, andersson@kernel.org,
        konradybcio@kernel.org
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
        devicetree@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, abelvesa@kernel.org
References: <20261221081350.822168-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261221081350.822168-1-xiaqinghuan@mail.ustc.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX6enI4EmBKIBX
 uaL2Bqkbi9putxRcbzz9tC4ePSlEgawoojZZWPMICsNoDNwwDGQBLOhYn2T3LX4GJJ+QQlR4cEX
 Zvo4V9GOl0wrCx61GSI1srKuUbN48f4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyOSBTYWx0ZWRfX4kes76YX2Np0
 ut40m2+7RDTlRq/JXnQm/Qu4bHL6An7USzrTMw9XL5eZsE1M4kxTN4HWlFqyVpTm1tpIX9sttwp
 ylmHHSVstcZ5qAepBS5E4XJwQvXwjs9OjVCBObfuvvXQximeGnYp9EXXCZfMzzxJQ1bx7Y1ILZ4
 UglA470IfnaY5fh1jyIfDE8cJqAzrBOY7ljVyHhjqhW+I632uGZjA94ixcEo70lohOnWRfetzmG
 J4sbe2omxsMuH3e+hRkhxSCHTttUVkEQ18wRX4JcAgnybTgLwxMDqkpQZ9cQ09JmRK9F+4KZNIA
 bWk92CcX3xpm59KwjTlYK6Sz23TLnpztl3YYqbpCYBJCPPAHJMiDcdojX67nA08fCMbgL6YEfHD
 STS6YpZWZVZquOMid5FIyk+1BF3NRnshGtyq2ifffCkAd4Sl295P5UfxpvNcpk7lg39PHpFUWqP
 ZVZOBKR3YIIyFaaPP3w==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b290a99 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=uy-M0YMv_KEeMM3HkTEA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: kGiVGLiOpK7Ze_3zsjAsZJS5IjXBOiOO
X-Proofpoint-GUID: kGiVGLiOpK7Ze_3zsjAsZJS5IjXBOiOO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210029

On 12/21/26 9:13 AM, Qianhui Xu wrote:
> The iris codec is wired on this board and the signed firmware
> (vpu35_p4.mbn) is available from the stock firmware, so enable the node
> like sm8750-mtp.dts does.  No firmware-name override is needed as the
> driver default name matches.

This very much needs an override, so that you can have the same
rootfs shared across many devices. See other board DTs.

> The GMU keeps the sm8750.dtsi form (gmu@3d6c000, reg 0x03d6c000/0x32000)
> with no board override: the a6xx gmu driver derives its mmio offset from
> the GPU base, so both the vendor 0x3d37000/0x68000 and the upstream
> mappings are functional, and the upstream one is kept.

How is this relevant?

Konrad
