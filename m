Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156276;
	b=kaggUg3+UZ0XqMoWF6n0lod+X7Ptfzca0n9UfW/GCYqQCrqWvdCxW4GykXHFrkujCy3o
	 xvViVQ/E4UrXP0D+zviyAnSNI1xO/3eBb2G800EZXoLrQBCPAg5Xk3E4aeP7djqd8O9J1
	 KF6ECH3DuLVSD0p8bRJb/dhCmTJeS2rCkIcFU9ZJCgYw0CKAjc3WRMkIawXW88Ju9cXQR
	 5F/2HtLled19+LxvhMmE31bE2K8bx1FBHi52kzbot7H1rf/hztiIJIw6JQTr86j4QmIr3
	 WMokntdrA+5p+Kyv+jdRA7CtHzUXJmFBgu7wjAf7cUAGYScjpPa1JP63/70dSyVAffQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156276;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=g2sQ2Wm8A2FYTNE4lFSgE7wT/WUZMC7czp4JwlBS9/k=;
	b=dn7QujgepJQ8xDWbSMsWTZ9YcO28Clq62hsdTMZZn6X8SareFUnwrkI92d25r1faHK+l
	 U7L31JkcvzEIRYqhjsY91eU4QftCbWEBMfRpCVMZ1GSe4YjNf/yMMh+GKxUHT8bqUEBVr
	 HhFG1r4pFbR30kUu+KcfQP6jFkSujxGu0wz9ZGA8OchzzKGHdGiSErONIw+RfAlAiSigD
	 c7WewGMFuZtD4xlH6r/NYOqfB++1DSw4+TFhmNvL7Gnc94C70nNzHwWcldey/jY/Udvab
	 69DNDSJ2O+I1H+eD0Nz9q6o8msNMV7ACBv2MJR4VRvoI6HTpvOj97TCpeqI31eqEnmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE80E60A381F
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:04:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE80E60A381F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bc36c77d2cso5764715e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:04:35 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156274; x=1797761074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g2sQ2Wm8A2FYTNE4lFSgE7wT/WUZMC7czp4JwlBS9/k=;
        b=QoeSyTjE4jpvS7kD2rdJaMzs+AwjxIyK3v54GotiwK5X5UVIjUilXNG2mW+XH/PosW
         +VhS96tsyotN5Dap5GlxldZTPYX1x68IkagciU9L5ZvTPjmYfbDoptMlwvYgTtdkloZG
         lRSCNhEPbI+iiuzRQz5sFDYp2AJ9/GeASTb8Y2YnwcIOV0l0avqsKvJFitQ+2XN7FkXW
         zaW0x2L/KJx+aGtzSvUSAyNKXNhtRciFYcm7bKa3ecd3kTOes+h28aJwjhgzRXY9wRAs
         O4wW6fe1W3g3ZznWdPILxID9L3YJsGW2LfobRdQByqqRMAvjAc5bFBKBf1WfLpi7tvra
         s0zA==
X-Forwarded-Encrypted: i=1; AL+hErFHi9shOxtKuMb5XGJdakCCRaNoRlbSCOJMvOSTKZUZ48CJTkNrlHtYNxv2m5C4dm765M2aWq2M4o1WMW8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/mK/e0uIWtYHqxcXFzbGaoIEn1+l3doWwF0fW31KFw/rk1ZF1
	4mFWr23QpQs80h21e8cRw7jfnLLG0UK32Kr0fUXmWK2LGX5EpJL7p5uc
X-Gm-Gg: AZFdTZcr3kp+b/1CtoMF/4xh5gd8bwxWo0XepVQMg/RpFsLaWh8nMPpFZ7LDu/V9LzV
	R2eWMZudDM7RFIzlR8qRrJkXqwHi8i3FAvz0rGEP/6ntCd4wKzgrNRL9f21ZRGGPKkC2k9u31/6
	KmHvekEtSYLMSo5yzqs5B4LuZhAAY2PyXvIStCPdoDhNaIh7T2Ev+eKRj1PTc2nopkrf7vOzHRU
	HHpCgux5LkUsA+oqdLNPBSOBi5wGJaA4elfNNnZfPVCf1ur/FtfHn+24Vrx/5Y9eudz1pZdgu3l
	Ybf+R8Rwe8gCWdbGf+7d45XNTxCwB2im0QcHm7nf11fcOg6Y6JVtJqelwzWG6nwe0OH1m12J5sD
	JPDo35N1NDx3sewwVqtriycQduSMdme5/SNfTXET60jLFlIIaiZ6OzK85Zw66R1FzwFQPleYf37
	ZdC2uX2TAknp1jan5oPOGqNzvm2dQQcx7F+FKiZm4G4teMmovZ2GUGiHjBhTwXNdnNBT0nwSBLg
	gtApLOdkDBRXtxhmMIHDA/dsuZu1KJ/bgWVJJqrBpBvwO76KVUuSIpTbkM5mXW0wpRUmQvkbrWj
	PxbBTxW8TbE4iTBffkjjD0Z20UqiwuzmHjmV9VnhnpFEVMdSiIvFIs+kVnI7K7qAgoeQtns2pII
	WePL5Gya/6HuBbC7nb3kVJpr8
X-Received: by 2002:a05:600c:4504:b0:4b7:6b96:e431 with SMTP id 5b1f17b1804b1-4bc34d6d8famr66628665e9.28.1797156274110;
        Sun, 13 Dec 2026 02:04:34 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:33 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 08/22] clk: meson: pll: allow a delay between enable and reset release
Date: Sun, 13 Dec 2026 10:04:07 +0000
Message-ID: <20261213100421.907799-9-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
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

Some PLLs only lock when their reset stays held for a short time after
the enable bit is set. The common PLL code sets the enable bit and
releases the reset at once, so such a PLL does not lock and enabling it
fails.

Let a PLL ask for a delay between the two steps. PLLs that do not ask
for one work as before.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/clk-pll.c | 3 +++
 drivers/clk/meson/clk-pll.h | 1 +
 2 files changed, 4 insertions(+)

diff --git a/drivers/clk/meson/clk-pll.c b/drivers/clk/meson/clk-pll.c
index 29b5222983df..05b056f27a8f 100644
--- a/drivers/clk/meson/clk-pll.c
+++ b/drivers/clk/meson/clk-pll.c
@@ -391,6 +391,9 @@ static int meson_clk_pll_enable(struct clk_hw *hw)
 	/* Enable the pll */
 	meson_parm_write(clk->map, &pll->en, 1);
 
+	if (pll->rst_delay_us)
+		udelay(pll->rst_delay_us);
+
 	/* Take the pll out reset */
 	meson_clk_pll_reset(clk, pll, false);
 
diff --git a/drivers/clk/meson/clk-pll.h b/drivers/clk/meson/clk-pll.h
index 8384b75ae38d..1c2954345b0e 100644
--- a/drivers/clk/meson/clk-pll.h
+++ b/drivers/clk/meson/clk-pll.h
@@ -45,6 +45,7 @@ struct meson_clk_pll_data {
 	const struct pll_params_table *table;
 	const struct pll_mult_range *range;
 	unsigned int frac_max;
+	unsigned int rst_delay_us;
 	u8 flags;
 };
 
-- 
2.56.1

