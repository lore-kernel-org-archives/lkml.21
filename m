Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798558655;
	b=ZisCLsZgOajwTQ9BNj3iSDKfTGA/V7kGGexp7vFggXTF8V0LYgs+UT15kgvjnGaRTWl7
	 rTKLsjzXg7bNmk0fMNf4VhLaYv8ENL/H0uAwYaJJS4WLWDYA2evsgXxuHxV3ZJlSGPc26
	 q5kXhq54CN5flszG+T0n98Nv0p97QVqYGd6y1KG/JLpVTQ784BQbrhowOidqsiVqeXRnS
	 Hmd7i7Ub+ELklNlIinX6orwSB3XrATu8MxCd8uMDWL3Yny06vg+dJX7X4Sf1v24ZO0/zV
	 nhvjzwu0/wdlEoAAIxg2MfTADWHQXun6Jd2GjFRhFGD5AzrMxRk6grTNSBeZSgs/JZA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798558655;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
	b=bkZfmQc0chl64+QjSXPaa1VJQJrvNEXkMCzjOpw+WdIUgtnwNBPlVlvtVU/ok2wTk94b
	 xtLhTJ4tX/RpEBA0Jpwoa20o1Vud3QB5PBnCDU+OLsOMpewHLwvEbrYdX9+sbd5RIIXcr
	 z8QY/xsquhjl/rz9R/xp8qI/kJ6cAL2l7Bw46q6zZBQ+FjcHSxaqoryC4egd+PJmGW/Iw
	 fMPciHvwfqxJbf9gd1OKiXDci596r4cvA750afV7ZHipTiz7KpPRrEltUb3PcYk7egRRO
	 fI+KZQf2PYzkZ/KG802LmYXsE5WWiFscuVcBQ7inH8xSN+q7iJCVAn+C50uIvp+URCg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="krQ+l/o2";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gTfR9Qub;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 113CE606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 113CE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=krQ+l/o2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gTfR9Qub
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTFV27V3427590
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:37:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=; b=krQ+l/o232M5hwHF
	73PQmUeRnIBZzK5vG//vuZb9WQnJbfZFCEwJEDmLEZA892dXCFd+vtwP/byTenij
	6QtCM01WdLZNYs0uUFGJcHrJmIy6QkKhfmD0j5hobnHVpoggrd36QN6R7TFm/gol
	YOKySHr7puihUNtyXVgfy4f/FgvbyvEctQtk4LpzZkzKnU+n/rz34H73g/6DX44V
	EvZd2pBdlns7kZ3lyUrcevrNLHs/+57Ip+1qNXxF1uijXnt1KJtAmpis7aHICaY9
	tgoCOVkmtcX7qRNJF//u/5xdLvmkg8/KdszTKbDqi5yHp/M8KWBPlCaIW3o2xsbC
	9Dstxw==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juy4qjy5d-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:37:33 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f69fa74768so64451285ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:37:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798558653; cv=none;
        d=google.com; s=arc-20260327;
        b=ZtMw1F+/B7WNtY7X+55QNNwOU+pDgSJskYyjzYKXSCbBVx+oZhhOycD129UhznA0pr
         IMi8/qod3sMN9nwRTVE3b/Lg438hhLRytBeUVKx7DMCyEJ3I9VF8gmaNTgX6JdoTO0/U
         NAQiLvFSWvdXagcCYdjfPvOy3IRRT56hfrTBD3+oR1A3AHx/cR2xqcdIjcf2B/OF20pk
         mBl+M3f7aKponTKvzVGLUNEY9G8kqmM+KnI67GCEWwvZsIb6LGo1QpSjmYq6sfYcAk+Y
         boMFIfh0MrFISgEmTOG75H3Ilj8omGy9UO0+Fq2smVYMKdM1YfE52ME7gqcw656Xa88J
         phAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        fh=4Tqgbp3ac/9GNsLdoe/8ieB+kt5fpGDwzr85eW15rVU=;
        b=PMaEwH/DxRd2lkuEtFOqqAeupBZVvtbPdDDlkvekiK+AjwRSFKmTJlhbhKaQaVWg5V
         sCBVP+PINRT4akt8Mu+DcHq/ttGN4qLh6J+MdDix0VDYntBAXX/AfuHYO/85A2LMjAyf
         Go8BTHtBEzexoF7rxk/rZb8OmmYiRfan6A8BJbrtGEifHmlufbd4nJ6eX4KLXI19HwbR
         IJwsG1XEuUCw4db5yPI6lOxoomBklgQpuv7UqX2+U08fHI3VgMOAXnZcxcrxZ+5AO6sR
         BbfDmuXiOmWC032xSIBtnO75U9bt9Gub7I98MEAiIdqaGl8tFJ87VKbnpNbJaMJ7i/HW
         5UYg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798558653; x=1799163453; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        b=gTfR9QubLLI18fN91LAJa1qaWM3MRe+sHCD8r/gagwfYhxKpouj9U2S/VuT5s3p2ak
         PpyQv0pRAHNqKiQ+4pytICbT5vE7GUB3RXpdvsdG4M093eilzXzlycuW91ENNvf6N8cT
         JdnRQTwgxaZaDwMIeA/c3CrUb7jGtQ2na4GK7HRdAiYo+HKYod49a7E0CbImm9G02A3N
         UT8/6pxcHaTch+AlSiwuk6TCWZsMSPPvhO/jREPaC8SrVupixHIAXvhACKcZHRmRnVgL
         s2EvHiJjElAYmP1X8rpNaSdzXHZolDGUsgIQRU9/acNK7XZ0uIHY/QuUhSeyePOArZVd
         DiQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798558653; x=1799163453;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e8cKpegMzgeLuYkAGYQeGaBKuo5jeRzG/kjJ6WS5UEs=;
        b=h2FXeypR5ShokX+eVQ3xLimm0hgIP+MxGfEJiCSDNNgu5FJmsRomGg6K2kFOXG1IEd
         gZ21CE3F1vJFoNSZ7yigedGBiwchxHNqSTVP4catkHxkDfCrn2vbmQKZN6kVO/hr23jA
         31qUa2cm8NnJzcvrwkMJSaZ6SL+eQt8NjZhGmn+VSlRDFIXo7F+MbI8JZWrGZpnpnzmq
         XfqCCYbJV+sYx57dJHqlqFp7dWzfyR33UkInNDZ541ZyDPI3eEU+Tf/Joi+zcgV38WU9
         A5+ea0FAGhllqlZcd8JDECw7fAOSfGnqREtfAfQ65ttLclpl61qmfI3/mlh5Gvzdtbdw
         Wzfw==
