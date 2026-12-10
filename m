Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911389;
	b=h3Hhc9rCnPCh0BqyGK//hZ3VIF1G4SbGR9FQAg+W0tN77OoBL04SlnLg+8ex8fhyvnrI
	 A1Aqntzn8jt4fOP01jJcDbrikcy0j6WF/KRXpio/je6gVTQhsqNp14jldsQCH25xMb/I8
	 dJN04NeAtArMcJ0RzAuP5/AhiUEF10crBa6IQZDasYpF2tLTkkLd3hUzCwkgn8/M+R86C
	 m9n6jJ0XRtkavvCmv0/cntqmGWIG1lduC7OK7HvSZXYx+OwnwrQlXRixWC1e1eJzyQgaF
	 WSx02ZwdNpUu4bgpTBPnRgpkb59tNnRfI375YWO4WyklnN22VwhMozwT/AvO3pa4v6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/T6L6PAmrdOKv4MHr/01qs2pasSCw0raU+CVQp8K5XA=;
	b=VnG9u4imgx2SPzA0gETZBvvFcq7bX+ubjSS7HW6ywgDw47OXImOfLSOArzFq56+yXKR6
	 Bezd+j6dEgVYh6ympIhvokaQjte8m0YeCLBQ1brRc9EFbS1aM//xoV+5WnNR4Fb9fJqyR
	 tTzoMBn9C/BRvqlQpcTT+vLiboE8z3GXwoeiryY1ysl64p/0ZGsOkB8taYWtLnehPdntO
	 7AgYoy5U6WkM2OvyKmBDVTeM/lx13vRpIzTsS4btufYH0TGvvVn92YHdumPo+rRtiAX5e
	 WUNqYun7oyNL1OvrKk+HqyP5fU88ZRWozRLYj1p86CgDKpWWn3d0XNBgphG/qgSkhKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=JvK4k1kl;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABD04606A325
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 14:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABD04606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=JvK4k1kl
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1e2f1123so7682585e9.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 06:03:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796911387; x=1797516187; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/T6L6PAmrdOKv4MHr/01qs2pasSCw0raU+CVQp8K5XA=;
        b=JvK4k1klqPGZJurxjsuIr1X4DVYXfx/gKqdpyydTnkK0Uv26KhjYc/DpCbmxzktJ3y
         FIKUMq6TGzY0L9NbYSDkxvOj1YMozlnZ+Ul8xnbIt1U9GJim9vg8plyBRkr0KSYmiMLs
         8eaw4kTWqWm55dgJBIP1wymS+894ZGiNbeMSdpBWDZHLlJMjn/NifU9Vqbc3zJbIxWRm
         Ri2EqJGp9QyTYERd0Sn+He0irsK2On0ZkRmTkQdKHquBpI7dh+SkEySeUKeHJSUjLC4R
         3otNON6asbfz3Vd5dtUXdGTf/9+2R02m7brDVDnT5yCJH1fO51zmZ32aYm+Z0eLy0aWR
         zb9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796911387; x=1797516187;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/T6L6PAmrdOKv4MHr/01qs2pasSCw0raU+CVQp8K5XA=;
        b=wB2j9LB6TFP9no7uJJYJiQp+xCtZePijIzxs7IKo0tFLM6Rf5Q2keknebxApu9bE9Q
         3YxpRk3THlVCKvmE1FtSb51lmEWzHZODAkOeR5/MsGaSdB0JCcTnRT4he3KdWhYzCa5h
         q/1aV7r2sSUHiugZWXe3bNzNKbtzV0KVTqpGY3dNetc9W7QZ0JP3IqSaWE4UEyuWCzk6
         UgLMFT3aygqKywV0+J9OfuYSpM+wUyXlj9VY8l4VjPc7v90LwlDzJ4tV4rDNMpPse6us
         O606GN7OLqQX2u0v2M1CRCghWBXuhCF856p3uK/u+Dpb7Wvr608Huk78VqgcqwNaUrCV
         L2GQ==
