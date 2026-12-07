Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796676140;
	b=2tblI/4Z15UBoYqGsjr90ZNWY/2ROa+R0Ch4mzRtEg4OA163/5DcgewfwY4M8h14Tq0P
	 G7o/PmD0KqwgOemp8+P0NDCydwpk+3+IZ4jMLQWOvdJGcni61Q+mYUcOcs/TkPhwuFgko
	 3zGSKLWiQ1S9nGegB19Ux0rWLhGZiYNOFIopXMltK8AM3bI3EEjhVFKOM5gAEaNeTnjid
	 QzETd1Qulkg0B14wiL1RtjxCJPj8c/v2V4aORjg/EMO3X9RY2MZbAHcwU+RPDA6wzYJcC
	 MHL51Bxss/y//nG13Ek/e37tONufrSV2HPjt7qoTM0abS68D4CPVVpSMRiNPyNlOS7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796676140;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
	b=hTUvYm8Ip9GnujlQVaAhVEaUSOfrZvJ4WCTvvZKeC4jqX283ATsJjsePqoZelCLBtnrx
	 Nc2ltkJHyjI1Bd2Fg/Bx/lczPthN8S3+DxOKNA84chTr1cdV6H9ZttdPO1ltNNSXcF1ni
	 Xn6FJnWej7zudIo4B5Z2DZFfM0lG//qYZ5VLGV3UKj3itCZ+QT/zJqG857fQoVF8CBhKw
	 CfDvvZEkZQIeJL+qN36NezAmXmsSa8iBvScL9qR+LdO2WpPAYk8mrYKMw/SCdEQOcDWGV
	 2qdniksj53vXgWX49WgtCJFK78buGOlJmggmQg/pvoSzlOaSXbWnozbiv54my2JlNwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6sMNors;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DBD60A2611
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:42:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5DBD60A2611
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K6sMNors
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f11330e550so730325ad.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:42:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796676139; x=1797280939; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
        b=K6sMNors8eW74wU4mJY0RCzaJnDtes0PoxbR41gBlmDvFpK/yGzjUbNYqoKugjFfkV
         1kjmZaRsVF25r7gxCR6utLDhm7ba2U52zrb0rvX8OzdBzbXbXQhePJ2kqd8bKYxumITI
         9AZYW+JOwpjhudYz4DKi7T4V0tUETiCbI+Anf/dss3R60pzoA0sjqHs+dyw8Ou4EOdSw
         NJfUUn+/jDCxi105Gfw9UhrS5z+GliuQ6bnJDn6mr+k8AbgNnU9wwL0VsIA9k5PoDQwz
         jRi5OlaWxcCwdkmp5k4T2ZGOIPlzTsThawGy7OZLdRS/OMRdqADZbDDKLhbN1KqJYQpT
         Luqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796676139; x=1797280939;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LnbbGN6Rzsvq72Abuvfq2ahyRlP6ggz0K+TE+MxVe3o=;
        b=rzzCADuKohpx/aDcqa+MbRns/H4wB5YzGvPWpzzDiQhyRTRCw7c7atuyipDjdiV+6+
         PON/mfHhDDlASAAF06t031oWu6UILEUXlt5CzL60fECwePTlzBBqg2FducGsxErZEYHW
         bTWX5PL5AvtWM2jklb/XQFmzs3B0UgzsJGxbK+wY8T4tup0Vehge7wzKV313lwV/ln57
         mgOH49QorBNlGQbyYBnMIn6cWWDMSZ1ZPwEFyWnSB2GTo+rijRl1lh6CbgHbRvmarVhv
         B+dAqR77PEMZcpbKqQFWiBamUVLAWcrjwnSGmLyREHfCD1I9cBvXTau02TsOjdfzNWL3
         YNjw==
X-Gm-Message-State: AB4q+uEwCyTWuDnkEop8aIMEwEVyhHlmrmUGzzKbIWWIx86hYIPN2aVz
	Tpd94Uo8AfDNqJsm0XS5/OUAewrv7Alh4Gwmy33bHMlsr+jxp6flKnG7
