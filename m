Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797028768;
	b=P0DCcKP4HGpumfWn7ipGSxZ3y43Rz/EGeyG7yEaLv0U6VDNcnHNZxiSIa3/7jaKMrTC/
	 fRLjunXJL6yi/3BgyRWNDfhOdvM/mZlUYX3JIfX0IGWp1UWMxcxe6EZ6BghXGF2hlmJnY
	 DuxbEtiZFzHEax9xqD9YcfpB73TjK/uKsXL5IyISj2PG+0HxY26UmzbT3tjHAZFXkTXx9
	 Ff3XDfKF9Kr59/CaCWQi0RfElMRqk9t0Qu8vqRMGoQZLrJMbEFNKzy9SUlek589cBg9wp
	 GZlSocR1ONqiC1KST3Lz6gVE9OmUTK+91esqFjzCEdS/vAyoST6BgVDKRWvR2rwl5YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797028768;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T4ASgGT2Yh30mKpwMeHeOyu6LGYLbXUheZPs0gnpjCs=;
	b=YyfTsVhNCEMrAzvgOs7nvSklXnCIWzSYj3wXLPNhyi+p5eoMYsOfAx36pcTGmhxT4r4V
	 4shPtjQBFyzIqK7udGl5L9/fjqAnCxmu62MaCUTGwdPTN+S3LFMEJWhzPDvtGHRAegNL0
	 rr8xNNDHQ0MrbYbWW6Ks0zapy9eTkt7ILIXTL4Ulmwq29f7rrFcIC+7fwFogNTXDxfKDs
	 VY1/3n5kzrCqv3w2OPNWaDLddb4KkfZXumoV+BRGne2uJpjPJWCq+JUbqTkEbPMyOCwG3
	 5q+dhhkOF92nOdbc/2DkvGvydZtMO/DtK4LjqkON7DnecxCjDUpuq77w1QmOyklK9tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIzyXlsy;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF759606A33C
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:39:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF759606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YIzyXlsy
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so878219a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:39:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797028767; x=1797633567; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T4ASgGT2Yh30mKpwMeHeOyu6LGYLbXUheZPs0gnpjCs=;
        b=YIzyXlsyU2Q+OoyLsASV+TmRH4+zkgMLSm9I+RAy/XayO/r49zXKU86Ps9DRmX6PeQ
         m1t2s7m0gmI9Wlgfb4oe0SxVdWhFZFQBS2HQ31bRq7mIx6OQDhqqjyJ23/HHdj048/OM
         bJPC6VSVMucuY1WAlv1ErhhZii4X8XCkqqq+cWPgQlV2lyR4IVoJqF2SCYpQ+L4rHgl+
         advGWc7GhiplB2JfdmpLMn1HSMEmIKOk1F1LRwy7AfS685w1kyuVXHgxFIj1WW1janBP
         lUcpf58d3WCAceNmceQ38X50QUIIoFvDGkwGiOrL1zZEyHFukCGVyVF+8eiYOGIn/hvX
         EKNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797028767; x=1797633567;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T4ASgGT2Yh30mKpwMeHeOyu6LGYLbXUheZPs0gnpjCs=;
        b=qu7zgkIupwrYWg/CyGzGUcGhRu1LK8ptrpJLXpq084TnWxgUCvYNpNUoDuOoUz7UeH
         w6nLz8jKzOS4/jQyvWGoyJ/Oqkm1M1CoiQ5sbMNANBoiRRuTIUCQAg2h7a58Gj9/pCcg
         dKg59DQhfwgnXv42sNOZ4rbyg8LA6+grC3sdsQF23XSf6tn4dWn1lOzJfh6NJpcJ3uA4
         kgGeA0DZ0GOliBFauOE/BsokckMdj2h9B5GoiYgkvhQSWF8RpJLl8Bj3ADd+Iom32TEt
         M4hMMqSzURaj5ILPjUnqewHCH9pdweJ3Ly7bIyXoenwvhBqFyU2qp18PQYvg1bNKeEqA
         h60g==
