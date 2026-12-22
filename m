Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938616;
	b=2coyu6/+bZba7exRqYgD6FnJeLfTN95ZVNMsBGfYI/5Vgdt8LfWNnbiVxZoQiQCiwxzU
	 nLAsFvLSIdiCAw/D6ibIfBzgdUIE27Kr6V4tkfMLKfpVLiSnbjCDUiUh3zj25LSyuWL5t
	 oh98dz0rj8iGN4MUqX6BD+gMtXzd8JEq4qjp9QDEv8scYzuA2AykkQLYqEL6uKlWqZg8b
	 7pKZtCa/OvTmdUiZI6aehT2qHvbz0baOwmTvTLG7w0TiBTJChsiKcYzkIzfpE6h0a0WxB
	 gjv0IDZODUB0jgBBhwzd2JQMdRHq77Oau98qe8KCaUEVTPC0KGvYOwhSz4Wn22gqndA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938616;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=y6Wh/8pWpXE2telZGUjYShcusWa9b6Qnk9XbfRp6e7I=;
	b=pv5GLDA9jHMYLdYUmuTV0rTSiIsQodL/Pr5lWOn+/AI1I/rfCG0dPlySp+6UnUIECZTJ
	 Sfa42pJFe3sQqjr4BQYIIIhkln4wHCPMutlNmINcHA77KH9oqeqDAWt3w/WbWdR97dZ9G
	 DMVdFTG32IPhRtH6S8ol1WzeEnM+s/sp2B7hi6ynCBIJLzcqEQuStPIOejf17ZqhdaZUw
	 V3trTcda6s2aUgjfKHb/L1auwVYWGPVJnn3UuyxSdFqd8tFmWvKGuhqQpl7JV2Wfza6sy
	 TslNcxAUw7i66wnVOV03XCrTmiSUEOFKwkc5iMGY3hDpY4TUhFJH9acuhbJ1M+qPNDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="i/aFK1nv";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1D26606A31A;
	Tue, 22 Dec 2026 11:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i/aFK1nv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CDD861F000D9;
	Tue, 22 Dec 2026 11:23:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797938616;
	bh=y6Wh/8pWpXE2telZGUjYShcusWa9b6Qnk9XbfRp6e7I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i/aFK1nvdZyMYNYeAGrt8dUo9AESy3gqefZEytrOt5ti9OymUgfMuiD/6IyyB6ET1
	 qkMGGzjCBfgUE5hfEnM6eS2pSfI0RQdiacbXzrlECgSI2AtSmAorwT7o8pT/PB0pBt
	 z3OCaWGk6vgScHEJ7uXvcqJ7A2IbrcgJ7VXj1cwSbwu4MEM1iO/55GYfr3nYFMQPTt
	 9S1VLakqcjJ2BC8PCCqSlHWJTLWgiRdXiqiIXCig+egHjqXcZcxskivI7WYYjizew5
	 TK/FeBwuyyyzEGipNjiWIVNf6XRkCEaoDK/g88CQJMrXXvxIsdyWhcOBMYY2SJrL6c
	 1LMzeym4D2uYw==
Date: Tue, 22 Dec 2026 12:23:32 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Mayank Raut <msingh2127@gmail.com>
Cc: Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>, Heiner Kallweit <hkallweit1@gmail.com>, 
	linux-kernel@vger.kernel.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-amlogic@lists.infradead.org
Subject: Re: [PATCH v2 1/2] dt-bindings: interrupt-controller:
 amlogic,meson-gpio-intc: Add SC2
Message-ID: <20261222-lobster-of-glorious-drama-528bfb@quoll>
References: <20261222-sc2-irqchip-v2-0-7e272c4024ac@gmail.com>
 <20261222-sc2-irqchip-v2-1-7e272c4024ac@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261222-sc2-irqchip-v2-1-7e272c4024ac@gmail.com>

On Tue, Dec 22, 2026 at 09:07:38AM +0000, Mayank Raut wrote:
> Add a compatible for the GPIO interrupt controller of the Amlogic SC2
> (S905X4) SoC. It is S4-like with 87 GPIO lines.
> 
> Signed-off-by: Mayank Raut <msingh2127@gmail.com>
> ---
>  .../bindings/interrupt-controller/amlogic,meson-gpio-intc.yaml           | 1 +
>  1 file changed, 1 insertion(+)
> 

Do not attach (thread) your patchsets to some other threads (unrelated
or older versions). This buries them deep in the mailbox and might
interfere with applying entire sets. See also:
https://elixir.bootlin.com/linux/v6.16-rc2/source/Documentation/process/submitting-patches.rst#L830


Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

