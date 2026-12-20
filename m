Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797797858;
	b=TYYf6QNq7EIpVPgDVwR1tWJvR68pb3M2q3Cth3JDsb1JNv8Kky3IUK+9EoLCnqDzXtGV
	 FMUVXFvPAd/bxh2Da9fw+htydtUNRUO+Eeadw78XABCxUvYb59AAnTcb6gMRSbUMOJ03o
	 ogU8ciNcsrzjQR3kMx6aJDg9ptm3xoyLkA2TsikF2f7w/HJCp/XI9bTn5AavSeXiIvTMo
	 10aKqDE0f5KntUFXack9ZIm5MJ/viLTPklIQ2UGRN4wgeB+l+e0YumEKHQXSEaf5PgWMM
	 st/0cSVNKtm647oIi0gqQ1jhwOIAG1R9h8IMr/yREhYViRO8KXUZ25WbHdFbTvd+t/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797797858;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=qqCTGp4H2YaN8vVvEG5d71WJPuScc4c9GoolsKxfMvY=;
	b=QrLUB9zWveSspqJ9WWA7XBvN71UU3BITX+3Njc7vOTn4/AJsdqz27ctkcverVwjFtlWA
	 vm5jJj4UPKzp8JkyKOwgasibnwje2SEJNWFc7Z9fjmM54W9WPRay0zVINPCpdFyTHItSu
	 0izXX7wKeGQGKRYia18+le79gc9dIqMIaihs2ngKvRy+xjSWxEDQlZdO7Pufe8cmX5fsu
	 jmn/9w+haXQeL+axZhQW4zSTpF1Mxcb45sRIiLPOHl9YeQy5ONhHI9TlKOS32jjbzRXVq
	 w8NhZ5HZTG8OnDHqGWsjPelqL2nleJzM8CetdYCNgsXNJ7l+AjMUiBuMnU3VhPYfJ6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=XJnCprSN;
	arc=none smtp.remote-ip=185.70.43.20
Received: from mail-4320.protonmail.ch (mail-4320.protonmail.ch [185.70.43.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8978606A335
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 20:17:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8978606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=XJnCprSN
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1797797856; x=1798057056;
	bh=qqCTGp4H2YaN8vVvEG5d71WJPuScc4c9GoolsKxfMvY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=XJnCprSNNUNWciTxE6p+hh87K6SAZQAjosK4Ks7sR0H6e8585E0qrJ0nnt0AtsEhA
	 SZeAsJ5FySY+zgQgy1yLLQB1rw8DKtYAB0BVDp1F32btse+2i2S+ek3Xn9vbkxD+H/
	 SFSjmvAFLYHN2PM7JDka7NPtGY0AP60W+Npw0eWxzvTVU8XdoP3Y0nym8WPiLqmkCR
	 9H1Ll4ydcftCuquiiXSQHZchInjzcpwFudZiNaNfx6JpQorxyltnZqbt2xGs2DbZd6
	 Q6I2SvM+g8DW+boeqX54DOa7VN47pOmYlVXqrX08EmBxBd6tXou/HyLgmIUSQ6zc0s
	 tKDQpc/YrCeHw==
Date: Sun, 20 Dec 2026 20:17:31 +0000
To: Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org, asusctl@lists.opengamingcollective.org, Ahmed Yaseen <yaseen@ghoul.dev>
Subject: [PATCH 4/5] platform/asus: asus-armoury: add support for GU606AR
Message-ID: <20261221-asus-armoury-ppt-2026-12-v1-4-060c60965a68@ghoul.dev>
In-Reply-To: <20261221-asus-armoury-ppt-2026-12-v1-0-060c60965a68@ghoul.dev>
References: <20261221-asus-armoury-ppt-2026-12-v1-0-060c60965a68@ghoul.dev>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: d48935845ce2ab236100461e03d2bc2013a571bb
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Add TDP data for laptop model GU606AR.

Signed-off-by: Ahmed Yaseen <yaseen@ghoul.dev>
---
 drivers/platform/asus/asus-armoury.h | 26 ++++++++++++++++++++++++++
 1 file changed, 26 insertions(+)

diff --git a/drivers/platform/asus/asus-armoury.h b/drivers/platform/asus/a=
sus-armoury.h
index df5b1a1986ae..674af204e303 100644
--- a/drivers/platform/asus/asus-armoury.h
+++ b/drivers/platform/asus/asus-armoury.h
@@ -2071,6 +2071,32 @@ static const struct dmi_system_id power_limits[] =3D=
 {
 =09=09=09.requires_fan_curve =3D true,
 =09=09},
 =09},
+=09{
+=09=09.matches =3D {
+=09=09=09DMI_MATCH(DMI_BOARD_NAME, "GU606AR"),
+=09=09},
+=09=09.driver_data =3D &(struct power_data) {
+=09=09=09.ac_data =3D &(struct power_limits) {
+=09=09=09=09.ppt_pl1_spl_min =3D 60,
+=09=09=09=09.ppt_pl1_spl_max =3D 75,
+=09=09=09=09.ppt_pl2_sppt_min =3D 90,
+=09=09=09=09.ppt_pl2_sppt_max =3D 95,
+=09=09=09=09.nv_dynamic_boost_min =3D 5,
+=09=09=09=09.nv_dynamic_boost_max =3D 25,
+=09=09=09=09.nv_temp_target_min =3D 75,
+=09=09=09=09.nv_temp_target_max =3D 87,
+=09=09=09},
+=09=09=09.dc_data =3D &(struct power_limits) {
+=09=09=09=09.ppt_pl1_spl_min =3D 45,
+=09=09=09=09.ppt_pl1_spl_max =3D 60,
+=09=09=09=09.ppt_pl2_sppt_min =3D 60,
+=09=09=09=09.ppt_pl2_sppt_def =3D 90,
+=09=09=09=09.ppt_pl2_sppt_max =3D 95,
+=09=09=09=09.nv_temp_target_min =3D 75,
+=09=09=09=09.nv_temp_target_max =3D 87,
+=09=09=09},
+=09=09},
+=09},
 =09{
 =09=09.matches =3D {
 =09=09=09DMI_MATCH(DMI_BOARD_NAME, "GV301Q"),

--=20
2.56.1


