Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798378733;
	b=FWmlDNJuzIXUXYwNBvBjUN4AsiuECxs2u/Mzfx2PoyroWUUX20lNgYt/c83v8U8OJQVn
	 J7kvbkeJbl3CNkbNWfuXdg4YB3Ybdle+pwe4RCM4rMd4Fb+rQWtC/HnfypNPIUQ9Vq+f8
	 YF7+PmIPFHCZ7wie+oSW67M4CzLW7PKtYNHz3vzw6kNNSvDzc/ay6tV5tJCMxem3lIRkX
	 VrMM5xtlj6tU6TXsAg7qIkWL7TRYzXkptcKBVcCagO2gDaJ6lfo6n1DGZkl6Zcyz6J8eO
	 5GXR+By3nhbuE7h0fA8/sUxYVPz3aFRWdkUVxfNgktDmUcdDgn/AHUSBFfL2ynrCjYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798378733;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=xKTvwwmTFEVl6+DhgjXGhr+k5YuPZCTWG9mfUr4ALMw=;
	b=oJkr0gWbgeouM+qzpg7YtJNB22TMA+MzkuI6JbmgEUb19X88Ik6pAk5vnCd5xn6FAse9
	 v5VBMvQl/hKEBn0A2OpouPWGiFJ1WtdnKEGCLXakNNMIN5rOm70TQ7hV5ghosW5ffZAb9
	 XBBkBD1mkGMOX9cz+EEBj4NPJ5T/WSHbQkiU4AWdGkJyD26bX3z2rAX65GYD9/2kISXe9
	 8rpAzKjMMCbFyXFP4QFVnU/ZGCl3XItKvmWZSi3Kmf5QY0JmoHvK4xb/EHh5+Qdl6mbAj
	 /3A/idd8vXco7KTwOIvQTCLn64F55rzGvVhPhjnXdn4qIOcGHGEQOyXvrnxjkxr6eFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b="L/hE+xpj";
	arc=none smtp.remote-ip=185.70.43.18
Received: from mail-4318.protonmail.ch (mail-4318.protonmail.ch [185.70.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9154C606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9154C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=L/hE+xpj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1798378730; x=1798637930;
	bh=xKTvwwmTFEVl6+DhgjXGhr+k5YuPZCTWG9mfUr4ALMw=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=L/hE+xpjCXU4JK+Hdab1f2eeCesoxMiqyhzNPZEB0twu4Cv4Yw2VxBqXs9AayEhFW
	 9sO2XP6pMzhbpqz6cWygXWEdPhBI8+waGx3Q7Eds5gS+TV5NWouqeAWls/1Mk30Yzc
	 mue0wcsdNwUgip97BrtVTQthppaNksHnKZuV7/ylaX03GFXuX2gXUM3CkSnlyigKIo
	 wWaqjRB9Nnbn8rX9pgjA4HEUcOApl2PhrRmquURG5d0Fsy3b+jXgOwZOw9A+x49Dl2
	 rWL2CpHhCnYEfxfLPEXmiQeBvmEJbpmUTLL1Shi3AWj3OW80HzkIV9/lgMikZWv49w
	 hoTD6SkA8CGjw==
Date: Sun, 27 Dec 2026 13:38:40 +0000
To: Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org, asusctl@lists.opengamingcollective.org, Ahmed Yaseen <yaseen@ghoul.dev>
Subject: [PATCH 1/2] platform/asus: asus-armoury: add power limits quirk for FX608JMI
Message-ID: <20261227-asus-armoury-gu405ap-fx608jmi-v1-1-606b320b946f@ghoul.dev>
In-Reply-To: <20261227-asus-armoury-gu405ap-fx608jmi-v1-0-606b320b946f@ghoul.dev>
References: <20261227-asus-armoury-gu405ap-fx608jmi-v1-0-606b320b946f@ghoul.dev>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: b402a540a31be93dac3fbd2c245e1f9555a142dc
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

Add power limits for the ASUS TUF Gaming F16 (2025) FX608JMI. The limits
are taken from the device's ThrottleGear XML.

Link: https://github.com/OpenGamingCollective/asusctl/issues/124
Signed-off-by: Ahmed Yaseen <yaseen@ghoul.dev>
---
 drivers/platform/asus/asus-armoury.h | 25 +++++++++++++++++++++++++
 1 file changed, 25 insertions(+)

diff --git a/drivers/platform/asus/asus-armoury.h b/drivers/platform/asus/a=
sus-armoury.h
index 723cbec85915..3bf0e4910216 100644
--- a/drivers/platform/asus/asus-armoury.h
+++ b/drivers/platform/asus/asus-armoury.h
@@ -1201,6 +1201,31 @@ static const struct dmi_system_id power_limits[] =3D=
 {
 =09=09=09.requires_fan_curve =3D true,
 =09=09},
 =09},
+=09{
+=09=09.matches =3D {
+=09=09=09DMI_MATCH(DMI_BOARD_NAME, "FX608JMI"),
+=09=09},
+=09=09.driver_data =3D &(struct power_data) {
+=09=09=09.ac_data =3D &(struct power_limits) {
+=09=09=09=09.ppt_pl1_spl_min =3D 28,
+=09=09=09=09.ppt_pl1_spl_max =3D 70,
+=09=09=09=09.ppt_pl2_sppt_min =3D 32,
+=09=09=09=09.ppt_pl2_sppt_max =3D 90,
+=09=09=09=09.nv_dynamic_boost_min =3D 10,
+=09=09=09=09.nv_dynamic_boost_max =3D 15,
+=09=09=09=09.nv_temp_target_min =3D 75,
+=09=09=09=09.nv_temp_target_max =3D 87,
+=09=09=09},
+=09=09=09.dc_data =3D &(struct power_limits) {
+=09=09=09=09.ppt_pl1_spl_min =3D 25,
+=09=09=09=09.ppt_pl1_spl_max =3D 53,
+=09=09=09=09.ppt_pl2_sppt_min =3D 25,
+=09=09=09=09.ppt_pl2_sppt_max =3D 60,
+=09=09=09=09.nv_temp_target_min =3D 75,
+=09=09=09=09.nv_temp_target_max =3D 87,
+=09=09=09},
+=09=09},
+=09},
 =09{
 =09=09.matches =3D {
 =09=09=09DMI_MATCH(DMI_BOARD_NAME, "FX608JPR"),

--=20
2.56.1


