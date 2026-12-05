Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796511137;
	b=VEEz4HLs3Fn8BkwGet20c8ufkorCW8lqTJRoPTgOmTTfGhpPokOSKe/zz4RbRpvBA4VV
	 WhUxA0XOop2622GRYZhZZBRYIB+mNh89Ws+FukvskH2yD8iwFzvTNjTcwPcOZPwGjfw9P
	 45N42RDQmphIc0BiigSP3xDWBFJZkAPmvjSsQ7CSIvhYC7vzBXD8b9Am/wYs6tPXwGjzq
	 6T0CUmuJjy21d45RHh5lSWjuY1GTS3Kv+k931+BKeFI5hPO5LKXFksg4oh4zGEsg8xZYm
	 JkZzg49pQnCmvYxZ7sgycPMDnthrfEjFBzATE3E3gTTnCOTunDQ2Y2H47DpJughtBeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796511137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
	b=sg/EfrHG/lRL1eP2YH4ZAWoti/jpXiRI3hSCJP4s0Ggb1H1+UDVpf70dhcr8YKo3SZox
	 2DEVfIhaWXvo0GO620hsrujwB+9rVhw5SW36bN71iGuonT4mt5BhrOmhWIjxNqUSyqyO6
	 eNnA2IOv1wBDCHR7LquLw8AGokK1daWVY1c91YahWGiFJVt66xaKF4ekpZdkgiCapxIP7
	 ZsziYR+TosSoM9YKdTISrrzRYrBb1JOuX5SHLY2rcLn8BPR1mKLKEVv1gIgkoh1gSO7mO
	 lwZMlZcwAtGMtzENA2tQbqHylfeBOaSipW+p2JrxicVTZKdT1tK26E4WHL8UBfaryiQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b="KdQ9Rr/z";
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBC97606A33A
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 22:52:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBC97606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=KdQ9Rr/z
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bbd2c5931bso14130805e9.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 14:52:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1796511135; x=1797115935; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
        b=KdQ9Rr/zWqYNgwTlYp7mTIKsq5Skn/8gHajlr+2IsER8O96bvECePU64cXKU24E2AF
         YrqrMl50/Dr5ySTivIR9thCx8o5tU+qbtO2q+IQnfbONsW7uh0JJGUDBmHM3VI/U2w5s
         OHbj7CQoKdLZWYnj7Fc2/+jekMnvsChqANSL+PRW6+/O/iEVYOtkSj1sS0V2yVuvNnVR
         Gm2ayY/4+N3c9De9TdupeI69KDWROoirdXjGp3+IZqLhPw/6jXH+z3NI/Gmo6QGfczb8
         iB8ddmLym0FDadwOBAGqYhYyiTPfqVfxUbxZZ3i5NRRLkiqwpKpZr8IqxNW6I+uIqIhT
         Rahw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796511135; x=1797115935;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AmL3Hpq9nMa5k4Zu46MnQfehw6hnyXrXBCB3LKYf8Wg=;
        b=KlEES0oM8diQw1xEcm58aSVglY7SveoAvzbUteM5TWeAuH6LCYEQnQH3xkW6lDoaIN
         L5Ey6RUxBGWYNCKBshwck3o/m5n8lqiS3jGqcFeQxMpMvzfX0iqv1B4402QHunFVW6iH
         yeDwgfcMprcdFrxvKeqae8IFbpMqooWP8pXgkf0svX7/0d0FHbttBTB9NWbE1ey6vVHW
         zgD/foRTovqfFKF9bF4zdBUpXd30Ka+8k0nnY1L2akTGIqzsy2XDN1/kSkyKBbxjTo/a
         nCzUpWbCz3hT1dZePT1Q201WjNljtF2rQn51tzbWahki9kXtcrNDApJFtkno9BENzsqP
         uMvA==
