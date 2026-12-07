Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796652444;
	b=XugTNqGHpFPyl03a1gw6orSDYWyCDF8toVMh/NJ1aqIe58TNi44WvU95mdP6Dt+m6slw
	 xvUvMkPTXwpSq7sG8gfl5J2EdG7xdUZfwHnTwAmaKvhLGKhtk6XRh33HODe1o4ceA0/O+
	 4ApHp2oIcPGRI8Fs7SYK2K3R71vlk4S8A7YvyJ/0gKco+vLEA1aNDyL60Ts4sr1BVZw3F
	 dRDubKsnU6FEgKZqdhXKzxcbcthUtnQxNfQvb9kscP13wxXk04aRU5+gJ0g8LCww22mWZ
	 OkbBrhVZWU6AFh4Cdd1jruqrD8pi4qwhAgSMAr/ZX6OxwRF9JZkDBSLKOQxkg2IlHKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652444;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qAfOQm1M2RgSKzxeVyUzaKrinyFjZa9E0byFHaZKHc4=;
	b=waZoM9qxw8qWPArfWjDRuseqsKy0dlvqhWKNUE7d+5AQjVi4yQrsC1M9mf3ZJor6UGLS
	 P2+9IK92OMt8IQ4WiB/406rHCDHDdjRCVBwFe0Iq84Wns/HtgLtpBYAfQAtcFkr1FQ3LG
	 NWtUn+t5+vH/M9ngsEDY0P+hfSHTMJoljhsMcDu6aimT7bHLzTryvlRQHov0F9kY3kj4h
	 HxWqJ+xTdbegSmfUCXcxExc4VDekY+IL+cd5blHQQNIXBdXJUAhpF/qDmHPp8CuEG0MHG
	 Y8mWA2hom2vb1z5hcO09HMfDwK6JA8bk91NHmwoT+W7pFf153hnkDDYAz9AtJaJN9Jw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iuqk34WX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3B39606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Iuqk34WX
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796652444;
	b=gg2skcif5nhNdFng/B2ZW+vlKiZ8qoepu4oCfqKYoQIO+PpeNwukarYJth7ItXis/3KS
	 535bSfEzPY9DNW5fftHbDNeBjUj91Bej/Yg7EDHBuYaiSD8nQHVo3oCt3RyTLwCOFbWJi
	 w4gf6536AKN3aFttV4ZzcbvLt6/LQJf7yfb0sXg4L8oPlGeKA1a9uiWMmM4/zVRk1iW2Z
	 6GtlGL6x0qYt4rXr59Y1/U9B5K3oFYmKITI9b+yiR5f3F21tYe8qcWjJ/XuIZf3N6r7qN
	 GmudjyxCSgzGPH2mL6I614jSik7JdORltT0FlBQe1O0+pCCSEN5E+sH3q/l7ABHD1EQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796652444;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=qAfOQm1M2RgSKzxeVyUzaKrinyFjZa9E0byFHaZKHc4=;
	b=MLfHyGbJya/9J/m9tbyWkoAqGgYrNrNMxhWVijqmtS6n+EfUFCE6l2dM/zjL2fZTKRRS
	 h7gPIkBiLRWsAp7Qg6SP6dYTjMJzVdws2TZsi/MsMm1a1rR+3GWXMWkpjCBR/94Awq4Tx
	 cZQkgBlBUOa/yrGXZUfuhyDBBiYBP2ROSZ2Gt8Dr0nndTWvl82/5pKfQKmvH/t4ldJX58
	 xBHoajaJY6jIadUsP36xAuBYdbKFFjXaxl/5KppFQ8tj7zNt6hhjI7plOm5hyvwZ7qM27
	 4sBu781je0TCCmDe3/1hymU5uRVV1Dz/2vya6aX5+QeH5Ql99Yij7uMDMn+ESoqIvBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id DEC711F0093B;
	Mon,  7 Dec 2026 14:07:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796652444;
	bh=qAfOQm1M2RgSKzxeVyUzaKrinyFjZa9E0byFHaZKHc4=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Iuqk34WXUfOImg+VhgPpeLDkUqxCQYwklJ/S6CocVStGkoqyt6m1EMWUUd9GtpcGR
	 RJWcCQF410sC+QrCSyZBHnFgp9LEeTc2OeBcEBkM6k9h+PeseceRM54BQbyGdFp7D2
	 IQuTyUym3lyWyaDY5cuQnrFg6+gvF8sR3jweuPmSKgowrb3NNqLZPZH9aW85aPu+Yb
	 X+nPrcsbCThkKZK36E12W2k/4mm17/SasAE14U3+qi6nYf3jmwgfn5N+HyLxw+gPzZ
	 iJ3jazihldTFwr0QveebPJkUI1Md57919HEhiRiWRfBwKBVo9HCoUlJDgOhoNRQX7z
	 Cl6F2pB7xK6zw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 42F2B50D42;
	Mon,  7 Dec 2026 14:07:23 +0000 (UTC)
