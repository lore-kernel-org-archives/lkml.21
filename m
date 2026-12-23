Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798019821;
	b=PmkTKRFhZng7fmD5vzd1REzde68KDGmqA0C02lRsQSr74cxa0XqEerxpUBCOu25c/UP9
	 jfF3UySNLllJdUxx25vrBh5hdpjdaKtQOeqKWhPqZQ2l4qdxFnBq9mRzZLLlufyFXOoLc
	 fg0Vbr7D67XidWgW/AjFR970ipYs+du3TBLEFmbvu08OrTBQqA57i/s5rig6d9EkqmfrI
	 SywqTSQNgv1tX4A2+yjKhCR+z2/YgWTzbd0seO1fMtfUpgCkWKebZN4sG0vlukT0rbKov
	 +Dvilbupv1Pk0gh7GJm8Cpx6JZruvCLGfOvHPAd3vfkxtQzV/L0x88dxjNQx1yHVBOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798019821;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UMJIXRSHxgvLTWoQq7pq0iU7goHK5ZcngfrBGuVEje4=;
	b=s626XEo04a5nBFHxO3oyKiCYriX1uCwvwdpAzhe85sLL5fC2QQ27EjqovfT/lPyCSVnc
	 TEuAKgDgAhfsLxtUUGcvki24WpX1DuhANVm2y0XUpbTXyFfDixH4Y0gTlr7GXB+Kx5zwA
	 ZVquehfLG/vjQ/sSFl7w9zgZ83Z9njGGNnpPBrLh2rgA9FbL45dLqNMjT6zJj0hd87tLC
	 J/CGClUI4gGPmth9gGxMhF9QXXi+qhhjZlUhyBKIQla5d7I1tQfXrBXKe0zvVWdCylDCj
	 uhFU0vtjJuq/kR3RxqpgJ4hkiC8QWv21L8y0E/E//0GG2yXGVJ7WRj5Ys6EgNZqpXaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOTL2MeE;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D6B6606A33D
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D6B6606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOTL2MeE
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8f2468a852dso862380b3a.3
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 01:57:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798019820; x=1798624620; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UMJIXRSHxgvLTWoQq7pq0iU7goHK5ZcngfrBGuVEje4=;
        b=cOTL2MeEzrlltfnMQKXt8ipI15elp83KM1I/VRtu272R8+QcbePciPWFRLDgFYwpPT
         GzrPnMTxLkLvdg2a+GawzBR8Rl5TlPjd0xofSVzsLsY5nc3mA0kMvwR6DSkuCzxiyQP4
         sq7RrJ9XASQpN4CDKhWo1hYnx+dW6Sv0la4vf1cFh5x/cRjQLP2pK3RSzo7sJhPqEJtw
         4UiZpBOTGsG0uHHqJRckQttu/23BM30/0BYTV5LFvW8ji5jjzOi0JYgdYeCuHakWUU1P
         rd6J4uvGlDFfaPtsVRnOTXWkXSg1zkZDhZUY3d3pq5BxBclLvmpA0lDPUZK8fvrFk7fY
         S1DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798019820; x=1798624620;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UMJIXRSHxgvLTWoQq7pq0iU7goHK5ZcngfrBGuVEje4=;
        b=Zs4BvuBy+M0JRoogP9MFj/vlRA0yensk6WCn/h2zPSn/6ivmEKk7rifb8rXUsxo8sw
         RIEkiih2mgAjJMFcE7y0kNbFpLbQ94y5X1azATF9c5bCNne9mGOMChRVb4X+4WSXEQLA
         0yiCDO/EKMXQ/2EsybfF83zivQSvhqHXE5xwh/SQjbVIUxHon6zyKOjWhUh2CKVNGWW5
         4KhgwxIli9um4t+RJTv9ARjAVqOTl0sKxY3oxU24yUVj6Axb5/acAbRhBAtDeHnohFM8
         skpIPkp6lmPcaBpOyRmMbSN38o5kTGNU8NfMCj6sWfYEiO1qCkdgwW/hU7WT68nYwMKJ
         JWPg==
X-Forwarded-Encrypted: i=1; AL+hErFuLTsJoVEIBAa3rt3j+Ykno4vEnFTVZfvPtsDhUvdgYTq4YwcgCZAQ8Hr4kcZLF3kBKIBYhsDaCKSke24=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAYEx6B/FyzhZGh5ZA4DdRoZYb+mFgj5bhpcqMzOKRmJoK5VJt
	pHG4gMeL8QlBfLpJjilNW++R1SlpgSlYbwt+OT/QBE6zb2Nlz9b6zPiQ
