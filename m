Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618553;
	b=wBPEKDvTPLL6F3Gm2TcL5KzsKpW/qWmzRwLCoGBpGvF1X5lY8CR21d9tQv62I+WJzZCv
	 eHbhzkHRS0tC+9VZR/A7T30eSeiuRwHxXr1b3oVXIuFC+YSAZdE/nBb8V1bpYF7qZDWVg
	 oCidBvujooWqz1EpGHlXBwSB+yWEQQkhAvfpVJenBtwR9KQrIF4tDm+Orth0hKXW/TAjM
	 +yLWKtI+T5r5itGHaRLkHwtkNhNGP/qTeW6nBjSfr5zggNYepHoJvOzhSroizsPB/xowp
	 xHtVuhlk0fIhP8Is8ynoZP0LP2ainSGlzPuEpt26FREN2eR4OQogDTkf12+lVyC/P7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618553;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=1SzS3MO8f/78qM6yzP44rYbFW+7DRI+n7yBRDBW9jzc=;
	b=DjR6FM6V1IVpkgPplsnlRaUcgidnXsn17dwM5z1s4NwTDHjRSclBIVsYxc9i5ofne9o8
	 VVL4fwJHgLpsKy+UhtvnDG8ENOrV044mL1LsMNIejHxuLrt4cDZgDFKwJpVNq3M4yeK65
	 KutO8oicUmD1+MrW1mBQlGtXThK3zFa9YWL66fYsUXJoYHFwHAEWcuBsT7fyFo3uQnh4f
	 1P/TpFid9qLH2CezWTKjR10lQujXynlz9wPa+wRlBTcCDhPFfEDn/mdQ9OJrwwXftMA1U
	 hhfOSrYRpHjEt06ZSKFVbebIWpLopbjckZDzCXnbmMA58SiPuD0oj9bzNGVMPKyIxCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=A13ia99n;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE6CE606A332;
	Fri, 18 Dec 2026 18:29:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE6CE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=A13ia99n
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 766BEC0A2A6;
	Fri, 18 Dec 2026 18:29:29 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5F2BD6044E;
	Fri, 18 Dec 2026 18:29:11 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 7D472103C1945;
	Fri, 18 Dec 2026 19:29:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797618549; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=1SzS3MO8f/78qM6yzP44rYbFW+7DRI+n7yBRDBW9jzc=;
	b=A13ia99nd/Kkw3NtzrND9YiEPlQzxOCPTgDzy5wYTuzBZ5Ni30B0RyCIMQNX/NTtgQHfIp
	jlvfWtMzx1DAzje73lEhDPFlhzTWo0kaB43MwGl5Os9F1DgHvkhFowFNTKx23KNURl7Nq4
	o+wJQkQ+izBE8twvec/s9K3v+tp+024i09zvJlRNnT09bh4tB3p74wLMDBYJOfz6ZIhTr9
	ujJA45XK0N+qpUA/dITYgU1zsJp1u1qbjB1A7zFkN/uHISwzvSYUwB7PL8xyAyv4QPT2K3
	wwxqYHCO+j6ZnrYo09OUN4zP7Hm9cW5cv9E4sQGgVFxocVl0Jf5w9S8KYl8EBA==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:27:56 +0100
