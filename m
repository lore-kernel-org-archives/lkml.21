Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782080;
	b=RQhJsREORSue0VnZbxH+vSE+e6qUQO/zTUwq35tJAZmRL+/AmdC/LKBAK7ziJ+S55+CT
	 2ge2jZuFSjSlt7bAP4ciW9qdGUwcKPjtbR8xlpsWyE3O3lBLuxAHlZ+pvnhpkXWujmsw1
	 rPt7LK36Ko0L7qaHBMUPNiEzHcBym5JHof0zKwGnSCLeTh3NoU2cAr12Qj1kCD0LN0KuB
	 zHRI72z9l8CLV7dUCYb3rXA3mP+G/M3PNc89+kRnbY6Kt9RnO3bnTr5vi9JpNxB2S5tmc
	 Enky4oPn13yfje62pb6W0X+KjTaEF7ddFd/GzNF1tf0B65DFTgt8hZB6OGnNfKwQPBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782080;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X6hdAUaoz+nBId2ziYjR3R+FOinRby6RYysZrHAlr9w=;
	b=TH5taCz9gPc8dPiha6ULJHyYTGp8NRuBu5XjU0ZSy5Ctsup8zk1gJI6kvK+wV4eWqBwm
	 +Q0zcD9MydqIpiAmejsU0ODHwZ5n/P2pJyLL2B5rZjwbbxJucFK4pZzWeeDfS7XcDGgUS
	 bng4IgPiTVS5b1gDyuz29/TN+khh/VzZfNKCZTK6ga4V64Gt3mXxD2Scyy0y/4R84bawm
	 KJXKUsrlM7XSn/SZIVkbwiudOA24R5i1l/UT0nRdVPpk5VYJ4A+Bob2JMTx9jyfwn4g82
	 RfXYhJ24BjLyyhPFX5R2Ti0itwPClhYoNxR/B9DnN5sb0QctGzTVSa+41nqC0dsKfbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BqFsu3R+;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1EF2606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1EF2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BqFsu3R+
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f1d78726f5so875064e0c.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782079; x=1798386879; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X6hdAUaoz+nBId2ziYjR3R+FOinRby6RYysZrHAlr9w=;
        b=BqFsu3R+ckyaovFN60aluAotZRJe4yrI0WNzgteojEy8Y4HZs6nnxoOQ0G9kiD1QnV
         Ouz9yqEtrctIPpE8REi4fnCdl09bR6a7d92egJl2whzekBgVOrI7zgJ8saSzmv0zdwv5
         Bz4X0FBF5rMmpDxze2ByaTIxMaZ5s+r/yAGP+nULOQZLd2qcQX3gnl9SNNqRempBCFQR
         PnlsqNcniN0i2QwJf+ciuaRAvb0iNyG4yQr5Q5ieoSMnX9mGN5pEg2oZwc+7+PTpDQcV
         mFQkmpQX68V4wHy8arRA0zo9SY48eS2ttCzwz+tLJEj9SANqiPrRjvZyZEpOq/jOmCYk
         DLGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782079; x=1798386879;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X6hdAUaoz+nBId2ziYjR3R+FOinRby6RYysZrHAlr9w=;
        b=oBuYdshGAlZpmZInr2UxfRy5KjLZitHFaLMZDbzFAv7cYjhsWi9rZ5u0BTKru2xOdd
         Ke/nmeWHVR9ZFRHJd7Iu9IGkfi+wXTMolSUfg65FNRQ7PWZUm8Pntnh4cVd5Yb1o//un
         XtJl2cOgMszNc0rYmLoT+Z8mEJKkiXqzNT0Pm0ctDB+aILOlG4gR3mhcrkdJCK17esjP
         uCGZ57XRY5HgtXIzQ1ysKxJ6uWfSmXzca9F3JaGDnLvwa2G00p+Optic0298cl8xUmxE
         cAy4WPd5FsTm5xQ1qaVzq+lmKt0KjSRI7BaABRJ1JsrRDq8GSzbzI5/UJJ8kYBbAAD6b
         6oMA==
X-Gm-Message-State: AB4q+uF4G14f5OlLaec7UD8j8ucmNKSHeBgMJvRV9cH+LGGNMxZ1kKtv
	zczWKYinFiuYP8ta3Q4Vzq+uPS5KI52dvriDQOY4ovpUR+IA+2dMmoZwrvB/KH8t2i8=
