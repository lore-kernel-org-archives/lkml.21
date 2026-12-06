Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796596841;
	b=S2HSEGeq5zZAGy3BwZZKwQaC8wAy4hRqTiqiai9LcUDNBSxd2DCvSJCPOvv0ycQJougs
	 VRwWibkaG4ROTMLOUJYMMr/tbvJMr2PBjg4AQzlaYjjYhvPcI8ydAY9hy4JdyX9tFa/D5
	 aytNwBSUtZH53NOOl0/DnLSzHa7MBuZQMrcxUfCtoALCe4Zy+xrtdVepQrFqRKUttRqKn
	 2GHY3vdPmn6ZqGFqwuLo5N9jCtNOXc5gNdj7qzGSNIdCD1B30hxWW0pgKp+wDgYfiZYHK
	 zCbyHudyomAW8s1Bc1ExmB3zoWIYIGIROD+r/z/fxCVXY+5S4EhiL8aQE3Rq5b4sLgw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796596841;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pQIGembZrOhrOIwUIvzw/0Ke3PTWdIUyrNCuALQjJeI=;
	b=Z5P+Epood/ONAKPlPbagUnNiuxG1CQrUDxrkuDM3eovzSXOB0PtNiBG9zCA5ghM98O7x
	 2Oxhq3xGFZejXLzc7qy8zs0OpqGs1YqxeqNacbdBdCWCtKAQF2vrNp/BNYKphxifAmZmJ
	 9chafelzr/ugsVr6EhrNsf+TwDY4Vv5GTTYWpgOdS4+9gqMsbg4gmbi0IN9VIJ8eWgjy3
	 h5r38c92qVL81JlPUpnfax504gUrBPlKMr8k1B246lqiCoo3aWuttODqwhBm0wotk83n0
	 vwaNSEdBYUHGm9JBWvxfTK2fcNJiM+joejvzVeZ1mP2NBco56nPbgF4NcaiU7gf1BWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Takd/aFd";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E692606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 22:40:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Takd/aFd
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796596841;
	b=M57U61JHAeuM6WHLmQvbneg3ifGreYLg5ITHAmj1Q7cmGJAHApPyEBMPQXhuUe1TnRNe
	 KuPxSo6nLU5gc1Cv4tGdJcbBBfMJt/HpNA2QrqHmhNAn7J1oVKKjDfKjI3k+uqJ9f8OVw
	 sJByodpccg879YOx57TokhYPVikDhHyOxI/eB0Vkh6+v0xpucBvUnxT2nlw0z834V6H46
	 5dXhdIGusNWRxCYwhVBwBMMazDDFLhuyU3hVDv/NFaYUr8qybytwwMQwEcrwfiK+j4YGM
	 ALGD7uIp0cSHFephvLz7UAYjE6L5U420ysTMaYixYxGfBkFOGbezJHukcA5k15XTm+g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796596841;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=pQIGembZrOhrOIwUIvzw/0Ke3PTWdIUyrNCuALQjJeI=;
	b=PVhXKHj9idHYU7ENuJKHJHXxY6AtS8PSBMLOamQiOUCQAjxFOLp8ODsa49J141whirb8
	 ipTGEAb03VZOaCEFajuDdRFJ8j9ZeZJ46PfZlqyUzZ25ETFFalxKC1dOb7uIO3u3pjYoS
	 XzxrLT9SSG6FJ1HM2l7rpmUSNVg2gnJ7W6yG+quETK0BSfLm2ek9EiI7TRNWfts+AqoCZ
	 YCRTOZeaSWdYwhbQm2HFYvwGtJ1+KoLeFo6Jr7IEYJGHFvP+Z8/YBOGsLtQKM7V/+RiXQ
	 HOSVpK+dUUoYy2QPLOV7ZFzxU/cpJWQkBGqfmv9EQUfuACDmx7mzYxXTB6wvJBh0pvg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 71ACD1F0092B;
	Sun,  6 Dec 2026 22:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796596841;
	bh=pQIGembZrOhrOIwUIvzw/0Ke3PTWdIUyrNCuALQjJeI=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Takd/aFdz95QwMBAonOZ1sNR879N1eSn6f3gOYS1WsaB70cboy7+LTYkIItW5j1IZ
	 VOVklBYFq4BHf4/fkXEadTirwsYMiajqPweTaqjByH+YeGEVf6mjMMHE9DEtiLg4d+
	 h7wwGlNJiFBUCxN30kjcE8NJiMBA4wSaaZD7nyE43wLutx78Hp+4IAaQEcIDYk/0gs
	 cRddSQrkZJ/ET2rexx6EwXP4NL8otKeiTS2mPfeMb0O3eqJG4c3BWIb0bk7uNt0uDe
	 F6dxbTHmu7pUA+6/o9Rpmdi/Skzx43gxn88et30WtS7q4URsWxbgAebGTkAYorKKzV
	 WYXCG5Kb1KwbQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0846B50980;
	Sun,  6 Dec 2026 22:40:40 +0000 (UTC)
From: Yihan Yang via B4 Relay <devnull+yihany5.illinois.edu@kernel.org>
Date: Sun, 06 Dec 2026 16:40:40 -0600
Subject: [PATCH] most: configfs: reject link names that do not fit in
 mdev_link->name
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261206-kbug-l964-most-common-make-item-v1-1-5a5cc6d167c1@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAGfkFWsC/yXNQQrCMBCF4auUWTuQhtCgVxEXaTKtY00imVSE0
 rs36vKDx/82ECpMApdug0JvFs6poT914O8uzYQcmkErPfRaGVzGdcbneTAYs1T0OcacMLqlLSt
 FtIG08aSsswFa5VVo4s/v4Xr7W9bxQb5+s7DvB/P0K2aDAAAA
