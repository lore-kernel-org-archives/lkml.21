Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798221422;
	b=Zm7MDURH2FcTVISoCVxdRKMJb6G2Kcpoy2tflnx6+bxfpF8lIXigZ/4r0mwlinSIQHPf
	 wx16fQoCGkfkChB7ShMJ627+SCy0TcbZ/4xBjAUNxpGbANaV1OcSSYGla8zQ3WDrMJwsK
	 3fN2+v2tKptDj9aoJps023r9WnoIE3qxaMrxhksnRh9+bGwQcY1RCqsEJMnhHJRwQLAE2
	 FyMGISnzYGP0L/13swWQh0skPOj67rN3COJp1N5PaSyrZY6rjyBAbIhunV2qQo5MYl02g
	 q18FLn2FautyMk5WugE6OPVLbNFkshHbmCvCP7bio4fstzrUCnkeTl/0HxIIDcHpQ/w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798221422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3goUStjf3llf2IPQ27WWBlo1ZRPbUF299AVlmDYY4fg=;
	b=dlcka0NJLA5yzQm42KnlbVG7ZM8No3sInrf/ucIfmEV8Dik0jQ0QvXvF1RAabAKibhpG
	 5sumexUt2i3PmM7X6HHFN1WoI86SHlce6kEyIQ81HxFZQGE/lsB1Enc6C1xZW/2ej6t8d
	 33cG2g8cR/xAfstLqFORDuVOAYXIyYV6VJ9pXdTlmoiYrp0f538Vl4xbJboaGCMR1qJG1
	 QD10aYTiRCNq/WIqgdu2iod4ej2gnRtgwMMUzjv0F8d3VN8D1h2ZmkLgiUJah7AskK54C
	 +UFpDvUxaIDSMbvODMkd3/lqaCC0UmL8wkXrtDwLP6E1lC+/zs+rMdmZh/poxnNgorw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQpfnJ8j;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.177
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com [209.85.128.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA65606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 17:57:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDA65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QQpfnJ8j
Received: by mail-yw1-f177.google.com with SMTP id 00721157ae682-8b903d98bf6so35218317b3.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 09:57:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798221421; cv=none;
        d=google.com; s=arc-20260327;
        b=d72jv9VtL70ICj8GADGw4cuB5S6LmWdGRSfdH2IsG4JfxaAtBeZqy9GzRa1aE1JZA8
         QDOZ7MHgE5Cu+3EJlDGBr6SGxhama8gu98oD3v41dloTi6skQpj4iiww6VSfU+fvJZiK
         L4hWj+PVOlSydUpCeh0MlHFSo4trYCsY/ui7bUP5u6Es3au//lFQm/eNTr7g7P7v+hWO
         SVcv9bd0Iq1SGL/mDuIIcgs5M9tHwUk3OiFXKdwQTX/3VXy9KW+Lln/HOzYt4fXv8tIq
         vmobSco3LfQPdZ4TPemzW0/1jiPf8gI9FttKFMYerkEeUt+pKkrlinFdWQx1klZGFpTm
         +L/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3goUStjf3llf2IPQ27WWBlo1ZRPbUF299AVlmDYY4fg=;
        fh=cMg+2CpwBYwOubA8x3lc2m6Wng3chVq20gjLfUJnb8s=;
        b=AOYoqpLJ2U8ZWWoIJf1jDR6411fWJR1LVDF0DfYL6YjvrBb1bWcS0eug+HW/L9sJ02
         6WQnTgxts+52rOhrz1mNklO5GeWnj0OIG772YBSiN/RzAwK9myd7Mc2RNFQNWXc5MQ6x
         X+OeQGjYPEIR8ePOOGiFfd2+Dw0FbWOfCEu8FJ8AJ5GFn3gyQdL9a7wTE3S7CgvtYc8S
         ymVcQYV5SdddpH6Gv9JClME+8e1Iu+Zi8Ha8GcEXgu5TGjsjcii0YS8Ir2NMgsmx0umc
         CB/e7tiUawSSYz6gaYxTKMwV3XWl5VGb0tR8r8uF2mf8Ickv3LIoEgt35wnRG/82D95L
         F+ag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798221421; x=1798826221; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3goUStjf3llf2IPQ27WWBlo1ZRPbUF299AVlmDYY4fg=;
        b=QQpfnJ8jhIMNRWOjd/+Dp5pwX41lLvbQ3drEIADC/VmROmhVb3kJO5SIzjPUdaFwR1
         szkCIWgH99seAUp112Xoq6UFRJNKjJA8wSEp9rrc3nDq8JbaiOG5FQRhnwqy3gtJnWNF
         gbcvnuKvORneEVisMaWk09qnV2GCHnMvC8gaavw+KiYzewkNDndkiEI+d1VTdPshDFG9
         o9oTK9g1a/W2JWVU8WSmhba4/7mxouFQGaSRUl9xeFae63XwOhLErxuYGQaYOowBeW97
         N0e3IHoyQ0ZFJS0b/U/Eh+NiDYpWqyFGtSwBXSjpgBCDT6H2wpZcmOxAWNSy5cUTvB0u
         u56A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798221421; x=1798826221;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3goUStjf3llf2IPQ27WWBlo1ZRPbUF299AVlmDYY4fg=;
        b=LxC2oDDUxoQC2QaSIOSQakY3a7y4y+ToY5H0UaQnepFEtHpcKMprqiVUMjqsw9ko+d
         fB1WWV+Wa3LYs6FJ4pEBs+71GRxvj98MmNIEgD0CV7yr/QkeopL8PgwV1nwjebi7S4np
         yWdE6wNGKt3YSqc702Dnqz06aOFtbdwDsg2hG7OWTcdcZawMFxrkinhWAhd7VKs9IWe9
         wfhxelvxNpxC3JgxyBWt+s96GWuTRU9jYeAIPorkhEsUOfHzcW6BgjdamLXx+znKMoiO
         5FsjQr+TFwuqNQFiCeG4WP8nSolzUIrZW7AACFPustRnIwWyPbjBflIW/W1QNf6EofP/
         C/gw==
X-Forwarded-Encrypted: i=1; AL+hErHJ7zWwpKrNiwSXwIOegVLcIS7SV3v6z5hhKVsxVQJleRIRfxkSmBLtkSRqpgxIK84+wlC2B6obSDScgDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+0HlTQCf11p3sVBs/qge4KgYZXzb7mT09e/yCP/Os0sg0M9j5
	X/39xEDjUDProUdtArVNh5GfOs73Ap8OFafMYKycRmXs/0lC6LyZ8QCaxc6eeUUXzBtQQUavE49
	Dnl8/Hfy6CTFHctNOrpUjo4GNOc6kVRo=
X-Gm-Gg: AZFdTZchh8AbhIX5UD9rvdbycWsDLv3J3Wd5rdEdO5gMgGKIuikddg9EhxoP+w6/JZ6
	nECQ4Ejj/undAJ/vXUtL2l1Xz2bcG5OXFF+lqGmGvAC6Xqf1R4xE3tCK1f4ssZ5ZtbhWVnrAoB7
	Esm50XNz/4HAUlMdKbssBzxm8mKSiyBw83f02/0QRlIIt7/4XbDi36C+ToFqpcjRm2/ORYpbxky
	9vzaUhbx3x3fbPteIf7q4b9NjguGp4m14KqaObaOB8K7Agde3t5s8xsS+y1B+/czPYG9D7AjIo+
	BvLw3PUmp/wcNqTZ/twg02ZkngNqXQptQEnb4LRU/4xiQ0npEtOouZ4RD5UX7OBvpBRBBb8Nghf
	aFwu22nTTXB50q5/Ah8+L6Vitopjo9i+KPSnBuTvpIQXMyyO4aa8cT+yPwivYjoAup/cW9IUl6r
	a+1ItcychNjfpjo+NO+11p2h/U3h0MJScwkR4+ncSB1W9543sh6pOa5NNOb5m7IW8yET3BwVLLN
	2rcy3/44dSDyhlFNZOZMEFBx1foysXCqGOXiDxrupU=
X-Received: by 2002:a05:690c:dd6:b0:8b9:3e5a:3e58 with SMTP id
 00721157ae682-8b93e5a499dmr14496827b3.103.1798221420722; Fri, 25 Dec 2026
 09:57:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-mt7620-fe-phy-v7-1-0321d629b44c@gmail.com> <179772795961.3147.2503981041254255886@kernel.org>
In-Reply-To: <179772795961.3147.2503981041254255886@kernel.org>
From: Gleb Pesin <dormancygrace@gmail.com>
Date: Fri, 25 Dec 2026 19:56:47 +0200
X-Gm-Features: Aa3M54pI2ykTlifXjcPL94_4aH4J7Rdf1D7Hkc4CZvpDyre_d_CrR5FGwjYeTWA
Message-ID: <CAKb52UTfU=m9-eYnV3dxg0v=g-SoFeFp1XSJc7H-v+oV++KR8Q@mail.gmail.com>
Subject: Re: [PATCH net-next v7] net: phy: mediatek: support the MT7620
 embedded PHYs
To: netdev-bot+sashiko@kernel.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, linux@armlinux.org.uk, 
	davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, 
	matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
	joey@tinyisr.com, nbd@nbd.name, daniel@makrotopia.org, naseefkm@gmail.com
Content-Type: text/plain; charset="UTF-8"

[Resending as plain text, the first copy was sent as HTML by mistake.]

> What happens if the MDIO provider sets GPC1.PHY_BASE to a non-zero value
> from 1 to 4?

Shared tuning would go to the wrong address and the per-port values would
be off, as described. But no provider does that. The only one is the
MT7620 switch driver from the DSA RFC [1]. Its mt7620_setup() clears
GPC1.PHY_BASE (register 0x7014, bits 20:16) and resets the PHYs before
the MDIO bus is registered, so any value left by the bootloader is gone
before the PHYs are probed. It also has no support for external PHYs, so
nothing needs the internal ones to move.

This was tested on a WE826-T2 (MT7620A) with my current switch driver
draft. With the switch driver unbound, PHY_BASE was set to 8 and the PHYs
were reset. They then answered at addresses 8 to 12. After binding the
driver again PHY_BASE was 0 and they were back at 0 to 4. WAN and LAN1
then passed 20 of 20 pings each.

> Could the base come from the hardware or the provider instead of being
> hard-coded?

It could, but the base is in a switch register, not a PHY register as in
lan8814. The PHY driver would have to reach into its MDIO provider for a
case that has no user. I'd rather keep it simple and add this together
with a provider that needs a non-zero base.

I'll keep the code as is and state the requirement in the v8 changelog.

> This isn't a bug, but should this paragraph go below the --- line?

Yes, I'll drop it from the changelog in v8.

[1] Message-ID:
<20261213-mt7620-dsa-rfc-draft-20261208-v5-8-04f79bebed10@gmail.com>

Claude (Opus 5.6) ran the board test and helped write this reply.

Thanks,
Gleb
