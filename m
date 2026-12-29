Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798555322;
	b=TMBhzvdNDq51XzIqDeVexIgx8Tjzxw7S7OcQPu+ZjgywGCQGyKggmOCB4u1FJ4/3dEH2
	 AmS0sGHH3FulD2a7vlsgumZfsFHeFqZAHKc0O4DF9c5Z15mAOSqtI2stsNe+d2++M+ubc
	 yaB6uJ5FribFoqEr4cWpxXm/1R53l1q9kuDPMiPE2/bjO1IeQIQS8VR75D+XujsTsOmlX
	 CVoSGLtpbjkdPUKWEyP+Me5AlBZBZmJC4makC8hqc/BxEOg90Fb1nhXWcggj/ahnrYttP
	 pX6HRoFOKckmheQYEw1mHs+ko0RHUkMVKi25er5R+5NhgjX1S1tdBHPV4J+pwspDLEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798555322;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=+eRc4sFoFuzpq5hNfcMlBy5hs9kkAVUgkkfz2yVnxFY=;
	b=t/iLTt+TFQG8F7ITZ9g8YiJSfRcd/ykGjQe15xyLEdNlB32zTIMbklIn9w9QTFKN3vnB
	 s5DyILfn5i4y9l2mLPpBPApM5F5QUK/ptbbLtIuXYGfDKEpyc3g0/H2Ufv8HzDWliUFBD
	 5mM95v4Ivk39AU5uFeo9vhlODJLxWe4jOrLXrFh9ef+BjZjU3yxbtsZExZkrimBP47oZJ
	 DFbbdrfB7tQZbgF1YdUOeBr1UYtTyNyq8whl0TQuY2KDBHSBof0siurVYSS9JdV1EAz8e
	 yE43LaITU8AvDWLFOfeMqp6DZPx+AHA5i0oTd6TbQus6kFEhUFvzchkGNXcRmDUVWZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNM+Y969;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52497606A31F;
	Tue, 29 Dec 2026 14:42:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CNM+Y969
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3BE7F1F000D9;
	Tue, 29 Dec 2026 14:42:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798555322;
	bh=+eRc4sFoFuzpq5hNfcMlBy5hs9kkAVUgkkfz2yVnxFY=;
	h=Date:From:To:Cc:Subject;
	b=CNM+Y969hg2in9kbhh46b8I1RBCZhYhwzk3+MODBLh2JQkcx6VL2vTLuKn/zZJkmh
	 k6wbjM5zQ59jJps6b2IKhO4iTH9oaM6iceoJXvBJUY5vxxImAzAD1N/rGNSQTN2WTJ
	 i7Fs6eWuH8PZQMSRUmLwybMTkHi5Ocu3c6DZhC7depBwQ66Z+V1s0tbSNEvRNV709W
	 v34k3a5i8wLzgAF49q6zBPdt7Ez+1BfC/QmcjCBUDsF/Sck93IxfFwLR1hWo5RnrO3
	 oJTJb25BzE3e/ACTYidWscjGZNJG7sNzgKlP7c/9hU/hjLFvkSOZR8HZutjMUgY23S
	 UtrJbNV9DWU/Q==
Date: Tue, 29 Dec 2026 14:41:58 +0000
From: Mark Brown <broonie@kernel.org>
To: Linus Walleij <linusw@kernel.org>
Cc: Linus Torvalds <torvalds@linux-foundation.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the pinctrl tree with the origin tree
Message-ID: <azPGtuf9GptKr93N@sirena.org.uk>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="u4ENiktbceK/JgrB"
Content-Disposition: inline


--u4ENiktbceK/JgrB
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the pinctrl tree got a conflict in:

  Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinctrl.y=
aml
  drivers/pinctrl/sunxi/pinctrl-sunxi.h

