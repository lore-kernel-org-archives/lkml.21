Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764779;
	b=2xCIXOQJw+gvWLQBQcDgNOHaMYeguFfzK09HTxZDbXkMgY/uIDuIM8qJZvnxr4Pp/Qur
	 2QYDitHLyyX/9RE8m1YhBAwdI9YzXnQJuXvNEgh+Z4c3aFK35ekEWj7l4BM/UFs31L6Yk
	 sAJ/l5/U5FOMTXoGofUYJdHY+AUVTnkev/C1cy0oPxs+K3TYNejfl4zxruMtLLU2xGzG6
	 bG+vImZXs0SxyBGl57dJZXck8Htcx6ZA1QfZcUgYdFwX4JjwBHlxpC6M7utxPszNxrrGw
	 rNJYoqoCwV0Dtbc5v4r3znF8B4/UyBUtn1Ng+CxraIIVbBIGh3Y2GUWnfqeVunvD7aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=Jr14+txk/mx96aGf4TPu+Gcrfh7dsdLA08XzRoeaZiU=;
	b=foaF48zbtsuVPSvwNcP3ivmEGcanbd/ERxCSBViwSyUoSe6cmNDzkC4ErHVUWcOkQdh8
	 /JHA/AFt7MR+ZBEXpjpdOqYTNRt5bUSC5jIslY84e/Z/RRjk1TPhcU97ZNAzYJwsLmOCo
	 p4gD1VOzsGPUsW1RSswImb/R1CPu3TZ0pfmY8eRAKRwdiJ23A7zec/a6HLiTZamlI3Ca/
	 r8HlFfdz7IFAimlk6AtPQFsNJskYN7HJIeCaEL4S7WfUVCwrvGEvMAFIdYRv4aVmGw5Wh
	 LJQGhVvBuU7VBJuYo9q50bqm3XliPuBEQkc3cgG8bGfyFCjvCnqZEbbQoNwWjAm7/IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TBxpGRRI;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2FA606A33B
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 21:19:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B2FA606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=TBxpGRRI
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4aa5833c263so244992f8f.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 13:19:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796764777; x=1797369577; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Jr14+txk/mx96aGf4TPu+Gcrfh7dsdLA08XzRoeaZiU=;
        b=TBxpGRRI03xzMfA+CGfdznCn4ibgmvkCxlhAExT8ncYexiRQ+KmCgPtkZVTG3ww8pM
         eTpKxMw4bAp7K7D8GxthGra0Nzlv62DOBxaztFCDC6gKsDwI79R9EcwHvjXq1rViyC1x
         NCRmEoVG100vKq+9cF/L/lWoOtyXGKQ6v21g+rvaQX3i8FyAa8F6BGODDJyonZpdjh8p
         Re05/GEuW1jaYGOdn8kAsyFVWgpoO4WBLmFlg4DetKs+e0Cm6cHgQ4Bz5wwLw64qDs3b
         VHmOiTCq2n1GKYoBy0CHIQV4lmMV2m8/URXB39MK/xblDbfki9CZtyprUCp6U8d5z174
         tXBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796764777; x=1797369577;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jr14+txk/mx96aGf4TPu+Gcrfh7dsdLA08XzRoeaZiU=;
        b=MSjuVbLvzxZ0pASvIIEN7ipdLdfHbtSxVvyXOyS1T60jTAWciZr4FbUm3Zd3db+Evw
         A+kfYD31NYpE4DOxoAZP68K58fHI4ttxPZRCivvoZ+ZgMcbFOQDZlQgXLqYtsbc1XQ3h
         6HfldvTaB1Af7J6HHtNqTsE6wd6ybPr5q2aYBvU6q27xEpn0cgUKRmAlsNwcxJyhmbKh
         ytwUIzyn3B+NE6nghnSpJ/VVAIdj6StPDR9gBACk9bhAkJaklM6t7dd2s8eD8JPNE9fR
         EoOMLQp12HP5leQ+wLg4NyAXCxrppklQrg+9KBCnxO/iRMhCy1iW0kTZdat10EFps582
         tJ2Q==
X-Gm-Message-State: AB4q+uFEsUkybuKEvYhDhdQm1UhWb9611/dFjaTwtJzBrmmbAmG/HnLO
	7tSotPiQcN1xoIiDs9bE5YVnaxSR43G8GOmmQB9hJfh2XPnU6JyxWjfdE5DUifC2VQo=
