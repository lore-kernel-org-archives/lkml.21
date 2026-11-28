Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795904515;
	b=yten/EDTpqIQUUj2p8KCy089gnNYjsD4B1QhgIzAj8jH7s7X7fmpnYgan6KnB3HixZGR
	 NorruShA+5rBNHYbJX3WyR52WXqdfN9TFaGyp2c0K7KHAKZwx/URQKv5lPfvkHhBrhP8m
	 XFgNBaTaZ9E/2ASGag9A5sTbbI7ebs+3IFL+tuKbRH59JfRAj6emAT/hGio3pm6eVDguF
	 sNbmTz6TmyrzQN2/7EbV2eEQzjW0JIwZpVs2YBNkGwvUmnFc+5aV/+GX4V7oDucA0ciIw
	 Dpjm0gv1cffnTlsYCzz7tet1aGNjtJ8mNmkYrY014yopBa4lGJKxkZeUAaf2KPD98tA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795904515;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EwwG1DRybP2dILMC6D4jeOZ5NRukFBS6a+w3U7V4bGc=;
	b=fnPxfL0Tj0K0xpbTbrsbQXKpWHe/9HLb8B30OsNZAWAjQsU8/aX3cH8ZG5nQGXRtUlbR
	 C3h754/d0fTbdvGLq9L6yi9sT2TnM2SgzaO9/usq0CSTHLTKFY6TB0zdjIZAyGF2GoSKQ
	 kkI0lmCK8tWOTkwhwr9sVOrtQI3GdgjLN1LG53oew68+84Rh+9tjNKq0MlHNZ4/H1rTyZ
	 L2lnefSVGJvU0g96Ra7ED0agUzzoAeoPGK88aog52Nd9CDDL3ZH6Jb0ugHieTQIQkc/c/
	 ERQIxXYI6xce49frkytbXITlstforQ3N5hwnqPY5RStuTnYFmVh9MLf9RAOnPu5q0EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UF9etLAO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64DB4606A31C
	for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 22:21:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UF9etLAO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21E441F000C1;
	Sat, 28 Nov 2026 22:21:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795904515;
	bh=EwwG1DRybP2dILMC6D4jeOZ5NRukFBS6a+w3U7V4bGc=;
	h=From:Date:Subject:To:Cc;
	b=UF9etLAO4YJ/jB+Ph1D9QkeBJaLIu7VZF6g0MwIHIXunfpO44p/9O2mNMOyBwhdB0
	 1zBdVthj38xutQU/6UhKw595C8xBOT0JEPNN8NhKhNwhQtkDWtpjGAy8bIFobqRHcy
	 Z9dCrOO5BCGqaVeQOX5ZO8Iv6Hy7zu0t2QO77xVY9XTRR+W8RcMAoDXekGh2tQap3F
	 E/1ffto1lIxaIP1Ooh3jduOxPT7ueFeWlLSCSW7nDHshT7dRiMHR2zUqRKSTZRc+tg
	 IJJIZcxE0zj5drioYTYuAdu5KSpKEDu5k0a79YYCivZLSaE6LKyZU9/xk4/mNmsCBT
	 vC5/y+PN5E13g==
From: Nathan Chancellor <nathan@kernel.org>
Date: Sat, 28 Nov 2026 15:21:48 -0700
Subject: [PATCH] regmap: Make reg_field's definition always visible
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
Message-Id: <20261128-regmap-fix-wvisibility-v1-1-9b53e2e85e47@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/yWMQQ6DIBAAv2L23E0EjZJ+pelBYNE1rTVgq4bwd
 7EeJ5mZCIE8U4B7EcHTjwN/pgziVoAZuqknZJsZZCkbIaRCT/27m9Hxhuupa37xsqOttFK1q00
 rK8jx7Ckr//HjeXH46pHMct4gpQOUNwegegAAAA==
X-Change-ID: 20261128-regmap-fix-wvisibility-d3b884f4c723
To: Mark Brown <broonie@kernel.org>
Cc: Victor Chernyakin <chernyakin.victor.j@outlook.com>, 
 linux-kernel@vger.kernel.org, Nathan Chancellor <nathan@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3893; i=nathan@kernel.org;
 h=from:subject:message-id; bh=SC4ydSq1clX+Y0F6QdrzZjZoPjAtfUeKUjfULTeZ9Bc=;
 b=owGbwMvMwCUmm602sfCA1DTG02pJDNncwf8v/J/qmGfSfdr53PrclG8Rgnp8OfsLly+3t6hcz
 yJxI5ero5SFQYyLQVZMkaX6sepxQ8M5ZxlvnJoEM4eVCWQIAxenAEzk4HFGho+Xn1S3lbLM5Hay
 z1QqvXg6aE1zyT7uvbwF1yY05Ke/TmRkOMQas9g1XvRAx4/WSrNf5xZO77lw4HTCdYEUrv8rnky
 VYgIA
