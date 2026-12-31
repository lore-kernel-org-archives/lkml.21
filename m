Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798705870;
	b=x7klJPa6IvdaW/9SCsmB1LcBMb0X4udNdJKnmJlD3vcZbhUxfA3kaFjBISOSSZOYuG+d
	 y95nUJb6xik2K9+IvP+YRG/NYp/K2XSbbvhBpVOyAu7jkkRwFzEtPXaEJ+S/StqKkxFHU
	 uhxsS3X8DPRCTgYTuU8HiSt8ixh+jDMjoJRtZz6R1MF+WyHTEbQlh3BUj6+JWEWC55V/C
	 ufFTpUb/74Zvm+bKYK/QF330ogPdKCThUzvsvu8Kw/Vw/AkSw2sHAKBL7BO8FzWJaskEj
	 NsGpePSsNqLKgF4OBLBWQEHLl2tFF0H3pcXLae7w0HR21bUdvQSG9SuGhr0EIKvcZeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798705870;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=6onghvVd0iuyNReb9YjLis6MATBw0ea+wVQBrwRCYLA=;
	b=BGyHeH5/+KAjVJUga1TuKMJrTNoD/dPJ1If+Ad1zYjG887T5DutF9Iih6ChpyxW9hgSp
	 5DbDlpdvqL5k5IHi6vNax2lyV6i47/+/iFSJy0Fj4Fq06uZbp779zOADkp9Hr9RlEwn4k
	 kT7G0NkMIE0hIroxccKlkPqmVeI/KYP3v/C2ViadjKpc1j/jmWvgVY4jz/u6pa4u2ze3e
	 J4c7BL8qyXbl68iPgy4Dc+INYk30jSqYWxVT8mHWhEvv8wTEv08uCqVzo/1F7SnHw8ADR
	 JyGyhOIManrDbdjs5AZmEp8PLNygD2HuNlM9gR0oMKngriGKSEwUNUgl2PqffNU/zjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhlcYSHE;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52D5D606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 08:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52D5D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AhlcYSHE
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso4947669b3a.1
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 00:31:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798705870; x=1799310670; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6onghvVd0iuyNReb9YjLis6MATBw0ea+wVQBrwRCYLA=;
        b=AhlcYSHEAKPdoTIRi3rRKQ5zBnuJYi4GGhyR8BcPcX1vbY6PjIeiYY9GWSOuDVvFUS
         rVKq6EZPdP9BW5ISr5cMaBdK8zdL7zGAvWrTs9MxCEz9Zm/J2y7fBxp9FSlb0aCepH81
         eSqAm+zcl0nDuk3aiR5op5ZExHfr2ThMD1PELE+1Hspzb8Q2ErKaYVFwrFZf6QJZj3DD
         Crblh9KnRQAEQUSvT6tA87/2TKcQSWAskD1JRnUHtoLO0INg2Td216QMDsdY3kGysucq
         lQh4ElTZJSig4sHXmXQ3DFyUe8idtCane3aDAFeehkcLl5ON+C+XqjyNIkOXqzGnCkcr
         NW9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798705870; x=1799310670;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6onghvVd0iuyNReb9YjLis6MATBw0ea+wVQBrwRCYLA=;
        b=aXpPWE9X6bZObD23Q6m0ZvVcZxhAKoFau8BYloNlg1lcMb5HBqtaNRDWZSSAVOajV4
         0QDSNAc5tEGaTBQB8WNjWvqdR/GXe9Z0ha9Sk7ZTNp0q6wa5dscYb0l7YR7qqUxsY4hp
         LGL3HSsgRPu0Slc0QpP5Y0pyGBadA0pWfJWDml8CNjBqdhmAv5zMT0rzx5icpngzaVFH
         UgXGx31ly5JOTO5aA38osD32CPr998ysZzVW/+mc/oey9bvVxmo40JFk456r7tvN0I3L
         l4wUmmuSjdHGX9cFIFv2ZHttQucgJbu4cUjNiYvOICKRcfUIdHrbku+dFE1fK+iUIA7O
         xguQ==
X-Forwarded-Encrypted: i=1; AL+hErHskHgRV0DNmzYuQddOwbx+0c+57X/dDKBQPiCwXILOXDm1QdkANA7bhz3aF6Am5qqX3+9ES1+Byhs7i2Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmQVu+kiEOR7xQV4fAhut7vDZ2PyHFjY44vumalWEKgRRIgEb/
	U6TZK1o1G/K20BFrgdVTo38yBwpREH9Ow8tmDdwi9tCi7Xm6hphBEmdH
