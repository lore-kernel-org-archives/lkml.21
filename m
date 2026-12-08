Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.29.241.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796707083;
	b=wY8w1pI9bfsgVYKTQyhIeAGK2jP5QCpYOPYbLTGtXlgFBuGHA+iw6N3s7LvW6PICVFA6
	 hm2Wwu598y9vsOmZRXMZLt2jHZ6M/VLyXwD6Yl13uOn7HIgQhahDf32NIsZkmn9ozHRpA
	 7lmt15BJG0AniJVPyeajE4ASEfpwesTgXyp37ML3ls1UwBQQVOhh83zKalyH+6WIDlhut
	 4iW6NALA8mLFq+Rqr+uZXiomRJAVj/ZFTbDMlqwy7XjWYrQ940zOhNgPjdej7ZCJEgiHC
	 82qYinFk/o17OeLPYWwqWBGy5tNKYJdKTrYgXoxVVQ86o+S5HQMpfHbuFQgIV6qz69w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796707083;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 Date:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=acERryGSmH29/PHd6UEZahEVcy8/vbzzHIANY/j3lo8=;
	b=m6/y9a62vgmXi5nu1SrckaFKcXdNFEaEEoF4Ldbr9jcLysnptvnVYpE71N5py6aIrBX7
	 lVN0oXJKwxtJ+hsmnteQBk2mxdgbuUEdxyw+wp7YqcJxAVl5MqrRzYcAYHAwKK+GAfYVS
	 wRzWfCX1ZI46MTUug0Pe+THBVacM7yrAD4weQR5gTDb7kPgJCHdVL07z0K50o8Nl7rOos
	 wZ/nnAxilnbFXCPa5uuvSPXjSwdFevTJIFqWY8f4EW9eQ9L8oOpnp7H6ij/aECXO9wUqW
	 APl+COwKF8Dh1B8ucjjDd9X1u1k3mC0tGjGnE6zD3vR3jd9JbxNk3LZIjQPuJWkf2kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=codeconstruct.com.au;
	spf=pass smtp.mailfrom=codeconstruct.com.au;
	dkim=pass header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=aj3Ozjob;
	arc=none smtp.remote-ip=203.29.241.158
