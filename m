Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207952;
	b=PCLOlXN3qfCn5YVoz63R9uYGj2Csa7oTVcMbwaYppiWme83IoYoKStlel/b2cFf09zco
	 /JQd4e+5f9wKaoaHDJ6uELpP7upbnHFEqCGL7vTLo3w6K1HJ2/1qwhASyGkzLIU2dEHxm
	 DrdjUhvZIG/YdAbww+6Thm+L2rz+lgfj/+ITjS8kMPc7uLk5R37ZOCdCDrB+PmGsvbRM/
	 7IVGB+tcjrDSzeiQNABpmGElwRlfMkQm+BlYlcgMOYwx9ZKX3iGzf78fg/laCFgb5bFp1
	 SX++Ih08sXNAvY1XRzJ7sJO1VPVf+DdwML3cpNlwEW6VUuhHx2296oM2T3lnhzl7NAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KU1cVYvoaOGt6VhUkPi6/KpwdZTFU3XxaMOn6sHho1A=;
	b=eK0jZQhQqtZf5MtkiRKqncnAcWSEFkM6R9sDk4OFqBO/MmtoByDGvgbCjCOK0C3HB4FU
	 91k/bvuEX3jzx97bKHAYYsU1P9Kv/BdJbvGjAmM1ZY3E3rhkkJ9FuPkjPd4YEmxa9DnJE
	 a7Jx7uKhv2lRiBRDknjK+1KsxOCMKUghs/AOirh1c6XygvIebNRJzSuZu06UyI3wTgzPn
	 AGSdzwyXOfV+ZDwHtyJFG9ctGRFqFQhNsA0Yeap1K/Kmk2OMPtfMuZN/G9SQWDZjvInIf
	 Kl8Sv6Z/cunvHyue85ldATtSr0hwoXqBBT1EMjV8OBQlijfC7tbKj0ZytCiEh9hRZDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b="Q/nwWWeX";
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10079606A685
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 10:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10079606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=Q/nwWWeX
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so11544390f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 02:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1796207947; x=1796812747; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KU1cVYvoaOGt6VhUkPi6/KpwdZTFU3XxaMOn6sHho1A=;
        b=Q/nwWWeX59IczUZKHV2/c9/eMTZj560H89LbsiBIFdOXux0ztPD8cFbiUz1xlMcU+3
         r4WWdW6OY0B22uqlPk1f45CxQ+ObFzh28KW8rSJ3ZavUzAlW0YcGKnBEqCK2UpbJGuNQ
         9YKYq8eKLzlDaKV2ri1BTzxzC9TlLhLVlehgE=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796207947; x=1796812747;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KU1cVYvoaOGt6VhUkPi6/KpwdZTFU3XxaMOn6sHho1A=;
        b=MdYHrpkByipTDiwmwCppznehVB1qLRKZIUJF9+SAqCfb4rBtUVVGzvcH5QkaEydIQW
         60EbWU7uFomGWvvnGzf1kA/J5+oJt5HP7DKzOxaCYW8kG4ketjl7IMjn7OfABn1v7kAI
         vMYOkTAJ50m9w5NOb3pfpK/O17lHPkbuQF5WhYFcxgzIVL5FzDC2EFVCdvkYF/En4WjD
         2LiNETomSNRKtZF9evO6gvXz+Ww+CEBzeBNTmRDzqvLRzkyJ+g9HzUtvW2guNBzOIO6J
         lUmu498uTQhza11CEvsYpCgrY+R8d20yOU8oftCN0NhPklPgGsPl1qNuBa3XeGOt3S+T
         DzgA==
X-Forwarded-Encrypted: i=1; AL+hErHsn1SWL2phPThYKZYak1EB0ICumcxzWn6L2Auyc3tbnCa+hEod1y6JgaFcAd0SGLTHA9IjlIwwc6Mg1zs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+wqXLijqc8hw6jFXZfBKibLfbeR+JV1JOsMAQF6aQW7Vfszxwx
	U2KuzWX77sc2axllaXqc7OKog1/Z9fPWH3cIZNCylI3bDcwvQfcssIS5dUUpgRsOf84=