X-Gm-Gg: AZFdTZfLhQnxqIcijxmF8eS5VHmlwrnpyXozTeTW/f6ja3v0M56Fi+QhhDDRYYpl619
	df57bTyG+d04PX+A4FtPujRaxtX18vSaHKzTtT50MMfQrVDn4EDLVHzqR5Lz0dYAEgZJ11eqCjl
	nCycVwpU8wUXAotaYPkli5M6P0peQ80lKQFJDH7CsAg/9MhLkmlMZ9ngTfLp+msCVdQEW2/5IWW
	mDj2DdLuImiLnJdOJSUO8qXsXPRlFn3Ke6ISPAFFLf7kNU5tjtBnsjSNAZLpUuioCjUiedWlriV
	Wbtj7hh1VTB77UIxCoxSjURptC2nnlrp2RQsZSF9ZNrr8cNle1Mo36mGsPFCrkMtgAomd/vAVfp
	7/Fj2QusXCf0MxjOOLayObgUiCYQCHVVg6z+w8TurIb4vQ/sp4PquMskHvkdGOmyiG4nZUKxadJ
	mxeif64audpC+a0YF6wmVueOG8VB2UPof3UKsSCoDSmH7E1sa1W5LXgbllkwpugBt8crxFwfIrS
	y+OdvsSryTUNyixcZfLvMk368WRPC54wU880qqI4fT6qilQc8XCekUmCRg7q3KEnwEQAeSYYooF
	oahPEbMO+1lYy2wGjgLV2yXdn0trGiV9c2i2Gqzo8yWkG0Z7k4RVCFgrjxSyWHkp
X-Received: by 2002:a05:6a00:f97:b0:8e0:89a7:201e with SMTP id d2e1a72fcca58-8f274e29aa7mr4298827b3a.52.1798019820442;
        Wed, 23 Dec 2026 01:57:00 -0800 (PST)
Received: from buffalo-ssd.taila54753.ts.net ([2a09:bac1:3b00:a18::2ff:51])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm10315005b3a.5.2026.12.23.01.56.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 01:57:00 -0800 (PST)
From: Akari Tsuyukusa <akkun11.open@gmail.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>,
	Chuanhong Guo <gch981213@gmail.com>,
	linux-watchdog@vger.kernel.org (open list:WATCHDOG DEVICE DRIVERS),
	devicetree@vger.kernel.org (open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS),
	linux-kernel@vger.kernel.org (open list:ARM/Mediatek SoC support),
	linux-arm-kernel@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	linux-mediatek@lists.infradead.org (moderated list:ARM/Mediatek SoC support),
	Akari Tsuyukusa <akkun11.open@gmail.com>
Subject: [PATCH 2/2] arm: dts: mediatek: mt7629: Drop MT6589 wdt fallback and add reset-cells
Date: Wed, 23 Dec 2026 18:55:29 +0900
Message-ID: <20261223095529.953352-3-akkun11.open@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261223095529.953352-1-akkun11.open@gmail.com>
References: <20261223095529.953352-1-akkun11.open@gmail.com>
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

MT7629's TOPRGU reset configuration does not match that of MT6589.
Remove the deprecated MT6589 fallback for MT7629 and add reset-cells to
to expose the TOPRGU reset controller.

Signed-off-by: Akari Tsuyukusa <akkun11.open@gmail.com>
---
 arch/arm/boot/dts/mediatek/mt7629.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/mediatek/mt7629.dtsi b/arch/arm/boot/dts/mediatek/mt7629.dtsi
index acab0883a3bb..6ec10a295f0c 100644
--- a/arch/arm/boot/dts/mediatek/mt7629.dtsi
+++ b/arch/arm/boot/dts/mediatek/mt7629.dtsi
@@ -141,9 +141,9 @@ topckgen: syscon@10210000 {
 		};
 
 		watchdog: watchdog@10212000 {
-			compatible = "mediatek,mt7629-wdt",
-				     "mediatek,mt6589-wdt";
+			compatible = "mediatek,mt7629-wdt";
 			reg = <0x10212000 0x100>;
+			#reset-cells = <1>;
 		};
 
 		pio: pinctrl@10217000 {
-- 
2.56.1

