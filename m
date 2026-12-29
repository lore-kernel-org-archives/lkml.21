Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798573380;
	b=nvMW7GqZMZlF941AwCYyYpIhyLPE3G6lpNzMDrlNYF6ZY3JONoI1WHYdvRULOLXkMivS
	 N73WqMy+x2QsommKnFexxR755/oB5lyz0U/UW2Cb2+wSdTAl1wAApqiatwYaWoTbb2smP
	 2HRnxjViLE3ikAW6ImxWOwdFNdL64bA6ws7yrlCrv92AYgNuhIXemx6RAlf3lwd4Y3GDa
	 ZIE9LEuUNKuxu7DzX5gnH2k6uw6OMWNdGmNTttszL7y3BAsx65bVLBPYkPjEgOWQX2W4B
	 c5NRntzdc4eU4ciSMSDqD/JoRJWTuTMfeXK8b3quxqh3uE10oxqzrc+hT92/r1GLaEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798573380;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k3bOsYPdKci1t+n0bsmD0I/H7T2UOPmmouHd7Kfq3m0=;
	b=IwkCXdqncNU6MOgXY/84cAc4R0PPgkd67zfPeGjqNq4Bno3iBFPnk3lB/k6I/inW0/bn
	 jUK+weD6+WK1bTZPlcb2PNAK6ai946MEUY0nROsSHux3LAiUzOSkn7wgavFDzioaQ+imk
	 nHtgS4MlD5F/B+AVzIwLMGFGm5IK5rlo/UFCo5If4KT3iqpPQk7ei8eqV1VkpBZDrk7AP
	 kFpSE1doBpMPPVx3tWY/RWEm7M/u59lvp0SbQdoJSQqoU4wrR9nSg+5Q9q5GKEWB3x7PU
	 EmYkfxB2oafFh1hKPssCl68jmgcPQxa8hQA4jrU2x3yZIbH2tYm3kPyGelm1y6oerHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ra89Du/Y";
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7DCC606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 19:42:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7DCC606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ra89Du/Y
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bf3f0d44e6so5378315e9.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 11:42:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798573378; x=1799178178; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=k3bOsYPdKci1t+n0bsmD0I/H7T2UOPmmouHd7Kfq3m0=;
        b=ra89Du/YPt0E/TCDVKbqRHPo2hs/r5fK6hdrXXNxiqPot23CA36HL/91TzrdDjalhP
         hpZGxZWu6i3uU2R4BA1L+A6B0Amewz8E6e+KT6E50j+3isdSe+0ju41nJTt+4adIIR0F
         AgTKB8fnZE5uW6BL/vpldD/IVCey+aElOq/fgZwVdKsgXhqifZfPcNT5gSjpIPOHgjP0
         Rbwb5hSVDUewQLO4RmlYWEW2981qmxG8IexWevG6R7uq2eJO+v4CKfGUVqJWY4J6rWWQ
         Zc9oU8FDFaktmIq40w2KGNIrUWllkRzsXTwewkN8ldC4UlP7u7XzWX/oOS19T77DIm3G
         qefg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798573378; x=1799178178;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k3bOsYPdKci1t+n0bsmD0I/H7T2UOPmmouHd7Kfq3m0=;
        b=veL8VO5C/chGwDHFjwIaGgRWOV3gIdN38G6CbAo6vV2PpxeJNJ9R/a6XqzluRwUMoB
         MxBeoJqP+N8h+3QatXMiooH2+O3U5xLRa3QuEPMt9QgiDkMUzy9hHHaTSUYtP+5ZUEca
         mM8iO0MHWPS/gjWlazE9Sa7MfbdzM41qq7amCXQpnGbnyFWRkNuI7++hQY87Ul2jL8to
         y1AVpfsbS8wH1LK725RkcA6aHfXNFGlacVTKM99jd5ssnkL+nLETW37is6JmhfNlNHo8
         QNeN2XN9V1Upx3DWzFPQ9T99cOnxpU2RTs/SF0x0lektDz0Bv3JDKmI0T1LYdBZr6Mnh
         L+cw==
