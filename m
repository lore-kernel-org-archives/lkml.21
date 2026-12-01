Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122249;
	b=RP7ncCdR1hiGFbSPI9/rIN4M90gr/O2ptDmZEoetI0DouOnKVGE0g24ybLu+CHE1Et7q
	 o9q2BHVfaTuy8gV1v8MKqQevt5hVaiyc5Ty9A8CBgyvUWEyMK0iVwNu+0gIJEUuwKuqXB
	 rJxTMxiuTCMiF4SdoRerzxrOncKx8QRjGoWqHG2ifsW80t85gqb0q7E8raWfFUFpb8zVO
	 4Y7ol2VIUpmH9EKKxHuH7bOvGEnSQ2KP2tIg7AfvAX5l5UyW0FjPADMGXNe1OhJxncpc9
	 1rUzMeGGZ1cFL+Wh0qMdfRPHV+WPmvR7VsJY+lkTy6aMzLYL8aU7cZHhS6QIdou42DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122249;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i26nNZwr87DRXuaXqOISNBOPmd1uRWqt32rMLpo1TPQ=;
	b=foyMSRe7Sup8g5Dnjs37wrU/5dPhMEz/I+4XOUjTvxOR551TpMvJf1+9UuBLzRbvQKlK
	 rwKqZVi1B0hL1YyDKw2fYvrCR9Y7Zoyws+Vb83NUJGTLf3sAFQVN40FQMFZmcfT4Hl510
	 7ffNH9NYTUDZSa0JIJMy6H2NBSF8T0CipE3scHx+zl7mJVyleMCdXsxSEe3eCgIO7aHb6
	 hMmxIpAI/JuL1o6SFtgXoov5SEqwaHbrmq4PMyc8fLyrEuBENGkBmrpjRlZQXftKeQnbI
	 xha0+vm9dT6F4iWqnai1PeCkA5RM2kA8dK8UNNeKEy/CmvFvHYwBJR/0djKaZNOhw5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djDS8dJ2;
	arc=none smtp.remote-ip=209.85.221.181
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com [209.85.221.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B3E7606A325
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 10:50:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4B3E7606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=djDS8dJ2
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5eafaeb8684so3524908e0c.3
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 02:50:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796122247; x=1796727047; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=i26nNZwr87DRXuaXqOISNBOPmd1uRWqt32rMLpo1TPQ=;
        b=djDS8dJ2NH7x2hYFQ1l5NNcD6E3TM4NASM3cEu//kJOhvZsJ9lsKNQppyccTw9sns7
         wjW9u1c/lK7ZsfstnJznNQh5/CrAhslSG0ahirD+80AYAkQcGlodLj4vBxbek7OP5Uzl
         7ucS/dV2Sm7MEUNxgW7A1BFdzlMunLQGs3SAhm4JVHM53CQKI0zsLy8P0b2YUctZxcx6
         2fxi9H+2bDWg/bjYDuf1NsS59ivBrZo7Hws+8/34PI96yKBk2ep25Jy94NhgD8UNrkMo
         23gha+jfDB6dgCQoQLkF/hH6GJZcu9FCbQDyYd08EG5dJ0/F/L+W/UfQRtEipeysAd9o
         DAoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796122247; x=1796727047;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i26nNZwr87DRXuaXqOISNBOPmd1uRWqt32rMLpo1TPQ=;
        b=lM3mxFKSmFnXjCAxyeESK7dFl9CaUeweUAtymoFgATZXtHGNSA20/Zn9W42UDVxbkI
         anfPhdq0Zo3PghxOlGGgb1ChG5vNttlhHZtcAWOE/jykFMPqYXokCI4XphEmq2hm07DE
         IaTyp+cECiyRUZHneF6TaQ+/NhPzPcxYjzOV83LTpZZTzQRJjrXFWgImRa+iDZb/G71U
         jNa/0C8x1MPL0MXhIZQw9km811KLpLoeLgAhbLefO0ajDfDD39CBbcVVeFX64WhvKqAG
         Sc8BaKKqm7Ap7GpmyTrn2IlpMXghq68HvySgPswCnc0BTtjJDyG2VYXs8ETFiJjnTamn
         AFUw==
X-Forwarded-Encrypted: i=1; AL+hErGbdKR+BKVLJ0tSneZHgnUkuPQcjCx5uL6de6Cfi4iBNQ0W0g7NTRaF0BzophI+CeKD6rS3MnsXmq0AzRY=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/FSfkGuun138T6ENcDEd7Uf+MDA8MULu0OwQ86MftfpBmnYAa
	rXomPS4r5ECIKSZhvm2YDmkibLsy0v4/xlZruphI1q7GQ5WqyjcEXlAO593FkRpB
X-Gm-Gg: AZFdTZf4afhhDCvDk5FmIsa49WZQ9nuoHdgc2C741AwTQIKlAp9QNeFzXtvrEcHZxNr
	fWGJPuZpPEaZx2xwjRx2OdrBYTe8bfW9Z+2ZMcxPgacHlZS592u2FGU7F9szG0rn9gC18dFZbOa
	l9GOwA1DmmW6/1B8hPuzZyrEFkss6gdRE05NFGULxdUh5cWVJ0bxz5IRAn3GX+hgtR+oP5azYwB
	q9J0fK9avDTD79XSc52GI4uL/ZDMvqDdDIRjrbqKxPbnozwOZW9ZsLNJZcTeGPoFW7PXS2870+a
	VAeK9jCSkC/EFwf/1ph+FbtrSrBSCUDYQmULfETfqx2jppSrwakIyHKK/PQc2bClyNIvyYQGi7i
	rEludp1mQX0k8rl1LkGgYvRK49OMDq2p9N144AcuZTer3+Ttaxn0D2rv1Ng/UQegMtn6rkdvQxf
	yafsp6JujUq8C/wGbdLTdQuk0CBs3xYgG0Nj1hQeKVqPzyedjOS7fVPm6uo1owZYp7WVurl+pB3
	jNo3yoNZP7oyxW2viie6umTKGCwBr9tGsPclFhl5aLdwStOjKMzpKPe9clfnlPjY3w8cN+hL5bN
	X2IKgiZ4T1q/1quJSmW7ulRjhUZAfLcnxchZhUW5ocDOlzax7sU/1ozWkAS3G5ty3WyzLEwKZQI
	w+B+UflJwcbBjxNC00s2Vxx7Rp1CULAq7qc53klluXyjP1X3W
X-Received: by 2002:a05:6122:338d:b0:5ea:bfba:f540 with SMTP id 71dfb90a1353d-5ee8adf0e25mr25035593e0c.1.1796122247255;
        Tue, 01 Dec 2026 02:50:47 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa42:d9ac:e1d2:86ee:e41b:f19e])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5ee8b42f564sm36291404e0c.2.2026.12.01.02.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 02:50:46 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: linux-serial@vger.kernel.org
