Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796668321;
	b=kFsvP2IstjNPMzl/Xkn4+9AA1Q0lwCeuVE6A3yW7RRSih1gc4nd63E+Z5Pet9G5I0Zb0
	 atNnG2VhEAcDu3uNK4XdZSYujeUhtwzV3JpoKWQvpwYZTXqc677mQ7m1xGpUQjhpmfPyC
	 rXacBL5qXFzYRcExCOO71evoHSAPifpgizM1/X6WARipd+Sa4mUuM+2FflyZ0GkVV7iFk
	 xtWamGsdOHc09l8h59VBWqBephZby2Jyw3UDcAjf2M1nFFqMxF8w0/hPljmwvtefW/V0i
	 7AAXwx1KN7yNFoXMXBxNN04TR7YmwUpluLBXrV8xonoCZhVfmsDWJ+NifyBQOMurfRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796668321;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=tURtrZLoGIuHqvsKIDzdrnwa7BithCqxbr3sBlYrIIU=;
	b=CQP9oOsgLLnVESl10Y8+qBQI0fXLDDQWNPQ5NBsbes6J14oieRQpnfQMkhnZFvYtPIv/
	 CvoCDRmbxgxXTDgQFGi9DSD3U20zQ5eA8mRPHazAAx5IRh4OiLvT+qUmj87l5pB4OiZfM
	 lBKvOhoogC2OYTrBrdTCI5VHgzjdNVdRUS28m1GcW0/o+PR0VVrbxQ2Fgdsz68/nkKVi6
	 e8KvpMjUWkxhfls4Oetx/kpfWNUjAQ+T9/khp2cKU5nmnGmLhGO1N11AhYra1fKJhndOV
	 ZYb6aIuf6vl/Bug4c5g0th7wHRZe768i4AzW1BpQO/nf+LAaqm11KtvHVVpIQ+NC/zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUsBvVIl;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45760606A692
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 18:32:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45760606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bUsBvVIl
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-491971ac844so3244776f8f.2
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 10:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796668320; x=1797273120; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=tURtrZLoGIuHqvsKIDzdrnwa7BithCqxbr3sBlYrIIU=;
        b=bUsBvVIlnNhwCvARFwGiaGiItSyoNf2kh5UZ/DV0S5hcXjoFx9lgZXPhlzc9+1Dwne
         ID19Hi70VViupj44NLA70C4uiDlUxDP/332SlLnkWZHGThl/2tO/BTEE4uVKbGXSXy9X
         8IcYnp6nUReWK7Ty9rj9djce5BNSgKxb463nX8xghlOJlTbCFxmYQumM2VqEet30ZE+0
         RrXTdFboavNL5p9R2BSdCq/9m1W353PQRsbAXpmxB1MQ0eafSxBiQwVEPs2GtD31epve
         2p50qurfxcIrqew7TGQfhJZ/lBX3AS6s2jgAR04nwgJC6Yk0GT9UtfJf01qY9J5NNMDd
         qI4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796668320; x=1797273120;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tURtrZLoGIuHqvsKIDzdrnwa7BithCqxbr3sBlYrIIU=;
        b=qA6znO/AnTTcEI9iNQ0FBilSp2wyjSxgXpwfBsFOQ9UJKzk9yQG7rg/QYSW2E+QJKG
         TzO4etrRWbYT3lgtaHh1djbzR8/S9YkniDjcG4/N8qAJDk35z2+mScybEI7/QSzRdxyU
         yVnP/WJVDclBJTcRZRMXJkRLw2V6lYooAmdcJb55YwO2OXTIxvkQsK/s0sB9bga3d2Zb
         src+/KhGAPuEnhyzwoBGYiLoBAQGvgl97kVhBuH0xdwtEuRtJ7iYW/WEX/Fk4qqmBVar
         yM4MCivVOY4T4rmWpHrgOK9clj0Qt3uTfZAeY5OeOzxfQwBtqP201KzK3uHhhrG2i3wk
         mT5A==
X-Forwarded-Encrypted: i=1; AL+hErHdDsOkja98G6qSxWFZg55LoH34JXC/bxrpYvMfKGDvqjOyE5HHqnscQ4vdBvssBLMa4MkrAHJ912h6DoM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXp4o/WwLmTPPUB6ySD5wvUoRNwTC8VosN1tVsQeiskzTQ4L10
	C155XjGzhnMQ0RckFCTekEBBjWamvuvDhNwxaeiqJ660lYKGzv3TtiYqi8+83w==
