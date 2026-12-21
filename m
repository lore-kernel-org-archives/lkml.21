Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850240;
	b=zrJjhRabMI3egeKH8+y+6m0+y5x+kpKXdXcLDQ6nKu4M3I9uRfNnOcqz/d0jT5XSokUC
	 bhlQ9wFFgZ5yYuZwFHasRiTBIi/VdfxWfoHy/GBME/qV6QPx6LC0m0Et3EwzA0N+Ee51o
	 eKeKIlMebM5SpuzOb4J8D3mwlbPbA7p9UaW51tTytfbJPZOk+nZIxvRK33NAVpAi+JlDX
	 JPBy6/aZHuv/NoxA1M0kfUmm9muYbA7vHyxRAd49eOqoNFEl9wBzr/qq/C1EipQjP6J2s
	 24ZOlRoo1WN9VBZnvR8iZUS3C7H1rT6cSUzSH9Iu+eTkjXNSWjUzlh2hIEH2+wq3HHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850240;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=65z7L1Iz1SYZBoumhuG+irn9q2eEr5dH1+24TF8zb30=;
	b=PpVhHBfnyU5SMBChBQEBXri8mSUlsHFluyjOtpxD9ZlZoUUTB/eYyAP9aA8Cco1SPNzd
	 ZqNLyTOGf36jZCVRevqHhHYQ+NSr4/r+CNjlEoi7DLp53VmYQYsNyJ9BoI9BSzrLFg3Ry
	 TavpYR0MPaJcxAJRuYXscVq7posZOqMd9zEkXgU6bCFvkZR2/YRFlyRkoV7rstVefY6ER
	 u1Tcx2WYtncSQ6YbPj/3JaXfKJx6EOuNQT8EflWcUy5NW//rGxTVaoxJTmW4jclRSrvzg
	 GYvAg64T2vaSpG3Gv0RGlz3AbCdcqfFq/mbh8RCku8zpVZvOZImBYwd9//Hn7tLmMXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=3qVKSwEm;
	arc=none smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AF0E606A33E
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:50:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AF0E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=3qVKSwEm
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6d0207e15b8so1167719a12.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 02:50:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1797850239; x=1798455039; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=65z7L1Iz1SYZBoumhuG+irn9q2eEr5dH1+24TF8zb30=;
        b=3qVKSwEmrWUOxl6HJEOQm606+V3Bim4EhvcNigAU3WdIj6wBgfAq/9uk/UUqBRKmlt
         75aZLHRzzVi+dJrxFrUhggriKjqxmEKRAFSLwHH3xE4mMRXIsMp40txMuT+TmgRIqpKk
         P5+tYhrcoo4zxIqjfdmIlO+8HrJDy0b3Avwp2lKaNbFm+1crYsTtn1RkInWrnX0oTF2A
         9EtoH/N9M6Acx04eVrOEIy4nkOF61iJEQRX53E7CwEQrylAHpIGD2VXtgnMgm5RFSwMh
         kSdM6YtHOUIOwsVh/kkzB44EHLa1wqUI9eTqcx8ZCeV6PTNVNi9E7wRV2+MSqciFF5Fr
         Bv7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850239; x=1798455039;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=65z7L1Iz1SYZBoumhuG+irn9q2eEr5dH1+24TF8zb30=;
        b=Jxna16OiAB1basZfEZ1uuMLDCG5xRu3KjUpVCvdsixJF94eBRSg+cu3w2I31WVZfry
         nE405VBbrFTXefAaxPh2IIIBev6D1PMNKLPG5qKw7kGvs/+3btfj9JOQJksYQhVmXMDF
         N9SLwWabdwuvV5uMxlAg1DO9Qagt7K4zEUakpt72QY7d+8ATllaRh11C0KyVsWEOaJ7p
         t6r5jmKZm4jqfaP5ZRpeFH/h2PYjhwlGnQF3GdSSpjohj3t/aPQHsMYQpjmCwY/F0XaE
         F2J4qvlz0R3svJXrWEgiP9xAAOPh3PGWYtN0W1tkII1nlnwwQUgM6c9maWtwuiX9uOI2
         z4Bg==
X-Forwarded-Encrypted: i=1; AL+hErGd4jfTWlEuglo24bjJWup3JKvUvSbIW0SLrHYkTwnrqCtknxetts8MsgJK16gQ32EP2ar6MbNV6wBjjZw=@vger.kernel.org
X-Gm-Message-State: AB4q+uELzi/gUWvLEoW/0qx6Ic+bk+Oxem2sFK56bkFN3DD6Lnxtzx16
	fVq/8+E07D21MfrVAgBOWWvXOKaBexiR9RNUqdbiWXwyxc/8GaWvnfnmsebzP5+xP5Q=
