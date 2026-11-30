Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796073773;
	b=pkSLzZpRYXrwT1GlQ4i7WXWZ4saSRg9awIIMVsa/RS/c6NYNlvcHJCs62XqzytDlNs9n
	 TFq+ojwfOEtzlrx2VGzpQ3B7CZdQS4oGSTMXSSVXvo4tFSTteYdv8gnvlR5ovsd3+VDwj
	 rOAZoJWLaPFJC/wUpDEKUJZRm8QC0h2WBAqpnlhVkaD+HF7t2NnUMHrf6vNSMA+UuvrKz
	 dZjy/oJwzk083E5GLoRZU84wdzDn8vft4QrIIljaXi5qZcpy0/6QJNQGZmWW4uiyFG6Al
	 C2RRKZ2KXDYEhTOn7N3wagTdJEhHPbglsOAOFyGGNPaqlbsVeuoca8vwQjclr898FtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796073773;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ZmCb7Upyr7UH7m+3CbWv5DXp8JhEgiHxwgAmtcP/AQI=;
	b=Bh36olUtEbJJDNa/wKxXgE3EERogTXqFUTU55sPZyq+5GXCGpIDYALDf5iZJdHI8tOn0
	 ZAdoBU7ZnCJenU643tVNdnoy/hUDVa64o/QRihdk5XkP67zM3krbDPOMcYDjo0wLN4mue
	 JW5zTF7Ffmg+/VubGBFQMbc/71a++slT5GehMaCyqK5/44Op6RB8eCq/5vXfPjp8fJEym
	 CBBO53d5R5SZXvNq36DBLdmVEx7WUDwz8rPqUZ+MBLAdp0QLIPPCTPIRsV/kWHU48+SST
	 enqqmsaxgUWXwCz5ByLt0PB2fEets9iSpzIJPLXUAGzmWJ+st7kbDfaKb9PXku3Nr9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MfQOxwfc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7405606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MfQOxwfc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E56B1F00924
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796073772;
	bh=ZmCb7Upyr7UH7m+3CbWv5DXp8JhEgiHxwgAmtcP/AQI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=MfQOxwfcZo3Wm5bVB/lYVOyF09dN9LQWw5kLh+vmmH1yms0SlTJBXlU/6/zKaeQ6b
	 nqtdaU01q8J0HLT7rPt0jUW/q7H97bHlbpD12OnZy4CX2B82toIpSezG58yzCsneEk
	 Qizo2ZD9EfTQo09zlw509gB3jckfZ65rMGvotb6Gj7msVGcrvuA/sK6n0JzsUZ/ECe
	 z5+uAaiNuuWix3WJmSGAsg0r0b07DZX0/vRIZXu7K7H3Fxr2PeVa1C5H2T/LKKR40O
	 jcl9mZqGguF1kFc1t8LDlcHhHEwnT+63tSRolkFZtJlEsoO/6SMr3YmGtzVcbSSSFw
	 wMLDERZIlOJog==
Received: by mail-lj1-f172.google.com with SMTP id 38308e7fff4ca-3acef9307c7so90933441fa.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 13:22:52 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFHYwc0pURMB+a6WiOdplm28DTix4xarYTxVgC8duaIyOFNEJ1XErSYvNuXxUpxdKYpcO7R6z6VjFiZ5MI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+m7oNpkY3IFRbyntC3RN0uqi7StlnbCJaejTDC1cXqPlHwOSkc
	aZKIg5QN9gX5oDER6iFlM1xULQhXmMdp1UyjoiuAakzcMd4/mLSWIhsDUFQckZpOu8nXr2GbXXb
	//Xp1lvjaPHvpY+dCkaOZpRO+GHdWi3s=
X-Received: by 2002:a05:6512:2312:b0:5c1:4fda:a97a with SMTP id
 2adb3069b0e04-5c1bc7cf9d7mr9614344e87.24.1796073771217; Mon, 30 Nov 2026
 13:22:51 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124094059.3882014-1-john@phrozen.org>
In-Reply-To: <20261124094059.3882014-1-john@phrozen.org>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 22:22:38 +0100
X-Gmail-Original-Message-ID: <CAD++jLksbB4Qh1ONcAEMfZHYSqfiWcMgwxgDU2smLQ07Ga5Aow@mail.gmail.com>
X-Gm-Features: Aa3M54rkeTUIpZHrEGEGnq_bZnmUZn6QxHVUVvcNKU3ezWqLNMlxg7C7stGRPe0
Message-ID: <CAD++jLksbB4Qh1ONcAEMfZHYSqfiWcMgwxgDU2smLQ07Ga5Aow@mail.gmail.com>
Subject: Re: [PATCH v4 0/9] pinctrl: airoha: add AN7589 support
To: John Crispin <john@phrozen.org>
Cc: Lorenzo Bianconi <lorenzo@kernel.org>, Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Bartosz Golaszewski <brgl@kernel.org>, Ahmed Naseef <naseefkm@gmail.com>, 
	Benjamin Larsson <benjamin.larsson@genexis.eu>, Christian Marangi <ansuelsmth@gmail.com>, 
	devicetree@vger.kernel.org, lei.dong@airoha.com, Linqi.zhang@airoha.com, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-mediatek@lists.infradead.org, mfd@lists.linux.dev, 
	Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>, Rajeev.kumar@airoha.com, 
	upstream@airoha.com, Weifeng.xu@airoha.com, zhengping.zhang@airoha.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi John,

On Tue, Nov 24, 2026 at 10:41=E2=80=AFAM John Crispin <john@phrozen.org> wr=
ote:

> The Airoha AN7589 has a GPIO controller like the EN7581 one, with a
> third bank for 74 GPIOs in total. Its pin functions are selected
> differently: a separate IOMUX block holds a 4 bit mode field per pin,
> eight pins per register, and mode 0 makes any pin a GPIO.
>
> The first four patches prepare the shared driver and change nothing
> for the SoCs it serves today:
>
>  1. The GPIO register layout moves into the match data, so a SoC can
>     describe more than 64 pins.
>  2. A function group can carry one IOMUX mode per pin. A SoC
>     describes its IOMUX in the match data: the width of the mode
>     field and, from patch 4, the mode that makes a pin a GPIO.
>  3. The chip SCU becomes optional, as the AN7589 needs none.
>  4. A pin requested by gpiolib is put into GPIO mode through the
>     IOMUX, so no per pin gpio function is needed.
>
> Patch 5 adds the IOMUX to the syscon compatibles. Patch 6 adds the
> binding for the pin controller. Patch 7 adds the binding for the GPIO
> system controller it sits under, which also holds the PWM controller.
> Patch 8 moves the GPIO register offsets to the common header, so the
> AN7589 data can describe its own register table, with no functional
> change. Patch 9 adds the AN7589 pin data.
>
> The series applies to next-20261123 and has no dependencies.

Lee applied patch 5 so I just applied the rest to the pinctrl tree
now.

Thanks!
Linus Walleij
