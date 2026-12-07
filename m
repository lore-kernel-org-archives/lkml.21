Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617289;
	b=ZRfRDhMyWAwIMO1J77VweWxx/jL7CiWZsfusL3UctXfzS41yk/SNrjc7Edn14l3RXEed
	 hwtZPqjUwTXgMGrjHgtg43sRCM+22g+XFt44xZwVnEBy211VMu1scTLAp7++SiaeB/zMD
	 JHCZkLqwkjp5sLfFfVWdxwA5pezOprfYODZRbfBv0xb0i6H+dhD7wXP/2ps5TgKyzH+6g
	 QxyGIgnETuoOHk5E2D1Nm9m8VAhjexgoBLKS0Ku6D0XB1s53N/RCpdUH1Rwu+0y+5wvzo
	 JZ/6CckSYfzBpEqEvPa0qBReah7u48J3ZWTpFdLka1uf4aLb+gpbV9OTVAIwedDKUUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617289;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=OR1NBEYY6cNC1UZDT9Y9Dt/mUcscXQRnqn+vb6cqyfs=;
	b=kfFFIK/LtaQ5+zAPbdvJYM9u422K8vg1rWYSvCh27zOSy2vLxfV0NAvX+Hk9XsAP4C/M
	 BtyVA0uM95h7pPdI92nMHvGnoKL0VhyemKIficfY4zXF3gTMV7yqoD0Umewr30c/Bnqg1
	 2XuN57c66YoT+0ektCne7PIVL1isKwthX4q+pOcc3YoHUgykQGjsKc2ZUqEwtwOtJJTS6
	 /ScNvjdDrqu03SY0nomJOhQI4MdSczBs227gK7zimT/1I9/sl0z1e1ZcDxeA3RwxvqN/q
	 DkwpUAQBmJdl2VWLjaohqxiYFFN4pTsKtAKb9VseuXts5LLZfq63M2Zw6oqO6rMfHAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dG3MLD0A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E4E606A31D;
	Mon,  7 Dec 2026 04:21:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dG3MLD0A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F18741F0093B;
	Mon,  7 Dec 2026 04:21:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796617288;
	bh=OR1NBEYY6cNC1UZDT9Y9Dt/mUcscXQRnqn+vb6cqyfs=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=dG3MLD0A777JyNQ0J8YY5D68/4YIisIXMVUNYu9mLnkp+occfGjkZs4+uaff1yW7X
	 fhK8tUWvygGiWeSDsTRORhThI9JMwcgZXswLIqNOoj/j2pvlLMGa3SuoyOs98MZ0KT
	 YmCOvuM/s1O6BSnLSH3ISh5ryxIL51BdZensuvAbVjPjl7Wy/LHWM9IWQ5q1UAZKwb
	 BzpmtbnHqHXKJ6T+F2avWNmxuM/wldRBpUNaavKHiJFXhHuk0WTnM8w3GfzdmGa0+U
	 Dko2s0esvQ8pIbzrj29/jPKcdNZHYZBekDrztEzhbUIHtzuG8PITQv09l4FCFUN4v3
	 EMoWI0glLed8Q==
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
Subject: Re: [PATCH v3 1/3] dt-bindings: vendor-prefixes: Add Mekotronics
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ricardo Pardini <ricardo@pardini.net>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>
In-Reply-To: <20261205-rk3588-mekotronics-r58x-pro-v3-1-1cef1cdf1e13@pardini.net>
References: <20261205-rk3588-mekotronics-r58x-pro-v3-0-1cef1cdf1e13@pardini.net>
 <20261205-rk3588-mekotronics-r58x-pro-v3-1-1cef1cdf1e13@pardini.net>
Date: Mon, 07 Dec 2026 05:21:25 +0100
Message-Id: <179661728526.531324.2417971137323626573.b4-reply@b4>
X-Mailer: b4 0.17-dev

On 2026-12-05 19:47 +0100, Ricardo Pardini wrote:
> Mekotronics is a Chinese manufacturer of industrial mini PCs and
> single board computers based on Rockchip SoCs.
> 
> Link: https://www.mekotronics.com
> Signed-off-by: Ricardo Pardini <ricardo@pardini.net>
> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof

-- 
Krzysztof Kozlowski <krzk@kernel.org>
