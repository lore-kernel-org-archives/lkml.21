Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946257;
	b=XhiboP2+lfKUoe7xagIub/8UU5HpWPkouRT8zbdCxE1NblVQj8ZBTuD01DbqmT5r99BB
	 m6r98rX2qufn0f0dzs04dBoJP8TiY6kxBW2zTWpvPVceIYWPaV4rWmY/MjRnYLVPIDTTf
	 xMpM/uAY41XnYWpU3dtRhaE5ut/6mvbLSOjlkS7ztn1g7K9sDRK7A+/2lVUtkjroNappE
	 xfZA60s9+VIdvr7cB/X6dTJzQAD4lQZ5mruu+AOiMPphpPBMy2PRoOM2SRoQR/qH86NZS
	 q2G4dqu9tcqXtxzcjY3sd+xcGK3j1ZR5sHSZBbKd6zlYHuIN1gWgjZ86gxs+l6FkrXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946257;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=FHeqCWyHpAZx/DQxyZygKtK16Xs3y8Po2mFyQguF0xI=;
	b=RG0KF5VxJsH4jorNIPWch/GCLf4t1aVqxWAR1kfDxXHmJIXX9hXs9zx2jMG42alg+ewQ
	 Yv2Ne/4OF+fp5Xs0Sh6KbORGeUT+MDFQxvMPHLL6U7jHiWCLcLKssA45r6oju+wA5aJMb
	 JvNiNTTQpgdO7XUQQaU0JNOvix/zDS6UgHI8OzCLsYFRNX5hT2pDDmMb3/3gzJvDn6FmL
	 PHCj7MPnCRXSLde179PcTDJKNZdNxpi2JWYS8y6x7i1ZJfpiXC9YznrmiVI/RFp7Wz0F2
	 m3Z19GVGWWFEU4yqMVaOiQwuJopjm45/0wFMdgHXM4tuycoSX9r3pOBm9qlEcch4qxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Tyd6nQAX;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97E5606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97E5606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=Tyd6nQAX
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f738ca2b60so4390875ad.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:30:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797946256; x=1798551056; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FHeqCWyHpAZx/DQxyZygKtK16Xs3y8Po2mFyQguF0xI=;
        b=Tyd6nQAXBy7y2YItiMgQ6ckKy5yFYbFwrrVY/tdPjLitL1eMeeDanzKt+59Ghaf8pT
         vqwHYAFYc2FSgS7KHaQ+ljD76GM8uhEMq/qSBNEj0zp52fT457kGrpsOTPkbK7JTbicw
         k6TnAVHT2BN60HENrd8/sM4NQlNz7mTjNFs7/g1FjdPh9fLBTUkU5HOE+UlrGB9wnauN
         iBBCTWYnCVqm975oY8A6AMiz9y+Tq3gfGwGAuTV4vqy8FW0+7aAgBM/ZYf/ayZ2qqbdS
         pPiODiQoDBGKEGKmqYuKTJ0WnJWGcNai8Z3Pp42KZT2B0bmw9TX8DTF3dKHCqnd8XeJs
         7PeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946256; x=1798551056;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FHeqCWyHpAZx/DQxyZygKtK16Xs3y8Po2mFyQguF0xI=;
        b=HQGVgdtfmAvXycs8YgQMbBYOwHE5l4bL4LRDOiW88nkLXbUCsJQd8a1Lgt9xtUTjJj
         DG6ZxsYTTZhAUWZpli8frBrqCkNlc/qXv3IwMJL5D0OFFHPiXF/fMVXrSi1a3HgeUyv5
         YUZBclWegzAF9SILjUeF+RWliApaBhOtzwFim7cVVVgizZxlCyPtAdGWnDX0iYRcEQt9
         1YnokU61IPGip75Lih/QmFKoiyo1C1u5fV1v9baWrA8WIU2t6O+dzCRy70SaOHpIZR5h
         pa9sP6p+MSCw7EhSoaX6vTkrT5sP5vIS6XXC4/eS1T/9JwCDxWXg8GVCyRVVagcqVgjZ
         aAHw==
X-Forwarded-Encrypted: i=1; AL+hErFdC0LQbnoUzNjRpcIFC06j58WmmZvZvcTs9KW/UC3xDAj0SporV4mxbs0A5CTA1hIfzKUwSB4Gxim8e7I=@vger.kernel.org
X-Gm-Message-State: AB4q+uEt25/gPnHTjp12jUpAfVEY2Z7qQOogAg/5Uo+9ZKXqGFSS7/YY
	/3ptmli6q6toS++Ho8X8eLFhlu0jlq6v3HKEZ1kx8mU0SkNMWT5FJC6Dn11i2pNu4NleuhvWKsV
	vMzEw5DhIaA==
