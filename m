Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790005;
	b=4HmTw6U00s4QXQ8griAykaRguZm+kHH7JDrEKpMgx3lftgxY0Gkeqlsj12+XS7Em8iie
	 shYwbTYlKVWlVMspL1UmNVsbCUC+nDf8bbXWS7XM56URe+3vL5XzI6zmeSikGS/PFYyIU
	 IjfUULMlQz8l20Yfr46UpB7cwBBfX1XI7VvLFxCaC83kLCzEiLt6iejjTmRatpJVVMp7o
	 QCtBlMFwHDlz3nuuXF6+WPN/YV0T+OmAsbMyT5LMde4zQ4imL2vrEr5TmPWNv24lHqYTt
	 5szlVsOlYeM+M+5432MuD4etVM/bN8YkmwlEEJyMVAl2HxIVHlojiKq8YbABYlTrsuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790005;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=hrpj8g3ro5v80K4xseFdnVUTmdbJmTPOzU7DkpYLLZ8=;
	b=IIBfCw1wyI7TwVP1zCV+GG3Tc68ydHUMDLyATEFLr7+QWR7DvjNH/tfo69jcL7JEgJU6
	 0VMsHPvkDFgFd8bceeGcpNBc2W+yVbWMyVBoCJWCN9y7x/Z6I/zh12DtI6iBTFJR46KLy
	 5D0AxHr2sdIFzNeaUt9sDcNeRZVqb/T8JK5nY9Agi/lMr7tiRDRC7v216P/DHVVrQLNge
	 NLJVT3MCzfvD5BWetbrrTC0eyMe7eZV4UNR5o7+XuUW/8wggxKMENVhU441K3OpUzKNpj
	 fc1/2DON+RdbfDLWNY1jAxvXXHeHLewvHk/dg+Cb3j03VQTJ6osgrAXnFP3zLbTjC8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0Qateq0;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1C52606A687
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1C52606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P0Qateq0
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so20247235e9.1
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:06:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797790003; x=1798394803; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hrpj8g3ro5v80K4xseFdnVUTmdbJmTPOzU7DkpYLLZ8=;
        b=P0Qateq0aRb4S2enVNYOeuKsLuYROYy6ZHybdjwubDijeHS5Sims8GMNbItMrTfvu7
         cfKoNVwS5OWcRXN1wgBd1B2Win0ZSXkCQZK8o4nOwh0o9UvVk/bbWTGZn6IAFJta0iXM
         lvz5G8ukH45jXiS/5tIlZqDf86Xx4WhXpVhDb6kcFJq8wg/fcHVKtyJs5JOeBUYDBDtQ
         Vl3Dv4QyE4ltAVHRjFvjwhTdAsC+FwaJ8oUIUjOdEAqKLGoSnt00Dv+wGhNqi0AfnSvI
         LWnhWUPWNiOIUJYSSSlNGntFDX5CaOtK8f7Q/HEp4tBuXz40jxXQMK5TENy0dI47ZrBg
         zNLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790003; x=1798394803;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hrpj8g3ro5v80K4xseFdnVUTmdbJmTPOzU7DkpYLLZ8=;
        b=VaD6qEu9MaHHPH5yv6cGrBIyDlcJGM4nA/QHEh1OFY6e2mOYqYkK7wfCW1zCMHYhPV
         ZgO95Kjwq53MRl9h9JKuvAoS5/qExJgOjw5XxluEon4L9BYD+EG9qRD1UX9Ln0qB3fVI
         FG6/uEWh34Yjm9RYrqUlFrDV54bWegEOceQBo4NjTa5mGjl2VF2fn7//JMnzIEqZJ7bP
         dMyswjSp+7mmg7hbtZyFyThg3EGSQEtBben+V7ge6JbAiOIoSBqbcOlk8zoO/vUau25X
         0771CgsTiNFqdvI4csC204Na3whk49g1IB9/DQJfSXpGZl6qVxzlzrQS/47G8sQ0+cQC
         +/lw==
X-Forwarded-Encrypted: i=1; AL+hErFzC8KFwGXZl8PiO05RoggQ4hoN3pdVcpwDIOkY+Xq1r0GLhZ2bxnwl2R6vmvHcZ9OuJrPa0IJ3r1UjU0c=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVmQN77WkXoOhv8hrmrAao9fl5NNc9L1P+/T+EwYXQWnria3VK
	jTX7JxAjepJqqw15xwP55JDAViXGgeMcgTvXOZCMrrwnu2cOVnLK1Wj+
