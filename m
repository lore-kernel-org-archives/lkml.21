Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398735;
	b=odwRDMyUOTeFXJRn+0iGWqV1n3I6viEziAPeZrBQyR6Q4KWMaNOM56v+8GXKIG1BcXjw
	 l7OC2V7M5yGjW0+f3U4XllLP0AXcJJntrcJJNE7A5dNzyB2hbwl4q5zhQE0unldEEp3gi
	 p7/osuJWDL8r04K79r3oIPy69VmAAYdGaTzfh7wVgrk7TWcxV7HKjbbZy9tCUCTSR09mw
	 bFHbSpMD3ZFKueVfXAebMWgTtu4B4BZTa5dfOWlvDQF5o6j0BH4/J0CRWGVgqU2XR1IIq
	 TwbFGey1B8Xoii4/uNRT6bAZUf4buCweO/j7/JdufVBRjzr8v0V+jg9xJR94fzqUZgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Message-ID:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=NUzdzSRY6vfIZEoRZrDn5OnZEfz4gijA28hRuWqLblU=;
	b=Qo3NkQaOR2ZeKeSUq87DPiYlDg+b9a9cDDfelENZZGV1nmDIko6taD98x+wxqwXSrvMn
	 wnooUlxhlEDR2fbwZjRITprqBZAwDcQc3eF2K5i09ER3Kv+rWYBrSo9R4rNwG6Pg/AmKL
	 clfLRPi+M0zTqP2XYb+D9EwIT1x50TM1CijwKJUmeVYZh8rvT7KFSwkhaUJkbzGaQz5HL
	 ZsIPx2LnPeWXnJCWhBwybG++CycwIWn/u5xmAjstZsK7XNhS+dB7lGfDuCwed+Ph7SR6l
	 2kXQIUutMy6pXJzdbQzj4Bd2KEM64fB/1JLDay82KU9WwknOpHMPzMpaeG7/FRAG2MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Di5FDneT;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22FDF606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:38:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22FDF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Di5FDneT
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c31369ae36so705019e87.0
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 07:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796398733; x=1797003533; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUzdzSRY6vfIZEoRZrDn5OnZEfz4gijA28hRuWqLblU=;
        b=Di5FDneTYEW+TKiMOjgOwzg2uPkjKhR4DD6oHqGQmiHSjfbonH3SwhqubE7FcbQ0e0
         GpK3lRTvf2TOY7qOpIFK+0Hpq92bJpTIEfV3WU1BU4B++G3wDKKINyQL7ti6bkKWUmFB
         4+2CX6VppTZSFltY57EEXD4EgmJr7cKSDDn5CHI8+Z/4PuZ64beatGS0Eb2b5L7SygGx
         OS/RgFJRQ5gxGocltYeUyWd7SXdPr/rlyopMEwesildLzBWxJ0IpVLupGXPsyKrQwrLQ
         m9QeLfO6Y00e/d8dDb5Ky4tdTTXS8HBum73xycfr2gQbAWhE5vEzwX/EKaYmr26QZPi/
         1Dsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796398733; x=1797003533;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NUzdzSRY6vfIZEoRZrDn5OnZEfz4gijA28hRuWqLblU=;
        b=abUM5jP/E/c2GpZb4I+9upqnB+2Pzht+9TLzFq1S0CxrzXSOjRd+iyivkmYg2m8tcG
         PLQmThIWJyF+ggOz8IyGKMB1uWfvKFPBmzXaAam3ouV3+DsVnL4ZdwgQu06DEe24e/VO
         F/k6Ce1tQERNMllliJbJxWt3uvaF3CyOjoJegUKFLykg8rQRDz+B54/MNLoX37cWoaBp
         K+zh10LcuHznvEeW/Kcm5+khqfXnfqahStXvrl3ctAja0Je9FwSHLUWvbbLPJL8zKTss
         3/0tCBEhFPXUZCqk0z0PkxuxN4EEy6Jk6AxutVH2lY6x0tB4KeGuTMsgmlomp1aTkcPg
         dYpw==
