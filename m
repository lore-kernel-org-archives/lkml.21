Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023395;
	b=FRPmRM8Gja4IFlC8IZYv9HsC+RCyhl6ANAyfmO3NOGfgIx+Lq/nz9ycxiDW3Am+t25Z9
	 zBP7Du7Jxpgf97darq2ZiQA4eaMhrzNU6ZdupacKtzE2EPXQzYYtp2S2aqLsAvYzzm9BE
	 JkHQlrQPbAhf8ftVHKk/NXbx2bpo6RDf+R4sO1zENa9uSsA4s31ISkwWlSVXqtBDrhhFt
	 i/50A8swGDlTaa0PpHPKZJD3Pb0ZKRA+86/XoECGsjIN7Y3cW8U1Duqx2SF2gf2eNzjIE
	 7vpU+qYSQfpstSbbOOi4QgcCxp6ylLnkg+JFDeJBR9LHtk6xm0/VTQH53y+D7Je4mTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mucQeKV4FRCRf8S8xdIwK3CHpsqjlq+M1Ac4D7m4qnE=;
	b=zMnTfEcY60XkUoGy/Visj/h4TCoDSQgBxAo7HzW+wvdZ+zeGQf6vtBb0fsRtPnfUfD6e
	 3DlQiDq1vCTfGDgB+QOpwQDHDs/PxtRSBXxRarOt8Q1Zf3oTfxLkmwN5xNPygAQK2+F2s
	 RZMf6FsRhmdkprfeRNM8QgzT7+nrq93YLcoH64lXhLAPvakX1qeI6keq8he7vegsc3VX8
	 2OeIpIcldZO4WUlNPYoPyDCaKnzXkuoRUbJiq9TRHzPyTsX5Hws4eLp57xewRmPodf+3a
	 dyncbHWq5Jh0jCBnAgEb+xXA5MElAF6WFLVpsnyrItp+8bJxKFDskfmop450+HiiF4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FEpaXDpP;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B40D5606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:09:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B40D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FEpaXDpP
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso11302155e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023393; x=1797628193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mucQeKV4FRCRf8S8xdIwK3CHpsqjlq+M1Ac4D7m4qnE=;
        b=FEpaXDpPGrp6ENZnS2yRGzAt9VmoFXL9zqZmFv++CCA2uepALlpUwqD1DcJ5uEk0WZ
         CefMC3ZoM6tzIndj9MFCOnnBdgMEggK1C/ului5cYJZDqDnQ9W/0mPN3vh++3OSPi+eh
         f+uWrkNdo1sY8wUrkW2KfgLUUMrRMlN6IqP7lEFfLBKtGY68Tsz+7Lg04SB/zNBX2diZ
         IBNhSZM0XnJlDqZFeBlhSPiY47W1RWkdWnQOO8guC6KH96spjZSJdNO8A9Vvu1yce8N1
         g/0VxyNe7tvUqehB2G4w90SGqdvcDmuchn748iFOS6mMU2TLIhvv5rQN0xZBRbHIQhV0
         SnPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023393; x=1797628193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mucQeKV4FRCRf8S8xdIwK3CHpsqjlq+M1Ac4D7m4qnE=;
        b=JifFKC8cpZPlA7jJU2c5Z6dOGQDjZ5nsC7eszhBPDRhx8RkwuF0ZdfHOcXgAUJlTz6
         n3YGjxw75h+5Y0dm4A2c5et1iXi9EgO3fP5mtvfpeqBQ3hF/j1y8jHOe5eGNLCZ6/eEe
         U1DLL05cS5d1eBKJK1QdIO/3qLLp+Fy7tZnXbkJHzgzr13Rluj8jPYuXMDG0hgi2STHd
         8xLgQoIW08HdCCd/0y+WCCYwgR2nJ/s0oQ6oFwKmYupPex3llMkjFR1tPk9AW+PN0DvT
         BIoAxdYPQsCpxLM9JT2AeeyH3G6lmUokQr/6rW3aSvREUZzdL/FAx/BD8AOxWpqyDOu1
         Mhfg==
