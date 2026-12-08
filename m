Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758285;
	b=eHVuzCQSwgQ5A20xu/LX0mKEbxV9gsm+JnCPzRldkNQ6M0/RuKdRIi7OUSZPsixUlD35
	 Ja8uy4QRl/qNoxRTPgvwSZI9BfqHABwDo72rS9lPaqImr24f+ordePrWocPNTFBRszzaK
	 43iHs/FgLlUSL4cG2wMTE6z/hsk/ZjcfTcdYNpG5bTk3JfMeYDgC/48cDZDAKD63TzYVt
	 Ox4EiImHRjei+oistID5+IkpyQAOsKI+Wxy9l1jBsVLiGlI6QOlM0VTuAkx97INkwUJ67
	 R0f/Pz3FtGPIa5vc2Da4rEwoJ95wBePJlAVOW0ZBF1r3DY0hplUbEyqKrgO76vf3AQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758285;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yonw7Ut2TQRE7qtkDaUlGn88DVDGk5pvlzjuWs5P2Mg=;
	b=SI52qqHjydSnkSOyDo8blp6Xvp/O73GgHypuxNmmY5N0i81de1cX2jFIZy7VVkNF/VAV
	 E2Tzpwibaj+1CRgHInzYEaBZUIGiltMMJLJ9SwV5vTjhLqz+RVBS/NotJaLRT5XPuLD22
	 wbjeA0eU9Imok4hqFQzJHzQV1neStsfIMFx3N1Nq4AfGMS+c4JXWq1S/+zoTYw7nScv6E
	 5gnkJoY/eEzfkjNt9pf5eeCAh9B7OHe3lVJZIRm/ZUjPaEmS9ncIwQMS53wJRvngKCxWH
	 Akodmmn5TimIiHs9zrQ3qdMDC8iBPgM5fZi0U50OaYrdSgay63EJyS1xUC2psTUHxTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+7JEFbT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97AF8606A32D;
	Tue,  8 Dec 2026 19:31:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X+7JEFbT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 538351F0092B;
	Tue,  8 Dec 2026 19:31:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796758285;
	bh=yonw7Ut2TQRE7qtkDaUlGn88DVDGk5pvlzjuWs5P2Mg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X+7JEFbTMohND6uFOOv3WfW3p7lcYUSIY64rwIxbD+7f5ALIv3kxPtK2ZRGoEgkaa
	 EhypjM5gB3n3lJn0orMVxezqDcu2LyJnAYJxvKoteBNBOlGjZ4SSghjpAuHYktj5OP
	 YonCfbSpNR7x8LLHnX1EmlL0X/wd9o6s+W+Dd2oFljm5+6+t3SDBN/XmWp8E5xY/Nw
	 UmNLEOlvRNEfVuc3Uk/NoGJD5bCFthfni3JXLuGI0NMlphNACdCTtVo3Az0c2OsWa6
	 WGlEBvG6w99d6ASUHH4Come7ScsN0nQVrEZIpp9yM8uMDvlaLZGo5j46HNbaAYLyGj
	 KEsihtDiZS4oQ==
Date: Tue, 8 Dec 2026 19:31:21 +0000
From: Conor Dooley <conor@kernel.org>
To: Emfox Zhou <emfox@debian.org>
Cc: linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, robh@kernel.org, krzk+dt@kernel.org,
	conor+dt@kernel.org, arnd@arndb.de, daniel@thingy.jp,
	romain.perier@gmail.com
Subject: Re: [PATCH 1/4] dt-bindings: vendor-prefixes: add FFalcon Technology
Message-ID: <20261208-anyway-kindred-167c3ef8fbc0@spud>
References: <20261208073144.2257688-1-emfox@debian.org>
 <20261208073144.2257688-2-emfox@debian.org>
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
	protocol="application/pgp-signature"; boundary="FO4ms4Ppqop78YTw"
Content-Disposition: inline
In-Reply-To: <20261208073144.2257688-2-emfox@debian.org>

--FO4ms4Ppqop78YTw
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 08, 2026 at 03:31:41PM +0800, Emfox Zhou wrote:
> FFalcon Technology is the company behind the FFALCON televisions, which
> are sold as TCL FFALCON. TCL is its largest shareholder but it is a
> separate company, and the "tcl" prefix is already taken by Toby
> Churchill Ltd.
>=20
> Signed-off-by: Emfox Zhou <emfox@debian.org>

Link: https://ffalcon.com.au/

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

> ---
>  Documentation/devicetree/bindings/vendor-prefixes.yaml | 2 ++
>  1 file changed, 2 insertions(+)
>=20
> diff --git a/Documentation/devicetree/bindings/vendor-prefixes.yaml b/Doc=
umentation/devicetree/bindings/vendor-prefixes.yaml
> index 5471a06f9..aad42b2e9 100644
> --- a/Documentation/devicetree/bindings/vendor-prefixes.yaml
> +++ b/Documentation/devicetree/bindings/vendor-prefixes.yaml
> @@ -610,6 +610,8 @@ patternProperties:
>      description: Shenzhen Feixin Photoelectic Co., Ltd
>    "^feiyang,.*":
>      description: Shenzhen Fly Young Technology Co.,LTD.
> +  "^ffalcon,.*":
> +    description: FFalcon Technology
>    "^fii,.*":
>      description: Foxconn Industrial Internet
>    "^firefly,.*":

--FO4ms4Ppqop78YTw
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxhbCQAKCRB4tDGHoIJi
0qldAQDg8XbSaWONDxDayC68t6i1CWlgRf0wBXP6AOcwtCmAbQD8D8HWAVxERVSR
iDI1JOjf3YsfUQcoaY/aRNOliaZyYAA=
=GB9l
-----END PGP SIGNATURE-----

--FO4ms4Ppqop78YTw--
