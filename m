Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798548828;
	b=NmTNZv5DbtSlTwNCxWXqs21A1JEpM14RkNE8h3ltRCHqq55EOckr9M+dKFzviB+eXNEo
	 Wuhuv6rNL4q1OWxkOveYjO4wcRtjaPsEscQsofgQ7q11W0+iBqtbkvqwqhCUVZCB42/5H
	 oEOVZ3cBtHQzxhXdbM98y+qh0b3X+jfTq2gD5L6Nh6vXrMOogF0miy1/kr8uOhvG3SKxi
	 9Eb9gShTsRhC6iB7z7wu4S1/20TlOwDfSigSuehX9gwZqRvATtv4QJcMFBLgbGe0Jh/7A
	 8yiQ5yAQZMKpeQuOaJ7gat7f0v55JU4eHrGRnxPJrQtscTy5ZyCK5wpzOLgU79J37sg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548828;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
	b=sFd5nsEQQJbtP6i3vJGPloD1gX4RTHhsx3rUPVyiHpemeKUKCGM5xPkTkkI1cVYZeYE2
	 G7T/ihQDcy1uRXDP79HF02ZuSb8q+lZ1rgF26l2KaxS8tfpbW/WaQXRLt22cj+e0m3Y5D
	 i1zqLvJo7M7p8ZbK1vkHAT8TbipYgCJcw1keWmDSkYBJLAXfDtmseyaMaU0VTQLRLTQ45
	 4ys6JVAHkfqwoi2v4O0F5PszANz5svorFFwqVKSb2zgTSYSKD5uWjPI38rq7TZoIWPFBU
	 //kBtTj7JoQPMxsNSHQDTB/zMH+wcunw6scZBH/HsHuwynJQYsaY5q/zE+82bEsMjQw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="BL9/lGml";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXR5EdKG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C1CE606A691
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:53:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C1CE606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BL9/lGml;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XXR5EdKG
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkSBL2066296
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:53:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=; b=BL9/lGml4/oWgZ+v
	BCqsjtawE3Fdc5sA7brgstwyg0E1muz3PqpkMBr1VwB5OW8c0J2BeU6DzAPjvdKf
	LLRc8dku+eObq09TmneXFTb6m9FD6ve9g/HtOLBq3V5s8ioiPYwozOcYD/R5GyB2
	GsVz1qrgnLs0k8xbF814jT+NOf2KT49GBUr50r9W3VPiDaGEDxZDHgmIq5PMXO2e
	YqDJrLhjYmRVIWV7viHQTuW2lP59wTrTI7D4mtjV2NeLH3jBhmX8TPmHO9ZzoLof
	QS3tShhwLMryIQ99aZd4IKdgsOiHncmMzaEZzj3IJj0rp8OOvWu5nEZ3MPlyT0mv
	xNBDDw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuyd2yc9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 12:53:46 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b5dd3ea77eso5135148a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 04:53:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798548826; cv=none;
        d=google.com; s=arc-20260327;
        b=NFnAM5BAeM6sn4sFU0LdA/IRrIstjQeeQphh9qEpU5ze0ZdOEPqCGfd7WyS3NZIoF4
         TdiAs40C1Rfm38czy4Yi3oCh2kgOZZLMvfDFaRaGgoHvws1tt3rLGgGBy81vUdfh7CXD
         xNJiO9uxpLp7Ry5X5XJUrCTnN9a2/L0iWjWHta2ORr6o+/FdRY8sDh8A9K9i0cnpZeQX
         9ZvTwQ+VEeJV8gaCPZxHd635clbjIz/FanKnftdJKZzvTTe2ofteds4Xu4S9U6mrHVRJ
         aRVK1k49ItF6S2OcU3LKb/Pke6ueiaV0saGpM7KVGo0FbFN3xk1dqwg1wyD0gg9r6YPd
         bGCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        fh=QYHoHJLGrY6xDMJyE21EWnT6MpUqenqyaqxYKroj2uY=;
        b=eSlIHX74ZY8NqZ8uL9Tsyz9LhaGzqRQMArfrPphIqHvGJuuI5DWSpBysGeOmRfdqiZ
         +6CelxGBHmAnOiKZJc1ayZVlVGZ3QicEjGZrCt3971TolzYmt2Ph1/T0dIkh7i+c1t3G
         hF6bZo83fKJJl/pKJP21ZcEW/u0EZ1bZPXs1lWPklmyprsjM8fIQhV50MDiWioxZtECI
         5Ua92JWbdU+6CRsWr53Tdbu1B+f/5DEXbVvm7nRznYutKaK7sJgu0MsZi66jrKT1VUId
         r5yYWHQdqdLw3qEFlW0e0xGi/MvEVq9KfCn3ftOrPsPjRpCFMfpfq9ERRRCZYeNkd60D
         RI5w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548826; x=1799153626; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        b=XXR5EdKGP0Oyqn58IjcXpL8UT8TVaYDFvaCh1R88oiE5fMNXt7aLExXNPDoUYamYcK
         rHCoiB21EzaCqvLt0VdC79JiHfg/TcT5poYyUmaM8L5e3HkHklt/SOqNlTTMXgZ2VgNT
         zy/EXzQ6j5LvynGEsXpPw27nswBOtYPcXbSpDqlPMILoJ75lGccBqHlrUnxUkMk0NAuk
         1CJtxAQX2/V1fYVx4peSt0q0KjQbLLTFJncDXSsg7hJJjK9DItGw2Azbi94awHEffQaw
         Vw/7b2tC3bNJOfZIC8LPIcxLAPAtCU2KIoiI20qCWWE6L6pssEKjbDCzmK4D85oorq/I
         IIjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548826; x=1799153626;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=khnEnWKe+rxLTOR/91OkVhqIpReaFGlR+kgwDC0nPWI=;
        b=tF5Qm8/jHqzsVMx1crOCf1VqMU3vZ1y5F4nNcTpL1trJDrjk5UdwU5tzSM3cPXRQF8
         74kWTSRJ1RE0UPo4h8WkZ46c9ptcq/skhLQsLhk0Jxi28lJnvh3dmddrxriCFKVA5C+o
         iX86yrTw8NVTWmHjfmi5MJ1+wtpT3TI7izB/YvDvVXkldd6Fxj6K2RSr+G8OkHJ8Kx3C
         GsEPB9CbQ8bgnwSf37RXSPXi2F0nt78nCJyZWvIOkAqQ0ROSgY3kTzO+bob9yF+4nNih
         N1tY7ICGVnwZdTU+W08Pzh5k0V1wLWvAzJnUuN7lI1y+PQvfPxmW8ToymRxL4ZxsGK0g
         I/MA==
