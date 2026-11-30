Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.125.188.123
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796062775;
	b=Ex71XmJaswh7u2ldkTLTIiF4wljXNFIoWYH5c3JTW1qKnMd8nY7gx2IzOZwVBlViScyx
	 o5mCVpMKia1YbuBJ0xRfwj/5ohsnr6rbak5byd42Wr2iq+n9g4ffgWGhPu5fqrm6QCq7T
	 CJaj80gg+lR67R7j2i4Ib9awbEYrofmqYj3f42yca5MvIKfae3JmsxJt4uuvbkbX6JdkT
	 nOSm6JH3R09zxZfXivB9SiqwGARL7A/amrZbtrK0fvIMkm9arN6UAEPDNzDRAZ38gTdq6
	 +0MxKrIUJiNwh5sUk229qWICZW+CvHudglhkbevcNBEh7afHj0hFvECaUXGeT83a1Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062775;
	h=DMARC-Filter:Received:DKIM-Signature:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=GcudMCGpNAdCcZx+6sAoTet5ZinDgtJI33R6ZgIQi48=;
	b=eYOW0/REechq7hMIvKKIuHsIXmtTif9Uvs3ToQUo8NG3UU0DS7FqVbffQwnW5m9qp/O+
	 jPv/IRKGJrq1Oncd3EZlqxQrLyCtoapxNTS+3i6weEo8TKOzBfJtmsrr+ylsKml8iY4kq
	 kRSLb0bPkT339dxoKLoUpm2Mi1t6ZlQgUO701qz8aTuSGWiZ1BWB2BvsTwa6On8XfdDKw
	 jsYUYJeW/ltXSSjZDFX3qgplphkZr/TZV0ULtPYJmGfmmrS9obSAFd7SH6Ja6yoHo7s3E
	 fFQ96k2x79wio3um7WtnBaquOR70EICpkHldoUIB93iyEwxJlUqBKLlq59qp1MFwzdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=canonical.com;
	spf=pass smtp.mailfrom=canonical.com;
	dkim=pass header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=VKYY46Z5;
	arc=none smtp.remote-ip=185.125.188.123
