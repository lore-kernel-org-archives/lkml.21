Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797669484;
	b=vhjj96rrQVCh5uuwn+LyNa15UWYNK8XS47XjC6q7ppJM3KGNTl6SfcHL8SrrSk+XV2fj
	 9QA1FrSc6HABi8wNq0q+J0Nwfd+T5rzuL9xLlRA2AzxbTOaKyaTBBhKoxsWs2yN998wyn
	 EapLCflBc+vQFr7pIvbg6Tt+DohUwwrE2SnQqD21avWBvfBj/cJD5rS89D5pvZxmFzFIC
	 lAA1BaOFO5oUhlYVR0jY4O6yfPaMRnGFstOseD4+YgY07h/Wdbw+zck5v9K25WVwApcwC
	 W6ea/5Qz/88rd6XLx6+t1O2ReenAc/YdHv11H1mmPysvxRhzMlaJTvgAeUZLVPnEYzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797669484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=6Sm9Qh4t8oYvm32bM9bvMSMGmcbzb4c5TeSZcs1RXak=;
	b=gr7HSX0R+hcGeoAh3A8nai8uD+ukkPHcOfcsuV+GBLDf9jhw2Vk27veasW8+BXwgoMQM
	 R+y71zcuNGR2qN5zJByBH9LvTrfLqpF0kMqJnF1pbFJVhBACup4ABIf7PqJdTFBDgJDdX
	 eJdypQ4PNF0q0Vy7/P1D5hobkcV+SA47r+kgGD5UIh8kBdtJMWD+RWvJ7LN4RKD/X1QDv
	 k5jWbP0+r3v+PKVSNiUEj906Z9BCGJsUWTDmLVudAMyS7ygYAb8Tt47VgT1dnzJRI2cQE
	 fnxs3kr4FbYSlfSAmzlNOQFvwoymbyIUoTP9CneA1boLc5nB9wukvfYWGYioRIT3deQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Mt/qHdxs";
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8963F606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 08:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8963F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Mt/qHdxs
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc287e4799so27280375e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 00:38:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797669483; x=1798274283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6Sm9Qh4t8oYvm32bM9bvMSMGmcbzb4c5TeSZcs1RXak=;
        b=Mt/qHdxsEGmuDTtfZjbKw3C2rJIGhWagMJoOGcRb3JvbIJ09DEzFBTwNyP7xcHQD4H
         xYDya6mDauN5x7Ye6EaRxObouAWrlrczjEV5tJjrb2NSoHuY0nOoKJ9nSnIbckjyCB7M
         hKa5HEMZMEIZfnJ5CNJ+8wNUL7vqWm0tdSkY8yNEMvSBwfJqh0frygtJf0cRpl8rotlq
         /iRGGt6FLmy3jWDAwfxKK1TbeFNAPS9UAKGNSNmdcukATN4F2lJMB3pXrzNop9Tr84I1
         89sutGvQ+aeFtfCsuUsAc+mXC8Vtf2cK1YydoGZ9kirRSsREFm6K6gND/CK2GPuPCKhW
         apqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797669483; x=1798274283;
        h=content-transfer-encoding:content-disposition:content-type
         :mime-version:references:in-reply-to:message-id:date:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6Sm9Qh4t8oYvm32bM9bvMSMGmcbzb4c5TeSZcs1RXak=;
        b=qqPOC0ZOCqclATO3njSQ0FmoDkeoVL9DPU+SB+AVWvucOT9Z/aI+iUXUSTaj3TnEAf
         RmKfzciinXxWCG3O+PR6k2tnc0ItwPkXnl93zCUQaBNbA0L++9HWX9S+AnsD3EaTMcob
         jlzUj6qP+cJwZ50IZbEOIHdK7ADywqdLnz12aZp7qF/hu18IvrsryCCED6pKRUaSdp6p
         PVwOvWm+YONb290mwBzJqM33/C1+l2izREHXxXPuJ494MJG72uCTuH8JoICgrfATDoiO
         3oAsHyynDUf+qPv6LVVFwo90q9XEY7kUApi02M4I7SGR7Rxwb8/vzykjXgPqbMIQLsMe
         kn+g==
X-Forwarded-Encrypted: i=1; AL+hErEWiRTobg9EvGbHDDojkgSGlX6flgu+baPBjT91eq5T8uRZz5EC3CbYNtmKZ4e/XDXmKLU5fYqDvzqtL3o=@vger.kernel.org
X-Gm-Message-State: AB4q+uFVWCajs5WVFgMhjT9sSWD8BLGFl/WwWtxWfZWBVQfPVivO3dE7
	FNaHXFMmqP4tc4JhiKh3hAF3Vibz8x/zJnH0N7bs4VwwL7/E4gNh7j4f
X-Gm-Gg: AZFdTZfrDZAVAEkSFRupQjnh9eFDmDypROqwCcJAPLpQjHAq7hKefovb8NeCYv+LFVI
	yTFg4yOxs+o+eUPQHk0DiC/CYqO7AVSMumw9dsQznICpGDRiL4lXTPsuFYcZJvv9/kJ6UnjwUu1
	gyfCWQPm8y3KUlKJrOi15HmrrtLNF0m+DbLg0J15FH6InA/u0zctocTGXFp672ZdhoH+vpQK+c4
	iCCEB2/B+/iPB9UtLjmQlVajQAUHJLLKA3mhQFSXhwwF5I2hHNDNNiRFCJsJJafz6AgRcrA16r6
	022iFCbxPI4+w/Y/tgIwEnxY2TNMmWFafrbCjlQX25v7hPclbpY7N/+iWo78dCBReFDcaLIQzVz
	5pzWgQ/vtW2JDy009Z8PfacM43HAEFMEuJkgErNiWCRZRGfYM9DiYbV9AlOocgN/qAKbOsbNQnR
	TCBX13ifDy7kkZhHU0C9npNXXBT9CQDzdR/1JTEWea0/d6TuqDkzpvQ6q58K4pw5gv+WoulrJ+B
	dAgMNXrduwkW/VM51gbW6f+cOq3Zz28ArssqmgsvfCNCQ8PlJYkSmcjfZgTw6Xri903SbjGMkau
	wgvYJHVdC5Wyf8Kcn/sFnDg/X3xJUlEAY2/typAFYeErKhtBCtcR
