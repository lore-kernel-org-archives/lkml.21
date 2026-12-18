Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618563;
	b=Kayj5yv9lVd2qjswPvSHfGFFZ5vwVScWhmpLSQ6BCMu2GWfKS9qDrEPYENwz1uAa3WQ2
	 /C19HPOpq48k91fTeX06yl0W5MHJMeWngJnUyY1Emc5tbEdPB3oeep0OVgf+HZ0f8Kfgo
	 mfntKuuehI1pi1H1wDB02mtMQ5TKelG9gJMSqHZ9/K9k3q41uCyM7UYhb1Ax0TGyx03Ec
	 x2bwx/sWE0pk3oPyNYUT9S42gZIyG8fkWOxX9Q2WLAuY8l9wJqs3H+OeDdo6uev5oZQec
	 cLtYcsodoAgfo6mz6V7VIdQGG9WCVuAHb1i48X+I3DTyf8hercv2kkDedgxu3GvZfgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618563;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=tsyT9UkgZUnEvtl0GenIXAAo6A0yW3kqH8gwmnKsbqo=;
	b=s/1Ju/vLn0kxeGmxZIlAtXfZv4TnxV2RzUETQnnbEwzBTyb2ijHnEv+lN4NpFu4WKrA6
	 /ACQtetTb7JbPfwTz3cUtvFNd2HryU5PdOlORTH4qnez1O7kJYb3QKQ/527AH5xyeSRnW
	 PXp8nF4URK3/lIehxT2bUTFBMtRktqY/wDSSWl+m/44Lpg3JU2HTthXVUJekZ1agDh0HP
	 Ak/wZZdXrqdjip9j0/04lkbxrdK+UD2CnqvDt5Ee9pURhLs/L3jdiExl5VwX3PbipaMLD
	 narxJcBQMnxvY/1qTO/mNoNBcuf4ZmXfeGwcKpftOlCLTjDavzskDRJeNlkI5YPlvIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XHGYfpCx;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81D7606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 18:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C81D7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=XHGYfpCx
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 893D81A1B38;
	Fri, 18 Dec 2026 18:29:21 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 5C2166044E;
	Fri, 18 Dec 2026 18:29:21 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id A6D62103C1006;
	Fri, 18 Dec 2026 19:29:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797618554; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=tsyT9UkgZUnEvtl0GenIXAAo6A0yW3kqH8gwmnKsbqo=;
	b=XHGYfpCxkB9luOyzYPxCDDyKVqE2BgePGMOyqGWSIY5slrnPyqHxHB/HBiR/h16+lbDlin
	zdhzK7H+Oxl9DE18E3PVU39ofQ1eS/lWHTHVFyyqvtFTHqTaSDpiGr4Fx9HihVJZ922H6R
	5wTqdkH/vDeiUQfGTj7mC6L/qNMNTRzy46bhN3lopMvnIB6xeSFJjCZHRgTiv08ZroKcGr
	u+D/6++iXpQchTcYbdVbOM93kZ99RLB7nMK4H6ZErCKZlVdFCcJk3QDZmD9Um6rU8PnNoJ
	wDDN7QJJwJyTfzpWhHiPXiXNsJRnqBnIvmR/+DYcQGQlKTpnSX+F9VD6ifOG4g==
From: Louis Chauvet <louis.chauvet@bootlin.com>
Date: Fri, 18 Dec 2026 19:27:57 +0100
Subject: [PATCH v8 08/42] drm/connector: Export drm_get_colorspace_name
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
Message-Id: <20261218-vkms-all-config-v8-8-009c1c59b71a@bootlin.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=776;
 i=louis.chauvet@bootlin.com; h=from:subject:message-id;
 bh=f1Loa0fdvEA0R3pGohdI29ihXskWhmvP5K8SJUnKikc=;
 b=owEBiQJ2/ZANAwAIASCtLsZbECziAcsmYgBrJXs2tIpht+UPfvsOLcoMvh3QzpeKxxVLxhpaE
 3JIEirJehqJAk8EAAEIADkWIQRPj7g/vng8MQxQWQQgrS7GWxAs4gUCayV7NhsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQIK0uxlsQLOLHgRAAhnOHvUSw+CFAJeYmhiYETZ8IFEg1DGH
 NFoNBIgiA5Z5DDVJe6hptrHCT5FAqzARug8EQerRJ0jN2LT6sBCIgeFTQrLbXiMrJ+Mki2Lox6k
 SSYuWVvIzmyyqUUL/jhyrdqtOqgtbJ3tWBO5NZ8AKqNBBKZV8dslS/+H6zRqt/cwT2GBEvHYvfD
 FE/p81ncXGjjY6iZiWa1svvT+JD/Vyy0B9icemxvetRPDh7l6ob7s1sCwwdHUvatkD+FFKN5R6j
 xlD2u/AKVagMAzgf8yhYdHVu2h/m+wscVRDHXRgi22hLn4HCc50O02OidG27gsjgKqeQwJCL5C6
 aYKLfDgpYl2hHeP/zGMXy4CL0I0t4rzZ+22g52PLQFP9avM5ydo4CrHtPaQgkjNCEiEDPxzk0FR
 0dYTYXexLP9Z46YXcWRezGqIlJUN6FFGrgYpSGQdx9MBeWkjrbegqBTffoMp0F5lS9U16GOM1Ly
 q21Ih9vV+tM5CHgWD/B1CpyuFowlRKzvbDBmPLf2/UYs8Hag3FKa4awC2dIGtC2Pw86cQwYfaLZ
 RgCrRjt5stnceFkKshQjPdR3Gcku4RVJtQ8fNyjrDvGOtK8F62PlPfXzosnA6xniWDg7Eg4vT/1
 MdDjzMQJDKo6I4m62nqetWIbviHvBhers5ZjLs86hH8PA9eoxZL0=
X-Developer-Key: i=louis.chauvet@bootlin.com; a=openpgp;
 fpr=8B7104AE9A272D6693F527F2EC1883F55E0B40A5
X-Last-TLS-Session-Version: TLSv1.3

Export drm_get_colorspace_name so it could be used by VKMS

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Reviewed-by: Oarora Etimis <oaroraetimis@gmail.com>
Signed-off-by: Louis Chauvet <louis.chauvet@bootlin.com>
---
 drivers/gpu/drm/drm_connector.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/drm_connector.c b/drivers/gpu/drm/drm_connector.c
index da0b16f25ac4..e604d9ea3058 100644
--- a/drivers/gpu/drm/drm_connector.c
+++ b/drivers/gpu/drm/drm_connector.c
@@ -1531,6 +1531,7 @@ const char *drm_get_colorspace_name(enum drm_colorspace colorspace)
 	else
 		return "(null)";
 }
+EXPORT_SYMBOL(drm_get_colorspace_name);
 
 static const u32 hdmi_colorspaces =
 	BIT(DRM_MODE_COLORIMETRY_SMPTE_170M_YCC) |

-- 
2.56.0