X-Forwarded-Encrypted: i=1; AL+hErE5xSry/VZFfil4R0dddH7TrbOO0aVgxPGkGJz5fvycJz8yIH4I2l2gQ4v/9BRsODj4PSaU8f3fHCIhHkI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+VjEvHl06ScFcknmEdVFMfXMEmr+aac9efbEQKO/zLz+Clij7s
	CWVgFUgO09uTTN0S1KLrEP7AuZGSflbcK1zg/XA9UwaiLin5tvRE4drao/TlFsdg381NylWvMV+
	Jki28vqmj
X-Gm-Gg: AZFdTZf9EDQbPff+kN5TQ0QvOVl/oeowNx6H6OOh/H+kmkVuGmNZPUaP8Gm2uJ/G6ju
	TNtVNHy/YRKqWU8Qvquti65u90Rtz9brBNhLb58Rg+LKW86mckBeAtDNOUcRPqfiYMksw28tlVH
	PacAf9UlhkEAzaIPOPOF0NOtlvY3+ojOzZzUID4Lx+CxrMFUn9I+TQVXGfL8RSCkCoLVKvRCfLy
	6Y3I/fvS+zEm4A+Ck3feBtPj7zsC7GyvH7k22gJW33O3CTIkFeM2Y5tV7Iz/huCSQRiguHrAuck
	gsBSumZChdiY7G781cfNb/W33bheyxVdPR0mPLaN1xu0zu6m9cdcXSrYY/g8lwHqq18jY40GqOu
	C2GssjWgw4kEhjVu31gWSBRcg5kCpTr77J9P8p1YY3A4e1Tr1hgrqCNmrhpfUdX/eUxVT2Jmf57
	yE26u5q/D3JySIGO0X4kIy4LxRA6PbvAEqcX1PFDpzDve8ZuuII5Rea1xpwSrqSXGpnUf39dC52
	JOsgD2qSu/2rF1MziQGqS+8lesDM4MG6NpwwtOd8AE8943IPZL6ZVIm64+paeNhAo8qe5TylilL
	+xeQjkYSlgPnRb8ywAJNHMf3ls8LqUT5mRzDNUQSuJbCF4C5+BuyCzIn3nquqfrS+gDG1OGP
X-Received: by 2002:a05:600c:8b42:b0:4bb:6b6b:fbaa with SMTP id 5b1f17b1804b1-4bbeb8acb65mr118782685e9.16.1796511135300;
        Sat, 05 Dec 2026 14:52:15 -0800 (PST)
Received: from [127.0.0.2] (5073F89B.static.ziggozakelijk.nl. [80.115.248.155])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a2e7sm163082845e9.2.2026.12.05.14.52.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 14:52:14 -0800 (PST)
From: Michal Gorlas <michal.gorlas@9elements.com>
Date: Sat, 05 Dec 2026 23:51:39 +0100
Subject: [PATCH net-next 2/5] reset: simple: add HPE GXP support
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261205-umac-v1-2-0796aa6e51c7@9elements.com>
References: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
In-Reply-To: <20261205-umac-v1-0-0796aa6e51c7@9elements.com>
To: Jean-Marie Verdun <verdun@hpe.com>, Nick Hawkins <nick.hawkins@hpe.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Marcello Sylvester Bauer <marcello.bauer@9elements.com>, 
 Russell King <linux@armlinux.org.uk>
