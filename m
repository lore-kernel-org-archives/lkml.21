Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618721;
	b=3YQs3oR6eRJz90I8aX+p0EmMHSqdPyn1tSD0mpcSN2z3xQ5tEK2sqS5KtRdWPz1M6EHL
	 9GOJJdqItydao6RZrso5lhHFsPYPvWE7fzob7xmmYFvD3OM8oVOG49o4+TBID21lkMJUb
	 FJU3I64esJ2QY804kgVE7I2LFwEYQ16zTAAVbzvvbO2wVjnlejH6NRytoZe5yiZnpvPjw
	 gZZMI20hR/EQCwNrjOprVufhK9/s3yhecWxDtYwCUTbgDK5aBSyl/HnFrcDmt33/kSeIe
	 QRaxTTVLHVH05sciIIsVOzlApbiBGrEeEzzMHoOX0q5mOzbX1XMOjj217L2NxCS0kVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618721;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=6WIna+Ay6IVHKyyTES9XWbFApuZzw7qK4LY4oGdYH7s=;
	b=r+3UqokrOPHDuVu3uSGVocjqvMrsh8eA5p/Y3s9F0uxHVVHGt9jcEznLaAwcnWF78ZZT
	 KVGgQvcXl1uaXOoy/dXSNVcXYwMIcAeAknMI3ZICQUMhJVPzLTLdsT3nOSOm6PcQsNGBZ
	 Mct8+fSFFBkH9q6iSEG+MEop4tPx7rkA99G7PwVmwM5eiP9Z2clOuBZI2Bn4EADxqCuGt
	 0kUN5XP3MlxhZMa2Qj/8gVI2DUvg3JkEmuvYBaTabCyoFhY3sxaKn1QMb/rreDVPl91H/
	 xdK2qMrQK0jvS9LjD/SNmPQOtT+Yy8QK0VptaNrnKRCRHaQXSuAxSoZGBWeqlgXMRXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Nc1zxcXK;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAD3A606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:32:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAD3A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Nc1zxcXK
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id BB7B81A1B3D;
	Fri, 18 Dec 2026 18:31:59 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 881CE6044E;
	Fri, 18 Dec 2026 18:31:59 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 9FBAA103C1006;
	Fri, 18 Dec 2026 19:31:52 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797618717; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=6WIna+Ay6IVHKyyTES9XWbFApuZzw7qK4LY4oGdYH7s=;
	b=Nc1zxcXK7J4g4Lm3C9nIBjMUMHHRbLVQfAjeUoKlG9zFIduDZWRjR5zkCIyjWMLYOXNjp0
	ZAURKada83KQN5cs1jBP97TaQhCrjKb5TsydebL8bOj9Ncp5b09cuMqtO8BkXIABQxmqTa
	63YL7+a4B90xYRSg0hL/3vVwl1Sfo28XVtsB2WNrlGFQUSNE8aKoncIKo9MOksy1AHtbp/
	lXRZiiNJcWwO0YyLN8nY1bpDiGoacCjuL/mGL0RUU1zHEFOGzXgeDkuZGAY9WWR/etbeoy
	rXCo6a0cxhi3rLY0DaPOR0JhwDD71ZQ5E0LsYMpKXsGSvzynZTVqximoTc/O0g==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:28:19 +0100
Subject: [PATCH v8 30/42] drm/vkms: Introduce configfs for connector type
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
Message-Id: <20261218-vkms-all-config-v8-30-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
In-Reply-To: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
To: Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Lucas De Marchi <demarchi@kernel.org>, 
 =?utf-8?q?Ville_Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Louis Chauvet <louis.chauvet@bootlin.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>
Cc: Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com, 
 victoria@system76.com, thomas.petazzoni@bootlin.com, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-doc@vger.kernel.org, markyacoub@google.com, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4409;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=y5sd+6MNpKsIJ7KNQNThIdN26fV0C4ch5+bFe+gpoUw=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs5x0PCyYN+sITVT1AnYetArbC/ouIecqzgC
 hovrQV0KUyJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7ORsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOKblQ/9GRSWER+W1izsjuMggrxt75JYlO8Kbcp
 Ph5Urrg6SbWIEKfg6NvElrKcRL0laryrwMiugvsEoA4re6oedHVQc8/SCgP5R1E7VzMEgOuAm51
 Zko/SjVWbuipNmfOAusn/tNXeel6PjFJY/LTgmwFate0PWHzQXO0RZIiMVw4vkbQpMaG95WVAF2
 Jwr6OusEyuhvRvY2QZUuJLf32GE5DuW81H5UprhKfxeOApV29ATpqwmCXDp833+toJO+DtQSEe7
 qogo+eERPsHO2ijI+UpiDvW9rauEGYkyNe0tAoLpdPDf5M4MuxGdZagQN07cObqFp8ple7bAVYE
 gkDL9wOUyKUyMQWzPcUnHbeWu4fmT0lg1CK5Z+qHaa+nJmPCnUkremALT4BgRv86tuKPcdFsNny
 Mu4tEPeywdWaznkTOQmTaxVvrw2OjnlMiAUK9fp2hjndELspt3lKfYcbFwn2FBIZJvMM59SFAe4
 vAQzcvRtqXx0Q+so9Mk4s4WuyC/AlVqBFZZV9ljlCAk1G+PodUmnu64rhgKv4nQKo7+bILB8+Yr
 1OhDvcMkoXY2NAKUBZMx/WD5sucBFE0mdNr51t6Zb8EUu0r7aTMG770gto0wI2lH6Cqo1bYN7Pk
 BE/fTdCl2dZmyqKUF/SgL7u53BeuPID6zEF1LucJHBgOMTduyt/U=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3

