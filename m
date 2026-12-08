Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796736178;
	b=e+p7KxFRTXZUirVzR5TNHKRyksXniFtoOx2Q1W5Td15HA52WfeB9Y+LIYdp5t1cjtNQs
	 woPClba+DVRS+6tUJF6JOyerwFrQAWgiAreQx20QuuCu5tSeo4NrP1bb/LHfNw561+4j9
	 WKYyDIr+V5hvq6/GCJ22QOYO/8ZE1/k1Yu5KkxOTxvWTbl5Nbm0zqvBG4QJJi6nWUjbwJ
	 LQutnRquIC9BZt+OYXWaSzTqvJ3OwAbDN6fv34CUdkf0rzA92WByxwfOjxsimmGJOr8s3
	 78uWvMpgQQ0MIrD7oSoKHdxbMlWqemx1YpbesnAsAdwi/TOiN6Yz5XrzEISVqEWVCCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796736178;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=cS4R+tN6G48gGFoSMANHBBuPi5wHjOzn72DUSfm1sMk=;
	b=k0ky1SUancksxSHvQUrnY3E0jB6ovvhF8ChQJgcmvIv3XQWMa3uyBOCQpSsxFpXmYWTx
	 AyMj9L6W3dTAaxapcIe5IlHvYqp9iZtzCjrp+X82/yNLZUichqwOwDh3SUTAk5Ozuvri1
	 c5TId387PM6Vqqh58rQKERSEQPUim1mnWA5ljiOLpCDCZfviDnGdfDNj+k/eD7LoXp5pg
	 80z8DxbPbL+g4rcsbbGmh4FBMhFwn+vRsgmFMbNJykwzaaybtJaXB7t1EIiXVRvrYwFKV
	 tGlaog9Zux2ovbM68wtwKUjMUhY5ZNaOW/2mZWeUXOnyreaEBsc/Tbq4z3KDrcF1hOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a9V9gF6X;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA04606A330
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 13:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFA04606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a9V9gF6X
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-89d6bd67045so556980b3a.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 05:22:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796736177; x=1797340977; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cS4R+tN6G48gGFoSMANHBBuPi5wHjOzn72DUSfm1sMk=;
        b=a9V9gF6XvZz+pP2VTiImCwf8i31LmPSbdO8bJcl5ZMx28onbE0tNFftcF0OsPCtdTg
         gp/H2RfVAANbvdPO6jhZOYANRjEDmnQVpIyK0O2Lum98AFOL/Y0R41rDCzWdZqRM+7M0
         x868Ljyt1SW2XLS5Plx6qyquJxfO5sVP6cXQvLONq1XctZaPmvwrjU4cAIOtROY8eg+v
         8mvHTqAlazVrxn2Vdgi+XjHey5xPBGVKIqxpf8+GPis6DX3fRzlNjpUh/CBakcCzqd1f
         ygfT/TY7Wi2IkOHOmoBP0SkcuLacuKOh6FErTRvlxLxAZs1qcIuy98hgdKJr0zeVKSvf
         cd7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796736177; x=1797340977;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cS4R+tN6G48gGFoSMANHBBuPi5wHjOzn72DUSfm1sMk=;
        b=y8GWazhQnBxqqcsyK+yxdOz0prV5FAECw1X8b4gWWMDkW0oPb7zszdB8hb3SBOgQUC
         3BfYKzQlxjEU9LcGJ58WG8IrmYB0vPrkhc/HseZzEXbA7EvUIqigzZAqLRcOgZdDI1ma
         1PApYWy6/3XcbOvD/TfzHl08CBUOZ4+qTM9oPQJCk4Hyq5nz+74JdeVHStGw7kmslS1N
         HJKUSPmkz77mrOvX3F5wBT2zI6Nu3czlcmt6symreBh4fsV94ONQseLCX0H+3yPNRb1g
         DAoVtBiMSnMZnYFa72VHIZL989YhH/GkUaEJKdsxTelZ+GuT3cFTGtoRrliMJ7sDksNP
         HT+w==
