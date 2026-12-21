Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876048;
	b=ssevGbIRGovukhsIW+uFFMnEtqo+Wj1tVETtsbX3J7naia4cfSJ5VSjkLEHqH3+7IODj
	 zYX/XRhA0/y2qGF29TOp4XG5NnFSpr36NSnMryyBliRVtsyr1duBOlNObieSa0TUM5H4i
	 O1gNtnumc8NdoltbGy4AKpCGwVTgsFc1KtHrS43Dhju2+BpymKOEr86KXzYmM4GwX2FWW
	 /tOGWLuL028Yod1TImECZnKNtElfrPf0P3SxGzz67hdc+OFNRGk1MtcJZi+vAxZN5xNMn
	 nUQ2MxHEx2nhZodDS56YIsz2uTS/iL0b3+KV7oYrct47Tf8ExghDozbma757a3WmYHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=XSL7IsaYmTAnX0XKO1MutitOyvys41Bahsttkbfj5pI=;
	b=SK3xAXgBYHhGSBftx4QFFUAT4J65Us/cJqpKFuDTh9v4/HVJNC9t8VDYEJEsRb+OZqAt
	 pKfInfT6B4EQnF0KBoQ9mc3dqlKx7Ejv+cZtDsQEdKd0Kr8a7ieGQU1VsMvoH8HDj+B4a
	 aBF83veMWgKza3zG2CdqdlSL1d/kPW2b7viMVrn6cUKgH7jDSFs7SOQQ+cmqYBhBSxb+n
	 SE3W3RrVmMPyvHE5qz5b+BAZd5GLpsXVGVNE1NpPugc0G+JQ8HjJQ8FcGJaUceqvrKRh+
	 eSjZPEWaPf+JykP7oHONVBCGIU1iwqvmawZ1xi8ifsVlH846h5ZkoIH1gSgtK6lVNzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EniZBUlm;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C180B607958C
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:00:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C180B607958C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EniZBUlm
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eff4679153so449095f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:00:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876046; x=1798480846; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=XSL7IsaYmTAnX0XKO1MutitOyvys41Bahsttkbfj5pI=;
        b=EniZBUlmhY39lNg9cBpHaNrbPNoLZ8ka5bh38CCS6WeTfudw3ogwFBktKAL1S8P/80
         G8WkqTpKi23tV7+ZHbGlRAH9xAJyt139R3kgHZDBPDA6ZREfLI/0tl9E5ijNG2co2z91
         woHfcC5+GAvUoilVLItfBmXc+qy/f/9hLJUA2y5lfRm3x1T/J+9UMsSWG1zHlyA7QXaT
         Kc+32ZFHb3AL3uNX/NqcmJeLGt45XBnqtewCf45NXPOSK1r9/BzN+rpkuEr9DVOX7cjr
         t3UnEfb1MnZqinwhFGL1csTLptdpQ2PmjKu0koHAYa6mcJfp9pMVdmzL15tYaeNvvgR+
         EcJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876046; x=1798480846;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XSL7IsaYmTAnX0XKO1MutitOyvys41Bahsttkbfj5pI=;
        b=we7Po2tmOIcb/uWZav7sXAPyiYQpqnWxh9xv7y2irhRdV+IMdG+gBFQDJO4Niz6GY4
         DW0tXZAOeJa6g3QIOSbz6FKmSfdDhUWdpt8CH/cLEIHXGDi29ue0hz45e90A+BR4yCSf
         gdbXwi2Iu4h0Mc4FtiI44JHtiomMEhtcgx3ExVf8pVATrVl8TFMpzlzDoTDh8EmB4VY8
         JhReamIFCDXyytoiFNGBVBBHr2tMeONOfPJOt8E7k5eaX6KeQ5pKdD6fJYLVZftQVMfb
         RBcE0aKbA/GGEvV+K8QllknCVJ76Wjx5axqn8kqZwyf+JpBy/pLD+t7kYLwge1gb6B44
         YQyQ==
X-Forwarded-Encrypted: i=1; AL+hErGZ/9/O1RRI/fT9wWv9DNMkj+cVzxcYZ+aaIab2TOt/MacciNgZ/f4p2gAxJvE/PErGaw4cJnhZf05wtNo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGrmESJAxHWCdx/zRD0TfmtTWGrKCNNd4BKihr8eg43mlvO69OO
	b92aC76LlNah2ySgv46RAfZg4DZX38naYwq6rLrc7/LaCUz6d//jpYzG