X-Gm-Gg: AZFdTZdmS21jgwyEdV4I+5oOXYxQAO31RNeT1vb7mDyhTOGs6XqOIMyquJC3usDCVl+
	CrVDaVyhrDdPIpbjZUZ7b1WNrNskcqfv0QT0GSS2am8YOIVDhfmdvGVe6/mgxvy0olmUi5UWUyt
	vEEQaj5oSFOh69bS4txFYT7Mk6FESqj6iNhibTLySeeTiJmscIaPELAJu6x54+S4wiLM0T7jWSt
	1Kjet17yJ7M47rhwcCCfRg9siEK5LWh7eqF22/x1dgLaklH6wBesY1Nst44YpQ1spaY4gqHCzpb
	GSjGP9CCjK3dBgJsDZh7o6H7dky4YfUIYz9CgQmQI/f1G9xCYWOKDjGIgSr334h1GOhf+ZeRWtV
	noB/5XcLEflg9fykL7Y41P9PvraKnMFuIt3XvfpkuwnLiKH8CqApAetemHVHRd/d7N+Ividt8jx
	3UQmwRGSEqrzYSUiBEFWTM7Ad/dlbcUlWrrgKdSTojAYXx5r+iu27NDkM0DxeJVA4m86hnZe6zP
	SNYMN8UtNqpaZfUHr6f9mPYFExGc2GNE5qcPHv5Q82Kh7mCnGC2Cj1liuP3bdU7edIMh8DPn7n8
	gN6kmTU5xLUGAStJJVi8QLtneM85zSxNug==
X-Received: by 2002:adf:f9c6:0:b0:4dd:46df:f17d with SMTP id ffacd0b85a97d-4e049f8a500mr892728f8f.40.1796764777605;
        Tue, 08 Dec 2026 13:19:37 -0800 (PST)
Received: from localhost ([2a02:8071:6e30:8500:1d24:d58d:2b65:c291])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4e0298adfc2sm1477072f8f.48.2026.12.08.13.19.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 13:19:37 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Hugo Villeneuve <hugo@hugovil.com>
Cc: linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: [PATCH v2 1/2] serial: sc16is7xx: Drop usage of <linux/mod_devicetable.h>
Date: Tue,  8 Dec 2026 22:19:21 +0100
Message-ID:  <18e011af96593ce97741af455795c290ef54a282.1796764294.git.ukleinek@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796764294.git.ukleinek@kernel.org>
References: <cover.1796764294.git.ukleinek@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=1634; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=ZEbCT23GAc0Mngsa5xzwrTlalBpQsGBUg3SoCmJYLtI=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrGHRb/L+F0zBMwpBZ6Pi4hFOGQhhQfUkN26BSd 1K8Rq89SfeJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxh0WwAKCRCPgPtYfRL+ TpiaCACwBbZSOfV+ertWPTTngbxwZq3HFUNdGhHnNejY4MUeByYGK8q20acHthDMWeEyhR+C2CP 2fGbir6uKQxUZ/H3kM7dGh+32bNpRLY4tntmONbxfmVHv3MeuYPAUbs37DZ/e05TepY7bX50ItN lKIKxBIlM18F0Yt8Qe1BZKNVTI1E70+fboNv32gDV2arBNOZbn1wn3sKlJPt1n7sKkQU5LpIUgs 1NED+jM1kAfFWfp7anzDnlcF/cXZvyFuD/oT/53L6GgKLx5HCZB2h6SOqP4Qn0Trc4J9JnpgfBA 2OssZtpy2i+4tFUDsUEfEV8+/d0yBCfyHWgv7u0vyk3sU1MS
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

drivers/tty/serial/sc16is7xx.h only used of_device_id from the various
structures provided transitively by <linux/mod_devicetable.h>.

The consumers of drivers/tty/serial/sc16is7xx.h (i.e.
drivers/tty/serial/sc16is7xx{,_i2c,_spi}.c) only use of_device_id,
i2c_device_id and spi_device_id. The latter two are already provided by
<linux/i2c.h> and <linux/spi/spi.h> respectively. So it's enough to
replace the broad #include by <linux/device-id/of.h> in the header.

This reduces the amount of transitively included headers (and thus
useless build dependencies) a lot. (Supporting statistics on top of
next-20261124 for an x86_64 allmodconfig build:

	before:
	$ wc -l drivers/tty/serial/sc16is7xx.i drivers/tty/serial/.sc16is7xx.o.cmd
	  71313 drivers/tty/serial/sc16is7xx.i
	   1387 drivers/tty/serial/.sc16is7xx.o.cmd

	after:
	$ wc -l drivers/tty/serial/sc16is7xx.i drivers/tty/serial/.sc16is7xx.o.cmd
	  70392 drivers/tty/serial/sc16is7xx.i
	   1330 drivers/tty/serial/.sc16is7xx.o.cmd
)

Reviewed-by: Hugo Villeneuve <hugo@hugovil.com>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/tty/serial/sc16is7xx.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/tty/serial/sc16is7xx.h b/drivers/tty/serial/sc16is7xx.h
index 9c584d6d3593..fb3b23ae2aff 100644
--- a/drivers/tty/serial/sc16is7xx.h
+++ b/drivers/tty/serial/sc16is7xx.h
@@ -4,7 +4,7 @@
 #ifndef _SC16IS7XX_H_
 #define _SC16IS7XX_H_
 
-#include <linux/mod_devicetable.h>
+#include <linux/device-id/of.h>
 #include <linux/regmap.h>
 #include <linux/types.h>
 
-- 
2.56.0.rc1

