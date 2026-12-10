Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912951;
	b=QN8Sfy1jbVEOsBqUpckYUSawkdzXZsIATdI1HUK/uQXqc7kNQbCtc8BQ0v6gQX3ohoCj
	 aMlyfqpV5AXC7KZ6CmOsAFR08Owq1DnPlQFi3PeWgEaJqcCEG9Ga/AyP1tfDDFvfWvk2i
	 pKwY7f2V7FcBb76w/rda5n0UkYYSlM4DfinlxPYN9Cm9uiP3xs/UMMg6Eau+qaz/Ktdpj
	 g6yd9+p4RL/jkyfs/BzkigIusv1hy4tet2JUdJWsRWeQBP9YkvFE6F7ZJh2VT8hC/uyja
	 k0pUjGeieKKWMNbpMFGDIDOm0f12D33IlXEYLXCkHHdbSguV5oLSbqdZGQRgSXxuDzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912951;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition;
	bh=7BrB8MC0Ho0an1TMySUYOEQyleSmEKqn8dQrRPDOpkg=;
	b=USuJQrTxUq8HPoPjgUP5CypdMsE5ggOno9e04AlqoOzbUXzsx+nAsYG1a/WZwzGAhVUF
	 blBxeybCvWMHH2Ut2+ajSEa68q1yqrDqApo79dyvu7wLA3GiQLCV5cZxLGwLLHu9jBYd4
	 YU/9z6irsJkqVD0Ebt3TX6OHRnFxVvwF99If5raWFyumGcfFD48db+1sKf6f+CSZdmmr0
	 6P+gT47IksONKTIJ8anoSifDA9t5f5al08r8qPCEMJmo0yKAl6AhhR5A0ouXZqAn3D0ZQ
	 UsHqVJv9INWq+LOICmrI7WBXYjN6FOSBSoKfmgCqYS2ZAyPuswJCJgs5Yhdto7dmCfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TiYqDMne;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27198606A325;
	Thu, 10 Dec 2026 14:29:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TiYqDMne
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39CAA1F0092B;
	Thu, 10 Dec 2026 14:29:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796912950;
	bh=7BrB8MC0Ho0an1TMySUYOEQyleSmEKqn8dQrRPDOpkg=;
	h=Date:From:To:Cc:Subject;
	b=TiYqDMneRH9UGEOsuAcJtJDV+Q5BtFkriJtGLCBXafRGuTealK7+ZJ8mibFx5ScQD
	 qCW4U6PgHgE1SIY2HEdt/CQfrgqkW8D6M41EjWQCYV6zhFzXhaBIsPRqzHgdqPkcq2
	 vyuCmc26Ni+dqQgSRIJZgrhBSCzRiiz+qaJ6rPEQGeSqfCSsnQ9x3GevfuD4wGhJlU
	 yLig+6jDfN4lmuJNYJBBpiCz16TpX7Rq0V+GLx+LNrr/3bojQ7857LAjYyAfmQ4ouN
	 O11/bl9DmXr9+Uwl/8u8ptVlQTyjuJx2diLMz04UHpliEQbL8IvpZuL/0dN2KEk5n7
	 np1fJkV2mqxsQ==
Date: Thu, 10 Dec 2026 14:29:06 +0000
From: Mark Brown <broonie@kernel.org>
To: Danilo Krummrich <dakr@kernel.org>, Dave Airlie <airlied@redhat.com>,
	DRI <dri-devel@lists.freedesktop.org>
Cc: Linux Kernel Mailing List <linux-kernel@vger.kernel.org>,
	Linux Next Mailing List <linux-next@vger.kernel.org>,
	Pengpeng Hou <hppiscas@163.com>,
	=?iso-8859-1?Q?Rapha=EBl?= Gallais-Pou <raphael.gallais-pou@foss.st.com>
Subject: linux-next: manual merge of the drm-tip tree with the drm tree
Message-ID: <axq3MliwtNjjHPNt@sirena.org.uk>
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
	protocol="application/pgp-signature"; boundary="YyIf7Zr0my9aeEKC"
Content-Disposition: inline


--YyIf7Zr0my9aeEKC
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

Hi all,

Today's linux-next merge of the drm-tip tree got conflicts in:

  drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
  drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c

