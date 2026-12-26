Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798304332;
	b=Nkj7az9hQboZquER2eouUUvLGL2IfGRvwq53Cw0sJXWxBEZx3QGCqyEeJaeFG3zRlf2n
	 91WYK5wszHiGdkbBn3dNyWfmuhJhsKEsmZoccZH7vAgxUJmPo6uXmogi14lo7ZRzyQ7jp
	 GW69AB0I90hZrhZrsZn5HS4M0xQG+Ovg3wRkgVMabjQoTJUDLt+9l3zvsByj/WlGjVGxg
	 YrVS7VGXjUodMObc5OcYmMHAu+v/mA98wqxXwzgsHT2xGapfx3fcKm0aGAnaLnp8ebooz
	 MLgOJrtMX3PTXkP6EhTzLrtU/gWrLCIwfAqu537Vk+bwFjPeTaT4zj9EhUNk07yHemw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798304332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=htMtjA5123Gp554fxCqXiyK0Wn7CjMQ0DGDAanf6w2k=;
	b=PcU742iyBAB4TMd2tf+jmXZr/cNNdGPXuCkdz8Y71JxnK0QoWTWnODvZqj/LooONhd1r
	 YZmQJBlQaVB0HMSTrUz5rMNcFlB1rytd8uL6K2t6uKtKdvWRgmlR1cU5TpckUxwV6Pve4
	 f8xRDWpKgLQladILbixuwO9i8xE7r3Dsnig/lbuPwG7HoLbhPemnLSMjCcFdOKczxmk/L
	 Sfv6LCBo79o+xiHTh/7+vvEjJJijSAZ+Bq+fYPUXjFV01w8mNJxnxR/UjZ1LzARX46VcG
	 uJCJudIgsD00Wcot6fPNxSeFiggB2NEG2v15htxElYoA8uw8rureJRgTpTMZcPjrlYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVlUFnhp;
	arc=none smtp.remote-ip=209.85.219.53
