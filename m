Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796999803;
	b=H3Nb4/XBh50S5QN7Wun7XrhdY4QZp8lt2m1DiSxDT7kZC9sv3M560K+vjHrCQubp04ZY
	 0iphmaBIdCmBl2t0fCkXUx0f7YkvqWmGubTxAsojol1WB/JHrcNetJxQ7FuZ16TWd0H/k
	 DKb+hapDrbN6V10eCrC19gaZ4Xd7QPh+34Uae5vLf67ME+W2TrMTh6gNEZtHq8H51wPRm
	 1yZGSNXD7min2X4nQhgM9YDHIqfz7X1qxw8GYgSv1oL8TcRA1N8JdOEURuePVJJQrQCT7
	 1bNHJy6kuvHNCPC6WRjSoUYxaYbCd6xZgBcHdv3RjCaBwjqSqfpuhwvZAPkHkIlB68g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999803;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
	b=MMlAjPOfQjTbVY/SYidGOun9Ir0bi2w/1dSQLeZddua3TzYh32/F/jmiBMjcmO8Fr8UR
	 6/+m/9qnamq+fok5xoMCZfSDJ5MeHBulRa3jDpc6BDv+t0idgq7tWY20L/Cv8z3iYEos7
	 D2XM2+1rTW5faFadblsslCzhJA9+BgI3QWF43Ldpa6KgBL56HKeL0/6Qki7OPhYXldTJ+
	 +Gt04tbQ1Jh924NBwSH0LrnS9ja0m012COInvnACMmkCMsTOarMfAq+vz4mf3tHzv6bJ8
	 wbcXGXpJu6fgwo3nQrkb+/87tu7Ez91FQb+612W5FUGBCVb4euLKkAhbP2PE25160rA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BYNuD8/a";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jrd3L5TJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE6EE606A68E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE6EE606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYNuD8/a;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jrd3L5TJ
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pUBT3513016
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:36:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=; b=BYNuD8/aon/EoxKO
	1KbNfd6yeehYddGmcvcgbifH4B6dXjG8kXjKVrlI0KlDZb9FRetg8NRvuYSw+0z8
	rEyOl+Wtwvzcv0eW8z92PTqPikAfGhcqQMY8ue0DD1ZtfIcHb+9tB2MwOmC8ZK2O
	cmaBmS35hJAk1NKDW0Gn2Y3MrveW5I54RMEqsjOsVGSQjaknd/dnaOLiy1x8pXep
	hiG51PaWy/60HMaa78h8/rybu/Mt1T8KEEf+axbjzEWPfHMSrZ+lOCgtgCt8US+Y
	BAcIwAkJoZFa92ywYenAl8OyE886KYVi4JD2akTimfOnQ2LeHNLYsfIufHJu0oCB
	VQAF8g==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdbnhb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:36:41 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f053f95aadso8836355ad.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 06:36:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796999801; cv=none;
        d=google.com; s=arc-20260327;
        b=NMbBVlr16KEmX3gxWa4uFP6tWzOAOkaS7a47wA5zmPj3t4cTq8JVQ7vkWZLjfHBdQE
         LStFfdaGTv4cvtRvKpZ6qTh/SX9bJxtqcJbo0GUMdUUo3xKS5Qw69j5PNvcSz/m1P6S3
         K3KUrBPk4vB6si5jDw0XXMZCjBNavsmMyjKKdV3+mBy3pqHf1rlEWKjvcIMhS8Qu0ozD
         4fadb6S1y82r3ZI4cqTjolFpBqfDqlTQ3Arzoy3JfZrIfQu5MPducpF9LdJfFKuOVqeM
         bGOG06gPKYqbSvqa4jkmfIvPwXwy5hFx9IklfgnScySJZb4l8qXooo9850KMkojYGTlS
         r7Cw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
        fh=sJX25o9gGFCY0LI3yNDQ49bnb1aNBgWG8Re9Gyxqly0=;
        b=ljKp419kyPdzCoumF6tE0ootDrHDV5BfyUzXVMhmqD8eeL6keEKBWNl0DDFmfY2vZ/
         f4MT38gVSBOuwXfU1+DaGrJHAYuKzkkILBx4A1lOPHGykZhFYP8I4Y8x5YAkqByBedu/
         QExnw4dzvSlTCccHd9LQe4GRPutGh2s0mmIL9BoAvc8q2HOSwNEm/XrzECQ8uIxaH0m3
         8uF+CPiTKu4uwDuhT5og22a/mRshnF4s/KiN/IXjDCbASvrjmBlnyu3Pv8YS0WNwCenw
         Vd5B5P/nehJRXabgOid/7mCzVKRzDEwhCb4iypoyVW3NJy99Ungo3p+3tTrAHiduPT7H
         buFg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999801; x=1797604601; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
        b=jrd3L5TJlHEjn4y+NESqxzo2KbXpwzV4TgPvrcjIT79slvJOP8HhTPMQg4tUbbk7c+
         7oejsoqv8XTiQrzGJz+9xqNpJpg5+lEcursZaXUgtlXrcIYB6t2DH2IVOjreijZD9aaw
         DNxKcxEmctBfk79snGBTiI6kD+d/nkuKEmTvxnPqDIEYWalkSFIIJ1HZL/fZ/ghhkfmU
         vzqqNu6p1F261gNHdpPxkgRj+mv2MM4ydVBsui862keiBMCZV9zJ52Cktpyz9886ho3e
         e5TXus2vXwgAkPlGp62V4oUxww8IlVOqKrmdjuTCWtKFIKmTCkt3T70llW4MHNx5fz6Q
         g2+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999801; x=1797604601;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zDYTQTDQMs/1Ohwmui9BQ/ON/9+yT9uREONNYUsBHxI=;
        b=JIAjBbDTq65K5hHjioVIFkku/ixAAyad2SBm1aGVFZEbnE7Pd32VM62eVuZgsA2exZ
         M49hLN3MxIiFJ3lVbVB9mfrWJQEsK5gWSWT/do7l7V1UzY9ACmIckxnYXcs6Q9T+tMxA
         g+3Wiw2rtrajlJK3J9ysDFb+mg6JxMW4dOBXtJfjRqQY1IBGGn3Pdu9XAqHn+z186UMh
         IFeQvCuEECl2lmSNGZZjXsv7VormYizp5ErRhCMsTjmDoCMvxz0fXxCSih3JMgWOMuuz
         mx9Sw+qfAKn1K+Jrt0LRNH9Y70n/TttVUAh6kzyOSVAOYlD/KELgyz+K/iqwuRue61j5
         aCzA==
