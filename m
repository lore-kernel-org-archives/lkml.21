Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796289879;
	b=lAJF+nlHYvOqKCGeDE/sQPniOpyPUa0wD20dSbpHAciSt/yD73XUMHc1fY6oJRC8owtq
	 xbJpVp18vzeasK8FvSUE9XPdvsL32hA8M1oLOo/Je2SXQ+ua2EFljgJF4pYpA1I+Fc+7C
	 TP8t9JgaruWovwHqY2Mj/uyMnUP2z401t1abqTupz0OzbhP44hUuT7pKpLHJ+pDutf1jh
	 6tfI61O+r0NBhkC76pyN7qZctVMQaWgBBlkkCexkkRkXPEKjFOeV59S3he4E9rnUH8WWW
	 rIqdstPhLyvjW95u14mCi0X3+ByYRiXqujo3XkjWFTk/emjh2U3Lgcv0fpEzI0PVfsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796289879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=D6WxORlu+CGIdOB2+C2VL4q9pSXBkmiLLiC/rnM+rvM=;
	b=uXgSYv/IrUVSHGSsFemtff5F5KuxE9hzXvrRmKkD+tb+7JcWfWUhQEkLKVjfcTiAWIpA
	 ui1jfHZrsW9jTAXt6MeGPRBZE3ibQ9WVScQKg5qLhxg5woqONpXqMIxASRpjh5oN0Z4IN
	 6eSl5Z9GNcO/y5ljr1sZBqRPLL8y9sVdR7249aKq2YkoP0tAFqRcTkClEWcpDM4du+JeA
	 AfNEAgC1jHp1ONuEiFbo3iyosei5lvDJ2KF0D8RDKq2kVQmWU5+xuVUKSxqjSHL6BzRCI
	 eFmgsAn+o4jeIt53VJ6DI5Fes1NUNMC7A5NlObd5l4cWmm7Ea3lir2W1PhkNg4MzXHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dGkSorXP;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F53B606A334
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 09:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F53B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=dGkSorXP
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c50e26763a4so1455631266b.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 01:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796289876; x=1796894676; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D6WxORlu+CGIdOB2+C2VL4q9pSXBkmiLLiC/rnM+rvM=;
        b=dGkSorXPDNHzitzd/39xHg2Uhdi21nd4HfPPlFXDk/I4ZyNk6G1z73rugK+WUjQt3D
         ikRc5WzCRoeYfHrYYvmtD0uUh9Mo7kE7WxbowvLWbudeyXS8ivl3yFmAQAaxBDhmvmLt
         XUQk/hxAH2r93o1uQ81FZAkwwX77xxLQ6ilOkyxzNylWWD+CGZygmqarSbvuv5+g5PL1
         I9lvZ3tPyLSwKr9rdkPgVBMGte9sdRKu/6YAMvPivjm/9FaSl4/Nd7RMdGEGPKl/JP3D
         VJXc+PwgpunEjhxG8mM7PPYuKx/6zMAoRJHYD3cIPDDc4gSPHEGlPKd6n72Tsq2xRXIM
         FtKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796289876; x=1796894676;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=D6WxORlu+CGIdOB2+C2VL4q9pSXBkmiLLiC/rnM+rvM=;
        b=mjejaCnfXilcwzHZILUKJa4c7wNAHteZPeWrlZfsRhdFCEbg1eT9IFUrcs65rFaPpi
         MsLYG2qCNTYmI2/V2BKYzs7TOWTOxV+YxSKOZ1q8jv/2DruVit/LRDveauSGarMfdoTd
         oM4D3RMKsjrccjIx5ItDK5HdmvoznluqErdFp4vCrrAOry3abgNZ36tMbK7VXqeDXNpQ
         56OOtGaqjOg6pUv67qNuFaLchQwzGt2+RIehsPuBCYNcpYS3JG5qVchDLuUMCglOdrbU
         /gGzjXSXS7RmjcOzW9/RmCaMNdwDk+dfBdT5BJJCMt/gFwBNGqvOIllCCClIye6oWgGZ
         4fGQ==