X-Change-ID: 20261204-kbug-l964-most-common-make-item-7de24ce07a7d
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>, 
 Christian Gromm <christian.gromm@microchip.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 linux-kernel@vger.kernel.org, Yihan Yang <yihany5@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796596839; l=3580;
 i=yihany5@illinois.edu; s=20261202; h=from:subject:message-id;
 bh=e23OtQZgAnM/sCKJkJ30lyE0A26yBVXoj1+juH2BnmA=;
 b=umPSqZjj4k/o9FAiS+sjdA6RafQcZj7vyZCTeVjZ1RVh/xWAhxFi9g0YA991fiYq3/8zmU/Nt
 2SuXpA1zOWRAl3rnmyNBUQnFFOtcso/mKlgaeB0AOGGoWZghVJP/Gs4
X-Developer-Key: i=yihany5@illinois.edu; a=ed25519;
 pk=ARRu2uE58lMxOa0a0T9PhX70oHN1wkRQMsWDfHrM3tE=
X-Endpoint-Received: by B4 Relay for yihany5@illinois.edu/20261202 with
 auth_id=1716
X-Original-From: Yihan Yang <yihany5@illinois.edu>
Reply-To: yihany5@illinois.edu
Content-Transfer-Encoding: 7bit

From: Yihan Yang <yihany5@illinois.edu>

most_common_make_item() and most_snd_grp_make_item() copy the name of
the new configfs directory into mdev_link->name with strcpy(). The
field is MAX_STRING_SIZE (80) bytes, but the name comes from mkdir(2)
in configfs and can be up to NAME_MAX (255) bytes. Nothing checks its
length before the copy.

A name of 80 characters or more therefore writes past name[] into the
device and channel fields that follow it in the same object, and a
name of 240 characters or more also into comp. With
CONFIG_FORTIFY_SOURCE the copy is caught and the kernel BUG()s:

  strcpy: detected buffer overflow: 201 byte write of buffer size 80
  kernel BUG at lib/string_helpers.c:1044!
  Call Trace:
   __fortify_panic
   most_common_make_item
   configfs_mkdir
   vfs_mkdir

Without it, the overflow goes unnoticed: in most_common_make_item()
the component name set just before the copy can be overwritten, and
in both callbacks the name stored for the link runs on into the
device field.

Reject such names with -ENAMETOOLONG before allocating anything, and
use strscpy() for the copy.

Found by a static analysis tool.

Fixes: c3bb9d883f1a ("staging: most: configfs: reduce array size")
Signed-off-by: Yihan Yang <yihany5@illinois.edu>
---
Tested on next-20261201 (x86_64, FORTIFY_SOURCE + KASAN, QEMU): mkdir of
a 200-character name under /sys/kernel/config/most_cdev triggers 'strcpy:
detected buffer overflow: 201 byte write of buffer size 80' without this
patch; with it, mkdir fails with ENAMETOOLONG. A short name works on both.

The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1): drivers/most/configfs.o;
  no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/most/configfs.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/most/configfs.c b/drivers/most/configfs.c
index 8f5158d95bc3..039c1f8d8465 100644
--- a/drivers/most/configfs.c
+++ b/drivers/most/configfs.c
@@ -426,6 +426,9 @@ static struct config_item *most_common_make_item(struct config_group *group,
 	struct mdev_link *mdev_link;
 	struct most_common *mc = to_most_common(group->cg_subsys);
 
+	if (strlen(name) >= sizeof(mdev_link->name))
+		return ERR_PTR(-ENAMETOOLONG);
+
 	mdev_link = kzalloc_obj(*mdev_link);
 	if (!mdev_link)
 		return ERR_PTR(-ENOMEM);
@@ -443,7 +446,7 @@ static struct config_item *most_common_make_item(struct config_group *group,
 		strcpy(mdev_link->comp, "net");
 	else if (!strcmp(group->cg_item.ci_namebuf, "most_video"))
 		strcpy(mdev_link->comp, "video");
-	strcpy(mdev_link->name, name);
+	strscpy(mdev_link->name, name);
 	return &mdev_link->item;
 }
 
@@ -526,13 +529,16 @@ static struct config_item *most_snd_grp_make_item(struct config_group *group,
 {
 	struct mdev_link *mdev_link;
 
+	if (strlen(name) >= sizeof(mdev_link->name))
+		return ERR_PTR(-ENAMETOOLONG);
+
 	mdev_link = kzalloc_obj(*mdev_link);
 	if (!mdev_link)
 		return ERR_PTR(-ENOMEM);
 
 	config_item_init_type_name(&mdev_link->item, name, &mdev_link_type);
 	mdev_link->create_link = false;
-	strcpy(mdev_link->name, name);
+	strscpy(mdev_link->name, name);
 	strcpy(mdev_link->comp, "sound");
 	return &mdev_link->item;
 }

---
base-commit: 693c2e04e3f1d4c59af236e1211b7b8cb165a790
change-id: 20261204-kbug-l964-most-common-make-item-7de24ce07a7d

Best regards,
--  
Yihan Yang <yihany5@illinois.edu>


