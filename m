Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643992;
	b=2ghhpHIyIu3DjSoWokQItShiOEP7BaOZKKgWqnJGgUnl5aK8SOEZJdSoyBfc1TaaCVX2
	 6PcGT4zwB1so3ZVRoeNVGzWLWiwnwZ79DVM92U4D+Xt+moZhvFz8Mq8bVu26V1WTkZXi0
	 De4/m4BI2rEx81gbxHyAxToIfLhpJdC/JeC0BSWzYDK8hsXT3iLA9c1AwT/y61X1AtBgq
	 KasFMn323YsHGuLazZUNX1KNFg1cl6VB5M2LJNL20oIDX/klUKKVhWxPVT3rfYOPSQ/gC
	 oEy5TbkIqBWpv1oFhdS9B2UoXg30NWIeBLq+I4gyOCaGdxMW6nDIKd/Ehy9WxtHskQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643992;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=ciY6Pni1jz9vPVBQ2QJ7deKkmpHYe/Qhf6t9R1j8aIQ=;
	b=Xq8Uasbj5gPxy06xP0pWkZJFMbgrVNTJnaOv/uLeYN4m9/89hmfTBmwv5Jqx+irII088
	 YaTJirwQZxQLH6XQYvy7dil/42dYuviHGj+qeFt72l0Z7nYoX6lvFs1Tkmwh0Y3xvWd3N
	 qkg2Xi21ki8N/RUklIsGgH4jqIo2+CnDjNip3pBduuH1C3QbUF5taP1n9PCDMfQ35ZOE+
	 rwxitCs89AHXfSbTOhgb2yD9Z1d9VSxq/rVir3SDZr75Lxr6+sJLyJoh9vLCVR6cxZseY
	 6OmdschG9pb0yU02vM3ygYWiWwqEbXc1069EpbtESYZmXZ6auhRQwBKYFjAlis72QQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ta1KInib;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF7B606A685
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF7B606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Ta1KInib
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso20082905e9.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796643990; x=1797248790; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ciY6Pni1jz9vPVBQ2QJ7deKkmpHYe/Qhf6t9R1j8aIQ=;
        b=Ta1KInib210FnQ3t9aehAcM0/gOX9paXtXlwkaJn6g4I9nKIzB5v0uGe1WyqzVsm/L
         9289m+wPfl2PmWBBcUEjZHhQQPHH7gCEDX+K+nGOnLOvG0yKWv6wrIhLP1rG4+6AHmse
         HSzXk2wV2G1of9pPQ4mZu621NY8SufdBMGiDHYG3VfXMJa49OslgqRHrBQ+QW1skjO57
         fp4ULIZ14WiPp8ppjIwNJ2OE495s4Ayr/HsjWoqzJutHldRNus+iMnh4tSplly/MaIhj
         lo4gTXh+ibHofxp14PL2hCTm9KHjANSPFQqkNL/1E+iYtSJqJIkpsOjPg+017F4jDKSB
         nt/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643990; x=1797248790;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ciY6Pni1jz9vPVBQ2QJ7deKkmpHYe/Qhf6t9R1j8aIQ=;
        b=VVHPpb85mllGHdo7wCRo/XjbOYQSgxRp7H+gGoTp6o3opBzzd/hlfwgTRVVW8dFUHj
         Wnc0mIWW5nX+HG1WMLibnVXwHmX/1JJUr53CloIP1tg50uYnUIiRq0ZmjEIs+HVuxmW2
         UjgfkLKFLU+KNZ7vdS+Bxev9+Q8/B9SrE48d0joJy7a9FARyHBrirG+Yoi4XtXF2U18E
         gueWEnTBT9pC9MxGYj8emilOego0KBLCROddUAY1tFHrvXhUG6ugv4j31xTtQHN56AA9
         prodDmX3F3njeMP6JIgoXfeCtTPotVpJEsVp/CBcLM1cCkLiiEkG6eefdGokHr31re/Q
         v1qg==
X-Forwarded-Encrypted: i=1; AL+hErGctFdDxYCx7cLsROc45qcbGVurOiPuUz9VLnhAqiZUQc6GvJ+ZbcBJTHBKk6WclIa0dIkTfwHB9fuz/es=@vger.kernel.org
X-Gm-Message-State: APuU4Z/o/w7XnpXYUaLNdmkT7Y2hJ9DOEK0KzsuazqL3QHkkwg6SY3E+
	JxYQZmPc6rUy2+30NUjGDrdtIPc0v/yX/WWd3R4JwCEd4XrPgtXf3spKdKY0u+fD0jw=