X-Forwarded-Encrypted: i=1; AL+hErFoPnu/RjkI1/Nq9WwSjGwNnOakK1Y5zUp6+cEUeQFmIE3UjvC5u9GoAr0QXNn1454HIY2BCvjztx9QwHg=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Yn4onXkUm+ZN10IoC7sJ36J+Gts7Dv3BCJrBn94z9pH31XdCb
	qelx1wCa4DF43v3euqWyAGy5GWF3Yd/vN9NQGbcPLIxh7dHPdsKcGssxPGAj++1QlHw=
X-Gm-Gg: AZFdTZdsq+I0Pzl+TJZSCuuuwHCAAkmFi53y+TS7j6pqCV3F4a6k132VP6ptBzkhv3E
	1UavX8C/UDYOS9lC4DZFKvSwc0Dajf0aY3zgywGsMW05UPK6OgeVBXnzBB/hlheIm8iSxIbPNqI
	9yryViI05DBiPGqy1NnVxwQy55Qqn9fXONf+si7suGSoW7PNkZ1rtH7WoPMDod5arO7QPaj7+W1
	z/B+Fn3gwg3BPBTd7iMNmG7nJhXQZE5JMxH0yub8G03ZA/jxPqxcWarFOjrufVqSOrLjxkQvT72
	r6BjFAAc0A34SOdN4NNFJvRYN9bq7Wvv3d3rDNU9MyF/Mr8x8NE2jXfyLgrGuc1fsOPYgAUy0Cb
	WgmBgZoYeVEgj6RlT865lOVbu8qGN5FhFZYeqLLeLsh+IMVyxBwRVcZbA2Cbw+yfeKnW+5Qld5A
	SJ2Wuutq1Ts/fN4SnR4SYkmdz8wiQ80bgl1sMz0oYZZV/9ky5Lr3xmcsy4SiLxXkF06FiqXlH6v
	UDuaf8AttwfRB3arqhnuScBc6aw1VCXN6nluM6bn+IHWExYMqS+M+APkoAaSriOYTaxKT1IBVkk
	CL5ahsucQfiyVz5iB7VvepR/5svGmFpnrdETT2ExQWSc9HL9
X-Received: by 2002:a17:907:d8f:b0:c52:4f3a:bb15 with SMTP id a640c23a62f3a-c524f3abf8emr60257366b.19.1796289876676;
        Thu, 03 Dec 2026 01:24:36 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5248eebe17sm53033666b.74.2026.12.03.01.24.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 01:24:36 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
To: Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Jiebing Chen <jiebing.chen@amlogic.com>
Cc: linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org, 
 jian.xu@amlogic.com, shuai.li@amlogic.com, zhe.wang@amlogic.com, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
In-Reply-To: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
References: <20261201-audio_drvier-v9-0-cab2614f3807@amlogic.com>
Subject: Re: [PATCH v9 0/2] Add Amlogic S4 audio clock controller support.
Message-Id: <179628987325.3767986.4052177753363299532.b4-ty@b4>
Date: Thu, 03 Dec 2026 10:24:33 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=303; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=AKNfx16hXc5eXnomkHvLi7OtoqRNCeu7/aeXLmGLoLQ=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmCpsGZVaqTLnDvffFgvT2ralUhB8PCu0+vOZnE3t/WO
 S3/j9H9jlIWBjEuBlkxRZYa7mrxd5JaX2ZN17kNM4eVCWQIAxenAEwk243hf4lHdfFdU38Nk9yn
 1zoKNws93sIhWKpucyo0Ja34X0WNNCPD5t9/T3AZfHzClbf1nrAZ97kDV3yqxYyvL9F3exAlXXG
 SHQA=
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

Applied to clk/linux.git (clk-amlogic), thanks!

[1/2] clk: meson: axg_audio: add S4 support
      https://git.kernel.org/clk/linux/c/3b9e50f9b381
[2/2] dt-bindings: clock: meson: Add audio power domain for S4 soc
      https://git.kernel.org/clk/linux/c/1012408f2833

Best regards,
--
Jerome