X-Forwarded-Encrypted: i=1; AL+hErGZHx22LJF4IHTgZOMkOvGymKD4ceGqyRq5jVqD+0+idK/kmkyn8v+HgEDwO7vZaQa+WTTf3l6I/qbvYow=@vger.kernel.org
X-Gm-Message-State: AB4q+uHH3X/nOgvypHFrrY5kdz82PLHmihzdKq4zGr6Oy3IgZ7+qALtD
	jVq0UQ266QYSJXAvmLyKj3KP932uoQhmebwV/cJZ8J7f2ac5uEnGJbLTE266s58AiR2XuhDvlgO
	W//FkLwUvV8MI809zzUoYDkT0rnae+t05eeivkV3vo50wkt1gyw/T+VBVMKOvPrwO/EG/2GFchg
	NSV9PDM1By9eWPYVx7ll3wv9mORV9LR/e5jI6kQFzkBg==
X-Gm-Gg: AZFdTZfQEkQS1VWcO7llWDvIDagVQl1ByGpLbP5yV8cNeyp4IIoIo0hHigbVA7LFOcU
	QzWOrdUUzmrQtkOW60CG2qgNGnOAqmLlYL1N4WlbTw3+ysOtei4Q2UanAqaZ2Owvt0Ef3Qll36i
	L46cJZ6B1ZTmPkFl3Y4QqVDu1zpVAlcsbBznhyGfzaMIiEnUjMB28F1ztl1FNd/D20qQno
X-Received: by 2002:a17:903:178e:b0:2f8:c96:1800 with SMTP id d9443c01a7336-2f80c961b7emr63969445ad.38.1798558652982;
        Tue, 29 Dec 2026 07:37:32 -0800 (PST)
X-Received: by 2002:a17:903:178e:b0:2f8:c96:1800 with SMTP id
 d9443c01a7336-2f80c961b7emr63969115ad.38.1798558652507; Tue, 29 Dec 2026
 07:37:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-7-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:37:20 +0100
X-Gm-Features: Aa3M54rUKg1KDZym8WouohKDGoU6Gbw2JJmiyQZ_-kwrG2DC5SCRDC2f0xtd4dw
Message-ID: <CAPx+jO-pULVyQ4ZBEq8pNJ0Qu6eNWma44Q8Js8a5icoi6cyUtg@mail.gmail.com>
Subject: Re: [PATCH v4 7/9] pmdomain: core: use dev_shared_sync_state instead
 of genpd_sync_state
