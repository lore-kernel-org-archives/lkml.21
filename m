Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530608;
	b=3eYHYRSdObET1XRwFUnE5MCNCRQnxt9rNvXttqTYyVjAobAFRsQLyePx0LS5LL276G4O
	 gVj/Hr+TP+3oIdXBNwlb+vJAjGWjHdeoeLKzc55rtFjW41MjzKibWnU3zDYKt3iTIOI8X
	 4pxNw964A51XCeKgcqJAMtc9LpX2dmoEFiWRXK+LULREMO1qhi2xpNpt98yExTJzJqHaF
	 +oLCkTqEOTfjWKtfNQe/4V34w1nsWSea2ZguhYoLzkjKLgQQQbQ90pfLQVCge9/lN6C8J
	 eLgK3suaKFUD2rvec3cWVYZpk9k+qKtO2iWUo0b5VrRsmDatPr2Wudg0/o9AlzvPEaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530608;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=vUr5ljyET1YDWR+212I5Ffctpy52s1TGa82L8IvjWBY=;
	b=Q6vuv9xWBaVC4DQbu2n2C31Ep7PzGA0ais/1J7/sHFXKiFZUcexQotG40DWH2flGyXhT
	 qh1qXM3GOKN93bjtfeQhqwRjtqYi7GiFXWTjZOLhhLziMdqQLHqiY7vTV55ALjRBHokSo
	 hexAN/NwKK7N4w+S0/QwV37f495COCj8u1IkkZwg5OGqaAum+uAFIDffB6pE1sUxGZeR2
	 S5yXOORIqTL+A4NVXheiGs72qT+HZBFgWWWjtk8MmwxTstzk6aNVrb+quNK0fFC5Ial5J
	 tKdrq3WUrlI2xkOWeRP5a6QqPcrT798lKxNZ5FV5Hn6esm7UmgIJ+ng4kx7nh515a4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=STo5qTfc;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F62A606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:03:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F62A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=STo5qTfc
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C7E421A1B0F;
	Thu, 17 Dec 2026 18:03:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 94C5060439;
	Thu, 17 Dec 2026 18:03:26 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C5DBD103C125F;
	Thu, 17 Dec 2026 19:03:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797530605; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=vUr5ljyET1YDWR+212I5Ffctpy52s1TGa82L8IvjWBY=;
	b=STo5qTfcWDSoC3ZVGaFS2kvQ4lrwXD15BaWlUb/xv4MVIhY3hAKJMYeDMDlgMnukKzz/5V
	2QPbweqOZtZmx+cC2FwZR42dq24kCKUGcLxtI2pg0CRTVFdw7xceAHzaJJnvQIevbhnIxh
	zXFutllDjpzuRdctnVYRuPr4anuH1LhGCIf67Adg8CM8n39TFuNOuKWWn8A4zEevpHW4U/
	ZrZJKzX3SvqqFVvCVhwFRalSs0ps4dMNB9GVZMQg20/ffqV5ZMJzqOphkZHUKOveW3nj3J
	nES8b6fkeHrJqtk2IOkBrOaNML2AP4nP59BwET3kfawikstLJvrlZUGjsGOVCw==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v3 08/24] drm/connector: Drop redundant hdmi
 supported_formats field
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: Helge Deller <deller@gmx.de>, Sam Ravnborg <sam@ravnborg.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 kernel@collabora.com, linux-fbdev@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Diederik de Haas <diederik@cknow-tech.com>, 
 =?utf-8?q?Robin_R=C3=A4ber?= <robin.raebi@gmail.com>, 
 Igor Paunovic <royalnet026@gmail.com>
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-8-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-8-3e838d2231b2@collabora.com>
Date: Thu, 17 Dec 2026 19:02:41 +0100
Message-Id: <179753056174.816964.16834606539047896529.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 17 Dec 2026 15:08:41 +0200, Cristian Ciocaltea <cristian.ciocaltea@collabora.com> wrote:
> Now that all users migrated to the new drmm_connector_hdmi_init()
> signature, supported_formats is provided through struct
> drm_connector_hdmi_funcs, a reference to which is already stored in
> drm_connector_hdmi.
> 
> Drop the redundant field from drm_connector_hdmi and point its users to
> hdmi.funcs->supported_formats instead.
> 
> [...]

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