X-Gm-Gg: AZFdTZem/bW/JdlEvEL8dfBwN97AAdTxuhDuWQUH2QQm6OJcxAwFMLHLMJsAnol75sZ
	xahYrdCOH6on9qmuS6t9gUFQVClNFyDCPJMd0z2ytcgj2yJEJTkrx3IsK2ywZCHyUoE4lEOHFLI
	oOxIUNZWlxDJVcs250d+gO4qnqLVtT86r+BzSyDzJQ3HBdDNIuS1vnYVRHYc+m8UziRF+KECCKU
	InAt8yM+w4PQNahrxOXTHT+hRVkDHxsVxpJOxDS01I8mrx4dj3p3yvVxQSbj2D+TpQ/KOUc1UwS
	WKdy58gvGf2oh3xTu3mCEa1Bs5ROvpUKyirVf0O5uoMNTwZ7tZaB/4SBPKfNicEMfwFYyMb6XnW
	4Qq5Ga5rMdq1LrQoW2rTOKCRBHmL7JNrlutysFON7lXYw4Exwe78yqC/WMylyJutXC1soKrnIub
	9f8ESizzxFISsSSJh3gRcriHMJarFs0a4HvXvHjvZ3+gxgEt3MH7NONUzq8dKeHVsv40+DUHScu
	eSD8F0cMifV1OSzl9qUo25NMVbTxrg8g7VNTQQ7SOfO8g+ccVe/x5cM4jOqZepmBdz3ZZNmmG65
	QQGILfh+yHovZQJPkbB/YXg858wqtvFBgTK5NDtJBkgZlujCosJYQ/+RSDa+WMDy3uhMAM3az8o
	pObH5eTBquM1oa2h1wG9AHSstQNX8/1c=
X-Received: by 2002:a05:6402:c50a:10b0:6c3:950a:1d72 with SMTP id 4fb4d7f45d1cf-6ce64987867mr2249285a12.17.1797850238688;
        Mon, 21 Dec 2026 02:50:38 -0800 (PST)
Received: from alchark-surface.localdomain (bba-86-98-194-229.alshamil.net.ae. [86.98.194.229])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d02e5279d1sm866941a12.25.2026.12.21.02.50.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:50:38 -0800 (PST)
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 21 Dec 2026 14:50:24 +0400
Subject: [PATCH 1/3] drm/display: hdmi-state-helper: Reject scrambled rates
 without sink SCDC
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
Message-Id: <20261221-hdmi-scdc-max-rate-v1-1-d0c2a13cb690@flipper.net>
References: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
In-Reply-To: <20261221-hdmi-scdc-max-rate-v1-0-d0c2a13cb690@flipper.net>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Alexey Charkov <alchark@flipper.net>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1830; i=alchark@flipper.net;
 h=from:subject:message-id; bh=I+ua6WAoOErpR31BuQb6TjhbTXfhNqwJwpFlJHJUAmM=;
 b=owGbwMvMwCW2adGNfoHIK0sZT6slMWRrstSe3+n3deWB1BWnGc19NFRMvZ/GThN+vzO8Ona7o
 ezxZyLyHRNZGMS4GCzFFFnmfltiO9WIb9YuD4+vMHNYmUCGSIs0MAABCwNfbmJeqZGOkZ6ptqGe
 oZGOsY4RAxenAEy1QzYjw/79m9dH+d9ceea/w5m7MSdrJk2ZH334kkLZarOGf3cUyp4x/OFYnuf
 O/uXQnmtvX89ar7JFuIqF/3qYy5KQ/9mn3qXzC3MAAA==
X-Developer-Key: i=alchark@flipper.net; a=openpgp;
 fpr=9DF6A43D95320E9ABA4848F5B2A2D88F1059D4A5

Above 340MHz the TMDS link must be scrambled, and the sink is told to
expect that over SCDC. Some sinks advertise a Max_TMDS_Character_Rate
above 340MHz in their HF-VSDB while leaving SCDC_Present clear, e.g. the
Acer V277U, which claims 600MHz. Such a rate then passes the atomic
check, and only drm_connector_hdmi_enable_scrambling() notices the sink
doesn't advertise scrambling, failing with -EINVAL at enable time. The
source carries on unscrambled and the sink shows a black screen: on the
V277U this hits its preferred 2560x1440@75Hz mode at 10 bpc (371MHz).

Treat rates above 340MHz as too high for sinks without SCDC scrambling,
so that mode validation prunes them and the output format selection
falls back to a lower bpc that fits.

Fixes: 23eef7a1c5f3 ("drm/display: hdmi-state-helper: Set HDMI scrambling requirement")
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20260901193938.547E11F000E9@smtp.kernel.org/
Signed-off-by: Alexey Charkov <alchark@flipper.net>
---
 drivers/gpu/drm/display/drm_hdmi_state_helper.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/gpu/drm/display/drm_hdmi_state_helper.c b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
index 7cdb7ca3dc12..0d56701611da 100644
--- a/drivers/gpu/drm/display/drm_hdmi_state_helper.c
+++ b/drivers/gpu/drm/display/drm_hdmi_state_helper.c
@@ -566,6 +566,11 @@ hdmi_clock_valid(const struct drm_connector *connector,
 	    clock > connector->hdmi.max_tmds_char_rate)
 		return MODE_CLOCK_HIGH;
 
+	/* Rates above 340MHz need scrambling, which is set up through SCDC */
+	if (clock > HDMI_1_3_TMDS_CHAR_RATE_MAX_HZ &&
+	    !info->hdmi.scdc.scrambling.supported)
+		return MODE_CLOCK_HIGH;
+
 	if (funcs && funcs->tmds_char_rate_valid) {
 		enum drm_mode_status status;
 

-- 
2.56.1

