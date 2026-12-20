Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797778998;
	b=fAjXb8DLiMRUPn1nnOX1h5oYTSYllbejGDkIrOwu/M/MaIkZFx1eTB+Td8SQTsS/P8IA
	 Wa3LStdAflBYMs5Fwv8A77QmbxWo4zwkLCqwivPB+0x4/a4s3/qp6dvqucGW8CCQN8MFO
	 ke6SGglB+XqgLmrxuVuS30nQWVXXmjg4wDdKDQqXKpJkw/DrsguiRR8kIYYtm3GM5LTS7
	 2aTc0vC+Zg6SQysgy1BWhyJtPKu/+HNF3eifeXCM6spGCvBkMEbYZv6/ivTpjWTktIa5f
	 GB5QWgltZv/d0GRJhb1lRHHvUUR7LGOA1/4VNvvdxxhYz1t5EoNU9aa2FtfXg/9ZJOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778998;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OrlDD+VaPT2snkc1mnl9YHbVq9r2DGp0XZ9NMDmPU/0=;
	b=pgDYmxAPto7AoHAjqEzAdoVy2zkxvcAXeBWgQOD04HiILkGh+CsC2VZsAcGR80iboePp
	 u4reUZB1h64EVaUM9R5SWzyB4fJrX5DVl0GwIbjPrk59wvx673gfAaAk+KF8ZvL6trGYu
	 i3OEgTH0DR7EBZApbWgd4BTr5sI7A4v7izNyCbFb2MTNtypvXK0jfEkPXnAZRo35FkeBP
	 jMd2TqlG/R4hXab8O3HoI0XJ3AGx3//JgZjBuVaIOi6ECC84iqBHhjFT50o3DZ5Q5z5NN
	 F4EvWovk4z3gA9wgUJWqtdt8eJKYILMoZEYi8d0QPHa52J9tXlLrwW9JTxaFKTB+zGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3vkRbOP;
	arc=none smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4A57606A33D
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 15:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4A57606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=E3vkRbOP
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f1ccf9eb00so607292e0c.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 07:03:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797778996; x=1798383796; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OrlDD+VaPT2snkc1mnl9YHbVq9r2DGp0XZ9NMDmPU/0=;
        b=E3vkRbOPsupQL7Im/EIKiXO4u+a5TZUYCDZTIoQUSwMrKwpPz9fXoXXyxDw9Uz931B
         s17yo6bAXth0GpfvkaO2Sc4WW5TKHaQp4y7daMK2prFQc5Mb408+gGnu0SuGvWwjbyts
         zUc2RefY4iM5WZAa3K620PdxHpQ6WG3rIeE2uuYDDlMV8ig2TLbfoeX+W8Ytno54ny2C
         D4pd+5e4jFKXdRH0bAU2/pYIocuqDDjXglfSWU+kdGILKg1MpdwekRePYlgh0V749C/Q
         /ZYyBVwhItXoIDdS/UZFRnaAkr6DefI0FP81o1n1eKuNHQGa5N7qb+aeW1GZyaFw/ex+
         wi6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797778996; x=1798383796;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OrlDD+VaPT2snkc1mnl9YHbVq9r2DGp0XZ9NMDmPU/0=;
        b=Xdi5x0KatR20Pi2CUVob36Ly5ei0h6tzaccOrFq1liHbbKyXXB35F1LAcsQibX0mvr
         +3EAyA7ZC4dgDuoCoxBn+mTWNLfkEZV1egdUQ9tZwSOZCia3SY62BziAmK0IpdlZvxdf
         T2+q/Z2uCp6KVTm78ZQJqVyJOUHi/kZ5ZtXNai6iqr5ctHLaCQ598Yy16pxpwTlKfNjz
         HiKxgx7iIKwKkuYxrOOJ9bbXNMN9/2Ihgmo4Mfn5ahzvITFWScMH3zK1SvitsVeulWbM
         /mi9Y1D6CfIrd5Q1qrvxqalKNtYZFLkUIVZ6xiWrt27VT7erPL0eXT5sEPadCNg9zH6m
         jZCA==
X-Forwarded-Encrypted: i=1; AL+hErFbj1AVn5Ji9sMMIxMAwhOJvKfaURWeNXImQoxCZQ1TYzeootpZA/E/Bwjm/TDM0nkbd+tHPJIRXPV7dCM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHbTfHU6ckokHoivDawPcNaC2GDp8iNVOgfT5WR8AAvf8kPTnn2
	zyCjAN1L3vs7tZbcB/zGQyfiqM5dItPTTZAzSGugmY1EjPRJfreU3ulI
