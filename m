Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343807;
	b=hb1hi8QbcfH8ARxn8ZhMTXXB7N5yq2Gjll8PLzIGpfIjQI7eDCSe8e+oum2/XQCjoXk1
	 gOByC/OZQibBztFtNmA3MnfuW3xA2L18ij5WVdA/HzP3VoBhHAncMFe9nuhfr6djoShqA
	 RuZzgLbppzuApKGluDG7wu8UwsbW4OCg2ZGgKi1P9Dkspy04kMfbrcfvKnlo8pkph5gUT
	 xdyxfrbg3zgM07rGPdzefR0amqvTd7vAfLwv4tv3XU/P8wpQOIP19pDGcAfm+nogYYnxV
	 NKTcak4X0CMZjxTQeh3S1X5yMcOZRXTkk6h0Wd5v9bmBWAFfIYKpg4nm9fMdq0PMSyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343807;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=NpyHhprYHa+iE6hsMZfRsV9THkTtyKTJ6an5NCkBAnc=;
	b=XiZXYs+xrxu+BtfO1+zzGw7F/r7IMsts125E1vqUvMzVJTQWWefNuVSyQVcOzVJagp3q
	 ZwVsUvS05U0ZZt+TQxHNh3UmAUOaef5FEbDPqsz+k5vqFuOX/+vBcigc+sceb+i4REL8h
	 5cZY+bJ1Vb/INQm8YD/MjMP/Tp/UtO16gZGMpCeiqE5UfswRYBFwbhVuV0106+sB6avan
	 pGzLRlSTaZVJ60cuYEy216EZs6ePa724Gav5RCMHg8XACwg6GBgzpRPAafNRraIJ/2tCi
	 jSgb2UkMsG6nAOGjHYkbuD6x2DKNzbOCBi+cpxWI9e59mfOdu6Yu7URLcRwvsp4zizg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4Z8d79w;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6A0606A31D;
	Tue, 15 Dec 2026 14:10:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A4Z8d79w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A98021F01564;
	Tue, 15 Dec 2026 14:10:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797343807;
	bh=NpyHhprYHa+iE6hsMZfRsV9THkTtyKTJ6an5NCkBAnc=;
	h=Date:From:To:Cc:Subject;
	b=A4Z8d79wtIJ4Opnrd+40KwTxNvZlIvQu1KE9sCtMbDIinMI0Q+9byB+xURd7qBqhV
	 xA5aVDmfZ24kPSCAHH96MlKH5yWipzQQZXzYAfkoeKIA3onog6lmNIdlaon/jQPCjZ
	 +1OJcKV9bQ4Ysbtj9KWxvuGB/1VOsioYBxKIzTiv3vDLkfGTjz4M0DuhuzqvQfI6OM
	 IlhYEealUMsCRXXpUTdrKrfNm0aj6Ry0f3YYXYaYuKtPluQVgocOPxeQZKeMe1h1KB
	 IcMZPg0QXp6Df5HYmwhkFMnCZoWK6+thNs2r8OpincqFF86qMf1dz5Du5oRPF6w+hI
	 +Y9jicBN92Afw==
Date: Tue, 15 Dec 2026 14:10:03 +0000
From: Mark Brown <broonie@kernel.org>
To: Greg KH <greg@kroah.com>
Cc: Chen-Yu Tsai <wens@csie.org>, Chen-Yu Tsai <wens@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Long Zhao <longzhao@ambarella.com>,
	Maxime Ripard <mripard@kernel.org>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Subject: linux-next: manual merge of the tty tree with the sunxi tree
Message-ID: <ayFKOx80R0vtY-Fi@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="rXj2Y2Q0yHE5+C9M"
Content-Disposition: inline


--rXj2Y2Q0yHE5+C9M
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the tty tree got a conflict in:

  Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml

between commit:

  beb5c3add70d8 ("dt-bindings: serial: snps-dw-apb-uart: Add Allwinner A733=
")

=66rom the sunxi tree and commit:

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
index 532392dd54cf1,f380cb0237a96..0000000000000
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@@ -60,7 -59,7 +59,8 @@@ properties
            - const: renesas,rzn1-uart
        - items:
            - enum:
 +              - allwinner,sun60i-a733-uart
+               - ambarella,cv75-uart
                - anlogic,dr1v90-uart
                - brcm,bcm11351-dw-apb-uart
                - brcm,bcm21664-dw-apb-uart

--rXj2Y2Q0yHE5+C9M
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmshSjoACgkQJNaLcl1U
h9BQ3gf/ZkT22YWtsLU2vmg4fw9ivMTiMtMUDqQXJCCUe59niWdxB7XTZUnb3oJ+
lZHn0hd3i8EPOoKAabQtQxpotrp2WXOREpxaN/A9JZh0qU+ZDxbRvdO6+t0pHg3k
rORjx3M2X9WVR5h/eSu6GFfOC3knRscL8a1dRzK8mqJSdwG5uj3Nmn0+Mz631UgB
B7UUmDczUpwE+nWyoeAtIaYI3ZncIN7m338yo4jw6Hs/6CpgOStamvGmeSH8n7ia
rwCXcdOWhG3uz6ggX25BdaHkng5KJfbKuc9qTu/GgPOXZ6KxGLWLMcp/DGdnrqki
gzwCdy6WX+0JiPg1ZXDa7YMRezmuQw==
=LiKc
-----END PGP SIGNATURE-----

--rXj2Y2Q0yHE5+C9M--
