Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796107408;
	b=qVAQDFqYRx9SaFcgoWpDcrPgES6U6p4CMStcBBaS0IbTakxt4BNWy0gC2iTj9S6E5Y/o
	 qQf/wQ9L0p0di4UyNmrs+xxqfLYr/+RQfYLrk/6mcXOa4OOqiAfupqjxAGnGjphusWeLH
	 rzUn6hssWIv9Vzp0z4j0YCWMnYhdtEIDz0OnfXL8wj93nF2K8LiEtTYzDPe8F5l/a2KR7
	 satAio+YHkV26P4BrTpxVb5fRB2bGB/eGvWLjSI6WnKhGNMgGn2mvOfuDV2tMaBswReaP
	 fjIPCyeYjMx3PhZApgKyzXpJSmOOZ/5ujlffSqxBO8NP9ab0lgkJTusXPVfbA1WRbNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796107408;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Qa0LYa4FLTwwxCyxETgN7vq3i07mu5npdXAqOD8OsmA=;
	b=dwB5W0yDySNGwNmSIOgGmR9lCoi6wzdGpoKWEL0izAmQQJavnNyw7YaB9HDRXiRMpNiy
	 9JZlKwx1HwWMcQ2XI1vLjoRyRIUSjyw4DprdgRlPG/YIuNhiIPsdK36+LRJ8BR4fqiSVk
	 afhlE4tmF8s/RJ8PyfD6B5oH9jvLB9+NYfWYkKz6zgXFlM94Jp6lNWyT+CN4Q361Ghf9k
	 TJcB5Jco9x+oLaXRq8O2AeF4B6Sf5jT4M1i35BMvOFJGPgE7frz44sItRx4KiYM8XYV7q
	 vrsv0vjzY55qiUscNU9J5HTaIQDNAH6U1ozTPW5QkAldxdlv5VP36pkI+lJxrj8LBow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="aKi945/A";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D60AE606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 06:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D60AE606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aKi945/A
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1231655a91.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:43:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796107407; x=1796712207; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Qa0LYa4FLTwwxCyxETgN7vq3i07mu5npdXAqOD8OsmA=;
        b=aKi945/AScYDVy3+1l1VIN7gDhztsYBeI2LVeD3Z6yVoXpRbKJb459fG0LmOTtKOv1
         e0uawFNUUKCOkAU9MgsNUtgI0dba9l31Wv2tJmKb/7ACASLA/D6KZNAlvxrHzBSxcNxH
         GM/esFxCmfcW9u1xwoHgZT7oktAYe9m1x8H74TOnrvPXXl6TefxZlYlRGQJ2V1xz3HTM
         g/CF2eIcrWSf3+1YdYFGq6OtUqVMbs6eWQ2KLt4AMkDdsmmhL/yMkar43/2ccNuGNSaU
         r7xTqXLN2louLcvnYZZFsLh1zCHxGtcczIqgH0lD/yfsvo17LFsn6rM1/UM4CpV4+3aD
         Iq7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796107407; x=1796712207;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Qa0LYa4FLTwwxCyxETgN7vq3i07mu5npdXAqOD8OsmA=;
        b=t6dNM3hZALSQ7uLeEm9b0WDZWetQqmHeu9yUJuH9i+Yq38+9YE32QxHsd/FtPV50NZ
         +tHV6D2HQLbdibUet+jmAijBUw/xsNkUQKpDv7rhv12W9Xl1Zl7N4C+er2o6ReMHY/LU
         11cYugTRTF4II5Xj8pS8/2uQw2sKkRKMhCsyh5ra1PUur/eCztZ3YFr9jWVjouxs+KU5
         vuWVrfJOeYQqdoxmgK3rPgVJfYJwu+thmD/SKnRi9Pz+F+hbHKDNfbi/MsAUN2gm5j2o
         tQ+FsxRD3P+yYo6BmNCVB4DKY94oaWe9D29LVh3fpQXpCnRheuymigzaEZuvnLoO2jfY
         e+Gg==
X-Forwarded-Encrypted: i=1; AL+hErGWSrwdte/77qL4+dPAdAHPk5RqOE7C5KhDK6ldzalhH61XY+oPL9Jt1w1+i0MENMQnT6WQIm1aaT1/5sU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+OeoUp8+VvItSsmkoso0KGnelSiZn/hwbDGJKKGnX4h0C+Er7Y
	Tj6y7T8PNsSIKec2VrsjQ7k95RDiVZfRH03X+RDjIlwhfEijaziixdlY
