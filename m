Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798251990;
	b=S9DngoIxWp6agAhXh5ZgbXoTqYnz73RVxIybzpkYrzz6NG30L2xWdzMexkr3XNuIpkQM
	 9n60vSUtIixBxOhfBuFArxOkfCSM7VchynCxNhcoRj3gmPIWVZoVHb+YPpzMdG0a23F5P
	 H3umvok8rDwJ/KhZbnmF+s54A1k9LjVSgyoJoww0xhnC8D7ONnJkB6YzP7MSCbUBpM0OH
	 hkUWZQsDng1xpUXxLOlXLcFPAurQQIMqElHl9g8kF3qQ8S84pndRZMxJ99OC31ivtYyyc
	 hgqQKN6PrE6eeO8wZ6bHmtOQwgqHDnXSuXQYSDEeN0GQZtvF2toM3vAHhMa3rVHKjng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798251990;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=RLr/TXFRAg46xrx9beJ9szasYIIIQGV0/syS45Z6wZw=;
	b=KntkVXkOycZcY/bUyUNnd9E91Y31n4iOcvE93QI65/donDD8iAT/vOZIvqRcgwDeAUxg
	 z968bGNM5IQ3J5kokaW2R9lmcwwLLXU904FnfO2M+SUXR+SFFnjHQqunYPLr1Uki7hebc
	 Ex3JQ6kxBtg7JdheI88137Z1ekPVj55Oq9g68J1ABEIDNOSNt07ao418o20DUNfHuueh4
	 my1BRWJdpWljCosxbUeTLtd9K4KXV/GHfyI8/SOt+UXEwYPWYj7XIrgJwy5pLj716IZAU
	 Q7KT5+BMTBSFuOYOjOLbxEkcjg/AHfxaWWAcHUhDeEzCkvnO5UK2bNws9XZSZ/bmaXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bw+7eTU0;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 0AB75606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 02:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB75606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bw+7eTU0
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38d03109f4cso2009780eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798251989; x=1798856789; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RLr/TXFRAg46xrx9beJ9szasYIIIQGV0/syS45Z6wZw=;
        b=bw+7eTU0X3IotRWrItyZu3lORKDuyBoAbQjve7opkXjBVDnGiz28FOPMSjSgnV9TKu
         ytgoK0FGP33aRYwdijcZwGVZrBnp16MqBuHIWdCzRzJ/LooHallR3U6QH8uE/7C2Zv6B
         2apCF8CvrxpvXjatoE2qycZpLf1L5x3g2eUg352YeVMMYcak85AWq1KNOQuqPOy77uyn
         v6Kb5i5CU/5kM9SoQAAQoEhNogE4Hx1Ym7QVstuI0SlEr1PD1fss25fJkMtTRbSlNrIf
         M9EhqD+/um5YArA/1QLMahA4YfVbgdye0sZgQonCTIFfIgQ/tnAVI0ZlHw2+uRbplc8P
         8PWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798251989; x=1798856789;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RLr/TXFRAg46xrx9beJ9szasYIIIQGV0/syS45Z6wZw=;
        b=B4IzjlMrVJgk6UcGyZOzXgp/TaOD5g/yK8Zfv7kqE6oNBH2kIz0V8f60qM34fLNzPO
         XiLqGbNSIxbTSBLk26Ntr6N1V0sBeiXkvodQdo6d2KD7ch6yj0wjoEwHPoslamWU6HJV
         Bk45e3X1+Am2bOl7VHEzZzPkIdFpZdEkJMujRb+iPA94f1hpu+rci+3251f7mKGc3eVL
         uVa2KB/PamdWLXBYfDM4stby9+n7KCmJtPlTjdxv4DUQ1ZCMBKRv7DyUjyU6cj2AYcP+
         m3X8zXjHv5M5z69KI3cQQAOImwiWQWwWCEh4fqyGZfQUKwPGL6XxYYB9x6RXHURBgzy6
         Xbvg==
