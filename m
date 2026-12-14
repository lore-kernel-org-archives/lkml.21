Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797263453;
	b=g1mS7Rp72j4ekqGu7sJCoCP75uBdoaN3Nh+1XQutrzjv7Q5SJnefNYUmlTEAI5C6fx2P
	 e/tBP6qvaZqaeWK30T/Eja0JLnN/21cnD3npA8ME5Xuj7mzq/LYnR2p2jghAepyY8Wpp2
	 5hqwKAEKWQ0BiXvrEwpNSAR7IIyfvScX/iJibAfR3tmh0OjhvgVMV/L/1X2QCSS61tE6q
	 xx7ygfanwbSOfaNSAtdRczwMg8gJJfg3m6f2UaA17Y40hCDWrHxk0m2H71GMx7sxKs+FR
	 19qrFTqy9yDCBWnHP1q+rRcmgqedFl0UW4XBWfiTLzDSt3YnIUfXNZ8Gne83BENHvfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797263453;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=+QLefJVl4SGFPB3JYZn1izqpjLxYsrHxQpaixRozUZM=;
	b=URBfRx9syszBN9ZdJkhM/ysJWwvSRF4khpDVPS4UzMfW3HnQueAENA1Z+mrV77yVi/q2
	 DKv04WwEIlGONee8Jrd3gt6yTneUgubnQrVWaMBHEHqTIC3IKat9BDVR040jPplb9fDpc
	 N1kKojepzN8Jwbd4T8h1EVIY8dB1xXy73cj/54JZI4Sw9Aq48/e7mx25BxtjKuqLmhF0d
	 Urpx3CzTYwIMBmVYXiqQueE8V/N6UKeMtpdlC7BiJLpy5F0LZubBHz7fBD0Bm4IBpHjJZ
	 TL1k2SfwyN+HCNSCG0gUtPoudICHGQx2nmdeYhFWoATPItbmwbMG1ni8RhSsGErW85Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5K7YYtD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54023606A32C;
	Mon, 14 Dec 2026 15:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M5K7YYtD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E5B51F01566;
	Mon, 14 Dec 2026 15:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797263452;
	bh=+QLefJVl4SGFPB3JYZn1izqpjLxYsrHxQpaixRozUZM=;
	h=Date:From:To:Cc:Subject;
	b=M5K7YYtDgVWDSokOfM8BXHhi62jf7RNBGffCfIv4dyE3wa1jnONrEzLynqWmArXLI
	 bnupArFJNIjO/9egEWWnfEoVqAQZjmnPwA7v11vNr7id+p6mnzc6NrZeUDl1FkmUKl
	 uZpA9LO45R/KtkQ6DJ5bi1/R3pYsp2odBGeOOgR/e9RO8j3EH7Ag4dKiCmy+kZ98MC
	 OCV1MuoUJsPu0L82Me/5ntmAuu+3lFC9YRYdaWlu5dmUKDa/eW3IWamez7Do9zphKa
	 ZIOPHyTNXAwZfmibI1oHVI8/6f8uZrCidmJolI7Gm4NGH4o4nyMouVjw4rrRgx21+C
	 b4bI3hvw5endA==
Date: Mon, 14 Dec 2026 15:50:48 +0000
From: Mark Brown <broonie@kernel.org>
To: Jeff Johnson <jjohnson@kernel.org>,
	Ath10k List <ath10k@lists.infradead.org>
Cc: Chaitanya Tata <chaitanya@dotstarsystems.com>,
	Jeff Johnson <jeff.johnson@oss.qualcomm.com>,
	Linus Torvalds <torvalds@linux-foundation.org>,
	Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>
Subject: linux-next: manual merge of the ath-next tree with the origin tree
Message-ID: <ayAQWAuyw-oFl4Us@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="O8Xv/aFUVXB+2gXM"
Content-Disposition: inline


