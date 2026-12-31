Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713716;
	b=2/KYQ1h52GtVp7eH/mCj0iUVYaV06Sy8/4ydqVNtjwsLnhSB8m7Ou19Xsff9fT9GDJ7k
	 LBQm2AN19Xzf7UsmGDA1XNxpk9AOxHlMWVbnLrx9x1YRcP99gGYHcLoi584jSUTXg3uWc
	 HENhh5XdRWMNqbpba9quMRVUaI1yeL3naJPd3mxkinRCV0cDQjiKytSkOjWV5jW13Niis
	 2dAH8n0GAw3aFnYE4Ebl3wbW2AURuRdbTqmoDnXzB0tVT0o+WLJdK+ZtFJY/dSFF3Qq2o
	 0eY48tiKtJ6Xj6QYU89+a7CtBjvLKOHyuUR+YF9fWV+WEFkuSH2KgGAE0jziNTqhfLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Sy2GUNUqskS/T68/7AJqPo3eO94lgZv5HXaMMTDYXCY=;
	b=iq06uXdreiDJ0u6jplpSfOWn7YB2YVjGohHeugKaHdigtpysamlKnSR+lNEk03J8kRo6
	 qa9tUL56R72YbPHzCg/ze9pU0P84WrmlDKTffUbcc2PWoaD6MiIaaiZubf0d09gtgBldM
	 PsZE3dDv9dq36RcgyyY7qp+8pj+Hc1xdW7p6qN9jgSxLwRu+IwPZHxeyZU08Jcttqjt9b
	 W9lzi07Wj59mlVDAT1hfU5QFpiP8IaynnGtJ4eGRmegnWRqMEZL5uFrDkJhCrGMijkYES
	 rFEZTs+8V5VIgwEFmb6ODiWc2l5TQBbmA7x4Xw9oT7jI6+nyk5hpN7qo4XHroqhmLVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNGeMEbP;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BB8606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 10:41:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BB8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SNGeMEbP
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4f16f23042fso1937934f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 02:41:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798713715; x=1799318515; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sy2GUNUqskS/T68/7AJqPo3eO94lgZv5HXaMMTDYXCY=;
        b=SNGeMEbPkd4voAgxIXPM+4lw7jhmpnAyDeXDqPQLwgk2XtVwnFTFAP3hPS9HEj+c1u
         +JXe+ZTVzxky44DxDIvzfr3zqVdtApOa4vVme1cu86aM6mzvYVzgBxDWY/6HfTYsl89l
         XqiJQjvjwUi+60XdeA//PHGUVPjDFSC+6QX7UW+e+A4ZVgvT5j8D4zByICU3C/WZBHDS
         zXLP65zmuIS044K7wgb0kRGdP+yAl/s0bXCRbbq+b2VAK98iz6DSegWYzHRgFtPLBwso
         1od0VH9JWU19EIijDuecizKP6oe9UaAnWG/9GRZOxc5GmeekZfvValPNPXkN7jL3OmCc
         BZ+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798713715; x=1799318515;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sy2GUNUqskS/T68/7AJqPo3eO94lgZv5HXaMMTDYXCY=;
        b=dKnPHX1DmlYZpqxDAsaRcfdpnrVSQ+SZgoHEsI+uijEVSR/82HxkAHpiCtwrl2zQhM
         SctzXRxH1Cmh/GIrpXFhearHvV73kA6hPsEZzIhRrNkZb8ooItJj6+21s8U4PxFsq5BE
         1OP2jxqh8b53oHaRckjB7/IuC8k0SHvAtCN5k9vuVX+J8ENLUtlLxVoq8shK22mS67EB
         vogqC7q/T92ar1cWzrxBrFq8ZW4Gq7WROp8rI9D/515B/+MHuFNJAe7ZSfDd931oBxf3
         fFKa90/x3EUX4EembHVz3MhFZFu+krfUiIedoVsAPd7xFU8QQfYn1GRbJA86Erx2UN1Y
         lCeQ==
X-Forwarded-Encrypted: i=1; AL+hErEmuFpe5FuIXAawxkvO1zNvW4DoVY4LrkuOz9xD+gAR/OmXvr5pCeSqd9eWzq1xDYG6Ol0r8U2bVKAyFxw=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9UnATkJJxSUP1jA7701M2MkpuGcGtu46cct/lomhqb0sPzbOS
	KvclDcYlF71TP/rlyNKiT1jOyHmXGbKckO0Xg/DDJyGMcbvzHJlHW82Z
