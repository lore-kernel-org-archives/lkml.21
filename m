Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797243605;
	b=WRS6i/dXs3I1GwYiqco+eoFJeV9vq3YsE8gycAgKWWsg6+Lbcq+VOyIPIDhNC2LTW6Ya
	 Z2vTXJYuBdnKZNb7ge8x83nP1cUWm2PQG4x2b5iggMuXs4JYI7Ypjv4GwFWUoESAEXHL+
	 76ajhWQqhEdMAEmMwx59rlYjAhn1dJdjtdfNrSFcsHX3H6XmkVQvcmp2R6JIH1stY/YJ1
	 /mp95dczcka/4atfEI2aIQ8Stdw4qQloGheCG7wfLGgG4LgCoEu6aif0i3wjDOor3Co2k
	 7ON96ReZrxPLJSuhk2QMj+glywL+1eGiz6HgbJYPwrCVRyDmqdFgwGM0TEtm5c7W4Rg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243605;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=OxYuFjD1CDTxtbmu0FDpk6GvX/Axux2p2ixphcQhws8=;
	b=R1bfh2AejwLeOnpbm5cX1vBrXVq5hiaycp+WJNIrghSF5fV9Ld9VgrDMmWXxSeEjYeO0
	 KRLdS6gr8zYAqjjPKErEe2H1oCnYEgCfFUy14vn3TneaO+XkmRlTKM8iu3jePm57fHe9h
	 KVY2vAc/vUtXif0dGGVHXxOobsMTXrcCmDyTWN3pp8UhhaRW2ieF7r0dfkdKuBGkx2jnp
	 9/pbTKYdEqeYBKGwLz1CLVATqePnp3PTyqTa5nUhAZD2xtJVr++4r7s5FJVdKrmjnvgdP
	 iPLJO/QXVpno9VkDe2Vi5b91WFY3SWdYUJI/yj+8u+0yRuU8ywYeEy3/daRZb27CjyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqwBwhf+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6863606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:20:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6863606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dqwBwhf+
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-53639b8903bso32853771cf.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:20:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797243604; cv=none;
        d=google.com; s=arc-20260327;
        b=RviTxVnNOg/fqcNlQOdjSKd3Kud0lt0Tzjw6cYoW7whjl20cJIt+TQWXwcz6HX4QJ6
         cYvVYp3usA4AkaGxnDwkWKXmIUNWbNs4D5yUa6BO9Xk2VDM4KvQtrcUwD0pbKbDv2aJi
         Ha1fItYTqwkRNc/det1OB0OhkfkFVK7L3wnGYgozeFGxzgRJEp5x27DMBW+nYiFFh41o
         qr6uTGof9E1Z7B4rv5CAsD+Yjr2EWzlwHdMn1JXGvdjtSSplRwEeVSmK6G2tm/Wqe+BS
         JXhaVqizr9lguIbdFdHWwDmGW4Z2s3fEXBcuaPY+UxPiVveB3//vKe951cScxk2zfLsG
         nczQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=OxYuFjD1CDTxtbmu0FDpk6GvX/Axux2p2ixphcQhws8=;
        fh=IncqbudQXdVCqMnpBWI4tOTlUTkBbJj7BpB65ike38M=;
        b=alCVL8Q3IaMnWy+e2PIr0si1ffTsTc21lhTRded66opXbOmj2lxu5u+Bff5YJRs0zn
         nSZEc7kzd2SK4R0t3mV4Si9IsKfUEyfU9CwnLPfwH1qcYDs+A47sQLvU4Os5aQZmWXvm
         IUScODTq7uBhW3+krqY5QFFAmB13nsw5/0b5KoxW/d2MQSq0ufn6hnJPu9FQPDQD2udn
         eSvlNIdyLw8bPIBi3WQsPpACc4QKRzuJ75BQ+C4DML7JONewqQd3uWYNeqsPPf3syaN4
         JQjs82/lO1NSUeB/xHPTMylGkpbJzJBnJOAMGAV4gBkie60qRYtuHgXV0KnWBW99Lqf2
         PFCg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243604; x=1797848404; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OxYuFjD1CDTxtbmu0FDpk6GvX/Axux2p2ixphcQhws8=;
        b=dqwBwhf+3NB/uprTNz06to9jU7A6AaR8N0SKziwnyx8+YtxXZGASvkSH3vGEUs3hb/
         rEpji2YEyD/YWhnp31F94w6dxA0FEoB7tphbYsFMuIRzN42PKECipuYdfn+qOydiEdKG
         21nyiyXWmsSLeua/+VuWu/MAXMUFnA4poGzz0WIDVuLXUOBx8Hidztv54u0nuqkg6ipP
         g41aoDG/C9/w5Fb1dW8VWUXDak5r9sGKGH0cZPqw3cy6gipjaZ9xi5OPr9i9YN5z0tV3
         g/duFNg0BmElH6KxdJvaYD2+LrG/f7HUgJczmDZaEJMUPA5JLph+K3yqlD9P9rpAiemL
         VFww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243604; x=1797848404;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OxYuFjD1CDTxtbmu0FDpk6GvX/Axux2p2ixphcQhws8=;
        b=MYX9IGZyUjzSBONgkqRogr9fBXrlGO0/CFcn3wgI33mIbDwoUEfPMpzsN2O6S+9php
         lEl6najo03zYaMIFzpzaAaK60DT8sd/aJEZ57nHvvm4SLJB4xOF47rVaOd286xSjx6nf
         PZbse7yGn7awNaoYiU8/mHwR/7t16+Ih2RXWdTHTyzGaaEm5LQrSn+tsP1TiQ16Ma7CS
         KVfHZxAE4+KLHupbG8KtgLUMblzT1itn77geTBlOPVn7kwLEABbXOk5XDzlIKjV3qzBc
         Iz6k33q8KBbPOkqtSRTc3GLmZfbhHHFECn4ltAY8mf2tQ9rz8ErGsJxZSv15gZb90JQA
         HzXw==