Received: from codeconstruct.com.au (pi.codeconstruct.com.au [203.29.241.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50957606A31D;
	Tue,  8 Dec 2026 05:18:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50957606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=codeconstruct.com.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=codeconstruct.com.au header.i=@codeconstruct.com.au header.a=rsa-sha256 header.s=2022a header.b=aj3Ozjob
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=codeconstruct.com.au; s=2022a; t=1796707073;
	bh=acERryGSmH29/PHd6UEZahEVcy8/vbzzHIANY/j3lo8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=aj3OzjobkdcvlkYpvVFlDfmAcxr73V1kTAhja++ifgI8iUMvhTtr3NZmsxCMZ7s3o
	 sqbuXPOwZ7+Q4DI57EPAzIQy5Wq9Axwo5gpQbbSirhMx5TUxiTtBTsF8oDXwmaGtsL
	 QIV6OxD/cVoploydpLwk6GVFWp6JNeCVqS1xDTyCf4Bc88tX9Q1LozBzSyMZVsVZO+
	 keiW12sNWJ827oQSMAT0ov+1uxeFRqTZ3OyYJaOyR5czkKeuivhH5i0hJOFRjnUxoC
	 i5c0NwnjoY3uEzmTOEJLlrtVtULs6jGair6BEnrJe/8RdL6GtDs93CEwqIffVzW66i
	 CjtJLs7h2TltQ==
Received: from [192.168.68.117] (unknown [180.150.112.139])
	by mail.codeconstruct.com.au (Postfix) with ESMTPSA id 46F096150A;
	Tue,  8 Dec 2026 13:17:51 +0800 (AWST)
Message-ID: <a9dd980f76b8993ec94248d53c8357085f33187f.camel@codeconstruct.com.au>
Subject: Re: [PATCH v10 00/16] ARM: dts: aspeed: anacapa: restructure
 devicetree for development-phase
From: Andrew Jeffery <andrew@codeconstruct.com.au>
To: Colin Huang <u8813345@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski
	 <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley
	 <joel@jms.id.au>, Ryan Chen <ryan_chen@aspeedtech.com>, Billy Tsai
	 <billy_tsai@aspeedtech.com>
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	colin.huang2@amd.com, Carl Lee <carl.lee@amd.com>, Rex Fu
 <rex.fu.amd@gmail.com>,  Andy Chung <Andy.Chung@amd.com>, Peter Shen
 <peter.shen@amd.com>
Date: Tue, 08 Dec 2026 15:47:49 +1030
In-Reply-To: <20261029-anacapa-devlop-phase-devicetree-v10-0-26ee3cf9d9d0@gmail.com>
References: 
	<20261029-anacapa-devlop-phase-devicetree-v10-0-26ee3cf9d9d0@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Colin,

I realise I've been a bit absent in recent times with respect to kernel
patch review. Apologies for that.

On Thu, 2026-10-29 at 21:38 +0800, Colin Huang wrote:
> This series refactors the Anacapa BMC devicetree layout to better support
> development-phase hardware revisions (EVT1/EVT2/DVT) while keeping a plat=
form
> entrypoint.
>=20
> Signed-off-by: Colin Huang <u8813345@gmail.com>
> ---
> Changes in v10:
> - Fix [Medium] dts: aspeed: anacapa: missing SGPIO line rename for EVT1
> - Rename FM_CPU0_PWRGD to host0-ready
> - Link to v9: https://lore.kernel.org/r/20260930-anacapa-devlop-phase-dev=
icetree-v9-0-f08aa0d7182d@gmail.com
>=20
> Changes in v9:
> - Add four new DTS updates for Anacapa platform:
> =C2=A0 * Add E1.S FRU EEPROM definitions.
> =C2=A0 * Add NCT7363 fan controller nodes.
> =C2=A0 * Remove conflicting LTC4287 power monitor nodes.
> =C2=A0 * Update EDSFF power status signal names from PG to FLT.
> - Link to v8: https://lore.kernel.org/r/20260902-anacapa-devlop-phase-dev=
icetree-v8-0-69c8eb2a7cda@gmail.com
>=20
> Changes in v8:
> - Fix [Critical] The board compatible string was silently changed from "f=
acebook,anacapa-bmc" to "facebook,anacapa"
> =C2=A0 , breaking dt-bindings and backward compatibility.
> - Fix [Low] The /dts-v1/ directive is improperly placed inside a .dtsi in=
clude file instead of the top-level .dts file.
> =C2=A0 Move "/dts-v1/" into aspeed-bmc-facebook-anacapa.dts
> - Link to v7: https://lore.kernel.org/r/20260901-anacapa-devlop-phase-dev=
icetree-v7-0-0bd71d2e0105@gmail.com
>=20
> Changes in v7:
> - Fix [Critical] Devicetree ABI breakage due to removal of generic compat=
ible string
> =C2=A0 keep to use compatible string "facebook,anacapa-bmc".
> - Fix [Low] Redundant redefinition of inherited properties in the `evt2.d=
ts` file.
> - Fix [Low] Included devicetrees use `.dts` extension instead of `.dtsi`
> =C2=A0 aspeed-bmc-facebook-anacapa-evt1.dts -> aspeed-bmc-facebook-anacap=
a-evt1.dtsi
> =C2=A0 aspeed-bmc-facebook-anacapa-evt2.dts -> aspeed-bmc-facebook-anacap=
a-evt2.dtsi
> =C2=A0 aspeed-bmc-facebook-anacapa-dvt.dts -> aspeed-bmc-facebook-anacapa=
-dvt.dtsi

This seems to be an unfortunate result of my absence. This change is
not what I was asking for. Each of evt1, evt2 and dvt should be
buildable devicetrees in their own right - each should have a
corresponding dtb entry in the Makefile as a build target, and the
source files should have a .dts extension. If there are common elements
across the design revisions then those may be extracted to a file with
a .dtsi extension, but it just depends on which structure is most
helpful. The sashiko feedback of changing the extension was unhelpful,
though this may have been a result of the structure not reflecting that
they are all meant to be buildable artefacts to begin with.

Please ask questions if you're still unclear on what we're trying to
achieve here.

> - Link to v6: https://lore.kernel.org/r/20260825-anacapa-devlop-phase-dev=
icetree-v6-0-9059a2a279ce@gmail.com
>=20
> Changes in v6:
> - Fold the following fixes into this series:=20
> =C2=A0=C2=A0 - Remove redundant vhub pinctrl-names
> =C2=A0=C2=A0 - Use default SPI2 memory mapping
> =C2=A0=C2=A0 - Fix dt-check-style strict violations
> - Move p3v3_bmc_aux node from evt1.dts to evt2.dts for dt-check-style
> - Fix the patch author information
> - Link to v5: https://lore.kernel.org/r/20260813-anacapa-devlop-phase-dev=
icetree-v5-0-c7058f63dc67@gmail.com
>=20
> Changes in v5:
> - Remove redundant vhub pinctrl-names
> - Use default SPI2 memory mapping
> - Fix dt-check-style strict violations
> - Add Acked-by from Conor Dooley
> - Sort compatible strings in alphabetical order
> - More commit message for ARM: dts: aspeed: anacapa: Add EVT1 devicetree =
and point wrapper to it.
> - Update commit message to describe both LPDB and RPDB GPIO expanders=C2=
=A0=20
> - Link to v4: https://lore.kernel.org/r/20260805-anacapa-devlop-phase-dev=
icetree-v4-0-5d67e0efa6c5@gmail.com
>=20
> Changes in v4:
> - Capitalize the first word of the short description.
> - Rework the Anacapa development-phase devicetree hierarchy.
> - Ensure that anacapa-evt1 generates an identical devicetree to the exist=
ing aspeed-bmc-facebook-anacapa.dts.
> - Add SPI flash VCC supply.
> - Simplify leakage GPIO line names.
> - Add LPDB fuse monitor GPIO expander.
> - Link to v3: https://lore.kernel.org/r/20260602-anacapa-devlop-phase-dev=
icetree-v3-0-7c93c5df8d9b@gmail.com
>=20
> Changes in v3:
> - Restructure the EVT2 devicetree to inherit from the EVT1 devicetree, ma=
king it incremental rather than standalone.
> - Add the DVT devicetree, inheriting from the EVT2 devicetree.
> - Enable MCTP and FRU support for the NIC.
> - Align PDB fan GPIO numbering.
> - Add an EEPROM device node for the NFC adaptor board.
> - Add an additional EEPROM device node for the SCM.
> - Add shunt resistor values for HSC monitors
> - Link to v2: https://lore.kernel.org/r/20260409-anacapa-devlop-phase-dev=
icetree-v2-0-68f328671653@gmail.com
>=20
> Changes in v2:
> - Fix dtbs_check fail.
> =C2=A0 Validated by following command:
> =C2=A0=C2=A0=C2=A0 make dt_binding_check DT_SCHEMA_FILES=3Darm/aspeed/asp=
eed.yaml
> =C2=A0=C2=A0=C2=A0 make CHECK_DTBS=3Dy DT_SCHEMA_FILES=3Darm/aspeed/aspee=
d.yaml aspeed/aspeed-bmc-facebook-anacapa.dtb
> =C2=A0=C2=A0=C2=A0 make CHECK_DTBS=3Dy DT_SCHEMA_FILES=3Darm/aspeed/aspee=
d.yaml aspeed/aspeed-bmc-facebook-anacapa-evt1.dtb
> =C2=A0=C2=A0=C2=A0 make CHECK_DTBS=3Dy DT_SCHEMA_FILES=3Darm/aspeed/aspee=
d.yaml aspeed/aspeed-bmc-facebook-anacapa-evt2.dtb
> - Link to v1: https://lore.kernel.org/r/20260407-anacapa-devlop-phase-dev=
icetree-v1-0-97b96367cac3@gmail.com
>=20
> ---
> Andy Chung (1):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARM: dts: aspeed: anacapa: Enable MCTP and=
 FRU for NIC
>=20
> Carl Lee (3):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARM: dts: aspeed: anacapa: Add eeprom devi=
ce node for NFC adaptor board
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARM: dts: aspeed: anacapa: Add NCT7363 fan=
 controllers
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARM: dts: aspeed: anacapa: Remove LTC4287 =
power monitors
>=20
> Colin Huang (6):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARM: dts: aspeed: anacapa: Add EVT1 device=
tree and point wrapper to it
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARM: dts: aspeed: anacapa: Add EVT2 device=
tree inheriting EVT1
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARM: dts: aspeed: anacapa: Add DVT devicet=
ree inheriting EVT2
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARM: dts: aspeed: anacapa: Add additional =
EEPROM node for SCM
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARM: dts: aspeed: anacapa: Add E1.S FRU EE=
PROMs
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARM: dts: aspeed: anacapa: Rename FM_CPU0_=
PWRGD to host0-ready
>=20
> Peter Shen (1):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARM: dts: aspeed: anacapa: evt2: Add shunt=
 resistor values for HSC monitors
>=20
> Rex Fu (5):
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARM: dts: aspeed: anacapa: Align PDB fan G=
PIO numbering
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARM: dts: aspeed: anacapa: Add LPDB fuse m=
onitor GPIO expander
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARM: dts: aspeed: anacapa: Simplify leakag=
e GPIO line names
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARM: dts: aspeed: anacapa: Add SPI flash V=
CC supply
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 ARM: dts: aspeed: anacapa: Update EDSFF po=
wer status signals
>=20
> =C2=A0.../aspeed/aspeed-bmc-facebook-anacapa-dvt.dtsi=C2=A0=C2=A0=C2=A0 |=
=C2=A0 259 +++++
> =C2=A0.../aspeed/aspeed-bmc-facebook-anacapa-evt1.dtsi=C2=A0=C2=A0 | 1165=
 ++++++++++++++++++++
> =C2=A0.../aspeed/aspeed-bmc-facebook-anacapa-evt2.dtsi=C2=A0=C2=A0 |=C2=
=A0 467 ++++++++

See the discussion above.

Andrew

> =C2=A0.../dts/aspeed/aspeed-bmc-facebook-anacapa.dts=C2=A0=C2=A0=C2=A0=C2=
=A0 | 1077 +-----------------
> =C2=A04 files changed, 1892 insertions(+), 1076 deletions(-)
> ---
> base-commit: ba3f2c447203166c640e40dc8e9b4b91fc613aa5
> change-id: 20260407-anacapa-devlop-phase-devicetree-4101d3f312c0
>=20
> Best regards,
