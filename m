Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508383;
	b=kzjNxpb+lrOlGViG9s0cLlbwQ8Wbf4o4a/MOhBfYZEZjeg4J+46rrQhHlou9cm3CiFrD
	 HiMq2+z1JmX27NildG8Hms1GxMMVZeiE8+gyTsQd/zk1oUdbwBLX06mYU5PnOwp4DCTFx
	 MVh9AM0bpCpma0OzxdmW/mqo7UeuMTCXxE/GutHxcusRYM+DPI+wg5ehHyxSbK4stV+k1
	 irUYcuKn9lnU4cs57NzL6pIA5hpk+J0w2rASfezXu2tJI7X2qjlZO2jvVcK5ZkqAENc8P
	 /3YCRsv+rRkrsOwxJ8TpydgRrxirOl4iTXgshn8zrLIKz1Q/R8DHFcMRdwo3E6kCDGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508383;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MPsFk7nAK4fX6rwVXbUrQTd2tQ5+5TvbNoHFrD7iumI=;
	b=SY1mbz9sHwjhHSu2g7yUf6m5Oi7PbNA8xRA77Cob5M08Jj2wAlXSiWXcPp+vCw/iFz94
	 8ht3XjK3wLAvfRVK1pf71anKGkLxfORUh+b2d4qZ+CHzr2QBx0STApVw0i3Gt9mO0eMTC
	 XWtGY/TLkPyX0F9a6sV5ejSas2XoWJFR1owZ7pa2Hb3EUM3BDx4A3QIMn+1+yFhTSQah7
	 rlbPDYihGVdfcxj6T4JWa88R0ptKh+UY7xhZXLwEdnjQgwg8U4vDavZlmrT35+TBfuAQv
	 JimDUH4XBXwUdgoZs/A67m3lb9Ho7nx9MDTSUAo4OZnKGj+9Al08UltvNbgPGWnMs1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHw0ghzP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D7A1606A334
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:06:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZHw0ghzP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DCFD61F00A1B
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:06:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796508382;
	bh=MPsFk7nAK4fX6rwVXbUrQTd2tQ5+5TvbNoHFrD7iumI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZHw0ghzP/4w0wmBZ2r3Qx+P+QNVGfppv6w+n+EZAqZsqKJrhwrmD43NEryHK4l9Za
	 kIU+vaExKMFfdQh3AFxi0gBuVROmoVqUM0X6K+2XS1N4SyjxmZCWh0Xn57VbgyrXX0
	 zGxaIFkjN420SwjKPqHT5xflfHD+lnpmWuSb85VNmczaBD38p9/nyJJXHv/IT4Cmex
	 nlS2tBtV3vDdTbeT7yHLJd04eZsvj+2DssRItEggWfe0btamd+uXytc9PgeDw/7E4u
	 ysc8KZYFc/SNmTUQIgPNr/NBkEtXydQFUMCYwqG3xORYzqfmJYPnOSWEyoFj2T/6V6
	 pJkr9Nssvb8xg==
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so2438674e87.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 14:06:22 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGlmwoEPB9+25mFMHI9QuIIyi4oTkf7QZ6dru52jVWN9WEFWqC0gogzl+x4Oy+ifx1EWE6goa9+mQ96xoA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHNBi5C/rk2Va2q1dFubmuAxNZGV8yS9mNSSdSRutv3nB3VVxmG
	fioKwjp0FIvLL9BdBc+DaGQYffWI9CQKhT+2difrs1czNKXAHFk5jl/xreqLafO4qa6Rfsw+M41
	+tYndeTgF7v3NdjoTCY6uL2CqdmIKmUk=
X-Received: by 2002:a05:6512:3e1c:b0:5c1:5976:1d30 with SMTP id
 2adb3069b0e04-5c38619f285mr1492914e87.57.1796508381673; Sat, 05 Dec 2026
 14:06:21 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-v861-pinctrl-v2-0-b1875a6a9bb8@iscas.ac.cn>
In-Reply-To: <20261126-v861-pinctrl-v2-0-b1875a6a9bb8@iscas.ac.cn>
From: Linus Walleij <linusw@kernel.org>
Date: Sat, 5 Dec 2026 23:06:09 +0100
X-Gmail-Original-Message-ID: <CAD++jLkDDbt1KkZp6VWGWZzdp9PxzF2hmdcxtzLtBwpFm4Jvhw@mail.gmail.com>
X-Gm-Features: Aa3M54oJ6_LEC7C9-qat3qlR65p2dOthUnF3a73Nw_zzFl2ZX3vaGSR74ZUGKrk
Message-ID: <CAD++jLkDDbt1KkZp6VWGWZzdp9PxzF2hmdcxtzLtBwpFm4Jvhw@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] pinctrl: sunxi: add support for the Allwinner V861
To: gaohan@iscas.ac.cn
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Andre Przywara <andre.przywara@arm.com>, linux-gpio@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Han Gao <rabenda.cn@gmail.com>, Conor Dooley <conor.dooley@microchip.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 2:41=E2=80=AFPM Han Gao via B4 Relay
<devnull+gaohan.iscas.ac.cn@kernel.org> wrote:

> Add the pin controller bindings and drivers for the Allwinner V861.

Patches applied!

Yours,
Linus Walleij