X-Forwarded-Encrypted: i=1; AL+hErGFL9T8aDmESAqvDm64mvVeNEiQYF7tQvmFAz5oC09+MIF6AAGhPwmow5YACJxf5gWTTMsOcyZG5egPv44=@vger.kernel.org
X-Gm-Message-State: APuU4Z9VCCtCy1GXvcW2fTlwMRC3sgTtTreIZ9KcI2tT4m6j39anTJE/
	SBOupVeIiuixUi4b2zq/Nb09OCgyyoiiWYRfN1MdmfqYTEPj10bXmS6A1sU8jzFbzR6xRAV1ZJK
	t1p6bA3PvZkaVIwXnxfuh5ABD7VMQMsOWglD8vEppNg==
X-Gm-Gg: AZFdTZcMcc0HqaRBgaLpXq4J+jNPL/BxRtVF1dzGoi4/RhWLXqTp8wKQ8CzirCHQYIR
	AbGvxcMefKWR0f6EOGOOc+h7Rie6YUIhd9EtDm43KvkHWFKx5vBOOp4r9Qh9zfau5FjN7E3ZoyQ
	jqKjdS/l6eifwUdLe7PTrxVZ2eGGnL4J3egyDHKeJiV5ChAC7/UAR82L/oT4RC6eVV3+ksTU7NY
	3EoM0G+anDAZ0Stk6695oLNMGfyz1s/eDSfpkSVLciFiWFMP9eZhREdb/YLNnJ55oSHtMDvNPv+
	CD6h4vV6LQ5Xcaljt4BkpalUcP56LsN5Q//V+9+lnirNT2sXkPixeEQlgSfALEVSxH/ouIg1jAo
	WfVl1ITTvuKOV3ga34J1hjiuM9mdDlJSVEtmRKfm2RS34/GC0n00x3v91W5TmOJVoOdvjQskL+u
	EOgz0+P0Qxo4oU8VKheov96OhiEOIGJ1agmH+C2dA0U20mNl2JmWuKoaJJ5QhXY7N+Ord2C/n8G
	fe4B9stnnFz12PwYDPetQ==
X-Received: by 2002:ac8:6110:0:b0:536:68ca:af40 with SMTP id
 d75a77b69052e-55ea6b7be1emr127144771cf.36.1797243603543; Mon, 14 Dec 2026
 02:20:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211163351.63686-1-ms1qaz@gmail.com> <20261211163351.63686-3-ms1qaz@gmail.com>
 <20261214105409.60cc0af2.michal.pecio@gmail.com>
In-Reply-To: <20261214105409.60cc0af2.michal.pecio@gmail.com>
From: Mateusz Sikora <ms1qaz@gmail.com>
Date: Mon, 14 Dec 2026 11:19:52 +0100
X-Gm-Features: Aa3M54oY3davq3Be4sIsg8LQW984C011gaV7VXvcoaxx-02t_U2gw6MkeLO_Uak
Message-ID: <CAJVRaEV82EAg_=aTBWv1r9g3wTzxB-wWpRfj9BMv8oNPA67CCg@mail.gmail.com>
Subject: Re: [PATCH v4 2/6] USB: core: add helpers to kill and poison several
 urbs at once
To: Michal Pecio <michal.pecio@gmail.com>
Cc: Johan Hovold <johan@kernel.org>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Oliver Neukum <oneukum@suse.com>, Alan Stern <stern@rowland.harvard.edu>, linux-usb@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 14, 2026 at 10:54:09AM +0100, Michal Pecio wrote:
> I would say: so that all unlinks can be handled together efficiently.

Thanks, I'll use that, and "host controller driver" above, in the
next version.

> That's behavior change for every caller you are about to add.
> Is it correct? Is it necessary? It it a bugfix?

It is not a fix for anything I have seen. Alan asked for it in v3 [1],
as a urb unlinked first could otherwise be cancelled while a later one
still receives data. As you say, that only holds if the urbs were
submitted in array order, which for these drivers is the case right
after open or unthrottle and not in general; Alan agreed to the
kernel-doc saying so [2]. The loops this replaces went from the first
urb to the last, and ch341 cannot see a difference either way, as each
of its urbs is one packet.

I'm fine with either order. Alan, would you rather keep it reversed or
go back to array order?

> These checks seem redundant; usb_hcd_unlink_urb() performs them.

usb_hcd_unlink_urb() dereferences the urb without a NULL check, and
entries may be NULL here. The dev and ep checks are copied from
usb_kill_urb(); I can reduce it to a NULL check.

[1] https://lore.kernel.org/all/981d4d69-7636-48d7-818e-3968f17fe290@rowland.harvard.edu/
[2] https://lore.kernel.org/all/ca31fc3d-db0e-4fc7-a9a6-674e33ac7d56@rowland.harvard.edu/

Mateusz
