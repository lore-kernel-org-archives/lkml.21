Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345974;
	b=0jRIqcvDMi4HSMmDhrcnf2lWV40tbpFJhMVzRVCXj3phfL6yhL7pGtb8DyKMxOggxnCq
	 mtj+sF/bMPIEtcu1eX7K+0RbsB2sRWprvQ1B7uztXjWMxBbPNEIbC8kWhuqvH+hSQiRA2
	 4zo8rIOiZKG8Bd4bVhhxTRjIQOWYUKsvjNfkAxPPlhr/k6SjiEaaaqND/Z+WjsgA9vafL
	 s/IAlBozxfUdgbdsDojED7qQhB6osmdRhJ+QcR51jQIu7uScq6ru5XbEtWfqz2LlAE5k4
	 BhxalkVauMByTtjSRf/o7eC2F4acO1Uvy06ECC+L/rORKwqfSirsYjnEHLqUWnZIZ6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345974;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zBaBdM6otHFU8R+sE6UUlmgdRGjtbGsfF7RqHn8OssE=;
	b=5q0oRdwzDNWns4kz+lPnXIaLX9351J7Et2gMiCRfrXpueiquVd2+gWX3rOJAhOU7A8mn
	 +oXgZiG/R7fR7svKLItuRNRAbYycOdb853jJ3bZxWE/NDsosDh9gxK8/Yd0TEOptsBytY
	 mQJU+umwGZO4eelcIFxDF+oKQkAqnYeEmkf8/FInw0O7sQrNJmPCc7cxSjBkc3/C6NfjX
	 aYxNPg2NSdymNg9Tzm4AYnhCKEvTRmDumwpuqRFzejccgVCjkAyD7vxa9w/x/ppXYDD9d
	 HDvtPxVdvXMCO5Z07vWY9SrueCkEWGWm5vDEDpdAlX4UkOz4hWROm13NQKADDXPk9eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iCli3Fo6;
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79356606A680
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:59:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79356606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iCli3Fo6
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so304742a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:59:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345974; x=1796950774; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zBaBdM6otHFU8R+sE6UUlmgdRGjtbGsfF7RqHn8OssE=;
        b=iCli3Fo6J7RQnRYFDzo0mI4z8LsUKA7ooVrVMMKld+z6mBgvsEfKm3IKtt+glNj9dt
         6hL3+ldiK2sWHQkNdFPsRMAa245XBh6JIJL1lUHUYhlZKFAEqw1GmDsPFIqLkgEdvv70
         0QBkrZOT/r3B1k97jtqE4HjXVLljtI4yJbsRWAnM+hlcoOD6OiG87aZkm2HKVP25v2M5
         wzzAxUkMXIC+o9NAX32hz6Ucd0JdNiU5VjLUsL4iatCOS6X1RzhcpPPVngxbIon++pbL
         kCEbAmBeeh5BdalJ5imVDnsjjeAvoghdqwBYQ9WhCbpaIW82cTjrcKCRmf8PxZaG9GFi
         k//w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345974; x=1796950774;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zBaBdM6otHFU8R+sE6UUlmgdRGjtbGsfF7RqHn8OssE=;
        b=NWNlm9Qsyxmc/tGp18OW7hkVTjZOIql8mWhrElAFMgYA6Q3bxABK7xsuOKOfeB9/34
         RTGv//P+e9KK7EhzcSY+HoCi1ZULKu29pcljQoHi8d6NkPQZZ9s13IUUixvby48VJuLn
         TLccg8tuOPFyAf6mLzeg4kWf2nmacMXQro3ecgC6jk9hRUJc2oz6S2+Cdxn9llkFihUH
         mpfi9hWJ6nmz0VC5YGq284rj09WIFTfgEmY9jYvc9IIY2WVuS5xpZ9GWl8zqSqauIDoj
         nOz36qaTQZvxpH8RbzmsjhW2sNRu/DyubJkOdeOk7vJPjHjX2DCbBciK3w5pWZsz3TM4
         p1pQ==
