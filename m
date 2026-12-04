Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380156;
	b=ppGu4ZTW0A8arlwtrZe27xCcY0XZYWDO43Q7MQg4VA8+JsyI0OfMNZpf1HyIu9Sl4yDC
	 IkBKNPsW6L/T7MCFQXdrB+pbFdQNjG8NfGbceF6NXxiQg8x8iORJ81qjPfcki/ymFyHpN
	 SldClhSYczXrIkem6khMR1Tc4x4OLl7BRFcusFXPmDLAwQW+OgROjF3V/7U7hSDzoA309
	 w0zfXHR5ClRQLb6ER9h1aIx0uE+DqlqaZe15FI++rBmbuGa+EVX1nWrC/x1vTlgHBxo0f
	 rlHC6bxY4hmzbvrTCHil/MoavHtPg/1Kk/3wmKWtOJZwTsueT4HGVbtF2dYmzKNSPwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380156;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
	b=D3IFvU9wnfEqLJnPDWvkMsa4Xuc1mfJBbrNNJ0pHcIVP6MAjULDjwozGzUciyO+yclSv
	 MHgEZbNTKoj/4x55DSgvEC4llpezSrt7fJ0QfZqxQ1v7V+8y8kCTXx+30tBvVfaTUYVcf
	 8e1rvi51E8OO8TUbdFbmIDlDViaT5udCOdvBUp2w14NN6H9hNANuP/+4mepUSCodmaF/4
	 Jdfqdj7XCn6vNuRpQ3vbDB/njm8oueCVLgXxNFvE9c+/DFlr9IURQKcbLdLbsXN+6OXsP
	 mhoKk6Komn8Xi3yI7qV0qhPIE8hiXmaZb45bSlR9q43KxI05Pxk+6kz8GyQ3U91vM2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rd5fy2ur;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 986DC60A260C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 10:29:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 986DC60A260C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Rd5fy2ur
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-844a8bf7e25so506375a34.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 02:29:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796380156; x=1796984956; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=Rd5fy2urz5Qoydr0tecGy0maU/1WvpgBXuaFl7M2P6mZabjpGEsJVg4W1HrSm+IBqL
         ecXifD1aUBFU8bkasAnsf9zOCH2bBiC9n6C/91tt/xTL3HcxpOUF8QfGvpiMSQt5NLye
         MBMDoJAljXmgmDI85TvE3FkSF3xksjf8CXFvAAEPACkAPDogEG1M40wfvikXt4rLSaCG
         3CKg4xJotojs9JT0hF4o6hSFr8KdZurezf7L2H9sac1bBkHVULrHduxiwNLr9V5uHAsw
         Xjtc1T3bTD/aruJeRglg3s8HODVyZle565/yZRXHigKnMwVuBG18hjydZyTq1ml0Ja3a
         MHLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796380156; x=1796984956;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=50LCxLXq1ONz60+fBQWM97PfWNlYgnOXKUeuJz0wWmg=;
        b=MPqGyQhiKg5R8gMvWom1/fzkpDORdaYOd41TybmP1f7MygCiZo3AxuYeW2KCV0OZeu
         Bt3yebq8j20yMhdOfSP8pycf5BfldUoWsL8/f4XXQmsKJM0TK31rQR9UdrOLjm+90ROY
         UgIAYVNOVxwv3xTtIpqpOe5igHto6ZY55WCaRkkc8Gfoxj1TiigCSyWegxMoWBSxtFDg
         eBODLH9NchHNvTQz8woFOKNhC9qi3ih9AfKEJykU2D0iwgfz4tsP6QFJ3PS8Rr0Xp7NL
         VI9p3Qm8eh5dAEw4aaFoHPTQEvOB0pWnhMKIQpGedZCuPeHwpbZ8YeNP7sLhHwAgV+u7
         sFGQ==
X-Gm-Message-State: APuU4Z9lBbLn65xPOe8NJWr9NV4sUtWYi5mh9a9GbuQ/4YNo0PNJ0uTg
	V6KdNd0DsITeynxBAzNGtaS8ZkFHeGbv9UnwwJbQuYWTkuO4C4vgqHlo
X-Gm-Gg: AZFdTZdzCULisrx56w05rf0nfGaKZN+s8f5baInVNA+mhAYhWQDIPtQRq4ubJOq71GA
	CRsaP2pRzbI+0hpQKDxoZfI8jMQeenQJjC/4JqJN0u1yXA0zHpcFAAcl1SMv8moHK4iPDPf0GR8
	25GMbYeGU5YsGCUdcN5I69x9LOtvMFlMVbgLiDAI8izloE/pz5So9qtoAF37OUn320IKKvoBeMK
	awZ04MpUNJjC8opXC/WiG4ycj4TGw58NkhkcJYE4gD4qU6Cf2pvHmri8Tnz77rEcGIJrvSoFDrd
	eHV02lKkmcwi4ucr/71vCO94FKdI/RGYF0rSd7VZUDFqVB8BEHg37Cp+KD6eD6S075uW0JdaByg
	BUr+b/PSUMT0Ibsm41+dQ9ABQWbR8AbEEPuhKQ2nFzK8Deogbdp1hma67KDZwk9DmLZXLv29DR+
	R9N+1YccJh+itWdG+WqibuHtiJZDkqbubHe7qgegpu6s6g54kuFXqO9zZuUzwX10sQfQOc3Jh/6
	9cFadn2TSDmiS9gUuzWnJRzygfCzaT1tEoy30RWLaRNYh55dvU8Vf5qOzAPsgE+oRM5yi/85X2r
	MCF9fgJtrrjLWnd8ASMLVa+fNmuPaqc/OXEgwVZrY8tiJ0IqWDHkLKuSOYLSrklZNBl0Pg0QZm2
	8FrbwDNLZ3rjnK6Ep+BBJfYOdMyEUpNOkUSNqJkc6Oxljd1bAAhQ752NTigzD74YSWcIG9hZe0U
	qd4bDYWQUzihiy90LsknTRf9bnEkRqcPqC71ly/XT+WBAW10gx11L2PcaDR/BagiHaWuhQMEOH2
	58=
X-Received: by 2002:a05:6830:348a:b0:862:c685:84bf with SMTP id 46e09a7af769-863f892762amr1483240a34.4.1796380155767;
        Fri, 04 Dec 2026 02:29:15 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81fad14sm1747533a34.9.2026.12.04.02.29.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:29:15 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Fri, 04 Dec 2026 03:28:52 -0700
Subject: [PATCH v10 07/11] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261204-submit-h616-uart-fifo-v1-v10-7-1a9fb4f79635@gmail.com>
References: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
In-Reply-To: <20261204-submit-h616-uart-fifo-v1-v10-0-1a9fb4f79635@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>
Cc: linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>, 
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
index e2ca126d58ba..fc1289073241 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun50i-h616-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart

-- 
2.53.0