X-Gm-Gg: AZFdTZfbnJjCEI2d1wvqGcVPBjFufZ91W6qh85GjjEUtZMZKNXE4N5UDBtbeQkItCXu
	kWAp40oWfU704f37xPVvSzHbSL0Q7QzlvXwHqoFXLbM+8jbsNEy7FrJDkoAEL6LWrWeriY9oI9T
	SdMm0zb8O0Ee/TdZdDp4y7EpL8l3ryu/LrJOb5wNs3kJKW5n6sUm5Kn+A/Fdu7gFF7iEzq1vuRX
	GUTZ4j3d7pPZiIgPior4ts+yrbEH242bpaKBeQYmEOK5wSnObWyktqN8uLMTieXqkl+W4nMtNnh
	iKcpOwN4MS12mXhWSqwce9UxanOzu3R/e3nAbybFroGqq5Df0lmUjaNVmB5wkNVYwA8LHyZk+iQ
	3oQGniuRvFlCHkeKuX0gHdQtYvIHQvQZfIBy3RMpK5SVwa1EyGnY1nj5dHQJI1iof/0TLX5gsAk
	usRWPQq9g5D9exMuT2QuAR6m4J+DR2yLkL+te054qH20eIJ9BVpqx0tkZFkeI6EN5tFodqzaPhL
	xyQRESZyY2K9vdE9AEL07P0g39UXIVoc+m8AzvOtxtabnzFFfeHpUsUgZ60LUGuN/D/Y1fJTRbK
	jWagjJVOPN3L+GvZDHmWB8IWHwZeVBnVyGygPxGViG5dPLV5yjXxx6zcvw/iAnA4IEDp09jzvlt
	hOSq74p0NLvE=
X-Received: by 2002:a05:600c:b99:b0:4bb:a602:6c8b with SMTP id 5b1f17b1804b1-4bbeb8c93e4mr210855915e9.14.1796643990213;
        Mon, 07 Dec 2026 03:46:30 -0800 (PST)
Received: from ?IPV6:2001:a61:1369:1201:ee:abc1:9291:8c40? ([2001:a61:1369:1201:ee:abc1:9291:8c40])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174fe6fc7sm25945766f8f.57.2026.12.07.03.46.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:46:29 -0800 (PST)
Message-ID: <adee423b-adf8-40e0-8eb4-aa09eaf79a39@suse.com>
Date: Mon, 7 Dec 2026 12:46:29 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] usb: cdc-wdm: fix double submission of URB
To: Timo Joannin <timo.joannin@gmail.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: =?UTF-8?Q?Bj=C3=B8rn_Mork?= <bjorn@mork.no>,
 Greg Suarez <gpsuarez2512@gmail.com>, Gui-Dong Han <hanguidong02@gmail.com>,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
 syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
References: <20261203121557.249197-1-timo.joannin@gmail.com>
Content-Language: en-US
From: Oliver Neukum <oneukum@suse.com>
In-Reply-To: <20261203121557.249197-1-timo.joannin@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 03.12.26 13:15, Timo Joannin wrote:
> Syzbot found a bug where "URB submitted while active".
> This is because service_outstanding_interrupt() doesn't check whether
> WDM_RESPONDING is already set and allows it to resubmit an already
> active URB triggering the warning.
> 
> An earlier attempt to check responding in service_outstanding_interrupt()
> was reverted in commit 1607830dadee
> ("Revert "usb: cdc-wdm: close race between read and workqueue""),
> because wdm_int_callback() left WDM_RESPONDING stuck at 1
> and service_outstanding_interrupt() decremented desc->resp_count
> before checking the bit
> 
> In wdm_int_callback check the desc->resp_count before setting
> the WDM_RESPONDING bit so that when desc->resp_count >= 1,
> we leave WDM_RESPONDING unchanged.
> In service_outstanding_interrupt() bail if WDM_RESPONDING is set
> before decrementing desc->resp_count.
> 
> Reported-by: syzbot+eb8f169da355a394fe04@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=eb8f169da355a394fe04
> Fixes: 73e06865ead1 ("USB: cdc-wdm: support back-to-back USB_CDC_NOTIFY_RESPONSE_AVAILABLE notifications")
> Signed-off-by: Timo Joannin <timo.joannin@gmail.com>Acked-by: Oliver Neukum <oneukum@suse.com>