X-Gm-Gg: AZFdTZeP3YARDe80tEGweq46ESiMcLWBAuEJoXe+ezkwwroIDXsJ+/VeskETlGhyMSn
	0uhUlzutc4uzUb7RpZ1dKE6OZpR/YoBkPiwCauOcN815ZEz3+TMRnYnX3RCIuMWJTTmsVYgnSje
	Ht2mm6I6K8j8Tjsc8cd9m4wIMNVIgrG7A94+Mx/80rtD1c1DPHGAxSkfbrjYeE0+RhjeWjHdLvt
	yMFj/rq9kUz7XdPpdK+/U4b+iCTHCKUCiArBjZ9jC/SnkQ1bG7gWsWM4QH5dVz9Q+nbe7ZucuBZ
	/ctZsZ1PLQGOLKOxEwB4gGuLGhXw9mKAtxBi3dasnefnf1erMRkt0vxgl9ze3/Le7/0GuyQYB3+
	OF1sNIYlccwM12MD96zkCo0Sa/28fSBeaAdP2QoAmBTa+A5Ukxquv/Si8L6YxNHKiXlGZrZmFFc
	9RHdhw5t72L4FdToHz9rByfhBmCiR4sPp5JBhW0CBySKL0uo7f9zBuM8Ska/TySnrkMhJmZ7gjY
	hd0MFKvycC63fApI6bcz8QwUvYQ+L0SMqP9UW/P3U9BT0gMij4V9jeRh5vn3JAmpbWDAeimn7tl
	ekZYoyq/7KWlijSVbbU1YpB1BQA6q6416++cQNXZ+CAs0tghTwgrAp2rhJO5NepNqd39kDNT1ev
	/HbKI2W4MXmmXurDJoSrROOkASHIdhMgUG38MOp8+EnnICHaoBUFWv1ci2Kti6nkyyrGaLrBuf+
	GhqyWpso+WvMIctgo=
X-Received: by 2002:a17:903:2f8d:b0:2f7:41d6:23ad with SMTP id d9443c01a7336-2f7723e056cmr18454655ad.65.1797946255847;
        Tue, 22 Dec 2026 05:30:55 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-e096-8d40-4dd5-751d.sta.dodo.net.au. [2403:4800:34cf:9200:e096:8d40:4dd5:751d])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2462533ccsm8438144b3a.28.2026.12.22.05.30.51
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 05:30:55 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Thomas Zimmermann <tzimmermann@suse.de>,
	Jocelyn Falempe <jfalempe@redhat.com>,
	Dave Airlie <airlied@redhat.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Peter Schneider <pschneider1968@googlemail.com>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>,
	stable@vger.kernel.org
Subject: [PATCH] drm/ast: Fix the DVO and RAMDAC enable writes in POST
Date: Wed, 23 Dec 2026 00:30:45 +1100
Message-ID: <20261222133045.18532-1-8@tle.id.au>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit a9fb41b5def8 ("drm/ast: Clear preserved bits from register output
value") made __ast_write8_i_masked() clear the bits of the output value
that are within preserve_mask. Before it, the value was OR-ed into the
register as a whole, and seven callers depend on that: their value lies
within the mask they pass, so they have not changed the register since.

- VGACRA3 is written with a mask of 0xcf and a value of 0x80 to enable
  the DVO, in ast_2000_post(), ast_2100_post(), ast_2300_post(),
  ast_2500_post() and ast_init_dvo(). Bit 7, the DVO enable, keeps its
  old value.
- VGACRB6 is written with a mask of 0xff to enable the RAMDAC, in
  ast_2000_set_def_ext_reg() and ast_2300_set_def_ext_reg(). The mask
  preserves all of the register.

Pass masks that do not cover the bits to set. For VGACRA3 this is 0x4f,
which sets bit 7 and clears bits 5 and 4 as the code did before, and as
xf86-video-ast does with the same mask and value ("enable DVO,
single-edge"). For VGACRB6 it is the inverse of the value.

The writes are part of POST. The driver runs it at probe if VGA is not
enabled, at every probe of an AST2600 with ASTDP, and at every resume.
Nothing else in the driver sets the DVO enable, so a SIL164 transmitter,
or a DP501 with embedded firmware, is expected to get no signal after
POST. ast_2000_post() and ast_2100_post() can only reach the write at
resume: the chips they serve only detect a SIL164 when POST is not
needed at probe.

Tested on a Raptor Blackbird (AST2500, configured from the device
tree). VGA was disabled and the bits were cleared before loading the
driver, to make it run POST, and the registers were read back after it
had set a mode:

                         VGACRA3   VGACRB6 & 0x24
  v7.4                     0x08         0x00
  v7.4 with this patch     0x88         0x24

With __ast_write8_i_masked() as it was before a9fb41b5def8, VGACRA3 is
0x88 as well.

This covers ast_2500_post() and ast_2300_set_def_ext_reg(); the other
five writes are changed in the same way and are not tested. The
Blackbird's transmitter is an IT66121, for which the driver does not
enable the DVO, so the VGACRA3 values are from a driver changed to
select AST_TX_SIL164 for the test. The VGACRB6 values need no such
change. The effect on a display has not been observed: no machine with
a SIL164 was available.

Fixes: a9fb41b5def8 ("drm/ast: Clear preserved bits from register output value")
Cc: <stable@vger.kernel.org> # v6.12+
Signed-off-by: Trung Lê <8@tle.id.au>
---
 drivers/gpu/drm/ast/ast_2000.c  | 4 ++--
 drivers/gpu/drm/ast/ast_2100.c  | 2 +-
 drivers/gpu/drm/ast/ast_2300.c  | 4 ++--
 drivers/gpu/drm/ast/ast_2500.c  | 2 +-
 drivers/gpu/drm/ast/ast_dp501.c | 2 +-
 5 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/ast/ast_2000.c b/drivers/gpu/drm/ast/ast_2000.c
index 4cf951b3533d..9ba7a26c94ed 100644
--- a/drivers/gpu/drm/ast/ast_2000.c
+++ b/drivers/gpu/drm/ast/ast_2000.c
@@ -65,7 +65,7 @@ void ast_2000_set_def_ext_reg(struct ast_device *ast)
 
 	/* Enable RAMDAC for A1 */
 	reg = 0x04;
-	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, 0xff, reg);
+	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, (u8)~reg, reg);
 }
 
 static const struct ast_dramstruct ast2000_dram_table_data[] = {
@@ -139,7 +139,7 @@ int ast_2000_post(struct ast_device *ast)
 	} else {
 		if (ast->tx_chip == AST_TX_SIL164) {
 			/* Enable DVO */
-			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
+			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
 		}
 	}
 
