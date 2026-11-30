Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796054036;
	b=lKIyldLyT5b+wyx+bCl6HmQLSyIyq5WLd2yWBoGpBcbvVTBwpHcqw/3N/qiWCNm1xNgr
	 zmasTASGv5SXXnIR/0hHtCZpHYtEpAR469nfD6ugGWITzUEPZErYn9+NcopG1WyVZK7vI
	 PFGbmQwQrD3cda/ZNxUEudQaP9ES8zvyu8Pj0C4Q3aM6dI3waOt/Gg7kYsttcfrlRaFFy
	 SvhXx2Ia3VLjT9+cMfLEJdN9ZV9CX72gktlkzZhQovEY0IlqABTOXDyp4X0oXTWIsSt4/
	 e29pa4SAD85Tl3JzPao3o5iGy1mA83ud+MpzeGlJSH94WSRB7KpCvYgG06jL9gEUMyQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054036;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=;
	b=40fQ5gtQWQOeCE+PoK0w/3LJbLjTw5/q4hT97BQepEYjt0kZKvg/8cv8nG/ejbmMzUfE
	 kHszc0235xpjXKAG4KEzmAkwclUQt+eYPUj71U/7PcmDTGbWlPZNMwNg9kv1CIOloZmue
	 LTyx6it5Xt4z9UrFpJbQVNc2au3hiwomsgxnshk6epXz7EaxdBY7x/qoKuirHr/MNg4tq
	 PdblvZpkOaLTfoBnTGKzFlUar5AEdSxmvwyLunNIZylX9ZS8bJ7x7P/tsrxhLJqYHiA7x
	 fvvdExeAiDU3FBitt7x/ztg/HweziQcis2IOgNk1jU0S9fxgzTYHVwbCPWRcvka/IzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LSxI4NKC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BNTdT9X6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B089D606A691
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:53:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B089D606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LSxI4NKC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BNTdT9X6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUFk2FK1200119
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:53:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=; b=LSxI4NKCcvDyD+pz
	4yLtpg3zQgN0ABxrr8pDXuIGQXCELV4xCJTQxGWBDE9rsfG2cSYhNb1dveBwR8Ut
	40+UxLOgLXJ8bQjK0Bk7a4/PtJr3EIhphbInZ+411ysgevXY0dOSeGyORvwspwlx
	47iwJL9eb7dRpD0p/xz7vwoVn3ze8S1BeJ1HHOMxJIKLcJfW3+L0wtQsDkOwFGKY
	LNeaIfmORS1OpLkyL98V0IIjMNgL4M88B4uyOOqFzcsT7bS5W98z1yhqAS/maDm0
	l129C2gDHcvPka5+Ycd1d6NnqbJ0whThW327UEj8SRfOmArnNALK/Y/2ktb2Igq1
	EPGSDw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1txqp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 15:53:54 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so3264914a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:53:54 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054034; cv=none;
        d=google.com; s=arc-20260327;
        b=DNvbj6Cu1TLC4gWRlDapkanGhX3rMuURKMSrvyIFTfhqlLvMmY7A+pWaWk+Kk0m1JW
         gXXeHhQ3qQM+i90g2UZi+7uMuvatiCpI/nOYlojSqnD/FM5Jg0Cjs0iWmOB6HmSSAjOe
         XpvyIc+kGDH9ooKvdEvtimShv/aR4uqWP4rZPejvHDp0OzymgE9a+ao0ESIe4YgeM44O
         pTBiIo1Zo2ZZYMtp9kS8qwvahiHjhENsFQpvZeQE7yCFv4ALGJhdjoqd2+Mj8SyloAmS
         wIKYRRWqSBItsMuMzJZesU7gaVmJPTwo6YwhIdkXXkrNH6UntY0nx4cGBrJaJRAzlPbm
         FoVg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=;
        fh=CskyelX2NQaax/KoJL10lG073TAzCLRruMoNFR+BE/4=;
        b=NNvsf/YNQBkDb5y5UhDZo95XgM8bpSUoo3DdH+tGmh+jt1GNPfxn2IAWCjb8ECsyhc
         IxIkAcxKBhc8Iyp3zRYz77WfLag+IeDcDbXbDwWmRTgfC/2PbLrF0g60SvXfMPsf51Di
         5Kr1jDyvabfNVdiVo6NBA7m0nYUFMpccbTmjPN9ul1kdC9XjUR3SrtR78xOhxk4rd7Nr
         yxbWu4NAxYEabcMrxqzc2U/ecaxEs5dcfBW/PKfjANrwTGnjqXwF08tUDmgkMzm3sDpR
         7r8SDALAy+iL/8+3kOVZqVfhoYE3ewZ/vvB5FFy9h9HNkCZ1f3GGbqOzaTKKfhriSSLw
         Lq2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796054034; x=1796658834; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=;
        b=BNTdT9X6yINIstLWmDZKBva1eKC3/vnhSsgo9PmCQFduAOxKHfaacHEtkR8sjV0L44
         Fak+g1HgEOdFU52UYxQ/OEiRbzVj7Jxeh23NNGJaErJzpezpoa4mH5JQbINHE3PnTBzk
         ZoWBqsE99czELrmYyPu0JXUil8Hz5JxXFQQsdbpFTs58AUZIwIH59fRWMwm//TBynATy
         BWxm4QPPRiywDjkUXAIE9SZ6Vi9j4mqISRcHSZm3f7mbUif53sgSp5bbvQD/lbZ0WLGt
         XOMt/agpn6RKLXL3QCncYfSnr5wZAr8I6tC18w+jdD98C4Rx+z9PqUmgAeBpbX0sSNk9
         zRQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054034; x=1796658834;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dC1Tq1A4gBa1U36EvU5er8oQq9cdMraFUUtXW928pYs=;
        b=BTeAzF+HSVhsEMwYQ4UJNIy/YJ+jxAVdVkM8a3fx9XfuiHvku51zWwORvE2sVwf56R
         biTc6G5czZWdCC2H+MfhnIW7Hqn/LqHhp/J9hgmIJIhOe48lkEPqgPvZ+ET3g98vB3wM
         B/d4mob5LlTN993A29lMnirmNpN6mFBBOpICcdyAN8fkp1AJ3sQmi0kO9l/b7EHrE1O4
         Ei4GWC6OhmaHyr8esOKqh7xsE4tlWbTFfAWagvhU2qFJM7/vtvQeLEnV90upyhD4DJ1z
         wTmAFSxlim7Wbv0vbFaAwirz3ifvlRYhqhX1Yi8Wc5dg2UBuAAro+B5mvxbT+pcStJGR
         0rXw==