To: Brian Masney <bmasney@redhat.com>
Cc: Ulf Hansson <ulfh@kernel.org>, "Rafael J. Wysocki" <rafael@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Russell King <linux@armlinux.org.uk>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        =?UTF-8?B?QXJ0dXIgxZp3aWdvxYQ=?= <a.swigon@samsung.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Hans de Goede <johannes.goede@oss.qualcomm.com>,
        Maxime Ripard <mripard@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, linux-pm@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org,
        driver-core@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-mediatek@lists.infradead.org, linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Authority-Analysis: v=2.4 cv=Sq8Fe/O0 c=1 sm=1 tr=0 ts=6b33d3bd cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=eoimf2acIAo5FJnRuUoq:22 a=20KFwNOVAAAA:8 a=MEap7TFmD-h8dawPTwQA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: t4aciOusTaAYL0PA-BaRk7NVe78w4Seg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX1Kbkt+MO7UO/
 /B5dCmyyl2jVzkktsxwvSsnnvJq4ipPSAIpldlmglRllqUdp0DVFU6oNvwfR8L9IVoWmeundUwu
 friDsq4TPz7Kh5Ir/Bdp1gJqzO182D3/jBe08ENsZTjCkB0fsNn+Ddq6zpNsMXhUJ/g4Jc5ftxf
 bRWO8kioDces9BN9oVEhlvgdY3+/kNjLkL1j59G+fems0JFZIss4GZw1xBNzt+SmU26R5Jqqtol
 veEuKpOUIMbCnkeC+HAF4gpypp/iI+4dDtHxbp9coaB4hec6BAZDEZA0IXaPwy2mKn1cJ7KY2fK
 tdrSRVIYbzNXkddNbZdYX2X36gjeQOuG0+BkOaO8iZ88WC7OzL7Pi+qfbW69ooR3AFfHvP6ZU5b
 VD4jO3Im14EI/tJ3eSfWLaRrQpvyejHbTLMMKVInq+veX2nTNruBpnDRWiopzlZzHCw0opBWz7n
 lB2WYvDj9dEEwpbgmPg==
X-Proofpoint-GUID: t4aciOusTaAYL0PA-BaRk7NVe78w4Seg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA2MiBTYWx0ZWRfX55bYu3m7JY68
 XUQAbjWTCMqB0z5NSgEF0sEX5d1mj4LzzQgtbM0k4xLf8gdWskIDdjIJ1EE3c6ljDRP2PbbjRYg
 NmouIu0whwbN2jayGPSil25/uO7qsUg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-29_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 priorityscore=1501 bulkscore=0 suspectscore=0
 adultscore=0 clxscore=1015 phishscore=0 lowpriorityscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290062

On Mon, Dec 7, 2026 at 2:51=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> Set in the core pmdomain framework a sync_state callback of
> dev_shared_sync_state() instead of genpd_sync_state() for all pmdomain
> drivers once all consumers of that device have probed.
>
> dev_shared_sync_state() is used instead of genpd_sync_state() since a
> single device node can be a provider for several kinds of resources at
> once (clocks, interconnects, power domains, ...), but the driver core onl=
y
> allows a single sync_state callback per device. Rather than have each
> framework install its own (mutually exclusive) callback, the clk, icc and
> genpd subsystems all use this one shared callback.
>
> Signed-off-by: Brian Masney <bmasney@redhat.com>

FYI, this looks good to me!

Kind regards
Uffe

> ---
>  drivers/pmdomain/core.c | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index fb40827895df..737ee89f849b 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2816,7 +2816,7 @@ int of_genpd_add_provider_simple(struct device_node=
 *np,
>                 genpd->sync_state =3D GENPD_SYNC_STATE_SIMPLE;
>                 device_set_node(&genpd->dev, fwnode);
>         } else {
> -               dev_set_drv_sync_state(dev, genpd_sync_state);
> +               dev_set_drv_sync_state(dev, dev_shared_sync_state);
>         }
>
>         put_device(dev);
> @@ -2890,7 +2890,7 @@ int of_genpd_add_provider_onecell(struct device_nod=
e *np,
>         if (!dev)
>                 sync_state =3D true;
>         else
> -               dev_set_drv_sync_state(dev, genpd_sync_state);
> +               dev_set_drv_sync_state(dev, dev_shared_sync_state);
>
>         put_device(dev);
>
>
> --
> 2.56.1
>
