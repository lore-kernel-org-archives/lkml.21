Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798669882;
	b=dI2qIk+jod1xWyMV2/1fyyAXbQQ81pjz2qPmb+U/PNAuuzaTAs1NsIFw+48cGcvfAS+p
	 JZue+jn6DqBHN+KJr8XtBI6KIBmJqG4IUolcyStdHV1hMnUPasxfZ1fR6HiQpKZ+3eF8T
	 LB02JsE++Z2kEEMrBUAfjsqkUgvmURfzxnI9vStLCRaJCx4v6kld0y3dJPILK0Nq6b3lO
	 OIZ5j4Qzqi8TX4/A4M/vSSEmGf4inmaMGxpoS6tIT0KAk7nyv2xnf1yl6zZI5wb276FA5
	 jID1z2mYtEI/E8SOnWDY56h0cRto2NbWfkFruc5bAD9XPqWcvqQJCtqSiv4amtXfrKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798669882;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=m08tK2zVrcRR+LLeiy0vBj3MlX4fChOXk3FVLx2XaaI=;
	b=EeSBIvWedeXcIk/YHdFVsxMe+M3R6e6ID+gHEJ2pyWlLnxQx+oicAscyjw1tZvDsNOfW
	 PRt5jUMX9c0bQwosmWyXdyLfwyruiFdrBAya7co7xz8/N7r/P0p2idbq3dHeyjSmI+ZN0
	 HiVNKXwV4L0RXIQRUONmzD6Y3yIjr6B7FiAoFvBmCy9+Pfs4hAqMVPeH9XTNBzvwNI+O3
	 qvfZX32+e5tp622CzOB9mmFTEARLp0k/EcJsWXd1+ibGBSbmUF7OEydSecDY0rVy6FLJJ
	 A3OvVDJ/8WwTABQWBXuEGKy7Z2RnbKFXRF2NpnbJT/tR7gZZrLJr0XROenfjpRhVWPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Lk2Tb39C;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3B3E60A2620
	for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 22:31:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3B3E60A2620
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=Lk2Tb39C
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4f16f23042fso1715333f8f.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 14:31:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1798669880; x=1799274680; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m08tK2zVrcRR+LLeiy0vBj3MlX4fChOXk3FVLx2XaaI=;
        b=Lk2Tb39C5ouVuiWoTeeJtEXxlb8li0RgcgyaBQTisxj2ybMfNzzIMKc4DQO+JKkilo
         VSQyPU+tB5Vas7e6kiRQ6qIbzXiv3wnX8M7orTdOUvSSCmwiR527sEuagHfxquIuu/7w
         6i+emRy3aTjWYhq70hWi+ql1jneA6db9Bm3KA9OvL6+OrxBv3t1WYmjEyph6GZVGiGaT
         g2kJSw8r+cr887HIv3MMA2EdQdK3RvNIfGqiptMg4FNWu6BAkTV+gozOVNfq0M7F7ghR
         NS6QLlnja4yeNRvhnvpkOB0zY4xQus/a8gOk1waDcNbyMt+bl0oqWKt3qhFVOxjYtyu+
         m2SQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798669880; x=1799274680;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m08tK2zVrcRR+LLeiy0vBj3MlX4fChOXk3FVLx2XaaI=;
        b=b4G+UDI+YzotirDfX/Vfs6ivHQZaPstS4ZzYt+uxZEee1OTjykJDQSV8/KjRiGvowi
         1d6xMXn5nlXdr5BDjILIHGdtrUXDMfxiBAu4DCl8FN1BylM9H3tyi9a/VkR/Wc5hXpQC
         9Ur0h4MW23dwBGeQXbmpps1GGOJMlHXADjrI3Ddirhukm4gdIBeQ5c3DjTZdal4W/pVa
         w3Isyy0IVUdSEoPWfmEgxoLzU8t7LERZ00NG1CCdJkhlIy/5DK91fgs7igK6JRBqF6mZ
         6wp0aq69TMrbfzPjtMO6pdTyzLqxB8QivivoiTk6Ukc1c+0dcCezchMJer6dLOM8R/2C
         RB7g==
X-Forwarded-Encrypted: i=1; AL+hErHA8ZL+M1luA1ugHu+Mh4AtExM1duImaE13PISEGTu+7EzqkBClPieU5OkIdUfKyVLrOEpn0w7aLv2sNN8=@vger.kernel.org
X-Gm-Message-State: AB4q+uEGHEfpaShnw6U5qXPGfqZ14ADYNcik/iQGiX8MN5/wAw89fVtq
	rHmzzSTdhSeKpT/h6wM5qJmj1916S3/9zhjq4QkBEPmAVtWP4WVqNQoXvqSuaW9lLqY=