--O8Xv/aFUVXB+2gXM
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the ath-next tree got a conflict in:

  drivers/net/wireless/ath/ath10k/core.c

between commit:

  13781efe819fd ("ath10: set 'hw_restart_disconnect' for qca6174 hw3.2")

=66rom the origin tree and commit:

  eff7ba2cb5fbe ("wifi: ath10k: disconnect stations on every firmware resta=
rt")

=66rom the ath-next tree.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/net/wireless/ath/ath10k/core.c
index 1eb85e9edfe6e,2a7ca7109c8b7..0000000000000
--- a/drivers/net/wireless/ath/ath10k/core.c
+++ b/drivers/net/wireless/ath/ath10k/core.c
@@@ -100,7 -100,6 +100,6 @@@ static const struct ath10k_hw_params at
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D true,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -141,7 -140,6 +140,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D true,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -183,7 -181,6 +181,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -220,7 -217,6 +217,6 @@@
  		.bmi_large_size_download =3D true,
  		.supports_peer_stats_info =3D true,
  		.dynamic_sar_support =3D true,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -261,7 -257,6 +257,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -302,7 -297,6 +297,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -343,7 -337,6 +337,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -388,7 -381,6 +381,6 @@@
  		.tx_stats_over_pktlog =3D false,
  		.supports_peer_stats_info =3D true,
  		.dynamic_sar_support =3D true,
- 		.hw_restart_disconnect =3D true,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D true,
@@@ -435,7 -427,6 +427,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -488,7 -479,6 +479,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -539,7 -529,6 +529,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -580,7 -569,6 +569,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -623,7 -611,6 +611,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -665,7 -652,6 +652,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -699,7 -685,6 +685,6 @@@
  		.uart_pin_workaround =3D true,
  		.credit_size_workaround =3D true,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -747,7 -732,6 +732,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D false,
- 		.hw_restart_disconnect =3D false,
  		.use_fw_tx_credits =3D true,
  		.delay_unmap_buffer =3D false,
  		.mcast_frame_registration =3D false,
@@@ -784,7 -768,6 +768,6 @@@
  		.credit_size_workaround =3D false,
  		.tx_stats_over_pktlog =3D false,
  		.dynamic_sar_support =3D true,
- 		.hw_restart_disconnect =3D true,
  		.use_fw_tx_credits =3D false,
  		.delay_unmap_buffer =3D true,
  		.mcast_frame_registration =3D false,
@@@ -3027,6 -3010,7 +3010,6 @@@ int ath10k_core_start(struct ath10k *ar
  	clear_bit(ATH10K_FLAG_CRASH_FLUSH, &ar->dev_flags);
 =20
  	ar->running_fw =3D fw;
 -	ar->thermal.broken =3D false;
 =20
  	if (!test_bit(ATH10K_FW_FEATURE_NON_BMI,
  		      ar->running_fw->fw_file.fw_features)) {

--O8Xv/aFUVXB+2gXM
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsgEFgACgkQJNaLcl1U
h9DVGAf8C0UGjxZbcF1M/C0a6uMtG4ZVvFVeXgsDKKsH4j7u6CWePQ5blerdfYdu
0RPUlbP+wUpdFjg+Erxi8smjQP/TAvlVcKSIwldcWVEAq9KQLTV163vmh7Btjd8G
QSJ78bnsrj+pXohYOFBq4iJH6vtz5/IsFw1uU/7/DSRgJLt4RSZ9wGef3svH5jz2
EnY9UL/yRZUN7KMnxaa2ShFHES2Xy3zIsbZwG3WSZ2TPsg4LQwXjlgGYRGG80sM7
+LJSTMYJXAYFM2yMmqlxeFnf3lopJxY7PukMllfdDePbBVBbgV8Gco7ln1XUiOiS
+Mgur+JW6n0UPb7Ktx1j2JibfXmKzA==
=Pci6
-----END PGP SIGNATURE-----

--O8Xv/aFUVXB+2gXM--
