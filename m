Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796832100;
	b=H7aSjnhZLOvyBtag7YBthkuvXaqaq1/Zi0PijvcZg2KHCBfW3SwBLteSsZr4XYVLNWyV
	 bK+IM/tpCZFL68faL6Did5ESreGbDBC4UphckrJOTU34+toB8J4Xf/B9Bs/aGCMeubeW/
	 uYSkaM2oCmJXF6NeckLY1kFf/iHqb6+3JocAFZraZ+3LAWXHlLKpq3Pxogprp6SdIxy7Z
	 P/WfviUW1W9IH1leqMa8eEMBiI2w+1jDHg+SS/Ru/PDrhKwQrrRbKvZYZrrButwAsI1I9
	 VIyY+0V0L5VUjNX3tUnui/wN9o/Hm+KWk4nYhyKvBUJnhA9FF33qHMZ6ki7CFQSLDoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796832100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Kg0m/Ky0N0XvRyZ4YX5ydnu0/aSAd1jJfJUjU92G2Pc=;
	b=W60/2D5PgUtOEcJ1obZF6QsEuXKB2ENl6IrqyQ9Z6hBpSVJdZ4PnGrT0nZ0grcJuxF3R
	 D7TmNXy7vShFEFSeLM4UMy6q0UaTyeIoGuedg/X2pnCQ19ZF21NStcTx5Tf7ZBTktE6/+
	 kk+zy8wCNf3bknpCbfUSTgyFVWSqKNkCNe+/K7uEenqofIv0XFexoUKaNN4Of56w/SLuX
	 AdrdgHkjemIJqqLSF8/yGmzXQ8dx9Al+17CshtcTbvCRRVymUwlXG0yTM99iBETC7xH+V
	 /6lnhAEq82xlaoQ9CgOccVxg+NdmINK7ZWgjKZg55N20tBIwIe2QgJZu7sKChbDX7lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHitAK6N;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89EE7606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 16:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89EE7606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHitAK6N
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38699cf08dfso1582347eec.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 08:01:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796832100; x=1797436900; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kg0m/Ky0N0XvRyZ4YX5ydnu0/aSAd1jJfJUjU92G2Pc=;
        b=xHitAK6N00GYPn3t60WKrZwniuTRJEug4LMvzOcKYTzKO96E/TtopRNWcbkgv2UNsc
         fhCSHUaTKj20JnuD/hdF9+LuKwcPtk1m31BEa36je6CrrRtK9tBCGcRsWHMPHzEi1Air
         AGCOi0GCYaFHhgJ3IxRKGGGDr7HL1RRCJSWLMB6JdC7tQAnJ7U1kBvKkvvIKhupXpuXW
         fNXaX8+7NA09Qp3U/NhE30O0ezKqsy0QWGXc3Hr/xaVZNoFJr671PrSg2g8sCVAQJJZq
         eXR3jrPbP3rMjww0/9/ZH5nFgiEHVUAl/53Cgbcv1MhsGEK6qfQA5W9NFNqoSgnLFVf4
         3Dnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796832100; x=1797436900;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Kg0m/Ky0N0XvRyZ4YX5ydnu0/aSAd1jJfJUjU92G2Pc=;
        b=A9Ywbj/zJsupmtg6nvfdfSJZMW2AYy607jrosi3k50xNfNayxtLhIIVHAScllHAhg1
         T65gxw+3FXQbX86pBT1AZkrrcHG2hqEO8/JZAClhm73ESNnfpLEMl/LDYREUH0nnupsz
         3VzjZMcgfkKU0T2mm9ehmmvqEdDN4724eQD3UncqqhXygqJnbe5O+dzAAQnGOY6M3oUu
         37dcc6Xi16liwTR15HHLCyKw4dsyuTfLwukDIScmgaZ0uEYlUzoS8/1PPR3XTrHdMDeo
         2fl7WDYupGxim39yGga4OePt767vvYX591ZBaw+OFmnca5e3qLg1obI53UvgP/d4HK/3
         0ULA==
X-Forwarded-Encrypted: i=1; AL+hErHnfBru2rVpEFYCxmFyLARc4T6BEJbLBMd+2tpFy/dg5eF8TL0pgamrRjO21VaCxgROX+raURHYtHW9RqE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGLgqCW8cNJNqdH3cHB7u4meVb0jr3k08KACZKfR7gTX/xfPm84
	A+a8zhzMWpZljpByuEg54UXNBajcX8Tthi+veGFqidCu4z+a+ByReCOh
X-Gm-Gg: AZFdTZfbbJZF7NiUSxRDLktrDzvnGKJSjs64a5ZpZGnlK8XZgyBxvAVa/EcUnv8t9+Q
	iwemWJ/tKi5+Qtn1i0zCBAXujmFEJiVIFOhm2/fWkEsjTDzz/h8+hPULeyFaoCDXUVU1rGsOKGY
	Ioy88rNFtL6nht5J46BXJuFymiA6LFVmGZ8zzXEHm6mOw+xW8Ju63gi70pOhgRPmFNIzQZ1tPbx
	UAuxI3z9gUyJRI3lHCGSQQXy1/NT2FZUSDa7i+DyOLAYKfI95Av1BvG5fO62fKU+DcB7V3hhrKq
	BTpYHuQRrnXxMAWKvbOBsKlNe2BprjR6RxidUoJlrRZ0ome0xWl3L716fage2JzLha8Yo3XxWfp
	uCHstD71rLAuo/dCkp82aGCH/g/620F0JA3TOsc9qhyF6ZUjhU8nWh+Gs4EDeOTS0PRRI/EAm+c
	VnlZhQjlLi8ltlHk4yYP5KNvxrRZLa4+wdizEjBTZbOoMdY3fIpu38TKUFfEKOIh2Vfgd6wwXOZ
	In0VUpvIHPWovMBzr/j4xQhUBmNXTAClFo3ynrdk1g6s2qoHZbcKmvv0Bb//OxmGi729MNmL5Aa
	1x88LP6RBKnr8Vh7eSYgnY6KbDNGhJgZ4SHHaUjyJH/22T+mgc7hvw==
X-Received: by 2002:a05:7300:b905:b0:384:3123:a0cb with SMTP id 5a478bee46e88-389bc3af106mr4091136eec.27.1796832099366;
        Wed, 09 Dec 2026 08:01:39 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef9b84bsm8797867eec.19.2026.12.09.08.01.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:01:38 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: netdev@vger.kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	lorenzo@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH net-next 1/3] dt-bindings: net: airoha: npu: add DMA pool memory region
Date: Thu, 10 Dec 2026 01:55:43 +1000
Message-ID: <20261209160128.2491709-1-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-256412@kernel.org>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com> <20261207120955.88611-2-gilroyscott1970@gmail.com> <sashiko-outbox-256412@kernel.org>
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

> [Severity: Low]
> Should this schema require memory-region-names when memory-region has
> more than one entry?

Agreed. The driver only takes the firmware region by index; the WLAN
regions and the DMA pool are looked up by name, so a multi-region node
without names would validate but the pool would be silently skipped.

v2 adds:

  if:
    properties:
      memory-region:
        minItems: 2
        maxItems: 6
  then:
    required:
      - memory-region-names

maxItems is spelled out because dtschema otherwise fills in
maxItems = minItems and the condition only matches exactly two entries.
A firmware-only node without names stays valid. No in-tree DTS uses the
NPU node yet, and the example already carries the names.
