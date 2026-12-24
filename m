Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106369;
	b=XVgVnIOzMFT4dnE0hoVb/+J2AsujtWWXajAo0Kmt49WgeE0dDAuTEyD1CH43EiOK9bsX
	 RZ/2e5Wl3Su+lgxPwtM8H35g/vyvWzzuIhRW+oAio8azm0RMm3UC/Y50MFRLwpZP+vNca
	 GuLaXw+cLGAZanuR1aTJmkBXLUMVkQ2uyvtnwAQZIi+ocQF5YxOtC+SJOlaM/QeEQxy3t
	 7FQZ1muKv1VqGzPu6Rw4yo2iyLKpbXPuT7qrg2cckQy0fEQBhwK3c2a4kSecAKBjLi6wV
	 FGAJUyeemIoRpOH+rU19UKFOKL+ZI4eAMRS6foAzvRi7QpqWhPx3uAAviTdLOrotoQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106369;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=c/nTh1Emxta15nBfLag+eKHwNqWQ6a27Hajw5C37r/s=;
	b=lS6xBIv9ih42FMzZIhZAGM4xNB2iziR7WkroHD1xQ+xcUSR77pxvpMHIPat7fW3QZHe4
	 K3mnKQCutM1qefmal9FyXKH3srsrVfQzwdKITH6ONE58HcB31F/4ufOFeozXBEIdD72nu
	 jXznKVDSSszMyr2dA4HLA3J3YTmZcSOWKUmTFTqIZK0UamiYu0OnrwMYqk/WWqMq1Lbtu
	 zrHtmC3aOU2NqJ7Tqay2SyrirbMvotPTCZ21zD5FlTL54OVJPQyCFWbRf9nxbplvLTn/r
	 8HvTyVC2RlnaX6VDUFlcU3NVkWt6tsfz48V6GPS0i7LY6lwLgSohNvWANhbFxQNGLxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqkyNJ91;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C76E8606A326;
	Thu, 24 Dec 2026 09:59:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nqkyNJ91
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F4AC1F000DB;
	Thu, 24 Dec 2026 09:59:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798106369;
	bh=c/nTh1Emxta15nBfLag+eKHwNqWQ6a27Hajw5C37r/s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nqkyNJ91zcS9UwMGG8YhpvddwAPnB0PSUjqao+uiyyfIhCOLfSwHUcksWP8M6Zvnz
	 K9tofUF46zfWdr5EDA7owczAEsI/qgY1v5PN8sCN8afbGYE+BUd+0p6CuvixLpteAW
	 aWh1ZPey9fl8WH1r+5Pr/m9BwMd9hbnoonwm9kuzZYrMeeuUhWkYuI+w3i6ouZ35uj
	 5vpeyEqd0wDw4mJdxK9fyhXnH0ug9gcKiC1eyU5ygWq4riJ/5Bg424uR1qnfmqRT8f
	 9ozwHr3cxEn2RQVCbrUkP+/G3uduYws3hd5qgC9G6JwKeFQmCJ0OOpgBE5ybx1S781
	 WcV9fFwlHsIiw==
Date: Thu, 24 Dec 2026 10:59:25 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Arthur Saylor <me@asailor.org>
Cc: conor+dt@kernel.org, andrew@lunn.ch, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
	krzk+dt@kernel.org, heiko@sntech.de, devicetree@vger.kernel.org, 
	shawn.lin@rock-chips.com, robh@kernel.org
Subject: Re: [PATCH v4 2/3] dt-bindings: arm: rockchip: Add NLnet XiGuaPi V3
Message-ID: <20261224-chubby-galago-of-foundation-d44de2@quoll>
References: <010001a2a64e9441-0bd207ee-6d99-4bad-8090-9d66c85ca223-000000@email.amazonses.com>
 <010001a2a64f5e48-bb5cc635-f63d-4f02-805d-a47402fd5e82-000000@email.amazonses.com>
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
In-Reply-To: <010001a2a64f5e48-bb5cc635-f63d-4f02-805d-a47402fd5e82-000000@email.amazonses.com>


On Thu, 24 Dec 2026 04:29:09 +0000, Arthur Saylor wrote:
> Document the compatible for the NLnet XiGuaPi V3, a board based on
> the Rockchip RK3568.
> 
> Signed-off-by: Arthur Saylor <me@asailor.org>
> ---

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

Best regards,
Krzysztof




