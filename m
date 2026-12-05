Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796460180;
	b=S30ldelODKoMJnnQF+pDxghB/1wNCGPlMd4EjnfFYYBYi+mrISdB3MJOBJfKZsyaxXbZ
	 OcN7ApcDL4zhdZA1iYNaxfmwjiQKyhfav1K1fbF5Y0sA0sD9vAXNc0IzJ2GHitfnYooox
	 ducAku7Rwue4mVeKfJN5qphuF+OQ9rPHrYy4PqWkfKn6FtLv9yNnZ5Ugh6s6vJJquwQEj
	 U9wE8+X4Cmim0szRSnsm3SboQn/06ExGlQD8R/Po8xATRxfAYeMmer756huQ4NzzyWDJJ
	 9iRzf0JgQ1BiTZJkyZ1MxDEFo98owfZN4xZIq0C1c1bA35ZTZzLU/TvVNMyjWuWDCaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796460180;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eQ1sFvtsURUfvWfIgkjNLyLuePPLfFlliyt5LStoNt8=;
	b=JffyC7VR/qvIpGifQBTiTlLhlSdWQUO/BM98Zltb900AP3nhCMY15dLEa3Faz3bGbvVU
	 QZ2A24IT2RVqrqcXG2eqLYs5b+9FAFt8DNTCcNHezuvfurDAC7DL5rHtTOvLiK0WhHPmm
	 Mc4W85iEv1GyKei/9TTlG4vdzofk+iwjXKtd9LOjSyDasKOVSlv/cvEixUfcIlvRt+8Cq
	 1syKG5RB8zS0XE42DYMgyuWe8qAk/nPr4HWmfHQbhfO2w/TtcXLGeEh7c5G8EEAPcjY58
	 B4JpeDE5y1B8CDwT859ZLNGq1RQzEGX316/DHDZGLuRc3Ph3+nuoDdp7y4dGTfNR4IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXFpyRlR;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B68606A32F
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 08:43:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31B68606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oXFpyRlR
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a07078200fso1017434b3a.2
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 00:43:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796460180; x=1797064980; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eQ1sFvtsURUfvWfIgkjNLyLuePPLfFlliyt5LStoNt8=;
        b=oXFpyRlR+XMYd89DUePofsgB9d6uhXGEwkhXffQKaIRqL0mrdmBPWARNUmP7mX1LLB
         dXXdq6L1xxTU0Imq41KcfyBvAd5d2HbYRf38SAcjmgKLfcMpHFiwnE/T9V8otdGKcCQd
         k+SQAJt8vf7WBmNUrQQ0HNzyxlnVPSMBg5H+af/IWiyyis3bWQYO79oK31EZu5aGasRG
         kevcc871y/qeFmMNpX1Tk77IhZwHyv0wKkmyhYoL7HXz0JUvZKBhBfQMTLOMDaWHHsv+
         dUge76tVvXZCw0cutw9Dwwu9VUAwX50yGB419cnAgP9HPFg6uQcDXgUTBoZH4moOJzxD
         M30w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796460180; x=1797064980;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eQ1sFvtsURUfvWfIgkjNLyLuePPLfFlliyt5LStoNt8=;
        b=bGLQhrWPUrsLy6m051M7EoXD3VWYZvSmsJIxR9DUV2P3MDNu00/I7eqG1VgWMQW2iB
         B7PWVRnRkttR2Fity7S5+Z9YQq70EAp2wu2foGVDe6aEbyAJ9Xo89PEJ23dZHxvuQ+bB
         UQK2porIpIZg9zErDftN206XggPIncI7c5gUOMZHWbkFMQDLkGwVtcmR0udhHq+qO8WB
         WTPoY73spv94wuTenYGjDs96F095yBi4E9ClgeqBnu0EpFdBtmyYCjfcugFZPAgNm0Ww
         FfD49SGeKZGXILIF35EjNhNJFqVh33GRng045Z/CbkwfpvUz+GPmqWAqkPaMfJXHDYb+
         UCFA==
X-Forwarded-Encrypted: i=1; AL+hErGYsyFHwpTOask5U0ES3Gk1TEMP8tYARgzgRovuxUVk1gNj3Mi/AdlU7Q6iHqxJZjE8HoDm2qREiN3rKHU=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3nLp27QdnSgwgmVFGGGo+nrGN8dJ8zzd2V1kzHETkvnq8Narh
	2y0zEqJTJtdHm7unJWjKCZLkMj95dKDtEFuPAvEqVUVeETdiNQ7M7SEr
