Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079283;
	b=hd6qy2McEE4yqj0gMAxPA5a0521QxP1HZerkOnGF+w5xh4O4v/6hnLJw4m2SVR+ZOd3q
	 K2zvyOIY+xmIFxJBGBeZ0VZI20tOn3hHacldXkz5H1VyEtklhz+Cju5p18LofGIiDx92n
	 hlsRGpFGQITgKkq4LgRiY9QNeoGTjlcewjxr5UHoyLfqVebQ664TEO5Pje9aul76+JMxz
	 vPd+KF9DHukbzuUuvLOUAzY2X4TTkAhbeUl2oV70QOP9vviqEAWvglB0QheMADTlBFysI
	 f1xsOK5Aazn+93hfzAvGBvGeTyrG/I2OeD+g2sJCkEDy9kNjcafxfy+e6qLrnwvYdWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079283;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=dgYZTpK0NPev4AhLy/Qup1KP4ovTvumfsEHq3Cu8b0Q=;
	b=1V7fnNQ/xFd/0DWBxfXeQRSXc7kGajx/T0LRZWzLkxp1h9RedDzg1IxIHlI9jbXoAWA0
	 BF6b6g5SHhk5EHWItuNhshVtOXPCqA4WUDiwbz+WFVi2UMhElCmdoIKht2/B0NTfWd4UO
	 Fy34MBepItLTN/gtKMr6CzeGyv53/UW2+S8ZxwKklwwQune3FFYlKwnOhMYlgh790A8kT
	 YE+RcIey95sz0S8C0ZG7u0kKdO2Hv7MLDiFhpFplmJQ8+jFBfFzy8RpvfQZjV7Gw5uEqL
	 uzXThOvd3/Yu3RF+M1rkRrmM6YFGHhbXtQdkkG4JSl88keMgccMAvtFLby+ph9AdCdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NwA25LpR;
	arc=none smtp.remote-ip=74.125.82.198
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8141D606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8141D606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NwA25LpR
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-386c3309469so8372583eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079283; x=1796684083; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dgYZTpK0NPev4AhLy/Qup1KP4ovTvumfsEHq3Cu8b0Q=;
        b=NwA25LpRSPjNGotC0H3kdBvRaSV9bB5xsFiqL1rGjbNYH1rh9AIH55YGufdvvWJQ3I
         Vst/5TOPwWuCTMar3pOTwSR3S2jL2z14zuZidcVPYq4lIlR1Pikxcxvo8v7KzU7IxmnC
         uuS41JUUVGjuhibG1qvc/GtJUrjzntlGw06eOONwO9LUw6nvP4aSmxI1E8nVaBMkXneT
         vIVkrCgnas+eChcsNM4fa9Q/AQLus6tFwsjZJu2zzwkbnBb9+fYg4UEEppfYe50HYbmT
         unWNQ/S/8aHqXEcZ/ovY28qxFQqr63DJRc8BavYURDCWVhRx3peCFYNpDMjh8ncQAw/u
         nBxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079283; x=1796684083;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dgYZTpK0NPev4AhLy/Qup1KP4ovTvumfsEHq3Cu8b0Q=;
        b=YMRbHUqzWjHsYRM4/3rUX15/XBbzyCvv4B+k+skbcPJxesW0hb6Hw8QxNb/1IRLADk
         ldneKm9UhlXcivXg9XhbMqhfZYcFLt+HOsMs0f3rVUoP0ozyGifU56A+5z2OllfYh52K
         iHitu0dnudSccJWX/xvJ40uMk62T/p18W6g764QipqfLbE/4lcRpcASOUf8xoBCivozG
         KO7ix6Ehm1wsVQjCoyYmZXNkAxlDkfvrn+SKdbWkfhVOHYTVPZKqYGrBgUNt6iR9doZi
         8t1glj0KK03btkOWFLK/bo9MFs/W1rcQnMM8yUNVeT7MhUcqS1q/0XXgzdk4Q4hykZBF
         agSw==
X-Forwarded-Encrypted: i=1; AL+hErEmHQ+ety+0Qb6/MMFF8tFtgb9h81f4+lqKcJkGIRmc29vXL5c+UX1F2+7ZZTHsL8vLGnZUpNbSIUHBags=@vger.kernel.org
X-Gm-Message-State: APuU4Z835nHwtpOWe1w04lLCTs9zQoFzXB0xBLqM5ME87ZVUeL/0LWi0
	m7p7l3f/B4ToArQgwTPHI9ff5yeSrFhecefoOPba8RB+Oj3asv0bBDMSe2BPaRgjzc6YZPDnVYT
	FmerXGG1Ivg==
X-Received: from dycui28.prod.google.com ([2002:a05:693c:601c:b0:384:8179:4ea5])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:de44:b0:375:c5e1:931d
 with SMTP id 5a478bee46e88-3857073ebabmr34356241eec.25.1796079282216; Mon, 30
 Nov 2026 14:54:42 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:21 -0800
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
Message-ID: <20261130225428.99361-6-irogers@google.com>
Subject: [PATCH 05/10] phy: google: usb: Set .owner = THIS_MODULE
From: Ian Rogers <irogers@google.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Peter Griffin <peter.griffin@linaro.org>, 
	"=?UTF-8?q?Andr=C3=A9=20Draszik?=" <andre.draszik@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Roy Luo <royluo@google.com>, Joy Chakraborty <joychakr@google.com>, 
	Naveen Kumar <mnkumar@google.com>, RD Babiera <rdbabiera@google.com>, 
	Neill Kapron <nkapron@google.com>, linux-arm-kernel@lists.infradead.org, 
	linux-samsung-soc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
the PHY provider module while the PHY is in use, and of_phy_put() calls
module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
phy_create() cannot populate ops->owner at runtime, and
try_module_get(NULL) returns true without incrementing the module
reference count.

Set .owner = THIS_MODULE in google_usb2_phy_ops and google_usb3_phy_ops,
found with Clang's require_explicit_initialization attribute.

Fixes: cbce66669c82 ("phy: Add Google Tensor SoC USB PHY driver")
Fixes: 8c2b331e6327 ("phy: Add USB3 PHY support to Google Tensor SoC USB PHY driver")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/phy/phy-google-usb.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/phy/phy-google-usb.c b/drivers/phy/phy-google-usb.c
index 2acdb2b0e534..b820b1e34ad9 100644
--- a/drivers/phy/phy-google-usb.c
+++ b/drivers/phy/phy-google-usb.c
@@ -348,6 +348,7 @@ static int google_usb2_phy_exit(struct phy *_phy)
 static const struct phy_ops google_usb2_phy_ops = {
 	.init		= google_usb2_phy_init,
 	.exit		= google_usb2_phy_exit,
+	.owner		= THIS_MODULE,
 };
 
 static int google_usb3_phy_init(struct phy *_phy)
@@ -470,6 +471,7 @@ static const struct phy_ops google_usb3_phy_ops = {
 	.init		= google_usb3_phy_init,
 	.exit		= google_usb3_phy_exit,
 	.power_on	= google_usb3_phy_power_on,
+	.owner		= THIS_MODULE,
 };
 
 static struct phy *google_usb_phy_xlate(struct device *dev,
-- 
2.56.1.839.g22a8290db9-goog

