Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796961606;
	b=ZM9Og2w4OU38k+zZ47OVz/jQaWYu1cjockvVrYHsY/euxTOVYjXtw6QAokLPAH2emgzc
	 J5R8xiSZehDquyhKYebmMlIQJFrAvlv7XNXA/4E/EWMhlcf6C7NFBcx/loz5HLru74QQp
	 jTrcLSGWAPcQm7cgexG4vqEGBM+XwnJY5j8sp38128VeCQqNzzu6voEunYPgjVRsfSWk+
	 rAo8zsTbuGqfjS4gzQi0Hnxv1TpN3lW7JredJLecuLQiESY/LBVVem8q72acxdt/zRIzW
	 D6mDpkZbD4haJoWmvgWXOkSTw9Sqnr5GiAcSb4zzyGSGzdXvAnOFNMqpsHKS19cntpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796961606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IJdyXHjglDjNR+ZtjpfmxSXKxKIWQXmMLVo/cMLtmKk=;
	b=Yfvdx6gg1SZJDCBTu+a3Wgcxb0EofNoTKkfW/J/GnLL7+gNQfn7zeGOrTehUp36pMYxQ
	 gtVbJuecttQ2r0WG23BJfSGXH8tOKt5hiAJZinHoAdI/F0oteDaRPfMRocki+lSeigpP6
	 TCYylzAgL+N0Y68/aUayMVwqKr7NzM+P1Belb5PFCC5Uq+SdHswFuhj0o3iHzz/7WzIao
	 ktj7Ei5dPPxUnF3uRlo7qM4hpiyQi1Gop6KPXAJuxtHw17xlEJeDo5NbseD+NOUSATzJN
	 oDXBZFQ6Pn/0Hlpop0++1fj+oWLdSBYYtjnZnRx8ss/fQBwYev9C3Zny1WzHcYlj/Gw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4AKQCk6;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FEE8606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 04:00:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FEE8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4AKQCk6
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0426a65e0so1376295ad.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 20:00:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796961606; x=1797566406; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IJdyXHjglDjNR+ZtjpfmxSXKxKIWQXmMLVo/cMLtmKk=;
        b=v4AKQCk6uuUQT6ZNiWMUgYXROVoVpgJKfle3Pki1ByPs6dA9XHtzsM0Gazu1muaErs
         uTml6IXp0e33WPf4L6VrS6GarnH0dxvwY1fuJ7KS4zV09mjNz3t7LpNwijk5/Gtbv4+y
         eHjlyfgWsxHtciEzw5yHxNWZjPBCUs8a7SR5Eh01SZ2K3yOQWZau1Fq6xsN8fWnCeOya
         iSpVAoBLloCrXKjJjxh4Q/soKrgMixE4SzxU2VXCAdevG62vTY2DIa0lEjpqJRy/mj4V
         ruTmbLyr5nGgdDDzMuFLLuqXRER6r6TJhT8O+F73wgzDwWqPjEoNhLaj9qyDqsfLLtAf
         8NiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796961606; x=1797566406;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IJdyXHjglDjNR+ZtjpfmxSXKxKIWQXmMLVo/cMLtmKk=;
        b=yYgT8d+gWgE7UVaXH7qDZs0lfy/rNo2zYhYhWHkzvdmDp6IPneYnTmGETsOc2ix7cc
         rTCI8uOx0xKZlpjClYeDq3I4XzZRhoi8UvRTo/p9GVsRtM5iYLMrxHtw/r/fzwvoHBZ+
         AY0pEqn9tnS+fSNuGFIKEEb3+WFf27ScrgCrzQpHzuP1rzidVGw1vEVjSb60baYY4T1W
         YLmtu50nnLgQMQIRSjG5uClPwvTPDOr4RMRRH/GJ8SBz/jB62BlHqtqSj1e4l3XuEpgH
         NmElkWuy/F+X9eZCFek1ZrRapVn9SM2030EcOKEbJGIZOTggVD6KQsdp9YAVSoHdhmt0
         DXEA==
X-Forwarded-Encrypted: i=1; AL+hErF+uPl9aSJaLOt5jctVwkpmac96SJFoy9oFjtE47uRh2V8RxEfdDYWNZveO9kcebX/zm6TJR+q1oPCFedY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHOyqlE8YZeXBhLG9N5l4nvX0Zd+60ftrQ9ZDFkZ28rYq18cYNM
	y1nRLMhpd59XMV5q/U6hk9lhkUB3hz8XEaoaY5nAtHY9IZ2NnmKLyqJ9