diff --git a/drivers/gpu/drm/ast/ast_2100.c b/drivers/gpu/drm/ast/ast_2100.c
index 5cf8ad9c3446..6c73aecdc541 100644
--- a/drivers/gpu/drm/ast/ast_2100.c
+++ b/drivers/gpu/drm/ast/ast_2100.c
@@ -385,7 +385,7 @@ int ast_2100_post(struct ast_device *ast)
 	} else {
 		if (ast->tx_chip == AST_TX_SIL164) {
 			/* Enable DVO */
-			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
+			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
 		}
 	}
 
diff --git a/drivers/gpu/drm/ast/ast_2300.c b/drivers/gpu/drm/ast/ast_2300.c
index cbeac6990c27..1fcfd5be5ad9 100644
--- a/drivers/gpu/drm/ast/ast_2300.c
+++ b/drivers/gpu/drm/ast/ast_2300.c
@@ -69,7 +69,7 @@ void ast_2300_set_def_ext_reg(struct ast_device *ast)
 	/* Enable RAMDAC for A1 */
 	reg = 0x04;
 	reg |= 0x20;
-	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, 0xff, reg);
+	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xb6, (u8)~reg, reg);
 }
 
 /* AST 2300 DRAM settings */
@@ -1320,7 +1320,7 @@ int ast_2300_post(struct ast_device *ast)
 	} else {
 		if (ast->tx_chip == AST_TX_SIL164) {
 			/* Enable DVO */
-			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
+			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
 		}
 	}
 
diff --git a/drivers/gpu/drm/ast/ast_2500.c b/drivers/gpu/drm/ast/ast_2500.c
index 03a67ec9684b..bafa31c0960d 100644
--- a/drivers/gpu/drm/ast/ast_2500.c
+++ b/drivers/gpu/drm/ast/ast_2500.c
@@ -566,7 +566,7 @@ int ast_2500_post(struct ast_device *ast)
 	} else {
 		if (ast->tx_chip == AST_TX_SIL164) {
 			/* Enable DVO */
-			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
+			ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
 		}
 	}
 
diff --git a/drivers/gpu/drm/ast/ast_dp501.c b/drivers/gpu/drm/ast/ast_dp501.c
index 6d6ccfad1415..beb373c3e13a 100644
--- a/drivers/gpu/drm/ast/ast_dp501.c
+++ b/drivers/gpu/drm/ast/ast_dp501.c
@@ -408,7 +408,7 @@ static bool ast_init_dvo(struct ast_device *ast)
 	ast_moutdwm(ast, AST_REG_SCU02C, scu02c);
 
 	/* Init VGA DVO Settings */
-	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0xcf, 0x80);
+	ast_set_index_reg_mask(ast, AST_IO_VGACRI, 0xa3, 0x4f, 0x80);
 	return true;
 }
 

base-commit: 56077dbc85d0f998062d59b2ae44ca01bcfbe7d4
-- 
2.56.1

