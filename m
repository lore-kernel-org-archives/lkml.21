Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797156275;
	b=ClpgcJ6OOfsLcaow6k0QhVtJ0KnGg7RtDIKQ3ObfM5HfpNOxFWfltUOd8Fqx6TodOlwo
	 YsmfKnnHe7QJZNEW4Gyr0AMCCBDdf3b2nbrPGzMuHr94CTgOKWidwEvftCMP0u8pwD9zS
	 bODvh+tmfgm7VeFw+8vm22EI4KEYTQzi+4LutdF8HXvRllMD6yTVaFXrsxCN7dBMYKUsg
	 eCBpp6tTIsPzUWfVChaJzGO7HmXT92Uj1Ams1CkQChd5E2wRO2BFuUbuuKbskmKaT1V2O
	 UanwPYVfrW2r04IgNs2ib7vk/5r44JTm/ayx54KLQixnkFlgLW8WJKu5FHfo2kvln7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797156275;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rwKaC4A05Om1BI7AiAqT/2GEeC3o0ats6ZF/uIQ7ytw=;
	b=sg8emyMolFTHCU//sVIYmRq15sG4ht19bbHWvYJUwDoW2a1R2JjrMm0YA7U47WtnfJog
	 oRbHOwdifpiTJHdbmANKNyI+e9NTh61PghyQx8tHpLUf0SiKZD2WKcMUjgMKjfwLTlch7
	 13orc1DsFABhEzsyISuQ21aie1W9EmjCjEHkXqSzLeHw1i8XA2jwqn6QQIe2n8lmTllOn
	 aTMNK95op3kOgzXVBja4H1m4GfLbOsN/z9E0skeYd/+uZr4aM2rIUDOL1iGMrb39WOiQ7
	 VQpm45f+NczWs1apFMa41Cnu3bHN0HM12RpOolUFwtWZV3n2VG/MS2BvDdK7Kcctkkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux.com;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B45760A3809
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 10:04:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B45760A3809
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso16444655e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 02:04:34 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156273; x=1797761073;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rwKaC4A05Om1BI7AiAqT/2GEeC3o0ats6ZF/uIQ7ytw=;
        b=dtHXd5wmZWC+M8mJPOEb0CvDlN+zjtwYqkBSRPB6e4LREYCrt1u93b8ddxnLGt6Og7
         bQRpFxAVTbofHAG8iSpPfI4O/VnhGzGLSbGUqywMbsRFAhEhJ+UWK8EBJOg/jyuvzrCU
         d+M3Eik4yZUUjoI7HJEuYlQUtGPkBCf3Oyo3Bp4qGvA89b9nOnx2HvlZnadA7hL3yKSD
         JHrrKTjJviB/nPP1pJ4eRF3jWuYn9UnqG0AsWDhOCxvlrPppTGq+GxCKlKbCrCPqyvCf
         LSwq0186oQrIw397O5g0c26qVPXraUKk2Je8Y7P5Ajj033OWf9K71Z22GvpelWUKRczW
         NFfg==
X-Forwarded-Encrypted: i=1; AL+hErHS8u1AUc3W1qH61az82i+V6gRFhp3jrGb+JJ56O7yWrVEN3clGeH2ZO1s/ofaZWB0iOOc9OO1zh1gtL0A=@vger.kernel.org
X-Gm-Message-State: APuU4Z9iF9FUngACrLaqcj8lYOoi6ApFD2Be9dMtNrm3ajU+lHwFJCUi
	kgW+V43vM4i8vx3EBw1i8QObF0TEnBU/WdMoqlu1wBLk/wAL1ZRPcE6m
X-Gm-Gg: AZFdTZfFjqmGsZRv+UJXqMPVsighOjdzVb3uMdckqTTdzJFafVaAi2tRsiLs4OWSGwT
	nfuSLwi0+68NbfmHhbXTdF1Zgzb9DFrBgnSvIE24VWJ3T3OK6XlqCYMvC4vvaDwLABCjZ6sUW3K
	eQqeNHU1k6knNspAuu/dcgqfsiZtcHyO0vzgUz+zojMh5hgHKKateQzI8DylXryOu1hZzblrx6I
	uZnCI1cg1rA+WZmgGYIIAV0DyuTwHUg2CfN0YbILI1EkqktPk3jnytzqQprpB7xEV4ki/Oa0tGt
	xBC78jUn3Wzx7AKHKZvNckg0TmCirzq6Nr9P0C/OT32UqF5PJksEDXEUgMzv499A7xcZsMPrCHc
	ntN0CDyxboMDRuCoocXu+Kw7kPQ6+38k/+kHa/VVUOZNGVzazb/utZ6wxqr2ZkuqeHg9ubD7GYq
	Yv9FOeLUnof0Vjm9zOche6RlV5A+NwzkFrm6ln/ZocgBWXlMt4U124jRoaYrffcBxXwyAQQcx3e
	cXxpN9rzFh7nYvTgM1eQCUy7YouOf9/LbDEjMB0kFNChVgwq32GY3mVlQ6E3RKihetSf+i+I22P
	m4qwwoCQVs24M7aYdgaKYpXvY1pmQZrC4GDn6XV+I2PXE6Y813LkDDNAiD01HbPEs1y2g0k/JXG
	r45rBwKvSmKQ5HvJK6bHg3qQ4T2NbPen+XZlJLLF3CaEpzQ==
X-Received: by 2002:a05:600c:4e91:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bc34d25218mr63311145e9.16.1797156272991;
        Sun, 13 Dec 2026 02:04:32 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:32 -0800 (PST)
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
Subject: [RFC PATCH 07/22] dt-bindings: clock: amlogic,t7-pll-clkc: add the second HDMI PLL output divider
Date: Sun, 13 Dec 2026 10:04:06 +0000
Message-ID: <20261213100421.907799-8-tanure@linux.com>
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

The T7 HDMI PLL has three output dividers in series, but the clock IDs
only cover two of them. The clock driver needs an ID for each clock it
registers, so it cannot describe the second divider.

Add an ID for it.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 include/dt-bindings/clock/amlogic,t7-pll-clkc.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/dt-bindings/clock/amlogic,t7-pll-clkc.h b/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
index e2481f2f1163..25107d720d6e 100644
--- a/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
+++ b/include/dt-bindings/clock/amlogic,t7-pll-clkc.h
@@ -39,6 +39,7 @@
 #define CLKID_HDMI_PLL_DCO	0
 #define CLKID_HDMI_PLL_OD	1
 #define CLKID_HDMI_PLL		2
+#define CLKID_HDMI_PLL_OD2	3
 
 /* MCLK */
 #define CLKID_MCLK_PLL_DCO	0
-- 
2.56.1