X-Forwarded-Encrypted: i=1; AL+hErFGOf8cSLSXmYIZ7Mhs3q1nMXZIz5DbiFkLAuqpzaWrANhEynkK5/YOwXqFk7Wk0nqqsffsMiSy/Mz+RT4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEhs54yFW3w3GWqqJJgqW3bHKN/Ed4KoE8Okih/L1hnc5i6QxIF
	PSz822y5WLSZAL6h2qGNsEGTGw1/42ZWAB2R3Gtd3QF9C510hGeB5SGk6d0/dTRyISn0iH/k3e5
	hrdGk3cvIE2eT/h78/5xmhhZtGHWFAmKv+HxnklcSPkpte1BfbiBERtKifaX7/bfC/mV/XRfEg8
	I+LR4H219NHQL8U+RpP1iMyRrGYcebhK8lxRUlWB/UtQ==
X-Gm-Gg: AZFdTZfVF5SHpfNKlLAtQPAuNqkrGiobKTbpOOD/Oy4hZUnowk/Mq5hNJ7o92a5cFA+
	snxBRbxwJIgu88MS0DtFkQNa8mXWrIGC6vK3iG+tA4XoEryj652pG1h0AKp5BwrLBCs4Yis1Sn5
	9n3tQECa7UdsF6MY/NYoxsC4sjlu/amqVWb4c5cNMkTYQk78kh95ePgV56uSmOntojsHg5