X-Gm-Gg: AZFdTZe0pu2MXpiVivhpeE00pl8bMK6/gMOWq2JsetAJBNsN5Djlh8GxGqqtbDZDQHx
	xyD26IKjjnENSR3CcMFfOhGUzA4+mBchlWQfK5DxUHez7XUpnO/S1grVc+2cCBV5LsBzEflij4d
	8fce88NsOHJLABgL7+g/Lc9dc8RRrPTNX4F8Oo0i5FScmGS0DCmd/JBi/voB3gHYJ7Ar3reaUBF
	9iRjpTC45KyBQoHJpyvxoekBzISoJrD6MzeGWdfVpia1YYJ0CDvhgzzFXiQs6rPYgvxcXHDHiET
	/KmWqSCspLPx+PpM4XmodM+EzYDR0t2eLmWmNWPUjLFSjVNHxHkuL5XY1VWfytLxmJJ7AmE8WlG
	IFDeLynV7U+WCc45XKkXCOwfqdEtp+8hqnLSziaVAKbac8CFktJZQR3T9WBDulMmblDT9ycW+ld
	A0pWxGugvbmJMn2c6e/2/RkcXdvJJS/Qfsb9w54hMjNT8NyNmTyEpiaBB60Lu06YoS0oHZQlSCa
	2tbAkVUbzagphLoAgifM6Asvd9LxS4pXfmS+/W8b96+a5m+xagMisGq6pItJX+KrPGhHpS3qbkq
	EiHnUQSWBEacYxkuaRQfBYjZpg==
X-Received: by 2002:a17:90b:2651:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b55c8aa5f7mr6815990a91.63.1796107407283;
        Mon, 30 Nov 2026 22:43:27 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b41aab4729sm55808728a91.0.2026.11.30.22.43.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 22:43:27 -0800 (PST)
Date: Tue, 1 Dec 2026 14:43:12 +0800
From: Inochi Amaoto <inochiama@gmail.com>
To: =?utf-8?B?6JGJ5a645L2R?= <chenyou910331@gmail.com>, 
	hminas@synopsys.com, gregkh@linuxfoundation.org
Cc: inochiama@gmail.com, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org, sophgo@lists.linux.dev
Subject: Re: [PATCH] usb: dwc2: Skip HCD PHY setup when a role switch is used
Message-ID: <aw5r2RUIMrAfGTo9@inochi.infowork>
References: <20261130144132.619573-1-chenyou910331@gmail.com>
 <CAKspUhKS8=PAEsDjjWeH9eyZ4vD1KYyS6vP_m6NpKTULtZfsRA@mail.gmail.com>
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
In-Reply-To: <CAKspUhKS8=PAEsDjjWeH9eyZ4vD1KYyS6vP_m6NpKTULtZfsRA@mail.gmail.com>

On Tue, Dec 01, 2026 at 01:38:29PM +0800, 葉宸佑 wrote:
> On Mon, Nov 30, 2026 at 02:59:03PM +0000, sashiko-bot@kernel.org wrote:
> > - [High] usb: dwc2: missing Signed-off-by trailer in commit message
> >   above tearline
> 
> Right. I wrote the notes for Inochi into the commit message itself, so
> my Signed-off-by ended up below the "---" line and is dropped by git am.
> I will fix this in v2.
> 
> > - [High] usb: dwc2: skipping HCD PHY setup in dwc2_hcd_init() without
> >   DRD phy_set_mode()
> 
> This patch depends on Inochi's series [1]. Its patch 2/4 makes
> dwc2_drd_init() and dwc2_drd_role_sw_set() call phy_set_mode().
> Without that series, skipping the HCD PHY setup leaves the PHY mode
> unset, so this patch must not be applied on its own. I only mentioned
> the dependency below the "---" line. In v2, I will state it in the
> commit message itself.
> 
> Greg, please do not apply this version.
> 
> Inochi, would you like to carry this patch in v2 of your series? That
> would keep the dependency in one place. Otherwise, I will send v2 of
> this patch on top of your v2 once it is out.
> 
> [1] https://lore.kernel.org/all/20261110070627.217946-1-inochiama@gmail.com/

Please treat it as a separated fix. This is a dangerous thing that
I have dropped in my patch. This semantic change needs some check
from DWC2 expert. As you know, the DWC3 has similar change, but it
is not merged.

Regards,
Inochi