between commit:

  500905638f35e ("Merge tag 'drm-rust-next-2026-12-08' of https://gitlab.fr=
eedesktop.org/drm/rust/kernel into drm-next")

=66rom the drm tree and commit:

  35501a67cc239 ("drm/stm: select REGMAP_MMIO")

=66rom the drm-tip tree.  This went wose than I'd hoped, I think I might
merge drm-tip before drm tomorrow, that seems more likely to DTRT.

I fixed it up (see below) and can carry the fix as necessary. This
is now fixed as far as linux-next is concerned, but any non trivial
conflicts should be mentioned to your upstream maintainer when your tree
is submitted for merging.  You may also want to consider cooperating
with the maintainer of the conflicting tree to minimise any particularly
complex conflicts.

diff --combined drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
index bce1ff1d00a47,1410476da4b77..0000000000000
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_backlight.c
@@@ -119,20 -119,79 +119,20 @@@ int get_brightness_range(const struct a
  }
  EXPORT_IF_KUNIT(get_brightness_range);
 =20
 -/* Rescale userspace [0..max] to the firmware curve's [0..255]. */
 -static inline u32 scale_input_to_fw(int max, u64 input)
 -{
 -	return DIV_ROUND_CLOSEST_ULL(input * AMDGPU_MAX_BL_LEVEL, max);
 -}
 -
 -/* Rescale from [0..AMDGPU_MAX_BL_LEVEL] to [0..max] */
 -static inline u32 scale_fw_to_input(int max, u64 input)
 -{
 -	return DIV_ROUND_CLOSEST_ULL(input * max, AMDGPU_MAX_BL_LEVEL);
 -}
 -
 -static u32 backlight_signal_to_luminance(const struct amdgpu_dm_backlight=
_caps *caps,
 -					 u32 signal)
 -{
 -	u32 lower_signal, upper_signal;
 -	u32 lower_lum, upper_lum;
 -	int i;
 -
 -	if (!caps->data_points)
 -		return DIV_ROUND_CLOSEST(signal * 100, AMDGPU_MAX_BL_LEVEL);
 -
 -	if (signal < caps->luminance_data[0].input_signal) {
 -		lower_signal =3D 0;
 -		lower_lum =3D 0;
 -		upper_signal =3D caps->luminance_data[0].input_signal;
 -		upper_lum =3D caps->luminance_data[0].luminance;
 -	} else if (signal >=3D
 -		   caps->luminance_data[caps->data_points - 1].input_signal) {
 -		lower_signal =3D caps->luminance_data[caps->data_points - 1].input_sign=
al;
 -		lower_lum =3D caps->luminance_data[caps->data_points - 1].luminance;
 -		upper_signal =3D caps->max_input_signal;
 -		upper_lum =3D 100;
 -	} else {
 -		for (i =3D 1;
 -		     i < caps->data_points &&
 -		     signal > caps->luminance_data[i].input_signal;
 -		     i++)
 -			;
 -
 -		lower_signal =3D caps->luminance_data[i - 1].input_signal;
 -		upper_signal =3D caps->luminance_data[i].input_signal;
 -		lower_lum =3D caps->luminance_data[i - 1].luminance;
 -		upper_lum =3D caps->luminance_data[i].luminance;
 -	}
 -
 -	if (upper_signal =3D=3D lower_signal)
 -		return upper_lum;
 -
 -	return lower_lum + DIV_ROUND_CLOSEST((upper_lum - lower_lum) *
 -					     (signal - lower_signal),
 -					     upper_signal - lower_signal);
 -}
 -
 +/*
 + * The power module maps the percentage to nits or, through its LUT built=
 from
 + * the ATIF curve, to PWM, so pass userspace's [0..max] through linearly.
 + */
  STATIC_IFN_KUNIT
  u32 convert_brightness_to_millipercent(const struct amdgpu_dm_backlight_c=
aps *caps,
  				       u32 user_brightness)
  {
  	unsigned int min, max;
 -	u32 signal, luminance;
 =20
  	if (!get_brightness_range(caps, &min, &max))
 -		return DIV_ROUND_CLOSEST_ULL((u64)user_brightness * 100000,
 -					     MAX_BACKLIGHT_LEVEL);
 +		max =3D MAX_BACKLIGHT_LEVEL;
 =20
 -	user_brightness =3D clamp(user_brightness, min, max);
 -	if (amdgpu_dc_debug_mask & DC_DISABLE_CUSTOM_BRIGHTNESS_CURVE)
 -		return DIV_ROUND_CLOSEST_ULL((u64)user_brightness * 100000, max);
 -
 -	signal =3D scale_input_to_fw(max, user_brightness);
 -	luminance =3D backlight_signal_to_luminance(caps, signal);
 -
 -	return min_t(u32, luminance * 1000, 100000);
 +	return DIV_ROUND_CLOSEST_ULL((u64)min(user_brightness, max) * 100000, ma=
x);
  }
  EXPORT_IF_KUNIT(convert_brightness_to_millipercent);
 =20
diff --combined drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backl=
ight_test.c
index dcbfbca607f1f,1feb82d85722c..0000000000000
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/tests/amdgpu_dm_backlight_test.c
@@@ -1335,29 -1335,6 +1335,29 @@@ static void dm_test_brightness_to_milli
  	KUNIT_EXPECT_EQ(test, convert_brightness_to_millipercent(NULL, 32768), 5=
0001U);
  }
 =20
 +/**
 + * dm_test_brightness_to_millipercent_aux - Test AUX brightness to millip=
ercent
 + * @test: The KUnit test context
 + *
 + * Over AUX the user level runs over 0..1000 * aux_max_input_signal and m=
aps
 + * linearly to 0..100%, with no curve even when ATIF gives one
 + */
 +static void dm_test_brightness_to_millipercent_aux(struct kunit *test)
 +{
 +	struct amdgpu_dm_backlight_caps caps =3D {};
 +
 +	caps.aux_support =3D true;
 +	caps.aux_min_input_signal =3D 1;
 +	caps.aux_max_input_signal =3D 512;
 +	caps.data_points =3D 1;
 +	caps.luminance_data[0].input_signal =3D 128;
 +	caps.luminance_data[0].luminance =3D 10;
 +
 +	KUNIT_EXPECT_EQ(test, convert_brightness_to_millipercent(&caps, 0), 0U);
 +	KUNIT_EXPECT_EQ(test, convert_brightness_to_millipercent(&caps, 256000),=
 50000U);
 +	KUNIT_EXPECT_EQ(test, convert_brightness_to_millipercent(&caps, 512000),=
 100000U);
 +}
 +
  /**
   * dm_test_millipercent_to_user_pwm - Test PWM millipercent back to brigh=
tness
   * @test: The KUnit test context
@@@ -1962,7 -1939,6 +1962,7 @@@ static struct kunit_case dm_backlight_t
  	KUNIT_CASE(dm_test_brightness_to_user_midpoint_pwm),
  	/* convert_brightness_to_millipercent / convert_millipercent_to_user */
  	KUNIT_CASE(dm_test_brightness_to_millipercent_pwm),
 +	KUNIT_CASE(dm_test_brightness_to_millipercent_aux),
  	KUNIT_CASE(dm_test_millipercent_to_user_pwm),
  	KUNIT_CASE(dm_test_brightness_to_user_above_max),
  	KUNIT_CASE(dm_test_brightness_range_zero_signals),

--YyIf7Zr0my9aeEKC
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsatzEACgkQJNaLcl1U
h9Bl2Qf/dhquskMSTEIKrwpTLZ1msHoKSRNrmw0bBlL77YYTgLAqIk/oWPkq71Qv
1dHwu94li6pK9saXO2+ysyDq+qEZ7m66DWZZD2zvKYqYeYDcNpUWrTocbSRpnAe7
QOq62jguFB436j32OX0f6tsjKfOcwEDp8v9BvkuHNjc/q21xi2AHEYt3czTF1atG
2gH6/gUTQYe54SBDqEGLHOJUGDnmEpOmF8oZZaEkC/AAlAOUrxcLiNjDn7UZ1NXE
sGs1bCYeEk7NLEIyPg19CNDl0mtgi8ZO3J3m9YO3/PnwHglfypLp7McY17lTrmq/
NyHPXXR6+NRy6OjNSliylrKbVDvwtQ==
=9KRQ
-----END PGP SIGNATURE-----

--YyIf7Zr0my9aeEKC--
