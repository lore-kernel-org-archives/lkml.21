Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798811194;
	b=uCPZcn4QzKqvCAWN6B3lJ6KHOM+0aA1oFtTBmzScGWOPi8Ytl9wl+hHejYMgoMMAmX1Q
	 KsXXK22LVVKicqY3nrWstCoSka0Kj8pg5xVsoN6fZPleTY9DoLYPpELM3KclvMVyXYPAV
	 2UqhT57z9Ob7zQWtUetIVfzmU8/qZwhd0LB8xVK2Y+RbRhWbt4ooJV6Z7tMOTVU4eegL5
	 m0hSo72uIm+x+tEwBQT0cSyfhBNfVyLArGo92nVqV8joFYoOGQ10/+eNMVo9BDsXCjqV7
	 6yZyjzWYXWWQfUPQEL4ShPi2PF5Wg3FfgWQl4akNZ4q2YVe3KvpPpya844mNwRGbrWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798811194;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=PdGcrCJiu+cGwfeBjPDrCUW17jPc1NSIF9oe9LE/bGo=;
	b=pxFueogzmyXqKJh8H3BnJ0MwSW53Nzjz8RXVZmmKWvdmuzFJUag+tiqI2LlXZFcrUQzZ
	 Bcu+2x3HjEhVinbmFNsvORsHkiSyRRHS9OYzpJ7czj/9RHObHFqbg3j0O9lhU8w8BJ5rP
	 VV7pvqElvHagUqJefpuSThzM0M76Ewv21oFn+zliQwDUoeQsgQcxAJL0k/R8iVgEYFz9f
	 OztxY6ysLZhOljy/C9f7ZPV2vS989o/2TuRpVkyk93uCHzyW6bfpNc6o9jC3cWBVrZiWo
	 crNu/zPeXCLqkqVO6UGDeLJPMyOdWQEz4N3j6/7eIMOO7wBGXVh7vyS4mCsyomGBRCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=edEkj67w;
	arc=none smtp.remote-ip=185.70.43.22
