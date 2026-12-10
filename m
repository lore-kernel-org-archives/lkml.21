Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916522;
	b=xA4AOEqYb+90K1kpR0H1NNsIO/QOM0IdTLN6OdK8cKXKlkV+mPxH3TWuf2oHE+/QfUkp
	 RxGMdypZlYMvIaXz2QxKdesB8HB6nVgV4DLQrPHVN8RJa7wKXuaGCcF3edao8wJTB+5Cr
	 7YrYD1F9mTTTHzCpgAa6HTZGwSu+zSdqnPL1fLKogTEFIkwYDQkBNFDkVGTtJJFB6GCq0
	 lbhk5nIojq3tmEjdvlnBtZKOvgFy1fey0XQG4zHxd7jsl7VA66KDgqggMxpBpzDzeLQiY
	 cB+RUq1npP5ZHghaSYhaEqcy3qXlMUTdrAWgPZKMdQAchhssx/u80CNdrcn6b6ebtoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/SFAZTJPuqYpnVwjhzvHI60lXd9Bz+6dYE9iyEfVxhU=;
	b=KJuwLbBQV8Sf4DACVz9QKHeqVJblsbw7R6diATRlTrWZ/BCpp0UZysW+6a27OxOWk7C4
	 tq5rmLkIYOtd5a6fxWpVHh+Jm1d8Sy92WUGRFSYVT7y4Zik4GGTcRIBfcQJDXzRnjqrlX
	 I02Kpo52L4SN45d5XRwtgnZZfV+pJ3kSCgcNrO1ScYvaIzR9oCy5RI3RAyUBS0ky9wiYI
	 RpxitBXKjbZGAkhs/HUP7e9Pr4m+6YATvspQElv9ATwoWDFXB1Kig+4Wyj6fELvHHdZbY
	 rtTOwZT1qlkndmiKAMKGOhBmnBF7w0Hv5BdPuCRxemOv41UnshbO7NqYm0zUJKXartA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="pLe1/dvh";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62C89606A335
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:28:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62C89606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pLe1/dvh
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f03920c477so17367615ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796916522; x=1797521322; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/SFAZTJPuqYpnVwjhzvHI60lXd9Bz+6dYE9iyEfVxhU=;
        b=pLe1/dvhNB7CzrhtbucbuqbrhqYFKdAMM2HU/LRDAWCmAm+RYddQ/e2QvkYZvatJhE
         H1woTEySM9sFmAedYcaJSN1zg9xkhJ9O6Jgv93cKiwpQU6EUCW/EUOptNAWExn3QUcPR
         3sT792uo/rKsO19KseZlT1kUxRS0iK5Xm9WVCLOK7J3KjffrfMjOzioBGzRLyuv3m1yp
         3HRkK1HQE5kj/l41PDcS1nhQ3KANdd9lc8KDdhU+FPJgKIaScKi773WCoCtPgJwqePkB
         JtnDEou3VJan3Co9x/8TfDV2S7baeLpmorMOTtZA6Af00A1FEaFzsr35+LnubyfpKyFL
         fGRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916522; x=1797521322;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/SFAZTJPuqYpnVwjhzvHI60lXd9Bz+6dYE9iyEfVxhU=;
        b=Amy9vrvlN2cwmL7jxyuM7BmHb6JJAzvriu6ONLe3DsCHQPLQNVrn1z6hNVn/AP4Mta
         uph6Znv4qa8k1mZF0vZy6E5thddNhEzTpd7ncdeP98pNvVwIa6NDSMse/Fe7ydHeTqEL
         tKefcaxrgA4Hz6st1OJ8PO1N0J6h3DGOBuNuLP0wlP1qyvHZTO2bpsAVkBGygbdg8vDG
         hzGSxYxpBTjBZLSsCY5kOT652BD7V8kEpejUSnGxfNTWYDmIjFq2DdcZukZKJHmbFvcn
         WByFLaOIQW0lHilabbf5Da5uodJovQ8pGSgqopIzNBan6/j+rv9wjiFulI4D46vc8jba
         F2Bw==
