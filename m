Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577604;
	b=wGEjMpfgF7P/0cfAatWunVlnfxGOypVoA2HGj5jPQV6kgyMbA6Q67b/e/AGrkMi11qDz
	 76CHYOBRXB6ZW3Bx8iBUCXA2lN8ZSS3/hjlmqJc4LyAlm+C0h/jP6H+86yRpYniy2EYpl
	 WrfMKpIA9lVguQEBglOaSoGaHhqODWVwf18zsTe1yV1rmkvgii4EmA468DfXUH/21OFXS
	 WdJ/oee+mzqyfohKuc+E8wPmdLb5M99Aozd0seLkgZnx+HzlW5129EalNA5feY4EHWiED
	 QWHLMRVjXRICqrY/yCcnCWjlUZFvkufnm4fqMBTLHFcMmbpiPSrG0+r3qZU5rhP8WzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577604;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=XMwy2wK3hdhHQGQsNpcVh/ornpn27+KpaiBrU0E/Dfo=;
	b=lP2fLg2bB21p9saL6a2OjCn3UqS8JALLTlIo9toE21ytzAQDhaZofIZNLr0jFzVODRax
	 XIhIR1GY+bF6f3XQWmf+0bn1ulxT+QXEh5Am16bOU/8K77lyib8kg6goBCFJzQJljRg1E
	 Qt6UGNmg0sx9e2nOIhwxFZ07aOQ9KfyzwvDd96B9Qtp7Hew+/cSdP+os1YIuvuWRgvroQ
	 C4c80ZJ9AzfL6guvzZcdiHSqWMDJdQwDnufnXeGIYe4cuz5noCbp6zLISdNPCZAtv6F4I
	 M8WWbfMM7ksqRB2Kqda4ZOj3Tu2oaisE7JXYCHvwzpCqabMk9lV/PVHboXyNBHBMozg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQR6nk9o;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9D1606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA9D1606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UQR6nk9o
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4a5348aaba5so2790765e9.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796577602; x=1797182402; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XMwy2wK3hdhHQGQsNpcVh/ornpn27+KpaiBrU0E/Dfo=;
        b=UQR6nk9otPslLLsoQiRsDYGpjgCkFSVRVzjp7Fax7zEcA0GYLKkhEIWRhF/nxZ9wPj
         /9FUfCALI97bLhlgsrAIeODlmum+BveHvRO2RaiNuBYTCLvRc3RdwrfrPLj4QWnld1ts
         LLhmG4TNbB7gVVLYoU6/ryfncvSDBrmg7R3q5F7HHLpvlRF49xUod8WsZLwwKKerpdN7
         7wa4RALLc5dFlJSlWnkmFa/75m6NdRZFjzjWEtarHgLEV3xlXhN6Q1PrH/Rv/HVCtbEB
         PfF+wF1aRAn+pyX/H2W1qLfR8Q1AmK3b83gcX1vgq7+iwEi/rQE3fpTtxMOCzLYIMyx8
         DCnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577602; x=1797182402;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XMwy2wK3hdhHQGQsNpcVh/ornpn27+KpaiBrU0E/Dfo=;
        b=ONmA+E2cabK3H9G9YDoQ2iGHC7Olh25pJXjJ+SthvFyXS3dv757NbF9gjq/HZUaZI0
         cSePktByCqNJYGxHAtm4lyCUi5WC4inJ4i/RdszLCpOxRzQzHJIbDqZ+Bp1rbNxYanUO
         3WZZoWaTiD2BPSq+z1A2i31gmBokRJ64nwRR82qL/rmEEu58tU9y5Tr7rYbeGRqtligK
         3kPfnZDkjZnJ0GoKL+6zz0+JW4br+hn0uVISEqUKHDCpwPltHVQ3sTtbt1cNhKMRdv7B
         DcUCNAg9hRE+7e5m1eRlaxC4eN20Qz0I0PkqR/gDgDIWN8Rtw3hMMeL3zMQ9CgcVAN2r
         +/Qw==
X-Forwarded-Encrypted: i=1; AL+hErHyxGCycTGv0TRvi+MsTtGS1JpmgRVSUSCbvTQNCDp65e68+zJjcEFMxWNwcFMUdBEsOhS2+TyYgoGv0PA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9BdTMYcChxgyfGK1qwx7aQyQ+/kEMs11hjCFBKFAck1u5S74L
	kahQ74XTl3BgIDLTMROe66QZFScUAV8UpaQ+i+Kop/dS3cagj6rH3wf5
X-Gm-Gg: AZFdTZfB3z1gwHSfb8t6bXZKa7wFuPwQQUBm90wMuMNIlctAZ7UU6xU3Po3JRY4IlEs
	0zp5PqCyeXaVSRtcY9PxgvZXDTJf0hrqk5jWTuTdwfCTPh/VFAeP60LK7JjB8qiRON9h3YYXX27
	etswdayjlH23XSJT/6lqh/MjerI02KWPaHypJZko+eJXb/HQKWA0wNJiYa97O8O/6peQIEyBNOk
	5NRd/tnMOW/syC5dCGCwLcc4Ba2y6dB67wCNaPko2sBdjvdnjq61BQueIzlDDRozKRIYWxhGrpJ
	4Qs17jay6daJannI6+iJIL2KINDK4TXZhE8OrFzFDUBlNl+aaOE/nYA5JYHSC5K07mdo57KAYHD
	dcaUyOCRw3zWnjCYuz9rks7twdLTIFFBCZvvZ/7YXJhVI2D6k48FIvdRZ7BC0Ax11WyH5iAsCUA
	pGaWSLW+JzeFFqFClifJlRPnEl7/AyRd4Q8W7kL02nzu84tdLR9n8YiSUplE3Ndg/iv7aNHI85u
	BRUsDSjaDu84mqkU2B7DvwUtgRvSrjCqGrR7V75gMn+j8u4d11SRCzam2EHPlW8i0+b/BAkm1jY
	IVqwo/NYbuMIe9FG+1/cD6BuGn8nH59kWBApIWF+klg=