X-Forwarded-Encrypted: i=1; AL+hErGpG8l8xYQPxm6YNGXmezYQgzBMrma+YTNniR/1AcgaG3Qxdo1UrGWyiPEBN+lHJdDyludmpMo56y/6yoQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rFwa86O4XemjIeGhFMINXfx9HniFCJow+HyJwO76MdhfJUfSQ
	pqW36b4AccFeALQDKCijBwSE/TaCw03gOwmHbyE1COzEBGNhIsQ3jSBz
X-Gm-Gg: AZFdTZeqrD+B3OKI7JKcpcD6uRT+5phjyaHUV9Ez5jrO7G4l/qWID11uy5GcmDPTtSK
	2hb9I8cBkUm9kwZHXYysp7/lVsXJ8BPpXWaMVQDjm2Bzwr/kpCYFzlA75lZmAiQLDJU5Gg4rEca
	1N43YTP2OSoREHwivHbrdjlVfQQqnH270fPFCKxjE/mDkhferZQGwZegMKGU9b3FmtTZbGkoJWM
	7LImorV8B7jgG/+kTEv9KQbdeZZHDbV20vLfvWRqTfCN1dOkpHXLZsqQPM+9c3vjUQPFq4ohEne
	BU9EePEbJSy+e2cBRCqe68Zn+OkbGvS9C+fa2SQwaUyy4uoA9RUrKuoGMEfr+rfZrCdxUub7XEo
	aVJaBMegOJt+ffOZ9lQPmt/syFDT+aoyJ7UtNPAA3bAD6b37G6ghEfkP05jeBLrbwuiKqn1AJgT
	SF16R1shHlY+SeNrO2/ZY0LTChlaiuDhRx6qLIggcN2eorojYPValF1nzRrMHar6nNc13REI+TP
	fphwolJ4W+M0Tb/0sYbOGW4Zwg712P3VPiTgGomBjQ1yP+2Yv+lXm/UMYRF8oLC/AUEUONlFKf8
	Wpcb4B1G8iBySPzyejBu9ghTtA7G06DiojbJqQ==
X-Received: by 2002:a17:90b:4cd2:b0:3ac:a6a5:5757 with SMTP id 98e67ed59e1d1-3b5e0619676mr162376a91.11.1796345973728;
        Thu, 03 Dec 2026 16:59:33 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7940772sm2148285ad.48.2026.12.03.16.59.28
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 16:59:33 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Arnd Bergmann <arnd@arndb.de>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Linus Walleij <linusw@kernel.org>
Cc: Drew Fustini <fustini@kernel.org>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-perf-users@vger.kernel.org,
	soc@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Harry Bit <idleassetsd@gmail.com>
Subject: [PATCH v3 3/9] dt-bindings: arm: pmu: add Phytium FTC310 and FTC664
Date: Fri,  4 Dec 2026 08:58:59 +0800
Message-ID: <20261204005905.29740-4-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261204005905.29740-1-idleassetsd@gmail.com>
References: <20261204005905.29740-1-idleassetsd@gmail.com>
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

Document the PMU compatible strings for Phytium FTC310 and FTC664 ARMv8
cores integrated in PE220x SoCs.

Based on original work by Chen Baozi <chenbaozi@phytium.com.cn>.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
---
 Documentation/devicetree/bindings/arm/pmu.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/pmu.yaml b/Documentation/devicetree/bindings/arm/pmu.yaml
index f47baaefcd..49976c889f 100644
--- a/Documentation/devicetree/bindings/arm/pmu.yaml
+++ b/Documentation/devicetree/bindings/arm/pmu.yaml
@@ -79,6 +79,8 @@ properties:
           - cavium,thunder-pmu
           - nvidia,denver-pmu
           - nvidia,carmel-pmu
+          - phytium,ftc310-pmu
+          - phytium,ftc664-pmu
           - qcom,krait-pmu
           - qcom,scorpion-pmu
           - qcom,scorpion-mp-pmu
-- 
2.47.3

