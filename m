Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797265091;
	b=j8DKmwTj4tAfb7y22xUDDuS8euInBfF6GOpVakuzF7rxa6EcbEvWdk8nW0U1QWL0Qy/H
	 f+0+HKrpuV4AjnPoSgs6hVQQMkPea0CP0dLf7Ha8+eA05MRPCh4Yr3sahjQ0I+m+wcAsv
	 7hErWskcqp/F8OTS4dgEAzpNJUHxptlzILobh4MmLvv/G67aIi+df4EbqMngXrdJQTnCo
	 yQA18IHPr09UEJCeCCHFhlsNxsHVAPrEoYVDV6zY8Dluu0ucqFaQxpgxPdP5LeUUFJdSd
	 rA2r5J/C+a0hkUlRGOZayWd2vLY5KW/3J+aa1cOfGfFC7JKi9iSny2Kw/uF5Uyh0MkQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265091;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=;
	b=LpqTT6Di0qGgMtULF5RQKSnryPl6hUPQuzi8qXNCr+fpA5jQANwNCLxAV6YSMvthT1pZ
	 9MQvYRTYqi7YyMp72pvEV2k3qSnoHEjcr3UTpRYphs6G6B5iBBxE6Pn6Yk7vZCwKw1b2Z
	 qlsJmRgCdFosEzlf23Itirx/c3hddbqMGXeJiO5iNeVynk4CbkY0MaOLmgNqZBS9Imlhj
	 6+CNg4PYPrsq6kALlq+LL1o3fT8JK+IroqzfoADy5PfjlWsfVwH/KZx5bpcivfzTsXFFd
	 9FA4R7A4YajpY+7B2NxT3z+grSBqQ/Wt3gn/epxiEF6RFGkoJx4xDCfL5z/AeNzaD3w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SkB7Q3B7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtNR2vcj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E60606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E60606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SkB7Q3B7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RtNR2vcj
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEGB7nF2633778
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:18:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=; b=SkB7Q3B7Lz+ITJx6
	p+V39MMjvE9Hm+OgCS+9BWZb6oPJPbBF0G16coGwpk2XrGNSWll1LviY9ScspbAN
	rFaUvh9DTmYe84XsMFKf44wj85sMuqf2gprVST6RoCcC2A/uBCAwDgRw6mHY5Gp9
	MpJ1Ln92BWdhlNpzShWf01sAHiqIMikqE3N7dK2bS2CvmkEfm8oOno97fPNwHIFi
	GV5S26skAmuQ99hC2LQeZvfSr2ZC6yFVS6uWra/JAjL0xkjGUnfL2Gx6X0hwHU8K
	Y3ZtkjEXSa2nxtIpd0lRJ6qbf2f9zyZ225R5333N+TQMq+me3cJM+Xf8bLtZIOCR
	Z+tbNA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu9pjw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:18:09 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdb86c39250so1834560a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:18:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797265089; cv=none;
        d=google.com; s=arc-20260327;
        b=ClOSoNtGincOrhyiSTWj8+CykKfqDaWZLuMwWQicCljmwi3sehLaKgZLUSwP9k7vCQ
         zl3/ZgqOfLGYViK78AUUmee2oC8rUm3yy/d3QjgpRRWmyvA5qBMyexjgA6hVQ2fuaR35
         CerhLBHthveAWVzJQdCvkliFtwlIhL/7Y35UyFvpjRA92ye80wjjqIqjMMgx2zrfObU7
         qZRwPWDr5pvi8UXdZrKDabgYeLo6IdhI7o1PT0rSC19Yv2oLM2RiWoj0MKFhd3u79gng
         bw8OuJ3fw/x3MhozACPp4aOaaVf8KEOZK+B4GX6LhbwnzY1azad51izTNPzQTLJAgwGM
         KGng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=;
        fh=AJoP2OwtS8JRXAzAydbZiOSg256Z7TG6CdUkv1Y9Cqc=;
        b=s5fYynrezYpLZQKofZ3qmCNAX3/CyoYdN5Q1P/vi+ovRReAPK3qrKjNjqNOJ5tk0J+
         1ZkXPumule8Hz1xYrU+X5hb8wp/OClNR8xPhfua7PqqTwbwjSJEPnJ3KxHvOEYAnk63j
         poop/75O5toJIkZwmaktmLOZWNqlWWMvO5wi7oedgeJtnyNo+34cabddy9/ZbhL4Wy3G
         XkuxnKvcEhT02fxM3USFETKd/WWN5RCh4sCPmVXGadths+rSckfufRgj2f+2INF/LwtB
         nOT8HpcJl4UT+TB2kxA5ipK/DD0hEfi7j22ueAQ91SsUOlRo1pJCJRkSJ7Fy7YwePdTN
         cLnA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797265089; x=1797869889; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=;
        b=RtNR2vcjO9cuEVMam+x6rSPeIk2FoVnnqsL7cOTjpmG0aQgZbc15ys1/0COegBuwX5
         Bvg0RSCZsYf07nAhqUj3pSR7dSWYP0I4XqAdd+O6VACUYZURvftcT6em+G8yB5j8XmNq
         UNPmB/WC8wCCv2YbXJQAJP2ovlYEh/MdtxupYJ8LDXafJ1f2b3UK0/5cXybpZOZykjgd
         xABi/SGtfVbEGFxVY+iiYEtGs53PGTSSQUSRkd/y1q0MMHjTA3CB85K50FN/p0rmyK4k
         RbYG54ZNM37YJ4hzXdOYW+NMZK55nGEHv8rnNLL03h9otfGuSwwWJXtEyQeCpKB6YoL+
         bnwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797265089; x=1797869889;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ak6VNwRWvv9g5IcoSETOZc2B8IaAY/ueTwV7EBy3yyE=;
        b=04KbHxpDkOmtzP1iFHVGzCPZM3IhXmYiZaMesBATalDHSpB0d6bZwEwZgHOK9C5qsW
         ShWYcev4EQ7SE16X8ef1NkWicnsqnX+RcH9Rl+kYvqS30Bg1txv7t1YbqLw5kZMVcmnb
         qYsQAlYFge13IezWy8qDoVmFN9SCAgvyJSXJ3BwRKUueICgBZ+uuLMBnbsosKufIwxpN
         vEgfaQAseMDpbtef7dlHlvttoYDfDXZ+y40EBNON25zYvgJn4/uoDnfK/aE8g7tsn4aC
         O4RdLPkj63TJ0NuZ+d502RAXGg6x9bSsDoBmApyVgnjY86MLW7gJTy0m7Ov6UnRTBAYt
         eHFA==
