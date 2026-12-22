Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797972638;
	b=hQJY9rIM9q3+M6ql9EtsLTpS3HLKk6bbgcjLu92do9vRLTG9bmi0OXXUVt5YeMc/HbDe
	 adEFbbGjmTRoxacYzDhFSmOKmyfLOyiE4ghrmFFCSaiyBQJ712ieT7D/u5YZxbhtE5cg/
	 SBK7qhDs2O0fulpvDSaC7ijUkNKXCJF7w+USYZvSDgrBlCBMl2u0wVKFlX4WeDdwTCtrs
	 tBPuTVShJvfEIvOiqhFtu+uv5iMsqpbVuRI0nZ72uo9fY7UdSjCn5zzJ3P+DSymA4fyrQ
	 4crpyge+M5Lmkg+UM9iO4Em8ym2zmtkPLoh46/a7RmsuT5S0iyy6/s1DCCESSd+b1Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797972638;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
	b=nCIcjmWSPMONuxjEtqkncMmzbh7vDR6EWSWqBxXVilPxiDAxLFYVnqd+AjXCs8I6RON1
	 nWkFwLJuPCiPMCyldEgIB7+jMbxwtu3Ch/v86idrPLA5QCmwo+2Ka7IHepkQFFe15BGG3
	 rNGNM8V2kJVsNq6lEwOuTJhv7mi2lBSM1YYSp4wTCnHWZ6/+KQzGNSt0zGVXrTqCt2GYm
	 Qc4Fbyp9kLrHia4zKnN5qXpbOrUv+wHelvTPbZFw/iB343sts1psMiZUVpz45KVZyBRLO
	 o50XdECZ3oq/lxYtB6dOBrUwcNGxXiwSl9L4HOqahK4ZbmdORCao2Jqv/yBshxbdSHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=npyWqR67;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89C2606A336
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 20:50:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D89C2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=npyWqR67
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so8863235e9.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 12:50:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797972636; x=1798577436; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
        b=npyWqR67qv3vF0i7djuurDb6QcSbyDrIfHMM8MqyMXGPgG3Ns9hBp76rjnY/xoNrxO
         XkRaULsNAZf8IRtD5JozGi1q1ZYgTteWKW2JRYaASIXc2NnI5liu9axZwUr5gyL+Z6qO
         DMDHenG30EKdXTjwEZukErmTNUB0oW2hUp07Hpo0TH6y1f3oF7t47e+fFjfWQ3IT2HKs
         Wyjl/z5B2gJV7Ox3aFI+ZO9Q6LHaWIjgN4s7e5uIHgnvRj9pwzjY4pXL8NPaNc/ydn8h
         wnqwiDA5I0SSmO/XTpsyRGFJZcA5fqtQuBVcwak9x5AQ7sfvhecbMlWAeHZghheVPnL2
         atRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797972636; x=1798577436;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=N2uyl8xd0qElcOf5WUHOuLaoQwNYcWy8690RFz0vdro=;
        b=t/WYYJMAc7tqNpYxBi1wqP3YLaeuMHSeAgyhrJUf+TC4Yhd5alYXJgVKg0LWWDiivo
         YiEsYse/pyjyElJelpfsAarQvpTtovpR5abZGlYkA38SHEGsZJyzNqOg0jqFd5NuJEvo
         WUqfiTS9D+HxixXUvaSJb/0GHXxp3rt3yu97iWOH3/tX+DAhUevqKbtfP/rMyGib2tSN
         x0HSw5WTbHaSY9Bm7qEKOOz2Phkdy5KOMhWETZcX67F5oWQNokif9W6DjmADEs3TSAxS
         zaCcVe1/xinZlPoLjDo2o4p1DXRskOndrN6MwJblZ9AyxptutyVKBJOBf+MSbQIX7is9
         PVuA==
X-Forwarded-Encrypted: i=1; AL+hErFcsdTAvRoUAZl66YvaFZfFNLJbtRpOgSKtRdiq/vNNmOFppzUmyXVDOMtw6QkiG13lX78/9C1OToTmAkE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxJAmCBeyVVkt4fxzSyQ0XCQ3D+fZeJxLa/BsdhQL0vt5ahjZ9
	YKCfmwo/QVjpYUSz2T3Oezrpqkwz6mqo6ZSuetPIwl03J8vcZwl7pE+z0NvYJLGDD+c=
X-Gm-Gg: AZFdTZevrLTzWUHVnA/bvcLPbJXFJK5iYui6sJ0ibkHaAQq06c4Qtd6F5cqFLAB1JTc
	4JcBdUTSOOVOMZIjuYoUtLtVnLgZqHeJbrVhYNHt3RohZQ2AZHxSK8k1Zqbh7b/ycTqmvZxLWP4
	brwG99uOkxr3AnOiJxuF4R8h1lYtrG4cTOq9rxgMEWd5eoLlCOc25YaEmBknea8qyBecZ5FPP09
	vllch2KzFtzu/K2PX9q9WnNcjlLpoJByua65ur/FNf5q5zw/3gmrZk4pQThjngXCFL3N48m9Jua
	SaftjysRN6JNkHq8B9w9spn2y1Ae5kdvcFJZPcubqOf5shcbrDQ8LFrcFhAaHlY1svs9qkBzycC
	Ul9lOCTvbslcqb7fXpbsFolgPUvhWSStMTqaoZ0x704/lXzRdKpIPc5aEvLITUg0TvzxtFvr0ct
	VisXWwbeDPeQv52KhL4pf1ktRWxgKTTVho2pRSl+Cnd3xss85yU34eNZMXIYYAaImV0idiGXCfk
	525SrWW5hg1wo/eSC31RF21oLWlRmSEAO3bnbgC5yvP7MQOlR8L4mgxRrbqWaB4k1Evpsp3LVR+
	ubCHTK6utgqMpNgwf7UBpHIWeM5vU6eqTlGSxt2gWfN3tOFtMlnGhT4=
