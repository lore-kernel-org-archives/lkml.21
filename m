Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442655;
	b=zs6yOwmCQeoG9fdr/IkThDHQ/b6beYp6AmW0ZMnGjfhKk8hXl4Z6oPiDPza9mc58n+pn
	 wEsbtFsdlrAKfFBhEPnm3s/W3hwZvPvTBfkBJ7XrudjTS/31ZyqaCMTY74jRPxVAibIme
	 Unn8GRaHLy7LMynlMJjmADhzlwJMGDHWO4nt7eLEZt2KlVVCfZuGHQsjkCM1xtDAYyi6g
	 MzzRuBG+cRDfv4fL3V44l1xfR8567NJe5X0aDK6tEofkKaZ9Ua+i8FEd/1tCrWC6ZY0nW
	 CbJUGxlTsQ/9fbGwd00iatIBkiyJ3dSekv39YT00dPPscQOQJaBvovN3Fp8h8aqGvWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=7RBPhSk4e3RZQmxRFVpDCeTYzUF+bF3lcuLoziC53IA=;
	b=OuNNv/JE1Kne1RxvjdlWi0ZOsweK0H78RwLWwd3IPkttbuu3ycI7NvWjnANE7jpkcUoJ
	 m1pkKgjxdzg5Z4Ka0MtN2VXZqBYju5ZGOeXq865Zg+FQ6TLkoctTvHX9ztP3zQq3V2TJk
	 9SUkFK43uncCGpi2ubTXXPUjadATYbJQJSn7eKphegfgNpZBSMcE69odD/f9CSXDHcpr9
	 +Ew/0LA1JUTY81spxJfZ/xZN5k5KWjuL6NsXd74qFKfn/y1DunSpq48EuffrV739KeNLn
	 A+KIJX/tG2FtoFOEggA3O4KGG4eV0IjtTrHOdy7O5ecRhDkkNfV/so3RKCDYbuXaK5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7sCAwDr;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BD3B606A322
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BD3B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p7sCAwDr
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b546061d58so5233910c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797442653; x=1798047453; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7RBPhSk4e3RZQmxRFVpDCeTYzUF+bF3lcuLoziC53IA=;
        b=p7sCAwDrvyTCR5m82NnYtjRpDl39h96nqqzBlqPaJtVTtOnH6WrfQb972YqIJ1LpzI
         Nj4itNGpKDqK90sB6/qX8QGwqo6ACiJkPY2o9wx5JrKYD9E6id3clq2m4+wP+thg6ywu
         2sysOvzYNRbcBTpxYjPF4axaPF6MO5mW3jk9eJMceXxO9kFA0wvlrqsFAzbYxbAMfTQ2
         N5jMMLc4LDpyBxNybOZAutZSBEWBw706Z0CJQpT1GeNU20LWpdjzcSUyTmB/qpamBXRZ
         8kXzGUi+PdXISfVV7PAtPNpfwN6Eju84jGR4XimLK+Ct3IcarlJeab1hr2Zhy9Mo4+8u
         Mdqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797442653; x=1798047453;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7RBPhSk4e3RZQmxRFVpDCeTYzUF+bF3lcuLoziC53IA=;
        b=DTb1vugl7ZeaBTBCSYjL2JMM2jftFr634ZxY6KXlell3oXqkPgmv/WuRmHe0u3zrPV
         pqqhgX+akZ2TESzKlNAh2J6CeKBYqMt72ghsHVncSyxxMNosjP//wFU/MRz7qHftCisR
         m78h/4a6vjtumfpfrv37mctXknPvnCro5oIMLRZg1me7lMVuV3GFNgwNPG8NXKjZ8H02
         eWuiWXfKrBChjDt8OQ2vMRW3on3R82XmFVijPIPeGk0ht53yKUVbDwWUm0f/yMYRTqkw
         JgggkDZEmXCBwCjvOKXVkGY7AlQLzBK+xMVGCbJOLlF+8r3a4BNLR6LjD5eaBYEOcudG
         YjCQ==
X-Forwarded-Encrypted: i=1; AL+hErFbzAH0EY23enA4e6hubHFTx+x4AajlSgRNF1qMtGrx3jqHR8G3/BQQDeF2JifZGLZquvx6koDOh6I9Owc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNCN/co53ncVKRBETWdr7zLmzjpt1mFDQzjrtgeJolDr1RACnC
	QaPP6BdUPuHinjZHrM/4059oIwwDaiKUm8toe27ZLQYPpak9WWXDr/omS5l59cbj
