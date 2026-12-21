Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855345;
	b=PYsGkWx21c+6COWFr8lncZahkb38poQ1/juzECcfKCT8EBvsnpIEGtR2SVIY960He1ra
	 4TAzZWf6SiPgTMj7GnwRrH2+VbDsVMvOTaeQvL88ZV72awKJJqSLcvA+pdJlx/8m7wXHP
	 cqoUs18zffp6pxZxeC7/wQGTjrGJIE9AF5gDzVbOUNlsWPlPF5hes3zEPAnK3KlxQCvfw
	 qt8Bc9tAWlJ+fPk3vNaNxqVmRauRJRaV6awyd3HlcMsKvQwoDJUIijYH2O1oKbnwo86eR
	 AWVRZoWdQlJvLth9XB3/YXKu1lsIXkWxfpprJ2Ai6u6QBqDEg3vnRwqYroQdj3sLncg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855345;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=0HDvu2aDbN3nQIO6o4Qhd30QUTG1ZF+NJdnNwfsnSqg=;
	b=OPUYLwYjzjmunLTcHDnVGjOLzFPEt3VCpUWXHpJStaytwICAuxnmuvTQ6XIr/88UyljG
	 cFMTjIVclL4q3Z9Cu6UbWDvwXl2akSVFPIgrcCSSFPAXJIUSonm2b8HPIidcCLGnLqULh
	 yKbSn8xvcR86QNEc0VY1VDsUt9gbWpLbrgabrCmFOLR6kAdr7RpENGXuLESQ4qv46HWFU
	 f8PGsuIYPstTAjkaUXBlk1zZlHBgVmP4YDpMhmVUiYYmvlJ+uKl/AG9cQa4uyHciLcJV2
	 C0bapAZzNrd5b1rIP7+b0Hy/Y43tieNhfPkypHTm7ahfQNZkP408EDNNQ9DrtEbgD+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p7zwx7gH;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B166A606A335
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:15:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B166A606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=p7zwx7gH
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bdc22dc8efso8222405e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 04:15:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797855343; x=1798460143; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0HDvu2aDbN3nQIO6o4Qhd30QUTG1ZF+NJdnNwfsnSqg=;
        b=p7zwx7gHc0UJAiD2mICrLgCwuBq4wVizyT1DQ17XDIEiBKzdGC9V49+mJURZcDA69Y
         tGa/cX6hjevTTsu21IABQEW/FhdxaozpNsj4c2OT8eKNCboqjhfeGX5E+N2AB2hXbBg3
         26upPNVEX4UdyAx/Rp8sKOwVw15zdq4si0SmlQJtDbQOE53kqrtTj8jPj7KN9g7m+hw3
         htVW7FQBxYtoSr9dTEXX72bUW/uldUjJj6WBlKIAc7WdaSTmI5LHbmDEy1CGUZF/u3iK
         90m1Qwd+VegtCoc/xtrgBVHqS6sayFB2KGb5Rbl6NlwrddxVqvnx7lhAB82foj69ntip
         awGA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797855343; x=1798460143;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0HDvu2aDbN3nQIO6o4Qhd30QUTG1ZF+NJdnNwfsnSqg=;
        b=dhlRv22JA1q4TVDyFGHinEbAjZlo2l6ouLwecUQrpnT7HPKO+WIAvN9+GW0DFPkPwI
         58W5ejUCCZdGUTVkHZt+u5HgWx8KMCVmmUFF8Ri0FAFcsx561qq/KWezSluHcmnywkK4
         t8WSAJqp8taqlLzIUpv3fC5vj+8cxy5gf2W4CLysa4yG62dHcroBSUsK1Q3G8UD6m5M1
         n4LWfOJF7cPU2EyPf+Sa5ywdcO4ji4UFtrPaXNQHVcRmoAXkV5H9ukY1Am+WyL5eW3rf
         j2ONv8OTce9kDQBRaUW6R0i+P3CW5C9/X+EUirp8mDRcfUNd6dVObP+CH/kiYiDE2EPZ
         QNHg==
