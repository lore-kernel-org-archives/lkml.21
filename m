Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796259065;
	b=gHFVrbIsrHDIoULZCgmNWZP9aO+LbeMQpM5HKgrRf0mGB7/ZIJveKNY7gk3+AzZ+X1pr
	 AUDnTBcKx1MJKgiA5bD1cqfJSw9YgucfrbR0UNK8rJs6sShLC4RcYI+DlrF43ROqoDAFk
	 +IDRwWrGdmplxsJrTzsju3PDKpoCstMW0Ab4MWavlScYEGCeKLyqTZj2XbjvUF4/+DjDa
	 JyaNzLnFZokyBd9wnNqUulJbV7y0oFb/0GqaN8cjHP4cCmJUkOBPcIaG5Kr4Y61xZrObB
	 AcuRmfA5LdWDos1ohP7AvKmoQ/fyvrb/iRELcCju/4/55F32vwKsGjlToaGcSl2MChQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796259065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dv+Ch4h+2YqE/MdCAcHh2XOGI1b6RZ+5RZK8G1C+E/Y=;
	b=AH3H1snVwtuiZ23ny+KxiKtSpuGQPFQzY7WEiFxEgB6NMLplGmOgS00QSTEaoA7bRv1E
	 bMFTIzVpsC65CTp+2teOwmLWb8tMGPls+iLoJmJ7+0jZaEcXd5w88ODsHR+QAoW2djUU0
	 UWvz/jxsq+Bdc8lkfwIrc/6GW++/2q1uxei8diJDb5fYnP+GfXXylg1zwU/GsYMJjGKit
	 xv2Wgsm+vNwEmih+CsOdZ6XI3GoxN/CC5AO8padd14RpUXUQwD7FM2m009VhRvG+jAzBP
	 yx+TvzpJCM2Qkv9qNQDgMRW5c14LtxLGRa38uvbxfnRo5zsZt8xkG6SYdv4fHhOBWzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJTHZY5c;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0FCF606A332
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 00:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0FCF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJTHZY5c
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b563e32936so9407976c88.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 16:51:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796259064; x=1796863864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dv+Ch4h+2YqE/MdCAcHh2XOGI1b6RZ+5RZK8G1C+E/Y=;
        b=RJTHZY5co+gukg7nZrg2TjhJ/VBO4I/KQtccZaulPFyMqL6KX57HegelyV1Y21Dj7o
         aNju9YsHD5hF97noJLhh8nbzp0YlQixkqN6qeik62YARqKlxRPBmAvt1oh1xsZtkXdf7
         xDrTQBsdSxvxpVElz4wlj4paKYv6Ie+XxJSlq+FrnTJFZQC55qit3YDoF8+vmqjJf20i
         doNsJWVpU+W+joAIAzozwoKagFQk7UHMX2imQMJkie/qqznUP8r5VqYy/NnecxBbAhGM
         mmOSVkHARKmBSRKB5JBsya2HHDhpunGSLld21/2u3iJE1ArIfOFc6U9CARXs2FoOvPD1
         zLfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796259064; x=1796863864;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dv+Ch4h+2YqE/MdCAcHh2XOGI1b6RZ+5RZK8G1C+E/Y=;
        b=RMf+IskfByxZkC58OT5b8rml74Q7pc8xW8OMXpYupAlUYC+PgpyGnylR4xDLyF2HAG
         HXJRxbTnYvootKj5R/4EjHYXpfTtZTfILMiEsWPNScZHUcX7pZgbbyQWocpAqL5tx4eD
         ERcRZGtWgSCNC6IcSA86bvE5LoQImIeg3uKK6GGvl8grJEBxR55VY0jPHJHUGxvGA4DD
         QzXzeyBaRsr9GzeKqaYzaJEN810sgLAg8h2dNwj9q1M7mxa7D/s5wuUFSBGqSjLmlKmF
         ptaVufiTC52TByNbydo0EoLA76lP9sn69WEWBq7v83sfYf/w2q/TB5GlMw1QBwoe6bec
         7zHQ==
