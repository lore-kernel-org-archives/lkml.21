Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797530605;
	b=bHvbqrlYc9Ug+vmFFN9PYgM0ObsMTeTp3YZwxH9qAG/v11bZaaG+EDtCt+JrrtMSuFy+
	 s4jBov3lT3ZUKZ4R1g0MN1BUtaI0FgiuVfEHYg5cvTbBvUDtt0I7Ux27sL6C1XaBEWBHs
	 gIkk3gnxqg+tL8USmNlXpvNDO30rGVPqXxWBncNF+aK2zeB5gnfJFRnO4xZFPmJ0sPhuI
	 tjH69JL2xjXzP5WU/zYr/qW6kCppudhLgL6z+bfmKt6FTzRZ8/x9SXkoZimanTuLWA5Lr
	 P32ifdeFWmjbxfSlxB/Ub8uKxvVDJ9+v9U+r7I8z23HZUxVIoTrWARKMgn6HRfTjfVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797530605;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:
	 References:Date:Message-Id:X-Mailer:X-Last-TLS-Session-Version;
	bh=X+H82caFndMoySiA23JCaZzZKAL9kulh31HjFVxjz2k=;
	b=vnmNikpSDhe3xkDabsRKY5NNqfHhRaLlwAPHuGRJHMnVCwRYmwUVq9EEmTCb+bH7KYXT
	 +1Io9W3jG9zjqVzWZal8nMV5RY0xweh3Qs8DQViyaAEQOtbctQdmQph4cu0Vc8mYac3QS
	 L3diatk21iuMXqdsudhmrdjnQIOsWK0sR0hs7plnLZ5A2t3E2G6mOpXf7aRyEm6L9v0Q6
	 mrqfvuAjhjdZ5ow5UkPkjVckwNgLlpJB1lVvBH0DBs6duk6nRy/R2j3RrCvSW3Z6HuB00
	 V7IoRZ+1lc2K2swxetjH7dhyr0nr1xV41nAMnHU4bTGpWanNdy0r0lipWY1Geg1Mjnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F68WZdvO;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBB13606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBB13606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=F68WZdvO
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id A38DD1A1B08;
	Thu, 17 Dec 2026 18:03:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7297C60439;
	Thu, 17 Dec 2026 18:03:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id ABC73103C1285;
	Thu, 17 Dec 2026 19:03:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797530598; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=X+H82caFndMoySiA23JCaZzZKAL9kulh31HjFVxjz2k=;
	b=F68WZdvOJyG9ocjCizrXQJf8xuTGsR0PadMDAtq0YIt1zJlt9BIwVnGnC1UPo3DLdN+qvV
	Vc/+eCOxqf+FIplhqEPw9xp5liSMKWp0Ob97bIh+P6vn8kAZhgFLDVmcNnMLNyY1chtaWR
	Tbt8vySbBnx6gVtM5aQt/4kGLcsBb0rd0EmYUhvvfsi1vKBmUWhYkwIerKbkUp6Ek/sjbn
	MscY/qs8uiVSW6gEadp4YjCbzX3+BDI6KWenaQ3BCJPN86rvn5H+5M14OW3hkRS36rkfA/
	06ft2r3xb+WZFUUXDShxWUsaDyDxFxj65P+W7SxOejGQiqeBq7I7oOfM539v3w==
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
Subject: Re: [PATCH v3 07/24] drm/connector: Drop redundant hdmi
 vendor/product fields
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
In-Reply-To: <20261217-drm-conn-hdmi-cleanup-v3-7-3e838d2231b2@collabora.com>
References: <20261217-drm-conn-hdmi-cleanup-v3-0-3e838d2231b2@collabora.com>
 <20261217-drm-conn-hdmi-cleanup-v3-7-3e838d2231b2@collabora.com>
Date: Thu, 17 Dec 2026 19:02:41 +0100
Message-Id: <179753056174.816964.2849107304691767393.b4-review@b4>
X-Mailer: b4 0.16.0
X-Last-TLS-Session-Version: TLSv1.3

On Thu, 17 Dec 2026 15:08:40 +0200, Cristian Ciocaltea <cristian.ciocaltea@collabora.com> wrote:
> Now that all users migrated to the new drmm_connector_hdmi_init()
> signature, vendor and product are provided through struct
> drm_connector_hdmi_funcs, a reference to which is already stored in
> drm_connector_hdmi.
> 
> Drop the redundant fields from drm_connector_hdmi and point its users to
> hdmi.funcs->vendor and hdmi.funcs->product instead.
> 
> [...]

Acked-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

