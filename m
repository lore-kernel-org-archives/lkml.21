Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504014;
	b=gEuJEDsPHyxUH37gZS8zZqnJzg823kTDLd3ZfFzC8mojWWkh5vFP6ziqtXlDJYE6LNNK
	 Z0y83gAPycpcXwlvYcnWNEK57d8D7sHCaVdDYdWEEmyDXSNG5vpNpYJgebIl/2JInceM9
	 qV9syOZtj3XVQn4+0w5ASPKw6sRiEw4O20WDr1BgBFOk2bPycoGCLZgSKMLqHhHixpsAi
	 1hfOdTbFuqxRtHR3Y7bK2O9KGdN1D7US0bYzYl/8AnquyZONnGS6mRxJEmaAcGBl0Tfj5
	 FA+bXoVvUfDBfUDgmLTBVfuGZsYTnEqda9r/sJ00PwfOwxJxPZPNb0GHpVworQxLGow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504014;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Sender:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=J6U8akUFmu8UM/dTKn+bHP9hoVyvifmw4nOURht7qkE=;
	b=L7xnpU2GP/cLkOOhckYRQfoWkRDAOLUTuMtTS13wXonRUFRJLApLfI0zrWPWTISpPXG5
	 0pN8ZoM2BhtiYX/ijqUZNxBA4UhpUr+rN4QPeOolbK0PpvTSZkilT1pbSl5h7HpDNpIP/
	 qSsz4TEfCgiIMXt4v+eM59Cmze1SXwi17X1XRIY46AGbszoPZ1kpFb+4DwpkCDJNw+rJD
	 zU4WV9zXNAVRdsxhhhetl03eUPlTRN5N5hCDrZRUhXbaQetUVNlNleEu+BiwuK3SZFW0a
	 N5Ep+OGAYxvaKdeexRxwcN//afT9T3EmMQwP98qLpXpgjAo/eMaczLgwhlFUGpncTTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lnrJkHXW;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7097D606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:40:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7097D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lnrJkHXW
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e9316550d7so281799b3a.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 02:40:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797504014; x=1798108814; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=J6U8akUFmu8UM/dTKn+bHP9hoVyvifmw4nOURht7qkE=;
        b=lnrJkHXWu+zQIqY45WTZ4j3cKX+75bBRVQ2rxWTxEAgHX9+UrzZQ2y/K47Fxhsciq8
         m+xshE148l4j1oXSmxhYmhI9ICpDhXHWktkw1MekJzDG0F8ThNscqboICYTRIyNLVCa0
         CS2N4HApGvOSwmHNgbdjbAJjoH5ZwRQXgDIHiy754ogSETvMCWixF19fcvTJfHzBj7X8
         X3lKY6udHHHw1giu36YGkaGsNFfTamBOU/iEPa7d/+GcppBUm0W8foNy/VR5rrScTdwY
         bpj0qvRR6MhOGNWK6BnH4WqrZHdbGtBzCY4A9KXkyjVdaCm7WOUOwtPtlrBfbmC+ZMIc
         GOaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504014; x=1798108814;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J6U8akUFmu8UM/dTKn+bHP9hoVyvifmw4nOURht7qkE=;
        b=FVGjH1Vy8QfJ+Oy6Av1iwNQ43VWMjJHn8vbnOjcedMpms5wjVuiA3wt8Eu2KproatQ
         j/XTNIzwzbleMaPNJLnxR/4cVhHfXX83ioctBOX7cvYwdgBJvf40GQsvTENkIBmeXmvs
         67oew+00uY9P5OHr/1kw5VJra1WWvmJrINfus+XnQcIxwdpN2t6/KkkEugDXkOb7kwrY
         +9RYathvnJ/kpu76YMXsrA6L9A2LwxkiWf5IB/osmK7Da3JRgD7mwTPwm5oqXBD79+vf
         Pl80l+lQB7c8v5GaQta5g6xPon5AjDpj9EWThoTwt67wDqrK1ZjirH5GYl5as3P0s6DC
         gsDA==
X-Forwarded-Encrypted: i=1; AL+hErHbXXuwnXqgTosMPsFRKAYkw42mWv5yKe4Wpykeh+T7cQHkvD0VjLstlBs3N0Za5J0TjscrXtpmxMiu0Hc=@vger.kernel.org
X-Gm-Message-State: AB4q+uE46qim8DV3waUZLtgoNMTxlTZVIGexKBrDj/YE4x5jObxcpWh4
	sWDCWUl+V3yltZHXpReJZ/V2QoHldbm77CAt3nCpv22wuZPmfLPCHxFx
