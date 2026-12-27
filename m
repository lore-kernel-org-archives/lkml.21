Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798376094;
	b=Y8gTCzxidUK6HSFmpeCspjkJuOGKS23PBALRL4vM2cNzI3/oCrdbeO/WNfo1Zihug4uo
	 Jx60u8R/g3znrtw3s3xfceZayZDfsZbyX+jBniD2PEhzDR6d2Ms3PxGo+jHEIKP2THTb3
	 0qKEfUFHEi+anHNDWOQ+gVLNZv+8sHswksfacVOpx31l0i0pTykke3lWdalYBWQcQSd+B
	 7Qvf9TquIrfRMHP6Rfxe/MF2Yu+V4B4qG3cayfzK4adqySu9ph0jZPrgtYTSpA9l8dYNc
	 /GrP1qorAAhQDf+YHjjvi4cP750XVjfRZNFIM8XaBVwtCqOEoWo5T/2XieInyMluZpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798376094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TUULe9Unzg5H83+4R+8dI3lIkJO6z6tKmRT2IsopbEw=;
	b=loKVBBa23cezPHWb058bh2MS3fcO67D3BcrpE/MqJCR+u7qxiyiWKu40SMQ51iwMKtDM
	 5xowZi3AdpIETIDlUJvq826tiyND6o5af1h9t4eYjYbpV5ptWKsKcMrJj0IkFvgOEbSrD
	 q4OJIzT5f6KxoRWAIbRbfHxXB7ziwis5gLShyidzcRg5hIGe7Hc9lnY92V02H6h+Ff/7L
	 MrF1sbYPGvVH4hlugdDyptKI1YwiwPse+SeOgfCT7fAhA4Z89pJJv3ipAtrZ4pXJnii6T
	 dgAvf5IbePNT6xtvFfGtYGMXnfMsBMDRDo16X3W0G0Q1Ci+QEgnRp5ViPpRARnLMRvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMhf5Bwe;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0996F606A323
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 12:54:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0996F606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FMhf5Bwe
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38acbc73b74so4538135eec.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 04:54:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798376093; x=1798980893; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TUULe9Unzg5H83+4R+8dI3lIkJO6z6tKmRT2IsopbEw=;
        b=FMhf5BweAg8UAW2U3iOzJaHKV2mn2X02fDY6IeFSauIyL7IYpdGZ4cX+Xb9LuYsqec
         Q2U1N3IybVfZvFv3aa+F/PCBWVZiIEI6EPliC5C62nIM+U6GZScpSW60ZD2LRAEIZuCZ
         bUfALYiEAkXE1zV4Jp0Kq6oaATTYoCXGNF1/gOCumggEhqDLinCxVxQh/dcjIeEM8VsA
         6IbE2k9ZCNpogiEDJL0pHtVl0TrI1tSgWEcsltbfiNmA5MQzRvoC0H5U6VB+OSWgWwkA
         pxpAJGHDGGK7MYiE86v1nvStlLUF2B1IJaGce05yKLs1iPSsuN3QgUsJNsaS4DeeeydG
         kKXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798376093; x=1798980893;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TUULe9Unzg5H83+4R+8dI3lIkJO6z6tKmRT2IsopbEw=;
        b=G8mrZcln54+9ei+LWMejO/oJeCEf5Zmxtl6RXaJPi9gTqbca7FnS3jxP6u63LlfD1r
         vQmSVVh4x72VWn42rYxB4eeVOrb6jlJ0bAgk2/BJEgHsgdKrkykvXNlKRfe6feghUvM1
         WWHSwm5jYrdkyD0GyOvgpPu6b05CtWMhToGag6fuEfc058wrzJAPZkRs1hjZDA+33+G4
         85ExeV/3nEbDNouPTNy8nGBFK/T3yMNEmhIGZOsW5cuWdlI0lc+lLxa9sNJS63cZn+ww
         JNmHAMIIKA4oSLyisd4RV4IPj05DrLzNZ0hkUwbluNfYXC9GHOV49H1Sy6AObEroUeE6
         BHaA==