X-Forwarded-Encrypted: i=1; AL+hErGOCocyoNHxPAvWd7EAuqp8VlbZO1Lmr/tsLM8bnIpxvCYqasBTYcCPRpIn0h1jRGjlOeImG3kGymvF41s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHi4pKasCaflvnG8z1lIVbNc6nMhdX18xKmjlORHDs96pi44zPN
	t4NK9hXtkQcUuONYLoKnQfylVa1R5xzKl7kjdHuJsTunlhfqaIZUmjk9Uy7vnpsV41c=
X-Gm-Gg: AZFdTZdH89bC17mOcOP/JPhM7r/rKcpCyHbUUB1dTm6yDVQ4tSBNyQgLxd0n4LvzH9I
	weWPXeOMTnq4f/j0Ki/RfidSIDJgWlvnuyltO0yuWv1pUeEPloTSYMSW6v1EElXjnJ46jCTyKfp
	NV39nxu/Ca3Pcjg8dS6OhMvFPbfzKaDnAgTVqPETCmr+GdVAkF2Rd/yJCQfD1L8VMLl1jnZt3ZE
	TqYyYpabIo5hJHM7c7T7ps2G3cw2s+xu3gXN46SO5aBT4OJJx7SyWIaVC7IDIcc49MBj0zJ8ud9
	FOtIKGbLeYuOgkddlBA5iwh+fwyfQscDTsrpKPHUmygFowxnV7c9624OC8azBry+3u2Erq5dhPb
	N21Q3dAZ0Rldcq1rL/puEZk8fINJ04IumwShR7qap9QJujo/t37wpPgev7ESM7kLKbrGauQEYym
	xlF2jrjKXeJ6o3owU8rg4gfbyLFcdtBRtSE+CZqPCLoznFA0x/XMQya565H38cgNNTUCsdoDepN
	7sF8E+9z+An4rjnd14AuBgcNIn/cNM3gIS7NcG7IPR7JyBvmqz76pdJ2Lk8ml1BD6j6QxrbcTcB
	rdMS4m8o/gPxhqHs/ycXkafSp2YLHRJoophntvyEnMuD43jHbrwvfztt56eBYDzURjFUcFJ67dl
	A
X-Received: by 2002:a05:600c:8287:b0:4bd:c7e5:e458 with SMTP id 5b1f17b1804b1-4bdc7e5e57dmr20519605e9.35.1797855343064;
        Mon, 21 Dec 2026 04:15:43 -0800 (PST)
Received: from [10.1.1.59] ([109.255.181.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm130454635e9.0.2026.12.21.04.15.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 04:15:41 -0800 (PST)
Message-ID: <87d888170d540764f8e64c5fa127b9190072a775.camel@linaro.org>
Subject: Re: [PATCH v3 3/4] mfd: sec: Add support for Samsung S2MPB02
From: =?ISO-8859-1?Q?Andr=E9?= Draszik <andre.draszik@linaro.org>
To: jiangtianyou189@gmail.com, krzk+dt@kernel.org, conor+dt@kernel.org, 
	lee@kernel.org, broonie@kernel.org, lgirdwood@gmail.com, robh@kernel.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-leds@vger.kernel.org, mfd@lists.linux.dev, 
	linux-samsung-soc@vger.kernel.org
Date: Mon, 21 Dec 2026 12:16:27 +0000
In-Reply-To: <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
References: <20261221-regulator-s2mpb02-v3-0-98160fd7eabf@gmail.com>
	 <20261221-regulator-s2mpb02-v3-3-98160fd7eabf@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1-4 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi,

On Mon, 2026-12-21 at 00:35 +0000, Jiang Tianyou via B4 Relay wrote:
> diff --git a/drivers/mfd/sec-irq.c b/drivers/mfd/sec-irq.c
> index 4286280..6f5d2ac 100644
> --- a/drivers/mfd/sec-irq.c
> +++ b/drivers/mfd/sec-irq.c
> @@ -487,6 +487,7 @@ struct regmap_irq_chip_data *sec_irq_init(struct sec_=
pmic_dev *sec_pmic)
> =C2=A0=09=09sec_irq_chip =3D &s5m8767_irq_chip;
> =C2=A0=09=09break;
> =C2=A0=09case S2DOS05:
> +=09case S2MPB02:
> =C2=A0=09=09return NULL;

are you sure you don't want interrupts?

Cheers,
A.