X-Forwarded-Encrypted: i=1; AL+hErFaLt7fSMMEUTy/eOYdasHIGgRntqCO08boPUemYwr+7TWsPPbLcl7At4Z8J+6nLfQBIrlRZU7q5UZj6Fw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYEa1EVkhOLtovLPzIjC9Ck0dx45LwRSgtK3MZRB5YXh3EKyYN
	IM7/gvDMFp6oCfyHF6mUIJFI51O/EJ/gS4ZJjvetjQ+WgDjh1Erf5ZwNL0qVgdwbB5r7pI5AmTD
	9+azsi5Mn7pi7VtQOmoHprQhtJwSsQQli+HHLYmjSU9IEzPF8wwEx08wuDBFLohGIk+m3onO7kb
	Tl0SN4jrP62kBT7Ohg1DldKP8uPpQgzbcH8mUSxi0Iyg==
X-Gm-Gg: AZFdTZd9sUPWhZZnH9zBwbgGZsxnPW+SdgLZW0KaQiHsCrfrlto6SC0eb/Hzm/2nP+W
	806qLxKOXvLj44NoaTYxIosLaInE0HhB9PrfcqF80G7vW7p87h4k9DKfgYqBIjRL9OBaRKnysdg
	SVLEUmFWktQ128yfS3ePh8hGP3xVgLceW1ZfYER1UGrd8XhSf2qYWbw4TmEw3Rlv5d3Hvz
X-Received: by 2002:a17:90b:1a8b:b0:3b9:ba01:b91d with SMTP id 98e67ed59e1d1-3bbbaed1824mr14867467a91.1.1798548826175;
        Tue, 29 Dec 2026 04:53:46 -0800 (PST)
X-Received: by 2002:a17:90b:1a8b:b0:3b9:ba01:b91d with SMTP id
 98e67ed59e1d1-3bbbaed1824mr14867437a91.1.1798548825657; Tue, 29 Dec 2026
 04:53:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206-clk-sync-state-v4-0-5990a685ecc6@redhat.com> <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