X-Forwarded-Encrypted: i=1; AL+hErFB0zi3ZQQO+LU9wrWIq5MEOypIU2uC071wSAI8LNNthGKylgg69DI3704aElo3j7E+oHg5q5ZYYdCOthI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/aBM8S/8vguilBJITnemJv15NT6jlfJzkEllrQz5KmFo4M4KXk
	Uekux/o9BF+JlultK2SkcnuOXzDY9AINH6EmR3etyLQp72fb0qSUTmZIBCMe0kGQVqll714gEpy
	nuVeSAGL1KsC0LiLMpV5KGc8flKR51CZCLxszg39N7+WPYjwhoLRFtftSYfOGfRyIIbDYZKGc3l
	urnpIsb4GN4eWPXJ+kRCzUsmGspqS9/WxORheu+gMlMg==
X-Gm-Gg: AZFdTZcZCi+v4PmhinRj9JGvAIQ3zbBmBP9+YOq7iAlBLI4gi4qb4iVqDdSESbl/yGe
	NqOYDWxArUmL8zVNg2YgnT7icJIAT6tQvJMoG7HxWCMu7LJuyLuAD7D5jH00nrTcIx3AyN4qG5Q
	XMU0I8T9oG2OgeF4PuHUxNlFVwurYf5jpjsJgLeiXD89aBWVatBYBtceWAnQ==
X-Received: by 2002:a17:90a:e705:b0:3b3:cfc5:60b3 with SMTP id 98e67ed59e1d1-3b41c9ba746mr31253768a91.63.1796054033565;
        Mon, 30 Nov 2026 07:53:53 -0800 (PST)
X-Received: by 2002:a17:90a:e705:b0:3b3:cfc5:60b3 with SMTP id
 98e67ed59e1d1-3b41c9ba746mr31253747a91.63.1796054033046; Mon, 30 Nov 2026
 07:53:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120-a4_mmc-v1-1-5a84cbcdcace@amlogic.com>
In-Reply-To: <20261120-a4_mmc-v1-1-5a84cbcdcace@amlogic.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:53:41 +0100
X-Gm-Features: Aa3M54rgeCt7YoSMi-ablruM5UbNCOIcTsW8wu6D8djDBFN7wQr6DPv-GAgYPbc
Message-ID: <CAPx+jO_eMsxU_+CQGkK+wnPhORgH72Gmt-GUxiJbucS5KghrJA@mail.gmail.com>
Subject: Re: [PATCH] mmc: meson-gx: Add reset for Response Mode Error Mask (RMEM)
To: rong.chen@amlogic.com
Cc: Ulf Hansson <ulfh@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d9c12 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=rJkE3RaqiGZ5pbrm-msn:22 a=VwQbUJbxAAAA:8 a=BY5PBP3jAAAA:8
 a=RSESMYnETn-0nVrS6OgA:9 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
 a=gQW0MTutLl7eKD3OLfcZ:22
