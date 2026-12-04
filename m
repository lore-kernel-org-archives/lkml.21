Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383134;
	b=XBVxPREpC9BjVS/5SZXjtPwbQ0+fnA90BDCkXdJoQlt1FAYL5tGl0bj0kOBVoqlFBFVZ
	 i5xPk+q8CUJ0v4WyYxgXoamqNVUwU2Ljlsjz/JPOnQNzzJufHjLCzCutYxvo+I0IEE1C6
	 g38zMB3YOjBdpcVs77X07/e9oDgrSsGt2gAiSBIvddeq4zXwp48aqZoD+5Tm0VfCR3a41
	 QrgJOaRFf3ZNtbKH3KKO0jT/k1l/RTM6PEnydZpYZ30vzhn/dYfzCkd1mo165Zhvek33f
	 bVX5uD4u/QxUkHdvKIfkbYdClLaErgOei2nRhY9DxIarjBjGbgNVYj0DI27xsvgi/Vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Content-Type:Date:
	 Message-ID;
	bh=HBJZ3DdGPcKv9/z1O8mIL0HCYR3h5+tb6UhdzOkpuSs=;
	b=LeC5gY9E+GELUSrU38JB1u0IkbPIUeshjb0h6z1ML7G3NiJbpObl9K4P5aSJcRdY8AdY
	 fWxHlHNfpNPiAoVEV2V4tpqP8xbe4BruW54zChZ49QJU0Wo+roEBsd6G7pI3j1XlwCBu+
	 FIa2dULRtmDIqKD3iJY+3sfSAEMy6O4oJVQJTNlv4R/JNxzrxue8TG3L5XhytZOi0ohma
	 jzLwtdpP8OqGOkJew8f8g0W9WePMBBBWHAI9808ASO7I0tQO+sBrZVgAJ+4CvxG6om9R8
	 Y5vQbCqGDqAc3Tf1ylR8KGLxMen14R+3fVtjzihc3ymcMKK77KJ0sGvIeQe4RWq91GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcoIekRp;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74821606A333
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74821606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FcoIekRp
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so1390215c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:18:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796383133; x=1796987933; darn=vger.kernel.org;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=HBJZ3DdGPcKv9/z1O8mIL0HCYR3h5+tb6UhdzOkpuSs=;
        b=FcoIekRpbc9FWL+bi/mSCjmsX4wBBox06ZoUW6B8cpx9ZLotWB4Qhw/S2xoGMidkPW
         XxCenFqlf4Y1+bb9m7s9ubSVgkwBSrJhk+ng2xYl5nf5I8YFX2pUmuQCPFhosAQfzGVz
         AlaQ4PUVqoeeOyIJpXQasuTaJ6lmIfcSx3wwHb89m8G28C1x2FkU+LtqmKjoxhvF/8Ae
         IMfZjKT2vo11LtNfa3qJAh0UIxquxA5PY6l0vQh3OjH4MZ1XxW17hhbXDqrXkKuJWbRs
         hnbRn1oTONXe1gXt15z5gGU3PD9nEt85hKyQJD+HRM1t3pKf08ecgJDove2IHh6gyaif
         XfTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383133; x=1796987933;
        h=message-id:date:content-type:references:in-reply-to:subject:cc:to
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=HBJZ3DdGPcKv9/z1O8mIL0HCYR3h5+tb6UhdzOkpuSs=;
        b=NbecTUNzE9D571BFCli3aDeijyXBx/jtAbRCeF+Auk9frhV2qbYq2VQ8ac3wzvd+h3
         OhbDNNGVcBo0Ue4Yi62NZzj5gmSPnhMuN+xKU64ITL1eXzOgFsPt6SUY477WxaSNA7cx
         iiZpT2YPn2ZZmwFYoVQ2XRKnjkuwBca8s9ukcL+LtCPv6iz2aHV0BL6CpyQcTri8t+Gk
         N3cXP3s2l9i0kT24lrT4VUGovkGcP4njNLP67bVkgpAn3sXrubOVFNSFij39pOooYBXh
         Rq89HiO01oi9H0LaZn6BpXuojsl7LjbwPp4WFSsHps3W/MydXH45CXtxnl9Oihf2+I3N
         iraA==