X-Forwarded-Encrypted: i=1; AL+hErGL4b4Z9NVtekHJuGKeiniQQgChRMQZYnWUJVnRqBvGVKeph+h8zbYSqRVRrMHkoSMh4YmBRGxAj2ErJU8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkCBJM2FesU/p69oQjFE7gvvwQs71kJOze3ydQFWNmZLBw1CSk
	WgckLL+etucQSllxhtUB1kWwKVWqLbUVWVAGeGXn3MaPmoV0evUWhAt1
X-Gm-Gg: AZFdTZemckSV1IkbkkSrW7qCSU2YPk+yDZkTNNpVUe4h1tGOILb0dHCLaMkOIvwjAYv
	hmH6k5a9Cq+vzk9mgP3eGkiKIw2aU04cdHLb0BA20eMBaK1EftGaX6uDevVjFWvApM5SMakV1f7
	NSFfnwCi8JMJY5w8BSDBqdPKqtAaZ5STkoZgnpO/MWK0xPHs7xPSfg+ReB1H+dSB3tT+fyht65O
	T4Bjg8u+pMtv0t/9BGKUBH83GQNFllioD2rjN0Udz04nym+Cx7LK5/w5mQO52hcQilpUxDXQJYy
	uiHqDORLQzfsuNoeQ8nl7VsddALM2edlL0kWjalhZvHMFuOp6U4B9BUQb1fgQr3/M1cHn/FP6hQ
	c10E8ozf5ulfWnYP6GwYuBt9F05PeajN3eERLt2jaytwnO8F9mzZAicUT33+pmvQJzgTGaaQNb/
	2ZUkjWLCL+lR+/9vCbTUq8qIlNFE/F6GxFmO0fHDdKUIZM4Hn86qN41dtBuvhGk5sDebhp56eig
	dAsXoxkplmksMYG9DLwpYFf+FYdi2T1axQuEePYXEgEI5NX3ukNm786ktEG5mRyA+WX4f271f4L
	KhGwgPTANqqEeRVi/1xYj6S3Tfpg3/k2sBjqxSkk1Yy+oDfJf1odvI21sWjx32DEZdPpSCAblD/
	5YrTsD0QF/u6Q
X-Received: by 2002:a05:600c:3509:b0:4bf:3937:a92 with SMTP id 5b1f17b1804b1-4bf39370bc8mr97204605e9.9.1798573377995;
        Tue, 29 Dec 2026 11:42:57 -0800 (PST)
Received: from localhost.localdomain ([79.117.198.103])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef09175d3asm70082560f8f.40.2026.12.29.11.42.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 11:42:57 -0800 (PST)
From: Jose Nieto <jnieto.alaber@gmail.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-amlogic@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jose Nieto <jnieto.alaber@gmail.com>
Subject: [PATCH] arm64: dts: amlogic: khadas-vim3: mark the Ethernet PHY as a wakeup source
Date: Tue, 29 Dec 2026 20:42:49 +0100
Message-ID: <20261229194249.270488-1-jnieto.alaber@gmail.com>
X-Mailer: git-send-email 2.47.3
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

The Khadas VIM3 uses a Realtek RTL8211F Ethernet PHY whose interrupt is
routed to GPIOZ_14.  Mark the PHY as a wakeup source so it can wake the
system from suspend-to-idle on a Wake-on-LAN magic packet, matching other
Amlogic boards (e.g. Odroid-N2, Odroid-HC4).

Deep suspend (mem) still hangs on resume on this board.  That is a
separate VIM3 issue, also present with the vendor 6.18.44 kernel, so WoL
was validated with s2idle (freeze).

Tested on a Khadas VIM3 (G12B): with the PHY interrupt registered as a
wakeup source the board resumes from s2idle on a magic packet (uptime
continues and SSH comes back); without it the packet does not wake the
board.

Signed-off-by: Jose Nieto <jnieto.alaber@gmail.com>
---
 arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi b/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
index 73aa6b5a5de7..86c2a2e88ced 100644
--- a/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
+++ b/arch/arm64/boot/dts/amlogic/meson-khadas-vim3.dtsi
@@ -298,6 +298,7 @@ external_phy: ethernet-phy@0 {
 		interrupt-parent = <&gpio_intc>;
 		/* MAC_INTR on GPIOZ_14 */
 		interrupts = <26 IRQ_TYPE_LEVEL_LOW>;
+		wakeup-source;
 	};
 };
 
-- 
2.47.3

