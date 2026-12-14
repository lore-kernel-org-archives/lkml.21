Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238663;
	b=n9/v1/ZS0ghhmU2S7QRmsdNMuPhD7bVOENAn+2PBYJ06/skAxjILk4DbjgZQU339CTeo
	 pb+VKYeybgstIMRj9me0KVy6PMsaGrgKLq4EPSqqySEWmY634gedkGKxI1RKYHJ1dZ0O+
	 o8HvWO/dXw+3X0ZX3v+sAH7zCcO3T4jZK+YliMFuzeJ648nOKtlfXHUmwovaHnQlaTXCb
	 PqwXUDQp+8FdqQTI6+xnh6P586VNPV8/l3Sf10rVVe45kO09JmWJSgV5/cp8z0gw+Mpnk
	 XpzkPFh2L+63tcis3ru90xzpHpgbm9LMJOGNh73MvWGWSbpTlG5OqD0ZGBBRpjAP54w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238663;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=30JinCLieouA6yxCSPNi1OG4qUGBEw2dV4YiyFggCOo=;
	b=1cktpjpTx78eDGi7lxoc97MNon+VoEp1uKvb7FjianzbL1m4XOpjm/jeDDIKtG2z91KW
	 41kPV593Q+9EGYHmjHhSh8vH1wsSfuCbJqx3f+dG8+NIUFZHM30VgY6yTfQbL+GLzbTIh
	 +w0RELgscGgDnPpzk74A6bmhsPmTwoYJ3hxp2xNUYX312oVEDRJIwXLPrPhms3ncxdZiI
	 iK4Xv9prLXjNOP6cbIRLFLhoUqAEHim8U/Y054S0HhacedH2SjxOyne2R+uEQQnSX2zNw
	 mfYGsAfh5sB63pR+0fKqpZ/O5iJIOYNhwQ+CjnnXDacT905bk0RuPuq9fVBghoKbkuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Sx91BYBj;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11F66606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:57:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11F66606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Sx91BYBj
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4c84abcb549so2206130f8f.1
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:57:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797238661; x=1797843461; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=30JinCLieouA6yxCSPNi1OG4qUGBEw2dV4YiyFggCOo=;
        b=Sx91BYBjLOSc+sJDXt68vXw8N6TEs7E2EAECf3ziq3c7cggglpNjMtue/aursM06h4
         +bja0G5puY9i8fucEROX6QfyIwLOctTD3cQ6p+81JzwxFdwQ07+/7Db+Eeos5/ukOclb
         abiiJyshYZttjOc0YlI4D/PPJ0l0pOFJs97J8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238661; x=1797843461;
        h=user-agent:content-disposition:content-type:mime-version:message-id
         :references:in-reply-to:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=30JinCLieouA6yxCSPNi1OG4qUGBEw2dV4YiyFggCOo=;
        b=M4fdiZA7UL66k3YEC+zJbrz2cg5ulJdO78XlM2bnik++0qGPx+bMmj4LSLZG6NYpfe
         oAJc/INh3dCyQYHOYhn5MjJPZTx6XxwNwBGO96xGjWrEfApS4WTR+XZgyiIBayXcao5q
         gGZgRFuID2wLiBirNH2Pg9Ggc/GEYmIy8aEiqOZbrN1YpmIpiCUoTGDnI9NZkzhfmd+k
         x3QTYGXBJawlIiU6gScnZCIMjhlsgGgqyGHKCQrQ/48oQPTgb1vuKhqpxKiu2FvHN6/Q
         LYiEVkH0SroicueZ2+kNwX5L7C+mJMljALxH4DUop+qyYSirD7lqdj99VtwRZbdH5xTG
         +2iA==
X-Forwarded-Encrypted: i=1; AL+hErEwkJpGja8StK5aPHePAL/X1Bz5axVYQC3XiNPZcKxCm4kVArhh4b5oVTElZI5gN8LKjtcCE+pcH/MLpxc=@vger.kernel.org
X-Gm-Message-State: AB4q+uFb25kGDraRTCnHGMFOhM0ycn47XJmfl20GftGjg13VIN039OZB
	8s+LZJKkGf5kWfFQyg2pMHgsEnOkTds/S9F6YiM3AosfHnzTTQ2y7s4KFoTsYKpRMhE=
