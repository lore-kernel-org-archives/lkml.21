Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797607278;
	b=SSr1XkZp9ylt5grCM8eSe1SxJ3YiAqiKUV5QYg0OkIyTEiJQhjVBI17sWrF0/e3wPnKZ
	 /24P5Y4Mzi0prc36XcC3UbvJjviw1PcgWnQqCUgavbh/3AdNVeGIiq8CVIusle65Kf6rm
	 qP6v9qOSALGdieEp7uSgYqqoR3FTO+1OVquzru9CYSNbVO1BS2nHC1Nvlgw/j0iDRJJ4Z
	 LjajIENgB+Z3tp6C4SQdFkTJ76gHCJa1krKu9K7VysVFBrJfcQEggLmzECcS1NNrjTfbG
	 ItIskLo15yB+tl+NHmCRT1ER+qNqP9mlvG2NP3cRYIl3AxEjCum/aga41D6IbsAWtZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797607278;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=quizqJbpZIEFB9n0NYjD9zsayOe6ZnKTY8oAYmGCpgQ=;
	b=Um+lcVDv2er22N+9+0Mz4Q4QlDr9CpEwoUBahzc3+Eim28oJvr0MAGmeTnqQEWcLWCTd
	 lQFbLm58LxuhZAURqXLQWef1UB+B9w4P9mCxA0JXEAWpke9YnOhmZR3bOpNQxMns2xqK+
	 LQvKUsrL3vTINLVuUpcNmArHIC6pOE8NHn7W8Tqqp+/dhI7nAsst+EGZX4X7mdNXSsPLD
	 Gd6o9zqmTgACp6C1yh9BPi8M1lOlfFE+jFz1Bh1Nnl8xcOxhbPmZdX/DtdFhyIXQPIVuR
	 KWY7GniwKvM3xRLf06Iip3Ow9uEXjBxBijIQVtGaBB9y2zeJtpm7Kk1bAIJVV56ubEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnoBFlND;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7085606A6A2
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 15:21:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7085606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnoBFlND
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f533bc59c2so13955295ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:21:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797607274; x=1798212074; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quizqJbpZIEFB9n0NYjD9zsayOe6ZnKTY8oAYmGCpgQ=;
        b=WnoBFlNDOm4/sJv6FC7j9HL6KY5qo8znf7hRddrvAtaIhvmcGXSNDxR10r8NqDeHrM
         6lmZNCSMcAFfgxK5sGQAZ2avgvC/coCCvXiGIWG8CoqfQwKW0AjKNcdvu7vC6XumkAt3
         o2CANKLpTqhZDxpZCaQ4kixFl0UbFmRj823m4IvqL5TGhTtZMjG4i92X2veViRdE51m6
         6l8rF6fbhEp19Dlx1JOLsLx8AA3q8ZOoH95wmq/JnltydiNLmjeFbARo3apArnH3wtn0
         LLQXKMhmvDQsD0vs8AuHi5JN+3IwTVWDpUG+4cKwr0lWqav9BPuv00sNXJAZ5A573DB2
         rymA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797607274; x=1798212074;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=quizqJbpZIEFB9n0NYjD9zsayOe6ZnKTY8oAYmGCpgQ=;
        b=e7yMYveAEVBcuFOWahPPvqr118UnQ3NGUnrciMlDw8zrMHWfL+JZpU5l4v9nGCa9VR
         s/Nd1u89wThWYO0iL+kjTt3FYlACqx9Uh0EouvTO3EKeHDGoew3FrxydZTMt0nviN/m2
         KbnJweD/n35wFOVSTl9GrV5e7iSp+YaxtcQLS+/VI7VO6vrh19k/daeDwnVVh8Jx5WEa
         QR41BFkw9ne9NnZuf7xEcJWPCJwx56ED23PoinD6wsmqJzqSfqrSBdNK4rxvSfKbuQpy
         xIYRAqT4WnG4SqDChUnoZ9kkaBh5RAM3Maxh3gKofiYAUaLmHGFTqfBOcNRvwsDT5OzJ
         o91w==
X-Forwarded-Encrypted: i=1; AL+hErGK3r3vHvMm20tIbvBBWaacrE+aZIasjOLne5lxeZUmHW1yG/1r6/WEwrhrl2tkKgxHd8ys3GBrQ0OB3hg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUfBilVrjfxHgOy+HEEr62mgaEA/SlZfopdlE3XnU+2jP/Eeml
	RnDXUeQ6+l9fbJeLcsX3nP9TbL0234kibOjgm7AeWKwDkWfxKpZAC3FD
