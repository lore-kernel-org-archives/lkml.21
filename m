Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439692;
	b=CWfvHDHNBVnIABUPwc0x2ZoMJHB6KN2QVhv33DgtYX/A9EoATfw70QejYSg9+RTMIQcD
	 M1+MNItAGpPQvHlLdMKr3zXLqwIDSR2KDHOWaCni1VvM48SS8SIIPH/oNwlofGnMR2GWk
	 eyd0Ct7BuI6YN2pxfXgrsoZJthNY9kt+zszK0scljo2F88MTLz2mFgsxdJo7DJvTTzV5/
	 VHjDZw7LcB3kYQheh8RACfh/8kon6CnIz2oXukxo5kFQJKxFrj0mEdm1HWBmNvBJOvijL
	 WCumfUeCpZzDu8TkiHPGL80M/RRT/pWuW3PRBSqX0JuEKE3WHQqkl/cq2Q6BxNwtnVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439692;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fYgnpk76SbhaHgRK66bne9AMEJNw2GsCM3yKmPLfQ30=;
	b=xmmOR3ui7Tq39ArC8tV0rGtlYW8vnM45gzXqtOUp+6Teg+O3cbFhMe2uU2qYz9Wf6y1F
	 p9H3DzpS44pX6YvgusU5y56fizM/XO+yrq7hXSZkKVAQadPN9QO0ywiT1wby7RnGYnMtA
	 YA7qZFRmoLdpt/9wIdGWgjetyhFbnsTk2KtR77T9XeVpSFzJlhPbzlQADA2q02K1lRh2g
	 yqspuV/avSedU56LRU/lEJ5T+kXgwySYnxS/9TZJddJCJr81Y9+1aKmrHKeHocn/hkIR7
	 gxRXOykil3AipNk2caJzNtOw4OkTa/Fi8D/kUNJENhBGwFZ0OkijLV437K9hj0RgEgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bd9pQXoo;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C5D606A32C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 16:48:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C5D606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bd9pQXoo
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38a456f1491so6011416eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 08:48:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797439691; x=1798044491; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fYgnpk76SbhaHgRK66bne9AMEJNw2GsCM3yKmPLfQ30=;
        b=Bd9pQXoo8WV3K4ACq7xugbme8eX4mr5jSPbYxF7vdyuQj+dgf1ooKMZobxmdaJKl+v
         ysGRs0DC4lZq07oVdl9xwAplpSjVgEbQ6S/EIL+hyV1Pmj4kSyI5IaoTJrfkzypjayH1
         5gBlFZM5kzZx1BIJTepLR/D5x+0b+pJJNDsXo415i8j2vwu6ira/WXwO+OzHs7qo6XAA
         KXrFiLxrCyn2Kt0uEEzBmRgpf3TJ30ahSG+duuKzUvZjxylRqK+bZ+56l690ujsQOWKg
         xYzI7yu5Cj2/nXW5lRX3gMqt0PtslXwR/LwSRThLaqYo9hWneFXaEKOwa/oyH2pEMgCz
         kYvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439691; x=1798044491;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fYgnpk76SbhaHgRK66bne9AMEJNw2GsCM3yKmPLfQ30=;
        b=oyVA8Kx284rK3gQhVJVeQm4jtXKKcrxdikNHrUJjPXX6TKTOEDtB9h63QWTEytwAbO
         +JS0CE/j7vk6xmY+1dzdTFv8vJr8D3iF9ar/FO+KEWqmFmb8tr7g2AHWdgTt8JzCdouI
         EVtdPbwJFHhOn+EnNt6CKftZM+bA3dltoS187g/wAKF2wYAZ+vA55/aJH/CbkNPldfND
         QcuYx/iqVVrMmSEHeO7L2Ju3/g9RYglQ5oInKmMCdFhYk6jlwMT7Cm2FkSmYLsknkjCl
         v8BYXT5fpAHTSboJkNdfP5qb0nVr0D6/J4C46pKuYHq7GF5mnn5i9EVtj6Wwkt6W4WtZ
         PmCA==
X-Forwarded-Encrypted: i=1; AL+hErGv9pVHkdm0/HVdK7uoGQnZ9cVKSUrDlCqxHlM5ACbQmt6ZXydCUTD801WUOev8oWGx3Y9807Zhi/Nd6Ck=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg47qgJE08sorBskMliIpJp+lrL0rYP48xsP65dAdKgwSzkHmw
	mwAMBP/vEArzzZKiW509QN0ryh43V7qp7MXmAxSwCNIHPUo+5ORU7/4=
