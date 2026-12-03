Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311872;
	b=Bj6BABkAos2vuFZH2Jlvc6t31c0K2fBIR/0olZxMBdqjPrfV8WtzbGk7aaeaUdzD1kkG
	 sbGrX4Ql54+vRZeka24EHtMRjGheRIL4ERIgms4rsZHONd2PNH1NR9Cso3mOHho+dknSd
	 1eBSh+ELVFYGY1oRwLIt+ihVh+17ghS7mcVrDnYCQTcdgxWbJ5fMdFdv7uDgy3/2qYY6T
	 CBJvPg1y7wj2qyaF/Yz0Tbk1COMLZOks1XF6V49IeWdTO12JRNwdovOylHwV6/aFsBHBV
	 hAMXYkHi7rOCAjnslc09t3uG5FTbqcXjroON3YeURntlaLkY1wW97Uc8tKHp7QUnHXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=X7y10kKK5avppYK4gZb5omdkCit1VOX/sKNyz8cJ4k0=;
	b=ahjf9Cf5pT7WPw5+Sl4HVcSA6P+NvVqL1PJYyGJP8zQJfmdl0koL4Fsb0lgtpDc4xCzg
	 tfYMJ8IUo+yNdo5hws6E2IWZIRx2Tm2hyDNt8ob/jbXLW38/1nyoTBpj5P2bztEaA3zHb
	 d6cAgzFC+Lv3YwizIicbL7MnSLZ3szOAKkqH+wOiWhWUikcP2e7/L1AYtvko7yvZhDeI+
	 j2a0jKcH3yzxJOLwJPervmVVby6HsXPiBgVbK3Gv7eLJjuGhTMN4E2KWu7SndtTrYk+8Z
	 /rRX8PhIjtlduNKmzGoJsNyveRRmw24s0MHQ0cb2k1h9eTUDRxzBXAFK4z42alzDjRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LFTpYeQ+;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4171606A338
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 15:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4171606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=LFTpYeQ+
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-490d59c3edaso772753f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 07:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796311870; x=1796916670; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X7y10kKK5avppYK4gZb5omdkCit1VOX/sKNyz8cJ4k0=;
        b=LFTpYeQ+eNnTh/kd4mTncRzuekT5oCrt/3hO4CFcLNegd456Adin31o3DaRJYJ6ZBb
         /5rbhY7Tr7Tl7vDSVAyF16DVpQxQE2jENAai7Udko43Nqv/SMNKNJxuBrEklr772dZhr
         U9MNiwSjG8PFZCV/6cfkv0gjgbFWHwcq7NUgIc1urvOgPT6HnnUYNFBJUve6EGfKGcnF
         xllVGKcZAtvGR/pC25k4gl5mPSebJxwtGJbsNckcyNQ0eqYc7h84GTYBRJJSoaPAfz5E
         2VeluBzk6oPlKKPYxUK24Jj5CMBCaikdG5qylw8YKnxgcPI7rhs/zhZaFg6/Tvrveb+c
         wTbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796311870; x=1796916670;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X7y10kKK5avppYK4gZb5omdkCit1VOX/sKNyz8cJ4k0=;
        b=WMgiVEaig6ISaxRA4K64Z8HZo8vCQGEeOZCyIBBu4DqVgHHkjh1vffhbwjH2yydknr
         YH5kf64FCJuvsWWi2/AGe6CwvtQOWOaBH4VAwqFD/uSs1842z5Nu9++dXjfhYcyYFJex
         tSqrsqDbSo3t5eem3kzjHearFJ2L5EAUT1c1Z9TbWgmL2ILM2brN9bMJdUNfg+fF4kYF
         4NN9PFIol5VdyHQ7nb4Glq1Ih0R/64JqhwjwK07xMVDOuzkBQiF7naElr4fYnT6e2rA5
         KroDVVZVluFqFIx3v1iKlhHAVUxgdnz+BfeFC3uoQ0Xf+XrNoCjlwJO6H4qrnNkhIA7w
         4kNg==