X-Gm-Gg: AZFdTZe++H5UCeoSjVgAgQjAQ6sT4A/O4EYM9JtS9iKUOpdLYmAtyWXkVpQm0UsYgok
	Tg9T7FiKs9zT8VOLQE8Q18qI6YpAz+rPeyK0ApIB7HRQwGZNX7F7iTQ2nmr5ehJP0FShLA/A6nP
	L/1DsxMo4EJT+my0TDP0BqTi2TTNWt+PdDlqh3GBQls35Eq/m1xHZAxTuRbeFKL/nLqiOh3PUbF
	SZPyOOMDV8FvAHGK6Pm/cb5fKXy0bSzS1B/Go38dKZhHMeHvjI8PA7KE0SlrupDSGMMIkCk5Poi
	0Z7bJRl9zcxB/mxcSAPeeOzPiJbSlOZg8r7uyFa+170LmY2Dc6fkyBon7UGpnhYPYg1vC6aDAO8
	ua4TMTJ+0g07edisb6162ZcuzPkw2SWx6H8k+0xBJhGUG6qaQ++y738MCPxiV0ysafWhxAJBVfU
	/6sYE3nSoP/uJDNQOhO8ohKtRG5rBiSwgph8172TQ+MHV2sCmDyzm7Jk1vr1oh3BUgE6Nc3XR8b
	JbRJQwUrhXnqEHt+gAsOOF8zZ2eD/MVUUNa3pQdZYIBY2zdF7q7WaTUMd+AuoaLsNgIoT3lsiOT
	iMaA2MtKk5dIPrOM/w5RV67lIFjZaqAyCj1ECeJYGye5b14ojFtsFRMks2dAZqTGqs0dK4TGEJH
	sbKIGgSQOuHZsJhBtWPG5T+RfDYWrujkDunb+xodsSC5Ya2lQEzrN05DAbK5tWCQGQgeQMMheVa
	4=
X-Received: by 2002:a17:903:1a0c:b0:2f5:6772:bd8b with SMTP id d9443c01a7336-2f56b683e07mr23473225ad.43.1797607274165;
        Fri, 18 Dec 2026 07:21:14 -0800 (PST)
Received: from arch.localdomain (ec2-44-229-123-55.us-west-2.compute.amazonaws.com. [44.229.123.55])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a66903sm99931605ad.39.2026.12.18.07.21.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:21:13 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sre@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Weihong Guan <weihong.guan@gmail.com>,
	mfd@lists.linux.dev,
	linux-pm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Jun Yan <jerrysteve1101@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v4 7/8] power: supply: bq257xx: Add platform device ID table
Date: Fri, 18 Dec 2026 23:20:21 +0800
Message-ID: <20261218152022.13561-8-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218152022.13561-1-jerrysteve1101@gmail.com>
References: <20261218152022.13561-1-jerrysteve1101@gmail.com>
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

The bq257xx MFD core registers the charger sub-device as a platform
device using MFD_CELL_NAME(), so udev reports a "platform:<name>"
modalias. Add a platform_device_id table with MODULE_DEVICE_TABLE() so
the driver is auto-loaded when the parent MFD device probes.

Fixes: 1cc017b7f9c7 ("power: supply: bq257xx: Add support for BQ257XX charger")
Cc: stable@vger.kernel.org
Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>
Tested-by: Weihong Guan <weihong.guan@gmail.com> # SC8886, RK3588 laptop
---
 drivers/power/supply/bq257xx_charger.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/power/supply/bq257xx_charger.c b/drivers/power/supply/bq257xx_charger.c
index 0876886a0b10..1fc44802b488 100644
--- a/drivers/power/supply/bq257xx_charger.c
+++ b/drivers/power/supply/bq257xx_charger.c
@@ -1352,12 +1352,19 @@ static void bq257xx_charger_shutdown(struct platform_device *pdev)
 	pdata->chip->bq257xx_hw_shutdown(pdata);
 }
 
+static const struct platform_device_id bq257xx_chg_id[] = {
+	{ .name = "bq257xx-charger" },
+	{ }
+};
+MODULE_DEVICE_TABLE(platform, bq257xx_chg_id);
+
 static struct platform_driver bq257xx_chg_driver = {
 	.driver = {
 		.name = "bq257xx-charger",
 	},
 	.probe = bq257xx_charger_probe,
 	.shutdown = bq257xx_charger_shutdown,
+	.id_table = bq257xx_chg_id,
 };
 module_platform_driver(bq257xx_chg_driver);
 
