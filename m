Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797313776;
	b=0VFXtt79NPPibo5D0lPLxxp24M4Q5qKzymrFsgZHs8UbAfl1a5vhpj1Qs/dHSnw7S1aj
	 RD/s+8R+JFEwz+wjxpr7fyxngYmX0XUv+WylFKhdw13JDQjPjs2TlUgymqA86TdiW3vmn
	 flotWf1pdMtNaj++EJVDoP8IUQhQ7XNlSIWePXSPzSCDvS4a7VDb/lvPLk/rAWbdmfeNL
	 CXrRwo8R4EP8Ot/wVYV9K6WcEKKl91iIAtBXznIjyXn5C/52mGLXOUDsaDVoTlSyCYeoR
	 +1KiJn+jSwBGjRRMompILGaAa43iSitykNfhFDFLTRRcQvkXvQfbEkGjBoUA26LgQ0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797313776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=I5ACt+TxEHC4LANHWilpk74RVJaQXsgOYrYaO/85z5E=;
	b=soWvhAzJLTxnK81SMnBOicXKDY57OBrhvvjIrmD9Q/hEqq4lKTX+Z4awBs8L4TAadj3/
	 tGJCh3PUsSr6Apiky96k53c1ovF73ctNLaOmGSJO4KkvHVVDo8VRmiM3hX9dcaYCbAX10
	 noPzqmWT8yoajZNN8u/joPe4gLmpAE710cfZaktI745Sih01BqC97UmDnKLBswE/bfPk9
	 5cf4C49ltyoSTGJaM0nat9N7aM4gYaf84HjIhyrhkaUdR8gkK2hdDY8vbopxeLIxcfggj
	 7uGVQ0ohmxbiJaO2DawWSu3sVQIIOIPd2mRacjmrj7ibr8HkKKGVe+8IPUFglLeW+rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xeTjHvBW;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A421D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 05:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A421D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xeTjHvBW
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f4b1592265so2386055ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 21:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797313775; x=1797918575; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I5ACt+TxEHC4LANHWilpk74RVJaQXsgOYrYaO/85z5E=;
        b=xeTjHvBWA8Rpra7ZYTCvzHSHaqaT3Mx40PEjfLdZHKcMoHzdlEGYdoRE0TuPohJpc5
         6UEaxwS0Buu3gzuJO5aBR6YxFFLTqoKskof6sJFs5uqIZhU3XTvobHKdmmox93uWxkZc
         dPqd2LUTV9iaYYIECnf1JI4eFVPfuZI1JviCY0CxDhEYpZ4Tsx4unSmPzUDgZnLM0UQn
         XAPeELf3wZIYFhY8RuB6rzkbELcU1DMD0y3iFKmxL8LM46BFBfDnE3kRXA+2O/nxeNwx
         VQM6JB8Lo1ZZhHuspuYVsPbz1WumH2xjZIwvBsrBGpou3RDdpwMrTmbBXGYccP7t5e1X
         9zTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797313775; x=1797918575;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I5ACt+TxEHC4LANHWilpk74RVJaQXsgOYrYaO/85z5E=;
        b=z70zuYFEwl6h/wd+OkH4jTUbjRtQ33vj13Um5VvQJ1mb3jLuSGkrStJClV6ljrZ/P+
         JwREnemZ/jC8Lt9LbW9MSx1s11+bdRxmnJmnlwJ1ky4v49vSEaUeJGRPCJ4w4yKZW05H
         5czANGKBc1Jy1jhJrsCWXkkF0y9qO+WK+1KDr8hfNKb9K4moobrAhP4ZsASIyKZqFPAe
         FkCKdu6xZgnfUN1d/HL9OPoIrjCipL5V976NlENwXhCPx4ivubyCsY5/V1UeCqPe7nym
         nCqNHVCdUMhu7TB/Lhpg3RPOqbaVVqSuU+Gjy4EBeuMpeswQQCYF/C1bjorM+zyXEMpm
         0/Tg==
X-Forwarded-Encrypted: i=1; AL+hErGRtynRVqgVQiLnmHc+ZQdayW0suMT5vpIzBj97m4W0x/7perN2mXznu7+oFKTpoHHPShUJRvwkIicbJ4E=@vger.kernel.org
X-Gm-Message-State: AB4q+uH/fVTgpygEhVob3k99fw0nzlYCSawGtYwahXu+2nLFHWFXW0wd
	yW/3G2A9DLOkK2vbE465UxUYBh2zL5va2kIJfey2TLzdc79XSiZx/cTK