X-Forwarded-Encrypted: i=1; AL+hErG7QpqD4v1oxonaEc5O6dtMX1t5yIMSI26dgboluvFTUOpv2LvoxjHlhG6qLGJjxWs5UNVO5Lvt809IBFY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Eowxzc7m8BY/8l6TpxQNDwhAxS3Ns+L+vj57CmevqFTDAp/SU
	AixHRwAGTAU07RXwGruYZjnSu875fKGoubIyAvOvwpHKlpcw+MtnfGNjj7b96rOrGiuSR0bQNn0
	qxj7tyXqE5VDAxQvMtRvIwW0yGEIE2UupNlwAPWIb0S1naWHr6BkH5uFqHBLMM0pzxr7ryAnGrw
	zFGGwPfGUCI2sUTZXEsZ/RWdswjOY7X/5176GywQwZpw==
X-Gm-Gg: AZFdTZcPCLzhc4caQHrTQlqIObrJt+sWYJ0oPf27PkaWansC2TmEaGoCQUomGrXrUJk
	O4DZdTvuVttAqSSno+SLxqR2XMptERI1b/QwdTK2rLhBCCT3onYynSVpTZC5W1//+RT8Z7J/yKE
	fym0kMObdRN9W2PqnQfp5DUWQ3Rp/ciEMFmzTND6LPNUvlLmuGvMgvDAdculT8jVFxoLWN
X-Received: by 2002:a05:6a21:4ea3:b0:3e0:dc12:8908 with SMTP id adf61e73a8af0-422f4d78a74mr6333089637.81.1797265088639;
        Mon, 14 Dec 2026 08:18:08 -0800 (PST)
X-Received: by 2002:a05:6a21:4ea3:b0:3e0:dc12:8908 with SMTP id
 adf61e73a8af0-422f4d78a74mr6333038637.81.1797265088010; Mon, 14 Dec 2026
 08:18:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261130130746.79597-1-hppiscas@163.com>