X-Gm-Gg: AZFdTZe9XEHxZroo8iP193DA/xt61VdVSqfuCN9k9kXb/oBVD72Jg2qWPe0kl+u3qUo
	KHDcHLhiySUhN+6x9J8sIm5DwgKmgGRaFn0tk9QQwXDYYCmVtfqiILIz4/fp5tYjiXfVj69Vgu5
	010GDZtdAFGEUPuKG8DO6nDwxsE350H0RSA2lBNpZgz2LBTMtUSWYcL5iOzlXbz6+5V7IWuvI35
	CmFXlLwerZlP+Q4WJg1IopE0DVGxwSFTVATuaeNV8QZvoyGW2Wbj5e3WEkoeUvMYd3EaVZU0HA5
	y+tRp8e6OYlcZ0nqSzF46zgkV+qz5yCjU0tO5HoSZCrPesdSMBSswqh1TRd9xd69dmu7SkSHMbA
	qADb5wJZMaPjcKYf0aRrw9/dhsN9lAwJOygDySzxu+KfwT2F/CZ/kR6sKANd6NKy6EL0kzDabvQ
	V69boXqhuPXkw/G5xqBvtML/krpgdGdaY46GCehgkV8+XnP91+JVwAy44EeJDo/GLtVNsDMTzLJ
	72EarjJaaS37CuQo0CVe8kOb7aet4plMMot7EaYlu1gCBQ9dcPPU9/MVtr3smIc5RIgpMIO0ktb
	Ro/FgruKJB5RbQzFt2tCKbBj8Snfn+THhWmjc+1KAtp5ksf8b2j68vb7LAB8FZT0QWFbbQ==
X-Received: by 2002:a5d:5d82:0:b0:4ef:9595:62bb with SMTP id ffacd0b85a97d-4f00def14f7mr46356051f8f.32.1798669880316;
        Wed, 30 Dec 2026 14:31:20 -0800 (PST)
Received: from localhost (82-67-6-57.subs.proxad.net. [82.67.6.57])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff6109d84sm56762549f8f.48.2026.12.30.14.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 14:31:19 -0800 (PST)
From: Jerome Brunet <jbrunet@baylibre.com>
Date: Wed, 30 Dec 2026 23:30:50 +0100
Subject: [PATCH v2 15/15] clk: warn when a child keeps its unregistered
 parent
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
Message-Id: <20261230-clk-ccf-range-fixups-v2-15-bfa55375deb0@baylibre.com>
References: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
In-Reply-To: <20261230-clk-ccf-range-fixups-v2-0-bfa55375deb0@baylibre.com>
To: Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 James Hogan <jhogan@kernel.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>, Ulf Hansson <ulfh@kernel.org>, 
 Sergio Paracuellos <sergio.paracuellos@gmail.com>, 
 Heiko Stuebner <heiko@sntech.de>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Kevin Hilman <khilman@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Kishon Vijay Abraham I <kishon@kernel.org>, 
 Linus Walleij <linusw@kernel.org>, Tomeu Vizoso <tomeu@tomeuvizoso.net>, 
 Tero Kristo <t-kristo@ti.com>, Russell King <linux@armlinux.org.uk>, 
 Chanwoo Choi <cw00.choi@samsung.com>, Jian Hu <jian.hu@amlogic.com>, 
 Yu Tu <yu.tu@amlogic.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-amlogic@lists.infradead.org, 
 linux-doc@vger.kernel.org, Jerome Brunet <jbrunet@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1033; i=jbrunet@baylibre.com;
 h=from:subject:message-id; bh=UspSywDX+cfRLGEQlM+eNjln4odrP6oXjcoImTUDV5E=;
 b=owGbwMvMwCW2VtK+WnvWU3HG02pJDNmmbVITt8erqScvjN0o/40jc/mPJ/+3HAuKNMps/Paln
 +XQ26w3HaUsDGJcDLJiiiw13NXi7yS1vsyarnMbZg4rE8gQBi5OAZiImD4jw0U14c+X6sKe9sVy
 F911ehO0IOXntYIgyzkHJZkPnRDT28PIMKVpy+2JiVHPNdcdkpz0je+x2FINq75u6wMn3N6bmy9
 4wwcA
X-Developer-Key: i=jbrunet@baylibre.com; a=openpgp;
 fpr=F29F26CF27BAE1A9719AE6BDC3C92AAF3E60AED9

clk_unregister() moves the children of the clock to the orphan list with
clk_core_set_parent_nolock(). This can fail, for example when the child is
protected, and the error is ignored. The child then keeps a pointer to a
parent that is about to be freed.

Give a warning when this happens.

Signed-off-by: Jerome Brunet <jbrunet@baylibre.com>
---
 drivers/clk/clk.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/clk.c b/drivers/clk/clk.c
index 032de2731408..c5e4be1f8910 100644
--- a/drivers/clk/clk.c
+++ b/drivers/clk/clk.c
@@ -4780,7 +4780,9 @@ void clk_unregister(struct clk *clk)
 		/* Reparent all children to the orphan list. */
 		hlist_for_each_entry_safe(child, t, &clk->core->children,
 					  child_node)
-			clk_core_set_parent_nolock(child, NULL);
+			if (clk_core_set_parent_nolock(child, NULL))
+				pr_warn("%s: %s still has %s as parent\n",
+					__func__, child->name, clk->core->name);
 	}
 
 	clk_core_evict_parent_cache(clk->core);

-- 
2.53.0