From: Jakub Ludera via B4 Relay <devnull+jakub_ludera.tuta.io@kernel.org>
Date: Mon, 07 Dec 2026 03:59:19 +0100
Subject: [PATCH v2] drm/nouveau/hwmon: propagate error codes from sensor
 readbacks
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
Message-Id: <20261207-hwmon-propagate-errors-v2-1-9e2244403140@tuta.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4WNQQ6CMBBFr0JmbQ0doagr72FYFBhgTKTNtKCGc
 HcBD+DyJe+/P0MgYQpwTWYQmjiwG1bAQwJ1b4eOFDcrA6ZoNKaF6l9PNygvztvORlIk4iSoJs/
 xlNkUazKwjr1Qy+89fC9/HMbqQXXcapvRc4hOPvvzpDfv78mklVbnypgML7owbXWLY7RHdlAuy
 /IF1SRwpcwAAAA=
X-Change-ID: 20261207-hwmon-propagate-errors-d55234a02ce6
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Oscar Salvador <osalvador.vilardaga@gmail.com>, 
 Martin Peres <martin.peres@free.fr>, Ben Skeggs <bskeggs@redhat.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Jakub Ludera <jakub_ludera@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796612359; l=4790;
 i=jakub_ludera@tuta.io; s=20261205; h=from:subject:message-id;
 bh=opQ2p0MlTA4fa6ydC27Y3j2PTOK2ccCy5NcPzmlmRO8=;
 b=nGrYViy9RzKq8zYC1SmH0C2IJQc988NhN/EypjnhB66oG2G9ilCnQZjFlrxIIv5gjsJ/kTLsg
 GVz5Y4c6PitAc6KPmprrynhtt5DyFxB5E+iQu6im4R4iXRvVTxaohSD
X-Developer-Key: i=jakub_ludera@tuta.io; a=ed25519;
 pk=PUqucmFLe292OYjR65M4jI5TnRJKljObf0+4MHb+N7c=
X-Endpoint-Received: by B4 Relay for jakub_ludera@tuta.io/20261205 with
 auth_id=1760
X-Original-From: Jakub Ludera <jakub_ludera@tuta.io>
Reply-To: jakub_ludera@tuta.io
Content-Transfer-Encoding: 7bit

From: Jakub Ludera <jakub_ludera@tuta.io>

The nvkm sensor readback helpers (nvkm_therm_temp_get(),
nvkm_therm_fan_sense(), nvkm_volt_get(), therm->fan_get(), and
nvkm_iccsense_read_all()) all return negative errno values on failure.

Currently, nouveau_temp_read() and nouveau_in_read() store the negative
error code directly into *val while still returning 0, and the fan,
PWM, and power read callbacks assign the negative return value to *val
without checking for errors. As a result, userspace receives bogus
negative sensor readings instead of a proper sysfs read error.

Check for negative return values across all sensor input readbacks and
propagate the error code directly to the hwmon core.

Fixes: bfb96e4c344e ("drm/nouveau/hwmon: Remove old code, add .write/.read operations")
Signed-off-by: Jakub Ludera <jakub_ludera@tuta.io>
---
Changes in v2:
- Guard against out-of-range negative overflow values (< -MAX_ERRNO) from
  nvkm_iccsense_read_all() in nouveau_power_read().
- Add Fixes: tag for commit bfb96e4c344e.
- Link to v1: https://patch.msgid.link/20261207-hwmon-propagate-errors-v1-1-8b66429176fb@tuta.io
---
 drivers/gpu/drm/nouveau/nouveau_hwmon.c | 29 ++++++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_hwmon.c b/drivers/gpu/drm/nouveau/nouveau_hwmon.c
index 726397ab035d..cf20b0514516 100644
--- a/drivers/gpu/drm/nouveau/nouveau_hwmon.c
+++ b/drivers/gpu/drm/nouveau/nouveau_hwmon.c
@@ -25,6 +25,7 @@
 #ifdef CONFIG_ACPI
 #include <linux/acpi.h>
 #endif