In-Reply-To: <20261130130746.79597-1-hppiscas@163.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:17:55 +0100
X-Gm-Features: Aa3M54pJr9606ZeUNjO2R9xQQrf0NyXOYQMxygUT7coB2BoFwHpaGq0oQ46UbMM
Message-ID: <CAPx+jO9aD5R6v=w1G1w0R5rXTiRUgkmB0b+SfQZap=BA3=GOQQ@mail.gmail.com>
Subject: Re: [PATCH] mmc: meson-mx-sdhc: select REGMAP_MMIO
To: Pengpeng Hou <hppiscas@163.com>
Cc: ulfh@kernel.org, neil.armstrong@linaro.org, khilman@baylibre.com,
        jbrunet@baylibre.com, martin.blumenstingl@googlemail.com,
        linux-mmc@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX8NI0NTWaDxEN
 jVes7aAEjxa5/7mox+Qw+ru/jPss7K7uclerMLh0UX2kdA1kX87GCM6iSLWxSTuFqp0SI1FHNB9
 IATk3K/Quln2XpkclJpRF0fjXNl0zirChaDENDcmzi4qPJTXUpr9X06eosHSLEMktDczm0i00wY
 PgWMK/Fqb7/p58W2GbGorzOY0dJYUKXt6qnYO0st7K4bkjm6leDmWGxawRBWa1EKqHkHj8xQnwv
 YIvC8XIJUw8k+MAmjOhzycv5bLMEy6g00NOEH3OjPe+U4XJvVvcTqg1GE9fN+zyFHUw43Kg5Jtz
 YY3XTbgGYp1bvVl3UZ90l/xmHZsJ1bkRudc/8iM/sxq+Sa3CVDP69cI9GveKGpYBoKq2WG1hZFj
 GJrx50TYo6glrH45dXrZAOu6IxRqZ/CtHd/1Jcon9CSJkhPsTQtXoIW431KMzwa05G4qlrmt6Ah
 HaoUaZF9yYdZ7L69kGw==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b2016c1 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_glEPmIy2e8OvE2BGh3C:22 a=Byx-y9mGAAAA:8 a=TQXEUrhiGABe7icBU40A:9
 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: vH3f7e1SdD9q2iNHuY_LAHkTuthGt-SM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NCBTYWx0ZWRfX1q3jBgsO5t+L
 4I05pavtWibazoQdQCLS07HFtWyQkjr/4QlDuhwbjLrNeqUEk3Kos7wk/X4Qz/55jH2vBv7Rmqr
 pxHMzpacp8aXaSVi1+z+Xh9eCE82Q6M=
X-Proofpoint-GUID: vH3f7e1SdD9q2iNHuY_LAHkTuthGt-SM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140064

On Mon, Nov 30, 2026 at 2:08=E2=80=AFPM Pengpeng Hou <hppiscas@163.com> wro=
te:
>
> meson-mx-sdhc-mmc.c initializes an MMIO regmap using
> devm_regmap_init_mmio(), but MMC_MESON_MX_SDHC does not select
> REGMAP_MMIO. The driver can therefore be enabled without the
> required register-transport implementation and fail to build.
>
> Select REGMAP_MMIO so the backend is enabled at the linkage level
> required by this consumer, rather than relying on another driver to
> pull it in.
>
> The issue was found by our static-analysis tool and manually reviewed.
>
> Fixes: e4bf1b0970ef ("mmc: host: meson-mx-sdhc: new driver for the Amlogi=
c Meson SDHC host")
> Signed-off-by: Pengpeng Hou <hppiscas@163.com>

Applied for next, thanks!

Kind regards
Uffe


> ---
> AI assistance: gpt 5 (patch preparation and review).
>
>  drivers/mmc/host/Kconfig | 1 +
>  1 file changed, 1 insertion(+)
>
> diff --git a/drivers/mmc/host/Kconfig b/drivers/mmc/host/Kconfig
> index 79bfc42..63e38bc 100644
> --- a/drivers/mmc/host/Kconfig
> +++ b/drivers/mmc/host/Kconfig
> @@ -504,6 +504,7 @@ config MMC_MESON_MX_SDHC
>         depends on (ARM && ARCH_MESON) || COMPILE_TEST
>         depends on COMMON_CLK
>         depends on OF
> +       select REGMAP_MMIO
>         help
>           This selects support for the SDHC Host Controller on
>           Amlogic Meson6, Meson8, Meson8b and Meson8m2 SoCs.
>
> base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
>