X-Gm-Gg: AZFdTZdT8LVxzpCSmN5pRg8gIE+w9pFLQJyCDMv6v3J4sckhGOi877SIZUL4nshWY7x
	bD6gig5BenSHD/W0a/vVYydGbG8lcptWBeAS9Tcba5sdzirqXEfslm0WvpjZREE2Mp2kUzE3v3x
	Q8yJsK0aA7wx9HnlTOdG6wJmHmqAzS51EkWXlWeRzAzF5UjL/NNzBg6twbK5+bGnrn6uKGkWhZV
	o90pgIyCpyLKDVIcETbPznueMX0pSObG/RTpgHYkt2/EFnQY2IsXkxmvQSrRd8P3nXvlGd0/dDi
	Mt2aKQat+dRdPfargV8eQO7HECxH/npiSJgpcEMgyhdbwZS1oilBGtjTnd+Mk4/YN8okxF0wFBY
	ED1HSqRPIL5blCQJo4pRlyFJvWVaY3nX8t5tR6+UIvyalFYI9QCk/03Idp2LFX4Eh23TI1OZM7R
	gDOgE4LDxDpy99nG/ctJPTPmgWO/Dm+eKJdU59EpK4G9cQb/WupW6WBZJOepiA7/XjjAl521ZUr
	j1YzE+Rwg3dSpzPXFatrDGwe8kra4QppWesG+QgRIYCi+NUiSZDNUvVhItjhcw0QS5rBW7U7uD3
	rMzZAqpe90dYObTUduiItYiGAxKNRrxMTqWN7qihDXiYzfTbk3ygUeRG
X-Received: by 2002:a05:600c:4ecd:b0:4bd:bb06:c608 with SMTP id 5b1f17b1804b1-4bdcf8b8dfemr480700285e9.27.1798713714535;
        Thu, 31 Dec 2026 02:41:54 -0800 (PST)
Received: from [192.168.1.1] ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf4456d0c0sm108251355e9.13.2026.12.31.02.41.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 02:41:54 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
Date: Thu, 31 Dec 2026 11:41:08 +0100
Subject: [PATCH v2 4/5] drm/vc4: Reject atomic async page flips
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
Message-Id: <20261231-vc4-async-flip-fixes-v2-4-a1f55b96d443@gmail.com>
References: <20261231-vc4-async-flip-fixes-v2-0-a1f55b96d443@gmail.com>
In-Reply-To: <20261231-vc4-async-flip-fixes-v2-0-a1f55b96d443@gmail.com>
To: Dave Stevenson <dave.stevenson@raspberrypi.com>, 
 =?utf-8?q?Ma=C3=ADra_Canal?= <mcanal@igalia.com>, 
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Iago Toral Quiroga <itoral@igalia.com>, Eric Anholt <eric@anholt.net>, 
 =?utf-8?q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>, 
 Alex Deucher <alexander.deucher@amd.com>, Simon Ser <contact@emersion.fr>, 
 Mario Kleiner <mario.kleiner.de@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Oarora Etimis <oaroraetimis@gmail.com>
X-Mailer: b4 0.15.2

vc4 advertises async page flips, but its atomic path ignores
crtc_state->async_flip and completes the flip at the next vblank.

Return -EINVAL for atomic commits with async_flip set. User-space still
sees DRM_CAP_ATOMIC_ASYNC_PAGE_FLIP as supported because the core
derives it from mode_config.async_page_flip, which vc4 still needs for
legacy async flips. Fixing that mismatch requires splitting the
capability in the core.

Fixes: 4b4af74ab971 ("drm: allow DRM_MODE_PAGE_FLIP_ASYNC for atomic commits")
Signed-off-by: Oarora Etimis <oaroraetimis@gmail.com>
---
 drivers/gpu/drm/vc4/vc4_kms.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vc4/vc4_kms.c b/drivers/gpu/drm/vc4/vc4_kms.c
index 82a7f2ac4c7e..291c5d893f14 100644
--- a/drivers/gpu/drm/vc4/vc4_kms.c
+++ b/drivers/gpu/drm/vc4/vc4_kms.c
@@ -1093,7 +1093,15 @@ vc4_core_clock_atomic_check(struct drm_atomic_commit *state)
 static int
 vc4_atomic_check(struct drm_device *dev, struct drm_atomic_commit *state)
 {
-	int ret;
+	struct drm_crtc_state *crtc_state;
+	struct drm_crtc *crtc;
+	int i, ret;
+
+	/* Atomic async page flips are not supported yet. */
+	for_each_new_crtc_in_state(state, crtc, crtc_state, i) {
+		if (crtc_state->async_flip)
+			return -EINVAL;
+	}
 
 	ret = vc4_pv_muxing_atomic_check(dev, state);
 	if (ret)

-- 
2.56.1

