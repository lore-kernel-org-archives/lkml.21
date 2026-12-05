Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796491385;
	b=sxaqq6pY6hyGvaNDW8bSzD8yTvoVRFK8sm8YcKH5DPe2wQK+jOOAMAk8/5BrZi0gn/VA
	 05kdrw9q472wJEpPFtmuuMz1OF5oEKAs3rGOcr7shFDwJm3zl9UC6Hogc6g8Ym9pdbGZA
	 CkdCXSCiX5/Kuue1Q9Rz51Hu2EMgr+wh3XS3tQf5te6dzRSc3Puxa2b/LpP7nsslfbky8
	 xVDbOsiw3hGAovpkK7c4Uj9Rl54CyTqHJouKbJ/C5L3uyVfFBGIgdYdc+uyQnQ9wCQNQY
	 yxAMTvDgwxwGYgl7rkscConN3LbXhQPXYcLhztoZeniAD3COAsyZqld2ZWin2kuG3pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796491385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i1f/eqiapC6FaCxlbIXAinhVFtSF8bCaT9ztiEnhz+s=;
	b=MUgtZT4n/kRy5bN6BoLZZm7hy1P1Fj6ssHNcPwkEQqJWLr6h7Ss1LbXjh6rfrFgy5Ub6
	 hsHUYdY6+Ad7dydVvSQwIwvfVCXIRoEHqEtkD4T3f28zXXPctw1hsUEG3chdlMM54zhgS
	 VL2KmXLG9z66Hkf3TmpuV1qhVBdLyKycXOp6E4ardvacy/vemfbxRTCMk43rUD81N3ZJj
	 dsDhJtwFWZNj4oeTFiHNj8wKXLck/gdSIKPXuA1M5uuupZmLSjjSEf7EQU/nivbo0RPwh
	 kiYkV1e3r4Up4avTeOQ1O9IZnhMoku5171wo7Rjk4FjbVS3O5KtcKUoHxqHyXpNI/gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x03hqSsE;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEE3E606A334
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 17:23:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EEE3E606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x03hqSsE
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f0426a65e0so11901005ad.3
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 09:23:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796491384; x=1797096184; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i1f/eqiapC6FaCxlbIXAinhVFtSF8bCaT9ztiEnhz+s=;
        b=x03hqSsE7oyO4/GIW5ZzsUNga2PMcdFxEauoiaCTV/7kjB0Zteu8PPfUEt8J8jXVBU
         Dzgwzu+KexBG/CYoQSWGDS1FoEr1rZAdaC9E/iMaUEcQNu/WQjHYzqfd12bk9jaZVu1I
         hjwQmTY6lJBoaMCxksF30WNZZ9kq0vwMTeAjVf7kgoXtpGWqqMYcc3IgN1ouY55yDsud
         v+eJV1+BcVO63IMqzhcpQpsA2XL8cUNE0Lsj2FQo4CQtnARccZ0nJc8y4SJ+MCGCECuo
         0q20eihMEzjVgU7YiwPYpV/oXb3z7JEMHV5sHEPeurSa1WOF71GWnHJgtIQiyEV06JXx
         wZXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796491384; x=1797096184;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i1f/eqiapC6FaCxlbIXAinhVFtSF8bCaT9ztiEnhz+s=;
        b=p4uxjWYybZPjdSqeew/hYIFkbG+2d1JFaJXhIaBBTbBNjVKEYcznEKCNqTOHLfp/Vc
         u/7UnDzaD95+M2REq8Lkvtt5z3yp87KgHfBYU1WM8kziLV4MtUhH700tR3wes1cRfjoB
         RU414zByyP6Oz0BI+fd+/oIFDzfkQsmUK5jXVKLEFTng9qALcipXC95sCYDG5ILK1MmB
         QySuV3l2amk1pslL1KCnEs1LSUpVo2X+FO9To1gqtxK7rFzgkgAQAX64JxEGuVPFY6zf
         N0MTldRzkkSSE6Is82elgni92fPaqjxDqqKJusql9/CbTvtQkQhYrayuRoTpd/PZnIlB
         QUEA==
