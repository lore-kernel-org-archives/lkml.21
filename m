Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797743341;
	b=ZdV7uqUlaf3xKjNRFbomA8wadSTIRskt03qxTgpfKM0uJsgp1ieYgFGrk7twOT0mFfMO
	 P9FaVVLq9SDqmRWbi8QLSmgmEDmriNngDrz73jkQLgcyZqFJFNPAFzCOC4BUa7+yyNk6A
	 O3ODkUGoHqyMBD98tUMCCRLgXvfJCXrEPPZDGIIXfEHDjROy3OT2OysC0vpwLFez/lyke
	 rNYfRoTJ7staoyQMmR5/Z3M1gwDl8sDqwypN2QLMo4fGDRS+CQEctnWnLFBpc+BoOPbPJ
	 uP6R379pM03KR4dXoEso5QbemYFC5JJSFMeYDWB53wYe4c5akjTK5WDYHmkfTnvXaHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797743341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=4TxnQmfwgUFGRMCBZWZakCk7WCdnbHuL1/Ly0Tdx5h8=;
	b=oqUefOmmlLXspZ/4g6QQiocdFX5zFjCBdIdTgzcF00Rgt8F7X/hvWPitYM/G87xNcjZo
	 8WMRhCzlSlyrFwKkEzHzxuv2TPAK4rqjxEqLEWgJkVzBZuVT7w+DXsWWojMFH1bT3884O
	 WrcTevG3x/FVjxkrlGahcNrGracDWXMfgRF5ofFIqBkF2LfzpO1NLgwZzecADjklLUubH
	 3nJhCw+8H85iAKCdiz8uTSd8iMFSFYftDJulIx0acOgd5G1HtRpZ3U1lrredYbpQwRDOo
	 kd9lgBguf2kuja2vgcYclHvHOJzfuKwIuokEgoQs4XtKCEWASIVU+Tk0t/sGB/Vq92A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="keM50O6/";
	arc=none smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 716E4606A325
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 05:09:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 716E4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=keM50O6/
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3afdc36f3abso30924611fa.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 21:09:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797743340; x=1798348140; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4TxnQmfwgUFGRMCBZWZakCk7WCdnbHuL1/Ly0Tdx5h8=;
        b=keM50O6/j1tnbi3XDElairq8P9HSfX+YZnD78OXKAr4lXpktBhDMhxkV6+MgUqHm4S
         wItYS/p/7SyKNaVwCpTLpqt1XHwIxAWxPFocRMxlv1mK+zSWP0sllT9w8m4EriSTteMC
         gdSk5jtKAs9vhYJ4ABel6mOT3h07TTLhMFLtWHaQ/0zKT9q3KQgD8CLG4t/SSEBylkGW
         jVVHTyRiqEZ1RKq69xhwW/kEixYIGh6YMMEYBIi+0fFA69SpJcLg7TS0kvnx6+fwlThZ
         M13k/JCyFBvucWUpKpgvk6j6Wz2C6Hqmb0DZdd6M6Ev3XUHQdA0WLeEkYYaz2xXJjosH
         isrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797743340; x=1798348140;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4TxnQmfwgUFGRMCBZWZakCk7WCdnbHuL1/Ly0Tdx5h8=;
        b=1a62KjsuDBTyjOQ0UpLzVyAqwWCaQJsD7afu/db5Em03Pz/eQxpkqLn36BJdWW9FCA
         cCExpVBrhWmvRhMZjnbNphwB1qElwRQhU19Bu2c/xdYbPlJlaEOBT0lAk73+oaIhWfdB
         mQnorq13psgtqls8/T2FDXL7FtCZ+DC5hxn8vbd5ONzmLm/Q98Pf7GkXB0vmPNwJUgvy
         TgV0Q7++WPJYo3Tn7FJcqmbr/7j1QZbYpjb5KnoOVJlUzXtudgVGfrAK8yh0zc9nEDW0
         dV4vh5pJu6uemFyz3MXvwxRQW4ptms80+0xM4Wju29eM7WLHapjcuHzsFdBkkBQSqqTC
         zuzg==
