Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056976;
	b=Vf63kYdo5QyE+VSKxh+5QefYEzmgpSJoljErM15op93YBDpVuCz/+sHScjfzvuLKniI9
	 5gYdR0exRu7n1Si4xLLl6txeBi7O5jIXb3KBkr70yWec6z4CzTq/CkVSdImBAx9gKePA5
	 bfIYauLfKowUP6ud7XpssIenmM4jiXDeaE1PIenl5AloOVPcEc8frTpaxeI+VWlRL0yeR
	 CmFk83+bJj1XYG106yrjkYHhWAlCA/AD/RGQ5yw7HgQS6/nUTa9eHGAQLWXiv4M443LXL
	 hxYpXHcuZElzq2Jvl3khI7LIXZTldOTHEft+BVLidwSss6howLIuSAYTXNCYBtTHxTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056976;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=RLfSDJMtyBzFGWyx4kR9HNzYN/RvKIxucUmzPHzyGFE=;
	b=r2StOdbMTvrCKZfVujPi+i5KpJGKAntFeGQCkrZ5eoGEzuqKg8ZBIbjPpt5TDMBR2Kkr
	 vSR/CPdco8inY0639sNu8HFO8o2hvlTyiBi/QMe80BFuMcmyWHZwoFuciQb0+rnW7zK1R
	 zRPx6sfl4CIxX6cBtOlJIB9mFfzykbcAfpUi2l/hT2fa0G/xySz48rCHV7bwZxzplNm3L
	 Fn3S2vz7Wr8ISPPxV8A20yNRoD7U7g068W4z8iIOx9UFcIbNU9PgmR0cxiWnX3287fEbM
	 FXYAguDvCByA5qPLxLSOsOagFBR3d+885b4HIpO25o4BUMd8AE1KfuZqG9kkonhn85g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="H20N/R8h";
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FKfv03bw;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C89606A31C
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C89606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=H20N/R8h;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=FKfv03bw
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796056976;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=RLfSDJMtyBzFGWyx4kR9HNzYN/RvKIxucUmzPHzyGFE=;
	b=H20N/R8hVEeUKw/ZhfRCkS62BYPJrY4Ca5khnlDLk1YnCSKG/yoOOy1J5B/MZuejq/qmpC
	XxNrftPua0ITjE6Ytm5Qmk5oQvYJE9zFCUVBunEx2WyFRsq3zEV46peeKqYyYXe1nhR4jK
	Sz4GA9LPwd9cYt+bgKZm2/7k5ES2ZmU=
