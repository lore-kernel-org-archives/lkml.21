Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796669159;
	b=PDz9KsO1bHFcLsbvFQIwMfeqzE833rgd2JnynB0Ldbu3iyRUKVIkyg2LGGHUltnS9y5e
	 cy6skf/Jxqu4Yue0jqW9y9sf0i3yFfttTR+q+f9q0f48neIBbr7Uv8AEKsDTUpKdg8vX1
	 fEl6gFiK8Ct1b3gmWcRQArpS3BwlvOSHws/yohWdwusjlA8nzmiMD+5lOMEVRoe3O5cBX
	 fJoEw7Qgj7NBtrkkFak60cQy9NFJbKJrF8CHJ/NMPnCXxt7Fl9iOYGdx8WTiZ0eA9ImnQ
	 uIHNcXjf1V8uYAmB7BTLHkD+wAR6CC+uyGM8lcrdHcgKtMJXCqk94QsDh4ZdE5If4CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796669159;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8qLrXZ9ymbwk1LkOZFBNLzK58hm1tnaBYXKSscFCVdM=;
	b=YjZHv/mfpY1sGixzxO2ef6SO7zA8jIcd/FZ2EUxxec/hxOvj5jSH4sAWSADUON3aYd62
	 T2Tvx/3JwlCLFJa54UGfO4GGtTgBnpEfI75A9jZFMJFHp/vJnJZLFssctTP/uOA2Ksdn5
	 kzfYBMHSGmO5oUkudgptc0J3mqx+yem2rYipRfb9RLHfclsPMFEQTnjNaG+XfN3zza2PA
	 50N4IZiraofIfdVy/F+JoauAKoag1w2ot+teLQWPEojCPL3/cAXLJIWPjnW5gnZFVzuiV
	 edCZxW32Ngyg57j5pVuI+L84QTJNN0qlvZr2jxJi7p1/yFBSexa6PgtiKvC8wzBchXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRgUrGOn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA325606A32D;
	Mon,  7 Dec 2026 18:45:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VRgUrGOn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C27A01F00A04;
	Mon,  7 Dec 2026 18:45:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796669159;
	bh=8qLrXZ9ymbwk1LkOZFBNLzK58hm1tnaBYXKSscFCVdM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VRgUrGOn/Hy440lZAQkIuSGH1pqqJMSU22XFJOobjkyjlwindGdTi21e+yILiaiRJ
	 fIBKWL9Ic41Ii4P+lui0TWUrj3I4y4owhtLfJPuBC3bV9kNcbNCQbzOd2BH2M3+GkQ
	 YaY2hrKxn+lSaGBdNsSoXTj9OCbQos722qkatBUdPwr5Gz/apzlRESVN39w51NpjFI
	 AdWw9F+rBv8QxC9qBrPxmAKcu1MtdPxc0zIp+SeMOy0ICFxxwmdgaOL9gu5B/LtntM
	 AF5qwPrJVLL9SDcF6MAeS1038Uw53Fl5z71HS4xQcfqZVFp/3edWK1OvV3PchGz7D6
	 x2LUvNaQ7+P5w==
Date: Mon, 7 Dec 2026 18:45:52 +0000
From: Conor Dooley <conor@kernel.org>
To: Rob Herring <robh@kernel.org>
Cc: Leo Yu-Chi Liang <leo.liang@sifive.com>,
	Mayuresh Chitale <mchitale@gmail.com>,
	Anup Patel <anup@brainfault.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Samuel Holland <samuel.holland@sifive.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	linux-riscv@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linmin@eswincomputing.com,
	vincent.chen@sifive.com, luyulin@eswincomputing.com,
	pritesh.patel@einfochips.com, ganboing@gmail.com,
	dongxuyang@eswincomputing.com, pinkesh.vaghela@einfochips.com,
	nick.hu@sifive.com, eric.lin@sifive.com,
	huangyifeng@eswincomputing.com, darshan.prajapati@einfochips.com
Subject: Re: [PATCH 01/10] dt-bindings: riscv: Add SiFive pre-ratified trace
 components
