Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797723053;
	b=O76ZSknoPRG6OwYiLmTG3PhQcwKIQKjC3M81tfqBwKfh/JHRmYa8kEWg1bMmSAeyeo7Q
	 HQ9KKxBIgzE6a/3wU8oXkb/AMPodjK8dskz+PLRPZ7RPeRhceOEfKXeYC93Zwiccu/T3U
	 IPEmlI5Kq729o6XClwpFgmCqMHgUoAZACZK5eeUq8IIEgTE3kSb/jg/Dcqvz3LOJoS9Rm
	 qEZVxqfNXj4R5bBh+dqLjEhT+fKUBhoXSA3ws4/XFx7UdoYAsA89yDwTOUk9L/bBgTxgb
	 2Mcnx/p8WKB/sqpySFEVl2XnfMkAABoIBMy7f5uhycQCOwtFeNSTxuZ8GYBqvkawfSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797723053;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5ICtaFigEnT/rXnlu09+gizySiYeheZM4bpxZW2bmU4=;
	b=BEJhzmErK7AsS4bU5g1dAcuQ1j3ACM1TuP2ep5UwnV3ymDo4M6lYqvsRV2o4usjUt/xd
	 OsbhGxOk4aX4HG4+LsV2M6PseYL/GYib9Ff+iDF8inthoua33fIs70/URbj6oP/ciLpWZ
	 qYRG76PiVTqUrqHsxYgMoNyKqidCK/5wdJx6OSKxaHiy1crQsb2zjm2uV3zX508HdLpjm
	 MFDMHjQ2OhzaFh7FCm4hzl09JyjPZLXHkgGfkmr4pEnJXK+z//8Lutxh5ns+Bl0qlc5ig
	 gMDaPJ+fpJxQlKjigIfQsGScnVMqdzplgvZOJ+QceVpKP+bjeKJtVING9SgJofehlEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="zG21Ca/T";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79114606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 23:30:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79114606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zG21Ca/T
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4ed5ab3b0bfso1582072f8f.2
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 15:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797723052; x=1798327852; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5ICtaFigEnT/rXnlu09+gizySiYeheZM4bpxZW2bmU4=;
        b=zG21Ca/T8rzinAyWAcrJ4er7xSa6sczO4kwbmprzgZTuPL9l9ZgtJNJ6KX0NzLKJXS
         Bqpo2gdCUADlWlfUDvjssNMX4x5Hi4/5ieuUwJ7tJNiTDuZn4UdjJZTUVFMABHb7NElu
         dZwJlLjEwNDBqZLSTjoxZamUZCZvWyGCqQgEe8rYcn5IKVBLPZsy4BlJ36uzewEHi/vb
         ZN5GUTxRCdVjDJpdzgxw0DQZpLnXX2DivvvwyNX7wsqj15VrIiouhjFwdG2U6X8VYiDs
         X/t1BQPy7OUobGFNXAk8K5QUEfGQD07BD2/eDpmbOP36ZlytnmkhPOgu1MgFLz4F3Owm
         ccEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797723052; x=1798327852;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5ICtaFigEnT/rXnlu09+gizySiYeheZM4bpxZW2bmU4=;
        b=SxpBnfbz0kRMxU3nmq4g2sWKw1klCUO3Xc9lVo5dJ0j2sCMHnjA7NOYEtGjNT6Ev8d
         5hD95ByhEaz+GSHahDbBSfxUw7yGr3xgU/siOPBd8i/dT5We5z1H9DWz5TgY63LI9bEs
         ywcYlHImTFy7hF2V3wxtbExHFcgK3qnBcvTjfJU02IktQ/o1sipXXiGOZz1cia6P6OUb
         HNwjkVbo95PX2VgVx30qfZWEpGtZvhkStoZ8yANimh64ZDi+W1rjCq4vn0aR4KJ5pUUk
         iXzv8FkTODMi9yH/BuLEICLZ7nsZmhIgsUX71pr5G7xQvImDwGLf1xe5ijjQestFQTmF
         OGhg==