X-Forwarded-Encrypted: i=1; AL+hErE2qBL2tk01xVY55vQaWgrDyTJmTsNCdvXNwXeMHple/cWiTWBW7BtJRKJ0LI3wl3OlX4iUnr4nPhPpMYU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9EvK5K85kEgIKLG3vFje0ymqVtxYX93osE1GRxoGPxdBxi5+D/
	7gg9dOtiW0jn6Gqn8VD43kk37THwFirCggNIJZCQumDpWRnB1l9gBck1
X-Gm-Gg: AZFdTZfU0OvR0Jyb44TA7MFffRGFcGCEoXKwA6LkFMuUInW5GKuzmnD3Cv1sx+8pHWP
	ZT52JAMZzM5R0L9N+qk2heStGCsrJcvRNS2pbjZ4lvWd2kRuFeblbGGKhI9+1h/XR5W6+RMZ5o6
	zBREyBhwTVIS7AfDcgjOMN6jIBMToWoVpNn/3SYnWyNS6q78QEODhGtF7zECIGuhXNw9EpkZVB3
	AsCaljSYRTADL/L2cIpHCo89aKZEqjPPHsFNs/s1t3jxidXj6qcFPJG6QxzJmXmFUBoUmfOKrHF
	zY54/r+ossMLFUv17WpyyB4we9WFNmw7JavVfmg2pmeNsYoWpmX/kcPcw2xjnqLZ/3aC70NvlLv
	veC7DSPnrErgI8VS7JWSxqNUIsWXVVwlIoeotLH+hBX2Ll+4qO7Rux8F8rXJ9A6/RxZgUuHw62k
	vwOlaTjAaLCbVwwcCvfk1UBtqZd0LCHl+DoYF8SrW4XXcblhNc+RNhjMRlFDAZwzHSNd4yuEaqy
	YWm5kBaVImMP3S+s9lnKNnO9qlxOsdb2rj0QUPBCgjVdJxdifOb5qV3Q1BFZS0gFhmSimIJ3qH/
	MMrCQOBUeT2D9yBx4OORd/bSpteH+RTo0T8iEp5PyG6NdynFK/+EbTg=
X-Received: by 2002:a05:6512:32d6:b0:5c0:53e:6662 with SMTP id 2adb3069b0e04-5c38615b640mr662971e87.12.1796398733176;
        Fri, 04 Dec 2026 07:38:53 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a71117sm737037e87.33.2026.12.04.07.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 07:38:52 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Philipp Zabel <p.zabel@pengutronix.de>
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, linux-mtd@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH v8 3/4] mtd: rawnand: Add Cortina CS7542 controller support
In-Reply-To: <379149174f8118ff0a85960727e26ed627338cc3.camel@pengutronix.de>
References: <20261204-b4-cs7542-nand-v8-0-bb068644f71f@gmail.com>
 <20261204-b4-cs7542-nand-v8-3-bb068644f71f@gmail.com>
 <379149174f8118ff0a85960727e26ed627338cc3.camel@pengutronix.de>
Message-ID: <179639866369.3.18003464810162787848@gmail.com>
Date: Fri, 04 Dec 2026 18:37:43 +0300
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

Hi Philipp,

> The dt-binding calls this reset "shared", but here we request exclusive
> access, which is correct?

The binding is right. Global reset bit 14 covers the common flash
interface for NAND, parallel NOR and serial flash. The Almond+ DT only
has a NAND consumer today, but that does not make the reset exclusive.

The next revision takes a shared, deasserted reset reference and keeps it
for the life of the driver. At probe it resets only the local NAND state
machine through the NAND ECC reset register. It validates the NAND child
before obtaining the shared reset and describes the affected interfaces
in the binding.

The candidate booted on Almond+ and read 128 pages across four banks,
including the same raw OOB bytes as the installed driver.

Thanks,
Fil