X-Gm-Gg: AZFdTZcgVca27ZjcM2QCE2ee/7PvIEpxUSVd1NyLEUm3b1LzDYPGN0DNgpRvsWWj7rR
	imX6eT1AxTT/AnfZ6WO6bdVIVkIs0uw8P1aHqFhpabw2+s/s+EPLPkjrJm6GYp9PMu3Pg8uqtq+
	rTIBgeKbjp8Sog5QmtERc44tcRLWa9A0zksAcKd/1GEUBFhsQAg0HMJBQQD5aIrewtyDmDsVdro
	PMIpMSbvM9k0h72vW4FV1TC8HQVqiIV6IR7/jtlkvQERbNv4RsXZKveFtboM1uYthKQPFhvwyn2
	C4WBkBsqNB+C3xhrE0AdLoNInNKIOomPcxZ+vqPTGcCnQnBoPIrk5JGs0Tjlr1gMN19NaqQ0iQ8
	4hn3rZ5FZayo4sWZa0TWgkovC7dyBb3IexdtJGfplyNgIo3HGbIPOgdTncNMAotEdS7QBB38DHT
	xQhcGWV2ficfqagOvEH3Hl+0NSbtKUlvIuQw08QDrmJc/McKWKLJbQb/8AMShEIYMezFfen+aei
	T7Cz6QBSrmn0I3Gl9LmS/3M3n0tnQwVMve4ZQ2p9C5Gm8rbmzn7YWc5CnVBVpG7syrXDF1C3RG1
	t6I7RNdvc8IJC6bXjjfZMMXQ736msnNCIfM2uEMNY4fm/0bL
X-Received: by 2002:a05:6a00:21d3:b0:8f2:2d39:683b with SMTP id d2e1a72fcca58-8f274dfc872mr16251254b3a.22.1798705869483;
        Thu, 31 Dec 2026 00:31:09 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623a8aasm26086899b3a.19.2026.12.31.00.31.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 00:31:09 -0800 (PST)
Date: Thu, 31 Dec 2026 16:30:31 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>, 
	Inochi Amaoto <inochiama@gmail.com>, Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
	Troy Mitchell <troy.mitchell@linux.spacemit.com>, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>
Cc: Junzhong Pan <junzhong.pan@spacemit.com>, 
	Chunyan Zhang <chunyan.zhang@linux.spacemit.com>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, spacemit@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/5] phy: spacemit: add K3 USB3 Port A PHY driver
Message-ID: <azYSgIUtRkaLxS-K@inochi.infowork>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-3-afedf9d632da@redhat.com>
 <azLf3PPkPsRtY9p5@inochi.infowork>
 <918fcadf-53c3-4558-945f-4f38d5c26225@redhat.com>
 <azTyEARkeDs4jrC9@inochi.infowork>
 <08c78320-fef3-45e4-beba-d14cfc104509@redhat.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <08c78320-fef3-45e4-beba-d14cfc104509@redhat.com>

On Wed, Dec 30, 2026 at 02:59:08PM +0100, Iker Pedrosa wrote:
> On 30/12/26 13:02, Inochi Amaoto wrote:
> > On Wed, Dec 30, 2026 at 11:26:24AM +0100, Iker Pedrosa wrote:
> >> On 28/12/26 23:17, Inochi Amaoto wrote:
> >> The phy_ops themselves cannot be reused directly, though. The common ops
> >> operate on a lane group (one mapped base with lane offsets inside the same
> >> region), whereas Port A has two independent register regions (two reg
> >> entries 0x10000 apart, 0x200 long each). 
> > 
> > IIRC, I have left the room for initing the type-C phy by registering
> > two groups. Is that possible for you?
> 
> No, that still does not fit the current model. Lane groups hang off one
> mapped base plus intra-region offsets, which works for the combo matrix
> because its reg covers the entire block, whereas Port A's copies are two
> independent reg regions with unrelated address space in between, so here
> is no single base to hang offsets from. On top of that, registering two
> lane groups exposes two separate PHYs, while dwc3 expects a single
> struct phy handle that initializes and powers both orientation copies
> together.
> 
> >> Additionally, the common ops only
> >> implement .init, while Port A also needs .exit and .power_on/.power_off
> >> to manage the power-down override and the LFPS RX filter via registers
> >> the combo driver never touches.
> >>
> >> Because of that, the driver keeps its own ops wrapping the shared init
> >> sequence.
> >>
> > 
> > Good, this is fine for me. According to my knowledge, the combo phy and
> > the type-C phy share the base things, maybe you code can go directly to
> > the common ops? So the common thing can also have this feature control.
> 
> I'd rather not add .exit/.power_on/.power_off to the common ops. Those
> ops also back the combo driver's USB3 lanes, so adding them there would
> cause dwc3's power-off path to touch the power-down override (0x18) and
> LFPS RX filter on combo matrix lanes that have never been programmed or
> tested that way.
> 
> Supporting Port A cleanly in phy-k3-common would require extending the
> group model to handle multiple independent MMIO regions and opting lanes
> into the power/exit register writes, which adds unnecessary risk to the
> existing combo driver. Keeping the ops local to phy-k3-usb3.c while
> sharing k3_usb3phy_init_port() avoids disturbing Ports B–D.
> 
> -- 
> Best regards,
> Iker Pedrosa

Good. So let's keep this thing in type C PHY only.

Regards,
Inochi
