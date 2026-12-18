Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797574364;
	b=HCzDFrONBecOOiCa2tDKyN1sTqIPrzfgXLDSOgl9b2o0OgJqyDdOeBk/BwYj4gLsaL5k
	 u0SOXRMeDQvnlavICpy27QkuY8xNn3G8Qfm0fZqteO7bNQRwMx/BRHj+RQfNg1ZyEDpSe
	 5LSGyyN4yei+qK851XejSb8cdL1I8kaYUOWZ+bltiqKPZDcS4Lq9YIvK72UKXT0msDUqt
	 03VLIURktc93D0r8r/YT5ZG5JvO4sXo5BUM1XN4x9j7EYsUkQbkMBE4Xhyy/kzEk0rkru
	 O/Z+NEkS0UJiCo8uJP0Aj226Uf0lzDe/1stdD6laLwee6YcwCesl5J8J52eA+HPDs5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797574364;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=IZOaTjOTKTbM5wNMWrgIdeSsrVZK9YKX4FRL7ynVP9I=;
	b=sIJmB2JavlQmGOatw1sdrZErT/9gf9uB17HH6mx43aMMuvetEg7yAA6XQaI12GOcgdRa
	 umQxKdX1FPAiyFMK47Wr6XpcfDbszHZK1lJjQjnE1Q5dgjnW4r0wFeDwM/rMtZpWXRLKw
	 WtcS+Wi/3cTHWMH7X0/x/FK36iSFc4Jh89tJ6zLoJb6OaitSJT/ijfN3iPwRL5F1v8kk9
	 zq+1ZkSK7kFsCR0R1vHObZMW2JV+S7+yu1Id4Ai8bnn9L/kSOW49Ftm+XxA/zh/GxdL6S
	 1d+3u3cVwziby5DpdgBEagVoTHDR3bI04GE4nlQHR455KP1XnhwQwArNIvuj9zO4GEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="iCW0T/bs";
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FA90606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FA90606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iCW0T/bs
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so1544714a91.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 22:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797574363; x=1798179163; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IZOaTjOTKTbM5wNMWrgIdeSsrVZK9YKX4FRL7ynVP9I=;
        b=iCW0T/bssVvN8Xl9ljTM5dLHP6doTlD1FEdiTxByZgGCjJsz2kSGdGWkgyOU4BCfw7
         djxZuZKdMj3to+dPXtE0akz5tqrdW4S+5mQuvfMISYf0UZLqSLde347GwqJhmYFc8IQ9
         4KEd1wCN1WyA2YgowrgvJUHt7OpF0NGoGrQkrVYKEJDohbnrNuFhgRLAHqn1Ig+0A1Zm
         pimv91aegCWFtF3JoNXGf5Y2z+CR7KiJb7zXPmm/HwmFZkIReqNWkHs1a8OPlv4/1LZE
         OwSG/vOnJrf+ay8ifct9U00ZLCIEsLnbdV3OGFP+b16+HKd8P0nsiH4GSaUCmu+rtEMz
         KTsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574363; x=1798179163;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IZOaTjOTKTbM5wNMWrgIdeSsrVZK9YKX4FRL7ynVP9I=;
        b=WXKg812UEh/1oSUR1A/mveByUkSZmm7nV71vGQaSOQO/FmeuQtYPFYly4GCX16qMS+
         w1TTvXX4h9WXvymgeiC0XgfbKPKYkxXa25ur9mM3Fp/Ml/ERey5lNEY5tYjjzqDwwA2V
         ROWIWXwSNA9d6wkpWHlT+6IfwJy79sst5Qew9yJKqMYzabC3AikmREEg7nfiY+19TAnT
         PeSvj/h1N7dxzScgY3N+9ctE/+qE5Gzhz1ZHaVBbNwFQvOBpHsLd9f0a3OphUkaqFQgO
         iYoKdsoZy3aiNSA9Gw/b7cKcM4fvXlomFS93iQLEu2HSXnI9OKxYFlldj5uW1ackZDh+
         hssw==
X-Forwarded-Encrypted: i=1; AL+hErFCddrh0JUwEiGtvtvoM8zGfHE4jXuqT7CHcdO/bcc7lmDTxcni3IGa1h1ITCmX3Ar6CSpIRwektUv2fKs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHasrB/HGHQHrxCB0ugvE+AYF3vS7GpkxjJW7TcffyT2qgktJyO
	X9XMN73vJ9gT9wllj6KjtkmbIYc+Qx0ejOm7JIsr6qjOveU03Lgn1URt