X-Forwarded-Encrypted: i=1; AL+hErHUo0lLBG9tPpSOL9B+cz75n63JDNUZNCTJYJ+lwY+QUR9yUwCyJBowvRB3y3ersirMDUQ0FGh1UbT0+6k=@vger.kernel.org
X-Gm-Message-State: APuU4Z8tU4fm9WJPuNzF77SR0B57Ywt+Wjdf796yO47OIzP6WMAXF6aR
	9j+isSyZxpHnJOuhqUAqPZ8QELcTdxrHyKC5ytHc6UWJjCRe1QxraPkrRO8s
X-Gm-Gg: AZFdTZdmsF1Q/u4rUAZ8knuaLTIFhL5NgRyzD9UyAsTjn8uM1OJ69Ap7nZU8KLN4UnT
	qjsEjpXBPTPVU4XocyG6nvCBk6fAs1Rd+WGI9TjLmPEHpMg3T+x5xD5HmAebFyaHIxtBe7Pnmt2
	Z/eMWHXlzgfIwGg+hMLsTyDKh/wfZGPb47tz8zffVvPQcJU+G78To8hagj6T60AR0p3U8cjhbyh
	84ErBl9lZuyL2Wf87hah1ipPxEQaFnFfvYAOonlKBMYupF6KTunR/lNsixTsNIUO9IJXBj5luaZ
	RKN0XVtFt8F+wQnp5dLFJpUnhLBpH3LUZib2E2hEWsxIYnLo3wHlMj6vskVQjwYYfOE5biEGFjY
	NnMvEXJHQGP9HVl3bY1a+bVZAPfYqOWBaAGgU5GMBoKrWFH6Ma0+7CqK/sJ/DK/faQBxWLUlY8w
	xh1ui4N0RSV6dIv8Q6aSqgH4cWumcwRLo8JCQelH9uA6TF7umuQbi4osCduoqYhnaU+QKDBx62d
	rtacowMKGhj+XdbfCbC0gSbYii/CTSwm5SbSw8yFirM/5S4TrY1o3q/mDdR6HYvuTosyBrTQLPv
	xFtc6UAtonjn58MetYk2USCiroor2oW/oYHigYg1x1BBy6p2idnvbP13ww==
X-Received: by 2002:a05:7022:b0c8:b0:1b3:a22e:b74d with SMTP id a92af1059eb24-1b5569225afmr37728482c88.34.1796259063807;
        Wed, 02 Dec 2026 16:51:03 -0800 (PST)
Received: from ydg-Zenbook-14-UM3406GA ([2001:2d8:822f:1401:ab9f:7461:de8f:c16c])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b56ef9fd16sm93787266c88.4.2026.12.02.16.50.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 16:51:03 -0800 (PST)
From: Donggeun Yoo <donggeunyoo.kernel@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Donggeun Yoo <donggeunyoo.kernel@gmail.com>
Subject: [PATCH 0/2] iio: proximity: Add ST STHS34PF80 driver
Date: Thu,  3 Dec 2026 09:50:53 +0900
Message-ID: <20261203005055.26666-1-donggeunyoo.kernel@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This series adds support for the STMicroelectronics STHS34PF80, an
infrared sensor for presence and motion detection.

Patch 1 adds the devicetree binding.
Patch 2 adds the IIO driver, which exposes the ambient temperature and
the object temperature over I2C.

Presence and motion detection, the interrupt, buffered capture and SPI
are not supported yet.

Tested on a Radxa ROCK 5B+.

Donggeun Yoo (2):
  dt-bindings: iio: proximity: Add ST STHS34PF80 infrared sensor
  iio: proximity: Add driver for ST STHS34PF80

 .../bindings/iio/proximity/st,sths34pf80.yaml |  86 ++++
 MAINTAINERS                                   |   7 +
 drivers/iio/proximity/Kconfig                 |  11 +
 drivers/iio/proximity/Makefile                |   1 +
 drivers/iio/proximity/sths34pf80.c            | 369 ++++++++++++++++++
 5 files changed, 474 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/proximity/st,sths34pf80.yaml
 create mode 100644 drivers/iio/proximity/sths34pf80.c


base-commit: 92c9d64c0cf749c8369403a32630562f0e855a6c
-- 
2.53.0