between commit:

  fe510299f4037 ("Merge tag 'pinctrl-v7.5-1' of git://git.kernel.org/pub/sc=
m/linux/kernel/git/linusw/linux-pinctrl")

=66rom the origin tree and commit:

  0ddc3f619a634 ("Merge branch 'devel' into for-next")

=66rom the pinctrl tree, both of which are merge resolutions which is a
bit of a red flag.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-=
a523-pinctrl.yaml
index 651c11de1447b,d7d0ba32ced4d..0000000000000
--- a/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinct=
rl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/allwinner,sun55i-a523-pinct=
rl.yaml
@@@ -4,7 -4,7 +4,7 @@@
  $id: http://devicetree.org/schemas/pinctrl/allwinner,sun55i-a523-pinctrl.=
yaml#
  $schema: http://devicetree.org/meta-schemas/core.yaml#
 =20
 -title: Allwinner A523 & A733 Pin Controller
 +title: Allwinner A523, A733 & V861 Pin Controller
 =20
  maintainers:
    - Andre Przywara <andre.przywara@arm.com>
@@@ -26,8 -26,6 +26,8 @@@ properties
 =20
    compatible:
      enum:
 +      - allwinner,sun252i-v861-pinctrl
 +      - allwinner,sun252i-v861-r-pinctrl
        - allwinner,sun55i-a523-pinctrl
        - allwinner,sun55i-a523-r-pinctrl
        - allwinner,sun60i-a733-pinctrl
@@@ -37,8 -35,8 +37,8 @@@
      maxItems: 1
 =20
    interrupts:
 -    minItems: 2
 -    maxItems: 11
 +    minItems: 1
 +    maxItems: 10
      description:
        One interrupt per external interrupt bank supported on the
        controller, sorted by bank number ascending order.
@@@ -64,8 -62,8 +64,8 @@@
        Debouncing periods in microseconds, one period per interrupt
        bank found in the controller
      $ref: /schemas/types.yaml#/definitions/uint32-array
 -    minItems: 2
 -    maxItems: 11
 +    minItems: 1
 +    maxItems: 10
 =20
  patternProperties:
    # It's pretty scary, but the basic idea is that:
@@@ -135,10 -133,8 +135,10 @@@ allOf
      then:
        properties:
          interrupts:
 -          minItems: 11
 -          maxItems: 11
 +          minItems: 10
 +          maxItems: 10
 +        input-debounce:
 +          minItems: 2
 =20
    - if:
        properties:
@@@ -152,32 -148,6 +152,32 @@@
          interrupts:
            minItems: 2
            maxItems: 2
 +        input-debounce:
 +          minItems: 2
 +
 +  - if:
 +      properties:
 +        compatible:
 +          const: allwinner,sun252i-v861-pinctrl
 +    then:
 +      properties:
 +        interrupts:
 +          minItems: 7
 +          maxItems: 7
 +        input-debounce:
 +          minItems: 7
 +          maxItems: 7
 +
 +  - if:
 +      properties:
 +        compatible:
 +          const: allwinner,sun252i-v861-r-pinctrl
 +    then:
 +      properties:
 +        interrupts:
 +          maxItems: 1
 +        input-debounce:
 +          maxItems: 1
 =20
  additionalProperties: false
 =20
diff --combined drivers/pinctrl/sunxi/pinctrl-sunxi.h
index 0ae82bc3a4d61,6a2d38806332f..0000000000000
--- a/drivers/pinctrl/sunxi/pinctrl-sunxi.h
+++ b/drivers/pinctrl/sunxi/pinctrl-sunxi.h
@@@ -268,7 -268,7 +268,7 @@@ static inline u32 sunxi_irq_base_reg(co
  		       A733_IRQ_REGS_OFFSET;
 =20
  	return (pctl->desc->irq_reg_base ?: IRQ_REGS_OFFSET) +
 -		hw_bank * IRQ_MEM_SIZE;
 +	       hw_bank * IRQ_MEM_SIZE;
  }
 =20
  static inline u32 sunxi_irq_cfg_reg(const struct sunxi_pinctrl *pctl,

--u4ENiktbceK/JgrB
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmszxrUACgkQJNaLcl1U
h9BJGAf/QceGRDcVU7I9OQp3Jltbd4PoUgt91HQ5X1EXxRa4dfjcYVFOiO/L5W87
/cqedDRLInGNPTVb+zN1qtONVyYN5m0Y7LhlAhv3Py6KCOpeuQoVB9iocWt/nzIj
hypm3y04UaWHNmRx4J71wMQS3WO8cUGeogqNSJRR/sMgnRZJ0TVuy1dpmkfDqxmY
1uQRvcV6S6QX9FuvJRKyU/ZCwZNg/DY0Bf9lvCiamT3sC3dM37LYK7aQmpnFxXGU
l+ou+hPHof0TUIbnj/Tgh8i8cQ6SlsSQjVq9VW6GNtRSRQ0p2mFh2ORGysHfJTTk
Mfs4+6UT24iTvBD8jblX71jqzoGpVQ==
=Bc62
-----END PGP SIGNATURE-----

--u4ENiktbceK/JgrB--
