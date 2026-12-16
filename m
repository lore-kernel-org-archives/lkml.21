Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.27
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429707;
	b=IPpPgdDk0mvWdcMhz3SegxdTp8gslZSOvzsBEIZPS6HUaf1UAREKIZlChDBSaNP4GWvp
	 07XaYvbXkIGi4uEWD8iXY82loubiqRAfYHPKMYqHXbv55qEBOphC+wt39EshJ0EhsteJ5
	 1t1urZNSH9tkiFSrt0falmMWZoR93Xxum8YPFwPBrvIwAtdJfjGqBvyO9zl4BkGjAZHdx
	 2CeXiXUvpWFOE4sLxfa6uKgTZ16U1SEd9ndLls89M6Do6rgFtNfRHhiK+Z8RBYzku7qcH
	 r1UxkDlmVJ1+uF69/b+wf3kos1DdIcpXmNAEM3i/QUE31sKgarbn+22SfRPNYoJjcMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429707;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EKq6ZD8CEchhiw1FaThwBR/W3KR+EvmhT/wxWiTeCuQ=;
	b=X5jwE34lbbNyr6lup6PRBlXTnD635SbZ4/BBx2EVHC7GrsHEUWEeU55H2l5yDrsfisjC
	 GS0fTGse+oFPoJSH0US+v90d1ug8xJG9esd0oMoG23U9nGwwd4onfvWzQljUrFClk2oMZ
	 DNlQktXYY7GfuM4Kj53f8VFYxAX0UbcCNXExrJXNPUneu50PSzR9Q6U01yUo8o+99MfYu
	 27o1EdPU9imoxuYXyTig0FSI/oQNDPOAZ8irxR+ZmVrAlonZBXBEge45s3LmBK+489HAc
	 mcT0qQnsktc/s2fxlFz/USh7jrWP3pfVh4Hvv469xxxWbjvYcLLIybDjr2qV0XZQscw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=khMSrTjy;
	arc=none smtp.remote-ip=109.224.244.27
Received: from mail-24427.protonmail.ch (mail-24427.protonmail.ch [109.224.244.27])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4690F606A31D
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4690F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=khMSrTjy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797429695; x=1797688895;
	bh=EKq6ZD8CEchhiw1FaThwBR/W3KR+EvmhT/wxWiTeCuQ=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=khMSrTjy9gMtZ0oi8pIk1JrpxBzMFUQ1UD64drppjb/Ofkt7CSrPUreRa/em9cUQf
	 KQEF8KR1/3UPOHgo2pXNa8MjRC11wQcMEjY2pWOaoOjkiZfCymSWtkGWy+r9300/I0
	 xtHp/ZObBLrWRWMBwtYGUk7SwmDcflVmQ7aZPqB9qprFV2FOdeeOl2lNX8j8DRS6xo
	 7Qa+sot/SDj85pa9Vkd1uxdmTn/0AmtoQAwDQywBLAgSDeJ+Yt7SD5MEm9w+GuN50g
	 US8Xl93Z46mudlrnZSEMc4lNDz9qgDx0QgHSh0v03QHuwr5opPazLu5iI1TD3a6srO
	 dVX+L++qQCzXw==
Date: Wed, 16 Dec 2026 14:01:31 +0000
To: Liam Girdwood <lgirdwood@gmail.com>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mark Brown <broonie@kernel.org>, Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>, Matthias Brugger <matthias.bgg@gmail.com>, AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, "linux-sound@vger.kernel.org" <linux-sound@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "linux-arm-kernel@lists.infradead.org" <linux-arm-kernel@lists.infradead.org>, "linux-mediatek@lists.infradead.org" <linux-mediatek@lists.infradead.org>, Shunli Wang <shunli.wang@mediatek.com>
Subject: [PATCH] ASoC: mediatek: mt8183-mt6358: Release optional headset OF node
Message-ID: <11YKocYijlsci1Cnp7Tfn9ctX2TSgpbnDD23riINNvR2L6J_41H7Erzu6jZ2flkWUU52IGqRUy44dQeR0ADCQXwetQvnwy8zARObwhKhbJY=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: b87c8350655577cbe46370defe8cf456c19d3133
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

The optional headset codec node is stored in a static DAI link, but the
existing cleanup handles only the platform, EC codec, and HDMI codec
nodes. The headset reference survives both failure and device removal.

Register managed cleanup when the headset node exists, and clear the
static pointer after card teardown. A QEMU KUnit test checks the optional-
node path.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 11c0269017b2 ("ASoC: Mediatek: MT8183: Add machine driver with TS3A2=
27")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 .../mt8183/mt8183-mt6358-ts3a227-max98357.c        | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/sound/soc/mediatek/mt8183/mt8183-mt6358-ts3a227-max98357.c b/s=
ound/soc/mediatek/mt8183/mt8183-mt6358-ts3a227-max98357.c
index e46f832cd60c1632b8c9cfdd459517557eec7314..b460e5d9e7232b37875de9422bb=
6db865eb60c69 100644
--- a/sound/soc/mediatek/mt8183/mt8183-mt6358-ts3a227-max98357.c
+++ b/sound/soc/mediatek/mt8183/mt8183-mt6358-ts3a227-max98357.c
@@ -695,6 +695,16 @@ static struct snd_soc_aux_dev mt8183_mt6358_ts3a227_ma=
x98357_headset_dev =3D {
 =09.init =3D mt8183_mt6358_ts3a227_max98357_headset_init,
 };
=20
+static void mt8183_ts3a227_put_headset_node(void *data)
+{
+=09struct snd_soc_card *card =3D data;
+
+=09of_node_put(mt8183_mt6358_ts3a227_max98357_headset_dev.dlc.of_node);
+=09mt8183_mt6358_ts3a227_max98357_headset_dev.dlc.of_node =3D NULL;
+=09card->aux_dev =3D NULL;
+=09card->num_aux_devs =3D 0;
+}
+
 static int
 mt8183_mt6358_ts3a227_max98357_dev_probe(struct platform_device *pdev)
 {
@@ -801,6 +811,10 @@ mt8183_mt6358_ts3a227_max98357_dev_probe(struct platfo=
rm_device *pdev)
 =09if (mt8183_mt6358_ts3a227_max98357_headset_dev.dlc.of_node) {
 =09=09card->aux_dev =3D &mt8183_mt6358_ts3a227_max98357_headset_dev;
 =09=09card->num_aux_devs =3D 1;
+=09=09ret =3D devm_add_action_or_reset(&pdev->dev,
+=09=09=09=09=09mt8183_ts3a227_put_headset_node, card);
+=09=09if (ret)
+=09=09=09goto out;
 =09}
=20
 =09priv =3D devm_kzalloc_obj(&pdev->dev, *priv);

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
--=20
2.54.0 (Apple Git-157)


