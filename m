Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916516;
	b=1AVw7oKaupEoSBQ5G2E36eB3V9zStOb375dQO7A8QKlIX4B1kplMlK0jLPrY4kZls2az
	 RWgdrSC7P0glRLloFAGhr0f6uHh+03imIWS3J7W1hHXoaRd2tsFmkAZxhg1eJBo3QAuZH
	 VjU1T4x0tduzpMzuK4z5qhcUNx535wqs7em6L0IXnj9/mLpHYt5rtPj6jg0Aipun+Wbtf
	 gOnr+E09S1Nen8Tz5FxITCD7uWxDaSkebzQUYNYgSorHvp7OSl+ga/Ahy293f6z9LL/4z
	 +EHkeypudAFOcFJ4B5/Fit2uj6/KAB2Z9t8e7j89ErQuqdgzgo8DoxuwPXwLXY1ysSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HaALZ9NZHNcNs4d9tEaC8nv8AgMN/B24wuE/leSUP94=;
	b=EjvOBKXgjchxbxQ9G8XlGcmLWFlzJ66aB1/y+VxF+vCfU3egPXVpejOl7oqPprHyop7S
	 FCNDxrKAdT6ldu6XfAIxwtuidlCBUpUN6AQHPHNzRnMHIrGcTlbyla1HE2JOJXjkUVvxH
	 YEw+kOPkkoAElQ+xHSwSmAp4vuLK8B/rXqgCluP0DpCNLUPxjyku6CA3AVPf1HxSIGB5u
	 o/PuKFlNNNQ8s26Q3R3+FVppf8HeFq0kcvUNfRoDo/WD17qUOqQrGbW7surU0tmFg7pBZ
	 UkiddBl+9PbAvk3pkeYk+vM6hia0kQ8mMj7D5BFVoiDfGQGeWKCnJFGPOJP/k9cHNtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MlZnCm1w;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EF49606A329
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:28:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EF49606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MlZnCm1w
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-ce16b3e3f93so406451a12.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:28:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916515; x=1797521315; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HaALZ9NZHNcNs4d9tEaC8nv8AgMN/B24wuE/leSUP94=;
        b=MlZnCm1wyb6Rvr4orVZI5ZT2cGtZ+UNfHUgnP9Uo2nw02pxp1MYsIBUDUSIogwkWOi
         VwsuSh86l3iIrpPKyVerk4hYXzZ0ejlS0r+OYkRCBaAiK5AjorD4MkZfBIt7InUtoxhs
         R1mgiOfwzeT4bYtPIXuPHZCaUn7PZO+RYB4qKUGAK53FnK9bxJfBQ1yRew9YwsR9ct0a
         6PhAbFT3MBlRIeKt9Ko8qpUz5QBWeV48g/AO6DwTwovAjKZ7VxpV6fCFgK6CuEi7o7SI
         vsFoiEERs8qjuZdzDzanFEMxbFRB9UQkVPXcVGz1NfUSfvncOLlCCKS+qCKJ1OmuWxF7
         nvuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916515; x=1797521315;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HaALZ9NZHNcNs4d9tEaC8nv8AgMN/B24wuE/leSUP94=;
        b=oab9OBoOUg1y4z7sfZd+XKfbqR31yy9PC+mS/pISJ2SvBd1jUxhMYUlmdgKakJprET
         NxrSHFbPQhG6umVWqJBt7df1aGKS1IiXGCtw2TUepRnQXGfP41odMdS6fZS8VNMqR1Df
         tkt5tW7L6dGwQg7ZopuJ5YAgk1KLvWksVG5s4t4F0RmWxzqQOVUSan61JklswEtT3BMG
         Rer8HNQL1EVfoTGr554cNKjgHFsX2KZwez3kajcfc/x4feziK5OD+exrXw9ubLMunH1g
         1auw7ETKPVYhRp8hcVWNc+yS0SIVdFD8lOVSKp8cwfHgFlV2YQpl/D6xNYimBMfFI9l5
         KW+Q==
X-Forwarded-Encrypted: i=1; AL+hErGhT8b9mJCKJzhlRCR/sTnJAZCTACyL01qqVS5yv90TSOFpAUZJkL8BrSxZxFdNyu9aSRkL0PrL6xHbeYY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFSpQdmkgrifuwAMRiTqZ+nOnaIwCt+cN65FDbqX1U8I3vj5/Bs
	5eouKoE+jvKjuZ68oQ79zPW7QY8Eh29Xgye0irGfZZYK5IWgcxTLDklV
X-Gm-Gg: AZFdTZcz/C+dkpPuaA7oSqHubBg3VyAK1IqZ7SnMEgEO8a3KVCO3XT8PeC63mrPrh5q
	Qvk7cO6/p4Za+eW2piyO9Fz7GjDuDH1Z5ftUXw1G/muvFtmE3RkIkQlYIXR3m+64NgMXARqza1V
	srPbB68ZorVZQH1QM7sQ0CWJyxvV0ktyFB/uf40+O/o6zzKoVvM0iXvv4i55YV2SLmWkcD9LTr4
	uCXe8PIAi9FleZ7HKA1wDcQnSoMASN4I17F/ObS5pTofzE9PNXjUt8wOGW3qZmC8z+h41bjhO/s
	w+Zc7XE15WtzdnBynLlnpjP3aNlFkZSY3WcNTqGHfyNkxXJzIUvDtkdu8HPwuNxK8SH9RyiSjh2
	D2Bhjo41VdLTGXqzwOwsFxDEQcHCg3OTAhrQFG4peYbcLhFRZ5yMz5C62rwq2jnFoCUfxWwIXWW
	DtlkMtEnfz55pD6HDNluTTProwxx94Or8nKhgcl1OlDfUM2b8WGMbPvlqGfPmdm5urGfgRZaQRR
	5EnLD92FNmde26lUIhbvaEH/YtEhkz/8Tg8nm88NhE0n/Tplkfz26eTTiZlEjtZNSZ8zJi0KEDP
	3NL52xMgzByzmmSo+EUYUym2
X-Received: by 2002:a17:902:e547:b0:2ef:dc24:c726 with SMTP id d9443c01a7336-2f42c595ebfmr63772395ad.51.1796916515570;
        Thu, 10 Dec 2026 07:28:35 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:35 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 8/9] arm64: defconfig: enable ARCH_PHYTIUM
Date: Thu, 10 Dec 2026 23:27:30 +0800
Message-ID: <20261210152731.95070-9-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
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

Enable CONFIG_ARCH_PHYTIUM in arm64 defconfig so Phytium PE2204 Device
Trees are built by default.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/configs/defconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/configs/defconfig b/arch/arm64/configs/defconfig
index 7b4985b29b21c..704713ad96457 100644
--- a/arch/arm64/configs/defconfig
+++ b/arch/arm64/configs/defconfig
@@ -67,6 +67,7 @@ CONFIG_ARCH_MXC=y
 CONFIG_ARCH_S32=y
 CONFIG_ARCH_MA35=y
 CONFIG_ARCH_NPCM=y
+CONFIG_ARCH_PHYTIUM=y
 CONFIG_ARCH_QCOM=y
 CONFIG_ARCH_REALTEK=y
 CONFIG_ARCH_RENESAS=y
-- 
2.47.3