X-Gm-Gg: AZFdTZfusfw0+38FNzXi/QFM5DWCRiAZiHVdsm8Ur93JmbyUSJxhT2ZlJtIDjzQsl4H
	t0neSyuGSW5GpX1TedtNI+Oaj4qm46aMfAlsgrIhYaUX0i2Ny1r1zoOBosp2VNftAA5l15aaZt2
	g/LpOJMS+mE0158YLQY5Fm3aIzDcPKKU5djBNoLq6xJcG/mLDnHqNxOpTGFlb5r9fnhnO3aqQUj
	RnGqj/8ds89VOlxF9HSu5S/PUt5gaBA0uL+crd/eGiNhh7NMi7H7B5vx4Nq6yPq0Dbbr3LlPoSq
	3qzknhSqSDhz6XfA6VASIR7uytotmNXFHODRRCBC/78niCFMrnWq4B0lI47M3wTgHWmphqdiGHX
	VoU8JgeqFcBdR/2Q4yF9ND01gCiMHM1spUoUTLz/RmmQss0h79bdBLuA3nq3javCvLZeGhuTU/Q
	UXy4tTiw5J4eirlcrr8/d5/3Yk2WgrVYxoBDd8sxznMOIFLbQeqUigeLhua0tcfkEHtXOLn//hA
	LdWMLKZCTbWUX0OgZwSyJEjt4aWGJ+su/2sgCHTix8HmPdV1qVppjKMyHqYVMwNWuwQ8wnOwkD4
	5Q4DFb1SPnutRY7IVeYuY+2LfNR3z1VxMrdHBxoI2UGADfyxQ4V/EKSWH0LtlzSVLWbKuRyxk5Y
	wgIx1MUYuPZSteK2vUTNtA2a/NZVPbkfE9A==
X-Received: by 2002:a05:6a00:2e92:b0:8ef:1d06:75d2 with SMTP id d2e1a72fcca58-8f2123b417bmr1056580b3a.47.1797504013712;
        Thu, 17 Dec 2026 02:40:13 -0800 (PST)
Received: from localhost.localdomain (61-220-246-151.hinet-ip.hinet.net. [61.220.246.151])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a59e2adsm7792003b3a.48.2026.12.17.02.40.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:40:13 -0800 (PST)
Sender: Eric Yun Lin Chiang <ericchiangq@gmail.com>
From: Eric Yun Lin Chiang <ericyunlinchiang@gmail.com>
To: Takahiro.Kuwano@infineon.com
Cc: pratyush@kernel.org,
	mwalle@kernel.org,
	tudor.ambarus@linaro.org,
	miquel.raynal@bootlin.com,
	richard@nod.at,
	vigneshr@ti.com,
	linux-mtd@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: RE: [PATCH 1/3] mtd: spi-nor: spansion: only lower the die count of 2 Gb parts
Date: Thu, 17 Dec 2026 18:39:37 +0800
Message-ID: <20261217103937.767283-1-ericyunlinchiang@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <MA9PR03MB6724384A9F69FA514AC2906E6C935E2@MA9PR03MB672438.eurprd03.prod.outlook.com>
References: <20261211003619.178630-1-ericyunlinchiang@gmail.com> <20261211003619.178630-2-ericyunlinchiang@gmail.com> <MA9PR03MB6724384A9F69FA514AC2906E6C935E2@MA9PR03MB672438.eurprd03.prod.outlook.com>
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

On Wed, Dec 16, 2026 at 02:25:21AM +0000, Takahiro Kuwano wrote:
> In s25hx_t and S28hx_t families, 2Gb parts are dual-die stacks.
> If SFDP reports fewer than two dice, it should also be overridden with
> n_dice = 2, although we are not aware of any such devices.

Agreed. With only the SCCR map, vreg_offset has one entry, so raising
n_dice also needs an offset for the second die.

For s25hx_t, v2 takes it from the datasheet: 002-12340 Rev *S (Chinese
edition), table 87, page 206, gives 08800000h for the volatile
registers of the datasheet's die 2, which is die 1 in the driver (SCCR
multi-chip map DWORD-1). The override adds that entry when SFDP
describes one die at 00800000h, and otherwise warns and uses die 0
only.

For s28hx_t I found no public document with that offset, so v2 keeps
the SFDP count there and warns. Could you give the volatile register
offset of the second die (die 2 in your numbering) of the 2 Gb octal
parts, or point to a public document that states it?

Eric
