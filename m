Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429930;
	b=RCO/73s0fA1O19Inf+9nxzBx8PT46jhIpPZ6fzpey2MXjnCHXiJPmsuPU3BhCc+7WP4D
	 6UiDzIRGeMyOUeOSEcNs/J22R8KmBNBN1gAbH+/jl0IlbMYkh3/sEfmG4rmL4i7INahFg
	 hgP/HovGyp2QV7LhrB97yE9dJoRY1+T92/hUvZ9au6+AIMiQ4QC6G2zrXQeRJlLSZ91da
	 RZLWNUyLsWsVZJlGZSzP8trqMt2YSLzDftK9AMjfWWK8m5OpcsowH+tcJlVKhppxzc63J
	 b0ChC0UDlhWKEHsZku1f0q+hnMV7FhsV3scqPI2GJiQ5zHYQC8f+Ya21BaGKnTK7bSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429930;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=muFDnpWgZ91jE6+Cr9UHXP+hFQDtQcKuYdlsBxnUHqg=;
	b=5NCeqitsCT0aSOPbLd5eXVsW9rZ1Sttgm7Vp5MGX6SBZiqnVUkFezXM706Zx9hL8vXR4
	 HJYvNXwxLj4ntFWs0Iy6f/aZOxNEA+S1XKUZWVodEF7n4fYPxlNfa9oIehee4N+wQZHmu
	 JbOVRN5Bl7N/PnkjJAk34funTkt3YLjJXdePOUzN9ragC1JjWS3gZfEJL5zPL3ECvbMsU
	 Lyscz1PTkaAmpG61uAy7+P1nQ29v0FSIsSyAqe7m3/uLw/brDFAP56m+thCcl2djhk2d0
	 hkYTXFdxLsWjQS7tJvOpYpqARMRQuMTTdCo8HV2DqZwMG9xwmtcloYyd2Z0KOFzTclA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=6vrh5pdo3vhlxbk2lypykxv5ni.protonmail2 header.b=xq41uCxa;
	arc=none smtp.remote-ip=185.70.43.167
Received: from mail-43167.protonmail.ch (mail-43167.protonmail.ch [185.70.43.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E51E2606A337
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E51E2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=6vrh5pdo3vhlxbk2lypykxv5ni.protonmail2 header.b=xq41uCxa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=6vrh5pdo3vhlxbk2lypykxv5ni.protonmail2; t=1797429918;
	x=1797689118; bh=muFDnpWgZ91jE6+Cr9UHXP+hFQDtQcKuYdlsBxnUHqg=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=xq41uCxa+y4gcE5+ZKfDpgU6H4H5tP0R72BSi7ToC1COtAT3HBtUhpROo0NYs3elw
	 5yvXgzGPwJTkxEXbd7mQGAvIfpKGWo2wP44GMeOG8yTchhCVsTZ9U2odTsR7rfimor
	 wIJA2j9k6kUDUuAILpCOXUjZ6hbRESLFyrqurq7XF0se6qZ/CLhi6q2u+kW+eGINbe
	 8Kbflhfka+F//ETmpGO5/Gvlfhu5eisPmB8oFEESLYPpJeaYHwCqiSNqx07ZTHLsAp
	 nj3ZAsZ4iRl5CPBgNTiTRfC2dZ78Go9Y8xkIcz50yvnHzwfboW8yvHbM1ZErAb18Xr
	 TCFz+zFifSv/Q==
Date: Wed, 16 Dec 2026 14:05:13 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, Alexandre Mergnat <amergnat@baylibre.com>
Subject: [PATCH] ASoC: mediatek: mt8365: Balance runtime PM on component registration failure
Message-ID: <gQMQu7FsLkXoQFXPvo95YHgExy6JB79DjV26buJHC8xCDzpr7hSjvGHtSjOsmtoyJhbPmMO_ABY-pCUGNzrE4yI08i4K1ytOw1QqBDGc4ss=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: 32e940cee0a0969f30f1a2b21bf8b91c5d3684ba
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

MT8365 AFE probe takes a runtime PM reference before registering the
component. Registration failure leaves that reference and the top clock
gate enabled.

Check the resume result and, on registration failure, close the clock gate
and put the runtime PM reference while suspending. A QEMU KUnit test
checks the usage count.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: e1991d102bc2 ("ASoC: mediatek: mt8365: Add the AFE driver support")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 sound/soc/mediatek/mt8365/mt8365-afe-pcm.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/sound/soc/mediatek/mt8365/mt8365-afe-pcm.c b/sound/soc/mediate=
k/mt8365/mt8365-afe-pcm.c
index 7e5c9ffb83147a7b391eec60276bd563477f356a..4ae7ae149fcd231ff92f7cd199f=
4cd6540002e68 100644
--- a/sound/soc/mediatek/mt8365/mt8365-afe-pcm.c
+++ b/sound/soc/mediatek/mt8365/mt8365-afe-pcm.c
@@ -2208,7 +2208,9 @@ static int mt8365_afe_pcm_dev_probe(struct platform_d=
evice *pdev)
 =09if (ret)
 =09=09return ret;
=20
-=09pm_runtime_get_sync(&pdev->dev);
+=09ret =3D pm_runtime_resume_and_get(&pdev->dev);
+=09if (ret)
+=09=09return ret;
 =09afe->reg_back_up_list =3D mt8365_afe_backup_list;
 =09afe->reg_back_up_list_num =3D ARRAY_SIZE(mt8365_afe_backup_list);
 =09afe->runtime_resume =3D mt8365_afe_runtime_resume;
@@ -2228,6 +2230,8 @@ static int mt8365_afe_pcm_dev_probe(struct platform_d=
evice *pdev)
 =09=09=09=09=09      afe->num_dai_drivers);
 =09if (ret) {
 =09=09dev_warn(dev, "err_platform\n");
+=09=09mt8365_afe_disable_top_cg(afe, MT8365_TOP_CG_AFE);
+=09=09pm_runtime_put_sync_suspend(&pdev->dev);
 =09=09return ret;
 =09}
=20

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