X-Gm-Gg: AZFdTZdYda17LzVXWEnRgb7wf2kkYEvmdLBwRnOl9cPzZszzTcif79fmQlHUvXicFk7
	EfgFOKzrOeQczuI//tWZqfEJtshQBcFj/HjwlvsCuYrqHG6q7jTJjisPUCKQp/8gJhtPP+nY/Zz
	qa5+6zHuqXg5pZV4Z3L/qI7lZBlcLeuT2abixrCXv85xTVRMTkF64caZOXYQBndf5lHhELSSpBc
	gjg0+eOaR5Be8Cbmzd0GQqtnET0jl+gQEpuF2qTSNeXqzTKyUqG9nqM7V5V61teXrA4Wd2dXK+k
	IdaVEw10tBicMP4ppdFbBTViKu5Y2fm+ggUNFnvmNPzPmL+HoDMrRIujvh6d+wODxYOO/8b3QLo
	JfP8Bt1Cf9iT72RzVoQpSDBr2K0TxiJBS15nxj5oSScQIFpY0zf3IadjSzrnvRiwxc1x3J0ltiY
	qDvpGrF+t+IYAu/1t+qsbhXA6QXCoMNDZzORSHBtcVjNTkq+aGdnTUaLhYj6Uam8Ce6gWNn1oec
	czAXsHIWOIL13lbvricFdIIXcrbm3lEE9tRZEGXL63LPuNHBc2Tkl4pKas9fgbsWSSQQtsuHwyU
	0VZWFTn4dwy5qxVYw1xXxoGBTH621Zs1/H9KCCvZwTXwtbxx5BMhEuhFWXTroJ63CebTZGB4IJ3
	EY80J95b6dO1HmzPWtCw+
X-Received: by 2002:a05:6000:178f:b0:4bb:c85e:d565 with SMTP id ffacd0b85a97d-4bbc86e17b5mr40887097f8f.55.1796207947514;
        Wed, 02 Dec 2026 02:39:07 -0800 (PST)
Received: from localhost.localdomain ([2001:b07:6474:ebbf:6962:3ebc:7df:e6bf])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm79130701f8f.11.2026.12.02.02.39.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:39:07 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Maxime Ripard <mripard@kernel.org>
Cc: Valeriy.Yatsenko@bshg.com,
	simon.holesch@bshg.com,
	michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	Leonhard Hesse <leonhard.hesse@bshg.com>,
	=?UTF-8?q?M=C3=A0xim=20Pedraza=20Padilla?= <maximpedraza@gmail.com>,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	David Airlie <airlied@gmail.com>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Simona Vetter <simona@ffwll.ch>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 1/6] drm/panel: Add sro_enable_resources hook
Date: Wed,  2 Dec 2026 11:38:49 +0100
Message-ID: <20261202103901.577431-2-dario.binacchi@amarulasolutions.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
References: <20261202103901.577431-1-dario.binacchi@amarulasolutions.com>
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

When a panel is read out as active, the panel bridge prepares and
enables it, so that its driver holds the resources it releases when
the panel is unprepared. Doing so also resets and initializes a panel
that is already displaying an image.

Add the sro_enable_resources hook, for a panel driver to acquire its
resources without touching the hardware. On success the panel is
marked as prepared and enabled.

Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

---

Changes in v2:
- Rename the hook to sro_enable_resources
- Call the hook from the panel bridge install state added by the
  state readout series

 drivers/gpu/drm/drm_panel.c |  8 ++++++++
 include/drm/drm_panel.h     | 10 ++++++++++
 2 files changed, 18 insertions(+)

diff --git a/drivers/gpu/drm/drm_panel.c b/drivers/gpu/drm/drm_panel.c
index ad521b6894ca..0286934de676 100644
--- a/drivers/gpu/drm/drm_panel.c
+++ b/drivers/gpu/drm/drm_panel.c
@@ -360,6 +360,14 @@ panel_bridge_install_state(struct drm_bridge *bridge,
 {
 	struct drm_panel *panel = drm_bridge_to_panel(bridge);
 
+	/* Take over the running panel without reprogramming it */
+	if (panel->funcs && panel->funcs->sro_enable_resources &&
+	    !panel->funcs->sro_enable_resources(panel)) {
+		panel->prepared = true;
+		panel->enabled = true;
+		return;
+	}
+
 	if (!panel->prepared)
 		drm_panel_prepare(panel);
 
diff --git a/include/drm/drm_panel.h b/include/drm/drm_panel.h
index d9059a9606fc..f64b4771a54a 100644
--- a/include/drm/drm_panel.h
+++ b/include/drm/drm_panel.h
@@ -136,6 +136,16 @@ struct drm_panel_funcs {
 	 * Allows panels to create panels-specific debugfs files.
 	 */
 	void (*debugfs_init)(struct drm_panel *panel, struct dentry *root);
+
+	/**
+	 * @sro_enable_resources:
+	 *
+	 * Acquire the resources of a panel found enabled when the hardware
+	 * state was read out, without touching the hardware.
+	 *
+	 * This function is optional.
+	 */
+	int (*sro_enable_resources)(struct drm_panel *panel);
 };
 
 struct drm_panel_follower_funcs {
-- 
2.43.0