X-Forwarded-Encrypted: i=1; AL+hErFOuu1II0wjeEgZP3IMR22ekj1aL0DZW29PaIKwAkalUqtrNA9faNwIeS3MvD6WApvLE9j6gkr36mc7tE4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGh4SV4nzGiUIqw/nWS1BtW6f3pHYpDoq+qDPdH+HDBbN27u4cD
	aL5ODRq5K1GwwARpNSRJKThXjL5I9oB/RXy6sVSl0o0KwGgs3njtC6Sz
X-Gm-Gg: AZFdTZdRVLmiG2iVhCqKejlIFM9eGHq16D6a0C5/cKuo5GRFOeIwciR370Lg8PPrKA8
	AwXK8Z6ih6g78zdGjmWcsCIN1wOXvQKCIOjdoLKlCsK9W175eqkiM7Tv0EDPqxZcM8/0q38fet/
	i1Z65qKQxHZ2aO8L+WnmdWWQSKc8Tl73nRGYOgeZmZ/nzt+EPPVM86P8f5tHZWlItMnEZVwlvUB
	vhMlT3zmY3Xz8MKKIMYiWW0v53UTWmfdMkBcDd+pBbH107zXRZ1lU/9rGdoxjFtf5vdFbLqxrh1
	hoj6IpONFPqxA62RW2xFtAXhnjNdbtsYVcMXY0yn+AokHmUqQpk64YtDiRcSDmQH2bnTkdDIIU9
	CnlLyLNQptlDaXRB/h6Mj08bm6zh/Wl3mkneuI1Tt4URgprUlrLgBufW0n2XaAwxr/hbru6Yj6W
	CxYdqMwmKIdqUllw5Uq8tQasUugqo2gHwc6a/sBLq1Ah+RZyaaHGqLkeTxwPEz2c/5QcUnUtwIu
	0o34cKxDNgR43CN0+QHcBTMq9M2cMFUnq27/APxZaDi801VY8LVrZC5iITBSA7OAMmASNGYRC2G
	2Et00ddlnyrogucKTBjg0XKdOJJzNr+Nmx+QJIdBOALiWoEFff05GtFUv50gmqJEewehh73E2fr
	XlUtjrqZfoYiSxxaL6/ogK92bzb2ktGCycfNwqlOGToDZ
X-Received: by 2002:a17:90b:4d8a:b0:3b5:cf2c:bec with SMTP id 98e67ed59e1d1-3b5e0639774mr3296345a91.44.1796491384317;
        Sat, 05 Dec 2026 09:23:04 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:f48e:f199:3436:a1e6])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c73287eesm14863602a91.0.2026.12.05.09.22.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 09:23:04 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Felix Fietkau <nbd@nbd.name>,
	Lorenzo Bianconi <lorenzo@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Russell King <linux@armlinux.org.uk>
Cc: netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	Gleb Pesin <dormancygrace@gmail.com>,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH net-next 09/13] net: ethernet: mtk_eth_soc: allow building for RT5350
Date: Sun,  6 Dec 2026 01:21:48 +0800
Message-ID: <20261205172152.3142989-10-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205172152.3142989-1-hjf3108@gmail.com>
References: <20261205172152.3142989-1-hjf3108@gmail.com>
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

The driver supports the RT5350 frame engine through ralink,rt5350-eth,
but NET_VENDOR_MEDIATEK can't be enabled for RT5350, which is under
SOC_RT305X, so the support is only reachable on MT7628.

Allow SOC_RT305X.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 drivers/net/ethernet/mediatek/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/mediatek/Kconfig b/drivers/net/ethernet/mediatek/Kconfig
index 0f9fd3659b..15a6468c57 100644
--- a/drivers/net/ethernet/mediatek/Kconfig
+++ b/drivers/net/ethernet/mediatek/Kconfig
@@ -2,7 +2,7 @@
 config NET_VENDOR_MEDIATEK
 	bool "MediaTek devices"
 	depends on ARCH_MEDIATEK || ARCH_AIROHA || SOC_MT7621 || SOC_MT7620 || \
-		   SOC_RT3883 || COMPILE_TEST
+		   SOC_RT3883 || SOC_RT305X || COMPILE_TEST
 	help
 	  If you have a Mediatek SoC with ethernet, say Y.
 
-- 
2.53.0

