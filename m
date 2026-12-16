Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391758;
	b=SdduBnQP47Wy6w79yUcWU/uO+T5glXgbLMRUAMAkt2DQdLVKdtw9YiKKyPO66NyDoeE9
	 atx9ZHlBTZ2YkoiweYZuDlmjnGAjDoGghfvlJekKMp7PhEujh+z1RqrUR6v3pv+X7nK5q
	 PDvBXmjUuBU4tbX4D8nlnlH7C9c5bdvReU6Efw17f6N0CXjm46jPFkbJj1oSX/M0CzhAD
	 w9ap+ojGNM07kKPyEb/5M2GizjR7FGQk4htadFuwsJJIPbfBPT4gacVfJsQouU0/+HRNx
	 78JuUQtwczhMyfZ3RKjf2oV9j8y3J1IZPsue0XkCfp0E23OdmIz3vuxyo5NOJGeKoSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391758;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
	b=aa7l8RqzWMivY0Z7bsJ7eSszQ1S0D6SfG9O8nL7zLykKS19SlOkfiE8XLK1OxIpWPAq8
	 Etx1N9W/5/6XpXo2HirUzPCWL0MZShRU2X+5PbINSqaEuKM9ALKlWCzRNbMzKycgfcpvm
	 0hT0MaGB94RWWldVnsi24G89DKrxSlcOaawajFvj1hEXr+wPgOymebT6wS2fek3YHX8St
	 uJ1zYV3NKd9iDfdPxIwxe7mOAG8jBrBYWNnZqV8A73/bgRELSkFcQHqKx3+iN2BaGCmQA
	 OBchzSC/cY9UHNrGqBCuK4Srub/wIyelxIuxPxDfFwXSyC984xtCCHLJDbjmj0uo92A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVh2xXED;
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63020606A68C
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 03:29:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63020606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RVh2xXED
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-71c60b5442fso911395eaf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 19:29:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391757; x=1797996557; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=RVh2xXEDZs7Z/cYiDUsCudSoRWRvN6IwL8ToPhZtnG+hYezgamUJFcFRVo9zgJlE4z
         G3b1rrGzs+RgdDpScaYc4S1CR+9tvW9oXYQdiUDO5caWCElsW5rL6iCHIV+3EDme5SsE
         Jyl7IcrKcgi424xHoXPSR8dxwIm282jv6bU6izgpYUEaKoK26NEjjBhnKDo5MFxO/Hor
         t0dUW5HTLg/HoSEnex+YB03XSJ8sTo88Jcg/xj6t8i2Q0kybx6IrdVrMHeRiKhgqlmxj
         /3HqfoVDmmMhAz2zMDxxkEQrmXoL8DulD5IGS7FTHUgYYEiu8QsUbpwhOErSk7UqBvXF
         7Y/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391757; x=1797996557;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0X464QL/9DfFzqfa4BP/boaAY+jjEiUmO6GvD0hjrOg=;
        b=zUZ9xh2GVxSSccG275cHXaSeG1A2DIwDhLi7xLxXAzCnZfTodryCogB5MTqvtUhWxt
         kCkTYZqrD6nwYVxVLLTG3wthqH3CyfwJd/1DycO8rBlW1VmsESdnPF4SNnsF73F9buVs
         0LG10PmvZjI4LWHW+Yfegq9P3Hk/XvN5IU0wRW3dPuAo7R8h2e7+izB0ZI1gRWdeuraE
         PTeLcFgqQJ/1Df3YY08zWJWH/wtbbg0z17m4bjt6Mvs4HIGaw+vKqezXiEiAN3G6vNaL
         PnHQyB7vP9CkjasRJCy4gnl2GznGNHCxjLVwqAFmk+wj8LDrJwJqnDasl1pjUWDpEnrX
         fK7g==
X-Forwarded-Encrypted: i=1; AL+hErGEdpbZoQ8VhFbCsfT8ut+Y3uxoLSb/4oxFb5ltw3+vD0XEK34LfwEWVJ66qqwh4k88eQLC/sA9WQ5+4Zg=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0RJqAsT+eLfWb60adqL9SqNNJgtbua0UMWjj9tuN4nxa0LsSj
	RRBH/gApF6PNANwrKmbF0eIlFZ/R4e1imkiPcvJQM5p4sBHM27yHKNLG
X-Gm-Gg: AZFdTZf1bvbR8TEDN3TN5oNPOJJ/VkpPPWk4TwFfx2XrA+ciZYo39aM0PkH8xLB7HoT
	KNPdeOnLYL5i2LkVaslzSs6w36Mar9XVyCsY/yHSMx91iyGgGntQ1bS5usPOHopE/7JTVL2XKGU
	Vfm2PNs4JDhyAp+7XLaKOTqsojjHSWP5QUglfzSQsRndORfb3REjR5LApiPi7Sp5jCXdLgXMs7w
	6j5dKOxXHOYoj0R8kQG8WNBq3C7gwL5qTPRSlm4m54Gxfv4DcF9DMEim9kw1tajgF90e/niw4kN
	966Mm0hKIUAuzc3OdefaBuLiEMo8C1TnNZWHO0XMoL0t4MZcE3jMFz/lLSnlFWtD4zc0K7/7Xa+
	grTx6I5x7jlK8ZswHPRpUswZGinJycH4RCGHHW0PQ6/wMT5BEflDYPVmEi719XkB+jonGp3jA+N
	qAogZwRTwXAN3tS0rwRf+ljaR6l2kE4lMpPciXpN9OTGEdRbJ7Y6qRC6g81bMaX20NBHEEIYIvy
	6wD7IjvJpE5eQGqsqO3AGyCNbI1SOdQj5Ib6lvM+10uuwV5rm/cXIGiMJI7s3KlJ/3ohophgGL+
	CQo81RpTWmGrYpEUqciOyiOttPfD9MIv2X398nq88EyCjw0sQJQZ+OeOs3P5QY/sLqpEYkWRcJj
	BBf8t6ztO/cP7Q2hIombOpJsBwKkULs84PEifS7HWmJTCfLdPuNTpAYUgGbie2h8aRhMjNxtM7m
	7fP3emsCgD9B+Pn++pNQgw0nHmEDm9e94GH6YFDeBOBdCADg9elpqqkyJNN6dDKpH1n7A1CR4D6
	I4=
X-Received: by 2002:a05:6820:810c:b0:71c:3bb2:2690 with SMTP id 006d021491bc7-71f6ebc2ad0mr1034801eaf.90.1797391757346;
        Tue, 15 Dec 2026 19:29:17 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:17 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:06 -0700
Subject: [PATCH v14 09/13] dt-bindings: serial: snps-dw-apb-uart: add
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-9-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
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
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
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