X-Forwarded-Encrypted: i=1; AL+hErG/4//QI9q7zwE0kXtODQk3SJb+0YN1+etNxKZMvAOscbM4fbtORxbWwdEk9uV/RvYiRFVUglFQUZHKmSw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8q4JWyyG8bpzd89t65XtKUHogBbDPCp7CiuECETR6eNIPM1dSs
	iYYfJmoskXsTezRXmxtAzksLL8xc+PDRS4fyKiOeyn3Y86aU9iKkvD2e96irlHo6DWo=
X-Gm-Gg: AZFdTZf5H3qpc6BoUl5NaDoiqJhRkwidk5SfiuPz23yUcRSBYt7Sxf8yawZfv+4ASOU
	/UjHt/CgbN8AQAy3GwahtVhmUBZM5G8m8DG8G8X5e0s/mVAV27rE0jKWkZ7hUWIPLkd5C5ApVsH
	p8gnW2DrgLSSn0FEw9+Daiyvu4EHCz/sjwZHfQeRuoUoc3JPZC69MbEwclDH50UuhPKhvo1uQjn
	uw3z84RjScoxmHyuPEDNHmKi5ElPrNnoa7PUdGvnqyrXarD/3FmaoRmiHQjB+S10HndjOJS27nW
	YISbsgQtwv06IqsVe/gJ++FOClc0UmTPatA2z/TqndoULWYFqnWWWJGXBxngMaXIAxFcIJSsVEM
	bzjlU6blviZYmUcsqlBL39utOgNFl5tN8llJnEni081CBBPxPg7pBPSK/4Wo2/Q9LS80wU+5JYN
	k6o8IgN+bzCYmIo/MQiS0H26jjUjnOsV6xmFT4BQox2E/De6Sv9/r8qgUA/2dBqEQ+sB8fsNUe9
	SUnhMAPSdI/OP54dE4ioE0gNBiBGstUyZiPTbXW2MwHZNnprcz9/UjyTc4/VYqAQgKqe5vynahF
	GXFAbZh9vJZTzK3jOm/NCW5ko8ZKoty3wN2+eDp99pgDzPeruQ==
X-Received: by 2002:a05:6000:1446:b0:4ce:6b61:1405 with SMTP id ffacd0b85a97d-4cf4461487cmr5608940f8f.1.1796311870089;
        Thu, 03 Dec 2026 07:31:10 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm97527832f8f.14.2026.12.03.07.31.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:31:09 -0800 (PST)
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
Subject: Re: [PATCH RFC RFT v3 04/13] clk: meson: axg: Model the PLL
 pre-divider as a divider clock
From: Jerome Brunet <jbrunet@baylibre.com>
To: Jian Hu <jian.hu@amlogic.com>
Cc: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jerome Brunet <jbrunet@baylibre.com>, Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Carlo Caione <ccaione@baylibre.com>, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org
In-Reply-To: <20261201-meson_refactor_n-v3-4-f85a4460fd80@amlogic.com>
References: <20261201-meson_refactor_n-v3-0-f85a4460fd80@amlogic.com>
 <20261201-meson_refactor_n-v3-4-f85a4460fd80@amlogic.com>
Date: Thu, 03 Dec 2026 16:31:04 +0100
Message-Id: <179631186463.3767986.3442138496590879190.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=422; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=QoltHJlAZ6oI7PsJJGXKPstQD4D6TdGAHNVz5elaNNw=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmC3VY//ER7DnekLzhXpby7YvbW5ktt02bmzS9+06xQt
 bJQQX1eRykLgxgXg6yYIksNd7X4O0mtL7Om69yGmcPKBDKEgYtTACaytprhf1Vc47+jq/xVP+zf
 ZLHsyLQ/053Ucm+Izanesl6PMbfnx19Ghv+93/WFH1aray+K5N2R8SrBurtZbNeMeVsOuS1/nnV
 pBTsA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

> The pre-divider is currently described by a dedicated n parameter,
> although it is a plain divider between the input clock and the DCO.
> 
> Model it as a regular divider clock and make it the parent of the DCO.
> 
> The GP1 PLL table lists contiguous multipliers, describe it with a
> pll_mult_range instead of a table.

Fix the description

Reviewed-by: Jerome Brunet <jbrunet@baylibre.com>

-- 
Jerome

