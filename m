Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796085629;
	b=Wnao9s1zO+fv3P7cUgFTGDZW5mSIIfpybjjFzSwe1tHLAqJ4WXeOYuM6JMi7D313AK93
	 gMuwJ71ZURv1AnLbqB5gxDGmtRW/VHOwwMUNjOq/DyfXBxadB815+YbzDpXmGVDFX4xCi
	 p0c2rkfaSU/CdGtqqDHtImGuKghNxL1KCGQirH+WCM/5HnOPI2tcbZf6L3PV9Z4n4ah0X
	 RgGYDFwQojsdJnb4c4IIFGlOjqo8g5Ux1d/uYe4yVMjCN6zSpaj13wXUHXDt4V4vZ6nMl
	 8tfBdhIFnbQjQ1EIRZdLMOGteoVG6g3EYbet7MfU6cW3XeqnoLEjSuv039cKalNfbWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796085629;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=u8ITY9R9DrZoQXfSWAAOLcKLSL7OVwv08+JNOOvlFHU=;
	b=CU0wYuCrmsrjSJZlS07PJWBVSeAG8FGt9MG15P2CmdwDVKpNhY3VusKF44NcN0aKklEt
	 VRo67E5zl9t1BXb6wONJDvO8y1tC/aFziyl/GkrpiYiFNvJRKfXRnTc0e7XYSNFP9p2mu
	 83eX1p2D3Pn+vtVcf6RMIpTGJSLPvy07pc5eyYWcp/VAbEJ0Yfqz74PTN9HJElTShOw1g
	 OJ+mP5b7uq0DSFkGB1rw0ZoU2uukdzTH7zNRqiKCgYq65RcpCQGnKZ2BADTxptV1n04HA
	 sNSC5ZnPOFMUvA0H1EBW6SZMURS8oMufG/VXYPmOE0giuA/LKc6Z4GBff3r9mFGA2Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=osandov.com;
	spf=none smtp.mailfrom=osandov.com;
	dkim=pass header.d=osandov-com.20260707.gappssmtp.com header.i=@osandov-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ESct79Si;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09548606A320
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 00:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09548606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=osandov.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=osandov.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osandov-com.20260707.gappssmtp.com header.i=@osandov-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=ESct79Si
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cc785ed8aacso621723a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 16:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=osandov-com.20260707.gappssmtp.com; s=20260707; t=1796085628; x=1796690428; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=u8ITY9R9DrZoQXfSWAAOLcKLSL7OVwv08+JNOOvlFHU=;
        b=ESct79SiWgn4+xvGec05GlF7EhJrUAB+8CNyeH1gk1XYFHaxEbeSMGk/v6pKh59LC3
         G0Ld66J3U/ZF1KBHHq1AKKCF2ilwsTUZOaJTPSFkDyYWpuJst6aksmsvvQMC+fTNrVcf
         UiaUaU88LuRUmL9sr23vQrAS+l1+0qxErJVU2RBR+Yxlfo3PJcNbkr6y3YTAnTl9FLXw
         A9mivTp+Au6GJzQXZkYWtF6Ivmj2bihBRAmmNLFqPcvnkK7L9CwlJ1WK6NeAoNmbYSgD
         T9C8xTEeWWlGEN8oS74k+36CQvbZPQuIWLePCgO+Gn7JK3VHXQVYAgFKI7WH3ecbrhZ2
         w0Ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796085628; x=1796690428;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u8ITY9R9DrZoQXfSWAAOLcKLSL7OVwv08+JNOOvlFHU=;
        b=BJPksagm+/leTdPRd8aJM27OMbpN+X58wRX0+L+F0B3U9Qy+AiwV1BNnJqEuV6m2pb
         sQCpEVVBQ7EHWYXH5TnDVGEt6QYSGo5RZEtgI6V69EV+z4X+p9Kg/x0bFYjVBRyM/t7i
         ZG1+axSnNJsDVZAzrtN0R+KRR34/uxB7Xb7PZuaam08h0THYrusFQQuxFTGKjcN4qgqs
         9UqYmA9gpw5A7nS25yV33GOzoh1yCPW0TSy9Dg2nfDTpvOdY6iYINmtqoE9ciqiMIDpK
         gmBlyk1/YzXV3T5rpa5kUm/v4wqBy2rZ86jr/EMvJZBI6/BWM0IfaQn2vDeyFWlL32mF
         O3CQ==
X-Forwarded-Encrypted: i=1; AL+hErGtj5n4BXkRYiLbOFHSbMTAO6A6faUaUhnK/mBTJ/MBeZH/mNVm8+JdMHXoYlvroZJnBHR7pb4K0sxYE9g=@vger.kernel.org
X-Gm-Message-State: APuU4Z9T+rn0ugIv/LI0TI+EN8dHM1Y6c5TebYICtWqLb9cNBNhRrhph
	BB46da0/X/f/Y93XA3MAAHjWeu3J8wlkRkPtQwBkUEmZdIKbuZ0d9GcrQS7hgbxb5yU=