X-Gm-Gg: AZFdTZc9TGajQT1CZ4lsj0fxY5lmk2GPcxE9fZ4j/pVL1AvINzxO0Gn9TS+W3SvF10E
	mGn8O+kIi8zJhyn5I8UcK1QERuA9l8ew5+HHlEYnw/VIKgD45ZZ9r/r5mu0juwRIytlGGNY9o8E
	GuJOvcLw5elZStOYakB/ynH5GWfZnt5ZOIT0aCcSxsjLnjwqcg2AIUvE4hhc22JKT5WddTw6oZN
	tZvNDU6ptNwrIaQUGBWvSWKZAYUVCmWdjMsPsZ+IVu8TG93kG6Onxlwzojw0OY3T1RQJ4e2CXnp
	eW448yv0mirOiEPqJRU7fHV1H34soE/mSXyFeQ58GYXE7LA5tYAq4BQoc+XBYLt+X9/1mFC40UX
	C5JER8IWmB+27P70TH9kmdmPUMei4IgNo73cgAqD3UW0Nw2Ii11FEdiGUZ4ujg4r9a1nl+eMOUj
	CRyzrtMOp1O3DvFkjHa33ppFoA+mqVs0qQaQa1B7k1ICTux8TKJ26Q1nTO4/DGngZnkQojdBNvM
	sPRwSWzqGZ+91LO8fxQcDOnTJSmbCMqOqRsixF31JofPNkdZMZxky5o3e7J9VprUb7H/gK7ocQ3
	4y1y1N3e9EZUs9q//23gpDmSlLj0/Deeby52Ksxy16a8rgFxLdQTsQkBwZYp930mr32i/PC/b41
	IcpwO1aIPPJ9mX3OVCo4e0uBC3JzfvyLyOWZ+uCiGP2NEbDM+JUYFVORj7PJmWGozcbUxg2Sci3
	r02LKr2o0GVMuxFEQ+tEiU+kTHFBvvbCrhOIHBRngIHTI=
X-Received: by 2002:a05:6122:4895:b0:5f0:38eb:654d with SMTP id 71dfb90a1353d-5f1d8998df8mr1448176e0c.18.1797782078674;
        Sun, 20 Dec 2026 07:54:38 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1d9029133sm1217240e0c.9.2026.12.20.07.54.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:54:38 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: linux@armlinux.org.uk,
	Frank.Li@nxp.com,
	s.hauer@pengutronix.de,
	kernel@pengutronix.de,
	festevam@gmail.com
Cc: linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	imx@lists.linux.dev,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2] ARM: mxs: bail out if of_iomap() fails in mxs_get_soc_id()
Date: Sun, 20 Dec 2026 15:54:20 +0000
Message-ID: <20261220155420.26811-1-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220153842.26081-1-davemadmaxxx@gmail.com>
References: <20261220153842.26081-1-davemadmaxxx@gmail.com>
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

In mxs_get_soc_id(), if of_iomap() fails and returns NULL,
WARN_ON(!digctl_base) only logs a warning and execution continues
directly into readl(digctl_base + HW_DIGCTL_CHIPID), causing a NULL
pointer dereference.

Release the device node reference and return "Unknown" when of_iomap()
fails.

Fixes: 2046338dcbc6 ("ARM: mxs: Use soc bus infrastructure")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tag.

 arch/arm/mach-mxs/mach-mxs.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-mxs/mach-mxs.c b/arch/arm/mach-mxs/mach-mxs.c
index c8231a480..69373d78b 100644
--- a/arch/arm/mach-mxs/mach-mxs.c
+++ b/arch/arm/mach-mxs/mach-mxs.c
@@ -286,7 +286,10 @@ static const char __init *mxs_get_soc_id(void)
 
 	np = of_find_compatible_node(NULL, NULL, "fsl,imx23-digctl");
 	digctl_base = of_iomap(np, 0);
-	WARN_ON(!digctl_base);
+	if (WARN_ON(!digctl_base)) {
+		of_node_put(np);
+		return "Unknown";
+	}
 
 	chipid = readl(digctl_base + HW_DIGCTL_CHIPID);
 	socid = chipid & HW_DIGCTL_CHIPID_MASK;
-- 
2.43.0
