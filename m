Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796222616;
	b=AvUwBUX6rq8AFxWVfX6BmtEliakRA0xLLN181NOLyG32uUptnkFkUOW9J9KQKBnclmNk
	 oeNNaSQ8bj1pHBaavJ2EEaSljPuC7XjW88jTFZ0rQkcOCNP9xIQcwB0pjl7A8KdFvYYTa
	 gIGOvbHlspqQ5Mno9qkTD6MPsTwNmxSJ/KhjsRErYG7zmCsTqKHftw54L8FiZ++ES4S0a
	 7yQ4e+bT6+vEsrHt8ceDSW0QxH9G2vKDEkQ/euAo061e7PtSFb/2aHCh52L69JXpdkypp
	 3dHZWwv7+/cKL5bIoh08wl71xKuMpM/6qFVfrOvS5FqgYJTX2usiQZ/g+jT0hw43GHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796222616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
	b=Go4v3pAtl0wMaEOfAIi9zSgBV9aUFmJQMza9Y5yCy4Sx1abJYMXgfvdyoOW+wDvmgF9i
	 lS9jMLb02i6L4UvUA22YH+zZR1Cw4FYuJ1Vdxt8cym6fZbNa/UlGEZkd0Qu/uWYXYuVYS
	 ArMeYCib7HKfME5OJ52QggI6Dfe03xr+FKSb45JB32Sa13Gpztk425IKg5nW9Ysj+7q+y
	 V5bl9+LSgssjqknXEm39HkSQivgQG5M4+MGpsYVjLZsD3Ea2f2iZ9m3NFVkKHV3R/j3iF
	 ExSPPanZWRQ/63N6NdwwkrvvWhAHzcq4T1/FtX32KKFgrFPILQRgSrz76kdMcU5wIdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tcib6lBa;
	arc=none smtp.remote-ip=209.85.167.45