X-Gm-Gg: AZFdTZen5X8eWrpf0FlyNPss5G8kTPICWfn5AyPo7+lMaUN23NqGFnrr1BU8pYXihlr
	IZSfJ6Kx9XmtNf3lL89ahs611vMy8Kr8Kyx4fyKBDfMPhtGsTf5PLXg9ubfntqCRqlFX2SWRtlJ
	d2CEbZj8SY1eczbx2/Ry9y2yhb5ZRLREXOg8P2GkuFlQjpwkMwWGdf6s8BEjGpo5BEYm81gjs4u
	AdK6V0fmuHQ57w2fdSjv4lIHbnAHnP0lwZWEJmR6V6zQfvP/cretXJKTbe1LGgrVvjWMO5qDCSH
	svHkFK56uOo4mMTd/W201a3tRSqojsTbz2qdtcIuyQNzHUytzbqbBFx0TgnxmZqUo0C3NeLd2lT
	DvEEvBuAZx8rD0MpEkOwtQU2JaR0uVxpQEMgPmX7VrPIrtXGXo36vgEVqtNv3iLJIE9DMcen6zn
	5FxNbiR3QubwFUFGdpMI0ezpFyDGgVKzJI7PmK+Duyg4VkzMzwJGkN8IFj9j7bW9D403Luht/ea
	mSBMyQLmiKFg9qyu9j/oVRNTV14BBMGXg1T1cbCJFbFqk9w/YDPdpZ20tb0xFVjXHFP38gqUQ8L
	tJK151+A735BvnMEvZm15NHJYZI/jWyCpIbLazxSY6vyKCmoiMXUZCooVuxU9dSBG0P9girgmWe
	qYPJyW0BSOcV6+iL/IDA0D/bR58FT2fkRfuSmOZ6qLFLn6cs=
X-Received: by 2002:a17:90b:39a7:b0:3b3:cb03:8740 with SMTP id 98e67ed59e1d1-3b41c96302emr57274483a91.5.1796085628201;
        Mon, 30 Nov 2026 16:40:28 -0800 (PST)
Received: from os-N5J97HY9XQ.tail2dda0.ts.net ([208.184.142.138])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b776a14sm25587432a91.2.2026.11.30.16.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 16:40:27 -0800 (PST)
Date: Mon, 30 Nov 2026 16:40:25 -0800
From: Omar Sandoval <osandov@osandov.com>
To: Aveline Noir <jm5905938@gmail.com>
Cc: vbabka@kernel.org, muchun.song@linux.dev, ackerleytng@google.com,
	akpm@linux-foundation.org, david@kernel.org,
	enderaoelyther@gmail.com, joshua.hahnjy@gmail.com,
	kmehltretter@gmail.com, liam@infradead.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org, mhocko@suse.com,
	osalvador@suse.de, rppt@kernel.org, usama.arif@linux.dev,
	zhoujinmeng@bytedance.com, ye.liu@linux.dev,
	linux-debuggers@vger.kernel.org
Subject: Re: [PATCH] tools/mm: add a drgn script to show HugeTLB reservations
Message-ID: <aw4XeQOYZ-7iz2uG@os-N5J97HY9XQ.tail2dda0.ts.net>
References: <20261126-hugetlb-resv-drgn-v1-1-345a6ee7c08c@gmail.com>
 <FDAF27F6-A5D1-4911-BB86-6645272E2BD3@linux.dev>
 <179578806997.38.3754686117717776990.b4-reply@b4>
 <43b57ca6-cffe-4fc8-9622-c3e3645d2976@kernel.org>
 <CANOyQmF=a=iPi65witUpcEtSMtVQ4g-0g5NeS2aa755c4gKC3A@mail.gmail.com>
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
In-Reply-To: <CANOyQmF=a=iPi65witUpcEtSMtVQ4g-0g5NeS2aa755c4gKC3A@mail.gmail.com>

On Fri, Nov 27, 2026 at 08:14:19PM -0800, Aveline Noir wrote:
> Hi Vlastimil,
> 
> > and automatically detecting which scheme applies (not from version, but from
> > what fields exist or not in the relevant structs, etc). Like e.g. the crash
> > tool does.
> 
> LGTM! I'll work on that :)
> 
> > IMHO it's better if the support is part of drgn itself and can be adjusted
> > with kernel changes while still supporting older kernels at the same time,
> > [...]
> > the user, who doesn't need to fish for the right kernel version's scripts.
> > Which may anyway become out of sync because nobody notices, and are only
> > fixed in a later version.
> 
> Regarding placement, this ties into the discussion you, Omar, and Ye had
> back in July:
> 
> https://lore.kernel.org/all/20260715-b4-objext_split-v1-0-9a49c4ccf4c3@kernel.org/T/
> 
> For tools closely tied to subsystem internals and accounting logic, I
> think there is still value in keeping them in-tree alongside the kernel
> implementation, as it can make tracking relevant changes and maintaining
> the tools easier.

To be fair, just about everything in drgn is closely tied to subsystem
internals, so I don't think that has much weight on where a script
should go, and that wasn't my point in
https://lore.kernel.org/r/aACaf4_molKromnT@telecaster.

To phrase my preferred guidelines from that message differently:

1. How reusable is it?
   a. Very generic -> drgn helper
   b. Specific but generally useful -> drgn tool or contrib directory
   c. Very specific to a handful of developers of a specific subsystem
      -> kernel tree
2. Who will test and maintain it for kernel changes?
   a. Kernel developer -> kernel tree
   b. Author will support all kernel versions and write unit tests ->
      drgn can take it and maintain it from there
   c. Nobody -> either drgn contrib directory or kernel tree, doesn't
      really matter. The former is usually easier

Thanks,
Omar