X-Gm-Gg: AZFdTZeOCnr5QeUW9bBwT7Xrtpb/u/xZpVUKn9aJsJM2BaoAVuzAMAyisPuK0FyGJCs
	MoyLi8q3x4g7dEMeXZ29Q0kb6ysysIECaZt4LCsqdglZ//UcD+3zp5zZacDY8zO8jqTKaCJORxe
	3X1G1TuBfRLHF2+Wp2sV7t60RMT0MFSfNOdA5MTDYhRnlmAQC4E83j2GZ0tNrfh0MTDssKmwGEp
	fwavHT4XP2j2qtJKnDNPSprdsV6Aav8ccTUlihnNBrq7YqRLuYWizJzc85j96R2lqJxv+OTuL4Q
	jErQdhOJCroT/OAQtyOlADzvYE6Elqg2ksf/wQr/GU829NEXlCLhSuMVFCuDjixaaE/m4i6saeV
	dCFtsDXz7B3+3LnD22Y4ig1XBXhIzN21qwXl9FIu12hYETqCn7XuRnLf4wQ+8a6HE54qGtu34TA
	Vo4SplLKffvTrAfsv1TaPx+j97IAbVEH6Mi6Hs/RLVuT0x8AKtEddStJJRoLAFRyLCrwouVJ9SR
	Iaep9CXdEct24wzDDttjJz7/UKzzvkjrDVbaZhz7G5QIbjdPFV/nwpTsZnnkcfn5yfsBs0Rk3Gy
	60JK3EdQf22IAzK9GbxL2K6yUMTzUEPTowq99tE3g0fzePXWY0qF4ZWXUt7ZJtrqwpqm+5ZOwHZ
	XFHZhb4mFTDFgl4JfMKBlRzIO0Pxw5w==
X-Received: by 2002:a05:7023:d205:10b0:1b6:2d35:8630 with SMTP id a92af1059eb24-1b8e7ed86f0mr2731280c88.2.1797442653090;
        Wed, 16 Dec 2026 09:37:33 -0800 (PST)
Received: from LAPTOP-7QFHI5BH.localdomain (p1188144-ipoe.ipoe.ocn.ne.jp. [122.26.33.143])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b78409a627sm12239515c88.1.2026.12.16.09.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:37:32 -0800 (PST)
From: Minase Ray <nemu1.2500.o.o@gmail.com>
Date: Thu, 17 Dec 2026 02:37:21 +0900
Subject: [PATCH 3/3] dt-bindings: pinctrl: mediatek,mt7981: Fix pins of
 wa_aice3 group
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
Message-Id: <20261217-mt7981-wm-aice-v1-3-f98ec6b99943@gmail.com>
References: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
In-Reply-To: <20261217-mt7981-wm-aice-v1-0-f98ec6b99943@gmail.com>
To: Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Daniel Golle <daniel@makrotopia.org>, Sean Wang <sean.wang@kernel.org>
Cc: linux-gpio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, Minase Ray <nemu1.2500.o.o@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797442639; l=1349;
 i=nemu1.2500.o.o@gmail.com; s=20261215; h=from:subject:message-id;
 bh=IHtZOmCcNvlCURy5TMPUka7H13f+dUtvianMhAEr0Ss=;
 b=Y92P9w5zrRelJkK7WO3z5RddOBldzxcD6J3DpCg18IrX5kGc1b3W5xA9EFi/PG29LL49peWaG
 5BugPNDDz1ID7eP625jPsQWVUfOU3zJRULbV2SLl4ubk5uyLpjVPX4d
X-Developer-Key: i=nemu1.2500.o.o@gmail.com; a=ed25519;
 pk=9wd0CUTSeF6wZ8XfZxKudI3ko8o+Fe2XFmlv3pc3Q4M=

The table lists pins 28 and 20 for the wa_aice3 group, but the driver
uses pins 28 and 29. Pin 20 is a typo, fix it.

Found by code inspection with the help of Claude Code, which also
drafted the fix and this message.

Fixes: d4059de43328 ("dt-bindings: pinctrl: add bindings for MT7981 SoC")
Signed-off-by: Minase Ray <nemu1.2500.o.o@gmail.com>
---
 Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
index eddbd73f1..991136c02 100644
--- a/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/mediatek,mt7981-pinctrl.yaml
@@ -128,7 +128,7 @@ patternProperties:
           "wm_aurt_2"            "uart"      30, 31
           "wm_jtag_1"            "jtag"      20, 21, 22, 23, 24
           "wo0_jtag_1"           "jtag"      25, 26, 27, 28, 29
-          "wa_aice3"             "wa_aice"   28, 20
+          "wa_aice3"             "wa_aice"   28, 29
           "wm_aice2"             "wa_aice"   30, 31
           "i2c0_1"               "i2c"       30, 31
           "u2_phy_i2c"           "i2c"       30, 31

-- 
2.53.0

