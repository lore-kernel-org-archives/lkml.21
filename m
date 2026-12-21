Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797867576;
	b=WWVVYxI37Fnm+wqsfe7mMRMggt1kgCjuvKLMla16iwoEnZQfD4ts7mpvau7/XqApIGAZ
	 7KuBGCRz7aI6XsAWIqMpk8FXFGUsqqQMXXNhd5mwnPUt9JX5K9Jz8eDGQ7D1fK93S0wl8
	 7Jy3FDFUm1gmX5zeebS6pSlH/Ear7bXabPm6YweOFXHzrTJNlxBBE6z74lUXDLdbVXWp/
	 qYZ+WLh8Rpdo02IdlfCdh0g9xekeqLeXyzOUiOkCryOz6t/iV/dSvIO6DbvGpbQKrzUXp
	 t4lS0hq53IwXs17aocbqyfRkpADf+6JxctwlkPPNGTTH99Sc+iWbQoSXA2GH0IyL6vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797867576;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=UWldoZ8IREPZ1uUEvechNo2HtZ7emaSdJggniOhzJkI=;
	b=hwQVudEU6yAfe4USzuIz/yIU2uCpo320vTBXzXKjHl2jN8Jk0EyfKPIWa48TN9/ug0my
	 /ItMLrjpZlwJLcMw46ILy5IYUii4xwNRbKcITqZT8kjX9Wvp982skk9rC5PciMbWpJ4mX
	 MvywUZOuRxRHJtkfeBNw7aoPLM+Uj2ICpCiSluzP9/LIbq38yPcKfwyEhr+6GNZmGE1WE
	 7d/PdRoDMR+v38jioaqCttUvYlpKneuMEVc4mOYT6Z93AzX/nK3seWvM3O/TFwwoCntNz
	 /RKxxjNr1yqHpuwh04h4YvemG9U34B4PcvkEup3vGmTYYbKOBSPUphFK2d1rfpqOLOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jf8HluIf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73487606A333;
	Mon, 21 Dec 2026 15:39:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jf8HluIf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D59791F000DA;
	Mon, 21 Dec 2026 15:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797867576;
	bh=UWldoZ8IREPZ1uUEvechNo2HtZ7emaSdJggniOhzJkI=;
	h=Date:From:To:Cc:Subject;
	b=jf8HluIf4wLNJJHDKC1qSEEMr/gQzIkfVRCfJj1Suy6oIHVnxizlkWDi+i9X42mzO
	 CRQuAPpoxfGThP/RwlqvtQPrsTfM9HEYCIpGZm8kkZmWOC0zgq/RgwDsQkWdWthNoQ
	 Vv7+UHVmGALWV1MQWCoHw0ZiLZ8AJwKxr6okN6y78KA5D5LT+H0ivKvWkNjJh2aDI8
	 15KRdlek+LPFbA9hn3z6HJIVvd/G/voPgLyJhrRnstgZpV/hxJSnxRxiyL/8ypw/8j
	 j0uNSSO0Fq5BgrWiMplpl6dEwaEdaqHG7YlhtKcEOypd3G0pB5/jVq6PdQGkHkaZ6M
	 ene5SO7Ixagqg==
Date: Mon, 21 Dec 2026 15:39:31 +0000
From: Mark Brown <broonie@kernel.org>
To: Greg KH <greg@kroah.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Chen-Yu Tsai <wens@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	James Hilliard <james.hilliard1@gmail.com>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Long Zhao <longzhao@ambarella.com>, soc@lists.linux.dev,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Subject: linux-next: manual merge of the tty tree with the arm-soc tree
Message-ID: <aylIMzplztMBRAQx@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="MPilBcLbjrb22ajf"
Content-Disposition: inline


--MPilBcLbjrb22ajf
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the tty tree got a conflict in:

  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml

between commit:

  beb5c3add70d8 ("dt-bindings: serial: snps-dw-apb-uart: Add Allwinner A733=
")

=66rom the arm-soc tree and commits:

  1a0defaa83220 ("dt-bindings: serial: snps-dw-apb-uart: add Allwinner D1")
  d72abb5ff6a51 ("dt-bindings: serial: snps-dw-apb-uart: add Allwinner A523=
")
  4d2d95432f1e2 ("dt-bindings: serial: snps-dw-apb-uart: add Allwinner H616=
")
  4ad25aeb5b21e ("dt-bindings: serial: snps-dw-apb-uart: add ambarella,cv75=
-uart")

=66rom the tty tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --cc Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index 532392dd54cf1,1e41fb8d359ef..0000000000000
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@@ -60,7 -59,10 +59,11 @@@ properties
            - const: renesas,rzn1-uart
        - items:
            - enum:
+               - allwinner,sun20i-d1-uart
+               - allwinner,sun50i-h616-uart
+               - allwinner,sun55i-a523-uart
 +              - allwinner,sun60i-a733-uart
+               - ambarella,cv75-uart
                - anlogic,dr1v90-uart
                - brcm,bcm11351-dw-apb-uart
                - brcm,bcm21664-dw-apb-uart

--MPilBcLbjrb22ajf
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmspSDIACgkQJNaLcl1U
h9AF7Qf/U+WnRP3StoSb9AcHCNIa/+hAf4IyrF0d8C3eL/5xBjZWXEZ6QaYPamAr
aqcvQ9l/1Y5xtFPEDsaud0MlpzBZfLOrThPVwe+pE8mcJ75dAtv0ka+w6PU3fLl2
ffx6LJdLM/ppxJOcHXlKrk/7crKf3W47LTZYDVY+0iqfTRQAGVC78fYBDT/Ig2I4
s7TB6q6h3VQ0v4CBnCk4mUVqkSVOpwXjWjHU0NP8+kUAh7EGpxB0vQKgTiZUgQ22
8Tk9ejJusOFH8HzYriQcDUQLR0bpsjb8IRmaITV8jzj0pxA6LbfdqAli+9rQTuRd
AvqZ5m5UIElQ/LmvqJp8PuIWn9H4wA==
=mW/5
-----END PGP SIGNATURE-----

--MPilBcLbjrb22ajf--