Received: from mail-wm1-f71.google.com (mail-wm1-f71.google.com
 [209.85.128.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-159-ODpSsssSO_uLVe8X4EIRCA-1; Mon, 30 Nov 2026 16:42:52 +0000
X-MC-Unique: ODpSsssSO_uLVe8X4EIRCA-1
X-Mimecast-MFC-AGG-ID: ODpSsssSO_uLVe8X4EIRCA_1796056972
Received: by mail-wm1-f71.google.com with SMTP id 5b1f17b1804b1-4bb67b2c00cso59659125e9.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 08:42:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796056972; x=1796661772; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RLfSDJMtyBzFGWyx4kR9HNzYN/RvKIxucUmzPHzyGFE=;
        b=FKfv03bwjjJW5U2Uphgbtt/bFFRXac7RinHMXvbze/B9PqIb2ab8GNiuoGb/M7C1fI
         ib087kk0Zm5Vy7353zXtYPBn39Ie5b0A9yDCsTQM/UoKcnEQFM9CFBWraIueeKIlzWOi
         TwTC1IYaoV5FzzK4sgCy3HcmcPsRIOIACXGmngA+65jfhuPmEFF8YEmD2ZuZqhqnYmDw
         6+cNuude6m8T9X55V4sd9vfME9mYoZGb2M3HRI9kcx7XbSPFcb6JkKn4bemv4gT75tSv
         b8VKk8QEQ6KjTkwmv63iZXSaGT9L+4cpfGmWVjfASCnnUmKnAfTi2DdlproRQhTUFFlg
         3IDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056972; x=1796661772;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RLfSDJMtyBzFGWyx4kR9HNzYN/RvKIxucUmzPHzyGFE=;
        b=yYgJE/ZgQ2UhNWqcSB9GS42mo06oTt53hqGyzrYFeKh0tvnOncnAFFWE2ErfyMeN+h
         GG7pknwg4E0A7dBFq06zOIB/h3nHJGArkIBnkwdk+7HIR/1UkLxtAbUgTD7hXTTwhoUo
         q17kwDXX1/Y60rcJG5TEwFNnE1bt91v/mW/WFHplBezsFSMiZWn5OV7OlbaOQoCfHtSM
         UO47nOx4KXdLstbu61JNkGtq4gIz+Q8kVDB+jWMTmfnXEEE7Brb7c7UqYa6cqrO98ArW
         8pGb+gGQzi7CpRCV8fSBfbtuk2ot5/sMz6wo3kXAFGS25eXJlNlZQCATXxwhwqULrk0y
         x9aQ==
X-Forwarded-Encrypted: i=1; AL+hErHeAJSwe+ueHHKatgSxlPBPuJVP+3kkoLRAlYlsXVLhJypdixt5yNHiQBlPT16qOFXgaiVRf2w2hjcI4e0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/zWvj+k6Kw97NxgjPtrWV8bsSTsIJXOUdWRj83CHGvlO9CmcNF
	TPUgAILXkYPEQ31y8DyZEu4QTw2P8OrKm7gmOedsS4LpKY4dTpe8SREzpkU4c6WnW8PmIkk3X2d
	fPuBcBSFrkp35sCnkjNFWOn7rji0xeZpZhXGrkvxmNr7ItE/GV+hvlQFRCuEOZzSEL1TaF/2nrw
	==
X-Gm-Gg: AZFdTZeoodWXDCBi3IyTIE/fZ5Y1v5EwNddMehXIS3LXpQsLwXrxuCPoYLbbbXGa3iY
	fhJmNQ7QL6OWm4wmHjfrNcxD0FA0GEtmpyytAyYwRPA/FcfpAZigiJNAvod2dTJqo+A2hAznHkJ
	U5UmhGqx7fcMjEzPdHMVbFq5ugTCQKeWONrALAnGd+5QmJaBnn9AIajW4CxNbqaHIDBPM3adz/z
	VYYrX0mj1loElX44WjCyx+6Z02MCRgQl0yEqEBSrFsC4qWrzYkTEBuMS8MZD3M2iZJIbKc4CUuJ
	0CW7qkm3FY2EEtZ4U1rn4nxdWv8Wx3epHD/CQDUmA/IVgzgp410mJFca6nZQedYYlsCnOVehmsP
	n4lTnnw8rM/ulbxuQe5T3YjrVgN+W2gI12W6h8gPGV5RkBXFoF4epnunOoX4K6JuraWz45OFoQK
	PO4W3q9x8laJ9y9/JXMjWP2ZwOn77R+jf6mHOrjaReLEWk
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bb8880fe46mr682913375e9.11.1796056971611;
        Mon, 30 Nov 2026 08:42:51 -0800 (PST)
X-Received: by 2002:a05:600c:a085:b0:4bb:85d9:156e with SMTP id 5b1f17b1804b1-4bb8880fe46mr682913005e9.11.1796056971179;
        Mon, 30 Nov 2026 08:42:51 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb88402ce9sm778824855e9.0.2026.11.30.08.42.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 08:42:50 -0800 (PST)
Message-ID: <31b55f18-483f-4bc1-a4cf-a4294bc646d0@redhat.com>
Date: Mon, 30 Nov 2026 17:42:49 +0100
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
Subject: Re: [PATCH net-next v3] net: mdio: handle broken-turn-around for
 non-PHY MDIO devices
To: netdev-bot+sashiko@kernel.org, bage@debian.org
Cc: andrew@lunn.ch, hkallweit1@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, linux@armlinux.org.uk,
 olteanv@gmail.com, netdev@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261121193655.225520-1-bage@debian.org>
 <179561837388.3135.1742234801401474384@kernel.org>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <179561837388.3135.1742234801401474384@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 11/25/26 15:52, netdev-bot+sashiko@kernel.org wrote:
> - [Medium] Regression on the auto-scan path for PHY nodes that have no
>    `reg` property.

AFACIS this does not impact any in tree devices.

> - [Medium] Regression for PHYs registered through the exported helper
>    of_mdiobus_phy_device_register() /…

This looks like a real regression that we should avoid, or at least
explicitly mention in the commit message.

/P