X-Gm-Gg: AZFdTZeQtvbkYj7yujIZNrxpYHwwpvOY1tJZFEU9/U5HX2Y3XBW9u4x/oXZFBm2gxyW
	w0jtpS4iK7jmcsYLD4ONkWWiqJ4TAyb42xEGjIDHdjJZ6x8YDeAwH6Y9KS54MYXgG3P/VOcHDTd
	TzuQHTPEnhPS8KK65WsNvWuPzSzXy98MmXM6DI7GAa4GVcSBTokhgMLUKxyLtnsL6cby7JCL0xZ
	NZQ1zwbYFc420yN5LC3DAZ5liRSRQrppLphosttrZFXP4f5Qkzgb74oOBusmyTiVHd0qKK7SmsK
	8Jgt1KmpcvTiRSH9dFj39Ws5644dqlEypyk5wniitUXANLIIzvBHIO2lKG3SaUwXhhMwWw11zcG
	SN8DZ/jeDwqlrdF9NprF6CKGH1swdLnvVdO5PBXHX3T6AQLZDO2UhX78DWMv7NrueKlatl9XkXg
	eGTgKsH8rRxQVI3sL+wH3NRdrMlhcB936jRzg9sPiZ0RybRo7otlICBKA9S68geSboXgpxowuXi
	52+PS5/8PGQS/4h8PF4DHb86q/L+t3NAvt+QSp6QPWxOhCrECkn3P2foTe3LINSeldEtp/jgO3+
	83lzbACLDQrtJyhy2ZsS9kyhPDMLtfujj1M1/GmJjGQOGy62SRqxJmmVYxTFTDpAAUi+4LXhLDq
	xJtjijrF9IW5h
X-Received: by 2002:a05:600c:6291:b0:4bd:9cbc:bd0 with SMTP id 5b1f17b1804b1-4bdb28a73a8mr83177565e9.19.1797790003033;
        Sun, 20 Dec 2026 10:06:43 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:74a5:2255:ff69:8a97])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda84c0980sm78881545e9.1.2026.12.20.10.06.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:06:42 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Sun, 20 Dec 2026 18:06:37 +0000
Subject: [PATCH v3 3/9] soc: renesas: Add RZ/T2N (R9A07G076) config option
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
Message-Id: <20261220-t2n_bringup-v3-3-0c49efc7d5f2@bp.renesas.com>
References: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
In-Reply-To: <20261220-t2n_bringup-v3-0-0c49efc7d5f2@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>, 
 Magnus Damm <magnus.damm@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
 Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, Biju Das <biju.das.jz@bp.renesas.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797789996; l=1187;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=x1qdRDWdz6lmMTNbh8Uyod6SX6tjKd92YUAtUA4Ib0A=;
 b=JMmokaNN3y3pPhgiJeRAOL8V0ErGg4S8ADcKuujGx92GYIVYxk8ngYE/iRMr4HxjeWXdvRewz
 8Kp63ijW42AC9dog/dtGKXwCM+1Pbv080Weg2zBgsOy6icBTsPcSV+W
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add a new Kconfig option, ARCH_R9A07G076, to enable ARM64 platform
support for the Renesas RZ/T2N SoC.

The RZ/T2N shares its interrupt controller and power domain
infrastructure with the RZ/T2H and RZ/N2H SoCs, so select the
ARCH_RZT2H helper symbol to pull in PM, PM_GENERIC_DOMAINS and
RENESAS_RZT2H_ICU.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
v3
- No change
v2
- Updated commit description
- config ARCH_R9A07G076 now selects ARCH_RZT2H
---
 drivers/soc/renesas/Kconfig | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 0853fe4919aa..d740bc0af717 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -402,6 +402,13 @@ config ARCH_R9A07G054
 	help
 	  This enables support for the Renesas RZ/V2L SoC variants.
 
+config ARCH_R9A07G076
+	bool "ARM64 Platform support for R9A07G076 (RZ/T2N)"
+	default y if ARCH_RENESAS
+	select ARCH_RZT2H
+	help
+	  This enables support for the Renesas RZ/T2N SoC variants.
+
 config ARCH_R9A08G045
 	bool "ARM64 Platform support for R9A08G045 (RZ/G3S)"
 	default y if ARCH_RENESAS

-- 
2.43.0