Subject: [PATCH v8 07/42] drm/color-mgmt: Expose drm_get_color_range_name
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
Message-Id: <20261218-vkms-all-config-v8-7-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2264;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=EAmytinvxn/ntS3RS1Dh5X776gYKdQcqfly1RS5VPrA=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs2lowvsXmavWofMvKC34LzGzBTSoQevgAEJ
 qXG9Fwhap+JAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7NhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOKLkhAAl714F4t6t/0C4gEe4orikx0tVeTgZpm
 ViSBzw8KRgWdk6zSKzaU1EEeZHcoS9y+K1XA1JEw0SIfhjntPMxQV7iG2EoPw5xevMEmJIig0jn
 opR2H/1C6YdKwBBtvJU5vX6v0d8WvysbhC6nuggc/weTur7NMGmCleja8C7Ly6F4SoPwOAu6hX0
 r1g1g93H5Hxvs1oX1l0bFlI1LDvOXytjwBQfUox9k9G3xvArDV3tuJWJ3cB++ehi4Xq6etwtcr0
 V5gWVj0X7EP1bDDWpUw7Q5jiWZAtHYLFjWCa0jnHlMEy/+qAJ7mX9C/9UEyYKIqk4fir1Zz+297
 5wGrtbd44BcrphsWtcOxriecgYhFeFPWFaQjsnQ1skcLavFQ7qL4caEaU8ykoxOqgqsXBP+ScT0
 p1zVjosxI2VTePBcIqahAj7Yo58geyyfxeTHPpoAOux3lfUU0tQA6jrEqL7CqElPp3BxQ1NTSQP
 Yez+ot356AjnIZfPlqYKeApEeUwkuJxjrkNYq7ToLoUpXq6p5iE4B+RlyvIecyiPIXTFFwBLpGP
 znHpy5Vi66oUYGcG6z6jyPbXxtslf7/7sV0Kt6gLXSKdglvZKXIrHsZY9li/NKhjtBKlKc3vBWA
 8+ckeEQcCxJ2Iywb061jPs6IOkkRNnDRT3YvlEEX62Gqj7Y+g2es=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3

drm_get_color_range_name can be useful to print debugging information.
Export it so it could be used from VKMS.

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/drm_color_mgmt.c    | 2 +-
 drivers/gpu/drm/drm_crtc_internal.h | 4 ----
 include/drm/drm_color_mgmt.h        | 1 +
 3 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/drm_color_mgmt.c b/drivers/gpu/drm/drm_color_mgmt.c
index de219c23322f..a65fef5702ab 100644
--- a/drivers/gpu/drm/drm_color_mgmt.c
+++ b/drivers/gpu/drm/drm_color_mgmt.c
@@ -512,7 +512,7 @@ const char *drm_get_color_range_name(enum drm_color_range range)
 
 	return color_range_name[range];
 }
-EXPORT_SYMBOL_IF_KUNIT(drm_get_color_range_name);
+EXPORT_SYMBOL(drm_get_color_range_name);
 
 /**
  * drm_plane_create_color_properties - color encoding related plane properties
diff --git a/drivers/gpu/drm/drm_crtc_internal.h b/drivers/gpu/drm/drm_crtc_internal.h
index c7aeb69b54c9..bea1fbf80e89 100644
--- a/drivers/gpu/drm/drm_crtc_internal.h
+++ b/drivers/gpu/drm/drm_crtc_internal.h
@@ -38,7 +38,6 @@
 #include <linux/err.h>
 #include <linux/types.h>
 
-enum drm_color_range;
 enum drm_connector_force;
 enum drm_mode_status;
 
@@ -119,9 +118,6 @@ int drm_mode_mmap_dumb_ioctl(struct drm_device *dev,
 int drm_mode_destroy_dumb_ioctl(struct drm_device *dev,
 				void *data, struct drm_file *file_priv);
 
-/* drm_color_mgmt.c */
-const char *drm_get_color_range_name(enum drm_color_range range);
-
 /* IOCTLs */
 int drm_mode_gamma_get_ioctl(struct drm_device *dev,
 			     void *data, struct drm_file *file_priv);
diff --git a/include/drm/drm_color_mgmt.h b/include/drm/drm_color_mgmt.h
index 133ca77d91c7..e91f494e5a63 100644
--- a/include/drm/drm_color_mgmt.h
+++ b/include/drm/drm_color_mgmt.h
@@ -114,6 +114,7 @@ enum drm_color_range {
 };
 
 const char *drm_get_color_encoding_name(enum drm_color_encoding encoding);
+const char *drm_get_color_range_name(enum drm_color_range range);
 
 int drm_plane_create_color_properties(struct drm_plane *plane,
 				      u32 supported_encodings,

-- 
2.56.0

