Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837780;
	b=N/ki27dUw4MmeebToGe5wyGjZReqyrDx0fqC6DeLz5f45TPTBhyEPxNu+5DDgKebTiWQ
	 gELrb8PPL696K8TkGX3b7/XprP1gF+SEIkrsaDKG1pyR2FnW7Dww80YbXe9Cfi3wVGYxt
	 uoaBbkGx6XOZZ7M41RWUUZMOApIZen2yntFeW6INKvFVuMGfMBcmvT+E/3BHSxLkp0fik
	 jr10XiiqUcIDKAF4M6ErPcGTVMoDNbeFOi0eNqYGCA6JIGMyla+1OfKQMZoLQTPkntppG
	 OhSHfAExLJ6bGS5DUpKuh8ltsG3vbb677SbINkn0k6d5pvB7yTsDBBZrm+ZQbg71uLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837780;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=VQQ5Ef2HkJmpJ+CT7S4zfRXDnwSpHFgpStFkrBht6G0=;
	b=ec0cpZHD09Yy2zr9TvFLGcC0ytlybb492OcDv/Bw42dnvqCbBlhOSwrA/G9TRROBRAgg
	 xdFw0ziP5aTuj2aTqb5t/aJ2rl7xqdaiO9r0xqV8tJD0NnlHBKiPUPGiAWoUbXnrCO7Mm
	 hJXsqfTvkqOeTrc31Y8AUWLDrnZhG7U/fmbzzp8vy4bk0qyQKcraVtebXJ378Ot4YjZtM
	 UOL1HcedeZpQ1k/8O8edQtIYW/yu9dv2KAEnTZwQdn619t4YNW+qcvkh2RPsKMfOVGolt
	 AsZk+eZpN92Q1sgLfIJGhaUrkKpJ1cigR9R1gI7a2GblBOzoSXOw4GUMq/DcXhgPonw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=ghoul.dev;
	spf=pass smtp.mailfrom=ghoul.dev;
	dkim=pass header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=pT6qjd5t;
	arc=none smtp.remote-ip=185.70.43.18
Received: from mail-4318.protonmail.ch (mail-4318.protonmail.ch [185.70.43.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1F1C606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 07:22:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1F1C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ghoul.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ghoul.dev header.i=@ghoul.dev header.a=rsa-sha256 header.s=protonmail2 header.b=pT6qjd5t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ghoul.dev;
	s=protonmail2; t=1797837775; x=1798096975;
	bh=VQQ5Ef2HkJmpJ+CT7S4zfRXDnwSpHFgpStFkrBht6G0=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=pT6qjd5tztZHxrVD29IbG7/KKKxBUxTtSia7iO6Gvpe17WuABQOrdYnVMa4lYcpZm
	 cPzo3VUiuUyZ6d3u6PiFd6A35p+JMF/wEM6DvzeCFfLy0LB2DChcRF6A9yGYhUFcIB
	 mA0rqdCO2/IJ0UinScP9d7n9JV1npMHi2WqLKBieHQ52aX5kVOx2Qqd1y0WhU9MNs7
	 y/zslz8M0ybTQBoyOYnRTB/7hE6iLHqytoVhK0Xj7IcxdnZk2JlMjWFAUhGLn4wZtY
	 Tc4ZADSKzoqS5GZz7MdhTzhL8hTJ9HWXfT2VW6LIne+O5D0h22bOftemx6JCRjEzkT
	 r+mBm2mRsSt7g==
Date: Mon, 21 Dec 2026 07:22:50 +0000
To: Corentin Chary <corentin.chary@gmail.com>, "Luke D. Jones" <luke@ljones.dev>, Denis Benato <denis.benato@linux.dev>, Hans de Goede <hansg@kernel.org>, =?utf-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
From: Ahmed Yaseen <yaseen@ghoul.dev>
Cc: platform-driver-x86@vger.kernel.org, linux-kernel@vger.kernel.org, kernel@lists.opengamingcollective.org, asusctl@lists.opengamingcollective.org, Ahmed Yaseen <yaseen@ghoul.dev>
Subject: [PATCH] platform/x86: asus-armoury: add TGP limits for FA401UM
Message-ID: <20261221-asus-armoury-fa401um-tgp-v1-1-b288fa32b9b0@ghoul.dev>
Feedback-ID: 177610485:user:proton
X-Pm-Message-ID: a7d076dc30b7e3bf3a9eea30a59091c27149c867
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

Add missing TGP limits for laptop model FA401UM.

Fixes: c55b84fa567e ("platform/x86: asus-armoury: add support for FA401UM")
Signed-off-by: Ahmed Yaseen <yaseen@ghoul.dev>
---
 drivers/platform/x86/asus-armoury.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/platform/x86/asus-armoury.h b/drivers/platform/x86/asu=
s-armoury.h
index 331c3bddf013..419ee41f1fca 100644
--- a/drivers/platform/x86/asus-armoury.h
+++ b/drivers/platform/x86/asus-armoury.h
@@ -491,6 +491,8 @@ static const struct dmi_system_id power_limits[] =3D {
 =09=09=09=09.nv_dynamic_boost_max =3D 15,
 =09=09=09=09.nv_temp_target_min =3D 75,
 =09=09=09=09.nv_temp_target_max =3D 87,
+=09=09=09=09.nv_tgp_min =3D 55,
+=09=09=09=09.nv_tgp_max =3D 95,
 =09=09=09},
 =09=09=09.dc_data =3D &(struct power_limits) {
 =09=09=09=09.ppt_pl1_spl_min =3D 25,

---
base-commit: 561661eadfca683c1d32746dbca951c60708cf75
change-id: 20261221-asus-armoury-fa401um-tgp-9a88207a084a

Best regards,
-- =20
Ahmed Yaseen <yaseen@ghoul.dev>