X-Received: by 2002:a05:600c:4e53:b0:4bd:94ff:c1e3 with SMTP id 5b1f17b1804b1-4bdb28dae42mr13051605e9.32.1797669482661;
        Sat, 19 Dec 2026 00:38:02 -0800 (PST)
Received: from ArchOarora ([95.179.249.152])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm94826405e9.2.2026.12.19.00.37.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 00:38:01 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
	Haneen Mohammed <hamohammed.sa@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Melissa Wen <melissa.srw@gmail.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	jose.exposito89@gmail.com,
	Jonathan Corbet <corbet@lwn.net>,
	Harry Wentland <harry.wentland@amd.com>,
	Lucas De Marchi <demarchi@kernel.org>,
	Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
	Randy Dunlap <rdunlap@infradead.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Miguel Ojeda <ojeda@kernel.org>,
	Nathan Chancellor <nathan@kernel.org>,
	Nick Desaulniers <nick.desaulniers+lkml@gmail.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Kory Maincent <kory.maincent@bootlin.com>,
	sebastian.wick@redhat.com,
	victoria@system76.com,
	thomas.petazzoni@bootlin.com,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	Simona Vetter <simona.vetter@ffwll.ch>,
	llvm@lists.linux.dev,
	=?utf-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito@redhat.com>
Subject: Re: [PATCH v8 00/42] VKMS: Fix ConfigFS and introduce multiple configFS attributes
Date: Sat, 19 Dec 2026 09:37:51 +0100
Message-ID: <ayY-W-aasU11IsyI@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAC0gqY5AUXtXh1SJDoc=E9roeHQbY67o6hFUTotVG=6=rQoBQw@mail.gmail.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com> <CAC0gqY5bBbv3drBRraNSBwOpbm7QT2XR-mOz_O8hOaeFqu7JnQ@mail.gmail.com> <ayYItNsuTvvbVrTa@Oarora> <CAC0gqY5AUXtXh1SJDoc=E9roeHQbY67o6hFUTotVG=6=rQoBQw@mail.gmail.com>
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

Hi Mark, Louis,

On Fri, Dec 18, 2026 at 11:24:42PM -0800, Mark Yacoub wrote:
> Hi Oarora, Louis,
> 
> On Sat, Dec 19, 2026 at 05:47:21 +0100 Oarora Etimis
> <oaroraetimis@gmail.com> wrote:
> > I'd like us to start by laying the foundation for VKMS: separate the
> > ConfigFS lifetime from the drm_device lifetime. The device owns its
> > runtime state, ConfigFS only builds the configuration, and ownership is
> > handed over once at the enable boundary.
> 
> That is a fair point on avoiding two mutable copies of the same fields.
> Having the drm_device be the single owner of runtime state once enabled is
> cleaner.
> 
> Two questions on how you picture that working with VKMS's runtime paths:
> 
> 1. Runtime ConfigFS updates: `connectors/<c>/status` is already upstream
>    ConfigFS ABI while the device is enabled, and live EDID swaps plus
>    dynamic connector hot-add/remove are core use cases for us. If
>    ownership moves to drm_device at enable, would ConfigFS forward those
>    stores directly into the running drm_device (guarded by
>    drm_dev_enter()/drm_dev_exit()) without keeping a duplicate runtime
>    copy, or did you have a different interface in mind?
> 2. Teardown with an open fd: even with one-time handoff at enable,
>    `echo 0 > enabled` or `rmdir` still has to tear down a live device
>    while userspace may hold `/dev/dri/cardN` open. Holding a standard
>    drm_dev_get() reference from ConfigFS and calling drm_dev_unplug() +
>    drm_dev_put() on disable/rmdir handles that overlap cleanly without
>    any custom kref or RCU.
> 
> Does forwarding runtime attrs into a drm_dev_get()-referenced device
> (instead of keeping two copies) match what you had in mind?
> 

I agree with this!

ConfigFS becomes the command interface and the drm_device owns the single copy of runtime state. Runtime stores forward into device-owned state guarded by drm_dev_enter() / drm_dev_exit(). Teardown uses the standard ConfigFS-held drm_dev_get() reference with drm_dev_unplug() + drm_dev_put() on disable/rmdir, so open fds keep the device alive without a custom kref or RCU.

One refinement: the attribute classes are different and cannot share one handler. Construction-time attributes (plane topology, encoder topology, static connector configuration) determine how the device is created and return -EBUSY while enabled, the same pattern the XE configfs attributes use once the driver is bound. Runtime attributes (connector status, EDID, dynamic connector state) describe the device's current state and remain writable while enabled.

How each runtime attribute is locked, when hotplug is sent, and how the existing faux_device/devres teardown maps onto the final drm_dev_put() are open implementation questions for the series; Louis knows the current code best.

> Thanks,
> Mark

Thanks,
Oarora
