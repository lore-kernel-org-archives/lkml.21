Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.40
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358112;
	b=ngFtU9q9H8XAFlaB/eKbBqDzqTZdvQg+cio/UAXjh18ByJPaEemMpDpnRwtyZXAx7p2Y
	 OwlYfLVjICoEBweTPtmLw+YvNIptXFtJJvxl4bbCl3BbXT9pK2pbT+ML1tLadQLFejHGK
	 1tizVv0bPrbr4px4dAKyD7nbH98rJSg8zaP60b/lDDZaaHxDc5sKVHM+DUwh/NxJCj5yX
	 N06xxxqFZSKjpgonXAIZcYQqamGtCCMt20ZsExvOFkCwz7ZJj4/RxVOxURuId0BbGq4eC
	 AamRjMvMT7FRTyEJ6ad3wQ6TADbhuC9TGNm5aEuHzCkyJtzeF4th/W/pOJ5X4Z2ReEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358112;
	h=DMARC-Filter:DKIM-Signature:X-Lms-Return-Path:Content-Type:To:Cc:
	 From:Mime-Version:X-Mailer:Date:References:Content-Transfer-Encoding:
	 In-Reply-To:Subject:Message-Id:Received:X-Original-From;
	bh=CTVwoNq0ymFMUraEtunputkkryzqoxeERseiwNFbj+4=;
	b=a5sWlw67uzteLehs0aHgfG4n3pR3dPFzkkJS0/CarwqErOaHOd1Rf6kz5AY+Dul9O2av
	 hUuYQShOpfkwdjfLTbmuaaJ7fA+cKGXqxCQukNi7qf2Mfsysioq0PvvTH5SfAjc5+ug1k
	 IIJZamL3Hg07/WR3NIS+uR+x6Cp9RIYWoHmeZvaUmZ70hTVCNWSw8zQ9VnW4VjxuXf/VH
	 C2yPkh6jo8P8aFNe1LdjO14bDehAL5LPsDdHk0w/wea6hGFj0rWSA8f/xgXnL4tutFEpD
	 Ja5OiSPf7CNYQL1fAnxptEPJ5JDlsL6YSLXbRLpmJ/hwJaWfASwLpI0S38NgyLLuPBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=deepcomputing.io;
	spf=pass smtp.mailfrom=deepcomputing.io;
	dkim=pass header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=QwIP6Vmy;
	arc=none smtp.remote-ip=209.127.231.40
Received: from va-2-40.ptr.blmpb.com (va-2-40.ptr.blmpb.com [209.127.231.40])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 540A2606A6B3
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 04:21:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 540A2606A6B3
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=deepcomputing.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=deepcomputing-io.20200927.dkim.feishu.cn header.i=@deepcomputing-io.20200927.dkim.feishu.cn header.a=rsa-sha256 header.s=s1 header.b=QwIP6Vmy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=s1; d=deepcomputing-io.20200927.dkim.feishu.cn; t=1796358103;
  h=from:subject:mime-version:from:date:message-id:subject:to:cc:
 reply-to:content-type:mime-version:in-reply-to:message-id;
 bh=CTVwoNq0ymFMUraEtunputkkryzqoxeERseiwNFbj+4=;
 b=QwIP6Vmyvfr6pCHmyXKFXP/9HYG29svu5Gv/15FzH4NHl5bcGj1noRIbR/qFBfbdMR2fMh
 xR/qlArZBhozPzysH2TfsXnK1BxHgsWD+SDvIXayvi7IJnLq4ptxyuRSjIfAlZz7bh36Fp
 bHMD+YT17pElcZ8c+UJLj14HBR15SkEBGZaLZnZFc3mdcg9rWOhucsYJWy/Vf5HHhBtXYR
 BljpwRvxITiMZ5+XrJ3We50KPzMxBzzx4Q4W/qNpwI28HRpayij9fhXukKF8b31oFNHwp6
 2/WTWpmVXwHaV4geZtru6Bjf5TTjqFt6bdKo3o7XnStx68by3mFyCPInTeNGlQ==