X-Received: by 2002:a05:600c:5d2:b0:4bb:b20d:bc4f with SMTP id 5b1f17b1804b1-4bbf109ba7dmr78567295e9.1.1796577602122;
        Sun, 06 Dec 2026 09:20:02 -0800 (PST)
Received: from skbuf ([2a02:2f04:d204:2901:9a7e:f3cf:f681:8e3a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17b54f3sm83598345e9.2.2026.12.06.09.19.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 09:20:00 -0800 (PST)
Date: Sun, 6 Dec 2026 19:19:57 +0200
From: Vladimir Oltean <olteanv@gmail.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: Andrew Lunn <andrew@lunn.ch>, netdev@vger.kernel.org, 
	"David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
	Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
	Alvin =?utf-8?Q?=C5=A0ipraga?= <alvin.sipraga@analog.com>, Stanislav Fomichev <sdf.kernel@gmail.com>, 
	Linus Walleij <linusw@kernel.org>, Florian Fainelli <florian.fainelli@broadcom.com>, 
	Florian Fainelli <f.fainelli@gmail.com>, Pawel Dembicki <paweldembicki@gmail.com>, 
	Tobias Waldekranz <tobias@waldekranz.com>, Daniel Golle <daniel@makrotopia.org>, 
	Russell King <linux@armlinux.org.uk>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 0/7] net: dsa: bridge numbers across switches
Message-ID: <axWZAlNxFFH4Vko6@skbuf>
References: <20261206100504.1409651-1-julius@bairaktaris.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261206100504.1409651-1-julius@bairaktaris.de>

Hi Julius,

On Sun, Dec 06, 2026 at 11:04:57AM +0100, Julius Bairaktaris wrote:
> This is the bridge-number half of v1, split off at Willem de Bruijn's
> request. Patches 1-3 of v1 (offload_fwd_mark at xmit) are superseded by
> "net: dsa: FDB events and tagging after a port left its bridge" v4:
> https://lore.kernel.org/all/20261206092438.95580-1-julius@bairaktaris.de/
> v1: https://lore.kernel.org/all/20261128165206.3248835-1-julius@bairaktaris.de/
> 
> DSA hands out bridge numbers across all trees; a bridge with ports in
> several trees has one number, and each switch has a limit
> (max_num_bridges).
> 
> 1. dsa_bridge_num_find() returns 0 from a tree that offloads the bridge
>    without a number, and a later tree then takes a second number for
>    the same bridge.
> 2. A switch that joins a bridge another switch numbered gets the number
>    without a check against its own limit.
> 3. On 32-bit, mxl862xx can take number 32, past the end of the bitmap.
> 4. A bridge loses its number when its last port in one tree leaves
>    while another tree still uses it.
> 5. Every join overwrites the tx_fwd_offload of the shared struct
>    dsa_bridge, and mv88e6xxx then skips the PVT remap on leave.
> 6. A failed join is undone with dp->bridge still set and the bridge as
>    it was before the join, so mv88e6xxx keeps the port in the bridge's
>    port VLAN maps, and the port keeps the bridge's learning, STP state
>    and VLAN filtering.
> 7. Trees, ports and switch notifiers are added and removed under
>    dsa2_mutex only, while bridge code walks them under rtnl_lock().
> 
> 2-4 were found by an LLM review (Claude), 1, 5, 6 and 7 by the reviews
> of v1 and of this version. Tested in QEMU (x86_64, KASAN, lockdep) with
> dsa_loop changed for the test (switches in up to three trees,
> per-switch bridge limits and ageing limit, a sleep in its cross-chip
> bridge callbacks and teardown; not part of this series), on veth
> conduits, one run each:
> - three trees, the middle one without numbers, a bridge with a port in
>   each, the port of the first tree taken out, a new bridge created
>   there: on net the new bridge gets the number the third tree still
>   uses; with the series the next free one (1 and 4);
> - the bridge numbered by the third tree, then joined by the second and
>   the first: on net the first tree gets a second number (2 against 1);
>   with the series the third tree's (1);
> - two trees with limits 31 and 1: on net the second is handed bridge
>   number 2; with the series its port is bridged in software with "Range
>   of offloadable bridges exceeded" (2);
> - a join to a VLAN-aware bridge that fails in
>   dsa_port_switchdev_sync_attrs() (bridge ageing time below the
>   switch's minimum): on net the driver's leave callback runs with
>   dp->bridge still set, and the port is left learning, in STP state
>   disabled and VLAN filtering; with the series the callback runs with
>   dp->bridge NULL, as on a normal leave, and the port is back to no
>   learning, forwarding and no VLAN filtering (6);
> - unbind/bind of one switch against bridge join/leave on the other
>   tree, 20 ms sleeps in the cross-chip callbacks and teardown: on net a
>   general protection fault in notifier_call_chain() from dsa_broadcast(),
>   calling through the freed switch's memory, within the first seconds; with the series 704 unbind/bind and 944 join/leave cycles in
>   150 s, no splat (7).
> 3 and 5 are from reading: dsa_loop has too few ports for 32 bridges and
> no PVT.
> 
> I used Claude (Anthropic) to help write these patches.

What problem are you really trying to solve here? What made you write
these patches?
