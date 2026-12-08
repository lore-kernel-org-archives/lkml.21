Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730965;
	b=Kkb7SIG1lwCVlrR74FABJYKln9udYfBRAL6+O08UHtxO/8r3qW6y5gdX0tqLBAWNGew6
	 x20HOh2GGUel8+GKGgLZ2uiz0RpUl0Y4rEWDekGVeIMXzFIVmwT3xUZ7kK4kFNT3YE+jA
	 NDAEJW4FRU52+dPziC7wTgY025IzVsDW711JknMEcpMUNmf8daoM5WCa01wNpX73YMDuR
	 dkjSgLMUY38efk8So41pOq7v1rm+eN1hYRl1eRNDqO4sH8JTjJ/z8Ko8/DMpChEt/pG1P
	 6+QEHQcqp/FxSDJ1A/tqeluyh3zJARXwtLHKuC1KsWuoD3NZcGHTAp8uMTBlF4PsjcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=4NVHO547PMR9ThaMr546vvp+lTc3dGOEAC0YjVz3r+A=;
	b=gDO+DwaBHZa2rgS0pT1R8nrEjDeu4aZAtLmmTBEhJCd8bzqhOXOSA3tkXk/CuaMo/jWU
	 LFP8XTT1f5bf+RccCdgcR5SzNn9LLbeDTAsszWeATGzQfl96d/79E3WPqthEAU6cmjbTx
	 ZUs7jK3K8SeVAJPfyAhKHJ311rdUKzx9lcHHomi09HOQcYR+Zy2DypgPYK1fCEbuIp6N3
	 dlhewyaOH3mcdlWMKuy5w9hTCptOGGSa+AMEGKqdd2/g8PTrZqwR27R83FUvyYNJzogDn
	 DzcOAzOXrdxi0zZ6gQqcLSK0T1SCxVzyc0YIdm1PVSL1nzKcWWhGeW8L3q1jr4mYRLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nfx4vqi7;
	arc=none smtp.remote-ip=209.85.167.72
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com [209.85.167.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FED6606A68E
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:56:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6FED6606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dbalint.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Nfx4vqi7
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5c3a4483731so793805e87.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:56:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796730964; x=1797335764; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4NVHO547PMR9ThaMr546vvp+lTc3dGOEAC0YjVz3r+A=;
        b=Nfx4vqi7+SnYIo8yan07LFNsZ9JtQQOs213TiDiZfQZytMhA5YfPdnWXN2CS+r13d5
         jqasOqOkhUEJdF++0vhEBkgkXuyMKBAHOD7tgfb8IKck8UpX4/G3hLdmXRhbTP2G56o4
         7XT3xWflTH7nhNuE0SOLPknlptPv2ND7GLiypcaqO1mfl3u30Ubfrr7XzTBTWG1kVPwC
         yTUOhR7ODpuY/Dwe7Tk0NCaAt/hNZEbNZSymmNl1PLK53HT+AazB/df+WSXg66ZGdlB9
         wtSIzlT0HxYorVrPn6D54Oo0t6iEVJx4305qSfyQOVKveyyEjwRacCaFyszLZguEqavt
         gZCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796730964; x=1797335764;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4NVHO547PMR9ThaMr546vvp+lTc3dGOEAC0YjVz3r+A=;
        b=SGQrRxtNyqbazNPJNGWiXQl67N6t290uJ65fhzltnM/2tOOtrpMW2pxuc5ozpTQJx0
         7w74ha793Ek2s4S5g0o9fAY+x+s++8tjpzN+LfnIUKrfNDPToraXOWrJw0z4qO9MVyrN
         Oxdlp+gsykOS38tqoSf1Mv5BEDB3sQfyWdoy2zu5CwWvUMHBXntXG1jQ06htu2V8Z1GP
         bfoWWMNABxCQ9Td8nIiS+0Or29TqAzYlrjDjYH/OxHXiVGMgoRzmpk0vCIgTK2AhZawA
         vmAnJ8FpY/vlRwsktkEYAVJFBeeA49KfoJTjqN5LlUvFTUjYA/BzmN7syGdnAC1yhG+g
         K/DA==
X-Forwarded-Encrypted: i=1; AL+hErH7dStSh2b+8DNdemfbF95/8ibZbNyDAlvjrT7XZCm19BlnUyEIAkoTmanZAOqUcIDzXhhA6UgXAZgONTk=@vger.kernel.org
X-Gm-Message-State: AB4q+uGve7+yE54jOdsQmQ3J5XbmAmosLNzypuPL7QRwMkRi+SFSx/EB
	yEIwNXkgWLkhqXeogSMpm7UYQdAusOFzLn6dIrVrZMJldMPMXvcuN8Qq8VxxU2FFYSF3XUnY/z0
	J1GdxEUc85g==
X-Received: from ljgk7.prod.google.com ([2002:a2e:9207:0:b0:3b0:38fa:6bb2])
 (user=dbalint job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6512:1112:b0:5c1:57b9:90cf
 with SMTP id 2adb3069b0e04-5c385f40d3dmr3289387e87.3.1796730963408; Tue, 08
 Dec 2026 03:56:03 -0800 (PST)
Date: Tue,  8 Dec 2026 11:55:56 +0000
In-Reply-To: <20261208115556.3427527-1-dbalint@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261208115556.3427527-1-dbalint@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261208115556.3427527-3-dbalint@google.com>
Subject: [PATCH v4 2/2] mfd: cros_ec: Load cros_ec_pwrmon on supported ECs
From: Daniel Balint <dbalint@google.com>
To: Jonathan Cameron <jic23@kernel.org>, Lee Jones <lee@kernel.org>, Benson Leung <bleung@chromium.org>, 
	Tzung-Bi Shih <tzungbi@kernel.org>
Cc: Guenter Roeck <groeck@chromium.org>, Gwendal Grignou <gwendal@chromium.org>, mwojtas@google.com, 
	linux-iio@vger.kernel.org, chrome-platform@lists.linux.dev, 
	mfd@lists.linux.dev, linux-hwmon@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Daniel Balint <dbalint@google.com>
Content-Type: text/plain; charset="UTF-8"

Load cros_ec_pwrmon driver when the ChromeOS EC advertises
EC_FEATURE_PWRMON.

Signed-off-by: Daniel Balint <dbalint@google.com>
---
 drivers/mfd/cros_ec_dev.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/mfd/cros_ec_dev.c b/drivers/mfd/cros_ec_dev.c
index 529a23b804f7..9cf85636b7f9 100644
--- a/drivers/mfd/cros_ec_dev.c
+++ b/drivers/mfd/cros_ec_dev.c
@@ -115,6 +115,10 @@ static const struct mfd_cell cros_ec_charge_control_cells[] = {
 	{ .name = "cros-charge-control", },
 };
 
+static const struct mfd_cell cros_ec_pwrmon_cells[] = {
+	{ .name = "cros-ec-pwrmon", },
+};
+
 static const struct cros_feature_to_cells cros_subdevices[] = {
 	{
 		.id		= EC_FEATURE_CEC,
@@ -151,6 +155,11 @@ static const struct cros_feature_to_cells cros_subdevices[] = {
 		.mfd_cells	= cros_ec_charge_control_cells,
 		.num_cells	= ARRAY_SIZE(cros_ec_charge_control_cells),
 	},
+	{
+		.id		= EC_FEATURE_PWRMON,
+		.mfd_cells	= cros_ec_pwrmon_cells,
+		.num_cells	= ARRAY_SIZE(cros_ec_pwrmon_cells),
+	},
 };
 
 static const struct mfd_cell cros_ec_platform_cells[] = {
-- 
2.56.1.987.g2ec0ab4260-goog

