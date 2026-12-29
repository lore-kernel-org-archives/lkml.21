Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798584726;
	b=1hD+fLopn7vG+kGVKGdV4Ptu/Ono7rI37MgAXaXjF4tN8bv6MHBey3QohceH4xu0f1SI
	 StnLb41lyBe9z172xWZzbwmSaWE7NcMR2N6Ulyi41/SrETynyUX8UK1AJcsgYLERMkiIS
	 v2ZuUuGrFHn3zoHhuVeqCEqjd5ZItjj2QMOz1BS+h2LMg0Md2uRFe9DAF1aJqGm3wWZJY
	 HymCFnr1NXmhPS4P1CGk9u+WSA9PzSlfT1/iv2B+YYR2XNEhK804c43qD/KCssoNQiywQ
	 QfzKbI55SK/B8pyDI8X6+AJur/jVk6zq8ohlWHGaq9g5XTlev2Aje5Xp7sYctByq3eQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798584726;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=shQF2plKHZZxamtKdNkliVfauPF77pUQESceMMMsyRA=;
	b=CwIPimbtAOokcV7YxNvMdecvWRsYzcXr9jnDtwZw6yTNfbQ+EjhvT/CKKxJrjlDZrqXU
	 OZhzZL/9+iJ/Mby+Su2gB1gumK1St4AGgvCGUyyyAKFZv7g25g1GSyQtltd2tFJfzUQFS
	 6ibgwcqjt4hPWmSUAHOnrEeEwB4iXFOG+MVLZlsPVuOo8sBOWs0a8IGpIi8XHI01TkyLV
	 P8jgdPyCJH2hjgqzq2Xx10iHO+YPG3w6E0vtKA47JJ70nNOMuSrKhCHai2Wa4rOp80v/V
	 Et/KgHMc9/GZPY1B8Gn/C1ou+3KR6EGMULYC1l80RfY2VXjZzXNeFtp1/u6Zz7XTgyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkmVbXwm;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8022606A335
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 22:52:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8022606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PkmVbXwm
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so3870589a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 14:52:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798584725; x=1799189525; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=shQF2plKHZZxamtKdNkliVfauPF77pUQESceMMMsyRA=;
        b=PkmVbXwmsAPcZ51dpl2ui68U144c7EutS3r3J1vzpVXrC8YbSw5xlcelrFaZF+1UuY
         VTks3iLwoWP3yigIz2UcdgFsaMWbZd+4XTDaO1NiCVy8wS3aLPM0YWk3Ij+3PjuVKuJS
         WgIVm9V5DSwROCFTA8oW+5fqhF9ooZCSv0gQ+sHjmiIqmt61dMZRNSSYYCaWOBbbD7FE
         z/oIcod1HDoL5s9yFz2/g0Nd5Gvv/dAxHesA7Mn783YFTnwydpYELza899Drwx+9XLDR
         MIexfF1qKkqgJu/X1j7LQ08HcrUmeF2rmRJB6qEaZktEIWMEvm/k9ATFkL4OF9Ktoi9X
         mh2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798584725; x=1799189525;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=shQF2plKHZZxamtKdNkliVfauPF77pUQESceMMMsyRA=;
        b=cE647HSri9NH9Lz6jVH6qXukxMYHBJAKzwax515GEa5DMuilItPwVcRDfZQ48v9sCM
         g5eCGJlfsuRRurbYlkSwGxtBP1tdRjIIJO5Rcjs008jw4pI+z0bHspS3OK/HTnLNW5gD
         OlsOUogWaeYQmE02615XmtOiP63RH8NkY7oosAo43SEFskwB3UOcDC6/k5cVOg1DDlru
         PX5is08NRxv2dBIMWAo9PQ3NPrVF7veGbH8JR3KuU6yg9fhXRJDdQo0RKxV4TWkyeX6M
         4uDnXka+BxJmSte5JEhMMA6iFjUu7pkUJFu5XSiezf+nCglN6bIBG2t556xDT0i4g6n0
         9l4A==
X-Forwarded-Encrypted: i=1; AL+hErGSXTMSjv5PcRdxVgxxHJnaQMBx1dgeRHcJ5lXPhPJcihas8PnVyTuCbDNKkIG2hfvr5gXtu/HhgPVjy+0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3O9Oq+d7XINoEHeFZds14xidxz3Bg0TWCelZmyjyacdrfG5bG
	3ewlpBTCQdw7OHJeulNXPGx4dLCB9igda1UvGGjNGNhPCtjvtLl/9kB+