Received: from mail-lf1-f45.google.com (mail-lf1-f45.google.com [209.85.167.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACE4606A337
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:43:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACE4606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Tcib6lBa
Received: by mail-lf1-f45.google.com with SMTP id 2adb3069b0e04-5c1a3374400so10726683e87.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:43:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796222614; x=1796827414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=Tcib6lBaKyNO55W3x2hRiYk44LJz63wBtfKfrzFkZ6BkaoGJLRKRli32oIXNyHvmR3
         duVFYNxJqesRR7dDTfK3g2SK1dq7NHrvC+os7fzKaWK+ciXBVALOeYPC+ZxD/KLoZYpZ
         YNqGl9uffZgNqJD7r02D3Oh0q2/dO8Ak1tM/k5LWHczsfDe+h7OTCV44NWa8fzEMYKfi
         oXoRDsE3oB6BqRFPiDOziyiFy8hTZ0gPVBhMMWdGqjRne2Z7zQD1qPMt5U45CFUII7N8
         fTAkUVeAO5FkESRvTrGYR8pXVLMpr99n5JjDzgq2Ugi4YDNL+//DvR6STFxoAI8jQGor
         cnZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796222614; x=1796827414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Bsh30DvD4dl6hdEqW7rttLHSnbuBwkW1mxeTuDyZlIY=;
        b=SK/boRlttxkex/k4NLvRPZWlJMpBvJ8bkjom9QaFwK3OoQcb3G3DaMbWUdR4uARSYc
         m7Ur3Bv5Hz9vqtdlYTm77ewcKjvjR91k0wfOa57Sthm00b18KO5iwxeu66YvGoG9+fy1
         6rRXJfgu8+8wCUEGXd3jNpKEnMFas1qsyciE1GtwhzoNbLomiKqpeodTnj0Y1FfHS1v8
         opLRX8HodNGPuSGoCEdpjDCNvcttaS0pGqYu4ctopmIgTDQ/Tn+pUiDf3GhPSCjDX8nD
         wgfbQIEtm/0qSlF//INb7xM33T25v1onD2s837Hn92bJfBzRjm9J8Qx0J3ci0gprlnT7
         QCcA==
X-Forwarded-Encrypted: i=1; AL+hErHja7fUKpQpaVc0sr+54UgAdXIdRzWXfAh2IZIeTeIO/3bal1sNUff+CWcIT3TuHRQzwsTzrk6sdvAx0ps=@vger.kernel.org
X-Gm-Message-State: APuU4Z9y9wOV178ln1yMRy0TWsv1vx9gUTkALNcl0S/GACoYBF571Vcv
	4569jm3VC18altJRTE/Bu9laqp5Gtf7YyNx6P75WeHcwJGQJQHyuVBpK
X-Gm-Gg: AZFdTZek2oXmlH9Eq+vizbBMWQ4c6CEnzs9EpXT7lK8UDn4VOfIJHIuu4XFWwK6RGO8
	B59OqY1GoiL0HmSAKzxxwXu8L0Hd6K92Yf5fHqhegrj9uWp9fT+SpgedYiRSuEKlYuZWCOMa25Z
	g0TvOl/YP8yUYOgdo1rvoN0T3KPF3SPfcvd7pPzRZC1yJp40P6ilPyBPRruEPVQMq+cXzkdc+wC
	C4R1bPkpHyfptzvir6q08LR6Olilg1l4rH4ZKYM4a+FAZf8X1K5VnjouOkycGUCuq2Wv7Ms7GoM
	xZRV1VJa0J5WWAbjxbPqY/TrSI9xd1OgIr3N7B3+2e/3Vf69LhJtdUXhNpDa8ag+mZAHBbV3F3t
	yQAbNRMTpoFuuId6yYeB06JcxNWoRbOSSSph5MJDFbMfZX/B3sbgUlgM6jLAVO1MwL50O+GeqC3
	OR/BL+Kfs8KlsJVHwmL/L5JFvpufJQChRb2/vf1OfE8AdvoYwK8C2xL9Yh12+LqvyDEYQPX8fOl
	CAFmWnhuS6J0vPHr8Bl8sUtErla5XzZpzuOars2NFrXI2TG7SfanQoUchqo5CZRz/bB5jGmEm5E
	fNPSvlV32mftGouJwR7GYCs1rYTounFXULSiOPjohKc4h+E=
X-Received: by 2002:a05:6512:3d10:b0:5bf:aa60:26ac with SMTP id 2adb3069b0e04-5c1bc86137amr11829662e87.67.1796222613972;
        Wed, 02 Dec 2026 06:43:33 -0800 (PST)
Received: from NB-6746.corp.yadro.com ([188.243.183.76])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd017708sm9585066e87.35.2026.12.02.06.43.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 06:43:33 -0800 (PST)
From: Artem Shimko <a.shimko.dev@gmail.com>
To: andrew@lunn.ch,
	hkallweit1@gmail.com,
	linux@armlinux.org.uk,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	maxime.chevallier@bootlin.com,
	pavel@ucw.cz
Cc: Artem Shimko <a.shimko.dev@gmail.com>,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-leds@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net-next v8 1/3] net: phy: dap8211r: fix kernel-doc comments for extended register helpers
Date: Wed,  2 Dec 2026 17:43:24 +0300
Message-ID: <20261202144329.3167956-2-a.shimko.dev@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
References: <20261202144329.3167956-1-a.shimko.dev@gmail.com>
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

The kernel-doc comments for dap8211r_read_ext() and dap8211r_modify_ext()
incorrectly state that the caller must hold the MDIO bus lock.

Remove the misleading sentence from both comments since the functions
lock MDIO internally by themselves.

Fixes: d90265e75584d ("net: phy: add DAPU Telecom DAP8211R(I) Gigabit Ethernet PHY driver")
Signed-off-by: Artem Shimko <a.shimko.dev@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
---
 drivers/net/phy/dap8211r.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/net/phy/dap8211r.c b/drivers/net/phy/dap8211r.c
index 0bf770f8ebbb..1fe20efd394d 100644
--- a/drivers/net/phy/dap8211r.c
+++ b/drivers/net/phy/dap8211r.c
@@ -69,7 +69,6 @@ static const int dap8211r_internal_delay[] = {0, 150, 300, 450, 600, 750, 900,
  * @reg: Extended register address
  *
  * Reads a PHY extended register using the indirect access method.
- * The caller must hold the MDIO bus lock.
  *
  * Return: Register value on success, or negative error code
  */
@@ -97,7 +96,6 @@ static int dap8211r_read_ext(struct phy_device *phydev, u16 reg)
  *
  * Modifies a PHY extended register using the indirect access method.
  * New value = (old value & ~mask) | set.
- * The caller must hold the MDIO bus lock.
  *
  * Return: 0 on success, or negative error code
  */
-- 
2.43.0

