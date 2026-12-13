Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797194739;
	b=bNzwCIiTCjRy9rKClBA2Ee3nBwAwF9VLS8ujJgUouAMAcqKr1HLrCYEMe6LCi+0tLgyY
	 nY1ZCZkOSbc/rok0JpDuN26mVKZD0qu/t+Ewlakd0y6pYtD2GvqgTkVpD8XAWyRI4KXCP
	 fWcqaGqCqH3CqXSJt0vDoXlt9Y6WHD5Hs1yVS6kYT66dBRa1r2QUWZPHVo6KB4tV8nRzo
	 SBsb9iCoqrRj80fP4v3lOXrNEVXjMZiQPmgAA+AMwvlGpdCGaxHGhQvFpQAqusznyfi4B
	 9LBzeZLfTtMXMLxmU5FmoKO8oM6BKFfAcWEp1cZX4OfTCUkG0ek1sDlty09CJNRxfEg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797194739;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rqvbgBVuElyvJUOLNEdjKCn5j+dTuU2zaFGsFrzrLQE=;
	b=FBuJsvtSeU6lt+9YXE/oDH7gl3G+0PrI4OTg/MOqZMzmYIVgZpWrsBK1neW5Kopf1myp
	 8u0DRnJX7HUzeNNKIr2O8IhgUC8i/P2T92/464yS+yfBPjiM8ThsajZkSNiwYLjU5Hj09
	 LZb6TPxmAI54kQx7BkOOiHxSQIYwOh+qal2R6Uq+og3ZmqcuaR+uVEcnRnPQv3ias7lAM
	 yu8FzJDAiVjNcBGDT2v/naTTKSN676gGfp9I5LUExlq8QnF+1XSDrH43h4xgYapqz1Rf9
	 LAT8uNfBTYVqC4OVQEOFQL+LEBuMzBRfYSGfgkNimtemDE9twSoUFOPyemsg6ywCAdg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0bBtwU5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67190606A331
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0bBtwU5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797194739;
	b=pMwNx6LmBOwR/hqxrEMusqn8w0qqVO6tHA0E0rcwZhHnPwvzRz0QQNccOK5Qs2pXV7M2
	 BfQjJuKErADyglg22g/OAbgxBDgL1vbcPQw8Sy+zfAnZXWA2l3sdzpl+KYRTksV/9Jndb
	 aCKMI5oLcXTmjbSdrKgNdGZkIlS0H6yntF9QCbLhtQn9BHq6qu0B717GM7lTimkcDL4Rk
	 irlv1p0zS/NC1FVzoB8+bqxa4wEIizQ7D/MIQbc9AcjNFzHhtbpYeLfh3kRHNx08ONuFt
	 4VQWneZbxsURBHI1ysFCsfCQbLdbGzy1CJInrdNAdmiQjBC8vOumOUBlTZjTBf7IHLg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797194739;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rqvbgBVuElyvJUOLNEdjKCn5j+dTuU2zaFGsFrzrLQE=;
	b=GBIwQ5LdxFgOUixkbdIow+K+fVdqDTgc9HpqcO/0mUchVGI8UEjXS00iyqhCEHd3jGdj
	 TTQwnjHrv3n1M/baQc0L1DUu1AzfG2dw3+n5IuaRAzxaD2mb65rqdgUU5GGD6R8n4Um6L
	 u1PXA+CFHdnZbsIb6ISD9JFbXYnEsaNNsuxKZILe8aMt3c6gQM4/L8382WrLfrK1cUoIW
	 Y+gOSXbMHHG1aBLLTgj9HpVFr/+Gd0r7q4V+zwj9AkqtjT8aqSjAB4xhFNn27Th08/XKT
	 Uu/w03enDomKrkOhOIC8KTy33bIvNrQn6fUGIm5SBqM0QtG8iC1/rYwIo59cmeWFvmg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 35EBD1F01565;
	Sun, 13 Dec 2026 20:45:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797194739;
	bh=rqvbgBVuElyvJUOLNEdjKCn5j+dTuU2zaFGsFrzrLQE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=j0bBtwU5Y6pm07C5QazExYqlnVryPSAsIfyqPgpTDrJlT7kIpB7MYh0+PwkRu9bfU
	 GqafgLGUVTSL5fELw8d1fMTZ74kpAYBBV6zXAjlmVWqyXCSkz7w95wO455J8r4OQpC
	 XqGEI/rkib4aAj0tAaBxJ/CFciM8f3BzWSpuaLyy54+FZTVxPQabwcR2QQbtJ2nBQt
	 iMz/Qbz66fus9eh3Wb3UtzdW3muYoX2Atod42odQ6NpF0dcRiNNyAnl6I4GQy2xUa5
	 hoVW7POYVSrXaJGXPzSubiYPusahtGs3Bi0iLDuBSwNtEQD2rJMPWdr6/7AcoWxOz+
	 zGkyWsd+4YfMQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B7708536C2;
	Sun, 13 Dec 2026 20:45:37 +0000 (UTC)
