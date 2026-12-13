Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156288;
	b=aPNxv95kqaCgjaLweyGQHExWyo40dAlHH+NMFXKrjEAeou80MrxUBgh86absYNCD3SSH
	 mO9jItYguOBippyb9Yc2eWwlOatai/YPYkfh3sC+qvXGFE877a5wlgy7cx99yOdLfqjki
	 aLNVBbyAuy10V5I7prEHZ2aK7c7p+Xzk3fwzB+T8jt7bQGbr58mbMs96djbF8Q/9ys1UJ
	 ARBkWzyi0kREwdGaTu5dg93Qese7a6i7hUSt9Vqwqi5UEHDpDLUdWRII3H2IZMw1VGzyr
	 mpBHaZi3+k3qJvyeA2sY31xs80xhRAeQHZk2pkmoIef5FDawdSExJl1kmLtZ3XYB2VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156288;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
	b=Sjds27gr5Ad/08lEr5pticQf0OSUXQL6XyQFDCvVgr8OQnAZYF6EfWlMv75SVtkZlwTG
	 egZAP3vQkqopQbJV6JGuKbaErAJkDi13sMRUtbn9Z1/eas65UMEZUfNuo79c1tlvAYunT
	 y8sC5jOz3YgbNOG77stgF7dajC7N8xY68qkCNJ9l++xf8NfLDrOpNuV+s30654Ho++HY6
	 q5sx6LePw12E8N9hOp8VlpJS86zrWF08+3EOb0Z11KbYLLtFPdgcpuXJh5qAcdwmbGyQ1
	 9tds8JreMXSZ3X1tggrev2zvQwHMq8mdrLZnzs08+GkBrvW/TRgnfetedy7mFHScqCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80E1C606AD17
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:04:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80E1C606AD17
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so202345e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:04:48 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156287; x=1797761087;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZQUhN9TkjkUit1aIVub8JdXJn7w1FAWqYuRj9r/ZU8=;
        b=zDdKgSl5tMFynr88omM9Raf+gD9EdkOMCz57wvrPqJiigu9mdJ/zs9ioODJcnSZlVP
         UIY3SMcFZk6CfY4nNLdZOgCOLa+/BupSagCEUOU96/CBMBMiA9ciUEBbDkgwNAHZ1rEg
         UnKoW45LgfPq2ICCtS4OW6EQs06qhsatUqC9XtVIrTNH9JT5rbMoKtuQv3DM1FwSWBHe
         vPFfQtC73QhAbvdXwdXlIyrqKSK3tTU/5ZmW/roPPSaoSnfMBZg/RYvOQMhq0btMd8z9
         UpN6IAc4JoCm4LppFokdAZ0ZNX2RmgNRVs/N6eAK5gRQI/DnvQpTPmeCMtR0N4I/uOpV
         jsIA==
X-Forwarded-Encrypted: i=1; AL+hErHePYXm6zDprA1rjpMxvyvfXFjRdROXnlTF6CsYzWBaDmt4sOSMdd7yUUtjUSjrACgNtm/VumIUlqodI9c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+U9DU7utvoCXcCb4MIHlUkKqdg6BXJbeQb5npWdEtG4MnfJFxA
	5uEv0Oh9nfiwsGIxEMMxAI+WxUQdHM/ZU9Iw12F8HzAXNdzzGxRjNlLF
X-Gm-Gg: AZFdTZebUK87F4a9pbwbA0ctRz+KCRwBLmAONEM6DB0b6uZUR4t42T4rmnOvZ/tAZMv
	E9GaM/AUM/QOWTPi7/llWAfjNzi7qJrNZoruffHaHYJgayW9rx+YSyQAyK/Wea73Sp9GkiDMXWM
	f4CQvhI/rcqbM2MlsKiD8HsWb8IGJSpIDT6wTyTx0cdNPFDXOQoS6yEzXJXIPrmvOBhxmMZ6T1P
	nI78DWXfhizahJpTg7ljVn5LR5KLSyPELFvrnigdM/hLurXAbTAN7CrPTZbYvYH/Nv+xuZeQUqz
	2cWD/CKEM9ai2rlJfznXjW2/HiUb0xwhjZEWvgzS7l3izWdNUWEEIIa2WkZD6VnJ63rAs6AGLBr
	LiVHFBCJMt6ME+7D9a1G8PkDivUr79S9JTHCE/veiQaOc6D0NGELnUFpn0Un+Dx7GYWJY+cliTo
	6X09sccVRRic7071zfAzERTxavvqiK5vUnRimQ1EMko0nPAu/ipMNwHfPbvhJDZivVfWts1Dv4u
	0M3d4ffei7IIN6xGDYb7OHpfwYz2NZPS5DAQyLj7SlxNxYrzI5j9fWJu5QIMMK0KvsdW6cbMNbQ
	Wh1o97g5GrOhxHs/M+wSC9GUXF2Aw/JxMe+J9npNTtIJcQkLpmL7sENBFw3kygjB/1zfZViCDp1
	oBSSFxeiHs0NehsWpoaRL3OfI
X-Received: by 2002:a05:600c:4513:b0:4bb:e992:1ddc with SMTP id 5b1f17b1804b1-4bc368de066mr57707975e9.31.1797156286957;
        Sun, 13 Dec 2026 02:04:46 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:46 -0800 (PST)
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
Subject: [RFC PATCH 20/22] dt-bindings: gpu: mali-bifrost: add the Amlogic T7 compatible
Date: Sun, 13 Dec 2026 10:04:19 +0000
Message-ID: <20261213100421.907799-21-tanure@linux.com>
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

The T7 has a Mali-G52 GPU, like the G12A, and needs the same Amlogic
power-up sequence in the driver, so it falls back to the G12A
compatible. A T7 compatible first in the list lets the driver handle
a T7 difference later without a device tree change.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
index ece2b637cd41..dc26e2a9871f 100644
--- a/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
+++ b/Documentation/devicetree/bindings/gpu/arm,mali-bifrost.yaml
@@ -36,6 +36,10 @@ properties:
               - rockchip,rk3576-mali
               - samsung,exynos850-mali
           - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
+      - items:
+          - const: amlogic,t7-mali
+          - const: amlogic,meson-g12a-mali
+          - const: arm,mali-bifrost # Mali Bifrost GPU model/revision is fully discoverable
       - items:
           - enum:
               - mediatek,mt8195-mali
-- 
2.56.1

