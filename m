Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796680709;
	b=LGFjwCwQEZW371EOB1dnYp49rlxTmoaN7r9rRrl6nBHtImexcbbGHNASTQRwWF1INAgX
	 bXug0ioTp3F8Zegf86pJBxeOSw87Gw7SyBUh1DktmqqRvOrDpLcmNO7nj7lcDntMhfKF0
	 AclJSMj72bP8lg6x/vKq6XKm/ewj3vZUdxdFdXiQb7xEbyRA2i0mMMxcBAb5lu1KkDZ1o
	 gfq1Ta0BZkvKkxLyVZhYL1Ive6a+dkuLXybDiQmnfI4iQHOE4h0cXXqcOFLs1VeegaWRn
	 FkbYnYr+5aZ7XU+yqoG1gfzyl2wn/KVELRB1iuPMuo/oM0OyZec+lQ8wMKcMTUinbPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796680709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PjgdzdXk2Jjvx0PK+NojWk/2mQtWysJF0hmX9S8KL3k=;
	b=ugFf4nlbRUHDPiFl1EYhL2gAehzDV0n7UAIC24I+0rRC7KQk+sZtBU5S914o1vZK/OXE
	 W2Xe1NpSMc0HQaa9Me/fYsk3X1bD2hl8PA3D1rJbx29kfjFVR4n9ei680n9A88yl+2AWG
	 KpnzKICMaVtdFf9+2AwNTyLGatZODJV4P6TX6Qgf6lwhI8h9t4gNqA5pJ8HqQYZ6sGYIq
	 Ur2OLuxDq7Ha4FMX+yc6uagYQFNmOOYoyIJaUjyibwQvxOVhLCL+MVU3ViXzFnCB1ixTp
	 6U/rDZEBjwzMx6kiI+IWiGzEOGfziGYjVcye9Zn/ZPzvPb3+uYLveIDBKYEZzxB+Q+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hiGg57lY;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 882B3606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 21:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 882B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hiGg57lY
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-49412eb1474so2159162f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 13:58:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796680708; x=1797285508; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PjgdzdXk2Jjvx0PK+NojWk/2mQtWysJF0hmX9S8KL3k=;
        b=hiGg57lYi3cTuQUKzYiGFxq1sbVqSL3b8LU+jiGBCv60KPyNcbtS2DOMfplTApDuOm
         slLN0NsfYI5MJ+AnDqSXgw27AkXut5El1uwvZsYZ0Oh+9cOQMOPOc5OD3oAM910X7pcT
         348mhKvaF9XBHQkb2P57xJ+xTeOzvAs5X8PI3qBk17qdBa5QjYjjibfirHiYrTx3VHiJ
         qxM4J57fEbHIEjNuak699b4ne2tPRmNbBBdNlX32lmx9xjmsMWWqaERjIXXWQ0vYTfw9
         x1VXFKeg9CqfYcWZpq0nfBRXvnA4a7SfvP0f5C920AnVDUhlDGoR80/qpfrSSKf3Bw/j
         egdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796680708; x=1797285508;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=PjgdzdXk2Jjvx0PK+NojWk/2mQtWysJF0hmX9S8KL3k=;
        b=h3lhZtgnjf78SapS4sPxoTfqi+14lrDJKra/TMuvEAKOtfv7ypz0phmpUssNc+efrL
         GXL2MALegaSBkqDtNeRkkfvlyf0NRZ2Pxxit/GWRuqGKT1eexHyI/vX+WCKR3MKh6+ly
         Wd/lCoNsimeGUHyfSwCn4zmXNNyY3cvCV7NVWoRuzudnBxLWpo10hk1GHM7jiptGrCz5
         2ivRNnde1vorW9tDWUYyHpJKil9vUvdi+Gkjlc6P+QNuTRXg9z62WS9vIdS+7kmGb7kq
         4ui27RQQKG3XSzBe1G6ifkNHeVLYDdEPNyZDVi3/JgoGZgJPT51FLf8ZwHlWwCGCnKxf
         mTzA==
X-Forwarded-Encrypted: i=1; AL+hErFEtvr0oWNr6ujxyATWHshwX2GmvXh3JNJ4/7VDrGbKT45OyH+FRAWpbHx1Hn3d3yOhaphoZWZAUZCJFKk=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHUl8jj3id3GN+T3+JYOZT3hZxCWjJpGmW5d8j5LJHw3KuBx4p
	9SmYySerMmJerTY3ZHrbBuTr+2CIs3u4CjZ7/GumM1sNS2vfaLwblRts
