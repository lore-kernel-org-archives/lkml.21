Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777599;
	b=M25g3w6LIwmhF6IlzKQhKT6L4JmotzTXpYlmLmij4MY4MUrgIkkqHVbsVOw7PJbVyluk
	 v30pvEEC4pd4dawz2GGrF3jaVnZJvldGFqm5ilPPSNqhsnQPb4UPpQCBE1GrV9JeWx0P/
	 KvTPEeM5nlngEhtKBVo9762qzVwhCymbLHZ+uekdVwxtEU+X0pKAMc3M0c6RMeuaYF/mZ
	 PeQicYUPn5yKTUfKHMHpVv7Z5AFHNPjmPpsguDHGwYWGq8KYdE6lt0vYBwe+0DF400V80
	 uK9SA+UeNVzEZKqGNVOEoCnnj/Ob68h8IaX9/7TKfEB0kLKSu6gwk0R3OJAqM4GxkLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777599;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/goigR/dW/aWiAcYWRi1dKRErbqex++nqgtZe8QMzjA=;
	b=eq4ArSF0ikiwujoVszLk/JVGucSgLeUI2n/OOejYB60rpp14+tQw76ZBXt/w99b4DRVO
	 74ZwKO2cUxT0oIC1qEBcmQtfQsvJL6cHezdabmfjx5BYFBNjdaMVIJxCifprOHAQS+F/e
	 fnm3pVhZ2FsbLWAzbvabZbVQcnXFTgBIzzHAqVta1DpyAiulmaFCUmDTH+n05bMy5A6CX
	 O3eTTgS/fvS2sfOR1M0pac+MGiQiClFbE3QvsJIpu1/pbkhwkm4PIhlI8UcWHY4FUISDr
	 3OLVt1b712WtrYDLInsQmm0afqBmpn9QN6dQxnsHJn6l6spnOPWmDVu4kp6r5mPi1aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5wXh39i;
	arc=none smtp.remote-ip=209.85.221.172