X-Gm-Gg: AZFdTZfkv3vXDygRqCCR3yn0Mhh1B4gvgxQSyOT15UvgFaLFrIz0AC5RYny5ZPRgetZ
	/A3aY8vTU3XtmBUxhMZEhDGMTNpr9fFUpqbFfvWZjRoedMoCIUYyW+9NTGk3mFyAWybFzHBSxsQ
	eYSYWNgbTTHvOkru7CSAzS6sd9/XmbGB58kVqyCYKrHYk4UgRmDBCqWc7Ol1YtgH8ZaLwBVOy+7
	9tPcfM79iFFdyXtQ9HeFrLnOoZsVJ5pFDT6vKg1HL1d7QqYEMz6vdlt6jM62yhaxJhnHATDW0Sf
	pY/eFoXGLbvUWHOitEOYP2Q72hVX/O4UAGY/fzSsaNF4aPU+PgR/atNJGS+LzNJJaN5ccjGFCOn
	40Iq9Qd0TaSKy6XRFRfXl2j1khDXV6Q4fFLRpqKl2eqf08j99VX2Ks6xKqzVwQ3/lgx56n/t+o4
	a4f8tx8Oi3XhFRkiu37tODd7jYSd3zi5ybRDZAcb/GX/8aCF0HcDAZtg9PV5nnsjQMjOd2tcODn
	n7kZGM7ys6npYKGK5c2B2kwhkY093NwdLNN2B7ds5TQ/ctpVa0NsiUEvboD6+G6cu2VLafEOQen
	/NZJQk8NrBHDCGL9Nt1q7g0HlUfpQOWYE6iKzRHDdpzknwtWbQepIOYLHrcVEg1Kt5me/xhDI9n
	82uqDXTNY4QFlY9E1yPUtbQuCuCT315vUVGuilcl1W10DqolDm2T40dqZ3ZKfx2S44LP9TbH6P+
	6XGNmUUKOhCKHnI0UMBUlGvg==
X-Received: by 2002:a05:6122:3127:b0:5f1:ba8b:f4ec with SMTP id 71dfb90a1353d-5f1d89592e0mr1155572e0c.5.1797778996495;
        Sun, 20 Dec 2026 07:03:16 -0800 (PST)
Received: from instance-20261220-120427.us-east1-b.c.kerneles-bugger-518311.internal (31.152.196.104.bc.googleusercontent.com. [104.196.152.31])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a36b2a17c2sm455766241.1.2026.12.20.07.03.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 07:03:16 -0800 (PST)
From: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
To: Frank.Li@nxp.com,
	s.hauer@pengutronix.de
Cc: linux@armlinux.org.uk,
	kernel@pengutronix.de,
	festevam@gmail.com,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	David Maximiliano Hermitte <davemadmaxxx@gmail.com>
Subject: [PATCH v2 5/6] ARM: imx: src: bail out if of_iomap() fails in imx_src_init()
Date: Sun, 20 Dec 2026 15:01:09 +0000
Message-ID: <20261220150110.17055-6-davemadmaxxx@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220150110.17055-1-davemadmaxxx@gmail.com>
References: <20261220150110.17055-1-davemadmaxxx@gmail.com>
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

In imx_src_init(), if of_iomap() fails and returns NULL,
WARN_ON(!src_base) only logs a warning and execution continues directly
into readl_relaxed(src_base + SRC_SCR), causing a NULL pointer
dereference.

Return early when of_iomap() fails, matching imx7_src_init(). Also check
for NULL src_base in imx_src_probe() and return -ENODEV so the reset
controller is not registered with an unmapped base pointer.

Fixes: 0575fb754dbf ("ARM: 7198/1: arm/imx6: add restart support for imx6q")
Signed-off-by: David Maximiliano Hermitte <davemadmaxxx@gmail.com>
---
v2:
- Add Fixes: tag.
- Return -ENODEV in imx_src_probe() when src_base is NULL (Sashiko review).

 arch/arm/mach-imx/src.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/arch/arm/mach-imx/src.c b/arch/arm/mach-imx/src.c
index e49525276..000000000 100644
--- a/arch/arm/mach-imx/src.c
+++ b/arch/arm/mach-imx/src.c
@@ -172,7 +172,8 @@ void __init imx_src_init(void)
 		return;
 	src_base = of_iomap(np, 0);
 	of_node_put(np);
-	WARN_ON(!src_base);
+	if (WARN_ON(!src_base))
+		return;
 
 	/*
 	 * force warm reset sources to generate cold reset
@@ -219,6 +220,9 @@ static int imx_src_probe(struct platform_device *pdev)
 {
 	struct reset_controller_dev *rcdev;
 
+	if (!src_base)
+		return -ENODEV;
+
 	rcdev = devm_kzalloc_obj(&pdev->dev, *rcdev);
 	if (!rcdev)
 		return -ENOMEM;
-- 
2.43.0
