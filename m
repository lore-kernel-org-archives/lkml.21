Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079280;
	b=u+dsJcQ8xIQacRBMUcCEmp4AVshDTpK0Ef6moGGRpXv1VIj3FgB13+k3vZOS/UMAzyW2
	 ttwHIKGiPo9TDBdUimX8k+DW662PTSLQ6haiwoXgGxZrhgTwJlmwRsRF5/R4wvERz1tzs
	 GRS3+D8qrT9GLiMYLKY2rjK9axVe1ZFNhOFjC9gKQtA9mCNmvUrdxGeeXrB3BbMbZZvUX
	 FQb6D0nyIqEv1yXQtCOi2L8qYq6j04qvtLDMUvyUpETWcXxD389MM/u12/UtppCgI1TYd
	 rasIc1nGnI3CL64i40zJyAtzuZc/3+cElgsaeg4k0ViFX0MbzS6ZkxLADih5B1k4UMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079280;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=F6ITWk9zTe7P6dofCF2syEcgSQAMZilRjqR8qkSRQRk=;
	b=5P+kB5kdZIuOkNy3zTFWzLIfuQ6t5ujjN8JrVntc5GpNgDCQ4j0J17No+DtYvzLT286T
	 VbQj6eWaP2ETmbf/cPoGXqn3nkBrVSyYoSQAdqDpS33RI0SBMo+khWOdJ2f5nnD5BKCvu
	 4EN/cUjt0g+LFciHCM2H8kaQUPfYCg0XchfHQ61zFuWgQ99K768R3K5aSDB/2URZCYzG8
	 Q7u02pBGfCtdALHeR3ADlpuVeBhbXSmBgSaJkTn1Amkrd97NNRLE5v6jrXuNQclRRaNd2
	 wR+p6iiN+VeGNYVpmMk4RNbJjgmeWTUOdIqWLcshfpjVHbOgCrfo/LB/eB7LoxKLUiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iPePHZKC;
	arc=none smtp.remote-ip=209.85.161.69
Received: from mail-oo1-f69.google.com (mail-oo1-f69.google.com [209.85.161.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B486F606A333
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:54:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B486F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=iPePHZKC
Received: by mail-oo1-f69.google.com with SMTP id 006d021491bc7-71b689a423fso4537936eaf.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:54:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079278; x=1796684078; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F6ITWk9zTe7P6dofCF2syEcgSQAMZilRjqR8qkSRQRk=;
        b=iPePHZKClbCVAaFgsxXe+0bq5v4Ru6awjskBLkx5NziCdX28WwZjFDi3sUelj5nM+r
         yuCEvTjcR4qRRDQwTEm1EkjqiIXdnzhDIbl4pVMXbx7Ja2a12FG2le3R+gRrJwgWXPXG
         /F6karQqeAKluD1O+ipaUsqtDR1f928It9Gdo50uQope/HNaR4D+hdzaBJJa7UoVMaF6
         JjbAg/aaiNtxa05xMWi8ip3sDaUU6PkIyflvQ/IjpdsVr2thzdwBsuUTdl5P+HE8wvxA
         9TzunEimG1rADUqxbSH/BYcu9zaQceJpuYKePuB9ts0gX0/vOrCRosIfyIK/9+I3JCEe
         dYwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079278; x=1796684078;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=F6ITWk9zTe7P6dofCF2syEcgSQAMZilRjqR8qkSRQRk=;
        b=Cs6CZUA+LQefKJT3zhYmHMdnLf2cFwlcZ+paiBfOTPGcTbS+0ug+k9EbB8XEdCEdjg
         QKjONH+JQWDFqoFVcaHoRiMQY+U/3BrxPI3GDFoJyPL0lYz+sbzZjaMQy1bJyvtGqtTy
         8uzUf7JWyiqlxaUDlTLH0yBPngGpDeZQ5izXLvjX/KMWtei5Xcz9Vk/60ZMtxCTGbK6O
         vhlXHSqo2tiuzN+pFhnE8TOC+gUkVfjX8TLj1tPkljrhGxXjYjKoz4+36LQbf/BXfxxp
         X77aOtpqddUtTrKtUgar3SnnHR1bF42SusTu3NJvmONxieZCZNUCN6EKMea6dpeMeXEL
         Y/gA==
X-Forwarded-Encrypted: i=1; AL+hErGU8eYLtGfcm1HA6L4DjBpzwAoFj0fSm7bB4Iv0MxyTzFVQHhzxG3jF4OjTYu5df4tvZU5AsnT/pfMh4EY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8mYnuxjI9ZR/vy2Y3He3F2F2t59YiyiHxONp2c5ujwoHmBhY1f
	Q6iZK2Ui5kYFzgwvSRMAyC93LHrRqajWBDr1WrHmMwGnc9br+mf9VMUZkhPwAQhqmNzggj5nrxs
	0n1bpzxMbGw==
X-Received: from ooqq39.prod.google.com ([2002:a05:6820:6ae7:b0:6dc:f82e:106c])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:168c:b0:71b:3f6d:610e
 with SMTP id 006d021491bc7-71b3f6d6907mr25277436eaf.33.1796079278381; Mon, 30
 Nov 2026 14:54:38 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:19 -0800
In-Reply-To: <20261130225428.99361-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130225428.99361-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225428.99361-4-irogers@google.com>
Subject: [PATCH 03/10] phy: cadence: cdns-dphy: Set .owner = THIS_MODULE
From: Ian Rogers <irogers@google.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Nathan Chancellor <nathan@kernel.org>, linux-phy@lists.infradead.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	Maxime Ripard <mripard@kernel.org>, Sakari Ailus <sakari.ailus@linux.intel.com>, 
	Kishon Vijay Abraham I <kishon@kernel.org>
Content-Type: text/plain; charset="UTF-8"

phy_get() and of_phy_get() call try_module_get(phy->ops->owner) to pin
the PHY provider module while the PHY is in use, and of_phy_put() calls
module_put(phy->ops->owner). Because phy->ops is const struct phy_ops *,
phy_create() cannot populate ops->owner at runtime, and
try_module_get(NULL) returns true without incrementing the module
reference count.

Set .owner = THIS_MODULE in cdns_dphy_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: 7a343c8bf4b5 ("phy: Add Cadence D-PHY support")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/phy/cadence/cdns-dphy.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/cadence/cdns-dphy.c b/drivers/phy/cadence/cdns-dphy.c
index 483e35c82a11..00167cefd476 100644
--- a/drivers/phy/cadence/cdns-dphy.c
+++ b/drivers/phy/cadence/cdns-dphy.c
@@ -463,6 +463,7 @@ static const struct phy_ops cdns_dphy_ops = {
 	.validate	= cdns_dphy_validate,
 	.power_on	= cdns_dphy_power_on,
 	.power_off	= cdns_dphy_power_off,
+	.owner		= THIS_MODULE,
 };
 
 static int cdns_dphy_probe(struct platform_device *pdev)
-- 
2.56.1.839.g22a8290db9-goog