X-Gm-Gg: AZFdTZe0Zh6IQS9h0nP78Js+RLhkGTj69bnkO4gLQmd5t12aorN4rAIf8GCHrxIizCa
	ATa/mn6IaZTu6ZpI9JGuTZFDPf8qw+IrahILmLdxnlDQJiAIUsKMMUmKzNdgcJtRpDPVxVHICNV
	uYC6BtUKTh3Ew9Ifpm1EzDS+S/Eto0o1YxrlRtwzY2NixYQGFUvd+3IImlUijvYwzAyo0g1CcUg
	mlxZr1LdpxJyqaFDAnltryLyVsltg0V5rRbN80KClSxy2Xhw4xWlbEmZv7UZNnqKuNGBetrKOBv
	R621Fxw0BIEHNWjYg5eV4CtwpPGQRb3P2GZPPf2KPFyWp8C7h+ZJ41+Re7zcZX/HEcK73t9ePLc
	xZMJ+3VFPGoDE3bkRlYc2T4rGclAWioY4L88NUt0fiXoOxDpzYB0IANGZuSeMTiU7roV/azUGT5
	c9miAkXDuSwQ2cMlTtHmyMnxaTzbFq++OosplpgCz2oXj07k3mBOnsxJxETWse8y/eIzPqGP5fb
	cdpv5joPB/LTn3fsy/rzn+QSIu33ZrE8qiEn3BGdLIzfMKYfPJuMDZSWZ6DKauaKjQwuQEUwnmS
	gj2VydWYyb9oH+gyi6x84yDL6Q==
X-Received: by 2002:a05:6000:4541:b0:4a6:ad0e:6cd4 with SMTP id ffacd0b85a97d-4d1ec44a416mr16953848f8f.48.1796680707804;
        Mon, 07 Dec 2026 13:58:27 -0800 (PST)
Received: from localhost ([2a02:8071:50c4:a7a0:969:aa02:c198:7d11])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08d42sm25803014f8f.55.2026.12.07.13.58.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 13:58:27 -0800 (PST)
From: Wadim Mueller <wafgo01@gmail.com>
To: Conor Dooley <conor@kernel.org>
Cc: netdev@vger.kernel.org,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jie Feng <hjf3108@gmail.com>,
	William Zhang <william.zhang@broadcom.com>,
	Anand Gore <anand.gore@broadcom.com>,
	Kursad Oney <kursad.oney@broadcom.com>,
	=?UTF-8?B?UmFmYcWCIE1pxYJlY2tp?= <rafal@milecki.pl>,
	Russell King <linux@armlinux.org.uk>,
	bcm-kernel-feedback-list@broadcom.com,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v2 1/2] dt-bindings: net: Add Broadcom BCMBCA SYSTEMPORT
Date: Mon,  7 Dec 2026 22:58:22 +0100
Message-ID: <20261207215823.61045-1-wafgo01@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207-sagging-clarify-6be52e1684f7@spud>
References: <20261206193516.136771-1-wafgo01@gmail.com> <20261206193516.136771-2-wafgo01@gmail.com> <20261207-sagging-clarify-6be52e1684f7@spud>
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

Hi Conor,

On Mon, Dec 07, 2026 at 08:20:25PM +0000, Conor Dooley wrote:
> Not too keen on the familial compatible here, without any soc-specific
> ones because it seems like they have different features depending on
> device? At least, that's the only logic explanation I can come up with
> for why the number of interrupts varies.

My wording was bad. BCM47622 is a real SoC, and BCM6755 is a variant of
it with the same block (the Broadcom SDK builds the RT-AX56U as a 947622
board). The number of interrupts does not vary, minItems: 2 was only
because the driver uses two. v3 makes all 6 required.

> These descriptions are odd. Why are the inputs to this device named
> after the output port for the controller? Why are they not named after
> their functions, like I assume WoL is?

They have no fixed function. SYSTEMPORT has an internal interrupt router
and software selects which DMA events go to which INTRL2 output. Only
WoL is fixed. In v3 I describe them as "interrupt router output N" and
keep the intrl2-N names. Is this OK for you?

Thanks,
Wadim