Received: from mail-4322.protonmail.ch (mail-4322.protonmail.ch [185.70.43.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE44606A31F;
	Fri,  1 Jan 2027 13:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=edEkj67w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798811190; x=1799070390;
	bh=PdGcrCJiu+cGwfeBjPDrCUW17jPc1NSIF9oe9LE/bGo=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=edEkj67wEOjMT884Bq0UWlkiMP/zhYruL++idXgIJM+rpUUGLyIp9fOe4lgDyGVi5
	 g7RxX6gt/Rhpek+S2lHT+F6OVB5YBcoIKd4uOdx7VSz5yt8FW6b6vvWZSzfaTy+QXx
	 pkp+DM9+EshJ3ZV1I850bsbJzqaQrRN/cTMekebr57l0HarYF48k9b8TOPd7mrpZfc
	 WidBwNSev7H2SMGIdmF6Fwz4ff4tZFUQPQ2p2XfqEdB5Yb7+VqA0YtwMTLN4n8FDQG
	 g5iyeGdTG85/eFAveg+ryw2IOvXjZINDVKeGXew7nlUFSEh5XKL1mTZs0dEb4GBvYM
	 W6Yc3PXtvsdyg==
Date: Fri, 01 Jan 2027 13:46:26 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Arseniy Velikanov <me@adomerle.pw>, Matthias Brugger <matthias.bgg@gmail.com>, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 6/8] arm64: dts: mediatek: Add initial MT6789 support
Message-ID: <TZrxrWZiL_if6vXWTchMe30c6i7zAkdTvfxeKrM8a5P4AgUNvdCadc6u-mqpocTy7qDptasHsc8EXgrKOCjJvElaCSXN0CCqRxvGEFuyMGc=@protonmail.com>
In-Reply-To: <20261231-mt6789-initial-v1-6-285a59087049@erikinkinen.fi>
References: <20261231-mt6789-initial-v1-0-285a59087049@erikinkinen.fi> <20261231-mt6789-initial-v1-6-285a59087049@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 2f9866e09ed3b8e5711dc6678cf0695747d3ae75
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
Content-Transfer-Encoding: quoted-printable

On Friday, January 1st, 2027 at 3:01 AM, Erik Inkinen <erik.inkinen@erikink=
inen.fi> wrote:

...

> diff --git a/arch/arm64/boot/dts/mediatek/mt6789.dtsi b/arch/arm64/boot/d=
ts/mediatek/mt6789.dtsi
> new file mode 100644
> index 000000000000..96a5378586d1
> --- /dev/null
> +++ b/arch/arm64/boot/dts/mediatek/mt6789.dtsi
> @@ -0,0 +1,434 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/*
> + * MediaTek MT6789

What's the point of this comment?

> + * Copyright (c) 2025 Arseniy Velikanov <me@adomerle.pw>
> + * Copyright (c) 2026 Erik Inkinen <erik.inkinen@erikinkinen.fi>
> + */
> +
> +#include <dt-bindings/interrupt-controller/arm-gic.h>
> +
> +/ {
> +=09#address-cells =3D <2>;
> +=09#size-cells =3D <2>;
> +=09interrupt-parent =3D <&gic>;
> +
> +=09clk13m: clock-13000000 {
> +=09=09compatible =3D "fixed-factor-clock";
> +=09=09#clock-cells =3D <0>;
> +=09=09clocks =3D <&clk26m>;
> +=09=09clock-div =3D <2>;
> +=09=09clock-mult =3D <1>;
> +=09};
> +
> +=09clk26m: clock-26000000 {
> +=09=09compatible =3D "fixed-clock";
> +=09=09#clock-cells =3D <0>;
> +=09=09clock-frequency =3D <26000000>;
> +=09};
> +
> +=09cpus {
> +=09=09#address-cells =3D <1>;
> +=09=09#size-cells =3D <0>;
> +
> +=09=09cpu0: cpu@0 {
> +=09=09=09device_type =3D "cpu";
> +=09=09=09compatible =3D "arm,cortex-a55";
> +=09=09=09reg =3D <0x000>;
> +=09=09=09enable-method =3D "psci";
> +=09=09=09capacity-dmips-mhz =3D <383>;

No dynamic-power-coefficient?

> +=09=09=09cpu-idle-states =3D <&cpuoff_l>, <&clusteroff_l>;
> +=09=09=09i-cache-size =3D <32768>;
> +=09=09=09i-cache-line-size =3D <64>;
> +=09=09=09i-cache-sets =3D <128>;
> +=09=09=09d-cache-size =3D <32768>;
> +=09=09=09d-cache-line-size =3D <64>;
> +=09=09=09d-cache-sets =3D <128>;
> +=09=09=09next-level-cache =3D <&l2_0>;
> +=09=09=09#cooling-cells =3D <2>;
> +
> +=09=09=09l2_0: l2-cache {
> +=09=09=09=09compatible =3D "cache";
> +=09=09=09=09cache-level =3D <2>;
> +=09=09=09=09cache-size =3D <131072>;
> +=09=09=09=09cache-line-size =3D <64>;
> +=09=09=09=09cache-sets =3D <512>;
> +=09=09=09=09cache-unified;
> +=09=09=09=09next-level-cache =3D <&l3_0>;
> +=09=09=09};
> +=09=09};

...

> +=09=09idle-states {
> +=09=09=09entry-method =3D "psci";
> +
> +=09=09=09/* Idle requires the platform low-power firmware handoff. */
> +=09=09=09clusteroff_b: cluster-off-b {
> +=09=09=09=09compatible =3D "arm,idle-state";
> +=09=09=09=09entry-latency-us =3D <100>;
> +=09=09=09=09exit-latency-us =3D <250>;
> +=09=09=09=09local-timer-stop;
> +=09=09=09=09min-residency-us =3D <1900>;
> +=09=09=09=09arm,psci-suspend-param =3D <0x01010102>;
> +
> +=09=09=09=09status =3D "disabled";
> +=09=09=09};
> +
> +=09=09=09clusteroff_l: cluster-off-l {
> +=09=09=09=09compatible =3D "arm,idle-state";
> +=09=09=09=09entry-latency-us =3D <100>;
> +=09=09=09=09exit-latency-us =3D <250>;
> +=09=09=09=09local-timer-stop;
> +=09=09=09=09min-residency-us =3D <2100>;
> +=09=09=09=09arm,psci-suspend-param =3D <0x01010101>;
> +
> +=09=09=09=09status =3D "disabled";
> +=09=09=09};
> +
> +=09=09=09cpuoff_b: cpu-off-b {
> +=09=09=09=09compatible =3D "arm,idle-state";
> +=09=09=09=09entry-latency-us =3D <50>;
> +=09=09=09=09exit-latency-us =3D <100>;
> +=09=09=09=09local-timer-stop;
> +=09=09=09=09min-residency-us =3D <1400>;
> +=09=09=09=09arm,psci-suspend-param =3D <0x00010002>;
> +
> +=09=09=09=09status =3D "disabled";
> +=09=09=09};
> +
> +=09=09=09cpuoff_l: cpu-off-l {
> +=09=09=09=09compatible =3D "arm,idle-state";
> +=09=09=09=09entry-latency-us =3D <50>;
> +=09=09=09=09exit-latency-us =3D <100>;
> +=09=09=09=09local-timer-stop;
> +=09=09=09=09min-residency-us =3D <1600>;
> +=09=09=09=09arm,psci-suspend-param =3D <0x00010001>;
> +
> +=09=09=09=09status =3D "disabled";
> +=09=09=09};
> +=09=09};

Were these idle states actually tested on any board? If they're disabled
because stock firmware breaks with them, then drop, unless you're using
proper TF-A and not stock blobs which barely work outside of their
downstream.

Best regards,
Roman
