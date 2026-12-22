Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949231;
	b=aDiMj1gbcRPKHVheiB8l3kihlquaA3mgha8AtAAki/UCqVrErbKqFUN0jIUK3O+XthbU
	 UWv6YkXEURMvwyuQ9c4Tv14PpWE5KGaeFHT091UytE87Z8ArauXQhM0mPjPeu+n/IeR8/
	 1VZzFeLnQFFF41rJtPRebY4lrPWFRq1XkuIQEl6HZ3dvJintwqz/aRu3twjgqJq1PhQUR
	 CPKzp7U+pGWAPxo+cGOJCxCq9BlORQfZwDX5DpaHvx3g9SXGElGL2kILpZVUyXU4koJAC
	 8I+jwqHrbhtexw4dro51S5/EB6b0O0+ou3nKq4OGDCsiSZ0JX6mB/MOCqxOIAjfSZyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949231;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:Message-ID:In-Reply-To:
	 References:MIME-Version:Date:Content-Type:Content-Transfer-Encoding;
	bh=yNdWn5Uzbq1Ooteq9jcSH60MG/GUqVp0KzOMTdLG3dI=;
	b=5euq9zLwIa0NCy/TenSfZiJ/7pI5jzrRAbSMijB4bh4cZD2IFAdBwKRj8hwjTnTTyzPm
	 E1p/K3lhT11aIIdZeBh16HPuv5u8exXluchK5b0uaw/xThw51xEp86CwV0DiDvyQRy+km
	 pscLiI4SQy0qZc2kYu282TBt6yLlSXhhBqcF08R2sXqk6GxWo+j90t3f4F4oYcx99KoAy
	 rV4ACoUxImegD4LwPPDToSPulMTeN56WpgsRRV8XEQFdM0de7tkk5ACLU30GJG1nWu454
	 7Z9HyYxUnRxaqKx0Px77O5aiD8LqCrhHNk0IOhWsqNynRXL7m5dzBlHZV5NggrzFj/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g7YyIfg9;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q9KEbh9k;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 071DF606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 071DF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=g7YyIfg9;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=q9KEbh9k
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797949229;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=yNdWn5Uzbq1Ooteq9jcSH60MG/GUqVp0KzOMTdLG3dI=;
	b=g7YyIfg9FjpOC13q4HwoQh+yUQ1KqlMJzeSYJvgh0CQVC9q/PsteWB8hoU9F3W4CzlEz81
	ZZ29k4pYLIhgYUZrtWZ04hT+F5ZX0qr14dxiYN3MbLNE6pA08q64WVTtNoWQajnp2k5Xbc
	bI8/vRr3zzaEIX51RVhEmuvhgQUOTek=
