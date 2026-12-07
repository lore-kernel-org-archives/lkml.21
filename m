Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651224;
	b=WrzhRhswaS94itnoD6kPZT4XLZIWyQNpx7ju0TxNjg1VI+MJnLZswqgWHGfnphvArNDk
	 P/yXPfq7/ySztb3VQOgww2Z+lQVbqtyngGscUE4SgNUnVN4QRDCFlIYRgZVf7ykBKFBbP
	 pQ0h7giyJSBg7cUomic1f1+8P7dogeQJ0kaC/B5T9yi7OJQ9NaibAOTsQf2br4dy1w8n+
	 LmWMbFgNU97GxlAk45oB183UeUUSmqpO4Z2BXVsOCkkie1jLLD86nsuyaU8KN1Q4J48Gc
	 Dzc2g2yppnHDD8s4sflnxHycOkmSHxYTepa/DB8UXsWWJ674Pxv6Ga5AGI4thUVfy1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651224;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=E2m1qTQAbChAN/rvGferd+XxHmMpxthN/qnpwhBRCBw=;
	b=DTFpmQfUQZPfgr1ajyyom7yq6HK8iM2ZPD45sqfO88xRN/fdxTIeqGSHTDmVnjFpeRnI
	 ku8BH42kQHbbMq2hIQW0nUf3HWH/pE0U7N9xsIWahqBLAnuK7Eb21VydwvcRMYoIZE4Eq
	 sT23270leKcf5bwUdHhjWj2pWiGJtS1jA3RdVHa55RyUhIZcSngfjsbHt8WIbHLhxnW7b
	 iHkfjySFCRPSUHh13Icn6go7FWHgIgT4FAgaXKD4yEH7LyNPBrCdbKJmn88RFD0EPwdPW
	 C5IUA6L0c+xAaWt3NrkaTPoyDsG2NopYc/0bQgc07K12/ste1mkwWT6HzV/LHcj9Ojw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbUvYDtX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459A5606A31D;
	Mon,  7 Dec 2026 13:47:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dbUvYDtX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A29261F0093B;
	Mon,  7 Dec 2026 13:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651224;
	bh=E2m1qTQAbChAN/rvGferd+XxHmMpxthN/qnpwhBRCBw=;
	h=Date:From:To:Cc:Subject;
	b=dbUvYDtX8bdj0zjX4fnwrHVNKOwQmBueiv2cg33VNMIF2oWs4LAEKbhOGXZv5CF8o
	 1J2+IYdUr3GKzgyDLvBcUQF58HXuUj+CyX62n5xCakxGjAJqNH5F+huRxy1l9Nnevw
	 wK9HQGbY6y7J68w3JjlH/WYIQfWhL6wlLelyLv+bE5lUpraapWmK7JGxjolrfvJhVu
	 PGKzAWY6lNhF58+YMkm5tnhW5pWNTuVWsXwj+qvzerP8AW0E8MuQ2KJQYoGL4WV6mD
	 jy+kvDmXux5PbvNXW5lkJ3AvUEtEFWiR29Xr8f667TMHxD9ukaJzzNZcXC7fYkqc9T
	 IRoo2XpUkbATw==
Date: Mon, 7 Dec 2026 13:47:00 +0000
From: Mark Brown <broonie@kernel.org>
To: Colin Cross <ccross@android.com>, Thierry Reding <treding@nvidia.com>
Cc: Kees Cook <kees@kernel.org>, Kees Cook <kees+treewide@kernel.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Waiman Long <longman@redhat.com>
Subject: linux-next: manual merge of the tegra tree with the origin tree
Message-ID: <axa41JoPK-G25iaR@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="eayMVEtd4nvJ/DBr"
Content-Disposition: inline


--eayMVEtd4nvJ/DBr
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the tegra tree got a conflict in:

  drivers/firmware/tegra/bpmp.c