Add a new attribute to connector to change its type. This is mostly
cosmetic and don't have direct effect in VKMS behavior.

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 Documentation/ABI/testing/configfs-vkms | 11 ++++++
 Documentation/gpu/vkms.rst              |  3 +-
 drivers/gpu/drm/vkms/vkms_configfs.c    | 65 +++++++++++++++++++++++++++++++++
 3 files changed, 78 insertions(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/configfs-vkms b/Documentation/ABI/testing/configfs-vkms
index 2db0c950adc4..4974f3851090 100644
--- a/Documentation/ABI/testing/configfs-vkms
+++ b/Documentation/ABI/testing/configfs-vkms
@@ -37,6 +37,17 @@ Description:
 	the status triggers a connector hotplug if the device is
 	enabled.
 
+What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/type
+Date:		Nov 2025
+Contact:	dri-devel@lists.freedesktop.org
+Description:
+	Type of the connector. Possible values are the DRM_MODE_CONNECTOR_*
+	numbers from drm_mode.h, restricted to one of Unknown, VGA, DVI-I,
+	DVI-D, DVI-A, Composite, SVIDEO, LVDS, Component, 9PinDIN,
+	DisplayPort, HDMI-A, HDMI-B, TV, eDP, Virtual, DSI, DPI, SPI and
+	USB. Writing fails with -EBUSY if the device is enabled and the
+	connector is enabled.
+
 What:		/sys/kernel/config/vkms/<device>/connectors/<connector>/possible_encoders
 Date:		Nov 2025
 Contact:	dri-devel@lists.freedesktop.org
diff --git a/Documentation/gpu/vkms.rst b/Documentation/gpu/vkms.rst
index b58e96a3c273..f2622b3fd8af 100644
--- a/Documentation/gpu/vkms.rst
+++ b/Documentation/gpu/vkms.rst
@@ -137,10 +137,11 @@ Last but not least, create one or more connectors::
 
   sudo mkdir /config/vkms/my-vkms/connectors/connector0
 
-Connectors have 1 configurable attribute:
+Connectors have 2 configurable attribute:
 
 - status: Connection status: 1 connected, 2 disconnected, 3 unknown (same values
   as those exposed by the "status" property of a connector)
+- type: Type of connector. Same values as exposed by the "type" field in drm_connector.
 
 To finish the configuration, link the different pipeline items::
 
diff --git a/drivers/gpu/drm/vkms/vkms_configfs.c b/drivers/gpu/drm/vkms/vkms_configfs.c
index fe91168f888d..26dbb9301b1f 100644
--- a/drivers/gpu/drm/vkms/vkms_configfs.c
+++ b/drivers/gpu/drm/vkms/vkms_configfs.c
@@ -1090,10 +1090,75 @@ static ssize_t connector_status_store(struct config_item *item,
 	return (ssize_t)count;
 }
 
+static ssize_t connector_type_show(struct config_item *item, char *page)
+{
+	struct vkms_configfs_connector *connector;
+	int type;
+
+	connector = connector_item_to_vkms_configfs_connector(item);
+
+	scoped_guard(mutex, &connector->dev->config->lock) {
+		type = vkms_config_connector_get_type(connector->config);
+	}
+
+	return sprintf(page, "%u\n", type);
+}
+
+static ssize_t connector_type_store(struct config_item *item,
+				    const char *page, size_t count)
+{
+	struct vkms_configfs_connector *connector;
+	int val, ret;
+
+	connector = connector_item_to_vkms_configfs_connector(item);
+
+	ret = kstrtouint(page, 10, &val);
+
+	if (ret)
+		return ret;
+
+	switch (val) {
+	case DRM_MODE_CONNECTOR_Unknown:
+	case DRM_MODE_CONNECTOR_VGA:
+	case DRM_MODE_CONNECTOR_DVII:
+	case DRM_MODE_CONNECTOR_DVID:
+	case DRM_MODE_CONNECTOR_DVIA:
+	case DRM_MODE_CONNECTOR_Composite:
+	case DRM_MODE_CONNECTOR_SVIDEO:
+	case DRM_MODE_CONNECTOR_LVDS:
+	case DRM_MODE_CONNECTOR_Component:
+	case DRM_MODE_CONNECTOR_9PinDIN:
+	case DRM_MODE_CONNECTOR_DisplayPort:
+	case DRM_MODE_CONNECTOR_HDMIA:
+	case DRM_MODE_CONNECTOR_HDMIB:
+	case DRM_MODE_CONNECTOR_TV:
+	case DRM_MODE_CONNECTOR_eDP:
+	case DRM_MODE_CONNECTOR_VIRTUAL:
+	case DRM_MODE_CONNECTOR_DSI:
+	case DRM_MODE_CONNECTOR_DPI:
+	case DRM_MODE_CONNECTOR_SPI:
+	case DRM_MODE_CONNECTOR_USB:
+		break;
+	default:
+		return -EINVAL;
+	}
+
+	scoped_guard(mutex, &connector->dev->config->lock) {
+		if (connector->dev->enabled)
+			return -EBUSY;
+
+		vkms_config_connector_set_type(connector->config, val);
+	}
+
+	return count;
+}
+
 CONFIGFS_ATTR(connector_, status);
+CONFIGFS_ATTR(connector_, type);
 
 static struct configfs_attribute *connector_item_attrs[] = {
 	&connector_attr_status,
+	&connector_attr_type,
 	NULL,
 };
 

-- 
2.56.0

