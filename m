Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985028;
	b=krWZtudNtnPwz6n7q8rhvFw6G6CEX4ENJuquR1sG79+T93MVXx/BO+wlUsjdaICYuC/a
	 KM5Msntlfbwb2veH71vTKOADqlACiI/eUFS+xsRSinX59umx15rAWnCwk9EmjH8tf/ijJ
	 MaDtrPhD1E7gwgjBHqmJrcBUOqylSwS7jKz5M6dZ/us0vkAZPBjJT3bDxHUuCKwaOIxjX
	 m3AMXiY/6y6WaJFLxYggjly+JyqsQlGEu8l4nhSnwiSAiHA6sY/uUEYy9d8vNaRlg1XnV
	 i+G0WK2QgGFDCx4OloL7B4UYzyr/A9qxopqW9JEyD9NSfRL6BCmUxDmD4Oftw3J8v6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985028;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=L6QynAhwPm/ehpLhj7VQkdz7m9cvcrtkubdZZGH+Gvs=;
	b=h/TwrbxG/q1vdh/REpdgWQ2qBh06t9F2CUydQpw1imCEASE9DYS1waAPpkOVZGLJA3ZI
	 2txcthZZAfbavj0P47EOVwFNua4l9+2i3lTaj0YGUin6su5guYFkRsd9DuipEhs0X0cV+
	 zBilrlv2PmLXgf2/NVBFpSvpf7myHEQI/cqeoyThYLx5c/Awt/NgAdZmnOquQcnax/DjS
	 vVLF+Vk4sudkKjcu9BBg6/O9fyP30CxlGUR/JVWeHa3EUGgli4KWme+GTwD2OSLa7M5EW
	 t++HaoU+F0QyXoyBWvP9CGzRlwX06rszBbnZLd9JyNbjp80P2Xx9uB02pjhXA4yfVIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M00rg2SL;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30946606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:30:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30946606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M00rg2SL
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so472536b3a.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 02:30:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796985027; x=1797589827; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=L6QynAhwPm/ehpLhj7VQkdz7m9cvcrtkubdZZGH+Gvs=;
        b=M00rg2SL6AAd7RUI4h4foUeuMWZKEa4cmESqzXgyOO8Hw2JbQvJDdHPFCDWOq8OVue
         lW00wmcwTHHERkRHC9Ksa4xK3xhIFB66oRzYloh1aTZ2uE6QV9fC3WnjzKlMd1jmRwgM
         SJ3UCmMjPqS9LfIjb2JYZo0QljENqfRjzWF3sjqxYcYMxIZDqkE0yJw7aXTpRaR1RUKo
         EoiycVYgC5jcYm7JEXGpXz7ONz0oUegBZ6RDyEDpsQ4iAIXPplRcHRmsiQmd7KoWzZ8d
         BZUINcozKopGibpoSHreJrgtWtZ1Nd0lrvriHQUOYBoNoT97pCuJmJlzJf1D65WvXRlt
         8z/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985027; x=1797589827;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=L6QynAhwPm/ehpLhj7VQkdz7m9cvcrtkubdZZGH+Gvs=;
        b=BToth4iPWBX8qn/AiQ4kp3bVfsCJtawk7jiH0tsJ+eU3esmxgqGBYvLnAJIYNMYaJV
         dBzUG9M+aBXk4B8PBsVzQ2kdiAS4xIaB2vzy2fbYD4waxPI/P1OWmBG3eL76zIQijw66
         zy3Lw1RZJUeuz64c9B28h9tCiT4z37mrHoMjLR0jqWiIYkf79r0B0YWajNT0Wlkm0WQV
         anGv/T5QJa8fsH9CL2JfbUB64lf8MQ+n3MUAibCwjqwtwpzMWXHfk/sneon/F22LLOUB
         tRsXdDCzMlcSbV+D9rNkk+X1DvnQfYlzlo6G1jduQCxbTv6Etg2lRVgMc4fyQomJT/3i
         ilpg==
