Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557855;
	b=eBEok3WmdUKJLD9C2XeDw4Lr8oa2Wd8zJmnODxOIxL2+sDjrMj26XfjaLlHbNA5nzOwr
	 SFUeWalSul6GSnRIS/Fic/BhxGk8cRJWGi0L0SsY/F5ckL8SKYcw0BH1Z9+TCZOJIwrP6
	 PzYs6H0qxlZj1EC+MimvmWN+9Bk6FasCI+5/6tXjzJDwKgYhdxksI8uNwl8L6BAmFGJbd
	 o1WvLDhoWVp/jIenlC7ds9DNjMWVeKV1LMzKmlN9tv7CFNH4QLKOziozWaoAKPzEkYc19
	 SnVdSEwz4G30FJpQSz21q+4OkOdXdbc6dF1o0dB9PTxXmChH+yriU9MSI1/0DelDbLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9vpdx6fNnzt1QoXdeCnZvi7KPirmhG1zonF3eNT6hbA=;
	b=kpJIkhGPWn/uB00aWV16ICXK3klXgcp+uWwNGDCRvX3ROsEwm6XBKNhyS9tu+lDiAtWO
	 vOczOhrybcwdUa7cggsr3Lnv/CqePMasS0lDQtL9zY7V5Qo89jYhoYgACcO01+pQXE5bl
	 U5KIQDRigKuu9x+97loSRoakXKDbUwkXuB/YagI4JQq54i2BS1f2szERGq7Dhu+mJ+sXP
	 F+wL3Ul6aecFfNMtvKnJEN3RzoYKqsvxQ7lpGH3KvrHxDAKAMKQmZrSiotdAwdl5V4Gjk
	 53Fi0IGaniUbEKncpxXnCS6ixZShyc/kHW0oO6j+qcCHvlPLehiNkAWytG3BE6saP6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ByHQwc32;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53473606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:24:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53473606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ByHQwc32
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f72cbf9d45so43464655ad.0
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:24:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798557855; x=1799162655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9vpdx6fNnzt1QoXdeCnZvi7KPirmhG1zonF3eNT6hbA=;
        b=ByHQwc32ViwVrc7775l+DRzSX6VsBXUuPlzk8EyUI1rRHd0qtbCl3DaJw9xhtpKkuM
         89fBNxjE+IjgdUlgjnM8WXHO4MNyRYkOpq/ZzU4gwvEUXQUemE/Np4ovjKsjPWjB6i1s
         tob2At78PM0jKcrbPCbUtv0NJlAL5LKMqfokRoawDwWcC2elh3+9bH4YA2LgxVJZuitS
         tLxex1f4GgfXDYzpQbTddFcNGvtbAdIeOMXrtkb991dwRQV3RRTm0FL2SABLgofh0+Ku
         caKKLjPjspKPeRrYZoDt8kNpG1Dn0+xQQxkrVpVqGz2mUbvO4hKNO1edv/iK9BL3zw/T
         G73g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798557855; x=1799162655;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9vpdx6fNnzt1QoXdeCnZvi7KPirmhG1zonF3eNT6hbA=;
        b=0wSD50WgemgPPy0FjQFUuOh9l9ccDYBw7i3SYn+MQlJ+C5S6PP3d4p9brTNDM9yr6D
         DaPXopX2RBijpJG3UfP+bmVQveJru7f22xHAq6f2klUOGNMmV0uFhZyfjF3hw1+92hAn
         tgmj7HxFHTbb+rcUY94ObD9KUhMadvzOI95H5mrzWP7vws6vh3QSa6cbUDxKUnvbtcHC
         7MLC2D4Q//oCacywU+91ewUBRVWjWX0DerVNkB8RAPJ1DuW11OMrjJzR6BLDkm2VLQ0D
         QSGA897pDGxpUO+Jq/yNVhpNn7DMBDNQ2qJ6lsU1wu6Ne7cpQR4XMDfeYVtcwQ7p4bLt
         2gwg==
