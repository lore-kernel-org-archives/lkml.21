Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096031;
	b=LQ6MQ9SKTVySqqwMzVHcRSv68+GHlj6AHT4APbdll88WaiCfgKUnBYv9yTeXB+Hq8Soe
	 tSOE0eJAK6B2Oennh/Xy/k8NCYae1Yd3prPM7sx1NOACG/Y1BriVNlwvg6arbKi0EJR3b
	 MNf0U0ALHg7iN4qKxsRKM0mS4E3tzWjFyatI6z5cEFNcNuoTl6DHqZv5m9yV2BgPfzAU+
	 NYvcXYu8bp2HrQsQatGRoYViPabmnosFqOuacFnaFQdQSN9a61HJPrPkHULl/sKHtBId5
	 f8sZYOvZ8iCsbKgJ14MK35lqkz9G6l7akMfIGQvQXKpuPmRseTRLMjWDl2CsBLKQy7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
	b=l1o2Ny4H4XRQO2avMIf4kkzANxJhqQi7w6qKbk2+3VcKjB16M6Q/IVajNOjUOak6V4RO
	 uG9tv90XYkgsY9td5Lb6oKGtqKVcKAXio/Je/BTbhqDAnvGT0TUXkwaW8hFyv0sKybDD3
	 1oNHd3//VMjF2UeRaqtyaG4I9mXvz1MI36pOHIncRCZopk2gemXaAkzMxRKHWm5jZnxTG
	 Q/lZXL4B/0MmLK0kVykumRBf4BQ4YJPTBKT/XhdJ2H721OFGqHMq43BbAvu7/7D8eh+G8
	 qQfi/+8prpR4BEyuNh/aymsBdJ3ntvZO/C8Lne903BfA2jLANE3clw1rkGV01q6pq1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=LxPDYCsk;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C3C9606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 17:20:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C3C9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=LxPDYCsk
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc36889656so3251335e9.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 09:20:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797096029; x=1797700829; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=LxPDYCskX0FWdZYIYrXi8gJDzMpjf5m4uuTiyb42d00exvTnAwvAXYeozHP+fk8Y9k
         DvhRGRifoiZqt3hfyZXPy7owGTiw5SfjuyaK+qmrwNWWKPtP/NNqvJIfW0PcnbHIFNX7
         VijL1GfYynUTFls2DwXOTGj2Z+p3HVRSOYzW8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797096029; x=1797700829;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f+UcsNuMg4Yueaqy8xslzDAXYJR5HIy/+gngqmLcoZw=;
        b=ik80d4KJcVfyKctlTlAmyqEgOUSSrdu0SdLwcbrJldKCqcie7BNUyfqFJSEGase/5u
         vamayEUa9cx0Cz5ozbZ0VC8vDffunR5+AMgc+ASHpRE1POrsFKV9o77jnzMqkqfRjw5W
         9xms2/itt+CKkmlWoH8dLp0W9sxFWaTaUI8Uv4jE/g2Dtf1Nh4I3m+JrEmh6nRmgc2Qs
         NVOl4NV7UrmuHIHbfSYfMK3Tpn7YRnVkITBtcsC2aLYIvZi8fxMag3TVhw8h4cjeH5rw
         SsxF3afs2/zKZyswNuEMxBgTWLbTebw/DYCckCzR4c5+ppDkkEwaz5ksw2vXSfF5lpg7
         RCRg==
X-Forwarded-Encrypted: i=1; AL+hErFO5qmd6crahSKjjzw+Gi2PC5ahC+vxWBuWm0Xhp0NDrp6LU58LDncsgu6IVnFBoxfV4PAR/OilapZIlI0=@vger.kernel.org
X-Gm-Message-State: APuU4Z/roneEn50VQkmYG1cmH6xA9WLwPDXSvIDk5/BzxpygKIg6Fgwq
	+HLgt3xD4UtrlHlqJEPnZTdxhLK+a/TGk7y2VxR8HqiIS87l2oxJXj9qX2jUEDZTttVR9+uM2Oe
	6zy7S3+WqsomH
X-Gm-Gg: AZFdTZe+Pf7Fx7tsnJ/Fl7EXEn4C4rv4Wce6sj2IiCwu+WxbUOfVlJApqGwjD78YBpy
	JgDY/iqu0+rtGTqqa5n9aQpxfD/bvofP/nz019QujIONoRJctdIrW78NRJ0zLBL7zrjCmEaLvOz
	pZcx786CBB+kYhlHbWGHOu9V3/9og9pK9yplGBvI+T7xBkpYGOnNvKaoLmD+ZN53EFlB14Nh+/c
	0rmhTMjenxjWB9TH0O/Hej1T4OW5tXZ+2d+90oYgcV6oo8Qjaic5LJoRcC7WGt+gJ1o4YRSeCsf
	yeyXycY+NBh1ojc0dxpQCeKsjDSxNKTyp3zfPlCVrw/+5F1e4di5yCdKhVnVlpd9c5XNPSBz9+Y
	IEGLwaGeRrQa4fFFjQaG7DdUMmccmAF6GYNYCXt6QXgLMZuNY3Y7rVYgyNXvJQh5dj9u4yk+aDX
	NycbIpMFMCHNMYyX3XabM9o+Ajjawu7AZReZq7nOI9HvMUtCcrRk/5sdpDQ3Hs8d80xf2H8BLLh
	wse0SO7i7xME4ACG0T2X+PLlkA0Y2W/sXQcU+5IrHB1+TuRe2eG1K4XTQMXCQ/yiQf0kZJllL1y
	3k6UapLgpmZ7mVm3j1YP+JCMD5qC+GVqDKupebhBbDN+wewZ1qtQ3Xvt5h+iBIhRjmK6kerVP20
	+Z36s9G/3/TXGCybYI8POfI3sWUteScxyj4E5nZN9zyXYSsgUqfLTDz35tTT3kG2BYBJ/5wdZJQ
	oLHAmLy/2HkdmdNGW4vlyzNXeT7B8/wGaFgUrtVnPaZpSGuTgYro3lLEno
X-Received: by 2002:a05:600c:620c:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bc368bd1b1mr25723735e9.22.1797096028946;
        Sat, 12 Dec 2026 09:20:28 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a469c03sm204752645e9.5.2026.12.12.09.20.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:20:28 -0800 (PST)
Date: Sat, 12 Dec 2026 18:20:26 +0100
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: rppt@kernel.org, linux-mm@kvack.org, linux-kernel@vger.kernel.org,
 kexec@lists.infradead.org, pratyush@kernel.org, liveupdate@lists.linux.dev
Subject: Re: [PATCH] MAINTAINERS: update mailing list for live update
In-Reply-To: <20261211042352.276765-1-tatashin@kernel.org>
References: <20261211042352.276765-1-tatashin@kernel.org>
Message-ID: <ax2CWh_p9ugz4IlA@chrisdown.name>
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Reviewed-by: Chris Down <chris@chrisdown.name>