X-Forwarded-Encrypted: i=1; AL+hErGQbahwrzThU9Lg1JOJoHJYxILLXvaFTMJXOraBnCf5zPAc9WKY9o1pUEHoat36DLA1/dSwxS0EW9Y4ifI=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKovrBx6bUy6dBpTihWdLl2cAX76tljnjTkol+ih2XBH1uN6CT
	YDrjQAZ8NTl9EOaq7FgkWdQps1+x/9Z8fDcihn9JBIMxAzkennmR8FqP
X-Gm-Gg: AZFdTZcjRDpI3gp7MNaFn3JkUBwIto9UBzOvNq/bsfjbBOsoQT9GgLsI2Ousgzi7oqF
	XUCcIifjE59Lze+iyBcNHgAmTtEKlzLtIifIggNC+Vjr68PuuEhdHJND+DsUUmdt2yZXDnDohLn
	wr2w7k35WBdjuIhlMdISVKg4wTTzEEKMVUmcUWvUgpLsiOiR3qqZhOdGl4A6Hr+v/osSHBFdXdg
	M9O1jo4Izll8ypdHBjrUQJOxJ0KGR/B0OETplSJogGMEQk7RDubO8rQBxAcrPHxT5KogWeDrJcU
	RexjPYT1A6f515mjpk1iVO0D5LNuOBDMVrRXHAuhXr/tZYUgL+BBNmXYL/FOjC0OEOz+buV0PW/
	3QMilCQp4gygPusEXpv7KWBMc1rvP1rHmX1maNyVL+K2HoHYNV/jxXBGxb3b/5S/ewmW6LkGsg5
	tWGZs67fx9UXNzuoh4U52ijGcTctHLu/5lOr6jdVcQ/fez/ussqbyCZWn3yqocuWenB72P+i0HQ
	+kUs8SX8s1bP1EBruWMJFpDaxmEYmRIWzgV/4I0zpKt+jtmsXjJkRHGRWpzTNGk28WEi9g2haIt
	tWRZueNiAYXOc76vHo2y429kZP/WRxskeEeuMfj4RsoooIQN9tWYYN2Z6fd1VgGc4/ecOZia2As
	wyFNy1H4zgSZfN/qDpdor4LE8yTCCfNqjQ/fvjjmuc8jY1Q==
X-Received: by 2002:a17:90b:4ad2:b0:3b3:fe22:2745 with SMTP id 98e67ed59e1d1-3b8ba80dcecmr1890612a91.45.1796985027345;
        Fri, 11 Dec 2026 02:30:27 -0800 (PST)
Received: from peterbmc.dhcpserver.bu9bmc.local (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3f2333sm1953004a91.3.2026.12.11.02.30.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:30:26 -0800 (PST)
From: Peter Yin <peteryin.openbmc@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Peter Yin <peteryin.openbmc@gmail.com>
Subject: [PATCH 0/2] ARM: dts: aspeed: add Facebook Baliisland BMC
Date: Fri, 11 Dec 2026 18:28:19 +0800
Message-ID: <20261211102821.1874867-1-peteryin.openbmc@gmail.com>
X-Mailer: git-send-email 2.43.0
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

This series adds device tree bindings and initial device tree support
for the Facebook Baliisland BMC platform based on the ASPEED AST2600 SoC.

Signed-off-by: Peter Yin <peteryin.openbmc@gmail.com>

Peter Yin (2):
  dt-bindings: arm: aspeed: add Facebook Baliisland BMC
  ARM: dts: aspeed: baliisland: add Facebook Baliisland BMC

 .../bindings/arm/aspeed/aspeed.yaml           |    1 +
 arch/arm/boot/dts/aspeed/Makefile             |    1 +
 .../aspeed/aspeed-bmc-facebook-baliisland.dts | 1232 +++++++++++++++++
 3 files changed, 1234 insertions(+)
 create mode 100644 arch/arm/boot/dts/aspeed/aspeed-bmc-facebook-baliisland.dts

-- 
2.43.0