+#include <linux/err.h>
 #include <linux/power_supply.h>
 #include <linux/hwmon.h>
 #include <linux/hwmon-sysfs.h>
@@ -378,7 +379,9 @@ nouveau_temp_read(struct device *dev, u32 attr, int channel, long *val)
 		if (drm_dev->switch_power_state != DRM_SWITCH_POWER_ON)
 			return -EINVAL;
 		ret = nvkm_therm_temp_get(therm);
-		*val = ret < 0 ? ret : (ret * 1000);
+		if (ret < 0)
+			return ret;
+		*val = ret * 1000;
 		break;
 	case hwmon_temp_max:
 		*val = therm->attr_get(therm, NVKM_THERM_ATTR_THRS_DOWN_CLK)
@@ -417,6 +420,7 @@ nouveau_fan_read(struct device *dev, u32 attr, int channel, long *val)
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
 	struct nouveau_drm *drm = nouveau_drm(drm_dev);
 	struct nvkm_therm *therm = nvxx_therm(drm);
+	int ret;
 
 	if (!therm)
 		return -EOPNOTSUPP;
@@ -425,7 +429,10 @@ nouveau_fan_read(struct device *dev, u32 attr, int channel, long *val)
 	case hwmon_fan_input:
 		if (drm_dev->switch_power_state != DRM_SWITCH_POWER_ON)
 			return -EINVAL;
-		*val = nvkm_therm_fan_sense(therm);
+		ret = nvkm_therm_fan_sense(therm);
+		if (ret < 0)
+			return ret;
+		*val = ret;
 		break;
 	default:
 		return -EOPNOTSUPP;
@@ -450,7 +457,9 @@ nouveau_in_read(struct device *dev, u32 attr, int channel, long *val)
 		if (drm_dev->switch_power_state != DRM_SWITCH_POWER_ON)
 			return -EINVAL;
 		ret = nvkm_volt_get(volt);
-		*val = ret < 0 ? ret : (ret / 1000);
+		if (ret < 0)
+			return ret;
+		*val = ret / 1000;
 		break;
 	case hwmon_in_min:
 		*val = volt->min_uv > 0 ? (volt->min_uv / 1000) : -ENODEV;
@@ -471,6 +480,7 @@ nouveau_pwm_read(struct device *dev, u32 attr, int channel, long *val)
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
 	struct nouveau_drm *drm = nouveau_drm(drm_dev);
 	struct nvkm_therm *therm = nvxx_therm(drm);
+	int ret;
 
 	if (!therm || !therm->attr_get || !therm->fan_get)
 		return -EOPNOTSUPP;
@@ -482,7 +492,10 @@ nouveau_pwm_read(struct device *dev, u32 attr, int channel, long *val)
 	case hwmon_pwm_input:
 		if (drm_dev->switch_power_state != DRM_SWITCH_POWER_ON)
 			return -EINVAL;
-		*val = therm->fan_get(therm);
+		ret = therm->fan_get(therm);
+		if (ret < 0)
+			return ret;
+		*val = ret;
 		break;
 	default:
 		return -EOPNOTSUPP;
@@ -497,6 +510,7 @@ nouveau_power_read(struct device *dev, u32 attr, int channel, long *val)
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
 	struct nouveau_drm *drm = nouveau_drm(drm_dev);
 	struct nvkm_iccsense *iccsense = nvxx_iccsense(drm);
+	int ret;
 
 	if (!iccsense)
 		return -EOPNOTSUPP;
@@ -505,7 +519,12 @@ nouveau_power_read(struct device *dev, u32 attr, int channel, long *val)
 	case hwmon_power_input:
 		if (drm_dev->switch_power_state != DRM_SWITCH_POWER_ON)
 			return -EINVAL;
-		*val = nvkm_iccsense_read_all(iccsense);
+		ret = nvkm_iccsense_read_all(iccsense);
+		if (ret < -MAX_ERRNO)
+			return -EIO;
+		if (ret < 0)
+			return ret;
+		*val = ret;
 		break;
 	case hwmon_power_max:
 		*val = iccsense->power_w_max;

---
base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339
change-id: 20261207-hwmon-propagate-errors-d55234a02ce6

Best regards,
--  
Jakub Ludera <jakub_ludera@tuta.io>


