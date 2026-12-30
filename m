Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798634472;
	b=0Cirod5JRWBWiZZ5GqAcjys5zYg/AZhk4+w0j6s6jpBf5+Du/qP67tcZCjsC6U0LatQL
	 42ndTwYIsojqRAAoCjO6WZWCMwt9RznwmVciUcqKDkIvD0ACQBnuaEUPMyr2Df+ylN08B
	 tJCQ4mmj3hukVq1/mjteK9J7k+NSlOFSnoD8xdkCvMgs/YMaQritCJVujiEuy7/XiGPrJ
	 l0p6bq10PFjzYf33Kwu0FNiP8LyjViBZ0dUY+moisXFDwbiTkdWyyOAZvZYn8QTWV8Vrs
	 kOqjDgpgNhERQ8PFaxrS7zOzO7XRm9G+F/oER35dNguH3qgSTox3r0S/GHnN0MLxbiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798634472;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=fv/3IEAWvR6CbGnfGI+eNzOSyf49+NKGVI6yv5G96gw=;
	b=MVhaRT2ZTMlTR3TsNLtp8ly2krBdFyAmMICfo1KMox8TooSASx1qqIe7+JwNAfOnCq7Q
	 MhNrl5mZNUTLnwAZK1oNdZkrgNsni6I/dJUwR2Y4YslC8rnVi/ai9CGDe2OY3VYDBFKRW
	 /hcXFY/f+oCqj6jSfjdE7h+JBz72iSsIC1fcpMRmZ4445zgOjPkrKkY2st5EzhWpZiEU1
	 +irYVAJY6Od7Gj88vMOJQyo+QjxyhvlzzoZ/Nej46cpLRcX1lvURp0lIvV62bvOP7Cozi
	 KBSUDpNoscRTQYgBBqty7LwBZftkWS0hTJucrBkPu09dieyq6pWq+Azo5IYFtclpzVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=JybGuFrU;
	arc=none smtp.remote-ip=109.224.244.17
Received: from mail-24417.protonmail.ch (mail-24417.protonmail.ch [109.224.244.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F8C0606A682
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 12:41:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F8C0606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=JybGuFrU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798634469; x=1798893669;
	bh=fv/3IEAWvR6CbGnfGI+eNzOSyf49+NKGVI6yv5G96gw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=JybGuFrUkm6sk2Mer1y7YASczyAxjryWP0ZNaA/bHzxW33OzeaTXoUk5XTsGc8toN
	 +sthtad7wtmM+N1YRs6gQwyxhtOKJLgDoxfEctudthGZdC94BjSKsUTENSzpu19OTX
	 o1oUKFxdZNuECAXONog4l2WDJ6bpEiK4kt1vZcge5vVj2v0PbGDLDBBTWU9Dtb2pCn
	 3OaD47F5j9RNVcx7/r/YNkoyiRhTm8kDUfwJU7mswyp5ey/rccu2g6yE+V7hdMEqjf
	 PAZCj0ecTO1uELCjaemF5/TuvQq9K74yURVjstjQEUTGW4SRLfub45iBXU3GAI4kpS
	 mBme2EIhXCXHQ==
Date: Wed, 30 Dec 2026 12:41:05 +0000
To: Erik Inkinen <erik.inkinen@erikinkinen.fi>
From: Roman Vivchar <rva333@protonmail.com>
Cc: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, ChiYuan Huang <cy_huang@richtek.com>, Andy Shevchenko <andy.shevchenko@gmail.com>, ChiaEn Wu <chiaen_wu@richtek.com>, mfd@lists.linux.dev, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH 0/2] mfd: mt6370: Allow boards without indicator LEDs
Message-ID: <l_QN1-_Peus6Q8ZQVCQeEjqrAfyrKgFEbjDtI29JMvL2OZYnybtf7Y2WX3nySqtw0LVFdCVtAULRI2Z0OCX4eYIthWQ444nz2CCsqzp305o=@protonmail.com>
In-Reply-To: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
References: <cover.1798619643.git.erik.inkinen@erikinkinen.fi>
Feedback-ID: 173184497:user:proton
X-Pm-Message-ID: 0002f3b093bbc1893c08c455608b39f08bc26d8d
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

Hi,

On Wednesday, December 30th, 2026 at 10:46 AM, Erik Inkinen <erik.inkinen@e=
rikinkinen.fi> wrote:

> Dear Maintainers,
>=20
> Please consider this two-patch series for inclusion in the MFD tree
> following Devicetree review.

FWIW the dt-bindings patch doesn't have proper To: recipients.

> The Volla Phone and Volla Phone X use the MT6370 to drive the rear
> camera flash.

Are you sure the chip is physically present on the board? Some devices
from this era have mt6370 in the downstream DT, but it's a leftover or
some kind of reference design.

> Neither board has LEDs connected to the separate
> indicator outputs. Omitting the indicator node causes both device
> trees to fail validation. At boot, the MFD core also registers an
> indicator device without any LED outputs, causing the RGB driver to
> fail with -EINVAL.
>=20
> The first patch makes the indicator node optional. The second limits
> registration to boards with an available, compatible child node.
> Neither patch changes how the camera flash is registered.

What happens when board A has the charger unwired, board B has the
flashlight disconnected, and so on? I don't think it's a good idea to
create separate array for each device.

Perhaps, add mt6370.dtsi like most PMICs do, include it in your board,
but use status =3D "disabled" for indicator? MFD core should skip these
properly and not fail probing the driver.

> The MT6370 binding passed dt_binding_check. The missing-indicator
> diagnostic was resolved on both boards. Three unrelated charger
> diagnostics on the Volla Phone remained unchanged. The MFD, RGB and
> flash driver objects built without warnings with W=3D1 in both built-in
> and modular configurations using Clang on arm64 and GCC on x86-64.
>=20
> Testing under User-Mode Linux with a simulated I2C adapter reproduced
> the probe failure before the fix. With the patches applied, the RGB
> driver bound successfully when the indicator was present. No indicator
> device was created when the node was absent or disabled. The flash
> driver bound in all three cases.
>
> Earlier testing on the Volla Phone confirmed that the rear flash
> remained available with the same driver change in a downstream kernel.
> Testing with indicator LEDs was limited to simulation.

So this wasn't tested on a real device with mainline kernel?

Best regards,
Roman