X-Forwarded-Encrypted: i=1; AL+hErHCueyT+5rmPvqgMOUKnSJtHOtG6sVVJT6sr3HnlQ2HmHhp+UQt3ZeZB69l0jVpe68vPcEMOs42g+Ozx90=@vger.kernel.org
X-Gm-Message-State: AB4q+uFUSzevlEu7W1B3/3wjBDovheXiCWN+xmvx+R3kZBLFY49l0kul
	WXae1cr9LsBKVZfgVcVoGwwlIu8xUL66xc4hFqGWyDM0PkS48ujmIKlo
X-Gm-Gg: AZFdTZdcx/TsDcFefKoYTsbkiidsUjTcYAkiAa1cvEPS+GUjK7gNavT6vwCDm+nBFrk
	BaM9x2DUR8EM/wtxRE5OQgIeL+HFaXP//BIcffp5sdxLKsvCv4sJgg9udDz0ImwKhu+uJkSf3aJ
	clckHOdtx01EdVpzq9Isckn3/9+v6p35TNlcgOGBuLwghsve/mJDIMXIJZP7rv0cuuwxqwfbxIF
	f2tMjfWMF1qNR7L6KVfXp0UUqyAxcvcBVk+oM56Xlotexin34K0GdPFNoc3WzdI0EUU1MlBgWWo
	WHubUuvTOhW01v551Z1eT8bf6fMNe3o9vHdApLgvynWbSTlN7mceQ6Ea3fV8DNFgYTWJGsYgRYB
	b/G/6/RUK5TK33WxLECyiqd0kvswct5H+CJYVmEzMEB4eFM5dQ/CZqS1xNuMPtDRtPVTlGgmVcV
	JQRwUYfARM0Sa8j3tTQJ5krjDftZ266x6IqDGFYvEYNYl8kwluqOJVvJ6GKT0OZMC3m7uSq2jXy
	+jnUAIaDExRmYR29lK29MGkK/6rGibSUVrHRRa/kABLAxvhgU6M5TPBr332Qr8Pxt1cG+7Zk3GD
	VfmbPQk8Q42bylgZyZwA6DYc77036fZBNVGtjYpL8B5kTWfWiXosE30InxVgLDHPf3o955cqb5H
	4uqS2GkjKpj6CemPgSLAF3p8yryZ8xBgkbG8=
X-Received: by 2002:a05:7300:507:b0:38a:cbdb:3693 with SMTP id 5a478bee46e88-38b277f5350mr20497752eec.27.1798251989025;
        Fri, 25 Dec 2026 18:26:29 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d217346eesm19817085eec.2.2026.12.25.18.26.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:26:28 -0800 (PST)
Date: Fri, 25 Dec 2026 18:26:27 -0800
Message-ID: <2a493ecb28f462f4d8e7e9bb2e0ca192@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Uwe Kleine-König <u.kleine-koenig@baylibre.com>,
	Oleh Kuzhylnyi <kuzhylol@gmail.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 1/5] dt-bindings: input: touchscreen: hynitron,cst816x: axes and panel
In-Reply-To: <614a8ac3f9e568d6ccf4787f48b894ba8ce4b584.1791233147.git.daniel@makrotopia.org>
References: <cover.1791233147.git.daniel@makrotopia.org> <614a8ac3f9e568d6ccf4787f48b894ba8ce4b584.1791233147.git.daniel@makrotopia.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Daniel,

On Mon, Oct 05, 2026 at 10:11:10PM +0100, Daniel Golle wrote:
> The chip hands out coordinates in its own frame and knows nothing of
> the panel it is glued to, so how it is oriented against that panel,
> which coordinate range the assembly reports and how noisy it is are
> properties of the board. Reference touchscreen.yaml and let its
> properties through, among them the 'panel' phandle naming the panel a
> controller is mounted on, which asks for the two to be power sequenced
> together.
>
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>

This has been superseded by commit 79f177c3de04 ("dt-bindings: input:
touchscreen: hynitron,cst816x: Reference touchscreen.yaml"), which
already references touchscreen.yaml and switches to
unevaluatedProperties.

Thanks.

-- 
Dmitry