Received: from mail-vk1-f172.google.com (mail-vk1-f172.google.com [209.85.221.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D722A606A334
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 14:39:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D722A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W5wXh39i
Received: by mail-vk1-f172.google.com with SMTP id 71dfb90a1353d-5f1da282e4cso802248e0c.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 06:39:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797777598; x=1798382398; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/goigR/dW/aWiAcYWRi1dKRErbqex++nqgtZe8QMzjA=;
        b=W5wXh39ipX2IrmeZI5VDeQXGcrpa3KSlo/K2eQEFpMt7Bvw6DPhmhWof5+bw939anW
         y/Lk4Dwlsxx2nRWLn+g9Mql+wuxdeEnoorFgi9bCf4qhkCgFz/EO8uiQeng6fvQ0Fkqk
         JSqLZjcQ1QhquXqtjdV3jkszEaYqfX+dAfTMDvGTm/tu4qveEa59dKE/rE6s2QFANXZ+
         j0WoUZWer5XLAiH2ocqLDMxva3yooclJKlhsnRc8HmEsPLdAgjD7m2Ce4HdqbMX6Noqy
         9LPaouvHMS9ZqjVzdHgRKJLkyw1fG0dEU843NUsSzlgR57uqXjMUkLVOrBuuMntqHm63
         Y3Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797777598; x=1798382398;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/goigR/dW/aWiAcYWRi1dKRErbqex++nqgtZe8QMzjA=;
        b=qxVF2ibjjuLer7vdTlwtSdet8YWI8mjXRZAJ3qiSSTJzrouyYg4oUKaveIP+jHZGz4
         7n3ZufA2ubP7CV7DfnuTQmtgkak6Ox5f3qb/OEw767VYC5+0OPLCXoySimAeB5G3X3rE
         CAmBfsxHWPa1SNRuUsuY7WlU2zkywnVe2UmPhgqXyu/YtWgNxVJwns88XVDt9TPmVwun
         hE08+L/QBIlXIDjLPnLW32NLfMMy9T5sYIv/BaZgSmq5GxL97pbOIcfZ2RRIZAivMfrP
         exoSrzFtSJOLzBIIR5xNr84BLd2KgFS7s2B6ukYMmeBgUGsO6VHgpZwZM7neA5VpeslP
         6JlA==
X-Forwarded-Encrypted: i=1; AL+hErFAAqisTXiXo8Cafas3sWIVoNWCG5ZfYcy/+m7LHUQ1YdgtADAaZpzEUUV3rXP05o1XrxlEyrl7BiOgDZI=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6KnA3yHmTDg2wFynUXYgfQ0V3E5XbMTjojWHd67N8jKz26erT
	H0qTCklauog6d0LYLzHr5Xqzbp/oGBjKB2m8noCFbpJoBLB13WmzLQmJ
X-Gm-Gg: AZFdTZe+ZRsHfiOpOminlmTiwUu9bTE7sQmhPVe/b0cBxFgddzabWx7gAIJZTVizrLV
	lAOKWDhQPz+IHqRanm/g8n++eSfy5tyXLiK+FrecJLjCoy5PlBX4L8jvyMW2DKtFgoH44WhHLPJ
	yvTQcjC0AIIULwR8wm7BJWhZwOiFgapSt3Q5agziLaG3OPQ9n4xCx7GQZ39ln9mA6Pu73N5C7Ma
	84DCZXsvBRgp1C+R+RyDSS/cPiu42Ki+k1nBPasNNvLD8cGTXMkoa8SaR2XzTM6lyKbLgwL3cuN
	fnY7CPBOv2/RbNKosAlBM0OPA/pBGanFbtrbkJC31oXQqlsK7rfpnRSdq0dXR2oZzRM8WSKt3TC
	XL9ANPfVAHWJOfeciKgNws/PjTOFzCWZW6h+aByB5f19k6Q95iRA8GHaSGoZPdQTj2gbUwW8a5e
	7Cel0nD41ynGAb/auu2YkfOrngncBEQ0DB3qWy3bGN4z91ASnzrSoYZ1CuzoaID44NZCz4oRR/t
	vilUsuhe3MDV/GBsOm8oCIhnXIuuGiSnU9n1xanjSLmbJzpvZgUs8Tq7Het8hJ0+3sZs5+I+4bD
	Z2OogIldidv32bTbjMDHppAhFfALs0n5NPWLJjcKcNjGyEFJRhbe0nieljPDL/ija9TKZp4tYVp
	ZUlsZhE5p/mjZE+D4sVSKGjRin+AOBGXU0ngj8FE9Lu/4X0BkrDRkrjrgyzZx+uCHpKrACPyLFJ
	MS7YoapEP2x/H/TqT3s9FrfMQ=
X-Received: by 2002:a05:6122:2c2a:b0:5f0:45ac:37df with SMTP id 71dfb90a1353d-5f1d4b38d64mr1029538e0c.4.1797777597697;
        Sun, 20 Dec 2026 06:39:57 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d8f50f86sm1095160e0c.1.2026.12.20.06.39.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 06:39:57 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Russell King <linux@armlinux.org.uk>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH 4/6] ARM: imx: cpu-imx5: return early if of_iomap() fails
Date: Sun, 20 Dec 2026 14:39:24 +0000
Message-ID: <20261220143926.15706-5-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220143926.15706-1-davemadmaxxx@gmail.com>
References: <20261220143926.15706-1-davemadmaxxx@gmail.com>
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

In imx5_read_srev_reg(), if of_iomap() fails and returns NULL,
WARN_ON(!iim_base) only logs a warning and execution continues into
readl(iim_base + IIM_SREV), causing a NULL pointer dereference.

Return ~0U when of_iomap() fails so callers fall through to
IMX_CHIP_REVISION_UNKNOWN without dereferencing a NULL pointer.

Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
 arch/arm/mach-imx/cpu-imx5.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/cpu-imx5.c b/arch/arm/mach-imx/cpu-imx5.c
index a67c89bf1..00b85a78f 100644
--- a/arch/arm/mach-imx/cpu-imx5.c
+++ b/arch/arm/mach-imx/cpu-imx5.c
@@ -29,7 +29,8 @@ static u32 imx5_read_srev_reg(const char *compat)
 	np = of_find_compatible_node(NULL, NULL, compat);
 	iim_base = of_iomap(np, 0);
 	of_node_put(np);
-	WARN_ON(!iim_base);
+	if (WARN_ON(!iim_base))
+		return ~0U;
 
 	srev = readl(iim_base + IIM_SREV) & 0xff;
 
-- 
2.43.0

