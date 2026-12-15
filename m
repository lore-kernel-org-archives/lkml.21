Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797341118;
	b=iGo0I2wCwOjmOkI0L+dAh1NwAPSOAMvEfw1dVFuB/v1hRym1GZ5Yph0+HMdNXA8PQwDb
	 olQ2F9A4gZl1GEL8oulDNOoYRSbKdAsmBuQefwZmnA0Bsf7JowUXrAKiYSTzJK+wjzSv3
	 xEnIrgwDk03ah46R+waLU20aAbcB+rwOW1u1tAINCcE3QpEKUjvVS+F/GewIb5pf/1BnU
	 EAYn8WirwEeRjKWu2s8iifUAL5e3FWx1ZOFkGy3Scq5w6iriEVtRDgyh1qIvjEio+BSvc
	 GR7+2yXDNDXEU5K7HzxTxhA0IlD7dF02FjD1PJ9LYDcO7DxmSpxmpmJOZO9oF6wq8Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797341118;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CEnXXQn2h1bS3JxOtgeJ5vx0OFjzNPXYtYYp3OqWfmo=;
	b=s9H4PimNhxjAeoM2+mI7252u3oDOg82EFQ7uFWHEY6wPB2tlaeZzbIBEVI5ANDLsnjir
	 CI8nPQej4E+rVypxFRKy2ez+HctEH0ADP235ayWMb+AVcP/aVjj3JLNCrf7+xgE/xTg6F
	 n2cK1nKxRKX4YdZW2miVdSsv4A80m4juzZEVBi9PDQL2uluv0sAcVinu7fhqBet0c2YDS
	 dSVrnMeyiGVbb2k9AUWqWlkcwPcn0kcw3cQZsi6zzaq+msyJRmEIjOSC/fnY8E6iWg4SP
	 K5Wbbmoch+gcgwQY1sGVuadgLeotxpvjxpbxXu3YCSbUKuHIRblS7EONlMo8qGggdeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.com;
	spf=pass smtp.mailfrom=yandex.com;
	dkim=pass header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b=Mxv05ttM;
	arc=none smtp.remote-ip=93.77.172.69
Received: from forward105e.mail.yandex.net (forward105e.mail.yandex.net [93.77.172.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B761D606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 13:25:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B761D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.com header.i=@yandex.com header.a=rsa-sha256 header.s=mail header.b=Mxv05ttM
Received: from mail-nwsmtp-smtp-production-main-84 (mail-nwsmtp-smtp-production-main-84.yp-c.yandex.net)
	by forward105e.mail.yandex.net (postfix) with ESMTPS id F2788C011B;
	Tue, 15 Dec 2026 16:25:07 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-84 with ESMTPSA id tOYI4BGXK4Y0-hgyYKtYa;
	Tue, 15 Dec 2026 16:25:07 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.com; s=mail;
	t=1797341107; bh=CEnXXQn2h1bS3JxOtgeJ5vx0OFjzNPXYtYYp3OqWfmo=;
	h=Message-ID:Date:In-Reply-To:Cc:Subject:References:To:From;
	b=Mxv05ttMePE8h1cnikEq42N0pD91bGmUlMCcVnMYk1YzlCjaUcRCw7QO0iA5Lm2tu
	 uK3Yw5MOjV5M8sOKJDcZYc02FhYIbk5UkUhOkVblBGLNBBeDLKRNWNQ+NUQJlBl3v7
	 6rp9l/AZvaltwaihaF0Z4zrLbDOzOkq5zq/u+Zu4=
Authentication-Results: mail-nwsmtp-smtp-production-main-84; dkim=pass header.i=@yandex.com
From: Alex <xnderv@yandex.com>
To: Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>
Cc: Francesco Magazzu <postadelmaga@gmail.com>,
	dri-devel@lists.freedesktop.org,
	nouveau@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	xnderv@yandex.com
Subject: [PATCH 2/2] drm/nouveau/fb: return ram_exec() errors from gf100_ram_prog()
Date: Tue, 15 Dec 2026 16:24:55 +0300
Message-ID: <20261215132447.5f503a90-2-xnderv@yandex.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261215132447.5f503a90-1-xnderv@yandex.com>
References: <20261215132447.5f503a90-1-xnderv@yandex.com>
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

ramfuc_exec() already returns the status from nvkm_memx_fini(), but
gf100_ram_prog() discards it and always reports success. This hides
a failure to submit the memory script from the clock code.

Return the result of ram_exec() directly. Keep the existing NvMemExec
setting and the separate tidy callback.

Fixes: aae95ca70814 ("drm/nouveau/fb: implement various bits of work towards memory reclocking")
Signed-off-by: Alex <xnderv@yandex.com>
---
OpenAI Codex helped trace the error and prepare the change and a
standalone C test. The test injected -EBUSY at the PMU send call
with hardware access stubbed out. No GPU fault was induced.
The clock layer needs separate error handling, as proposed by
Francesco Magazzu in the following series.
https://lore.kernel.org/nouveau/20260727152821.128432-1-postadelmaga@gmail.com/

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/fb/ramgf100.c b/drivers/gpu/drm/nouveau/nvkm/subdev/fb/ramgf100.c
index b6b8398eb254..8a4c504d7e96 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/fb/ramgf100.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/fb/ramgf100.c
@@ -408,8 +408,8 @@ gf100_ram_prog(struct nvkm_ram *base)
 {
 	struct gf100_ram *ram = gf100_ram(base);
 	struct nvkm_device *device = ram->base.fb->subdev.device;
-	ram_exec(&ram->fuc, nvkm_boolopt(device->cfgopt, "NvMemExec", true));
-	return 0;
+
+	return ram_exec(&ram->fuc, nvkm_boolopt(device->cfgopt, "NvMemExec", true));
 }
 
 void