X-Forwarded-Encrypted: i=1; AL+hErGRwRqelU8ZvFXMroHdvxvdFYvC75xrQPbbYa9VWi/MrY5IhHC1OONaBohlYF5Iv5o8/ei7oGZnFhjFPc4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHjW3JbooV4NBXz4LZ+U4cOfSYwM1/TBtVuqdP9TNbGtkKF4aP8
	Ay9DDe89kfmqzuwBhf2yEfKS66+0JsE9aIIL8qMzfERFrUJ8+XIZAMn/
X-Gm-Gg: AZFdTZdvTcYc2tc9a9w1uxci9DeJ8MA5GfhtCMClMWSnJJhsMdwm36xD0is9uHSpwBt
	qMwQAuOaO7WP//TVx3V/v66jmE+VgeWSdKAlM7HRcOU/AyBH1XOmO5V8MLKEReSIfT4u7dEN4TH
	TIroLCmMQRW0MkWPUds/yo79g4gfdVez65Gh1xLuMZCCV97Ihc2HLYQjwoKtBQy5SuoBSpdDN/s
	igv3b++yOKH3x1dab2LsDFW5pHRwdG4VQwrYZmMlkkoPGSnbwe+Oa7crFH8osNko1RlBk51wR5l
	f6uH4kXZvoCdjKfua6JE9nn3D4UlzcUQSinZJFwLyRfQg/go61xyQAvEWnizx3uGjh/EIe92UN7
	WS5+wzVMXUCe4I5i7dw0/hBgDoX+dgsIbNbVqkzlKREWI6w5MjR0aBZVuZfXuleKwMLEePvaWmQ
	bvhLFyOMXpxue5AiOLGMwWP0PQSVKDOGSkha5ZUDVPsNvnU1o15OwapBF5wwCSMJJ5woOJPXUDZ
	uaRH/PTEHFxvC71EA7VW7u7x0EgjKTMIysWhZ1ONJhaQ4nJGemdiP90hJxT72G20FUeoqGJqIyp
	gJwb+kh3JjStofzzkTEo8OqO0Xrx8Ocvl3TFhBo3Twbdb71Lj2so6BEe9f3FfbpeeJ3WV9w38X6
	a
X-Received: by 2002:a05:651c:982:b0:3b0:29f7:f94a with SMTP id 38308e7fff4ca-3be7d952be9mr6854101fa.16.1797743339581;
        Sat, 19 Dec 2026 21:08:59 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada2e91sm9378011fa.12.2026.12.19.21.08.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 21:08:59 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Jakub Kicinski <kuba@kernel.org>
Cc: andrew+netdev@lunn.ch, davem@davemloft.net, edumazet@kernel.org,
 pabeni@redhat.com, robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 linusw@kernel.org, p.zabel@pengutronix.de, ulli.kroll@googlemail.com,
 linux@armlinux.org.uk, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, willemb@google.com,
 netdev@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net-next v16 0/3] Add Cortina Systems CS7542 network
 engine support
In-Reply-To: <20261219123827.0bca951a@kernel.org>
References: <20261213-b4-cs7542-ethernet-v16-0-0cf059deb94b@gmail.com>
 <20261219123827.0bca951a@kernel.org>
Date: Sun, 20 Dec 2026 08:04:54 +0300
Message-ID: <179774309439.12.16081202466855276168@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

Hi Jakub,

> Same story as the MDIO series, plus not sure if the sashiko review
> was already answered in previous iterations?

I missed replying to the v16 reviews on-list. Sorry about that. I'd
been working through the comments locally, so it wasn't clear which
ones I'd addressed and what remained open.

I'll hold both MDIO and Ethernet until after the new year and follow
up on the DT binding reviews. For Ethernet I still need to establish
when the RX DMA writes are visible to the CPU.

Thanks,
Fil