X-Forwarded-Encrypted: i=1; AL+hErGoyvN14XMJZNGHL9eVaxstNmAbbizVMJV22L7eXJHWDQBG3agMtb/ZJ07mitoM47/pf7t5awPMJF+H3bY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHceIeZKGt8rqJdRyiVxmDUjDLjYWqsCBwQkkrFHfpWTSPOPFne
	TPNz8OwIXx0olXdePH+MfsqWbRi3ZBXQ9LSBTWBv6vc7HmGuSC2zbSzL
X-Gm-Gg: AZFdTZcONjvcn+OCbuiKL3uoRP4pdkzZiw8B1eSOxCB1+SXozb9OkYv2JrN69UVX8U3
	lfzidcxIcWcf1XgA8SzI4eEKXVfdDf3OLhM6goAEEiKwNPfA6QatcYVqtmlJmfshbIAqewhbEaC
	RfEXqzCIgZhbQsZHx0qRrzfptr0uZqVJgms1eqG7KPs3hkYSBuQtaJqIvrHTZ/Qt1afyYRWEtK8
	mJNvfO59AhvQggNAoM59M0q0DYj5NbNpdf2IwYvCE0/uorhPN1liaf+yDCa66QDrieWFLPYNW4/
	YtPNt2r/bLx7qz7RNRFQu/MLoTGziyRuvoDwtI/qiGJ+8rzNlCangpkX8DZF/NdeH3cpKAzDkoV
	V54UgBFxfVCWHZrYSt4aw8WF82egGAV+M5dWKNg5niyfavQK2Jm5CuM0E9WwtPBgu3HY3emMwgr
	PIquPRCxxljOniQSbjguUgYCVtwC/aDdpCt5sxIX3nbbFyrWzWYieAXL9TtfnvqiFmvTdDWHlAy
	nEdr2AmOFxdvKiTmEWS7HCkUzPtpTVFE3quN0lJmPYt0ErYqhM1t9pGK80HaWbO3aRoqb4FkJGT
	RdYNKiHc8kq5Vl1KiuxDQskOUuFycOB0QIuf2EVFmpWhJoJHj7NWyK1Bky4v9N5WivKXzRKJOKl
	hVIBjdcD6LMcZdwiolnbsjdwiIT0+HL1YuH4JZOxrDgiJqdssW+myDR+AwkhxUcygwT+5tMGZz9
	kGvNm6l9yYRA==
X-Received: by 2002:a05:7300:5b83:b0:386:9ff1:7f7d with SMTP id 5a478bee46e88-38b278ae184mr26821092eec.4.1798376093100;
        Sun, 27 Dec 2026 04:54:53 -0800 (PST)
Received: from rahuls-x2elite ([117.250.205.36])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d2c04302asm26284273eec.13.2026.12.27.04.54.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:54:52 -0800 (PST)
From: Rahul Pon <theflyingrahul@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Douglas Anderson <dianders@chromium.org>,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/4] firmware: qcom: scm: Allow QSEECOM on HP OmniBook 5 16
Date: Sun, 27 Dec 2026 18:24:30 +0530
Message-ID: <20261227125433.396-3-theflyingrahul@gmail.com>
X-Mailer: git-send-email 2.56.1.windows.2
In-Reply-To: <20261227125433.396-1-theflyingrahul@gmail.com>
References: <20261227125433.396-1-theflyingrahul@gmail.com>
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

The HP OmniBook 5 16 keeps its EFI variables behind the UEFI secure
application, as the other Snapdragon X laptops do. Add it to the
QSEECOM allowlist so that efivarfs works.

Signed-off-by: Rahul Pon <theflyingrahul@gmail.com>
---
 drivers/firmware/qcom/qcom_scm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index ee2d801892b..1be4b6b829f 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -2240,6 +2240,7 @@ static const struct of_device_id qcom_scm_qseecom_allowlist[] __maybe_unused = {
 	{ .compatible = "hp,elitebook-6-g1q" },
 	{ .compatible = "hp,elitebook-ultra-g1q" },
 	{ .compatible = "hp,elitebook-x-g2q" },
+	{ .compatible = "hp,omnibook-5-16-bf1xxx" },
 	{ .compatible = "hp,omnibook-ultra-kg0xxx" },
 	{ .compatible = "hp,omnibook-x14" },
 	{ .compatible = "huawei,gaokun3" },
-- 
2.53.0

