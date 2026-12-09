Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796843919;
	b=4f9LqypJkazQ4wjWszQXdeA2i3e2acOTl/AZTgTZSYz7Rc3yYu1J/rbLCe6TLWcAtYdN
	 VdlangWbTlqfAeaE2gAdNaPqYC14+NveegOGZ+lN4gVRUWM4gNpm7pZClUFacmGWKR6xz
	 z8A04uvVcfYo3MsbiUZ9AFgrvccPKroZMi22/klX+qHm7LwYMJjShSgIyTqadqifAqLaJ
	 v4YlKrT/tYdheD41V6B8S5CYSlNAy51t3q3eOPMUhlJxNz42665WdWQVFhjrLZSWfK6nS
	 /rfqmqnxgsqkMw7jtP7v4ZctvDCCN+/tytRh9jTSsbTPa/gy0A7KcdoLJrDxKf/aZrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796843919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Date:Subject:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=/yQDwXKx6KN1m25lOfHPePjh3B7ppLdMqO9vzPUSduY=;
	b=va98CKQVgYvRj2xkZS1nvQGBYSQJd4mye/XdlQR+L7U11Qm7py+o9hJlK1+eA0QWhNUc
	 tlw/XqRy4JQkl6kgGoe6s60tuE8S0yEt0o+tRX6P6+Ur72H3zyE7j5fTFmwsTbrRy5QB7
	 XZbyoUNgUdytOXvcnUSOLu7Ik9O0hju21eQwhW+rQO2ag81qt0jeM88RkByfzBond49+b
	 OnmmX1jlblipzS/JDt9wMCVr3IU0BA9pQ+urGMRVXdeJ5qk4IX6cnjk53wz810qmbOItZ
	 dk7wwnDfhgkSzmkH+qlp81JjeEyDKBaa8bUJsPtD+P245DzV3WZMC/Uauh/W61W9Wrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yvci0Clh;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7BA606A68C
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 19:18:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D7BA606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yvci0Clh
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5be53e5fce1so1624110e87.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 11:18:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796843918; x=1797448718; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/yQDwXKx6KN1m25lOfHPePjh3B7ppLdMqO9vzPUSduY=;
        b=Yvci0ClhTmRcao/CkQNtJdFcfDuh9lFBDH3V4cv8rsYg0gz6rTK6ToJGkBjafKYNaM
         6Ld7Qu2FDNUcDJSxETq8XxG0LXCv3512mrAw9++wePV3KaVuUYFGTweV4dIDs1a9ntH+
         nuxRghY22mKv16G2pLxuw2O2bxKRIHjNyE5zqpwyFi4zGxW2vxBahcJO4is2fyyC3x7i
         i9mXqmFbkU04H79ZJul1oDke4ITKbnQWmIRUWrynRozTV1M0a621Wx+mA3xgUlTfq0Ib
         EV5BxsxkY2j0KvBR3Mzi4E6Uqzv0QeSk6zUdEHRbJhrfMUeAbaKsN7tpTKiyt9HOu3Lz
         KkvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796843918; x=1797448718;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:subject:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/yQDwXKx6KN1m25lOfHPePjh3B7ppLdMqO9vzPUSduY=;
        b=y0QPBjKCpsBhdRPDUOiGArEirOhUVTzG7PHdaEQ1VaP3pJiZ4aMol88sMlTp249TqP
         Y+BGs5e8NPaawfle15iOr3rhKgTk8iPebDRWOj0RwUVe9+Dm5nPq0DBSCKNwqVeXUMcA
         WuDtFEAoDBSo7OoQbaUiJ7cViDLnoiX9JVy+Vu7hiPsSKbQfnIHFQbCXMCc4jzxt9U3C
         8OabLfURimJ+ArJm2javPSCRiPb5uHaPC71cEAMB4ZQ4ayrC0NcEIU5XN7Ky/JGVMKLt
         m4gKuiuNVGSTdwYeqJuST1X0L6ZxufnGHM/uVJn/ph2C/3K3gVx/P3u1WN0l/siD2yUG
         Jfpw==