X-Gm-Gg: AZFdTZcg6h25+k/JTYfg3UgP81tOz5iacVLyMjqhY+TJr5zxRMXT+Ag+tZN/UFwAdrb
	j7qQJaFnIaPg105KHe35izz0OsCj7UmrSfkReNzUUTuLtm6+BClspP1oyvdxPqPDuLmNAMH/D1Q
	u+FbM3IS1Eg31TFvCv5660C4ewl5tRcfdEkpOZ6P5jogHDy568QFMOIUuz8azM18/TqbCjiS7KU
	qdbypZX/wSzXkBJaHnift1R6hYDaYVFvoNhjIRfaXOQppatbmNtba58DxxC8/8LjZfhNYacFCvr
	5qyQy9cR7ozAmx2wa4kjDIO2OPCMwhmqt6gR8ExU+q/ndGrKh/+EdsJY/7lljE1YINGM17YsVfj
	BaubclYKrV4eknN9k6raNGb425/x6yfjL9Fiji4zZr/y/DX+KqrRz7y6XrEckRmjzSUjpdfdZqw
	hMoyBnPknkBQdw+b57MWr76Z01j+H4kUOvLgDX8efMeef6L5n6hJBaavjQwIQL9tHT45FYm4uRA
	XVVEhfJWms3c7NuVChlrPTEtv5ANVTWyGzJe6Dp6QtILUowRdh9nBGmtRYwDy5JoSSkHADg/NGv
	vHhn2YcQNmOrfTicfID/WJoBEMJL6MHW5oZTd3sCyyu2zeHil9Dvs0bZmGIixvbp9c9glkC6kQx
	JxP3vIJDDxEZW4skiuIUFeCaDB/t38Byw
X-Received: by 2002:a17:90b:4c89:b0:3b5:728d:2d18 with SMTP id 98e67ed59e1d1-3b96f55add6mr3484043a91.2.1797574363384;
        Thu, 17 Dec 2026 22:12:43 -0800 (PST)
Received: from localhost.localdomain (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6a8esm88293435ad.61.2026.12.17.22.12.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:12:42 -0800 (PST)
Sender: Eric Yun Lin Chiang <ericchiangq@gmail.com>
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Takahiro.Kuwano@infineon.com
Cc: pratyush@kernel.org,
	mwalle@kernel.org,
	miquel.raynal@bootlin.com,
	tudor.ambarus@linaro.org,
	linux-kernel@vger.kernel.org,
	richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org
Subject: RE: [PATCH v2 2/3] mtd: spi-nor: sfdp: parse the SCCR multi-chip map after the SCCR map
Date: Fri, 18 Dec 2026 14:12:06 +0800
Message-ID: <20261218061206.4187429-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <MA9PR03MB6724380FC65E6C221F7C5F452C935C2@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261217-b4-spinor-dice-v2-v2-0-c3c9f1ade589@gmail.com> <20261217-b4-spinor-dice-v2-v2-2-c3c9f1ade589@gmail.com> <MA9PR03MB6724380FC65E6C221F7C5F452C935C2@MA9PR03MB672438.eurprd03.prod.outlook.com>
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

On Fri, Dec 18, 2026 at 02:50:42AM +0000, Takahiro Kuwano wrote:
> I think the change like below can address the case SCCR map comes later
> than SCCM MC map, doesn't it?

Yes. I ran it on the KUnit setup I used for this series (S25 and S28
1 Gb tables with the multi-chip map listed before the SCCR map): both
dice keep their offsets, on x86_64 and ARM32. I'll use it in v3 with
your Suggested-by.

The same run also covered a multi-chip map without a usable SCCR map
(none, or one shorter than 22 DWORDs). With your change alone,
vreg_offset[0] is never written and the driver sent Read Any Register
to 0x6b6b6b6f (the slab poison plus the CFR3 offset). So v3 adds one
step after the parameter loop: if no SCCR map was parsed, drop the die
information (n_dice 0, vreg_offset NULL).

> Even if SCCR map is missing, should we collect SCCR MC info anyway so that
> vendor/chip fixup can just fill the vreg_offset[0]?

No, I don't think so. The per-die loops in spansion.c
(sr_ready_and_clear, quad_enable_volatile, octal_dtr_en/dis,
get_page_size) all start at vreg_offset[0], and the guard
(!n_dice || !vreg_offset) can't tell an unfilled [0]. With [0] set to
0 in the test, get_page_size read 0x000004 on all three tables
(S25 and S28 1 Gb, S25 2 Gb). Table 9 of the S25HS02GT datasheet lists
0x000004 as CFR3N, the non-volatile copy; CFR3V is at 0x800004. The
quad enable and octal DTR paths would then write to the non-volatile
addresses; I didn't run those. The only fixup that sets [0] today,
s25fs256t_post_sfdp_fixup(), allocates its own one-entry array, so a
future part can do the same. None of the 60 public SFDP dumps I have
has a multi-chip map without an SCCR map.

I'm dropping 1/3: as you said, you don't have 2 Gb parts whose SFDP
describes a single die. For 3/3 I'll move the check after SFDP
parsing, into spi_nor_late_init_params(), and turn off die erase when
the dice don't split the flash evenly. So v3 will have two patches.

Eric