X-Forwarded-Encrypted: i=1; AL+hErFQverk/O0nuUY43k0rFycW0mXVrdxBCSCE77Sx3BjXxlSDMmxXty4TR24j+0FVQgo6MDUK2IR3I9pVOpk=@vger.kernel.org
X-Gm-Message-State: APuU4Z9Hv6Og+qA3P6aTnV1LGYNCFjQcE3+XGOXXCWwwIwkc4p5NCU4r
	i2mDoSzjC6gvH26zG1B7Lx8U/o4AGBxkx7xhXaeuWA+aa1y+iFKbcXAU
X-Gm-Gg: AZFdTZf7pSFo+An1G79jWbXrcJDwEDf28hAJSyB8MnAFD4AlyMfe+L2T9EKePwE8nQf
	B8KNoSqqyFf5fNzHaOl8DYuTzkhDjMxGamW+Dm+mebXyyQOYDGHz/1FoNVqnce3aWrInCJ/fnNo
	eOOfH38vNtY5ybrj67L0xnykFboIA/43XRtvIA7Ij/OsAd4XtN5VObYYSTFIZj4Bdr9A1w4q0mL
	Bd/h7MFFg4ksv2ZKe9FXgHOc+B97EJy6TxrWEbVqWvYrWk+Bu50UK4J8UMu7+J6SjnnYe0SyBDh
	mCsYriwVSqU/muqTgINJWvW9CKpkUTyLXY54c+g8MFPmz4QYDFp/Xcx1eCmLJc1l5y5tDgjDB2p
	ylX7EdfdmKgQ2JkLuvpcd8d82b3aqM4yToumzKOgKznqlqaUP48079AJOC4l10Y4eL12XyY+ajV
	3wIIOEvxJKR9eTmf+20hMdPTmHa/ouQwkGnqs0DfXCaHXCfIVL40t8g2DkzMoA8ppESFPqQWMg5
	XJGUYqwMcvUTtZgEaClPitBNkIAiCUzpLLgbsFAaxFMgLSPjnVOrKhEisVxiehzdREuVC2w9dyX
	9Zu3i9nZKGGlgLWK2FyzI2mwz8/+BmRtiVMjeA==
X-Received: by 2002:a05:6a00:4fce:b0:8e2:9e84:be17 with SMTP id d2e1a72fcca58-8e39f4453a9mr2039720b3a.19.1796736177182;
        Tue, 08 Dec 2026 05:22:57 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de12abdcbdsm7987716b3a.31.2026.12.08.05.22.53
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 05:22:56 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: theo.lebrun@bootlin.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	conor.dooley@microchip.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: macb: subtract TX ring DMA base when computing TBQP index
Date: Tue,  8 Dec 2026 21:22:47 +0800
Message-ID: <20261208132247.52684-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <DNFDBQOO6W8Q.6R9P78TV2YHW@bootlin.com>
References: <20261207155916.60538-1-idleassetsd@gmail.com> <DNF9OEO3JZFT.2XAXAWLHF2SR1@bootlin.com> <20261208113742.39658-1-idleassetsd@gmail.com> <DNFDBQOO6W8Q.6R9P78TV2YHW@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Théo,

On Tue, Dec 08, 2026 at 01:59:47PM +0100, Théo Lebrun wrote:
> Actually my initial idea is ending up more complex than expected;
> do iterate on your fix which we should get merged.
>
> For the commit message, you could have sent a rework so we can review
> before V2. Or you send V2 and then I review again.

Thanks! Here is the reworked commit message I plan to use for v2:

  In macb_tx_restart(), TBQP holds the lower 32 bits of the current TX
  descriptor DMA address, not a ring offset. Dividing it directly by the
  descriptor size gives the wrong index unless the ring base is aligned
  to the ring byte size.

  Subtract lower_32_bits(txq->ring_dma) from TBQP before dividing.

  Found by code inspection while bringing up Phytium PE2204 GEM (not hit
  on hardware). Compile-tested on arm64.

If this looks good to you, I will send v2 later.

Best regards,
Harry