X-Gm-Gg: AZFdTZcv3mKlNEbqbMH/ebWJycCUX7Z+2kSDbGqUjuQ2qyVP76DXZtRE2kkXCgMm+wZ
	d36t102YNrB9zGEZjo0Xj3U9lHduFlwDGxXUZLyWBTAzHfDhQxSIxwSxEi50/lDpiD4a1+dJMPb
	9HXDInmu0Apl008dX7wifYUJ7leVgOh7LFHTAG7PCMaXF0dZ+zTKMJN5kxPNlgBJ/mnlZd4M67H
	UFYxPWyJsjaVtIc4Q0SaXpOTdheoMh+SYVybUq7lqnXcV+q76F27WyT5KeJl9IZQ32p4qKX+1jo
	j5VLTlDOjafLB4izfla20X20DxUXIOdT8da/PBisy7FqsKYUG37DwpB2/WRzBwRMya1gVGqVKNG
	OunJU9eEbu4TH82qgjj9bOxEi5i7V6DpLv8aJXLjA5pizvTLXAtZ4Y8WivH3pldyDhs12XIfnSn
	gm6Nla3WqxTrT2eb8lufhV/1Hu/pk5+rHrPb3+WoofMgAIFoI57aYUXoIsj8fAPKapPJbskSxgf
	wWkTKox1s/x2lYreyoFuLIZNw6NPP8JZP9RPNjOOWLyw5E5pWsqJmDNGb6nc6CckS4npd90BHoT
	wrwKcmFH3c9NRYZqDp//hSKrbv/dVCwnMwCAJ0vJ6GZLLD685fNKxobl4RlfkzIDgnwTtm86No7
	hDcbM
X-Received: by 2002:a05:6000:22c4:b0:4eb:b895:f01c with SMTP id ffacd0b85a97d-4eee4bf615amr11780586f8f.53.1797876045703;
        Mon, 21 Dec 2026 10:00:45 -0800 (PST)
Received: from biju.lan ([2a00:23c4:a702:d301:677:2b29:4c6:515b])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efa439c8b8sm14704110f8f.19.2026.12.21.10.00.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:00:44 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
To: Biju Das <biju.das.jz@bp.renesas.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>
Cc: Tommaso Merciai <tommaso.merciai.xr@bp.renesas.com>,
	dri-devel@lists.freedesktop.org,
	linux-renesas-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Geert Uytterhoeven <geert+renesas@glider.be>,
	Prabhakar Mahadev Lad <prabhakar.mahadev-lad.rj@bp.renesas.com>,
	Biju Das <biju.das.au@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] drm: renesas: rz-du: rzg3l_lvds: Fix next_bridge refcount imbalance
Date: Mon, 21 Dec 2026 18:00:40 +0000
Message-ID: <20261221180042.1026724-1-biju.das.au@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Biju Das <biju.das.jz@bp.renesas.com>

The bridge core drops the reference held on bridge->next_bridge when
the bridge is freed. devm_drm_of_get_bridge() only provides a reference
owned by devres, so storing its result directly in next_bridge leads to
a reference imbalance and a possible use-after-free on unbind. Also,
devm_drm_of_get_bridge() is deprecated.

Switch to of_drm_get_bridge_by_endpoint(), which returns a bridge with
a reference held, to be released by the bridge core on free. Drop the
now unused <drm/drm_of.h> include.

Fixes: 7c4bda20eb0f ("drm: renesas: rz-du: Add support for RZ/G3L LVDS encoder")
Cc: stable@vger.kernel.org
Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c b/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c
index 99ad6445d359..9cfc753be62a 100644
--- a/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c
+++ b/drivers/gpu/drm/renesas/rz-du/rzg3l_lvds.c
@@ -20,7 +20,6 @@
 #include <drm/drm_atomic.h>
 #include <drm/drm_atomic_helper.h>
 #include <drm/drm_bridge.h>
-#include <drm/drm_of.h>
 #include <drm/drm_probe_helper.h>
 
 #include "rzg3l_lvds_regs.h"
@@ -223,7 +222,7 @@ static int rzg3l_lvds_probe(struct platform_device *pdev)
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable Runtime PM\n");
 
-	lvds->bridge.next_bridge = devm_drm_of_get_bridge(dev, dev->of_node, 1, 0);
+	lvds->bridge.next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 1, 0);
 	if (IS_ERR(lvds->bridge.next_bridge))
 		return dev_err_probe(dev, PTR_ERR(lvds->bridge.next_bridge),
 				     "Failed to get next bridge\n");
-- 
2.43.0