X-Forwarded-Encrypted: i=1; AL+hErHBA0di0r9mn0iavAPc66MylDq2ZVhPnNZrpDNdjMfUItBy8zMmMQuOg7ijWU0WeYruJZY6b3WnNRoTPXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3BDx0reVAzcs03LOwU8V6ZDZztPhLxYUOCZ2vAoz85XEOVl/v
	ZVgv77eSCIfVd4BjOBeytRzUctjRaqLEXvQssw5z8Dip091Rz+uVEBUu
X-Gm-Gg: AZFdTZcW8sQh+B/lrWBIsLgSMDXFkHMGR7CIyISW375xa6OKHGknducmohADevL1ejj
	FNct3HClWSoy+p8G9Y8i6NlOzFuJqaEbcL9URsr/fOKq9oLFB4O/aHBbs9uSCDhykZRUnSTZSMa
	xPn34LUdCbfnNzOGvXYPMb0OFdSSChixzmQ/Pp16K/IP0UUu8E74KtnyLdEidrslTPAc0X4HBEB
	GciKE08Pq0cXgm9y+joWjUPSHig4etjThmQ7WlTSJQLfVXCIb2YwO+C6NyDI4GRkbL1fhHqZjAX
	gZ+3hHd3HUEuHjjxFifS4rPL4RH99uSRmcFSC37wpaAIFGCcEzLS/yweYbI/y8zfueygg4GyRda
	SozAv3vH/lGx7KGKj/Iq8oVzs1B6bxpXAYth4m34azUvZJvhXCsAmvfSDXWN23OxYrwEYkglYfs
	Z+rlNTqA1rfL7L34Xngqxi6034xZO7hYSktnoQ+kY+j+8TCBHcL+R0EdSND6w0Ckjgx1Xe7K/Gs
	Dv6Nugrh+gR8Tv+aHGgVDzYvppCehCrM+3uQsKXV2kE6FCdzl0E2KxeBHewl0quKMWdjKWKCfoB
	ny8qusHtnRQ9Lpmk6CJ+bLWaPgpPrRIYvcIDq040WWX1JQ==
X-Received: by 2002:a17:902:f712:b0:2f5:9a67:c169 with SMTP id d9443c01a7336-2f77214aa91mr164575885ad.50.1798557854545;
        Tue, 29 Dec 2026 07:24:14 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19dcd3sm208660235ad.11.2026.12.29.07.24.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:24:14 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Inki Dae <inki.dae@samsung.com>,
	Jagan Teki <jagan@amarulasolutions.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] drm/bridge: sii902x: release endpoint node in sii902x_probe()
Date: Tue, 29 Dec 2026 22:23:58 +0700
Message-Id: <20261229152359.1561993-2-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261229152359.1561993-1-congnt264@gmail.com>
References: <20261229152359.1561993-1-congnt264@gmail.com>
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

sii902x_probe() looks up the port@0 endpoint node via
of_graph_get_endpoint_by_regs() to read the "bus-width" property, then
overwrites the pointer with the port@1 endpoint without releasing the
reference.

Call of_node_put(endpoint) after reading "bus-width" to avoid leaking
the device node reference.

Fixes: d284ccd8588c ("drm/bridge: sii902x: Set input bus format based on bus-width")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/gpu/drm/bridge/sii902x.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/sii902x.c b/drivers/gpu/drm/bridge/sii902x.c
index 6eaf70aeb0e3..7620116d1a3c 100644
--- a/drivers/gpu/drm/bridge/sii902x.c
+++ b/drivers/gpu/drm/bridge/sii902x.c
@@ -1190,8 +1190,10 @@ static int sii902x_probe(struct i2c_client *client)
 
 	sii902x->bus_width = 24;
 	endpoint = of_graph_get_endpoint_by_regs(dev->of_node, 0, -1);
-	if (endpoint)
+	if (endpoint) {
 		of_property_read_u32(endpoint, "bus-width", &sii902x->bus_width);
+		of_node_put(endpoint);
+	}
 
 	endpoint = of_graph_get_endpoint_by_regs(dev->of_node, 1, -1);
 	if (endpoint) {
-- 
2.25.1