X-Forwarded-Encrypted: i=1; AL+hErGPS+6OqaJzfxXbc7G5jLbuUTLEYLfAfKdNHjhX/QT63Hxw2V7vxO7w9Ed8g3/NhZ5c6CtSWlPs2Q/PRkI=@vger.kernel.org
X-Gm-Message-State: APuU4Z+PXQG8NcULdn7yXLMhR5P02swopqFg7A6SXKiQ2sh16v4fDJRw
	oLMWaaaxTgY1SPKBOmBZuF7lMiskuH6f9OF2QcAiPB10grSiv8RRfAOeeTq/wf+3JSc=
X-Gm-Gg: AZFdTZeeukPSitqgJ7rTqYiM/6uS8ynnKANHBVDCAgkKrmuhtZnpgISJqkjw/JSaoai
	M42hxJVU5tl3NEEj/5Tr9nHL8KHQuih0gnsO5oOQAbdBZdS/95N1GkkfAfzdgvDCqyE7McTPC8a
	4oVoW32TZh8gsRQoRVWHihCICXCt+HDcc+3tfugZ8kAivanyyb9TTZ3fYqwmIDRehAxnhvrqMhT
	tnlTlh5lB6EhTABlgpQlNSOYhiFRpve/7UKsLKXevZtKwdMDfeqW76H/6E7LZSFGdgCEl99EZEs
	zNigNJYAi9C4XWkKuZAWD6OsmLoZZZQWJQgkAGmOpmg+DmLEJuY5b74sGPygx0F2WR3R5UEXvvF
	TjReQwNWo5GvoxtCPRjtH1MSzGzvvqXu5ak4ichoq/SdqqdvX6UrkvKGP9ovQwz8cKw/4CrCbbb
	46S+JlyOS9FtJuYCsyuPJpPuenPZYFun4yKakcQa2yxV/8KgclR2oUNGVay8rWpe6E7Ipp/fRkT
	zAEccaNzDpZ64bwul6rrxEnoeU3PyRxOmza1v+78JgmmHK1BMyjqC+iyArIx/tEs7zheAVLnAgs
	pJYcsHm1Hv3YJKjx2V6kOg9040wCI9lrzMEfcHppybwC76Jc
X-Received: by 2002:a05:600c:5486:b0:4a2:1050:aff with SMTP id 5b1f17b1804b1-4bc0ed0cd3amr109561295e9.6.1796911387015;
        Thu, 10 Dec 2026 06:03:07 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:ebe::178:127])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be5af2sm10730402f8f.18.2026.12.10.06.03.05
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 06:03:06 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: syzbot <syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com>
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	linux-kernel@vger.kernel.org,
	netdev@vger.kernel.org,
	pabeni@redhat.com,
	syzkaller-bugs@googlegroups.com,
	Naman Gulati <namangulati@google.com>,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev
Subject: Re: [syzbot] [net?] general protection fault in napi_disable
Date: Thu, 10 Dec 2026 14:03:03 +0000
Message-ID: <20261210140303.90833-1-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <6b19f674.032c4f57.1554a0.0007.GAE@google.com>
References: <6b19f674.032c4f57.1554a0.0007.GAE@google.com>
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
Content-Transfer-Encoding: 8bit

Hi,

On Wed, Dec 09, 2026 at 04:46:44PM -0800, syzbot wrote:
> The issue was bisected by AI to candidate commits (most relevant first):
>
> commit 774a5a756d204000fb574f6b3c6064cad8ad787c
> Author: Tianyi Gao <tianyi@cloudflare.com>
> Date:   Sun Nov 15 19:35:27 2026 +0000
>
>     veth: refactor NAPI enable paths

774a5a756d20 turned a hang in napi_disable() into this oops. I will
review Naman Gulati's fix [1] now. With GRO on, veth_disable_xdp() has
another problem: an XDP program that is still running can see a NULL
rxq->dev. I will post a fix for that too [2][3].

[1] https://lore.kernel.org/all/20261210010619.2951903-1-namangulati@google.com/
[2] https://lore.kernel.org/all/sashiko-outbox-206173@kernel.org/
[3] https://lore.kernel.org/all/20260917185814.0f944e78@kernel.org/
