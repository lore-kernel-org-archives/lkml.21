Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499505;
	b=ZYnR3qSPGJQ23OJQE1u4SHFfuszGS1cWHCNxx/pCA4YkXaZ5sKyQPeugck6/wvxT8YM4
	 cub2zNPbBqdUSfYK+sj9EKS4AkE+E28MvyurIsVbTeqp/udO5TOP3SxmJpK/+pNVMZsHl
	 kVnuWKfasTxiBVQ3kbrZL3PcZcEv/r1r85mbaOmp/1Zjaon5G4yddDnvgsrAaSaPVHjLx
	 nauYKNbUf2kLf0O02UInTtkKZR9+nxdCTYzrvqTEJ6K8yvdfypnGKNb9yazoHkPsM6KNG
	 d8wk0+ntuBgFWj1llUqgoknlr1hE0loX2BsNst9wztElgjUTxivseMTyhb0Y6sXmi8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499505;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9AODR6t8emcVvBXRz3084EtuxN0Y5FH4q2Wnq5gj1UY=;
	b=mNJ+GLbmyiLgAAnNj77mL5e4Ym7SX6i2X8hBd0FXMu0RgLxX57W7PN10DVKRd1lUAVxG
	 FG5LsHvdnNisvEmo+jm25wVY9PDfZZ2jZt1/a0ry8Fq6J0kSH5TwjcjokcDbt9G0s5P1W
	 o+0NFPNKxA3W3gTTYIdijhO1iNc/oicNA2ZpSzK+OXbwepF/ApD01zC7o+wtEQsqswihT
	 IYJV069Ydf7pBg6DRTtKB5I9xTmgo9YsItOPM1on1xOcP9Eov/O+228KWIDdWuj81gQMP
	 loZRcTZzYZU9/ZN4vAPi5CcLc2LpQGa6Txde80l6JGIjeZEqkLuWH+xvFlLf9PDRwSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZfuWwNg;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FBB3606A336
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FBB3606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZfuWwNg
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so330882f8f.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:25:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499503; x=1798104303; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9AODR6t8emcVvBXRz3084EtuxN0Y5FH4q2Wnq5gj1UY=;
        b=yZfuWwNgsbWABzRwOZGpLTd0glV3RMUP/U6oiaT+pWQb6bu/++60ao9jJxXeNnFF3v
         kpwvxfZvOQNVWNDgin9w80GWttsUFQwAOMVj4nqRrWNcbvQaFVyWhGHOkdhn/APO+Un0
         OuQXCX0KJj2s9iekTp2hJSXZVJ2rJAeRMYm/O1Ugh3qnKPKAmZGlM1lguqhDPkmy3tRc
         SeM+Y/qKb7Hs3uBrL6tYOZFfb/P8TqeR0NHKaolIugRXHwLVLh0cMvUYl12t7+6YHa96
         iZygJX09R+lxA69Ayz/lWLFIVtztjm+GrJe3XP/Ts4ff1BIZAoHChY54+YnDoK4//D5r
         Ue7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499503; x=1798104303;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9AODR6t8emcVvBXRz3084EtuxN0Y5FH4q2Wnq5gj1UY=;
        b=XHQs+IjztIePmYNLdHJZGD2DKHtJdMrX2J8HCyk1oxCxt5gks+v5OoTSDSb0zOt/TQ
         MGiA5A3xscjgRiTU577C/MGipRVanlW/PISIBjVRiRC9M287o/9mHO2Zgr1RfErKFt8U
         ZCLIxusFWBBCmvJXF8+ISQNlF7NLEAUtNixtrUSoNWDNEN7+OOEb9DthRtrhyOy9/tFo
         zaS3kLJmcDsDnjQWbCkcJmK+41yclkDTDeCWMwit062vSKXDUCfL9gr96WqDE8NzPvcs
         cBpCxrMNYNmd99HNrSB2yGOtQggXb3F3mk7zwmeBgVppG8XX/5as/Q0B9abuY8na4rZB
         Foiw==