Cc: gregkh@linuxfoundation.org,
	jirislaby@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	andriy.shevchenko@linux.intel.com,
	ilpo.jarvinen@linux.intel.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	Andre Przywara <andre.przywara@arm.com>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Conor Dooley <conor.dooley@microchip.com>,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v3] dt-bindings: serial: snps-dw-apb-uart: Add Allwinner A733
Date: Tue,  1 Dec 2026 07:50:34 -0300
Message-ID: <20261201105034.19895-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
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

The Allwinner A733 UART is a DesignWare APB UART, but it needs
SoC-specific handling so the driver can avoid stopping its clock during
termios changes.

Add an A733-specific compatible, with "snps,dw-apb-uart" as the
fallback.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Acked-by: Conor Dooley <conor.dooley@microchip.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Reviewed-by: Andre Przywara <andre.przywara@arm.com>
---
v3: send the binding on its own, as Andre suggested. The patch is
unchanged from v2 3/4 and carries the tags given there. The driver
patches wait for James's divisor fix [1].

v2: https://lore.kernel.org/all/cover.1792439398.git.vinicius.eduardo.pedrosa@gmail.com/
[1] https://lore.kernel.org/all/20261027-submit-serial-8250-dw-divisor-v1-v4-1-41714a75e15a@gmail.com/

 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index e2ca126d58ba..532392dd54cf 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -60,6 +60,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun60i-a733-uart
               - anlogic,dr1v90-uart
               - brcm,bcm11351-dw-apb-uart
               - brcm,bcm21664-dw-apb-uart
-- 
2.43.0