X-Gm-Gg: AZFdTZeLUfXdJX/YaNUYklQZGes8Tqb9ADV4Ee+tfUu1nXYRJv+gH201i45WRn1jYHw
	SBQcOEkLyJvn+nwLxoi3BEOh3tw8gT9rOzulf9toaXA/VBy8xLt+/7QKujxBCsUT2GqKXuj2NSL
	C5k6jovMniMqgNxCcCLXckqNSTpfAGJuSceia7h/9VfyoM0UGiaJaWEiXKduAfdWC/z/qv32yHC
	uqvKYuHDdx2lhWgyEST7WXR3LRIyTis8HLDdgFsS682b49ZGz70Z6g824slg6kkgHXSJOGETbIQ
	4USHM1tRgyJPJXUL4sLchgzXVnJOVaFIxUbTmXdHR48PREuJFf7P7OBpmJxds5g+H8EAMynHrRT
	A2xGuXjLDB5beaCPynGSKTJRD9IN2WnIHS1jTMNh56d3icBZB/1EVHTB014Uodk1Bx6C5fyU9g7
	6CAmFT5lxAy7DTlf3TPUbDi76LgrPhNQt3u+wcXMDir6oAQ4J2lmM/6geMcoQ9FB3T3xiTT4Zt9
	uGqzBl8ICmyjtgTgncfS8bKIp2kkN11tGE7aGfjaPsY0pU8Qfly5MngJqf4i2u+3Z3LerVJLZrS
	q3sF9xW3wuOU5vQsGrbPY/+V+wlruConulCNrm+IJzYivPKGQa/wQoTLWzAyIftmdV/f5vTKddY
	RAdI/N0+lJ4gPjyciN6YqB/inPQz/e2hQQpQ5MvdcTMU=
X-Received: by 2002:a17:90b:2882:b0:3b1:8380:a9a0 with SMTP id 98e67ed59e1d1-3b5e0699432mr3877289a91.46.1796460179643;
        Sat, 05 Dec 2026 00:42:59 -0800 (PST)
Received: from acemagic-m1.tail4fb79.ts.net ([2401:7400:c804:b668:4635:cacc:386:30e9])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc15f49sm7753670a91.5.2026.12.05.00.42.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 00:42:59 -0800 (PST)
From: Ho Jie Feng <hjf3108@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	=?UTF-8?q?Rafa=C5=82=20Mi=C5=82ecki?= <rafal@milecki.pl>,
	Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Ho Jie Feng <hjf3108@gmail.com>
Subject: [PATCH 5/5] ARM: dts: bcm47622: Add SPU-M crypto engine and PDC mailbox
Date: Sat,  5 Dec 2026 16:42:21 +0800
Message-ID: <20261205084221.1564842-6-hjf3108@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261205084221.1564842-1-hjf3108@gmail.com>
References: <20261205084221.1564842-1-hjf3108@gmail.com>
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

The BCM47622 integrates an SPU-M symmetric crypto offload engine and
the iProc PDC DMA mailbox that feeds it, matching the existing
brcm,spum-crypto and brcm,iproc-pdc-mbox bindings.

Add both nodes to the BCM47622 DTSI file.

Signed-off-by: Ho Jie Feng <hjf3108@gmail.com>
---
 arch/arm/boot/dts/broadcom/bcm47622.dtsi | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/arch/arm/boot/dts/broadcom/bcm47622.dtsi b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
index 182ec9bcd3..60e1f556a1 100644
--- a/arch/arm/boot/dts/broadcom/bcm47622.dtsi
+++ b/arch/arm/boot/dts/broadcom/bcm47622.dtsi
@@ -102,6 +102,21 @@ psci {
 		method = "smc";
 	};
 
+	pdc: mailbox@8001c000 {
+		compatible = "brcm,iproc-pdc-mbox";
+		reg = <0x8001c000 0x448>;
+		interrupts = <GIC_SPI 91 IRQ_TYPE_LEVEL_HIGH>;
+		#mbox-cells = <1>;
+		brcm,rx-status-len = <4>;
+		brcm,use-bcm-hdr;
+	};
+
+	crypto@8001d000 {
+		compatible = "brcm,spum-crypto";
+		reg = <0x8001d000 0x64>;
+		mboxes = <&pdc 0>;
+	};
+
 	axi@81000000 {
 		compatible = "simple-bus";
 		#address-cells = <1>;
-- 
2.53.0

