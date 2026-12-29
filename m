Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798557861;
	b=v6HXY2EHXyb/q/n+f1jJ8U+SIXjprlufVr9LbZRhUSlzsBQAwSGoBhAGMVsAhMgBBxpL
	 Yy74tqLbIkoKAi0HFfOo2jWuiN2lvRhg8cAPlZZJfh9KYKvO/iPoE2E5mHoD6pP5L8mK6
	 elAyYkMoqQWuyyZTr+USZEjjtkXaLsd3zOnbyexLQIXQklqMfYpaP1O66Osm1oER8Jo0P
	 Rbf+e3A8WPHaL38KBus8HONytjfsJTlvc8+LAoCmZhNXK3iU9gsWm33Z9GRzaEvjqseQ9
	 jILpPjEQ02N2tTxVX2YN7bR7kKi5te3Gm/nnYUZ/wEckTD8pPrZsfZAcDwDQ+Yq8NgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798557861;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=99Vw84fJko4e4tv/XkuUSQ5c06+vn8L9Vg9op48LgDA=;
	b=2LMnUdHrvG/Yj7wpG+Mb8jR9WXeh9YKJc9oUOtgDmYn+ud8wqSXqTpRrYZJYPODz0Ez4
	 dlJZ2gBUaaiT/QPIv42erhoi6rA2cxI+H5d4yYzMbAr9jOGpThaR6ud7kWqoV5/MZx6y4
	 dI8MrbZwan8gq0U5sKxejNPOuNOxM5Nr55z5C0jeD7o7vGEw1DD7grIqRTlzgJCPtnmvs
	 DPZiu2cMH+3D9NWVjoWw+/eSrrxwstrjoBA1/eJJYb2VIaoWUwYmISR/QP/64DSdoWT7t
	 XsX0UaUK5HnI43g9CLYTHuK8W9kLqUvwnWCe7A20ZWXUCQkuK8pvnoIuQIQ4K8FkQIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y2ULM2mv;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9369606A682
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 15:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9369606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y2ULM2mv
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f74b3a1c2bso43468475ad.1
        for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 07:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798557860; x=1799162660; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=99Vw84fJko4e4tv/XkuUSQ5c06+vn8L9Vg9op48LgDA=;
        b=Y2ULM2mvazerQ/annr/pxBEHHn5Djn8ohFVsnWSlX5Zw0kmlgd3rDUbIRDjVjx6D6X
         xdXmGoFTqRbjEXdEBPPT4AA8L8PvoFRL/JfwYsPCdfl10AVk3b54GbHEtfBZX5fiYnvb
         2IxUmaloGnWslRovoLrD5JMtBOKCzNaEtxcIbLstHiIlhUx4isEplg31frSFZz8ybwAp
         uDmPBzAGzlAaGb3kPs+JmXRdK+hjLRB8FBHL/KpibzvXVqF9phQ+R81QAyV+bDoXAz76
         wph/j7Cld6lapYEFFm6VSdP1HGRFsfljFvH9ck9A4gZTWwwFrV6k8WiR8/g4IhV6n1yp
         VjYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798557860; x=1799162660;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=99Vw84fJko4e4tv/XkuUSQ5c06+vn8L9Vg9op48LgDA=;
        b=s4DjPFxgKiaA98xYbdvPgAfYpD+5Q9o08gpG/kaBfH0MoryzVrV7op4pHE3YZbde7W
         bh+I3nKrw7cCzBIIbEicmeglTM2hdBkoH1H51V45DI2RhxfzYqT26ExTIbTQfFBXF+H2
         fLmtZmcJSyw48Lr1kWqaD2cwh6V7DRJfgV6HbDQhA0/P2oXosx+ua73qn3mykXz8IVRs
         tOvTLrkmK3yJZh1NgYdFa08xdRxqyAkZBNRzLbpi1eCMbn920fI+XmMbN2om+zVm7Xzx
         IWvR6EsblJd8/dThp4eSZKB0LjmhiMec2/q+dU5KIBeT1aN/4w1zLo1scG/cp07ue5I2
         mY/Q==