Cc: Tan Siewert <tan.siewert@9elements.com>, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, netdev@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1698;
 i=michal.gorlas@9elements.com; h=from:subject:message-id;
 bh=z+ipZzwI9Nb+alHlXPhhVdFpEyagvOXgw2vRpkMTCaA=;
 b=owEBbQKS/ZANAwAKAWKaksyA3pPLAcsmYgBrFJWXVLNY8W9cTm4GHob/zqTv5efmKFlTAGF9U
 eXNfkyiwwKJAjMEAAEKAB0WIQTgoC0bQQLz7jVH2W9impLMgN6TywUCaxSVlwAKCRBimpLMgN6T
 y5CUD/9exWPCWdtIea0CxLjgKG4nmFNxGeV1+DkPkiFMiTP8dGPrOyMhSUUiO7AM65aIUtulPz8
 I07VqpkcEBAeSCz43yziHezj47zI5JVfgPMqi6619OiBHKoXjZcG8VSgzWHjKD6CR8MI5MnsI5R
 BCi1tD2UxoEIiiJIb9Q2XcBmlEIyPYn3gqUjWLfKiJvacb+33xdrZEqnMRW/OedlWAD+c4xwXHI
 VZBa0mR1UFG3CZTsy9kbS5Z+clIw61063GEvK08NzDSZe/wtCRXsedg50MVoboUtNNPuvFD+PYY
 yrFVVZgI1/slNE5JERLz22KPu/6i7fYJT1qSnTLiUVRzYs4HEqkd8A9ZmvuvdvCtEhe+a7l4ecM
 0a8XQJu5cImBgQcU1x4HzZ9sYcgCZFG48xV92umAHwKBSckK8HSubY1wgqa/yC15diVT86YNa/y
 gBOtBK/L+/jXPD/Z0quTNMVc7ORJiu0cUeScAeAsSr9H89o8kMztAHJotqcAtMMHqSafnxF8hg/
 ekk4XFv/Ds5vtP14Fmulg0xAWgegOZRYVwlMrLyoKaauOIlmGl4pnQxNcinKWhNhXN2REeC3soi
 SshCw+QB+v39Nou2hT7iKf2O1HjdacF94Bcuzl/thBjC+4Kgf4pl+gvR/tOg6oqjeFt6xw0HDZh
 sCWxq3lcMQ5HXaQ==
X-Developer-Key: i=michal.gorlas@9elements.com; a=openpgp;
 fpr=B4EB74EA41969D1140A4D1791596726986433F8C

Reuse reset-simple driver for the HPE GXP reset controller.
It is used on the GXP SoCs for the UMAC controller resetting.

Signed-off-by: Michal Gorlas <michal.gorlas@9elements.com>
---
 drivers/reset/Kconfig        | 3 ++-
 drivers/reset/reset-simple.c | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/reset/Kconfig b/drivers/reset/Kconfig
index eda9c698a95f..fb20f52451fe 100644
--- a/drivers/reset/Kconfig
+++ b/drivers/reset/Kconfig
@@ -297,7 +297,7 @@ config RESET_SCMI
 
 config RESET_SIMPLE
 	bool "Simple Reset Controller Driver" if COMPILE_TEST || EXPERT
-	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC
+	default ARCH_ASPEED || ARCH_BCMBCA || ARCH_BITMAIN || ARCH_HPE_GXP || ARCH_REALTEK || ARCH_SOPHGO || ARCH_STM32 || (ARCH_INTEL_SOCFPGA && ARM64) || ARCH_SUNXI || ARC
 	depends on HAS_IOMEM
 	help
 	  This enables a simple reset controller driver for reset lines that
@@ -313,6 +313,7 @@ config RESET_SIMPLE
 	   - Allwinner SoCs
 	   - SiFive FU740 SoCs
 	   - Sophgo SoCs
+	   - HPE GXP SoCs
 
 config RESET_SKY1
 	bool "Cix Sky1 reset controller"
diff --git a/drivers/reset/reset-simple.c b/drivers/reset/reset-simple.c
index 85e3ac55cccf..d1d4c471b181 100644
--- a/drivers/reset/reset-simple.c
+++ b/drivers/reset/reset-simple.c
@@ -155,6 +155,7 @@ static const struct of_device_id reset_simple_dt_ids[] = {
 		.data = &reset_simple_active_low },
 	{ .compatible = "sophgo,sg2042-reset",
 		.data = &reset_simple_active_low },
+	{ .compatible = "hpe,gxp-reset" },
 	{ /* sentinel */ },
 };
 

-- 
2.56.0