X-Developer-Key: i=nathan@kernel.org; a=openpgp;
 fpr=2437CB76E544CB6AB3D9DFD399739260CB6CB716

When building without CONFIG_REGMAP, there are a few warnings/errors
from stubs because 'struct reg_field' is only defined in a
CONFIG_REGMAP=y block.

  In file included from drivers/regulator/helpers.c:13:
  include/linux/regmap.h:2108:53: warning: 'struct reg_field' declared inside parameter list will not be visible outside of this definition or declaration
   2108 | regmap_reg_field_read(struct regmap *regmap, struct reg_field field,
        |                                                     ^~~~~~~~~
  include/linux/regmap.h:2108:63: error: parameter 2 ('field') has incomplete type
   2108 | regmap_reg_field_read(struct regmap *regmap, struct reg_field field,
        |                                              ~~~~~~~~~~~~~~~~~^~~~~
  include/linux/regmap.h:2108:1: error: function declaration isn't a prototype [-Werror=strict-prototypes]
   2108 | regmap_reg_field_read(struct regmap *regmap, struct reg_field field,
        | ^~~~~~~~~~~~~~~~~~~~~
  include/linux/regmap.h:2116:54: warning: 'struct reg_field' declared inside parameter list will not be visible outside of this definition or declaration
   2116 | regmap_reg_field_write(struct regmap *regmap, struct reg_field field,
        |                                                      ^~~~~~~~~
  include/linux/regmap.h:2116:64: error: parameter 2 ('field') has incomplete type
   2116 | regmap_reg_field_write(struct regmap *regmap, struct reg_field field,
        |                                               ~~~~~~~~~~~~~~~~~^~~~~
  include/linux/regmap.h:2116:1: error: function declaration isn't a prototype [-Werror=strict-prototypes]
   2116 | regmap_reg_field_write(struct regmap *regmap, struct reg_field field,
        | ^~~~~~~~~~~~~~~~~~~~~~
  cc1: some warnings being treated as errors

Move the definition of 'struct reg_field' out of the CONFIG_REGMAP block
so that it is always defined, clearing up the errors.

Fixes: 39e628387d32 ("regmap: add regmap_reg_field_* APIs")
Signed-off-by: Nathan Chancellor <nathan@kernel.org>
---
 include/linux/regmap.h | 34 +++++++++++++++++-----------------
 1 file changed, 17 insertions(+), 17 deletions(-)

diff --git a/include/linux/regmap.h b/include/linux/regmap.h
index 6194948ff9ed..ab43fb603c80 100644
--- a/include/linux/regmap.h
+++ b/include/linux/regmap.h
@@ -212,6 +212,23 @@ struct reg_sequence {
 	__ret ?: __tmp; \
 })
 
+/**
+ * struct reg_field - Description of an register field
+ *
+ * @reg: Offset of the register within the regmap bank
+ * @lsb: lsb of the register field.
+ * @msb: msb of the register field.
+ * @id_size: port size if it has some ports
+ * @id_offset: address offset for each ports
+ */
+struct reg_field {
+	unsigned int reg;
+	unsigned int lsb;
+	unsigned int msb;
+	unsigned int id_size;
+	unsigned int id_offset;
+};
+
 #ifdef CONFIG_REGMAP
 
 enum regmap_endian {
@@ -1454,23 +1471,6 @@ static inline int regmap_assign_bits(struct regmap *map, unsigned int reg,
 
 int regmap_test_bits(struct regmap *map, unsigned int reg, unsigned int bits);
 
-/**
- * struct reg_field - Description of an register field
- *
- * @reg: Offset of the register within the regmap bank
- * @lsb: lsb of the register field.
- * @msb: msb of the register field.
- * @id_size: port size if it has some ports
- * @id_offset: address offset for each ports
- */
-struct reg_field {
-	unsigned int reg;
-	unsigned int lsb;
-	unsigned int msb;
-	unsigned int id_size;
-	unsigned int id_offset;
-};
-
 #define REG_FIELD(_reg, _lsb, _msb) ((struct reg_field){ \
 				.reg = _reg,		 \
 				.lsb = _lsb,		 \

---
base-commit: 222b61e9c570dac6c7a786d039e4c226624b426d
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261128-regmap-fix-wvisibility-d3b884f4c723

Best regards,
--  
Cheers,
Nathan

