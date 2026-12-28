Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447333;
	b=q5N9ENUYHZ3DHOC1aH6jUAZVa1f2ZI2zlvInP1L2wHow86WzXzMBKdiII/eJr+0I81JY
	 smM53IUKPb5Z4AdKGJJCLQc6GWDtujGJ6rrwlZ2T3wJEA/TOjuJ4IGfyQ6D1oFv5gtiwM
	 xFL1CL6bqEcKgHIRoGQG05rglwJLJS74XRoeta25QQeEPpJ/h0YjBVSsmS1kUC3irrxJW
	 uSd4j75BZXCpdbsl/WK0e5+6zSfGmccFJcu/W3CPxVo5Lfjha4+oDWsXYE86U0ArRtGUL
	 4j8M63qPC3qqUcO9jKzGMoqD1b7vO6JTzzaPQVXUivjbmMAW0rp+QZw7dkvVG3p1w4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447333;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:To:
	 Cc:References:Subject:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=HAUag8ZtR1EBlaZEgmm+Afno4aeY5az/9RD5497y4RA=;
	b=ZDanPE4jYNkPchISGWC3zlkyz6tpNeIUn2qjBsKPNhKMbZ3OnVG3OFi6iqlDesFiwEmd
	 3xQU6ymdCJrnXZ1GYOiR3kjR3zAoVR/VQ6XVMMzCH4TnLXWj72oNbceb1YQO3HIWPz8SL
	 1yZjmYTQaYiImn9hUBV1Bq6JQPwmMcEuFIS1Yi4mFVOJwiVNc2Hf8CsWzLOqz5aMT5ssu
	 9YEmsevVhQ1fV4LTeMC5vc/a+m76ZS3/jJuARZb8oJ77WJjvUHso1zSLwMULpX0mFMuAU
	 D0fVw3PQM8CL1xIuxF/G+NIARDEviDz8oGWq8JQw4cMXXq3fn+zmeIAAyuTPReW/pUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b="WOa/xNOM";
	arc=none smtp.remote-ip=212.227.17.12
