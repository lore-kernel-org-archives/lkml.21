Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797974448;
	b=J8UJ6S+w8kNeQ7+stTDtWhCqrRCChZYsTjKIBPUMIoVEAgf17Xb/SWgY5t1TI0QGb5/o
	 tWGPVsONcIZxq5+XmFidctfbwd0t8N2A3xAf+NEwD575d4Yz80I50vitPpAYHmLs+sfF2
	 GjniehhoUN33cG7YpK9RTpC3L66ZFn86fNIKVyByB4BWjWVNlklDFfA2WHeWCh1CeCjY9
	 +tB2mzc86e4MH27qaMJA2W2GsOFLypftFIJA6wGalY7X734vcDW5Pc/Tnj3Hn96J4g6Oa
	 V2DyYfqw04oUTjCngber/U6oD1h+30l5eIuFUt9MFkPfI90/TjCghLg8MJ9R05Gv2rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797974448;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=wRp912NGVUuDvJNC3JXaXZ1fVHemzYWAZ+QaJ4D0bLM=;
	b=bmwbs7M005FYlFhlpwkLKk2PBJ4Z/jfiLW1zHlOdPmKeXz4nUAsw5tMf2cE3WjpNrHTi
	 HTg7AXnpQrPR586DU8G4nkSyXpxEaOgGIDa8VCWt5zgu679iBwBRSoA+GenTZ299K0k0G
	 +ESGnMG3JusInxP8f4o8Gz1wUcOEpR5T7/0/guO880oeCPjqr0wUeX20AxaNr60BdundM
	 nbKnchFSH1q1vBnjZRg4WddA55H2t1MfFp9FX0ud+3ncLW/7GFGLhyABX36AdDK2Yg8oC
	 50LculNjUhFB38ofaC11YLgIFQzFPDlcl7psToYAyB72dUKnapunuUkBwfeEhD9rBOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kmn.io;
	spf=pass smtp.mailfrom=kmn.io;
	dkim=pass header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b="XKNQC5/b";
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=CbZTfLtY;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD8E6606A33E
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 21:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD8E6606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kmn.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kmn.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kmn.io header.i=@kmn.io header.a=rsa-sha256 header.s=purelymail3 header.b=XKNQC5/b;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=CbZTfLtY
DKIM-Signature: a=rsa-sha256; b=XKNQC5/bTLupIccM11g5usVulysGEfunx//JzYc2MgQYlQ09LJSP8tPjAhAQtiqE8BHkkPu1TP3CnApT8ybi6oFjeOXuGwV6hyClqAXkfRQcjDiYIFEatnoOd8l1r+e4spl+bf+Pg11/Xue65uFbXRIsc6XH3iK1QEz28U0+eshGU/8O33CXoWq/RrSBePY5cyYLDYm8dUuJzghRnpQZTjh483wlYKwkeKJaTsDxIety1fa7vhUNCqn+nguhntF/5v0SPmZRQ/CxwihjGqR0K20mMMk5gytVzOh2KsDtnPkeL9xemiZL1uEN/s4rDzBXTCF5a93Hrwvjgv4UFzJWZQ==; s=purelymail3; d=kmn.io; v=1; bh=G2TAe8R9eWAM4MwXYs8FkAKm2iGtWrI245m+zptT/NI=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=CbZTfLtYY18T+bujG5E7Z9yEAW10ojhB5mlK5X+JUm0bvvO0UE7H9K4OfQfNuyb/9/OCecZ8EvXuw8lkkgwwM4/uH68Edy11OeRUrt3BDDJbLRoMwcmZw1mTO9+hc14jnof/UKSzaKPQtu5Cxl7X13EXdIhOO0qyxizbDAjAG/7l/uQilEPgZ2bF1v+dDaXGsuf2qT8VYDDmvzWgcEcQCnf9GvM3HWOrjbVWeS70xh7nKAXbWoeMLoVO+gYaMl4iIsgRjfVGXtWF8Q0/GlGyzoHdXxya3uuUPbslTxdyEFbwiVrlPbo+l6JgEjs1ILzhUKPzgSWY7mh7F9luPD/dMg==; s=purelymail3; d=purelymail.com; v=1; bh=G2TAe8R9eWAM4MwXYs8FkAKm2iGtWrI245m+zptT/NI=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 79623:10953:null:purelymail
X-Pm-Original-To: linux-kernel@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -598162944;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 22 Dec 2026 21:20:32 +0000 (UTC)
From: Alexander Kamanin <alex@kmn.io>
To: Patrik Jakobsson <patrik.r.jakobsson@gmail.com>,
	dri-devel@lists.freedesktop.org
Cc: maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	airlied@gmail.com,
	simona@ffwll.ch,
	Dan Carpenter <error27@gmail.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH 3/6] drm/gma500: clean up the Oak Trail HDMI connector on unload
Date: Wed, 23 Dec 2026 06:20:15 +0900
Message-ID: <20261222212018.3011767-4-alex@kmn.io>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261222212018.3011767-1-alex@kmn.io>
References: <20261222212018.3011767-1-alex@kmn.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

oaktrail_hdmi_destroy() is empty, so the HDMI connector stays on the
mode config connector list when the driver unloads, and its memory is
leaked. On a Fujitsu STYLISTIC Q550 (Oak Trail) the unload warns that
the connector list is not empty:

  WARNING: drivers/gpu/drm/drm_mode_config.c:755 at drm_mode_config_cleanup=
+0x28c/0x2e8 [drm]
  Call Trace:
   drm_mode_config_init_release+0xd/0x10 [drm]
   drm_managed_release+0x7e/0x128 [drm]
   devm_drm_dev_init_release+0x57/0x78 [drm]

Clean the connector up and free it, as the other gma500 connectors do.

Fixes: 1b082ccf5901 ("gma500: Add Oaktrail support")
Cc: stable@vger.kernel.org
Signed-off-by: Alexander Kamanin <alex@kmn.io>
---
 drivers/gpu/drm/gma500/oaktrail_hdmi.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/gma500/oaktrail_hdmi.c b/drivers/gpu/drm/gma50=
0/oaktrail_hdmi.c
index 5a6132176086..50bd6f23072d 100644
--- a/drivers/gpu/drm/gma500/oaktrail_hdmi.c
+++ b/drivers/gpu/drm/gma500/oaktrail_hdmi.c
@@ -602,7 +602,10 @@ static void oaktrail_hdmi_mode_set(struct drm_encoder =
*encoder,
=20
 static void oaktrail_hdmi_destroy(struct drm_connector *connector)
 {
-=09return;
+=09struct gma_connector *gma_connector =3D to_gma_connector(connector);
+
+=09drm_connector_cleanup(connector);
+=09kfree(gma_connector);
 }
=20
 static const struct drm_encoder_funcs oaktrail_hdmi_funcs =3D {
--=20
2.56.1