Received: from mail-qv1-f53.google.com (mail-qv1-f53.google.com [209.85.219.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3F15606A31F
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 16:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3F15606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GVlUFnhp
Received: by mail-qv1-f53.google.com with SMTP id 6a1803df08f44-92489d5040fso36060226d6.0
        for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 08:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798304331; x=1798909131; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=htMtjA5123Gp554fxCqXiyK0Wn7CjMQ0DGDAanf6w2k=;
        b=GVlUFnhpdLWh9a2gT519qV6ygBytgsHiGJkoNsWvPhfmlXHxltmviijreXhOJZfWWR
         lUkzV71dE5nUxDdFNx29SrWBrthu6g/AoDSt1u7ztg5uXP2Fi6n3Kxc2eb1lgQ0MKh8V
         9xEYOz85Dxq7cU7cGo+gyIP53c4u/Q7BXkhPylBfklr8mkjq3Q1O7GUATb8Mx5Y8q0Ah
         oziTu26M9+ZH5c5BTVADP09f5sT2sq6Q/MtSZ9hSnN/zmHOOE7qSMaJQWMkiZz5wd1b1
         DT8HfxCxEK+oq5HAZRzVmeYXs55cQG5cOm+Zy6NrAd6Za+tLHO3cdEBYuJowXKjij3Do
         d7XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798304331; x=1798909131;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=htMtjA5123Gp554fxCqXiyK0Wn7CjMQ0DGDAanf6w2k=;
        b=m4v1qAul7D0VnlUiRElZRc87Ua6lNCA6Pr8//vkoY/vAz9jsXiR6zJ4KrAEoNhBpXb
         zqvZ7k123u81kC6IstV1E0ZhfTknmfFqL3IXR5Im9Q7Jbkmk+LycqZGOciY0pEAmxVGM
         xMNdeeI7MJRdWlP7QBd5oEao0PM4CN+JmfPHNVye4KJo09GDwfUpaB53pDnbV8aBlhZ8
         4MK9i1qyfjpr9JYse7HoxiwNsJQRIMiY4iqh7Mj5VpOwk2IJcTqUjfpLaFRDKDYTP6lv
         oXPmSFPFtTTZPZrXOFTt4fXyyz54VT0gV52Wzv67oi225pqKt7mv8cwMy0be47CdIjXB
         mKiw==
X-Forwarded-Encrypted: i=1; AL+hErEiNP1fzym8CG8hNwnswn0Gkv8uck3ZhLTwTqPc9q1OopibAZ5hkfuMRbcND0jyKvS+5nokx54kcW9mZ5Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwDhn+omWrKNGleK9jZSAnWy0dqwPsZFB0HZGDPFSveme5ZXOy
	6wj7OtaZgBStGEkCwj0ey5lkE5upZCAqSBSiz5JzGJtJ68OnTn3PQn/d
X-Gm-Gg: AZFdTZcQn3SlOM7ELVjo675xySY0tyb5J1u3O/kYlUV/6P8qFB9mpWKRwD7hZGVWoVt
	TJzMPsesr0Ydm9jZCEdFg3OrBfHIKiitglVwdxCv1jM2zXDJeDp1FFpZObGaHU08kKjJItKarmc
	6Trps2/iriaHLc70TLLVxTNJHKZCVVcaAjfxBhw1ZzlULVbGGzUAZl8+hl19DkQPW76VKjToDEU
	ZD+pkTq4byOUf8HEbLiyl1mvrQdyhks1MrryVy8dVR1Y1YTJXWK93gi0JYv4kng7XrCzZ55sjXo
	xBw+wkK14WtdA/TjZhbsO2+2euVyZlAGj8cIE3sB6jPzXq+9BA55wER7nNdJL3R2ekqoXW8mQb9
	dbHbfHPdIq9hO6nzvg5vJuRmwtwvZZsYIvFmXTdBMRNtKr3BVQw6vsTCYhrGcH2UgRNIdxzOlzy
	bH3f2NPAp6W3TyuDpW3tyhWUoWUe5nPDexA8uADm5hRUIHpk65gFgzmOPs5XXSZ9pF+ox8gK64C
	xIa+Es5ROMRIBMVf925H4lUUSW6IkdH5xeVZSZMeIqP5WdFO5gsQWiPAaEIKvN4tqCXYvadper4
	BFW5IisN4lybekXRzCUJvqcl8QeL17oOqs54JEWfZy5FnpVJwmEdjv/1JAL/UBH68QDkZAd7hMr
	Eq+sELA/Z6GYto2QijfgfokJDPcM0czhK9K6ZY8JYikaKaDhkGtAWzOxBaelEBBDJqsJz//NnzQ
	3Z8NnQXVhSCOQBeMsklQbr4Nd3T2mmLPoRVmiqKQcp2OPf8NTLJhufEHUycYlSteOOVIsxlFlvX
	wY=
X-Received: by 2002:a05:6214:248c:b0:921:d25f:bbbf with SMTP id 6a1803df08f44-9249fc7236dmr274138966d6.12.1798304331012;
        Sat, 26 Dec 2026 08:58:51 -0800 (PST)
Received: from cachyos-mpg-x870e.home (bras-base-toroon0418w-grc-06-70-50-140-205.dsl.bell.ca. [70.50.140.205])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9264c9049a1sm113383736d6.31.2026.12.26.08.58.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 08:58:50 -0800 (PST)
From: Trijal Saha <trijalsaha2012@gmail.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
	Sylwester Nawrocki <s.nawrocki@samsung.com>,
	Peter Griffin <peter.griffin@linaro.org>,
	Linus Walleij <linusw@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	=?UTF-8?q?Andr=C3=A9=20Draszik?= <andre.draszik@linaro.org>,
	Tudor Ambarus <tudor.ambarus@linaro.org>,
	Trijal Saha <trijalsaha2012@gmail.com>,
	Marcus Ramberg <marcus@means.no>,
	Luka Gejak <luka.gejak@linux.dev>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-gpio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/5] pinctrl: samsung: Add zumapro SoC support
Date: Sat, 26 Dec 2026 11:58:36 -0500
Message-ID: <20261226165841.95848-1-trijalsaha2012@gmail.com>
X-Mailer: git-send-email 2.98.0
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

This series adds pin controller support for zumapro, the Google Tensor G4
SoC of the Pixel 9 phones, and compatibles for zuma, the Google Tensor G3
of the Pixel 8, which has the same pin banks. It was tested on a Pixel 9
Pro XL, including system sleep, and on a Pixel 8 without system sleep.

Trijal Saha (5):
  dt-bindings: pinctrl: samsung: Add zuma and zumapro pinctrl
    compatibles
  dt-bindings: pinctrl: samsung: Add zuma and zumapro wakeup-eint
  pinctrl: samsung: Allow banks with fixed wakeup interrupt numbers
  pinctrl: samsung: Bound the gs101 wakeup mask index
  pinctrl: samsung: Add zumapro SoC pinctrl configuration

 .../samsung,pinctrl-wakeup-interrupt.yaml     |   6 +
 .../bindings/pinctrl/samsung,pinctrl.yaml     |  64 +++---
 .../pinctrl/samsung/pinctrl-exynos-arm64.c    | 197 ++++++++++++++++++
 drivers/pinctrl/samsung/pinctrl-exynos.c      |  38 +++-
 drivers/pinctrl/samsung/pinctrl-exynos.h      |  12 ++
 drivers/pinctrl/samsung/pinctrl-samsung.c     |  43 ++++
 drivers/pinctrl/samsung/pinctrl-samsung.h     |  13 +-
 7 files changed, 340 insertions(+), 33 deletions(-)


base-commit: d795f062a8d693600b8bda45ad820ac39ef2b9e9
-- 
2.98.0