Received: from smtp-relay-internal-1.canonical.com (smtp-relay-internal-1.canonical.com [185.125.188.123])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F48606A695
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39F48606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=canonical.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=canonical.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (4096-bit key) header.d=canonical.com header.i=@canonical.com header.a=rsa-sha256 header.s=20251003 header.b=VKYY46Z5
Received: from mail-wm1-f69.google.com (mail-wm1-f69.google.com [209.85.128.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-relay-internal-1.canonical.com (Postfix) with ESMTPS id 3F04F3F9D7
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:19:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
	s=20251003; t=1796062769;
	bh=GcudMCGpNAdCcZx+6sAoTet5ZinDgtJI33R6ZgIQi48=;
	h=From:Date:Subject:MIME-Version:Content-Type:Message-Id:References:
	 In-Reply-To:To:Cc;
	b=VKYY46Z5mugFU3MqHdT6+DOTWRgf/DQi94d7RjlZ2C3G0VFqSwJLQUXCJKHKMbaQt
	 I81pMAWQ2Km/BaY8qJU1N5BfGRtBLsdK30X2dPo0iGGdq4gZDNvrYkWJ45u8zmGOMJ
	 fjhTLMGZvyiYNfV7wZEWgZcNpMQ6HD58n7sOK6WHbfyMNZ7XllLKbF9gx1dtJaMwI7
	 5ylRwpZpnZ7IATMFib2XKT+jReDdMeedE4DkDu4N9UNoRfjO4l5jd/pZXCqdwb524G
	 HJPAIQ6KNBDKcqAuyB1KznOoFFcR3Z4dfpswDbovbwuXVJ9nLPFpXKaqsJqZjQSdve
	 ajsI8jvYH8PmbaywiqINH2PFJyRo0BTbIPMDEzOqrTjQzAnTOOng13f/qpq2oT1klm
	 PgAPot5GHPE8TxNRFws+Tbw1lrWSiHBurA4Gs1Qcg4OKUuZyA03Xx9vRMgUC9C8AxD
	 Frnruq808cK+N94jYcR6TwA92EFZkpNZ5rAAJzxOeXkhT6Qj8vaE6azSuExO7JC/F9
	 cA4apNxyzDlJRiNkmAIawdD7RXNm50TjpUTfjJqJNW7J8ep7rruKCRvT18aqNDLqqw
	 OaYABk8ppMXPuqLw0kJ1lpFgN6Nkf4fgtrOG6g0L0osv94tIw34SpG8DalK/pJ89Qt
	 bxtLFILDuVVSX5CmfJleq0HU=
Received: by mail-wm1-f69.google.com with SMTP id 5b1f17b1804b1-4ad3d35e899so88219575e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:19:29 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062769; x=1796667569;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GcudMCGpNAdCcZx+6sAoTet5ZinDgtJI33R6ZgIQi48=;
        b=cID3huvMx35jIkpSsooxUdtuGaB991Kg6LIKFSpkjJYIPA86L5pV/e+apA1gnRkbWB
         ZBREfrp1NRufBDthnB+oVJx+IQfELoZC+uT9hv4fvUPMhLvA8wWKT/Yfxlb9gepEUAwL
         GvrUxEtlmnOVesdU6/cmwmRP3dSIobmNQHhBrKIH6N6nAYAdNXX5CZ2P2JJQqR61+yq/
         vueXXaM3zBWH23Rp/2NE7wgtIL1t3ys4XWIKfSJqUVa7WxAxQeq6UleYwnHDR5PzlUIl
         4rupd50O5fyu2tX8A0KZ1DDE72PMH13Mg7kTbdqTvxYvvhs6oYI5vVEw597c8DeD9a5d
         120w==
X-Forwarded-Encrypted: i=1; AL+hErHfdkA3Tbcg4OnUrA6zdBevbRHb54i1UQGrKx+oq+GSP4fRGq0XkzbitTOuVu4g/AwKMZmVEDO4kyLTB/k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fIGKIjqaU5xLotZFxAMLXeckzBV56ulOcAm+4+uynouq0jAYx
	+HtUKNDrGjRTTLxXRcAYaeR/7oOwdvkxJ2+iJtDV5KwKjxYLkjMIUci1l7MAZiVUylWTKYD2jzi
	d5atAXUl89x0oe8tsJ4uh4cuLH6ygCAK2piUhLW1hKFFL+MOCjV2bkZvtI+zfqWq+6Z8KrNMkKq
	hBWEUwHw==
X-Gm-Gg: AZFdTZeW5CxO8cHsL2J8roNqjVjHNReeOmyUEEclLj+zUAyUQF0ak6vJwaXNKeC0bns
	dGE/NZGru66aDyk0HSTkZ8WmIzNk/dE6VpNbM+duPjFK5gpc6J5Af4Yt0Vj4T1BEA/1y5ijongc
	8JmKxIz5yFw023NF6fqf+DtQPyeRNtAoBEI/xipDW3TDosDqhP5qz9qxxNGn4d1+lI8R/WPb4+W
	p8iFbTQ7G3/0ISQaXlSYfuaESK8AV7hGVbntZK6UxfgXHAhv7ETKMARkqtu1WeVxAoGLvN9paXc
	qfrrEgHwrGinhr/+9iHnL+1VO1jPR4FFEs+KUuOruzpgsqvxYCpfFJ7dMyBKjQIMh799ew/n7Iz
	TLNIEsagnRl/yEqq/PsXXsJtYheCuQsiqQooyP/dk4fdHSR0F/OYIoMl4RWB5T9or21VezsMg9s
	0hck3wkOnGtEGWHiwgAlAeqYNn
X-Received: by 2002:a05:600c:1384:b0:4a2:1612:6367 with SMTP id 5b1f17b1804b1-4bb88816c44mr694339355e9.15.1796062768882;
        Mon, 30 Nov 2026 10:19:28 -0800 (PST)
X-Received: by 2002:a05:600c:1384:b0:4a2:1612:6367 with SMTP id 5b1f17b1804b1-4bb88816c44mr694338995e9.15.1796062768593;
        Mon, 30 Nov 2026 10:19:28 -0800 (PST)
Received: from [127.0.0.1] (ppp-93-104-161-9.dynamic.mnet-online.de. [93.104.161.9])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6b8b7888sm66186067f8f.42.2026.11.30.10.19.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 10:19:28 -0800 (PST)
From: Tobias Heider <tobias.heider@canonical.com>
Date: Mon, 30 Nov 2026 19:19:14 +0100
Subject: [PATCH 5/5] arm64: dts: qcom: Add Kalambo LCD variant of the HP
 EliteBook X G2q 14 AI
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
Message-Id: <20261130-hp-elitebook-split-v1-5-6b44d2dde1a8@canonical.com>
References: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
In-Reply-To: <20261130-hp-elitebook-split-v1-0-6b44d2dde1a8@canonical.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Tobias Heider <tobias.heider@canonical.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1778;
 i=tobias.heider@canonical.com; h=from:subject:message-id;
 bh=eMC4X4w2SJtftTV78tY97h1nremBNMhhmzOHiofqQFI=;
 b=owEBbQKS/ZANAwAKARNJjwMsz+naAcsmYgBrDb4q9BZyDjMVmQYs5hSrGlno+1ZsUlatxrqMZ
 i5+1Fa8w0uJAjMEAAEKAB0WIQSbaT10QIAuim/4A94TSY8DLM/p2gUCaw2+KgAKCRATSY8DLM/p
 2pixD/4hd8tjG1/Eso1gS0XV/5hpxlcWheYHzVEprctHovYutLa1X/0sTUVOX4AjJ1QPRFXGWZg
 5Y7vhYgeZPvK40qJILBdmyfLyOxCWmM9AycJlKXNvN8NMSNh8fSxJDgq5D01NqrX3Cvu1lisxEE
 Pz1/wDruE6wr5uCKGNAbX1RKEPOUP2ycwNOq82EN/PJi85Si9ChPFvI2EM80KOfYA5/dWhvj3HP
 VJMXfWXBVf1qJt9iEL8wKsa0lB/H7RVauNvYu2DsyIWEQTR8w35lFJYYXr+54JcplnR+kjEGKu/
 qZ7pdnWykrv5hoIom4JcSTxkyT2Djlo++CGJ4XdTW7SrVKlLQU/Fb7ppGfTAEJhNB2wgqFCa8+q
 6re1Y710cfI3A81/i8cL7u9/fm4lCDc5cFUyUI7NzQiHfKO1Jh/gExsrWaZGlKKVnVdwLScGlgb
 RUhMIkrI6vpU84R9YcF6Q/d66o4JxcrBNEmw69EvVObpxMH+hMbBXsDALD+JawGQjuKYd1zXTfr
 obIKfc+nKsnWNU3nU8f6US8yYZVp5tEoOm8/+lyx/KMEbQwPQCcbXOMf9OiorWcGk6C7XarJ5El
 LioS4hvJlt3cYRRUTtZ2p6LkVeiNYQvj7bb0DD7tscq+JzWzZ4BfW3lgxUKYCyTQLQSNIXX33Tw
 fqz0n/YcDhL4r8Q==
X-Developer-Key: i=tobias.heider@canonical.com; a=openpgp;
 fpr=9B693D7440802E8A6FF803DE13498F032CCFE9DA

The HP EliteBook X G2q 14 AI is also available with a Kalambo
(X2P42100) SoC and an LCD panel. Add a new device tree variant
reusing the shared x2-hp-elitebook-x-g2q.dtsi.
This model ships with a 1920x1200 eDP LCD (AUO 0x9db9).

Signed-off-by: Tobias Heider <tobias.heider@canonical.com>
---
 arch/arm64/boot/dts/qcom/Makefile                          |  1 +
 .../arm64/boot/dts/qcom/kalambo-hp-elitebook-x-g2q-lcd.dts | 14 ++++++++++++++
 2 files changed, 15 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/Makefile b/arch/arm64/boot/dts/qcom/Makefile
index 080c348509408..11ffe19a02167 100644
--- a/arch/arm64/boot/dts/qcom/Makefile
+++ b/arch/arm64/boot/dts/qcom/Makefile
@@ -65,6 +65,7 @@ dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-mtp.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-qrd.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= kaanapali-xiaomi-nezha-cn.dtb kaanapali-xiaomi-nezha-eea.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= kalambo-crd.dtb
+dtb-$(CONFIG_ARCH_QCOM)	+= kalambo-hp-elitebook-x-g2q-lcd.dtb
 dtb-$(CONFIG_ARCH_QCOM)	+= lemans-evk.dtb
 
 lemans-evk-camera-csi1-imx577-dtbs	:= lemans-evk.dtb lemans-evk-camera-csi1-imx577.dtbo
diff --git a/arch/arm64/boot/dts/qcom/kalambo-hp-elitebook-x-g2q-lcd.dts b/arch/arm64/boot/dts/qcom/kalambo-hp-elitebook-x-g2q-lcd.dts
new file mode 100644
index 0000000000000..3cc640dbfe992
--- /dev/null
+++ b/arch/arm64/boot/dts/qcom/kalambo-hp-elitebook-x-g2q-lcd.dts
@@ -0,0 +1,14 @@
+// SPDX-License-Identifier: BSD-3-Clause
+/dts-v1/;
+
+#include "kalambo.dtsi"
+#include "x2-hp-elitebook-x-g2q.dtsi"
+
+/ {
+	model = "HP EliteBook X G2q 14 AI (Kalambo LCD)";
+	compatible = "hp,kalambo-elitebook-x-g2q-lcd", "hp,elitebook-x-g2q", "qcom,kalambo";
+};
+
+&panel {
+	compatible = "edp-panel";
+};

-- 
2.55.0