X-Lms-Return-Path: <lba+26b123fd5+cc3ada+vger.kernel.org+yang.wang@deepcomputing.io>
Content-Type: text/plain; charset=UTF-8
To: <linux-kernel@vger.kernel.org>
Cc: "Rob Herring" <robh@kernel.org>, 
	"Krzysztof Kozlowski" <krzk+dt@kernel.org>, 
	"Conor Dooley" <conor+dt@kernel.org>, "Yixun Lan" <dlan@kernel.org>, 
	"Troy Mitchell" <troy.mitchell@linux.spacemit.com>, 
	"Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>, 
	"Albert Ou" <aou@eecs.berkeley.edu>, "Alexandre Ghiti" <alex@ghiti.fr>, 
	<devicetree@vger.kernel.org>, <linux-riscv@lists.infradead.org>, 
	<spacemit@lists.linux.dev>
From: "Wang Yang" <yang.wang@deepcomputing.io>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.43.0
Date: Fri,  4 Dec 2026 12:21:10 +0800
References: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
Content-Transfer-Encoding: 7bit
In-Reply-To: <20261204042112.2985112-1-yang.wang@deepcomputing.io>
Subject: [PATCH v2 12/13] riscv: dts: spacemit: Enable the FML13V05 EC keyboard
Message-Id: <20261204042112.2985112-13-yang.wang@deepcomputing.io>
Received: from ubuntu.. ([183.23.101.24]) by smtp.feishu.cn with ESMTPS; Fri, 04 Dec 2026 12:21:40 +0800
X-Original-From: Wang Yang <yang.wang@deepcomputing.io>

Enable the EC window, GPIO event IRQ and existing EC keyboard driver.

Prepared with OpenAI Codex assistance.

Signed-off-by: Wang Yang <yang.wang@deepcomputing.io>
---
 .../spacemit/k3-deepcomputing-fml13v05.dts    | 137 ++++++++++++++++++
 1 file changed, 137 insertions(+)

diff --git a/arch/riscv/boot/dts/spacemit/k3-deepcomputing-fml13v05.dts b/arch/riscv/boot/dts/spacemit/k3-deepcomputing-fml13v05.dts
index a80d32fe6f7f..6b292cca70cd 100644
--- a/arch/riscv/boot/dts/spacemit/k3-deepcomputing-fml13v05.dts
+++ b/arch/riscv/boot/dts/spacemit/k3-deepcomputing-fml13v05.dts
@@ -3,6 +3,8 @@
  * Copyright (C) 2026 DeepComputing (HK) Limited
  */
 
+#include <dt-bindings/input/input.h>
+
 #include "k3.dtsi"
 #include "k3-pinctrl.dtsi"
 
@@ -32,6 +34,141 @@ reg_aux_vcc5v: regulator-aux-vcc5v {
 	};
 };
 
