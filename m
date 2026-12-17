Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797533933;
	b=LqjyiT7VEU+ifX04csrtyk9Gw/K4XhmOtHxPQNp26dP2hSQwGgWp1MD32eJdniR/tUTu
	 ret23I1jkxAhp7Plt2UCddld5hsTa3nSmeLkQQtUoyHQWQ7wsYjAPWFlDVdcJqd/HDR1p
	 9kLOpHS+SkrfZR03+EC3lOXh3bN4lau6Jp9IeyiIMbb/UryUfRxFQ7PemvL+T7kL/rP0K
	 H9bGotpWj8iEiWG/GbrPa/ONX2PbWGqG7f0g0bvyFkJQdMWRvzTya1bc7Jl/0tO6Py8SH
	 ciNK/a1Rza1N4ic/Zfh/nvd8xfun6V/2ib0fnYjksVPJz8zFVT6352nSpq0eHVToodQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797533933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6QsV8igKl1B70oMKkZBu1YrXEkKgS4K0z/JvEwMSOeo=;
	b=h3mFDHAGi6Kh43BIrJsa4W+i3rjvL/2qz26zYwzSnvbZ2kxCJQAT3ggTOZqez1DLGkei
	 bWmW2bkyNrPgY+Wp+5BzfM044YyZFoBHR4vTCSUMyFVCLiZdivIz+AD0jwAdjZXnLFZ9D
	 TUHRRdaasbhRmnATVoZ3Nb8L0p258CknrBr0coFmTe7k8ovYBdBAzxZft46AJiHlTODae
	 SMrm5bOr/JGT9SlXwaTz7XPUkV/gxKQIQY5C4xguGsSwbNZGQcdVDDL64XtpW6QC5bpQi
	 zHExjqlZpctleBZxdFtw+C+aKfnI15uILsfHmzpLBZLX6FH2EMioWJ/q2O3yiOIHREg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kToR25nX;
	arc=none smtp.remote-ip=209.85.210.48
