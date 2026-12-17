Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533928;
	b=tbCjWNulQLkPRD6Mgt5nIAaZyntC85YSerQ0r60FYt298ztezb4+NPVrSQWWXVplsACd
	 cBOOZcEzG34/HY16r985tM+EYMHahByhcJEljnGwJ8nrSbh9zpLwF5A2RlZZPbetvH+nT
	 G9NjtzRzFgTMiXfvS0LeQxTeKq8jMgr43wd9Gcgd1G4IwySFLoU5vHBic1sqBxJp2wQdN
	 0KCnOm/deEIiqvyOJqN74GE7AYB/4KlRKkpgJTpz7vyOt3DW8Mt6lCbLMtQVWfQCRWi+q
	 MF1+YX+jbjZhbuJKSmbYe0hYxfh0Xe8wuOR4oThVsitXFnoEb9K1fA43oWDH+UJIOVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
	b=HJxY6PW4VJLMX6X+/GuGMASXeZJcUcpKMcfSkn3VHI3g87+HdMz1PUgpMlDyDcN6S4/O
	 kyt+vWc/OGDAkPx4DiTHyFkLIRjMXcsgRcZj08fkx8czpxFDtr3MKYZ791P17qSXDZHo4
	 IDgfnccm8Lj0vlE33YYmnCMJ6YZ9wBOTMSTCCFtCm3cXtRTWMnlrFUYdaBfDePOOaF9Qd
	 Zt+AHZZHzzQlPck7xP2m3FmkrmDVXk9nVaZM1LBB4BvY+gtHVBgE9nTD63D3pghgLpJ40
	 ZJpVj7CxTMMzdakQV5MCeoqTHe0uesY6eT/rz5Ap3Q5mZc2UNLmWLPTyryGetGC6uHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhOXQ6+S;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C001E606A685
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:58:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C001E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IhOXQ6+S
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-6d290b10a35so476877eaf.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:58:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533927; x=1798138727; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=IhOXQ6+SlzJgY8xX/jL+j0fRAbtpCS/YSDMeMuT4n0LR9pZX4D2zhjSaNdfqlcVeEq
         27lyGDB2Cd7U6tb6LNYFqsE/5Hidu3YPLIQBGmfpzq9he6Nhzroxb/htMkNBYC/irCks
         7I8lmp1K2RuXOKclpyRoBe0m9J74L92uB8qPAcqhmcETZ+XPv7gREd9MQNTwIi3LiGtk
         W0am60RiRlr2AzvKWK7gI/Q3iQhbdoCS2qDzLxEffdAi+ipcL9flZ+UZz9TGpUsNjjGs
         xHjxL0de/FWEL4b3QtQ9jkOHtWNL6lgeretaEstU7NB6jLgiRVQUIunx7KwR8vz8J22k
         PF5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533927; x=1798138727;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=oBsocvF6luyZgSE5jXIGFOKbLDNOfbL2yNOaqk1EW443eE+hc67g0xOAdKwV6GF5nH
         IloxSud7sOjQbNiVgD8lFbtfRxvMZs+se2tlPl/gSU1WgdnxvVcrwyktunXQRtvLhW2N
         0jTrG8HTWd8UJIQEQSbmsr/9VYvcf81JeKIe4wmzCYZhKb+9dDUNaHeGM4QhnZRou/Gx
         RLMeu9zGTzNv6dwPno+2LNsA3LrlKRaLTeJArqL6PsFG2+Gw/S6BqPSs2QojDlBBOKio
         jQ6jCBAkWHPOocTxtabk7MD5Tw9fpNBNm+QraEt073m9vT9y8NVAdSDOZPHX9BDSO0aW
         KaKw==
X-Forwarded-Encrypted: i=1; AL+hErE8ssFIVrjl/dSNCBm3SQ/C4sX6KoTB6nBjhehStmfo0bS4j6pxRFEHt6CB1JtmgQMcV7CcE76gEUbjyvY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFqjFN/Hh7g0dsGXORwuKKeUl/uGe9Gfe/VsS8+2kbtSJZujsdT
	ZWdsrqlE7Zump9GK/YjleqsONV3K1X41wy+qM0AMP5qsz+8hre5Ma7gl
X-Gm-Gg: AZFdTZcFQNzQwR2q2hgBqIfmSleTEDa2OIIrVaY5Nprw3mGEH20ZjoDXdaPyNKwWZ/0
	6b9p4B7x7Dvq5SIJCHQtstjZsOk7Nl+gX2XvMP5QVN2PP/9OXQ0vr06U3mO56r4yHgDv+5Fqlj8
	YxlnrcG9vLpVSjym9abFJm2b6u32/2/IjED+jvgV/jotrto/TkcJvOrJrZSuFLwioB1wd1HiVGS
	Bgmpq2UtoB5AJOa8u+DcWW+LFxdkxWbQDhGO8D+8v6DCrX5SYJb6K6E2nPzI7Lj0sLxsar8TnuN
	Lc9jXH85id1JZukrqRvMVYNqdn2CeJEUpFHwJC03x3BCxgvEBiTNzBclyrfBnUwW9t+dNoRAvMj
	8rwV8ZKLCOeSjwvW892JMDd2QzlcUI+eBDFNQqY3ngi3rnhjctfmZwluZOLN7DGVPSX5LgvBQ4J
	2HrZZu9QKcwU7Wy+zDtJ0BRQ/g+CttMRupbSXjcxLEkimimdI3DO/dd1Sw1NfL9Wo/2kpqDrLv3
	2k4GhW3bxRrXx2QRFfG5nJYID3IctPK3C4ZJ+0JWZ6OGWYvOFu0KJbxwaNFA1FWEuLErlotzAdw
	yIHpvG3BcCb4ZMxMlZvnxKBqPoIqm+izgvsGkIbxUkcbdOAc0zVJZ7gBBEyMlY3CPTA2Qjfn8/3
	NPon8ZA4OfZ+ysJTrOjmQw2eKhckgDG2FZYz0iSUEK+HM/Z0Woj09oCaUyZiogwIJeseX6+Mqks
	CSEt8x8t+my6GkxoCDw9ZTf6Hcr5mmIZkcaMhLRFITikEbqHFJbJVn9rtQqhvNesno2a+I3P2nX
	gQ=
X-Received: by 2002:a05:6820:1523:b0:6dc:a915:335f with SMTP id 006d021491bc7-725dd2acfb5mr1983439eaf.88.1797533926860;
        Thu, 17 Dec 2026 10:58:46 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:46 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:37 -0700
Subject: [PATCH v15 06/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner H616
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-6-61903c94db4a@gmail.com>
References: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
In-Reply-To: <20261217-submit-h616-uart-fifo-v1-v15-0-61903c94db4a@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Angelo Compagnucci <angelo.compagnucci@gmail.com>, 
 Crescent Hsieh <crescentcy.hsieh@moxa.com>, linux-kernel@vger.kernel.org, 
 linux-serial@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
 James Hilliard <james.hilliard1@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev

The H616 UART has 256-byte transmit and receive FIFOs, but its DesignWare
component parameter register does not report the FIFO depth. Its optional
register layout also differs from the generic DesignWare integration.

Add a specific compatible to identify this fixed configuration, retaining
snps,dw-apb-uart as a fallback.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index f380cb0237a9..35555f3bd309 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - ambarella,cv75-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart

-- 
2.53.0