X-Gm-Gg: AZFdTZd296HdGhpJlFQZEq6AZyZPOZydjzHvmd5VnD5lrT2BD+zpMMCk6ptqv/kTn0L
	Qky6/miXTHA4ErpEgnWjtdhntN/rrhsa6SuHCwdvaDEj2Dv0KWd8cdgysS4TbLV+6DOe1Au0d5+
	ELSGLPEqLonolsjKhlYT4oEjKxRuduLcSZkAofplYYYwTYafwFnKUi7PHYV67eRzdRkBmEWcb2t
	cmrqzn/XyendURSE/dqK1GUg/UtCYmbB7QnzfY2aGpxi4t8XsrzGvvFA2M3c2/bBvc2+ZZe6JFc
	Jl3jqgt6a6EGDC04bAECwz/z7KyRDEL0aw9fkH0+rI4+ik/jd6X/52D/yugwbLxEPBHHJwbztfp
	bAdLriLlll2VxuBB6ZOIqpMVwFqnM47txMJYZ9nlorXMqpHfMJAiXvVoQztnGTSnLfqKtCwY+aa
	vYUSH5UdWN1Pt2B5GQtWg2VinvH4UWG23lbOxW7jG0Ep2fN0/IWtIyft0UjrPe4UX9zdAS+PU3g
	syN27k294QJ85d6QWRBo3H4oSO5ann6mybemiDSGSn8VrBcOUlIpXClul7WthG/DlAjc/SjrXhV
	xsDqMytJUqpQsOYADFXQwVyC+8i8gShdMB9RZbKdn95TR3v2BrWdj10Yx/E22NvU8ISrT6AVuVE
	e2hz4b1GVnv2CWyYuus7/ad3W2rmvdMQ=
X-Received: by 2002:a17:903:2b04:b0:2f0:6055:33e8 with SMTP id d9443c01a7336-2f5047b977dmr7823435ad.64.1797313774836;
        Mon, 14 Dec 2026 21:49:34 -0800 (PST)
Received: from [172.19.1.47] (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509ce8f6esm6623755ad.68.2026.12.14.21.49.30
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 21:49:34 -0800 (PST)
Message-ID: <3b4d3edb-c57f-4ac0-a4ca-76e163b05fbe@gmail.com>
Date: Tue, 15 Dec 2026 13:49:29 +0800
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
Subject: Re: [PATCH v4 2/2] arm64: dts: nuvoton: ma35d1: Drop HXT clock output
 name
To: Miquel Raynal <miquel.raynal@bootlin.com>,
 Jacky Huang <ychuang3@nuvoton.com>, Shan-Chun Hung <schung@nuvoton.com>,
 Andrew Jeffery <andrew@codeconstruct.com.au>,
 Avi Fishman <avifishman70@gmail.com>, Tomer Maimon <tmaimon77@gmail.com>,
 Tali Perry <tali.perry1@gmail.com>, Patrick Venture <venture@google.com>,
 Nancy Yuen <yuenn@google.com>, Benjamin Fair <benjaminfair@google.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Steam Lin <STLin2@winbond.com>, linux-arm-kernel@lists.infradead.org,
 openbmc@lists.ozlabs.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
References: <20261210-perso-ma35d1-upstream-dts-v4-0-67e778368c77@bootlin.com>
 <20261210-perso-ma35d1-upstream-dts-v4-2-67e778368c77@bootlin.com>
Content-Language: en-US
From: Jacky Huang <ychuang570808@gmail.com>
In-Reply-To: <20261210-perso-ma35d1-upstream-dts-v4-2-67e778368c77@bootlin.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


> The clock-output-names property is not useful since there is only one
> output clock, and the naming of that clock would already be clock-hxt
> after the node name if we were not providing that property (so very
> similar). Just drop it.
>
> Clean this name so that both HXT and LXT are defined in a similar
> fashion (since from a description point of view they are identical).
>
> Another solution could have been to rename it "hxt", which would have
> been more aligned with the other clock names. Sashiko complained that
> this could break DT compatibility with an -EEXIST error because of
> the colliding names.
>
> Signed-off-by: Miquel Raynal <miquel.raynal@bootlin.com>
> ---
>   arch/arm64/boot/dts/nuvoton/ma35d1-iot-512m.dts | 1 -
>   arch/arm64/boot/dts/nuvoton/ma35d1-som-256m.dts | 1 -
>   2 files changed, 2 deletions(-)

Reviewed-by: Jacky Huang <ychuang3@nuvoton.com>

Best regard,
Jacky Huang