X-Forwarded-Encrypted: i=1; AL+hErHseumflwgsOOGhCQdIldFmh1c8nphuCEL3lnDdpBTw7OzEZqVKYhE7aDNMUCEkLQm6gaO+ictP2CRCwHs=@vger.kernel.org
X-Gm-Message-State: AB4q+uErvLiEvmcO7o3JQoUvRPLkSbwFdJif9H8J2c0jw6zQvswRd9WC
	5yPtPV6oL+IpgvSSbtsLRTIjPp1IoZF4AJm9Om9jPn1WSc+id3Zf1EAO
X-Gm-Gg: AZFdTZelmEKHbzWeQrnTIbeS5MHkf14zizh5q7LD8tDnQDa8PLtKz6n54Olyr3vKBud
	wasURJzCY5+TqKTCAcuFmWgezbSSBmM58E11ZOr4FOZ2bEy6bp5PM5eLXidPedOq7KEp+aHA9Oh
	fqkPnEcyajLaSsLlTM+HCMg4bKWv24PqJRIBf86Hu9p+5KXvjGSF6SZugoEHlFuzx1aX5lkPlia
	QWAgVQF6IkQ8rUHTWQyFcWGA7L3NVIVCIUvRzMYE4IH5R6vWphjtm+Qj3KDBvIbq936RB4PTkfO
	tK2+LWw9SdFba1/UedMoJTMY4J+zuX3XALd0SJcJIyD4WgBNiP+7ztA51gk3FoUImkz6DDT9GDD
	NKpWNxxsbo0zWnGtD9B3UiN8TXx1/NJDahowjM9baboeKet7Jz5h6vDUXHW/4wPDuhFOGfpDO4Y
	RyWPTzPyeL7Sc3Qr7QZhUXLN5TEg1BlA9KF3DGoYnbm38TYmUsFJykZ61rhysffK1mJhKyZ7Ndj
	zqBMzjA5lGzPRM2YIhK0arfYVJvdejNCV/fe79ZuWvsTWYIG0opOwik4X4hTUNDAtipaVuWOBhl
	zJ294IzGB8qJLnAV7g2+CapocPcD+eUwLOExpiwJRXoQaWvF/mK1uxl5/q78Y1HKbHR5f75ljnA
	f76A9zzeivLAzXYXv3UDE
X-Received: by 2002:a05:600c:5397:b0:4bc:36c7:7882 with SMTP id 5b1f17b1804b1-4bdb256894fmr49864305e9.21.1797723051802;
        Sat, 19 Dec 2026 15:30:51 -0800 (PST)
Received: from localhost.localdomain ([37.167.135.247])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda363559csm102155875e9.0.2026.12.19.15.30.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 15:30:51 -0800 (PST)
From: Luc Bertho <luc.bertho.kernel@gmail.com>
To: hansg@kernel.org,
	ilpo.jarvinen@intel.com
Cc: platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	wsa+renesas@sang-engineering.com,
	Luc Bertho <luc.bertho.kernel@gmail.com>
Subject: [PATCH] platform/x86: dell-lis3lv02d: Add Dell Latitude E5510
Date: Sun, 20 Dec 2026 00:30:47 +0100
Message-Id: <20261219233047.38564-1-luc.bertho.kernel@gmail.com>
X-Mailer: git-send-email 2.39.5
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

Add the Dell Latitude E5510 to the dell-lis3lv02d driver's allowlist for
the LIS3LV02D accelerometer. This enables proper sensor initialization
and functionality on this model.

Signed-off-by: Luc Bertho <luc.bertho.kernel@gmail.com>
---
--- a/drivers/platform/x86/dell/dell-lis3lv02d.c
+++ b/drivers/platform/x86/dell/dell-lis3lv02d.c
@@ -37,6 +37,7 @@
 	 */
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E5250",     0x29),
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E5450",     0x29),
+	DELL_LIS3LV02D_DMI_ENTRY("Latitude E5510",     0x1d),
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E5550",     0x29),
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E6440",     0x29),
 	DELL_LIS3LV02D_DMI_ENTRY("Latitude E6440 ATG", 0x29),