X-Received: by 2002:a05:600c:c83:b0:4bc:38f2:701d with SMTP id 5b1f17b1804b1-4bdcf8a0cddmr61525965e9.12.1797972636152;
        Tue, 22 Dec 2026 12:50:36 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef510accc5sm26651213f8f.59.2026.12.22.12.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 12:50:35 -0800 (PST)
Date: Tue, 22 Dec 2026 21:50:33 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Larisa Grigore <larisa.grigore@oss.nxp.com>
Cc: Alim Akhtar <alim.akhtar@samsung.com>, 
	Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
	Stanley Jhu <stanleyjhu@google.com>, "James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>, Adrian Hunter <adrian.hunter@intel.com>, 
	Asutosh Das <quic_asutoshd@quicinc.com>, Can Guo <quic_cang@quicinc.com>, 
	Pedro Sousa <pedrom.sousa@synopsys.com>, Sai Krishna Potthuri <sai.krishna.potthuri@amd.com>, 
	Ajay Neeli <ajay.neeli@amd.com>, Manivannan Sadhasivam <mani@kernel.org>, 
	Peter Griffin <peter.griffin@linaro.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Peter Wang <peter.wang@mediatek.com>, Chaotian Jing <chaotian.jing@mediatek.com>, 
	Stanley Jhu <chu.stanley@gmail.com>, Yoshihiro Shimoda <yoshihiro.shimoda.uh@renesas.com>, 
	Heiko Stuebner <heiko@sntech.de>, Orson Zhai <orsonzhai@gmail.com>, 
	Baolin Wang <baolin.wang@linux.alibaba.com>, Chunyan Zhang <zhang.lyra@gmail.com>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, NXP S32 Linux Team <s32@nxp.com>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, linux-scsi@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	linux-renesas-soc@vger.kernel.org, linux-rockchip@lists.infradead.org, imx@lists.linux.dev, 
	devicetree@vger.kernel.org, clizzi@redhat.com, aruizrui@redhat.com, eballetb@redhat.com, 
	echanude@redhat.com
Subject: Re: [PATCH v14 14/15] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
Message-ID: <ayrhfWe9YcS5ggNy@monoceros>
References: <20261222-b4-ufs-s32n7-v14-0-3de35659645a@oss.nxp.com>
 <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="26wtxk5j2ktwlu6c"
Content-Disposition: inline
In-Reply-To: <20261222-b4-ufs-s32n7-v14-14-3de35659645a@oss.nxp.com>


--26wtxk5j2ktwlu6c
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Subject: Re: [PATCH v14 14/15] ufs: s32n7: Add NXP S32N79 UFS host controller
 driver
MIME-Version: 1.0

Hello,

On Tue, Dec 22, 2026 at 12:34:04PM +0100, Larisa Grigore wrote:
> +#include <linux/mod_devicetable.h>
> +[...]
> +#include <linux/platform_device.h>

Please don't include <linux/mod_devicetable.h>. You can just drop it as
<linux/platform_device.h> already gives you of_device_id. That way your
driver gets less unneeded dependencies and working on removing
<linux/mod_devicetable.h> I have to handle one driver less.

> [...]
> +static struct platform_driver ufs_s32n7_driver = {
> +	.probe = ufs_s32n7_probe,
> +	.remove = ufshcd_pltfrm_remove,
> +	.driver	= {
> +		.name	= "ufs-s32n7",
> +		.pm	= pm_ptr(&ufs_s32n7_pm_ops),
> +		.of_match_table	= ufs_s32n7_match,

Don't bother trying to align the = if you don't do it consistently. Just
use a single space before a = and not the tab and space mix you chose
here.

> +	},
> +};
> +
> +module_platform_driver(ufs_s32n7_driver);

Typically no empty line between the driver struct and the module_driver
macro.

Best regards
Uwe

--26wtxk5j2ktwlu6c
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsq4pYACgkQj4D7WH0S
/k7PYAgAqLTNAG2frv8awollAms3Ll4ImdsdUrT43OpSCcn2zpDumSuiWQG1SJLO
aUKtsojU48bELaIz8NTiLr/TNN6g/SarzwEOG66eOtqwFA3tj7eCPrisXucMcILC
jVlJxGedzpGrBMxKQok/IHtacpr0735TyUC8iFsaqtZafCE+wJEoyCtNuuepRBFG
og3UTpVFZTAfth2TT/EzHwVpwUq/M+lDLZgJnsVV7XTf0kxWhlaQmpqFM8ONsTBo
lU4f1gkktu3+Q55suJwbTdQIc0xcfSpNnIuB5242peYO2SC0M4fcHlr5LbXxDxXv
JUgcN8efHATco0BAflaH83kGBABl4g==
=L+bF
-----END PGP SIGNATURE-----

--26wtxk5j2ktwlu6c--