X-Received: by 2002:a17:902:e5c9:b0:2dd:ad73:5b6c with SMTP id d9443c01a7336-2f47bc32f35mr29221125ad.28.1796999800514;
        Fri, 11 Dec 2026 06:36:40 -0800 (PST)
X-Received: by 2002:a17:902:e5c9:b0:2dd:ad73:5b6c with SMTP id
 d9443c01a7336-2f47bc32f35mr29220625ad.28.1796999799879; Fri, 11 Dec 2026
 06:36:39 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-meson-drm-create-hdmitx-phy-v6-0-5ccdf57a6cf5@aliel.fr> <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
In-Reply-To: <20261201-meson-drm-create-hdmitx-phy-v6-7-5ccdf57a6cf5@aliel.fr>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:36:28 +0100
X-Gm-Features: Aa3M54r3fSdbZdQXFJMx8ooA1oXuNvTQ5sS4KOPOxfnnW2TdUTdcAThe0_NQ8lM
Message-ID: <CAPx+jO_xhY+xmQ+6Mcj2OhKN3P9J-wWv=qJVB6gXk6GJ_n-KnQ@mail.gmail.com>
Subject: Re: [PATCH v6 07/13] pmdomain: amlogic: meson-ee-pwrc: power up
 memories for boot-enabled domains
To: Neil Armstrong <neil.armstrong@linaro.org>, linux-kernel-dev@aliel.fr
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kevin Hilman <khilman@baylibre.com>,
        Jerome Brunet <jbrunet@baylibre.com>,
        Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
        Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Ulf Hansson <ulfh@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org,
        linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org,
        linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: BnfJEzzP0sl1XOqjj1_SwQCpAVMj8QHX
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1c0a79 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=gowsoOTTUOVcmtlkKump:22 a=VwQbUJbxAAAA:8 a=zH7TnIvAWWhA1n-d4cAA:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: BnfJEzzP0sl1XOqjj1_SwQCpAVMj8QHX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfX2B7JVqv5UCF+
 Z6NroiLRwWo8+cvBA1ASefqdrM7Prc5mnI2PxTu6WpFxKZWtDrfO22Z2e3MOIpBK8jPKV4CIrqn
 N9fx6y+FvPB+W2MC77NXABXxfEddPX6VBO+npMuD8fnmi52CSkCn+e23s7dllpJpTEpv2qpLMN4
 IpvYnWDZoli8dML68C3IdxhRRZfBsMWnIjoeZWEI7axN51pWqz9UkxlSR1ic19tBQsrcMhsRVZQ
 eaFzt3pyZ/kj9NbamwAYgQfkCdAX+JJAsst7WPzcizfA/d32AUH4D0JE+RqnbE9m5zt0iyNV98b
 Wn7o/CnINNE0fOsffljNqWjaRpO/PZVMoFe5QP4GEwSAsInzgDnkYj8wwULiOlb2X4B+zOw6LJN
 7daxyuUC0crCqYWhFqfRqlCb7lGgRmDLuo3VgOU/s7bBo2UCle9zKiudyaotxShKfJTBiT/7bQA
 NBaFxQh+AxVrUEke9og==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1OCBTYWx0ZWRfXw0i2WDNpgfsM
 pnSix1TcyoKlrBqJRVnk5YPSWjdaHH0m9BviPNrZFIxHOv3thbn2P9iGAV8iL+wVzPiF8TcV/cl
 TOz++bExCADb6cGm+S8ztK4kYtIFlPY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110058