X-Forwarded-Encrypted: i=1; AL+hErEeIdotVVc+z81TfW82jNXMbXiEAMm5lwK0K2pdYE8D11vVQtarD10N3Ro7DP4Fw9zKs7oEWNhA+mS4tkc=@vger.kernel.org
X-Gm-Message-State: APuU4Z906EyaRP3Y6QPJGXT90Oev/vDyRDEJSr8PeeleYdVhsdB7aC4G
	sxd9MtOmHYH/wCujN2otqBhz8a6rylZ4qKQB9BLyspYPLxnmhy6FhTshVIs4FaQNpQU=
X-Gm-Gg: AZFdTZfOTjvCTJv0NjBdH7OvIk3NqJnPbpkb2mI8BLU0o+ojgoVS5/S8fGpc7/gcmoR
	eAiNqinnfKTwlYcj1gA4cQdhvg96TIx8taZJb5vw9cY8QtDfKxZbVx9oERSeN+XA1O8fHGZjtcQ
	eFMofAvdxarboOezgW95iQ9RQlrZjmqS43CRcqS4K7LfnAmVBpbImYFkf4XjMV7r0Is+tx51WXL
	D/+Jyv+DNo4IUEGK4WaTO1on/WSx02LRDyukTngiXX5shjyBEtzXhOsW2sMW6/lmfLFuK9Lg844
	upVjv2yniU9Br2fZ6I7Jg55jPxQTC5N+jfx68R32bllKWfs9kIoQzEaPcBJ9tPoJjKbvArrhjKy
	hNkR7yYhkyF2zsiPFOmDEVPuifYGXy76A8rL88/aK7bH1BTBRy2m3g836gb7NI+fQEbhqDb8fa7
	Ske4fuljLnMCeB4i5Tl/MkomIh0jkFmMN8EVv/sJAp6RsyhKAEE8IhOHEqAEx+s9SjjpDNY4Y1V
	/VDMdK+rDvY3/pCeaTfSoAz1CkfGN4GmjUunrw+Qexq5VtKo0Q4cyzWjGceF7UKkVWlZES+GSeM
	gz4lQHFTCHvPcUVnxE7eRYqbex/c5FfyzptY0RZTjmMQiD6dQ2E=
X-Received: by 2002:a05:600d:82e9:b0:4bc:2f60:29e4 with SMTP id 5b1f17b1804b1-4bc2f602b73mr49191265e9.34.1797023393079;
        Fri, 11 Dec 2026 13:09:53 -0800 (PST)
Received: from angelo-Precision-7550 ([2.58.136.216])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ab67bsm58700565e9.13.2026.12.11.13.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:09:52 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: Daniel Palmer <daniel@thingy.jp>
Cc: Romain Perier <romain.perier@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/9] ARM: sigmastar: Fix DT warnings, enable in multi_v7_defconfig
Date: Fri, 11 Dec 2026 22:09:50 +0100
Message-ID: <20261211210950.2537003-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAFr9PX=bnNzVOozQofh2F2UyNAikQvizZxa=rbF088jyEY48nQ@mail.gmail.com>
References: <20261211135837.1216279-1-angelo.compagnucci@gmail.com> <CAFr9PX=bnNzVOozQofh2F2UyNAikQvizZxa=rbF088jyEY48nQ@mail.gmail.com>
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

Hi Daniel,

On Fri, 11 Dec 2026 at 23:09, Daniel Palmer <daniel@thingy.jp> wrote:
> I'm not sure what parts of the SSD202D you are using but it's (I
> think) fully reverse engineered now including the DDR init so you
> don't need any blobs.
> Maybe we can work out the bits you need and split them out of the >700
> commit monster branch I have and send them first?

I would really like that. If you send the parts you have, I will
happily test them on the Purple Pi R1.

I really like the idea of running the mainline kernel on this board.

The board uses the UARTs, the SPI NAND, both Ethernet ports, USB host,
the SD card and the WiFi on the module (on USB). I have already posted
CLKGEN, pinctrl and the SPI flash controller, so please tell me if they
overlap with your parts.