From: Hugo Sales via B4 Relay <devnull+hugo.hsal.es@kernel.org>
Date: Sun, 13 Dec 2026 20:45:37 +0000
Subject: [PATCH 3/9] drm/sysfs: Use drm_connector_for_each_mode() in
 modes_show()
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
Message-Id: <20261213-drm-connector-modes-lockdep-v1-3-3d30b2915dfa@hsal.es>
References: <20261213-drm-connector-modes-lockdep-v1-0-3d30b2915dfa@hsal.es>
In-Reply-To: <20261213-drm-connector-modes-lockdep-v1-0-3d30b2915dfa@hsal.es>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>, 
 Tvrtko Ursulin <tursulin@ursulin.net>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Inki Dae <inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, 
 Kyungmin Park <kyungmin.park@samsung.com>, 
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>, 
 Geert Uytterhoeven <geert+renesas@glider.be>, 
 Yannick Fertre <yannick.fertre@foss.st.com>, 
 Raphael Gallais-Pou <raphael.gallais-pou@foss.st.com>, 
 Philippe Cornu <philippe.cornu@foss.st.com>, 
 Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>, 
 Alex Deucher <alexander.deucher@amd.com>, amd-gfx@lists.freedesktop.org, 
 Hugo Sales <hugo@hsal.es>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=801; i=hugo@hsal.es;
 h=from:subject:message-id;
 bh=pGmosldRbM8qHJx4Qn2njbKm5tVO0WKvYmy/q5p66Wc=;
 b=owJ4nJvAy8zAJVbLU7f+5A3TBYyn1ZIYsuWZ319YU752y54H0zedmTUh7Uvq88Q/L9Uuxd4Ke
 rM3st6jrFu8o5SFQYyLQVZMkUX3hicDy8TJM3OKni+BmcPKBDKEgYtTACZyOobhn5Hrpf3zu66H
 T+gN59k6Y+KcNaaHPrf/mtUV+OXbh0XmSqcZGXY3PxBw3lUrU7/DxfdNbsn5Re+V38f17VpwbdH
 Dw4tEPvMDALF5Urk=
X-Developer-Key: i=hugo@hsal.es; a=openpgp;
 fpr=193D095149CF7E8737B39064D912B0DB205A91C1
X-Endpoint-Received: by B4 Relay for hugo@hsal.es/default with auth_id=1417
X-Original-From: Hugo Sales <hugo@hsal.es>
Reply-To: hugo@hsal.es
Content-Transfer-Encoding: 7bit

From: Hugo Sales <hugo@hsal.es>

modes_show() holds mode_config.mutex. Walk connector->modes with
drm_connector_for_each_mode() so the loop asserts it

Signed-off-by: Hugo Sales <hugo@hsal.es>
---
 drivers/gpu/drm/drm_sysfs.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/drm_sysfs.c b/drivers/gpu/drm/drm_sysfs.c
index 7b16d32b6ff6..8b962b32fd82 100644
--- a/drivers/gpu/drm/drm_sysfs.c
+++ b/drivers/gpu/drm/drm_sysfs.c
@@ -285,7 +285,7 @@ static ssize_t modes_show(struct device *device,
 	int written = 0;
 
 	mutex_lock(&connector->dev->mode_config.mutex);
-	list_for_each_entry(mode, &connector->modes, head) {
+	drm_connector_for_each_mode(mode, connector) {
 		written += scnprintf(buf + written, PAGE_SIZE - written, "%s\n",
 				    mode->name);
 	}

-- 
2.56.0