On Tue, Dec 1, 2026 at 9:14=E2=80=AFPM Ronald Claveau via B4 Relay
<devnull+linux-kernel-dev.aliel.fr@kernel.org> wrote:
>
> From: Ronald Claveau <linux-kernel-dev@aliel.fr>
>
> When a power domain is found already powered on at probe time (typically
> the VPU domain left enabled by the bootloader), the driver registers the
> genpd in the ON state with GENPD_FLAG_ALWAYS_ON and never calls
> meson_ee_pwrc_on(). As a result, the memory power-down bits of the domain
> are not touched.
>
> pwrc_ee_is_powered_off() only checks the top-level sleep bit, so a
> bootloader that enabled the VPU without waking every memory block
> leaves those memories powered down, and nothing in the genpd framework
> will wake them since pm_runtime_resume_and_get() is a no-op for an
> always-on domain.
>
> This is a preparatory change: a following patch drops the explicit
> HHI_MEM_PD_REG0 write from the meson_dw_hdmi driver, which relies on the
> power domain to power the HDMITX memory.
>
> Signed-off-by: Ronald Claveau <linux-kernel-dev@aliel.fr>

This looks like a standalone improvement for the pmdomain driver that
I could pick up for v7.5? Please let me know if you want me to queue
this.

Kind regards
Uffe


> ---
>  drivers/pmdomain/amlogic/meson-ee-pwrc.c | 19 ++++++++++++++-----
>  1 file changed, 14 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/pmdomain/amlogic/meson-ee-pwrc.c b/drivers/pmdomain/=
amlogic/meson-ee-pwrc.c
> index 338f70d77bf0..b3ae5cd7bea8 100644
> --- a/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> +++ b/drivers/pmdomain/amlogic/meson-ee-pwrc.c
> @@ -392,11 +392,21 @@ static int meson_ee_pwrc_off(struct generic_pm_doma=
in *domain)
>         return 0;
>  }
>
> +static void meson_ee_pwrc_mem_power_up(struct meson_ee_pwrc_domain *dom)
> +{
> +       int i;
> +
> +       for (i =3D 0; i < dom->desc.mem_pd_count; i++)
> +               regmap_update_bits(dom->pwrc->regmap_hhi,
> +                                  dom->desc.mem_pd[i].reg,
> +                                  dom->desc.mem_pd[i].mask, 0);
> +}
> +
>  static int meson_ee_pwrc_on(struct generic_pm_domain *domain)
>  {
>         struct meson_ee_pwrc_domain *pwrc_domain =3D
>                 container_of(domain, struct meson_ee_pwrc_domain, base);
> -       int i, ret;
> +       int ret;
>
>         if (pwrc_domain->desc.top_pd)
>                 regmap_update_bits(pwrc_domain->pwrc->regmap_ao,
> @@ -404,10 +414,7 @@ static int meson_ee_pwrc_on(struct generic_pm_domain=
 *domain)
>                                    pwrc_domain->desc.top_pd->sleep_mask, =
0);
>         udelay(20);
>
> -       for (i =3D 0 ; i < pwrc_domain->desc.mem_pd_count ; ++i)
> -               regmap_update_bits(pwrc_domain->pwrc->regmap_hhi,
> -                                  pwrc_domain->desc.mem_pd[i].reg,
> -                                  pwrc_domain->desc.mem_pd[i].mask, 0);
> +       meson_ee_pwrc_mem_power_up(pwrc_domain);
>
>         udelay(20);
>
> @@ -478,6 +485,8 @@ static int meson_ee_pwrc_init_domain(struct platform_=
device *pdev,
>           * prepare/enable counters won't be in sync.
>           */
>         if (dom->num_clks && dom->desc.is_powered_off && !dom->desc.is_po=
wered_off(dom)) {
> +               meson_ee_pwrc_mem_power_up(dom);
> +
>                 ret =3D clk_bulk_prepare_enable(dom->num_clks, dom->clks)=
;
>                 if (ret)
>                         return ret;
>
> --
> 2.56.1
>
>