X-Gm-Gg: AZFdTZejUg5zXB1XpkkW+392nNIVq+mGXldKEsTOSZEI7OtFbgs7M+nMutIReU1bUDS
	PKH4oGC32d/ppp3ltZlvYO6aXE3fH3edydANYKyxqEo29GoWZ6CyJbxTeWkJ+87J2x8zvBAl6Ju
	9Ow8CVzdTSbBPS+ZFN9+1lKJRwan5brfAkuEwvY/+bWau/2X0IS8S7RxEfmLCZO10nOvzGIUseR
	9YGy2DrGtPh2nlwiiRpBTVV52emZVN0iCd4tsV/jIp2gay4qGyj0kHtUbCBxGBZK7JwZM18SSLQ
	MEIVWnsoUHCv+30WwuaB0/gJMvU6IXo5r6l2IhCcs0VJU/8oKDx2lNeS6NF68xwPMRJulI/s5eR
	sGtSdJrerrw2bQ+f3TWLIdPI2PSxnRyRC6uPWW9PLEee6h88FbilUddcJEg7CsfUvHfAn+RPmPb
	165wKjdRgW+aMw/HrUlIaV95ZWjQdsolc9iIDFGkAAvXQw0vIkBBJ0+ng9thLZzUuBv9edRh2+Z
	CSdM62alMDbvORdDmkgeljWvFrLuAMQXk76BGDoH+Mq6zzb+v9POBPXq71YOrQCi9vIoeTlNfpH
	u4RK/E4SXqpNDvnEZAbwiSJ9AFtQ3BL8fXxYua0tlyREEGDURAIPK+acj/VDlKknShPslMj0sGB
	TtvA3dRzlOpI6s7Y6kjxO3+F343l+ejJtgsJu7l995G/QTpgeT29Qugn0SqYavZwynCVjRZFOyQ
	rJVA==
X-Received: by 2002:a17:903:2cd:b0:2f0:429a:e3a8 with SMTP id d9443c01a7336-2f1ba20a1cfmr106324055ad.47.1796676139246;
        Mon, 07 Dec 2026 12:42:19 -0800 (PST)
Received: from ryzen.lan ([2601:644:8000:37f::e34])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791b095sm56224865ad.29.2026.12.07.12.42.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 12:42:18 -0800 (PST)
From: Rosen Penev <rosenp@gmail.com>
To: Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Alban Bedel <albeu@free.fr>,
	Antony Pavlov <antonynpavlov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	linux-mips@vger.kernel.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: [PATCH v5 5/7] dt-bindings: clock: ath79: add the UART1 and PCIe PLL clocks
Date: Mon,  7 Dec 2026 12:42:05 -0800
Message-ID: <20261207204207.55818-6-rosenp@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207204207.55818-1-rosenp@gmail.com>
References: <20261207204207.55818-1-rosenp@gmail.com>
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

Add IDs for two more clocks:

The second, high speed UART of AR934x, which is compatible with the
qca,ar9330-uart one, can run from a 100 MHz clock instead of the
reference clock.

AR724x, AR934x, QCA953x, QCA955x and QCA956x have a PCIe PLL, which the
PCIe host controller nodes need to reference.

Signed-off-by: Rosen Penev <rosenp@gmail.com>
---
 include/dt-bindings/clock/ath79-clk.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/include/dt-bindings/clock/ath79-clk.h b/include/dt-bindings/clock/ath79-clk.h
index 27e31452544d..57d966ae9722 100644
--- a/include/dt-bindings/clock/ath79-clk.h
+++ b/include/dt-bindings/clock/ath79-clk.h
@@ -11,5 +11,7 @@
 #define ATH79_CLK_AHB		2
 #define ATH79_CLK_REF		3
 #define ATH79_CLK_MDIO		4
+#define ATH79_CLK_UART1		5
+#define ATH79_CLK_PCIE		6
 
 #endif /* __DT_BINDINGS_ATH79_CLK_H */
-- 
2.56.1

