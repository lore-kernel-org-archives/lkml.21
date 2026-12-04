Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385745;
	b=AyMqkGTcMTACm8myYN/BP2ETuqfWiq/UDU1yUGXxTQxnrmdVPxdnqqSTFb+zNB4dW8kC
	 bkNOAXd4+/PIdeEoyhLqcT+Uz7/6LfOYb5ucYUJMrt1ht3RKKDN8XvTJ7mO8STGjwecVM
	 P62z8yOY12NwfCu62v4IzAVm7tTIsxpVir5ZpgvnlimFIfzODwqhPEL2W86WdZL8xbnau
	 mi1Goo/rNyX3n14oIxGL5fqcey1o6p1rTPh8f7OG9NK72RkK3eP0+nzeW5kumqgZzt8Q5
	 fVLUVHlMKvXCR4Z9yGaUTeMCcECwt1mTQasLzS+kvm22j2lK1usMSee2TFQV7ZHE4TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385745;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 To:Cc:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=7e6GQU0M4kyfQvMfrgM/opa7c/b/efm89J9uUP9NYIs=;
	b=g6PhM69ttuiA4Ngeq0rAfD2Xr6QsJfSsr1kwrNpL1+fNWEj72c2NdXeliwFS5JAY1F7/
	 D+irldXvZ9hYbuiNQGTLz+mRsPuuB3Gn7az7SxXiX/8+UxYGxQWtZWENzVvc8YKiwZ9jW
	 AmADTvaaPQbYQELXv4zKmQTHHQQkJJUbysyvk9LFXsnXT2IO1OnDx+jT5tw1yaZFLwW0g
	 w1sWHV15OQsN/Bfu7t8ABapCWOxZraf7P562oYSNs7CeOqZCmVHU0dbFmcRgEDpHs6P/u
	 //p43wFm704dmSjDNRH3DxuOUVSKh+ORVeTQrAFFY58M3p6Hhcf/m4V1yNni350dceg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Adx8z3od;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OYMVReko;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0DE8606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:02:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0DE8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Adx8z3od;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=OYMVReko
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796385743;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=7e6GQU0M4kyfQvMfrgM/opa7c/b/efm89J9uUP9NYIs=;
	b=Adx8z3odmU8gXJ0783gbnZy9XO/Vq2ArxxEyOr+GHRJiAQgPOt5r23ihjWHWCpn+80yCbi
	b9+NAST/TyUk/0kZmwi0VTZogajGkrhIaNDXa276O644VI0mOpU/EeEgUnWzUYsgpGQwZe
	L9SNY2ufIzvuatQbKPkufeoLlf0lN3c=
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com
 [209.85.221.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-637-AbBoW6JzO-6APziZi7wOwQ-1; Fri, 4 Dec 2026 12:02:21 +0000
X-MC-Unique: AbBoW6JzO-6APziZi7wOwQ-1
X-Mimecast-MFC-AGG-ID: AbBoW6JzO-6APziZi7wOwQ_1796385740
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-48e4d1e29f3so704736f8f.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 04:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1796385740; x=1796990540; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7e6GQU0M4kyfQvMfrgM/opa7c/b/efm89J9uUP9NYIs=;
        b=OYMVRekoY/eRwgMI4aSS0DHhgP2BU7OIU+wLFv03HgvTgwxCBslM+QU09JVzOvcZVj
         p6VqJlwhTZtplJV1V/Z7sVwuQgygnx6ijhsZ8iQAfaSOwMbxb1aE1k8YxxvwXmix7/EC
         rxZEd8jGhaiSmnUbEwy8zWWpb/w0avTPumBb//oOeSz+Cc9kYLBuHzrqt8mderuwqfEX
         ehDitUxEanOJQqDyAUReQqQL+LXl+4c/2pj6LnEAH+GUToYVG0S4LjeN29o1WbJTtfCK
         /n/T8q0ajXHKjMg2GBCjNLbLwsuON+qHjYSYZ/9XTM5BAi+g/+0EfQfXK1QBtycIueV2
         9fQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385740; x=1796990540;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7e6GQU0M4kyfQvMfrgM/opa7c/b/efm89J9uUP9NYIs=;
        b=vR8GmvnnHIiFpeQa0KSAksqjjGvh6LqC0WfboHjuU3d3WHf5batLEOhsJvIre9/I3x
         RMP944RbmE8LsQfunesNiaYguynmMjqJJTYpPnB87XXK4RVSzaPzpFzGsmXnPhpQHhLW
         YW7Wu0TSe2GHDstQmZ/bb2j5YTpgYOMC3pvP7OCSx/kd+Ty053DaRl80pgM7/sINIBZk
         JHUAU2AtNeaHyWi+X8QNOOrsrEiXssJKvcUNAvtJ1OXe0CZ7Ke1aEP9PtRWaZ9gqi2NZ
         w/XranfcjNLlEFQlALzAsj2+G/HVhADrUxLmBl+NbSR8cd52D133Wt9AsR0uUChrRta9
         HP5Q==
X-Forwarded-Encrypted: i=1; AL+hErFJayhpuLtO66ILC1c1mhb5743VVeZB4T6FlNyNDgoxng9BI1dSChQlJsf4YiZxrUZhvZLYx0PKdufR2WQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0hLKEjCwzF6N7h+qQB+1AXYl5/hvFlhZXClxtsPID3QJvqcFY
	WILtXUpzCQezovTmZCEU8Bh55/dK3kdwYfRN2tTK0npr20x8esUgf6yn6lsq11pqQeweuNSJXY/
	JLND8ZbBV9exPan9rzlk3LIq+f88uWEgB9UKa2pXMFK2WDN5bwBvV/ztGpNMQwpxOrg==
X-Gm-Gg: AZFdTZeaPjllr9dBjdC+AuAMFypZpMbqL7bQk/xbZHRwfid7lBA6Q2rt8t09MVp9hq7
	b9AUK8tEL7VUGWME0rYc4rpSUyPHQrpeZvSIRvOela0u71TZFv8qc4Ym2Yh/KX88Mg6X9zK7KUP
	2o8wj71/NxyQwc7IYQCQxM9YwBb3Iskt+OioHqI4ohgHnEmDltqQKHQOPE8cXWv3ATP5BnIAhpB
	6B7hCMFiD50XeJTXAQ86SNNzSnGNBf9TQvV9SHFcXgaCEqW+Q4Qo8aEWHFfVQdf1Rverz8DwJiU
	U99jTiKF6KP9ymNYXs203NcbLqUuolsiH2dw2wEZA4WsHF57pkVTE3ix6693HNltm8wKp5WTOWj
	I1tQz1+JWWt1nUj6U8lFWmDdHZzWBMdZaqLhcXQHrdmNepTBFlw6QzzJqzAXYiMOZmWexwJg4me
	c2+oR+D9yhUhv02iFkGbJcBfcIkkAZV17DuaZbW9TbDg4=
X-Received: by 2002:a5d:6f18:0:b0:490:88e5:92d6 with SMTP id ffacd0b85a97d-4d1ec63441amr3236677f8f.49.1796385740305;
        Fri, 04 Dec 2026 04:02:20 -0800 (PST)
X-Received: by 2002:a5d:6f18:0:b0:490:88e5:92d6 with SMTP id ffacd0b85a97d-4d1ec63441amr3236615f8f.49.1796385739638;
        Fri, 04 Dec 2026 04:02:19 -0800 (PST)
Received: from [192.168.88.30] (ip231-128-192-82.pool-bba.aruba.it. [82.192.128.231])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174452809sm5094446f8f.53.2026.12.04.04.02.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 04:02:19 -0800 (PST)
Message-ID: <9307bd6a-5444-478b-8382-bf53964237c7@redhat.com>
Date: Fri, 4 Dec 2026 13:02:17 +0100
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
Subject: Re: [PATCH net] fsl/fman: Drop device references when
 dpaa_eth_add_device() fails
To: Yige Jiang <yigejiang86@gmail.com>, Madalin Bucur
 <madalin.bucur@nxp.com>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>
Cc: Sean Anderson <sean.anderson@linux.dev>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <rc-b1-20261110-vc-177-85d2478ac4b9@gmail.com>
Content-Language: en-US
From: Paolo Abeni <pabeni@redhat.com>
In-Reply-To: <rc-b1-20261110-vc-177-85d2478ac4b9@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/26/26 10:37, Yige Jiang wrote:
> When dpaa_eth_add_device() fails at the end of mac_probe(), the error
> is returned directly. This skips the _return_dev_arr_put and
> _return_dev_put labels, so the references held on the FMan device and
> on both FMan port devices are never dropped. mac_remove() would drop
> them, but it does not run after a failed probe.
> 
> Jump to _return_dev_arr_put instead, as the init() failure above does.
> The devices are created from the device tree and are not normally
> removed, so the leaked references have no visible effect in practice.
> The MAC state allocated by init() is still not freed on this path, as
> in mac_remove(); that needs a separate change.
> 
> Fixes: 1dec67e0d9fb ("fsl/fman: Fix refcount handling of fman-related devices")
> Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
The same error path has more issues, please address all of them together:

https://netdev-ai.bots.linux.dev/sashiko/#/patchset/rc-b1-20261110-vc-177-85d2478ac4b9@gmail.com

/P