In-Reply-To: <20261206-clk-sync-state-v4-2-5990a685ecc6@redhat.com>
From: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 13:53:34 +0100
X-Gm-Features: Aa3M54q958zRL9DSI1W4-KgUD6lECfLxSati-5axsD65XxwXzNUXDGwOI4A7yyo
Message-ID: <CAPx+jO_-TgrvuSm3E743ZiG+k5s-GyvMgtLOXJZ3bem2LtS9ig@mail.gmail.com>
Subject: Re: [PATCH v4 2/9] pmdomain: core: export genpd_sync_state()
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
X-Proofpoint-ORIG-GUID: VduzpZJ6rSWz5Z2w98KAoAsawRSiwE2l
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MSBTYWx0ZWRfX+pValmjSVLKV
 ZER3XvdcFaEdNVEFWh3YYicL4QOBOepBH1M3Ic3X7Ar6cOGc649lCg0GJcOvXzw4xoc8T12Z5qo
 EXj6IRNjAf37zd9qyZ8IjB3LTcD77fM=
X-Proofpoint-GUID: VduzpZJ6rSWz5Z2w98KAoAsawRSiwE2l
X-Authority-Analysis: v=2.4 cv=Ue7E26SN c=1 sm=1 tr=0 ts=6b33ad5a cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=20KFwNOVAAAA:8 a=LhkHyE_8kmBUCWTFjpAA:9
 a=QEXdDO2ut3YA:10 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MSBTYWx0ZWRfX14sDho1HX8nd
 OdoXdEhmd1ebhRagPQDr10xk8sdiXEmSxrNoS4obZRX/l2s83fxMMrkhKTa/3vqhFJDCJWmyWKB
 Hl+UoS8JzEsEEu5UojHhoT0tdZOMDf3x3ksE9+gFhHgNolvmth8Jm2pUGOgtv9eJIK6rYDhmxfP
 Ju+UVph045n3WpXvPCDUXIjxPlQ9+MZK/UZoyyJfJX5FU2HSS7+6QufFd1vzbZgWeGUihi3N8V5
 T0Akb45+8sUDCf3X0RQfdOPM+OY9HYlbFSFE2uPFpEdoPf8fx2YtQLNSP7u3dVlUppnfaIHAR6+
 2DOGwzjdVsnbIfni4CF7JrSpQK0lDqJsEp7zSq5V+KKFR9n80Js/gzxYG68rw6vk2C0ZdyPnucU
 9WaamcLGA6WznHWhVKcvClD9fDtqh+sQqNs6Hzp+V8HIQUSg7hRWuVA76hzAbwV96zTV5xcLXQ+
 UH5HN3LGVN2rFx0G6Sw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 impostorscore=0 spamscore=0
 lowpriorityscore=0 bulkscore=0 priorityscore=1501 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290051

On Mon, Dec 7, 2026 at 2:50=E2=80=AFAM Brian Masney <bmasney@redhat.com> wr=
ote:
>
> A single device node can be a provider for several kinds of resources
> (clocks, power domains, interconnects, ...) at once, but the driver
> core only allows a single sync_state callback per device. In preparation
> for allowing a shared sync_state callback to be installed, export
> genpd_sync_state().
>
> Signed-off-by: Brian Masney <bmasney@redhat.com>
> ---
>  drivers/pmdomain/core.c   | 3 ++-
>  include/linux/pm_domain.h | 3 +++
>  2 files changed, 5 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/pmdomain/core.c b/drivers/pmdomain/core.c
> index 964e44c2f78f..fb40827895df 100644
> --- a/drivers/pmdomain/core.c
> +++ b/drivers/pmdomain/core.c
> @@ -2780,10 +2780,11 @@ static bool genpd_present(const struct generic_pm=
_domain *genpd)
>         return ret;
>  }
>
> -static void genpd_sync_state(struct device *dev)
> +void genpd_sync_state(struct device *dev)
>  {
>         return of_genpd_sync_state(dev->of_node);
>  }
> +EXPORT_SYMBOL_GPL(genpd_sync_state);

For now, I suggest we keep using of_genpd_sync_state() as it's already
exported and does the job. We can discuss if we want to change that
later on.

[...]

Kind regards
Uffe