X-Gm-Gg: AZFdTZcMHgGk0zV1vxWtvyKOJbwFJ/nKrHmk7aKyt5dXsmqrwmH178fPv3q6zORClUE
	mROj95NVeFgD9TCZvigxet1GaZJL8XN/ZuXXJDsWOv7nZYwMukMG/dzNAy0onnqhPii566c3F/0
	Z0/XbI3H2EseHT+bPfgVnSvm6Tef7XO3Ysa/5NhheMsnvD8vCz0okrHtGKiMEqgEpTXyfA+qXIT
	t4wK1Mk7WLkcQHSbzLEFK+VGTneH0QriLJevpXh5CstAXiXJssk0G7u9qCUu4tnNBTuC4K41S6a
	A/SgHatY/KrkowVdtOvNlzN8uB2GxeZ42DIQ66IqyIqXCRAR83cR4s/9Du3kOHxW2F2I0Qi71ln
	SyMwIavaWblsoCIvFnmQ0cY9tEJTXk0Ola65vAIyvw7HwFceulE6PUcgGYiklchkBu6ztBmgQhs
	qxCC+GfIwqfroVVyM/YDTR4f+YbOni2ea26c/RssUZjd4DXYPc2wEXqxcs3dXkvvNCkSLuiNnDG
	8pF9M0GMHIq7651ZzSMN2ykoI84+wH+FZy17tOC4kKRPnIGvJfzLh3Xqlr58EA16yyVerZJKFef
	zi/o+Itxqnh2WZOO+BJgE5DVEUXrDInKHsz4KwKZ43MsC5Yr6b0VShcjUYeSfkZa3QGHOZ4=
X-Received: by 2002:a17:90b:498e:b0:3b1:4018:bfdd with SMTP id 98e67ed59e1d1-3b8ba1c66f2mr839958a91.7.1796961605693;
        Thu, 10 Dec 2026 20:00:05 -0800 (PST)
Received: from fedora.tailc1fb0a.ts.net ([172.219.65.15])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0e7c80sm1130156a91.0.2026.12.10.20.00.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 20:00:05 -0800 (PST)
From: Artem Novak <artem122novak@gmail.com>
To: robh@kernel.org
Cc: krzk+dt@kernel.org,
	conor+dt@kernel.org,
	florian.fainelli@broadcom.com,
	ray.jui@broadcom.com,
	scott.branden@broadcom.com,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-rpi-kernel@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Artem Novak <artem122novak@gmail.com>
Subject: [PATCH] ARM: dts: bcm2837: clarify Zero 2 W pin configuration
Date: Thu, 10 Dec 2026 22:00:02 -0600
Message-ID: <20261211040002.52296-1-artem122novak@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Document the Zero 2 W's GPIO43 Wi-Fi clock configuration and UART1
routing to the GPIO header.

Clarify the SD card GPIO line-name comment and spell out Bluetooth
in the shared Wi-Fi/Bluetooth include.

The SDHCI node inherits pinctrl-names from the shared Wi-Fi/Bluetooth
DTS include, so remove the redundant declaration from the board DTS.

Signed-off-by: Artem Novak <artem122novak@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm2837-rpi-zero-2-w.dts | 5 +++--
 arch/arm/boot/dts/broadcom/bcm283x-rpi-wifi-bt.dtsi | 2 +-
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/arch/arm/boot/dts/broadcom/bcm2837-rpi-zero-2-w.dts b/arch/arm/boot/dts/broadcom/bcm2837-rpi-zero-2-w.dts
index 85cf594724ef..adde7820283e 100644
--- a/arch/arm/boot/dts/broadcom/bcm2837-rpi-zero-2-w.dts
+++ b/arch/arm/boot/dts/broadcom/bcm2837-rpi-zero-2-w.dts
@@ -87,7 +87,7 @@ &gpio {
 			  "SCL0", /* GPIO45 */
 			  "SMPS_SCL",
 			  "SMPS_SDA",
-			  /* Used by SD Card */
+			  /* SD card */
 			  "SD_CLK_R",
 			  "SD_CMD_R",
 			  "SD_DATA0_R",
@@ -110,7 +110,7 @@ &led_act {
 };
 
 &sdhci {
-	pinctrl-names = "default";
+	/* GPIO43 provides the Wi-Fi clock on the Zero 2 W. */
 	pinctrl-0 = <&emmc_gpio34 &gpclk2_gpio43>;
 };
 
@@ -127,6 +127,7 @@ &uart0 {
 };
 
 &uart1 {
+	/* UART1 is mapped to the GPIO header. */
 	pinctrl-names = "default";
 	pinctrl-0 = <&uart1_gpio14>;
 	status = "okay";
diff --git a/arch/arm/boot/dts/broadcom/bcm283x-rpi-wifi-bt.dtsi b/arch/arm/boot/dts/broadcom/bcm283x-rpi-wifi-bt.dtsi
index 0b64cc19941f..cedcf3ea1b40 100644
--- a/arch/arm/boot/dts/broadcom/bcm283x-rpi-wifi-bt.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm283x-rpi-wifi-bt.dtsi
@@ -23,7 +23,7 @@ brcmf: wifi@1 {
 	};
 };
 
-/* uart0 communicates with the BT module */
+/* UART0 communicates with the Bluetooth module. */
 &uart0 {
 	status = "okay";
 
-- 
2.56.1