X-Forwarded-Encrypted: i=1; AL+hErErpln9rxuYg+qtoB+Mf0FLuGo9M6tRlLN6J1tNemYXIU6vVVp5WRzZO/rAl/4jb0gH0TiLNajVWcbhHcA=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2PspwkkzAEWvMJ1oLnYMpVdZWsIfQTrrUPqwJTaBEEUwqK9mt
	Uld+aY9aMiA3vp+LX4JMuJHCX3FH8P11gHAU1IR3p3BiF3JN8qAf7Yy0
X-Gm-Gg: AZFdTZck5ln+xO6YK3etJw+Gxl9knd/4Iz1mb8WVrcQHJrHdshQCFMm/5cTFr/uvmAC
	zeFnGzxzVUWRTHcH31LkmME9S5riyVEizqA3mH1EHQVLeu/apXgis4a3SPcwWp3X89srCyePE0I
	RUHRuWLIcQLIRrUbFJkAmLNPDflTrTeFWKMa6iWHyrOBUBJljOiU5a+/+FAxHbHB43g6L1nIg15
	PXIq4ClFQ5yDNesM9GOE6gkw5+IpEQoG3dwK+G4onv9xBhykGNvM8DFL8tZuZc0S6kGdT5rNIJq
	fFa6B1ZJRXOfrKcfsQ2Nj57Jfcc5ycjRL6BEXfEGYSngqeuCjx+OL1kxpDdF+UYpfJoNYyloJO0
	55qkEO3uQAzG3f4VSGoWa3hev4njnuDJK4RkGwNJ2Blqv5V0pB9T6avGC9WwzWENnWwTsVYhCU3
	F199JE1FCX5W7u1H0xxn3HZCRdZyrvp9wRSSGNr+4YGrhkL0l9akxN5gMCjHlq2tcaeAvIzvchp
	NE0TOO/xQXHIl8U+8Cqn1Q7hq7Mnq1J9NfYsHYagSx7MjYy7hY7i/9i3L4rjZwYersUPOUNXgPi
	dv0p0pkR2/G8KhWxVibrhTJObBqxeX0sntZqtl8HCzEzbb8=
X-Received: by 2002:a17:903:9cc:b0:2f7:5749:ada0 with SMTP id d9443c01a7336-2f77237526dmr237213115ad.58.1798557859959;
        Tue, 29 Dec 2026 07:24:19 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a19dcd3sm208660235ad.11.2026.12.29.07.24.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 07:24:19 -0800 (PST)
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
Subject: [PATCH 2/2] drm/bridge: samsung-dsim: release endpoint node in samsung_dsim_parse_dt()
Date: Tue, 29 Dec 2026 22:23:59 +0700
Message-Id: <20261229152359.1561993-3-congnt264@gmail.com>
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

samsung_dsim_parse_dt() obtains the port@1 endpoint node via
of_graph_get_endpoint_by_regs() to parse "data-lanes" and
"lane-polarities", but returns without calling of_node_put().

Release the endpoint node reference before returning.

Fixes: 74629c49e66c ("drm: bridge: samsung-dsim: Implement support for clock/data polarity swap")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/gpu/drm/bridge/samsung-dsim.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/samsung-dsim.c b/drivers/gpu/drm/bridge/samsung-dsim.c
index 480e568dd2c9..45f6d46a6d9f 100644
--- a/drivers/gpu/drm/bridge/samsung-dsim.c
+++ b/drivers/gpu/drm/bridge/samsung-dsim.c
@@ -2090,6 +2090,7 @@ static int samsung_dsim_parse_dt(struct samsung_dsim *dsi)
 		if (lane_polarities[1])
 			dsi->swap_dn_dp_data = true;
 	}
+	of_node_put(endpoint);
 
 	return 0;
 }
-- 
2.25.1