between commit:

  4dd10fbbeb9c3 ("treewide: Convert devm_kmalloc() family to the devm_kmall=
oc_obj() family")

=66rom the origin tree and commit:

  cf747c0738cf7 ("firmware: tegra: bpmp: Make atomic_tx_lock a raw_spinlock=
")

=66rom the tegra tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/firmware/tegra/bpmp.c
index 5fbd6a3e69e09,339a33cb4dd75..0000000000000
--- a/drivers/firmware/tegra/bpmp.c
+++ b/drivers/firmware/tegra/bpmp.c
@@@ -18,6 -18,10 +18,10 @@@
  #include <soc/tegra/bpmp-abi.h>
  #include <soc/tegra/ivc.h>
 =20
+ #include <dt-bindings/clock/nvidia,tegra238.h>
+ #include <dt-bindings/clock/nvidia,tegra264.h>
+ #include <dt-bindings/clock/tegra234-clock.h>
+=20
  #include "bpmp-private.h"
 =20
  #define MSG_ACK		BIT(0)
@@@ -365,16 -369,16 +369,16 @@@ int tegra_bpmp_transfer_atomic(struct t
 =20
  	channel =3D bpmp->tx_channel;
 =20
- 	spin_lock(&bpmp->atomic_tx_lock);
+ 	raw_spin_lock(&bpmp->atomic_tx_lock);
 =20
  	err =3D tegra_bpmp_channel_write(channel, msg->mrq, MSG_ACK,
  				       msg->tx.data, msg->tx.size);
  	if (err < 0) {
- 		spin_unlock(&bpmp->atomic_tx_lock);
+ 		raw_spin_unlock(&bpmp->atomic_tx_lock);
  		return err;
  	}
 =20
- 	spin_unlock(&bpmp->atomic_tx_lock);
+ 	raw_spin_unlock(&bpmp->atomic_tx_lock);
 =20
  	err =3D tegra_bpmp_ring_doorbell(bpmp);
  	if (err < 0)
@@@ -509,7 -513,7 +513,7 @@@ int tegra_bpmp_request_mrq(struct tegra
  	if (!handler)
  		return -EINVAL;
 =20
 -	entry =3D devm_kzalloc(bpmp->dev, sizeof(*entry), GFP_KERNEL);
 +	entry =3D devm_kzalloc_obj(bpmp->dev, *entry);
  	if (!entry)
  		return -ENOMEM;
 =20
@@@ -740,7 -744,7 +744,7 @@@ static int tegra_bpmp_probe(struct plat
  	size_t size;
  	int err;
 =20
 -	bpmp =3D devm_kzalloc(&pdev->dev, sizeof(*bpmp), GFP_KERNEL);
 +	bpmp =3D devm_kzalloc_obj(&pdev->dev, *bpmp);
  	if (!bpmp)
  		return -ENOMEM;
 =20
@@@ -763,18 -767,20 +767,18 @@@
  	if (!bpmp->threaded.busy)
  		return -ENOMEM;
 =20
- 	spin_lock_init(&bpmp->atomic_tx_lock);
+ 	raw_spin_lock_init(&bpmp->atomic_tx_lock);
 -	bpmp->tx_channel =3D devm_kzalloc(&pdev->dev, sizeof(*bpmp->tx_channel),
 -					GFP_KERNEL);
 +	bpmp->tx_channel =3D devm_kzalloc_obj(&pdev->dev, *bpmp->tx_channel);
  	if (!bpmp->tx_channel)
  		return -ENOMEM;
 =20
 -	bpmp->rx_channel =3D devm_kzalloc(&pdev->dev, sizeof(*bpmp->rx_channel),
 -	                                GFP_KERNEL);
 +	bpmp->rx_channel =3D devm_kzalloc_obj(&pdev->dev, *bpmp->rx_channel);
  	if (!bpmp->rx_channel)
  		return -ENOMEM;
 =20
 -	bpmp->threaded_channels =3D devm_kcalloc(&pdev->dev, bpmp->threaded.coun=
t,
 -					       sizeof(*bpmp->threaded_channels),
 -					       GFP_KERNEL);
 +	bpmp->threaded_channels =3D devm_kzalloc_objs(&pdev->dev,
 +						    *bpmp->threaded_channels,
 +						    bpmp->threaded.count);
  	if (!bpmp->threaded_channels)
  		return -ENOMEM;
 =20
@@@ -869,25 -875,44 +873,44 @@@ static const struct dev_pm_ops tegra_bp
  #if IS_ENABLED(CONFIG_ARCH_TEGRA_186_SOC) || \
      IS_ENABLED(CONFIG_ARCH_TEGRA_194_SOC) || \
      IS_ENABLED(CONFIG_ARCH_TEGRA_234_SOC) || \
+     IS_ENABLED(CONFIG_ARCH_TEGRA_238_SOC) || \
      IS_ENABLED(CONFIG_ARCH_TEGRA_264_SOC)
+ #define TEGRA186_BPMP_SOC_COMMON					\
+ 	.channels =3D {							\
+ 		.cpu_tx =3D {						\
+ 			.offset =3D 3,					\
+ 			.timeout =3D 60 * USEC_PER_SEC,			\
+ 		},							\
+ 		.thread =3D {						\
+ 			.offset =3D 0,					\
+ 			.count =3D 3,					\
+ 			.timeout =3D 600 * USEC_PER_SEC,			\
+ 		},							\
+ 		.cpu_rx =3D {						\
+ 			.offset =3D 13,					\
+ 			.timeout =3D 0,					\
+ 		},							\
+ 	},								\
+ 	.ops =3D &tegra186_bpmp_ops,					\
+ 	.num_resets =3D 193
+=20
  static const struct tegra_bpmp_soc tegra186_soc =3D {
- 	.channels =3D {
- 		.cpu_tx =3D {
- 			.offset =3D 3,
- 			.timeout =3D 60 * USEC_PER_SEC,
- 		},
- 		.thread =3D {
- 			.offset =3D 0,
- 			.count =3D 3,
- 			.timeout =3D 600 * USEC_PER_SEC,
- 		},
- 		.cpu_rx =3D {
- 			.offset =3D 13,
- 			.timeout =3D 0,
- 		},
- 	},
- 	.ops =3D &tegra186_bpmp_ops,
- 	.num_resets =3D 193,
+ 	TEGRA186_BPMP_SOC_COMMON,
+ };
+=20
+ static const struct tegra_bpmp_soc tegra234_soc =3D {
+ 	TEGRA186_BPMP_SOC_COMMON,
+ 	.emc_clk_id =3D TEGRA234_CLK_EMC,
+ };
+=20
+ static const struct tegra_bpmp_soc tegra238_soc =3D {
+ 	TEGRA186_BPMP_SOC_COMMON,
+ 	.emc_clk_id =3D TEGRA238_CLK_EMC,
+ };
+=20
+ static const struct tegra_bpmp_soc tegra264_soc =3D {
+ 	TEGRA186_BPMP_SOC_COMMON,
+ 	.emc_clk_id =3D TEGRA264_CLK_EMC,
  };
  #endif
 =20
@@@ -918,8 -943,12 +941,12 @@@ static const struct of_device_id tegra_
  #if IS_ENABLED(CONFIG_ARCH_TEGRA_186_SOC) || \
      IS_ENABLED(CONFIG_ARCH_TEGRA_194_SOC) || \
      IS_ENABLED(CONFIG_ARCH_TEGRA_234_SOC) || \
+     IS_ENABLED(CONFIG_ARCH_TEGRA_238_SOC) || \
      IS_ENABLED(CONFIG_ARCH_TEGRA_264_SOC)
  	{ .compatible =3D "nvidia,tegra186-bpmp", .data =3D &tegra186_soc },
+ 	{ .compatible =3D "nvidia,tegra234-bpmp", .data =3D &tegra234_soc },
+ 	{ .compatible =3D "nvidia,tegra238-bpmp", .data =3D &tegra238_soc },
+ 	{ .compatible =3D "nvidia,tegra264-bpmp", .data =3D &tegra264_soc },
  #endif
  #if IS_ENABLED(CONFIG_ARCH_TEGRA_210_SOC)
  	{ .compatible =3D "nvidia,tegra210-bpmp", .data =3D &tegra210_soc },

--eayMVEtd4nvJ/DBr
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsWuNMACgkQJNaLcl1U
h9B1oQf8D1kXc/GtwVHcHIq+pcUnx2/BB1YrIAa95ntN0YpPGniqCun/9spUEBpd
+THmI7mrYykG1vh8cM3kWeQkoCWhNrQBB+vnKTBlSED1BrSYllhhytujJuEYUaXo
taZV/5UKzlVi6vY4kWwwfqcKxLzjkoJ/SjwwzD86G0Iyxv49quosQ0NZ1JbcWtlU
k7t4kQljtSnO/4g6H/AlmOabQ1vOuRDH4j/KYRVuzqBA1PXTUSqVrHB3ELI789HQ
pJ+rIEaYe0nKWUJFppw6pUFmJN4WUblb3SGbgjAjd9fmPbMyFejZ3pOx7Ly/SdWw
RRqrXWazLS9YjDJ7beeVnxSwOcIeAQ==
=gbVk
-----END PGP SIGNATURE-----

--eayMVEtd4nvJ/DBr--