Received: from mail-wr1-f71.google.com (mail-wr1-f71.google.com
 [209.85.221.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-110-wSdQwUHGNxqMgBLuZRxiwg-1; Tue, 22 Dec 2026 14:20:27 +0000
X-MC-Unique: wSdQwUHGNxqMgBLuZRxiwg-1
X-Mimecast-MFC-AGG-ID: wSdQwUHGNxqMgBLuZRxiwg_1797949226
Received: by mail-wr1-f71.google.com with SMTP id ffacd0b85a97d-4dddb4066baso949510f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:20:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797949226; x=1798554026; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yNdWn5Uzbq1Ooteq9jcSH60MG/GUqVp0KzOMTdLG3dI=;
        b=q9KEbh9kphde7ypxXCrJxaBk3/mX9nXHphdhQxOHzYplBikfLmExwqWzLpw2IBxPz9
         S6BnsbTO4HVfx6iYo/RFDcGPmjGK0K7E1v3Fzl1/WOhbLNHSKXGYj/6q1us0apkqQ7ON
         LS/5rfCobS1omZby3wM4kgy+vEMFgZ3BgRS0I+97yJAOEj7yo85ZQyucP6NpryPyOYX6
         hHu06n8JQUBtL49+rPPYxC4fUi/KMpyg48t9iPk0l4GXXIX63Ko4kgDULbh4o1xlbJ4/
         sdjT4hmTedGcliCb1i2I7zBmXxs3PnlJiEVpn8Zp+chdFeurK8FT/B5QKT2k2ZkOOvm3
         f/Nw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949226; x=1798554026;
        h=content-transfer-encoding:content-type:date:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yNdWn5Uzbq1Ooteq9jcSH60MG/GUqVp0KzOMTdLG3dI=;
        b=HUur4GuTjoKPc0Ey/FuKuT1dzKxOXDYKIFgXlhSTRug9k41qPCu+vfiwqHicDjwTk4
         qbeqvlQgch8gCvZQv36nl8RnrH29ZDqRQgX3+4GaLoc/yxzplvkEZQQLhR+CaNMPDgby
         DL0D4/QMZl7ORBrld/X+cc+7/8s6W/3owoYJ5BoS6lg4ETJydEXQCPcQqZeuzMA6Ev4l
         hMXJXyHcvPIxOi+wcIrq3Uz1kJclPn6aHAepoUE+d0/JKNyWVXiaDTaUf9UXuHM4Kwb/
         Bl0yMz9lVRKQO7apFxKxSBR7A+UcgVXXt5BMhI1+PjjFkDOM3S4ZRbdcDK5WTiF4r863
         5KIw==
X-Forwarded-Encrypted: i=1; AL+hErFXvevRYFrqXhBz0XlbNLFG4fXMfPDxTuzJ2qS0No3P1hjvjKojBc8DN6zz8aNYkWkxI8zv5hWNj5vFCHY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVzCUbYr+upeowF5A28JE+bNAXi+xHFEfAja/vm0EUuihWK+D5
	p7NvZpj7UYdv6Hs3/NTaxgzbVPNdz1DnbXNdbetMvAbfmT4dG1n1Uvu0nlKKDUtiE6ZYu9+So26
	oMYcZLPmqBj53QHCQqfXAnMWntIQvxVrmkx/nwqDP9flX8ZNVgfB5dFhDoXqgPHHC+jnYylzLxQ
	==
X-Gm-Gg: AZFdTZe+8TeDxnPfqKe2UPm6+9ty8NJQf/oewzPVwgYYK+piy3hcxPD46nqMmMRLwSn
	sfy8fF9aOacUGKtpFtOPH4XjOA1d9WOS1EScvuyXfcSyDi1hcg5uCiJk6gSi686bXdD9rmGxVHn
	3MSNvZtk8R285EbYZ3kaSvfGHzN3KL/5eLNILhYm8yLz91z26JRnhGBscj8aX8moJ7U6GqzoJdT
	V2uNEPdJy/AgnZPKDz4Ev2dK8GyAY1etQGm93VM3kuHu5OJ+jRHRhErQ2yWqWY/WRlcj9WTX/L1
	An9WnpbjuUX12/rV12U/VSPJ3KsEUAekaYbLfSetEPxDcMU4YZCAX9zlsAw/BUEgMw6h0vwsvUJ
	68RigGMO+DrTnLXDi06U+azsyjO9UTPM0O8O2h41N3OvcwC1oPGzm14dPOw==
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr41296425e9.0.1797949226420;
        Tue, 22 Dec 2026 06:20:26 -0800 (PST)
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr41295945e9.0.1797949225934;
        Tue, 22 Dec 2026 06:20:25 -0800 (PST)
Received: from [127.0.0.1] ([185.168.96.228])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae4f6307sm306261175e9.13.2026.12.22.06.20.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 06:20:25 -0800 (PST)
From: "Gabriele Monaco" <gmonaco@redhat.com>
To: xyangxi5@gmail.com
Cc: "Steven Rostedt" <rostedt@goodmis.org>, "Nam Cao" <namcao@linutronix.de>, "Wen
 Yang" <wen.yang@linux.dev>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rv: cancel HA timer after RCU grace period in
 da_destroy_storage()
Message-ID: <hylki-4-6pAVnLt1mjzzctmv@redhat.com>
In-Reply-To: <20261222120258.2507193-1-xyangxi5@gmail.com>
References: <20261222102227.2480342-1-xyangxi5@gmail.com>
 <20261222120258.2507193-1-xyangxi5@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 14:20:24 +0000
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Transfer-Encoding: quoted-printable

Hi Yangxi,
On 22 Dec 2026 at 13:02, Yangxi Xiang wrote:

> Thanks for the pointer to [1]. Yes, this is the same issue; I missed
> the in-flight v9 series when checking linux-next. Please drop my=20
> patch.

No worries, it didn't land there yet. It's just getting increasingly=20
complicated to manage disjoint contribution fixing roughly the same=20
things.

> I chained call_rcu() into kfree_rcu() only to avoid calling
> timer_delete_sync() from RCU callback context. FWIW, the comment in=20
> [1]
> also notes that timer_delete_sync() must not be called there, though
> ha_monitor_free_env() still calls ha_cancel_timer_sync().

Yeah that's fair, we need to find a better way. The destruction path is=20
currently a bit sloppy also considering other monitor types.

I now had a closer look at your solution and I understand what you're=20
trying to do. Though it's fairly convoluted, assuming it works without=20
opening new race windows.
Also mind that hooks are not populated for deterministic automata (DA)=20
which share the header, so it isn't ideal to add delays to these too.

The main issue here is how concurrent events can rearm a timer after we=20
thought we cancelled it, so you're repeating the cancellation.
The current reliance on the monitoring flag is also brittle in this=20
context.
There's already an attempt to make this more robust [1], which is=20
adding other extra complexity though (new flags).

I'm pretty much still thinking about how this is going to look like on=20
the long run, but I appreciate suggestions.

Thanks,
Gabriele

[1] -=20
https://lore.kernel.org/lkml/20261201073453.56226-2-gmonaco@redhat.com
