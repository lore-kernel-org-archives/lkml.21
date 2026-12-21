Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869877;
	b=NJxAWaEW02xwHhvqwQVO2ix3loGeBZc+r0NyDQn6r2qeidZvnxbfcZSX4Lu8YsCWavx1
	 DSnniY5VtEMSA4AGr92PvP/V5btxvTeWpeq6n8SD93h6eBYrHxxaeRbI709DzQaGlwfEU
	 2bjlVz4D63YyI/Rs/ZdKHaAJ9N9JJNSJsJdjYObPDqQI61k8UqzIyv47QJbIZ1ACw0j2z
	 JLqYc7Grrh5/VLcbnI0r7tQ8zvqHzkn2XLrDNndsGXnvvsiGVfTwuTkwoz2di84tHo+cZ
	 2x87+yQ91unoDfNr6lKQQqmh4bGEAAfo4f0GlfLgd/f7hcU7tswqYw+8T7f7NgXpVhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869877;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=g9BccaTaDTNBWOsv/WUPCzmFjXNM1/xHjI53/3xOwS4=;
	b=sR5jDBoofmEjkhA0O2idsDq/KdytoiFaJh4vZJlL5cVfbtlIMi93i4JaPNM9/TrZdrHl
	 dYAsVliVOcMxXXFPljft38/4z1TnOAN56eGsuriC1A0zmGloAO9faDbv0psKIYWk6EH8t
	 PPkM4iT0RD1DRJvvJJlLdmVG5eDL9IAyw703w056alP6D1O6KwDbFetlOKP+iHUlIuayT
	 Qf1LiiUt26joHzbBdHSXX7hRXbfEmWKve42TT7K+FOf1Xe0pswlCFf6V7TZ3RtZRv2OZQ
	 GGt+0NNIvxdsIV7BBn48dBYoXqGb21blJtbcDJE/4LKuqRbRniLcAmWwSnVIN2WxTOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9pw0GdA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFA66606A31A;
	Mon, 21 Dec 2026 16:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k9pw0GdA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 480AE1F000D9;
	Mon, 21 Dec 2026 16:17:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797869876;
	bh=g9BccaTaDTNBWOsv/WUPCzmFjXNM1/xHjI53/3xOwS4=;
	h=Date:From:To:Cc:Subject;
	b=k9pw0GdAyjTZhpcS9C9yRIQWpku1LDlLgfguNdQjPa6dYVrPKsFiOx3inQfM5/nKI
	 EqRtX2w5xuagH3VRh3VKmKSgcGNqdZiVa4pC23qjtqDLLdsvUaXD7osLMnBEptqhPv
	 wze9QEcQ/B/PbzedYa3HIIdj5blzmfxeb1Is+4z3uQmnspZJ1roCoDZ5SjxMu58Y+M
	 cN21ewd3tqx/DTMaGDwrPjqBNuEontjaDBhdqJin86ARvRYY37rxuldgCaB2kVsF2R
	 YPTw6qpJB4XSfbhmVnSAgizbfLx9j+jFhBAnOw5w9R7Ws2TurxpxUfPDC9598YLtmo
	 92ZEaCxXu7Vdg==
Date: Mon, 21 Dec 2026 16:17:51 +0000
From: Mark Brown <broonie@kernel.org>
To: Alexander Graf <graf@amazon.com>, Shivank Garg <shivankg@amd.com>,
	David Hildenbrand <david@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>, Pedro Falcato <pfalcato@suse.de>,
	Ankur Arora <ankur.a.arora@oracle.com>, Greg KH <greg@kroah.com>,
	Arnd Bergmann <arnd@arndb.de>
Cc: Mike Rapoport <rppt@kernel.org>, Vlastimil Babka <vbabka@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: build failure after merge of the char-misc tree
Message-ID: <aylRLzGVXHE_k7th@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="c8A3cuW44xugeNHP"
Content-Disposition: inline


--c8A3cuW44xugeNHP
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

After merging the char-misc tree, today's linux-next build (x86_64
allmodconfig) failed like this:

/tmp/next/build/drivers/virt/nitro_enclaves/ne_misc_dev.c:4500:8: error: us=
e of undeclared identifier 'PROCESS_PAGES_NON_PREEMPT_BATCH'
 4500 |                      PROCESS_PAGES_NON_PREEMPT_BATCH);
      |                      ^

Caused by commit

  2dba97359cd78 (nitro_enclaves: Add NE_ALLOC_MEMORY ioctl)

interacting with commit

  ba9ec212f5839 (mm/memory: drop PROCESS_PAGES_NON_PREEMPT_BATCH)

=66rom the mm tree.  I've fixed this up in a way that builds below but I'm
not sure that's a good idea, and the comment above the function
definitely needs a refresh - this needs some attention.

=46rom bb761ca5f1745a6b71937bb6e75b1742050b9455 Mon Sep 17 00:00:00 2001
=46rom: Mark Brown <broonie@kernel.org>
Date: Mon, 21 Dec 2026 16:12:19 +0000
Subject: [PATCH] nitro_enclaves: Fix up merge with mm

/tmp/next/build/drivers/virt/nitro_enclaves/ne_misc_dev.c:4500:8: error: us=
e of undeclared identifier 'PROCESS_PAGES_NON_PREEMPT_BATCH'
 4500 |                      PROCESS_PAGES_NON_PREEMPT_BATCH);
      |                      ^

Signed-off-by: Mark Brown <broonie@kernel.org>
---
 drivers/virt/nitro_enclaves/ne_misc_dev.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro=
_enclaves/ne_misc_dev.c
index e131502560683..5c8921169347d 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -4493,11 +4493,7 @@ static int ne_zero_span(void *arg, struct page *page=
, u64 off, u64 len)
  */
 static unsigned long ne_zero_span_pages(void)
 {
-	if (preempt_model_preemptible())
-		return NE_ZERO_SPAN_PAGES;
-
-	return min_t(unsigned long, NE_ZERO_SPAN_PAGES,
-		     PROCESS_PAGES_NON_PREEMPT_BATCH);
+	return IS_ENABLED(CONFIG_PREEMPTION) ? NE_ZERO_SPAN_PAGES : 1;
 }
=20
 /**
--=20
2.47.3


--c8A3cuW44xugeNHP
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmspUS4ACgkQJNaLcl1U
h9C41Qf+OkRkj8aRYjNaNkkdTHQOtmQHeXGZd1YlEyoelnh6OAIsd8kaNcZb5hwQ
y4amC+zmLAjdt+eVtQtRzcfW/DYwtaKjaFYm+CFblbYP11Q/KZTOKgtrUgnK/JgD
MBIPsT2SWpNzm1J7p4Q63DA0vL/fm15DfO2KmEhYQKlxmNNVKOvSHpVuzmkZTWyG
m18L42z6aLHAnO0CAdEe/0BedrhM+SkeRIivKLv76rGEQykSxa/dXOUjpqCNCBQJ
VEJrv2yLMG4bmLDrs5FhF/Z+VkDx/uIkwJO1RCfI63bvs3prsIFls0JTXLwI77qO
GrE1E2LcYZ7+o1w+Huyu7/fVT3NrMg==
=wnOV
-----END PGP SIGNATURE-----

--c8A3cuW44xugeNHP--