X-Forwarded-Encrypted: i=1; AL+hErFI7QRmSCqRlZeIalYJAoWXRf4/PQM+VLHSpTYrCKk1yw8TcpUMcMqgU10mOaAjNpN2aNk2kOgMSA2JDtk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEQ61yZiIBQjK6LDD0WAiE7iZbFVyj31qUXAw7rdCqeDM3B63tb
	mmgxsZYdjUbj6MPpzFd69Q6y1M5cGwOcJx7a0M7MkWmHh2AAUkZq0yqI
X-Gm-Gg: AZFdTZfFeRbscmNwnPd+8qF1pwbDyIhHDnw2KTS5Wkx32bfV5szoiNQpq92Kk/9wrQv
	ydQvZGW0XGwo4j1TTnpSFyziNDG5zSMvLp2xNqQ3Y+UPB39cHEEyIkQ1KOSKWT1NyhwWtv2EpQF
	+3y2jBcm1EXabznBcjtbcPZF/7w0IEBqBzLXniq04WsVhjGO2MAPnMx6pEgR+9XpVHbDo5sUeSE
	/iJojlpNopd2GAXtiy5n2YOxtLCdLK7KE3VPnXpJzswKZepR5w+tERdhJNO9JDllf7oEoI1d3IE
	Mnd/qQQyaK2TK8x1PMJkhhb/2XZzv4GRPXWrNAU2xd5d8Zy33JZCPupi71UlZL9fgQoE5Ti2xgB
	BCKKKNZfb38V8JlB8keTF1JIl3D0T+e5mX6falEdrm/x4Jbxd65Q28YM9KnSBy8DsdcLkV7Z4+e
	2iel3iMeQC0ennRouhPfVO0grdpSDYgxMs9egMeSaigZeuIwWtD9FrqzdRkxqKBMEhDSsIozfdJ
	ENbD9f5ABNS2U7DuJeb7WNB67KvnUAC8iNJ0hkN0AkwRtE5peB2gj8E1jK/4i+k7Rd5BHM1oyd1
	qG6Dd4e7ZpejtlS7DEehsQRH/8A52RvKiIFO09pYEIO/Zl51lcab77MX
X-Received: by 2002:a17:90b:5644:b0:3b4:f92:adec with SMTP id 98e67ed59e1d1-3b8ba862fe4mr3620248a91.56.1797028767303;
        Fri, 11 Dec 2026 14:39:27 -0800 (PST)
Received: from d.home.yangfl.dn42 ([2a09:bac5:661e:3050::4d0:31])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bedf0949sm5537475a91.2.2026.12.11.14.39.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 14:39:27 -0800 (PST)
From: David Yang <mmyangfl@gmail.com>
To: linux-watchdog@vger.kernel.org
Cc: David Yang <mmyangfl@gmail.com>,
	Wim Van Sebroeck <wim@linux-watchdog.org>,
	Guenter Roeck <linux@roeck-us.net>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Wei Xu <xuwei5@hisilicon.com>,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 3/4] arm64: dts: hisilicon: hi3798cv200: Add watchdog node
Date: Sat, 12 Dec 2026 06:38:46 +0800
Message-ID: <20261211223853.1543818-4-mmyangfl@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211223853.1543818-1-mmyangfl@gmail.com>
References: <20261211223853.1543818-1-mmyangfl@gmail.com>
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

Add the on-chip watchdog controller node to hi3798cv200.dtsi,
backed by the new HiSilicon STB watchdog platform driver.

Signed-off-by: David Yang <mmyangfl@gmail.com>
---
 arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi b/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi
index e5010c9d4c39..c0fd60665b8e 100644
--- a/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi
+++ b/arch/arm64/boot/dts/hisilicon/hi3798cv200.dtsi
@@ -254,6 +254,14 @@ range: gpio-range {
 			};
 		};
 
+		watchdog0: watchdog@8a2c000 {
+			compatible = "hisilicon,hi3798cv200-wdt";
+			reg = <0x8a2c000 0x1000>;
+			interrupts = <GIC_SPI 29 IRQ_TYPE_LEVEL_HIGH>;
+			clocks = <&crg HISTB_OSC_CLK>;
+			status = "disabled";
+		};
+
 		uart0: serial@8b00000 {
 			compatible = "arm,pl011", "arm,primecell";
 			reg = <0x8b00000 0x1000>;
-- 
2.53.0