X-Gm-Gg: AZFdTZdRl89Gf+CtrqwqLM0AgNN8bA5rmu0FGwfzxEN1UdS0kNLTk7QZZH8qFo6eALZ
	kyoOTAUAZBJRy3LKYiC0WctL01/A0hz75zTR44xYUaV73tWKqbEPHio8hAokxWLMQeyBLtjfjup
	fvAZACUJNxB9lLPriw/oMrzJRsbIPMnKA62rRGy1Le2TInlcn4EOa/ym91OBq0iWTA+3OPirF63
	5YAw64we3zKk48SKoXNU6Xs5zW+gpQ40CdUFfR2bU5ZQqu/WkE3GvvR0b9vzKnU4rLVD5iCSQko
	60yqD95SVvI7dQf7lGWsXernzC8p9Wnk1WZPZv0s9CeVRCxSl0/1kSIiF+UZYyKnLE1HV5wlw+1
	T0bhnNEyMJ1zU1D6rAO6HB0dpbR7o2tPb/gHh8NPGpMtaMedF1UQ4iBVzLa4hmea90mMzRbVh+W
	6lnqEFzLgUCP1Z3DQagR3+IegJ3BCAKZNc1dLKOB4UG76nWAq5FvvLMjlOpM1fdJfB5MVC8aIcD
	mAALcpBOW7x0OiHTCutmC/8NNKC6t/CkT325gZm/k6gozWK+h3ro3BT5mPPVOzrF0fgT5p5BdeH
	rywKzWCoKTg8RUgU6LlKouY7iwDW3zyLZk2FIqyZg7HM4IRlI3c+1YzHsFu+jVbC4vyW2gHEOfu
	GePSu+ipkgd5lB5coCcqjWGCxJt9tk4UyeFJ3sUx4rs1xlAgZ6NxUlZpUbRHiBUI2z21Gdk5496
	xMft1/HDJDtUIF9pL6lmfV1sgulN4BZ7agKQQHifI5xvkO9UvCuEwj9mLf
X-Received: by 2002:a05:6000:1a86:b0:4e3:462d:d09d with SMTP id ffacd0b85a97d-4e4e23bf72amr10027014f8f.5.1797238661433;
        Mon, 14 Dec 2026 00:57:41 -0800 (PST)
Received: from localhost ([169.150.197.53])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64cc9ca77sm8611046f8f.34.2026.12.14.00.57.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:57:40 -0800 (PST)
Date: Mon, 14 Dec 2026 08:57:38 +0000
From: Chris Down <chris@chrisdown.name>
To: Baoquan He <baoquan.he@linux.dev>
Cc: Mike Rapoport <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 Pratyush Yadav <pratyush@kernel.org>, Dave Young <ruirui.yang@linux.dev>,
 kexec@lists.infradead.org, linux-kernel@vger.kernel.org, vschneid@redhat.com,
 sourabhjain@linux.ibm.com, srikar@linux.ibm.com, kernel-team@meta.com
Subject: Re: [PATCH] kexec: avoid losing kdump when panicking during a kexec
 reboot
In-Reply-To: <ax-tAMAatcXGeiUm@fedora>
References: <82aad498df79af288947b49d4f4d4a99ae1dd3a7.1796800197.git.chris@chrisdown.name>
 <axpkSs_EJASEZmI6@fedora> <axt1VfnyAg5a-4x-@chrisdown.name>
 <ax-XMbd-_PapAX4f@fedora> <ax-kTmRfUKAsfytc@chrisdown.name>
 <ax-tAMAatcXGeiUm@fedora>
Message-ID: <ax-vgjIsEAzhIJsL@chrisdown.name>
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

Hi Baoquan,

Baoquan He writes:
>I personally do not suggest spending much effort to add code complixity
>because all the on-flight DMA corrupting kernel happened in 2nd kernel,
>usually it was intermittent observed and mostly it corrupted initramfs
>region because it's bigger. We had never met corruption happening in 1st
>kernel during shutting down or jumping. The special handling of virtio
>.shutdown() could cause that failure during shutdown period. If you
>research the virtio device .shutdown() adding and the followup fixing, it
>could be an exceptional one, that's why I said it could be not worth
>solving it.

Agreed that a vmcore from the first kernel can't help with DMA corrupting
the second one. The case I'm after is the first kernel oopsing or hanging
in a driver's shutdown path, and I don't think there's anything there
specific to virtio.

Just as one example I found from spelunking lei, Sourabh's reported [0]
nx842_remove() oopsed under device_shutdown() in kernel_kexec() with kdump
loaded, and the panic went straight to "Rebooting in 10 seconds..".

>And I suddenly noticed you add CC to kernel-team@meta.com when I replied
>to you in last mail, you are probably from Meta. As you know, I have an
>conflict and argument with your colleagues in xswap/vswap thing even
>though we agree to collaborate, who knows. I need to stay out of your
>patch reviwing in case you might think I am against you. You can repost
>with new way anyway, I believe Mike and other maintainers, reviewers can
>have a look. If I like your patch, I will ack. I will mute if if I still
>reserve my opinion.

Oh, please don't worry about that at all :-) I'm not involved in the
xswap/vswap work, and kernel-team@ is just on everything I send (it was
on v1 too).

For what it's worth I have never read your replies as being against me.
You're weighing complexity in code you maintain, which is entirely fair,
and I'd very much like your view on v2, even if you still think it isn't
worth it.

I'll send v2 then.

Thanks,

Chris

[0]: https://lore.kernel.org/r/3c239727-6c46-45c2-80e7-d6853427f72c@linux.ibm.com