X-Forwarded-Encrypted: i=1; AL+hErFjRjDVhlOpZWhbd1mtdk9BgOxg7Wtjv2qyG0vDJ20AbcS9m9drKQy4Z5uuv56cw41ivoe5jEjtQCQWWdw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFEzyuirPkvKc2W/bhrc+7tTA9QplbDTPdxRtDI1Sl+qyuwj+GQ
	uBpNoRUXR1NufpF7T+/lR1vfwTeYjBLK0ozVy9WEmjQv4xgNs7trLriJ
X-Gm-Gg: AZFdTZek+Sqwb2iyhhyL/PSoTSXONNkSIq9NME8F1z2YUGtt3QuaOgpb1cTUDEX37Ka
	J02veLGyZwQmDp4Gf3xa2AD93IQW1IzL8Sro9/UC+CaIeOfYSSJ4LQd8e9GKITTLo6KGxQwfGR3
	aOFRkNKl11uH9UOxRZmviGLyR69ldrp/G/q8vGCOQc5R224OV58nfRcd61CjlRRvmRwOsOzi1XN
	vn2Zn9Uo+oiqmhzPbyRz1899p07F60p+A/e8fxG0Gratj5lQml3cWcT3D1Av2p1Y/ZApl2f+yLZ
	YBc87tcZz6DdAvFTPqdvoYZFOtXznNkpYXnYm8LM68NrhWwL8KrQ2N2V4StO/yMaXZ3UgZQnaG+
	xyforv+fd+EoUpB3VszCbajYrTnA9m472UAX8JTtzFNXD8uuSBlkR/GMfmyQsRIpUmL2STW6bgi
	JgVI/E/rr0ZB+k+7wJYeCo10Y8NIB8tDMA8mlsitdB/X8cKRM4ddCfX5tNLHik2CiG4l+dqfdZg
	0c+Oxqt9W8b5adLQ5BKEQxMwu9nu1/F4VgixdEKdXJpoR3Gyn0lbkTKHAWWQwjtLacd9IIIuz2C
	ULeas7TjoR4lFRyH4DUMkQClF7OSmqxo8QaahxjDEBYa/u2KhBNTaM8MJAfpzTV9CoPFCp/dhT4
	b
X-Received: by 2002:a05:6512:b07:b0:5c3:a674:3706 with SMTP id 2adb3069b0e04-5c3b4bc3664mr986200e87.43.1796843917571;
        Wed, 09 Dec 2026 11:18:37 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4595e4dsm716748e87.26.2026.12.09.11.18.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:18:37 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Linus Walleij <linusw@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Jiri Slaby <jirislaby@kernel.org>, Russell King <linux@armlinux.org.uk>,
 Alexandre Belloni <alexandre.belloni@bootlin.com>,
 Drew Fustini <fustini@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org,
 Jason Li <jason.li@cortina-access.com>,
 Conor Dooley <conor.dooley@microchip.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 22:16:10 +0300
Subject: [PATCH v10 03/10] dt-bindings: arm: cpus: Add Cortina Systems CS7542
 enable method
Message-ID: <20261209-cs75xx-platform-v10-3-157c730d7a41@gmail.com>
In-Reply-To: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
References: <20261209-cs75xx-platform-v10-0-157c730d7a41@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On the CS7542 the bootloader parks the secondary Cortex-A9 core in a WFI
loop that polls a global software register and jumps to the address
found there. Add the "cortina,cs7542-smp" enable method for it and,
as with the other release-address based methods, require cpu-release-addr
to point at that register.

Reviewed-by: Linus Walleij <linusw@kernel.org>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Fil Dunsky <filipp.dunsky@gmail.com>
---
 Documentation/devicetree/bindings/arm/cpus.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/cpus.yaml b/Documentation/devicetree/bindings/arm/cpus.yaml
index 96136b70dacd..7a394c500d6e 100644
--- a/Documentation/devicetree/bindings/arm/cpus.yaml
+++ b/Documentation/devicetree/bindings/arm/cpus.yaml
@@ -269,6 +269,7 @@ properties:
           - brcm,bcm63138
           - brcm,bcm-nsp-smp
           - brcm,brahma-b15
+          - cortina,cs7542-smp
           - marvell,armada-375-smp
           - marvell,armada-380-smp
           - marvell,armada-390-smp
@@ -484,6 +485,7 @@ allOf:
         enable-method:
           enum:
             - spin-table
+            - cortina,cs7542-smp
             - renesas,r9a06g032-smp
       required:
         - enable-method