X-Proofpoint-ORIG-GUID: 7SghqJQ3iPK9SLdigPsRLfl8pfaFK74k
X-Proofpoint-GUID: 7SghqJQ3iPK9SLdigPsRLfl8pfaFK74k
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX9yydUQ7aRX0l
 IqCcMasS1iDWuD8fjHCxJfN7sVUp3ZFXgZ9y+fmPB8pGrKU+1fzWL0FDA4JfdZpmyP8YQQ8bdSS
 I8Y0XIerVBUDcmi6VwyHktIjR1HEruQZrpFHTneGM6tdvcyodtYGmjJ+sMUUYRXwTHLqJjW8Qw2
 sDHpHTx3CRfTYEvxnK4Bmr5bnB+WofCkMqxhQ3qbP8PkO38XUXRkrGBOQAL8wB+o9JcW/XhW7Rv
 3pdwYwo+p4JI0WRafYX0Csp7D53esC7NsgtKw2YZOEQ+nslIQa5OboFV3t2mNOBqgSKbk3hA3MG
 UR3w8anZALxrtiYgyOSyMWBcxFW01+zAbRxwSSLN7tnA4/X0gy34H2d6uFVgjzfteEu9HMbJtK6
 dSebPDfV4K/MdWlnrxIYYd51/Xx7SZI3WOMS2S9nTnFDg7ZXC7U4AHGnVNwA9Y9XoE39rWvHyUR
 c4PDTi+gbHV2MBtKzYg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX0NoPjWBaf1xG
 L7oYJYjYvUny62d43oRwVzIxUtXnPedskL+L/T0ofM/KJNxm607y5ekr2e8QjyhdgtttGtGK/0w
 eKG8znhu1Rld0t3ihJVauGawe0alTmg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300063

On Fri, Nov 20, 2026 at 6:53=E2=80=AFAM Rong Chen via B4 Relay
<devnull+rong.chen.amlogic.com@kernel.org> wrote:
>
> From: Rong Chen <rong.chen@amlogic.com>
>
> For T7 and older SoC families, the RMEM has no effect. Starting from
> the SoC family A4, RMEM acts as an interrupt mask for the device status
> field received in R1/R1b responses.
>
> By setting RMEM to zero, the device status is ignored, thereby
> preventing controller hangs caused by spurious IRQs under specific
> device states.

Is this a fix or just something that seems like the right thing to do?

If a fix, should it be tagged for stable kernels?

Kind regards
Uffe

>
> Signed-off-by: Rong Chen <rong.chen@amlogic.com>
> ---
>  drivers/mmc/host/meson-gx-mmc.c | 4 ++++
>  1 file changed, 4 insertions(+)
>
> diff --git a/drivers/mmc/host/meson-gx-mmc.c b/drivers/mmc/host/meson-gx-=
mmc.c
> index 49df33bbd8e5..9d9b00b199b6 100644
> --- a/drivers/mmc/host/meson-gx-mmc.c
> +++ b/drivers/mmc/host/meson-gx-mmc.c
> @@ -113,6 +113,7 @@
>  #define SD_EMMC_CMD_RSP1 0x60
>  #define SD_EMMC_CMD_RSP2 0x64
>  #define SD_EMMC_CMD_RSP3 0x68
> +#define SD_EMMC_CMD_RMEM 0x150
>
>  #define SD_EMMC_RXD 0x94
>  #define SD_EMMC_TXD 0x94
> @@ -1086,6 +1087,9 @@ static void meson_mmc_cfg_init(struct meson_host *h=
ost)
>         cfg |=3D CFG_ERR_ABORT;
>
>         writel(cfg, host->regs + SD_EMMC_CFG);
> +
> +       /* ignore status in response */
> +       writel(0x0, host->regs + SD_EMMC_CMD_RMEM);
>  }
>
>  static int meson_mmc_card_busy(struct mmc_host *mmc)
>
> ---
> base-commit: d2616724e01132376c78872b8324f38659af9f28
> change-id: 20261120-a4_mmc-dd4b9b36cb00
>
> Best regards,
> --
> Rong Chen <rong.chen@amlogic.com>
>
>