X-Gm-Gg: AZFdTZeg87W6hTFDCav6c4KY3Pte1kbvna16Pq567LPFe8zG6CGPx3uxUDOk9xyUEeK
	jvfqOhJKSTpjr4qbWAqaA7JwabjyrcSCvS8czQIE0Z1LJTZRYMY9mudATpV2Bwuk5sNf9iVuN0m
	FxHsknyddItxqRB2iu6TISAqbcjwW62ocZgC4C2wJJNxJJo6jCbv7GFd1Oh1MHg7gSo289j8qYg
	L003yN1XzYe67yjW72yQhbazwxQrhqEbmdmSGqdyrpcc3KZalgK8ZvolD9Ow2y6hlPLdGzwSPuV
	8eTCVKMdFtP3Ttaw2PKfpWKeaJPXYvMdDlcSMVXkaFoj5D6P/9d5OFRc3rPBoIEnahynoQniHbX
	PNsbvMI4aejRtD8jREMqijaWO5apPdyfJGP5eQxKgUGmSqAIx3Oj4BpEG4BXtYYrP+pJ4fAO29v
	8ahgmJE+vod+zYF8l4xpCihSuXxWvv8hRk/oS2r8T6gxSoQuFueqzul8v9OLxeylbLt+b8zZgUy
	TeU2hCqAnHvxYfiFw7YMzBCjJJuzGjV8ezlgqoKvIW6ut/9Ifaaui4q6g8820ZKQB03Gw246vTI
	Frp1CYYklYXSJNQvK9ZASTwNyauz8v8MwL3nrLPQ7wCKgiD7XBKpFtV42Uc21pXc
X-Received: by 2002:a5d:5f04:0:b0:485:8cc8:1f5f with SMTP id ffacd0b85a97d-4d1ebd95e7amr20635674f8f.42.1796668319683;
        Mon, 07 Dec 2026 10:31:59 -0800 (PST)
Received: from [127.0.1.1] ([2a00:23c4:a702:d301:69d8:d62:76d0:75a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172f363b8sm25744065f8f.22.2026.12.07.10.31.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:31:59 -0800 (PST)
From: Biju Das <biju.das.au@gmail.com>
Date: Mon, 07 Dec 2026 18:31:57 +0000
Subject: [PATCH 2/8] soc: renesas: Add RZ/T2N (R9A07G076) config option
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
Message-Id: <20261207-t2n_bringup-v1-2-16d01baa330a@bp.renesas.com>
References: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
In-Reply-To: <20261207-t2n_bringup-v1-0-16d01baa330a@bp.renesas.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796668316; l=851;
 i=biju.das.jz@bp.renesas.com; s=20261205; h=from:subject:message-id;
 bh=T5hhoUONAhw8DX307eNEIUu18t1Bg2aRuq8uCPSlwhc=;
 b=GjlSqR6SyuYy0jd8s0S39O5XOhFmZqu2uxGBgBX4UHBF3xB6oMGL0zDwbHkg7ckIB2gf6sx3B
 3Ph2oTENS72A5yrSuow5yanvDneiBBmu+L9994x2NPUbqLPfAASbgWv
X-Developer-Key: i=biju.das.jz@bp.renesas.com; a=ed25519;
 pk=wpRHOgCByxZTTs+qorVps0x0LsJ7aUCGsJMLE38BkeA=

From: Biju Das <biju.das.jz@bp.renesas.com>

Add a new Kconfig option, ARCH_R9A07G076, to enable ARM64 platform
support for the Renesas RZ/T2N SoC.

Signed-off-by: Biju Das <biju.das.jz@bp.renesas.com>
---
 drivers/soc/renesas/Kconfig | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/soc/renesas/Kconfig b/drivers/soc/renesas/Kconfig
index 89cd60da03fd..d6b8bfcc1d9b 100644
--- a/drivers/soc/renesas/Kconfig
+++ b/drivers/soc/renesas/Kconfig
@@ -390,6 +390,12 @@ config ARCH_R9A07G054
 	help
 	  This enables support for the Renesas RZ/V2L SoC variants.
 
+config ARCH_R9A07G076
+	bool "ARM64 Platform support for R9A07G076 (RZ/T2N)"
+	default y if ARCH_RENESAS
+	help
+	  This enables support for the Renesas RZ/T2N SoC variants.
+
 config ARCH_R9A08G045
 	bool "ARM64 Platform support for R9A08G045 (RZ/G3S)"
 	default y if ARCH_RENESAS

-- 
2.43.0

