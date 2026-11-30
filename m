Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079282;
	b=t9/Gk45tjZ0I4J6XCIPNivw0WzFa69n6vziZ0Tp0lMUknKWBpAf005nBnSySWwOiW2Yu
	 KK8eRr5Xlx3ASs8gfWehlKXeTkxZyzdQgJBCkmk0mTrLy+93DtG2FD0hZGd6T+ZGZ2mwa
	 bN+5MLydpo8pSK8+MwGFBegjEmVifR9QqcIgzo1yLR1fdOxrtCIqHRcczmw5478j+CrZw
	 MdnId0Nxy5AHjjxB+2t+fZ8dtPS9F82y3LvDVo6T/a1wi8yXjczmMUnZlJZBJ5t4KXRMt
	 VU4ZXpabVBZaWse/9/SVjVNTwFIp3M2ZNssHN2R5jvZDcA/FFwZhkQeFP8YQUhcwKfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079282;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=Ogc6P0j6zaRTvkIwr3TuFwaqxUQcMZNhrzAwa06dyNA=;
	b=oD8SNWngntwxT05LUNMkWIsxSvwFI1gpp8qKgO+7m/NiC9Zg/K2UHbxnvw0hQkuDFbCj
	 Awq9IUlwXUv8XVwsJ16CmdhnZz3Mej99Rd6WX2Abv2jRG55kSBoNdFTeaT3reiTHZBubL
	 D3RtBCK+s32SRpmW6YkNj3BstZlqZ9kcuW6nDm3UxAsXyWPX8CSa/39U0I8KikMuHi4Dy
	 mbxGTOG2kiW5SkY27GqU6G0tisTr7gSx+E83A8u8TWKQoL7oKbjmKT2IyZD9t8tKVce9j
	 utin9QDC3dsvVmr6B6p/l8PySYXkJtttFXi6/+4A8zt14N8vWxoAYmrx3+qp+Emj5jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tn6lQ7BJ;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E5BD606A32D
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:54:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E5BD606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Tn6lQ7BJ
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386a65fca25so10593635eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079280; x=1796684080; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ogc6P0j6zaRTvkIwr3TuFwaqxUQcMZNhrzAwa06dyNA=;
        b=Tn6lQ7BJnT9ejAhjj1aHMWrRkGZGHo+o8JR/mFfm9Jtb2Zg9YpP3xn3tTMOmC98eA6
         mTTpQwu2p8VkpVp89dEX2A2zI95HB+XZNq4MaFUX0EJ++nG4V5ahBY4fsEIttHPtwRz0
         ro7c/Y3nm3VAik+Sr8eSyJF8OG98TcH4pTRM3roawiXuzglXSs4cT4gA+IGtfcydQ4lb
         D8hqesMgCVnfZL8H2vuHuivQdqvOsAVO5uxlXmTqwZOHxtKRBny2+yUFSJ+86Ijk3Oum
         ckn7BuYholRCOLUHevr/edFuzs7bpjWAJMLimUr7AWZP4bbSwsc1nlEo0zjYjaBq86b2
         2wbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079280; x=1796684080;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ogc6P0j6zaRTvkIwr3TuFwaqxUQcMZNhrzAwa06dyNA=;
        b=dkNeVdfov9RJ15wex0/rXbe6P30gKqiJeYo2vlDfclOxm/cpqc4ShLIgYhXXWVAq0j
         2c/iv4CF0tmIMTgzE3N+L2a2RxTpYFQib4+B04lhIRJnmVNUqMUuFmZXVe/xmlxdilJq
         rCTW4arpjWr/m2Lghn3mp31DwmDGbbYhRv1ENfahwba7lJWl5tDwb1G9noVZ8ySqNBRz
         eFTpPtGjsRXDSuUUWXmFLD8kmmY3kL9MoFZrQ9SbTHoyBhxWxlxBCB05fB8za7M5DKhf
         2Tzgn72BT2C26Oimq8gPMl8oKM35C8iR+KP+LoaMcz0pUAfIzl80t+KAHPrHgHQye6yK
         tVWg==
X-Forwarded-Encrypted: i=1; AL+hErGqpSthM3qtkbmUCcxYqsDQGi/696n/aBOPoBFeh+jZ9YxYv6bi2h6/SHYOz9VfK+zdznvoFMsuJ4oM1u0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9yr6pip0l3K6yQaBFjDZYjF5XNiJt3ifPx2n7/MSF14NMRNJaB
	bghtC3GFJHgLoKWnveaQT8a2nicMddgH13RaIpZhegOpFD7y/1Hv9862HcLC72o0sd21lVUcdyf
	UlLGW1hxNUA==
X-Received: from dybkz3.prod.google.com ([2002:a05:7301:1a03:b0:358:2c8e:30e3])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:880e:20b0:386:b26b:d67a
 with SMTP id 5a478bee46e88-386b26be80fmr24697614eec.12.1796079280113; Mon, 30
 Nov 2026 14:54:40 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:20 -0800
In-Reply-To: <20261130225428.99361-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130225428.99361-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225428.99361-5-irogers@google.com>
Subject: [PATCH 04/10] phy: eyeq5-eth: Set .owner = THIS_MODULE
From: Ian Rogers <irogers@google.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
	"=?UTF-8?q?Beno=C3=AEt=20Monin?=" <benoit.monin@bootlin.com>, Gregory CLEMENT <gregory.clement@bootlin.com>, 
	"=?UTF-8?q?Th=C3=A9o=20Lebrun?=" <theo.lebrun@bootlin.com>, Vladimir Oltean <olteanv@gmail.com>, 
	Luca Ceresoli <luca.ceresoli@bootlin.com>, linux-mips@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
the PHY provider module while the PHY is in use, and of_phy_put() calls
module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
phy_create() cannot populate ops->owner at runtime, and
try_module_get(NULL) returns true without incrementing the module
reference count.

Set .owner = THIS_MODULE in eq5_phy_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: b6e33443876d ("phy: Add driver for EyeQ5 Ethernet PHY wrapper")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/phy/phy-eyeq5-eth.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/phy-eyeq5-eth.c b/drivers/phy/phy-eyeq5-eth.c
index fae147268f5f..69c428a867c8 100644
--- a/drivers/phy/phy-eyeq5-eth.c
+++ b/drivers/phy/phy-eyeq5-eth.c
@@ -182,6 +182,7 @@ static const struct phy_ops eq5_phy_ops = {
 	.power_off	= eq5_phy_power_off,
 	.set_mode	= eq5_phy_set_mode,
 	.validate	= eq5_phy_validate,
+	.owner		= THIS_MODULE,
 };
 
 static struct phy *eq5_phy_xlate(struct device *dev,
-- 
2.56.1.839.g22a8290db9-goog