+&espi0 {
+	pinctrl-0 = <&espi0_2_cfg>;
+	pinctrl-names = "default";
+
+	status = "okay";
+
+	ec: ec@0 {
+		compatible = "spacemit,k3-cros-ec";
+		reg = <0x0 0x1000>;
+		interrupt-parent = <&gpio>;
+		interrupts = <1 11 IRQ_TYPE_EDGE_RISING>;
+
+		keyboard-controller {
+			compatible = "google,cros-ec-keyb";
+			keypad,num-rows = <8>;
+			keypad,num-columns = <16>;
+			linux,keymap = <
+				/* Row 0 */
+				MATRIX_KEY(0x00, 0x00, KEY_C)
+				MATRIX_KEY(0x00, 0x01, KEY_DELETE)
+				MATRIX_KEY(0x00, 0x02, KEY_Q)
+				MATRIX_KEY(0x00, 0x03, KEY_RIGHTALT)
+				MATRIX_KEY(0x00, 0x05, KEY_X)
+				MATRIX_KEY(0x00, 0x06, KEY_V)
+				MATRIX_KEY(0x00, 0x07, KEY_M)
+				MATRIX_KEY(0x00, 0x08, KEY_DOT)
+				MATRIX_KEY(0x00, 0x09, KEY_RIGHTSHIFT)
+				MATRIX_KEY(0x00, 0x0a, KEY_COMMA)
+				MATRIX_KEY(0x00, 0x0c, KEY_RIGHTCTRL)
+				MATRIX_KEY(0x00, 0x0d, KEY_SLASH)
+				MATRIX_KEY(0x00, 0x0e, KEY_APOSTROPHE)
+
+				/* Row 1 */
+				MATRIX_KEY(0x01, 0x03, KEY_LEFTALT)
+				MATRIX_KEY(0x01, 0x04, KEY_SPACE)
+				MATRIX_KEY(0x01, 0x05, KEY_Z)
+				MATRIX_KEY(0x01, 0x06, KEY_B)
+				MATRIX_KEY(0x01, 0x07, KEY_N)
+				MATRIX_KEY(0x01, 0x08, KEY_DOWN)
+				MATRIX_KEY(0x01, 0x09, KEY_LEFTSHIFT)
+				MATRIX_KEY(0x01, 0x0c, KEY_LEFTCTRL)
+				MATRIX_KEY(0x01, 0x0d, KEY_UP)
+				MATRIX_KEY(0x01, 0x0e, KEY_ENTER)
+				MATRIX_KEY(0x01, 0x0f, KEY_F8)
+
+				/* Row 2 */
+				MATRIX_KEY(0x02, 0x02, KEY_FN)
+				MATRIX_KEY(0x02, 0x04, KEY_E)
+				MATRIX_KEY(0x02, 0x05, KEY_F2)
+				MATRIX_KEY(0x02, 0x06, KEY_G)
+				MATRIX_KEY(0x02, 0x07, KEY_H)
+				MATRIX_KEY(0x02, 0x08, KEY_BACKSLASH)
+				MATRIX_KEY(0x02, 0x0a, KEY_F7)
+				MATRIX_KEY(0x02, 0x0d, KEY_MINUS)
+				MATRIX_KEY(0x02, 0x0f, KEY_RIGHT)
+
+				/* Row 3 */
+				MATRIX_KEY(0x03, 0x01, KEY_LEFTMETA)
+				MATRIX_KEY(0x03, 0x02, KEY_TAB)
+				MATRIX_KEY(0x03, 0x04, KEY_F4)
+				MATRIX_KEY(0x03, 0x05, KEY_F1)
+				MATRIX_KEY(0x03, 0x06, KEY_T)
+				MATRIX_KEY(0x03, 0x07, KEY_Y)
+				MATRIX_KEY(0x03, 0x08, KEY_O)
+				MATRIX_KEY(0x03, 0x0a, KEY_F6)
+				MATRIX_KEY(0x03, 0x0b, KEY_F9)
+				MATRIX_KEY(0x03, 0x0d, KEY_F12)
+
+				/* Row 4 */
+				MATRIX_KEY(0x04, 0x02, KEY_GRAVE)
+				MATRIX_KEY(0x04, 0x04, KEY_CAPSLOCK)
+				MATRIX_KEY(0x04, 0x05, KEY_S)
+				MATRIX_KEY(0x04, 0x06, KEY_5)
+				MATRIX_KEY(0x04, 0x07, KEY_6)
+				MATRIX_KEY(0x04, 0x08, KEY_F10)
+				MATRIX_KEY(0x04, 0x0a, KEY_F5)
+				MATRIX_KEY(0x04, 0x0d, KEY_0)
+				MATRIX_KEY(0x04, 0x0e, KEY_EQUAL)
+
+				/* Row 5 */
+				MATRIX_KEY(0x05, 0x02, KEY_1)
+				MATRIX_KEY(0x05, 0x04, KEY_3)
+				MATRIX_KEY(0x05, 0x05, KEY_2)
+				MATRIX_KEY(0x05, 0x06, KEY_4)
+				MATRIX_KEY(0x05, 0x07, KEY_7)
+				MATRIX_KEY(0x05, 0x08, KEY_9)
+				MATRIX_KEY(0x05, 0x0a, KEY_8)
+				MATRIX_KEY(0x05, 0x0b, KEY_102ND)
+				MATRIX_KEY(0x05, 0x0d, KEY_P)
+				MATRIX_KEY(0x05, 0x0e, KEY_BACKSPACE)
+
+				/* Row 6 */
+				MATRIX_KEY(0x06, 0x04, KEY_F3)
+				MATRIX_KEY(0x06, 0x05, KEY_W)
+				MATRIX_KEY(0x06, 0x06, KEY_R)
+				MATRIX_KEY(0x06, 0x07, KEY_U)
+				MATRIX_KEY(0x06, 0x08, KEY_F11)
+				MATRIX_KEY(0x06, 0x0a, KEY_I)
+				MATRIX_KEY(0x06, 0x0b, KEY_LEFT)
+				MATRIX_KEY(0x06, 0x0d, KEY_LEFTBRACE)
+				MATRIX_KEY(0x06, 0x0e, KEY_RIGHTBRACE)
+
+				/* Row 7 */
+				MATRIX_KEY(0x07, 0x02, KEY_A)
+				MATRIX_KEY(0x07, 0x05, KEY_ESC)
+				MATRIX_KEY(0x07, 0x06, KEY_F)
+				MATRIX_KEY(0x07, 0x07, KEY_J)
+				MATRIX_KEY(0x07, 0x08, KEY_L)
+				MATRIX_KEY(0x07, 0x0a, KEY_K)
+				MATRIX_KEY(0x07, 0x0d, KEY_SEMICOLON)
+				MATRIX_KEY(0x07, 0x0e, KEY_D)
+
+				/* Fn layer (row + 8). */
+				MATRIX_KEY(0x08, 0x01, KEY_INSERT)          /* Fn+Delete */
+				MATRIX_KEY(0x09, 0x08, KEY_PAGEDOWN)        /* Fn+Down */
+				MATRIX_KEY(0x09, 0x0d, KEY_PAGEUP)          /* Fn+Up */
+				MATRIX_KEY(0x09, 0x0f, KEY_BRIGHTNESSUP)    /* Fn+F8 */
+				MATRIX_KEY(0x0a, 0x05, KEY_VOLUMEDOWN)      /* Fn+F2 */
+				MATRIX_KEY(0x0a, 0x0a, KEY_BRIGHTNESSDOWN)  /* Fn+F7 */
+				MATRIX_KEY(0x0a, 0x0f, KEY_END)             /* Fn+Right */
+				MATRIX_KEY(0x0b, 0x04, KEY_PREVIOUSSONG)    /* Fn+F4 */
+				MATRIX_KEY(0x0b, 0x05, KEY_MUTE)            /* Fn+F1 */
+				MATRIX_KEY(0x0b, 0x0a, KEY_NEXTSONG)        /* Fn+F6 */
+				MATRIX_KEY(0x0b, 0x0b, KEY_SWITCHVIDEOMODE) /* Fn+F9 */
+				MATRIX_KEY(0x0b, 0x0d, KEY_CONFIG)          /* Fn+F12 */
+				MATRIX_KEY(0x0c, 0x08, KEY_RFKILL)          /* Fn+F10 */
+				MATRIX_KEY(0x0c, 0x0a, KEY_PLAYPAUSE)       /* Fn+F5 */
+				MATRIX_KEY(0x0e, 0x04, KEY_VOLUMEUP)        /* Fn+F3 */
+				MATRIX_KEY(0x0e, 0x08, KEY_SYSRQ)           /* Fn+F11 */
+				MATRIX_KEY(0x0e, 0x0b, KEY_HOME)            /* Fn+Left */
+			>;
+		};
+	};
+};
+
 &i2c8 {
 	pinctrl-names = "default";
 	pinctrl-0 = <&i2c8_cfg>;
-- 
2.43.0