X-Gm-Gg: AZFdTZcqCpyxl8hViN5crfy9oGTyIYX+tpUUCl2Z22hshYi6doHf9g4MCDbx/egBxFv
	yDYOH0QJN9XQUdXMr1ZTY9IHpu6UDYWMgT1XQ9qx0qJ4Fk9WpDD2Bqj/zQ3qoS7emQzU3waFCya
	E8GJgTbx4gCSgvR3a9iGFTdRHaZk0Ss6uWQ5yeQRi8VBR0AsAgU3neMywOFjSjaQ6OPfspyBbCI
	4vsH0/H5Sv9ZadvEPcw/dQ/igi+SC9lxJoKeYy9wnrbOzF/g/0ih0ktC5tKvhUyPJRfb0roaFtI
	2chXu7h7p7snxcYuyd5WmWVDmvmNgqkShZmGGShvhaf4Mxpi2yV1D3Qn7Rpfed06MmwnRoL9yVX
	MvVnGZR4lkKEuZOavOXau0HhZyvchOXUoU4Iu5F3Fp4cPu8SQUsIGQ7HpPl/CH5MrDRRq/KJGio
	r5+qgJtiXERC/c3RVt0tDVhMWrexcpg6czadeo9P6B3sB6wAVEKSJccG7Ip6NYKnK14H6SPj6lo
	j4S5H4fF3FKUOCy1Xzonm5JhF9TfOMz1pfNDWIXpF6+BY+iI8s2foJ8uY6/4ygUFu1NK8vlZFvq
	SkeouaaRvX7eO4SQ9OBeaykJ8EBOE3gFJopZR/+LkSbmOjb7sS5s5GRQ4sFBr9mOyXUi+cEQf8X
	tPvEGcvXks35V
X-Received: by 2002:a17:90b:5346:b0:3b0:a7b5:c044 with SMTP id 98e67ed59e1d1-3bbbaead3b1mr12266853a91.1.1798584725008;
        Tue, 29 Dec 2026 14:52:05 -0800 (PST)
Received: from anon-laptop ([2401:4900:8901:5abd:e8c9:f171:1951:c115])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm47483088a91.3.2026.12.29.14.51.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 14:52:04 -0800 (PST)
From: Wahid Khan <wahidzk0091@gmail.com>
To: airlied@redhat.com,
	kraxel@redhat.com,
	dmitry.osipenko@collabora.com
Cc: gurchetansingh@chromium.org,
	olvaffe@gmail.com,
	maarten.lankhorst@linux.intel.com,
	mripard@kernel.org,
	tzimmermann@suse.de,
	simona@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Wahid Khan <wahidzk0091@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v9 3/4] drm/virtio: release the suspended state on unbind
Date: Wed, 30 Dec 2026 04:21:38 +0530
Message-ID: <20261229225139.3461470-4-wahidzk0091@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261229225139.3461470-1-wahidzk0091@gmail.com>
References: <20261229225139.3461470-1-wahidzk0091@gmail.com>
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

drm_mode_config_helper_suspend() keeps a duplicate of the modeset state in
dev->mode_config.suspend_state until drm_mode_config_helper_resume() uses
it. The state holds a reference on the drm_device. A device which fails to
resume, or which is removed while suspended, does not get that far, so
unbinding the driver leaves the reference in place and the drm_device is
never released.

Drop the state in virtio_gpu_remove().

Fixes: cad6a879a7fb ("drm/virtio: Freeze and restore hooks to support suspend and resume")
Cc: stable@vger.kernel.org
Signed-off-by: Wahid Khan <wahidzk0091@gmail.com>
---
 drivers/gpu/drm/virtio/virtgpu_drv.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/gpu/drm/virtio/virtgpu_drv.c b/drivers/gpu/drm/virtio/virtgpu_drv.c
index 196003a57a9..1eb8154be0b 100644
--- a/drivers/gpu/drm/virtio/virtgpu_drv.c
+++ b/drivers/gpu/drm/virtio/virtgpu_drv.c
@@ -142,6 +142,15 @@ static void virtio_gpu_remove(struct virtio_device *vdev)
 	if (drm_core_check_feature(dev, DRIVER_ATOMIC))
 		drm_atomic_helper_shutdown(dev);
 
+	/*
+	 * A failed resume leaves the state saved by suspend behind, which
+	 * holds a reference on the device.
+	 */
+	if (dev->mode_config.suspend_state) {
+		drm_atomic_commit_put(dev->mode_config.suspend_state);
+		dev->mode_config.suspend_state = NULL;
+	}
+
 	virtio_gpu_deinit(dev);
 	drm_dev_put(dev);
 }
-- 
2.56.1