X-Gm-Gg: AZFdTZdcj7IGTCfGif7F3NqxDH6jPLRjfQSBH9q1HbYK2RXuLRk1Znx3sLfHcpS5BOW
	zu1AC7O4d2vun0GH3DFJ78cQUCPxspW7F1ASaMqJOYwfEA2eWu5v0OOy49P1VVLhGAw+0Cj6HtN
	UkMYciIac4ImDOhFHNhUizdcJdAydECQVYeu4zeTOBfb5HhwyCrYm7i+cinMFzVSXi5LdYU6+Ld
	sU4ZMJE0z2J2/CVYFEAZOS26voNnBPaboakltAdZDG+/XzelYqpQpFdI02fbGfpnY2ehSBA3Es3
	1VaOnvr4nJzrihz+Z3omsAI6ZSCl1OCfbAyAzBnTMXiOHGf4uKisHTEwziDj7KSG+sHiOeskcDc
	wIBTMttROAsQbyVZgyv3kdfgcbT4O2tqiYJmRC5uvj2wD90sLgBTGYLbhVj3imtexNhFXdiyGDc
	j6VPbTzENk6n5U4YdPFkCMsGjCz4hyBeiUIXxyHiOsvFOgsf6Fo2DTXJm7u7vtLEeKsGoyGGPeO
	+DZebpfK9A+Cp1C4k28x7pwEHQs8OlRIGl+p5yMpu85i0AVByrnTAvGcCdGgbO9e34i9G2i1F13
	r4C4Ebsxtzkf4d5nT01Lmex0+BUxw9sXjNRwxw4KvavkJu2SKcPIxWRt6sTlH8VJI6Vv0QhMWKo
	8i7ffiWDMjbpwUoGGV+BtBmKMoNLIpMZU4X4=
X-Received: by 2002:a05:693c:65d9:b0:38a:5951:97b7 with SMTP id 5a478bee46e88-38a595198e8mr2487011eec.2.1797439690357;
        Wed, 16 Dec 2026 08:48:10 -0800 (PST)
Received: from localhost.localdomain ([2406:3003:2002:639c:f436:49d7:b03e:eb57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a003basm12705915eec.14.2026.12.16.08.48.08
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 08:48:10 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Vadim Pasternak <vadimp@nvidia.com>
Cc: Yige Jiang <yigejiang86@gmail.com>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] platform/mellanox: mlxreg-hotplug: Clear hpdev.pdev after unregistering it
Date: Thu, 17 Dec 2026 00:48:05 +0800
Message-ID: <rc-300c-20261202-vc-208-a44952eafb34@gmail.com>
X-Mailer: git-send-email 2.50.1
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

mlxreg_hotplug_device_destroy() unregisters data->hpdev.pdev for
MLXREG_HOTPLUG_DEVICE_PLATFORM_ACTION items (the line cards of the
modular systems) but, unlike the I2C branch, leaves the pointer set.
The data lives in static tables in mlx-platform, and
mlxreg_hotplug_unset_irq() destroys every slot on remove. So once a line
card has been extracted, a root unbind or unload of mlxreg-hotplug
unregisters the freed platform device again, running device_del() and
put_device() on freed memory. The same happens on the second unbind
after an unbind/bind cycle with a line card present.

Clear data->hpdev.pdev after unregistering it, as the
MLXREG_HOTPLUG_DEVICE_DEFAULT_ACTION branch does for its client and
adapter.

Fixes: bb1023b6da37 ("platform/mellanox: mlxreg-hotplug: Extend logic for hotplug devices operations")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Yuanfu Xie's patch [1] changes work initialization in probe.
This patch covers the hotplug device teardown path.

[1] https://lore.kernel.org/r/20261212044200.2936825-1-yuanfuxie@stu.pku.edu.cn

Compile-tested: arm64, GCC 14.2, W=1, CONFIG_COMPILE_TEST=y CONFIG_MELLANOX_PLATFORM=y CONFIG_MLXREG_HOTPLUG=m (object only, no new warnings).
Not runtime-tested.
Trigger: root unbinding or unloading mlxreg-hotplug (or mlx-platform) after a line card was extracted, or a second unbind after an unbind/bind cycle with a line card present; NVIDIA modular switches (DMI board VMOD0011) only, and only root controls the unbind.
Found by our LLM-integrated static analysis tool under development.

 drivers/platform/mellanox/mlxreg-hotplug.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/platform/mellanox/mlxreg-hotplug.c b/drivers/platform/mellanox/mlxreg-hotplug.c
index 79a9d38440a4..ca10649b3ffb 100644
--- a/drivers/platform/mellanox/mlxreg-hotplug.c
+++ b/drivers/platform/mellanox/mlxreg-hotplug.c
@@ -193,8 +193,10 @@ mlxreg_hotplug_device_destroy(struct mlxreg_hotplug_priv_data *priv,
 		}
 		break;
 	case MLXREG_HOTPLUG_DEVICE_PLATFORM_ACTION:
-		if (data->hpdev.pdev)
+		if (data->hpdev.pdev) {
 			platform_device_unregister(data->hpdev.pdev);
+			data->hpdev.pdev = NULL;
+		}
 		break;
 	default:
 		break;

base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