X-Forwarded-Encrypted: i=1; AL+hErH3UMTA98iIjv3xfnE/5awVZlGm5yOVpNcrQmzPSRcz3e2wZZsabCo4mO8fveOReE19Ah7YFrOunXXf0rs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHDB1qtZ2P423OYpuHkDTnCiJMP3NQ4fEcs13qBrSSyg9lLllFb
	rGtF6hWg3mOSlTHpZXG9YvUD6YnNQdbzaOhF6rbd0EBTT9GmRwFWKf7K
X-Gm-Gg: AZFdTZeO/FmRsixP29m+lOH/CE6SBcYa7WxCAdgSWW5cX4U+n2QbY53r2a0MuPlKN4G
	zBICO48gKzBQNiOPqFdTIszhr6mIjhoAs2SiWDc4jNT8lva1jSTFDXWpdpx6qUIEmv+LIFgV7dr
	l0YKCsXlFx7UAyXJBH7G8mWsk/zfT8OnAbtnHOx7xOb/riFEFm48fH6UBf+nn15odEefs3BopeB
	cwPfbQCgAN6F0b0vI48BiL4c+PsQiHGswn4o1agh+CfHbar/erdsp61LzbPV9QKUi7lQtXTPvN1
	oNcnpKPvyslxfhStKLyZtA0DKxoR6QcuZIzTCvuWRfgNH5mVbv5DTn6uj4BFktCReiegGtzM5gP
	td9GWR9JBP8OSxVWjts3ly4cJz6ImlWGoq1MsqDk1CNltIqy6t8nhzHO4+/CGetRIJnnMX/uXZ0
	YZqaySN/it4O9t/2hM7EyF0c1s689QB8MwITjYH67dlb7DYoqE6V9mNb62m6d9U8ybWI7DYXEW4
	J9T9v5CtFuHFozXimVOu7ALrNk5ir7lLkC3tUgmhWEh/QN2zJtTmHxuMRUR6CYk1Mn3bDekCMqV
	aSGgBJfkcwnZakB5Q/FP/Sk=
X-Received: by 2002:a17:902:f647:b0:2f0:2547:a302 with SMTP id d9443c01a7336-2f42c40d3fdmr61959985ad.28.1796916521641;
        Thu, 10 Dec 2026 07:28:41 -0800 (PST)
Received: from m3pro ([192.227.246.212])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b587dsm42142135ad.26.2026.12.10.07.28.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 07:28:40 -0800 (PST)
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
	Harry Bit <idleassetsd@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v4 9/9] MAINTAINERS: add ARM/PHYTIUM ARCHITECTURE entry
Date: Thu, 10 Dec 2026 23:27:31 +0800
Message-ID: <20261210152731.95070-10-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261210152731.95070-1-idleassetsd@gmail.com>
References: <20261210152731.95070-1-idleassetsd@gmail.com>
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

Add MAINTAINERS entry for Phytium ARM64 platforms covering the platform
Device Tree binding and Device Tree sources.

Signed-off-by: Harry Bit <idleassetsd@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 MAINTAINERS | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 2f49dfb82fa26..50d7d9c04ed53 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -3463,6 +3463,14 @@ S:	Maintained
 W:	http://www.digriz.org.uk/ts78xx/kernel
 F:	arch/arm/mach-orion5x/ts78xx-*
 
+ARM/PHYTIUM ARCHITECTURE
+M:	Harry Bit <idleassetsd@gmail.com>
+L:	linux-arm-kernel@lists.infradead.org (moderated for non-subscribers)
+S:	Maintained
+F:	Documentation/devicetree/bindings/arm/phytium.yaml
+F:	arch/arm64/boot/dts/phytium/
+N:	phytium
+
 ARM/QUALCOMM CHROMEBOOK SUPPORT
 R:	cros-qcom-dts-watchers@chromium.org
 F:	arch/arm64/boot/dts/qcom/sc7180*
-- 
2.47.3