X-Forwarded-Encrypted: i=1; AL+hErENOR7TZFYs21Z4rVNR+xqU5008pgBaqhmapIxLcO9rz/0+nR6lxymjhNfNQxA4XC8mEXJP8qzuFb5MsJg=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgRpPCtc/NhadLkv7WF8r0cYB4fecL4lvshKdk613yabHUXbWx
	pNirlFBxTLPkCme2Ms2pIENszunEdxkXFgPb76hufHHfrp0mc2d1jSPN
X-Gm-Gg: AZFdTZdtjmIa9+LLA2vPw3evSJsz9c30SBrKp/YKsf2NkwdpVXzwaMZXJISOlaewE4O
	a5Ywx+GpZBUZWCaEdNBSGtczO03ELwZ2EzvkvwgI6telrkKMRaO8x+DiEunmgek5PsanEiurhCL
	VvCA915KRIdhyffAtkH9uVP6AHpWInyjFlkGxwX5wsSgF1A4E6nYVLl4E8rDpC0TM3iI86zxZ1M
	xq6VHHXkhRgXThDdX7r9oUIhqL80CQPGlCnT4gD7NGHR8FAs5Uz74VGG5/pZDKu9vmrERjrKIL+
	zICOCySLYJWwm4mZc3/phRFidE4nddWcSDY5GXFIZl2Ve3iA0NJXWwgGh0rpECh7Shtt9ChfKRv
	rHQ/H5Cg5ymosvUIdL/Up+fm9zlqVj0b/buqskqZGChPZkT+8+Wtt/8y+dwCCagVTRqlS6Qmbu4
	9+AQhMAzaaSUxBm2K/VqEVVWYgDFHLb9BCXYHCataT+bvrOGawMmTcfx1dZq8VNJHXu0pTManKn
	5u7BqlM777cxfc76W9VY2u6XnCvL/Dg7r1fdVZeiuADoLphgFZ6eS+tbDVYKbaTT1fs4H/VnQrK
	YgwlT92cAk54o2wsgyAc0MEYewg1KHtOdPq/s991Cf/hcDA9WhF2sT3FB3hEk5zP8I0QZ/XJi7e
	Fa2k=
X-Received: by 2002:a05:600c:3f0e:b0:4bc:2d6b:66d2 with SMTP id 5b1f17b1804b1-4bd9e0a5c9dmr18608625e9.11.1797499503403;
        Thu, 17 Dec 2026 01:25:03 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93490ebdsm80713335e9.3.2026.12.17.01.25.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:25:02 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Chen-Yu Tsai <wens@kernel.org>
Cc: James Hilliard <james.hilliard1@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH 2/3] serial: 8250_dw: add Allwinner D1 CPR value
Date: Thu, 17 Dec 2026 10:25:00 +0100
Message-ID: <20261217092500.2199605-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGb2v67iXTR3JJNi0qBo8ExWo1s+keTP4=fVi0T0qpC+xDot+w@mail.gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-3-angelo.compagnucci@gmail.com> <CAGb2v67iXTR3JJNi0qBo8ExWo1s+keTP4=fVi0T0qpC+xDot+w@mail.gmail.com>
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

On Thu, Dec 17, 2026 at 4:51 PM Chen-Yu Tsai <wens@kernel.org> wrote:
> Won't this affect FIFO trigger threshold calculation?

Yes. The port stays a 16550A, so rx_trig_bytes uses the 16550A table,
1, 4, 8 and 14 bytes, which does not match a 64 byte FIFO.

> I think this is one case where we do want the "fifo-size" property
> in the DT.

The T113 UARTs have a FIFO Clock Control register at 0xf0, like the
A523. Bits 31:8 hold the FIFO depth. On a T113-S3, with the bus clock
on, it reads 64 on UART0 and 256 on UART1 to UART5: the same values I
measured with TFL.

James' series [1] reads this register on the A523 and derives the RX
trigger thresholds from the depth. Would adding the D1 compatible to
that path, instead of a fixed CPR value or a fifo-size property, be the
right approach?

[1] https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com/