X-Forwarded-Encrypted: i=1; AL+hErGgEU+bgOTFPfjeGgRwLaUij10PudqSsG3CPAn07WB0D5/El9sPLvtuQFCi0jvv5LvXFDiTk1SYMN231ac=@vger.kernel.org
X-Gm-Message-State: APuU4Z+dM9QpI8qDjziEF1wPV85ovD4yLzDzFUGit+7XiVfAs4AGmOY5
	xS0iOTNiCzOnPjL7hTDwh7gG09L4JZKQz5Mj5KtFjKe7DmkxWe16UqG2
X-Gm-Gg: AZFdTZenT6qd0ZPrGhQRjECiROO/zpJgIHS/JiZ6A7bvFy1l7MEakrS+s5+ZvZEAYIH
	SkdeEHw7x7gq70xmefR5qbyL3+bj0DeA6xR4Lqc5oD9dboRN7c7Ufs3UxBhgpPQnaY0aQtKCQr8
	40fzWF1QqAulJp9sIa9nWyUOgkzw/kmWUFcuPaw0Tdw+0p1lLZqHx6AvJdPpBFT+KzHwPFpqhOz
	Heb1vMTprl98iJBVKzAcVV6secMJbuv4Je+cO7D8yYGgoab0gerY8ZKvPeq9s5izlmhOA39laTa
	RpUZcpVt5/UDSfQc6HzlslnLnh6kufALKwYbR/7VQzDfEhdHHusI1bsewlC+pzZxgcN7noxZLUw
	ggV9xItZTW1geYxGZloIDsFZgiymot687fovUnnReYEAXTXH2nyrkcAcpq/dQBZJMM3AS78AUSA
	HqWO83MEjKEn6o0bJZPF5/KJw/SGNaAoyvErtYktDyjCgwMC7o4zrCS918OuF4GDGDBDXEgcETG
	FVtZN4V2W7S/6YRnMdAxJQYrSh2KTClFGHvUuvypeDpK4Op7kUDqLHnDxv2aLAejmV52YXBr0Ia
	ihISSalWiagSM2H4CyQZOu6IOsFr1elbBmrYyd4wPV/b+aFrQkcW+vMsmLhzJjPe38W580IqPWT
	YZQH1eRgVILimoUTN2G/gaae1uuh542MsR4iZxeRz7Imh4qoXHP86MgOWhDtr
X-Received: by 2002:a05:7022:b1d0:10b0:141:5281:8a41 with SMTP id a92af1059eb24-1b5d70c4758mr1597499c88.9.1796383133157;
        Fri, 04 Dec 2026 03:18:53 -0800 (PST)
Received: from 1.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.0.ip6.arpa ([2400:2410:bf75:9000:c54f:a0e0:45c9:4914])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm6607939c88.7.2026.12.04.03.18.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:18:51 -0800 (PST)
From: Ilia Snezhkov <iasnezhkov@gmail.com>
To: Heikki Krogerus <heikki.krogerus@linux.intel.com>
Cc: gregkh@linuxfoundation.org, hdegoede@redhat.com, sven@kernel.org,
 j@jannau.net, Thinh.Nguyen@synopsys.com, asahi@lists.linux.dev,
 linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] usb: roles: serialize registered checks and
 unregister under sw->lock
In-Reply-To: <axKRdxbxbLXY5ytH@black.igk.intel.com>
References: <20261130154304.90482-1-iasnezhkov@gmail.com>
 <20261130154304.90482-3-iasnezhkov@gmail.com>
 <axKRdxbxbLXY5ytH@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 20:18:13 +0900
Message-ID: <179638309350.28131.17575846917506392240@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list

Hi Heikki,

On Fri, Dec 04, 2026 at 11:09:59AM +0100, Heikki Krogerus wrote:
> Sorry, I failed to notice this before, but with guard(mutex) you can
> avoid adding the label.

Thanks for the review. While preparing v4, I noticed that Keisuke
Tsukuda's earlier series fixing the same race was already applied to
usb-testing as:

  2480026d552e ("usb: dwc3: apple: unregister role switch before taking lock")
  3fa9acc765d2 ("usb: roles: wait for callbacks on unregister")

I am dropping this duplicate series. If you would still like a
follow-up patch on top of usb-testing converting
usb_role_switch_{set,get}_role() to guard(mutex) and documenting the
lock-ordering contract on usb_role_switch_unregister(), I am happy to
send one.

Best regards,
Ilia