Received: from mout.web.de (mout.web.de [212.227.17.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E97C0606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:42:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E97C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=markus.elfring@web.de header.a=rsa-sha256 header.s=s29768273 header.b=WOa/xNOM
DKIM2-Signature:  i=1; m=1; t=1798447329;
 mf=PE1hcmt1cy5FbGZyaW5nQHdlYi5kZT4=;
 rt=PGxpbnV4LWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:Csbi7mtBagzyL23NtqPrUG/sWJnf
   NNzTGWHhQQ/5ucvCW8g0hfsRLX8Ho74j29qRmplCmbZ5cN0aa+byz8oVWr4OyBBFPYJzbnKyVVW
   3mdwUinds+smJTDHtJ8T5GwkgohFaAu3/VkzFc+sX1cLm5hp0O8Fl209NDF2gOG+wWM3Tv+5/de
   buMNbWr9mu+wIZe2FTPCyKW6N6mHk25OV0+qvdJjS0MctZb94M0ov3NrVA4j7Kf9opxeAfGgUTZ
   RQTL6CjmJgsMLX8L6Ua2rscQl5CtXv7R3vT/1zREGKW/R13s9YF+7C9UqqRZowmItdJEvNyyOp5
   BBIOQerhMAb3YQ==;
Message-Instance:  m=1;
 h=sha256:
   i3b5+JivDjLsWVe/em4KPs9pSmiYbHTCDeQXkuA0l/Q=:
   xJYjj3cxhgecNn5oURHkaKHVRKK+c6NGdYCV24mqJII=,
  sha512:
   kPLq9uXMB+ykoJHzYeydRk/1KKB26GYToGmD/8wGUt/eA1JaYtzpBnr5qgo9lW0/k5kPZZGljySW07hXWCFgvg==:
   NuOetip6d9malrH5pdfLxHe47hxDPJl/e3Pq1FaZB5bmGUbDs5m3i9TTxkyE0v5saMPaIyCDq0KK1wWRfHQuhg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798447329; x=1799052129; i=markus.elfring@web.de;
	bh=HAUag8ZtR1EBlaZEgmm+Afno4aeY5az/9RD5497y4RA=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:Cc:References:
	 Subject:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 cc:content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=WOa/xNOMGdSApQVeYFNOu1EpgtvufJx/+8cMnrTGA29LH+isuvTKXUM6hflRF1kv
	 gpaPYmazUgFQKTj1kpvMs9AEyHttIXs0N6E05ONGuRygNo9Y3Io4WTv6zf3AJRGFe
	 OHuktUkvmUr99lGPujQXV4s8az5fxz/1epRrH5D4H00A9l0mxwwltmILUI1LPFajD
	 tqezh2FrlEq47FZKPPF38YYM6c7jKHEDDnZEDO2D4ZHZY/iWw1oRxjqbpmeB7186Q
	 1OGfGxXrttlEiE7oLbzXqVOM6evpRu0wvIFmefSPnbtu2nuJCRLX91JUdiVv9tG7b
	 Cboad3Z3Si6Riv614g==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb105
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1M3Ez1-1xlgoG13CX-005qxY; Mon, 28
 Dec 2026 09:42:09 +0100
Message-ID: <f24612ec-90d3-4a02-a112-96f6242631bd@web.de>
Date: Mon, 28 Dec 2026 09:42:07 +0100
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
To: Xiang Liu <xiang.liu@amd.com>, amd-gfx@lists.freedesktop.org,
 Tao Zhou <tao.zhou1@amd.com>
Cc: LKML <linux-kernel@vger.kernel.org>, Candice Li <candice.li@amd.com>,
 Hawking Zhang <Hawking.Zhang@amd.com>, Stanley Yang <Stanley.Yang@amd.com>
References: <20261228025136.2488454-24-YiPeng.Chai@amd.com>
Subject: Re: [PATCH 24/38] drm/amd/ras: add RAS policy query and limit MP1
 direct messaging
Content-Language: en-GB, de-DE
From: Markus Elfring <Markus.Elfring@web.de>
In-Reply-To: <20261228025136.2488454-24-YiPeng.Chai@amd.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:o32NXJLRxhe0OVEdO0Pwm6UeO6XCr9DaT9Q25ejfB2GkDsysJlh
 qg/ujTxXkJ5dH1ikrEsJdka6oZwgCuQ/BOXiZ6QxcegZsVUoLn9YLtwGrtP3BZ6z8yESI/i
 7Ff2BKL25PvWz2XpH8UfXPX2sIg1qqY//1njF7XjcL0REREEnMct6iTcKc3ktvtZvvvMErH
 NCe53auhHh4wXk4A0qmXQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:oXH9lYcW/6M=;+y9JCmUKo82AP7gD0pN9HvpkU4d
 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
 W28pKJkDWNpOdWWv2atDzHsK

=E2=80=A6
> +++ b/drivers/gpu/drm/amd/ras/core/ras_mp1.c
> @@ -175,6 +175,22 @@ int ras_mp1_get_record(struct ras_core_context *ras=
_core,
=E2=80=A6
> +int ras_mp1_get_ras_policy(struct ras_core_context *ras_core,
> +		struct ras_mp1_policy_info *info)
> +{
=E2=80=A6
> +	mutex_lock(&mp1->op_mutex);
> +	ret =3D mp1->ip_func->get_ras_policy(ras_core, info);
> +	mutex_unlock(&mp1->op_mutex);
> +
> +	return ret;
> +}
=E2=80=A6

Would you become interested to apply a statement like =E2=80=9Cguard(mutex=
)(&mp1->op_mutex);=E2=80=9D?
https://elixir.bootlin.com/linux/v7.4/source/include/linux/mutex.h#L253

Regards,
Markus