Received: from mail-ot1-f48.google.com (mail-ot1-f48.google.com [209.85.210.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0722A60A3808
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:58:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0722A60A3808
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kToR25nX
Received: by mail-ot1-f48.google.com with SMTP id 46e09a7af769-866154e7ca4so497984a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:58:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797533931; x=1798138731; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6QsV8igKl1B70oMKkZBu1YrXEkKgS4K0z/JvEwMSOeo=;
        b=kToR25nXEPtfG8PiLhVOEpVjdAGgaj/und3rnJS+ZOvc39kXrXy45Ow8VkTFL6ALxx
         nA6ld2UJ2eW7Gihc1XBHH7qT2z5pkvtCC3qo8mpu3m2wGUkIEMLU0hsCjSOLeaIb+9DX
         +2Q5J+XsrJ8X2i7V6p46kU8eNf6I5JZSqAtHp/qhIrJRUvnuze7w/ZBi4++SnUfwVcAF
         t81da2dELndsS3AxbnGqm7KzdZVZrZPCmbkz52Tx3FEeTrlTPaTRiohL86aFCSH3YlhO
         cKyAAdYi1eJd9ouzC+znyTjBj/suIVueAOX2on8OfV3nJD5TVZjIrn1EMCpMx4RQXIro
         Csng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797533931; x=1798138731;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6QsV8igKl1B70oMKkZBu1YrXEkKgS4K0z/JvEwMSOeo=;
        b=MIb6pgIyS7syUilkEKeT8Se4CCR7nFtZa3L8Kh3eenJNpMVw5vmVZQFUfUFL+HgXB+
         9X8rf4KjnTDAbV+FxKHlWjb43dDYx7PjEpjGV/DxiQWmtyDjc3OKaNXBrMDBR5N+sp0I
         Al90shD8G9ljCa4eV2xnxCQmCVPrfWMUbXmeVOZpPIMrS743jQHjTTGeVtO/17CLanZ1
         IZgPVSw4kofP/PqsoxN9O9GG9KEZaFjxJu4h0dNsPXEOT7ALBeIK33c4V60yEUDTSrEI
         AUNn77quam2+R0VdrTPinbvkI1OhW7l3RMi47IeGhDzWl7afFKuauDShVSPh0Gmzs8Hp
         r4Pw==
X-Forwarded-Encrypted: i=1; AL+hErHqetE40ZLM2l3y8yWxGVvm2K6qFCJIxGugMsu0j9vY6Y1d7z1wKUir67ef6wg8Qg4r/CGLCvswSrPH9zk=@vger.kernel.org
X-Gm-Message-State: AB4q+uEp5LskhpIXCLsUtvu8TMBSytlRsUGDuxzn6NWmp9w7p7r6oClU
	44xBoW0ZR3qjxlIsuLotFsWF4r7Vk2iwtGTHyE583F4TWyPlqntqMWo+
X-Gm-Gg: AZFdTZelbFmvfibPns0WkSPZK+Hz+Zr39RS2K9Q7/lbu5r/An16046xleHK9+nmhHIS
	PPgZby/XvSYkxtS/W3D0DZERQ6qBtqv8MNw4VINPtbApffAKu7Nt/fxgGnTcslH/jYcc8CKLhIC
	uOWRfm+VrJ64i0HxLEYoWVCtYSFDONhWB/PsRbXVrTB50q9mVsvvVEp1joSAh/+HHIUydiP/ghf
	p3QpZMom4HlGu6GjrsVQ+pXY76Qk7rBT5a/kaNhDfdTBobDXeOp1aLsrcMLshHE225HXpWIeWkt
	Lw6HTrTl7PQKzcjV5Fyq88w5dLrtUpW2eTn5OP15LmEJlxk1Tg4ABSykWpMkyyAl37FFbRoq0m4
	I/PsG4uH3sUcw1rsuYYmBPHspG49gtFhHgB8Fwfn2b1J2lVkqieFx3fyJrttgH4YsZQJX2dbd3d
	jtw6TCLkoHEw4DU5J2bhdmtq5rphxGBLZHn/hJKoXXacq6tt+OwzFnZNu1zN+SEVWleKWR0aamh
	RM1Pee990bIpGdF5F5eAafzanZ2IPRhL+cQ2OceNtDVYW8as/LIQCJPL94ISqD079DHVvL6pANS
	g2NbqpwInFtLqwwokOWtEjo7IVEfi4nIT14yDaF7ghh+/M1S4KaTMh2lFEzhFznobwd/wq+Hw1f
	ydq/EdkAZZs77d4Vv8hk7aOmNMHFRRZ5XGZW1DVRGLUJTyG5M6FBejseDne7boAYZFsNkDj4vv5
	JxN9xweYqSBRJylZbLvsdLtp2yU5oaIJ4n7gvwFHrttn7XU2hEfhIZDJPwE3teGn+3lGyvBOTFN
	P1FfwGFfpJO6rg10SKcVBb8
X-Received: by 2002:a05:6830:411c:b0:862:c3f1:6353 with SMTP id 46e09a7af769-866303f6e67mr2264941a34.11.1797533931118;
        Thu, 17 Dec 2026 10:58:51 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865920d84f2sm9286480a34.2.2026.12.17.10.58.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:58:50 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Thu, 17 Dec 2026 11:58:41 -0700
Subject: [PATCH v15 10/12] dt-bindings: serial: snps-dw-apb-uart: add
 Allwinner D1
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
Message-Id: <20261217-submit-h616-uart-fifo-v1-v15-10-61903c94db4a@gmail.com>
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
 James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Allwinner D1 uses the same receive trigger encoding across its six UARTs,
but their FIFO capacities differ: UART0 has 64-byte transmit and receive
FIFOs, while UART1 through UART5 have 256-byte FIFOs.

Each UART reports its FIFO depth in the FIFO Clock Control register,
as on A523. The D1 and T113-S3 register maps omit the A523 RS485
control and address match registers at 0xc0 and 0xc4, so sharing the
FIFO depth field does not imply compatibility with A523.

Add a compatible for the D1 integration, also used by D1s, T113 and
R528, with snps,dw-apb-uart as a fallback.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
index 7ba89b02fcf5..1e41fb8d359e 100644
--- a/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
+++ b/Documentation/devicetree/bindings/serial/snps-dw-apb-uart.yaml
@@ -59,6 +59,7 @@ properties:
           - const: renesas,rzn1-uart
       - items:
           - enum:
+              - allwinner,sun20i-d1-uart
               - allwinner,sun50i-h616-uart
               - allwinner,sun55i-a523-uart
               - ambarella,cv75-uart

-- 
2.53.0