Message-ID: <20261207-hardened-crane-6b0c585493e4@spud>
References: <20261126-send-preratified-trace-v1-0-1e686fd75be7@sifive.com>
 <20261126-send-preratified-trace-v1-1-1e686fd75be7@sifive.com>
 <20261207173107.GA1256361-robh@kernel.org>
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
	protocol="application/pgp-signature"; boundary="ys8rDYSY1mvkL7ag"
Content-Disposition: inline
In-Reply-To: <20261207173107.GA1256361-robh@kernel.org>

--ys8rDYSY1mvkL7ag
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 07, 2026 at 11:31:07AM -0600, Rob Herring wrote:
> On Thu, Nov 26, 2026 at 01:07:07AM -0800, Leo Yu-Chi Liang wrote:
> > From: Eric Lin <eric.lin@sifive.com>
> >=20
> > Add compatible strings for the SiFive pre-ratified encoder and funnel
> > trace components. These implement version 0.x of the RISC-V trace
> > specification and do not support the generic riscv,trace-component
> > fallback.
> >=20
> > A pre-ratified component with an embedded RAM sink can use a reserved
> > memory region for its trace buffer, as the sink registers restrict the
> > buffer to a single 4GB window. Add an optional memory-region property
> > for this.
> >=20
> > Co-developed-by: Nick Hu <nick.hu@sifive.com>
> > Signed-off-by: Nick Hu <nick.hu@sifive.com>
> > Co-developed-by: Vincent Chen <vincent.chen@sifive.com>
> > Signed-off-by: Vincent Chen <vincent.chen@sifive.com>
> > Signed-off-by: Eric Lin <eric.lin@sifive.com>
> > Signed-off-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
> > ---
> >  .../bindings/riscv/riscv,trace-component.yaml      | 96 ++++++++++++++=
++++++--
> >  1 file changed, 89 insertions(+), 7 deletions(-)
> >=20
> > diff --git a/Documentation/devicetree/bindings/riscv/riscv,trace-compon=
ent.yaml b/Documentation/devicetree/bindings/riscv/riscv,trace-component.ya=
ml
> > index bb519bc4a163..10660b8ce071 100644
> > --- a/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > +++ b/Documentation/devicetree/bindings/riscv/riscv,trace-component.yaml
> > @@ -16,16 +16,23 @@ description:
> >    The RISC-V trace components have implementation specific directed ac=
yclic
> >    graph style interdependency where output of one component serves as =
input
> >    to another component and certain components (such as funnel) can tak=
e inputs
> > -  from multiple components. The type and version of a RISC-V trace com=
ponent
> > -  can be discovered from it's IMPL memory mapped register hence compon=
ent
> > -  specific compatible strings are not needed.
> > +  from multiple components. While the type and version of a RISC-V tra=
ce component
> > +  can be discovered from it's IMPL memory mapped register, specific co=
mpatible strings
> > +  are used for pre-ratified trace components.

I don't love this rewording, it now reads like specific compatibles are
not needed at all for spec compliant devices. The old wording mentions
that component specific compatibles are not required, but device
specific ones still are, hence the qemu compatible rather than
"riscv,trace-component" in isolation. The new wording sounds like
specific compatibles of any kind are required only for pre-ratified
components. I think the SiFive stuff should come as an additional
sentence here, rather than rewording of anything related to the ratified
stuff.

Cheers,
Conor.

> > =20
> >  properties:
> >    compatible:
> > -    items:
> > -      - enum:
> > -          - qemu,trace-component
> > -      - const: riscv,trace-component
> > +    oneOf:
> > +      - items:
> > +          - enum:
> > +              - qemu,trace-component
> > +          - const: riscv,trace-component
> > +      - items:
> > +          - const: sifive,trace-encoder0
> > +        description: SiFive Pre-ratified Encoder Trace Component
> > +      - items:
> > +          - const: sifive,trace-funnel0
> > +        description: SiFive Pre-ratified Funnel Trace Component

--ys8rDYSY1mvkL7ag
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxb+4AAKCRB4tDGHoIJi
0kbEAQDGOIwx8jiw55R7fdZ+LcNxbc/0RJa9Hdk8oz3ucd30pgEAiwBkGY4m2Ory
Xau+CjUioLOl5521/wWIQYFrRHHubww=
=QTo+
-----END PGP SIGNATURE-----

--ys8rDYSY1mvkL7ag--
