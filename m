Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796814204;
	b=3/j2aEPC1RhC5z6t8J33NrCGQdTG3D2F1XRmRBlPxBQuQrR+5DKdU3xgEGm9fb0sfPnu
	 eX60/4ndOn/1EFNhnlrE1BVU/rVpcV3/pQsokZY8GJoZM+3NKG8i1mSpawfSLmx0skKtY
	 5v/P86LY3tkY4aEKQVs/I4YKCgZHPzitY45RsnellYYxmSRszPHOyTM5OkcnY5F0HvdG6
	 cR3uBpDO0DsKacY0axBmek0XpaVxJCdgMN9sIBEJd9IBwfqjmL7gleKc+kfK4t4CZaVwz
	 ymIHJnjf4OyHOAd457k3z5s092CZSSa1Cz97f9/PE3iVnw7YCJqEg1hR4T5JyFGPcZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796814204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kkve26vELYKsxOf0v7jva/1G8AgnnNI+VFVXAB+cFIA=;
	b=tXVWTAXfxJwtR3NLYWStJSjyo4FbqUT7bIJL6XM1B8AYdSLd5gnzt60WWLWqnEFK5TdE
	 CNBHzICxVrou6Ione/LQv5uJd+cQD9I6ZK9grmBugjm9IBxDFTNTMZjqJ/jD+nqkfoWwN
	 OjjNriFAJ1BJroXJjko9CFSFZFzg5vTy8rrSoiieXE43L0Vji3GbYnDP12PZ2RVBuWFqX
	 LutxnAgfT3aVfPZpqxOLNV6CxHKPEZjJJXVFHE8+Kqu+NiOkbUisA5LV1tj358FbtMAuo
	 0TOKFPnjkfExKnW+LcJy3eSpu4oavnHorHEcHNDhvUq0as/GW4nCPpZyBzpxrmmXOpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZheD6Ws;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52819606A330
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 11:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52819606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MZheD6Ws
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so5727935e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 03:03:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796814203; x=1797419003; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kkve26vELYKsxOf0v7jva/1G8AgnnNI+VFVXAB+cFIA=;
        b=MZheD6Wsoy+mK9YNSJ6HL7qlKbpwpRP8GR+HCukD0X3AXthmAwjW3L8WLH46ORX/nP
         fN0ohLr5QGCJpss0g2VKz7Q+623wuj6nDNwJq+p7DOCDyB5Rzogj3ldGsqeVj9OMm1D4
         bwoAJe5c430KTrcgSefOvcXx1deU48x3lEqeNKjy9alq/DSQNOtGPeAXZGqMoLFDG06K
         L68KZcXsy7m5D8NLclzsfvPxJAL2brQKXcOeB/Z0iAfxyrwaGGPOjV6VPuppeEb79xv/
         KEwQNMxeRDcFjskwLlNlwrFj16xwW4gl8KgPBXAbFQrXXFRrpI7iFX/unCKLCFllicbi
         moUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796814203; x=1797419003;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kkve26vELYKsxOf0v7jva/1G8AgnnNI+VFVXAB+cFIA=;
        b=ROWf8QQ0UG+pdFuQ1aZQgpKeYO0Hd+rcxhUfj49xX1yrF2NwO37tNSRUy+O7hGTjh7
         3Do7i+Yctf3e+DxT5GMmrZHrjksK9a2dtsyLLbCPO9ir8YA6VJ1NfO3eIwkqeYqg7Joz
         l8VQc3HISPmTCXmM3aKFWkQQQkLu66QVykPV6z/BSdMjn0tCbgOqW/P11gfrpb3Abz7D
         U/19cxHhlfGsHs/KU9WM/v7TSm9oNEMOKz8puWEV0Ik0/4A8SCxhwWU8c5xsrEmK4wN/
         Epfqn2vOB/UKeuwLYUa4uorimo7ToRLU0KXrdd5luyk2PqIbyS/VUnzuQ31TOPtmu5rl
         yL/Q==
X-Forwarded-Encrypted: i=1; AL+hErHGGRo4zAAkkx4WTdXqBCpA54fimsw/a7M4XWiDuOV2hHbmSvg3Y/TySVuWGPoFr+7wjZb9ni6u/xMBv3w=@vger.kernel.org
X-Gm-Message-State: APuU4Z91IMT2S+zdON/vaUYLyMhiL6fljQKvKGtPi5BvB/G/2pZsbokg
	yHsn3PUjnUNM9QLukey/SpYbDqsHICcTqG8BXV+CzetoIg7VzGONvLqj
X-Gm-Gg: AZFdTZft2BD3e7oX5JNExKdpPAHGbqS9q6sHcUWnEahRqggr+8dIVfb0repMsIV9JeA
	OEsAUe+FRSGbFXd3q83kzfjm8QmFsupBIWDW66FyGF7pC7JDWLI46mtVRA8zkpxCoiJT8HN1ZXg
	rADiC7+v+1TkAiRNYjzqnOEnvQUydjg78Dh7Li1RrKsYJwMB1tQUNx1GbIre3RlHn7L1RLTSsgD
	DDB7ujdlFCWJvuKhAFLvBBsm/Cc6pTo0gFQ8IdvabftYRJP4RAuU9nNr3n71Q+CJWUHdq9e1UCg
	LXMKBkG2WQKh/XjFR2f86s7rWHFkfb1OCiiGRd/LaKofdtEkvDRM34BxbvJ5Ka7fo6Z7QPAn+Cp
	eSpOr5E9RLCkaA/sOiCNA/+Z6aXTPgCOP2AHP7rIsm6WsdA6yrajU+ta3WlVCDEPTHpOrbyDdFB
	uWtRbisvGxjOLcFonvCU5r/98rcODPfZcZNvs6gVTwhbjkTNeh23v8XvDGSTyC8QFL4TRMPu500
	rBgFxSMwNGwJpyuS1sYLOyC1DXLq8ZUcUPvIl0jDltcdEXURoVSQfE1ye4cwiEwrqesR+RsvIzJ
	VvoQcxzLMjeVZtzaJEOUW9bRJwH1xjQkH1gD8AxwX6QWrggdRmBwen8+X54cOW+X
X-Received: by 2002:a05:600c:4f0c:b0:4a2:a6e:80f5 with SMTP id 5b1f17b1804b1-4bc0ed14ab0mr53938515e9.11.1796814202471;
        Wed, 09 Dec 2026 03:03:22 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0f1768ddsm31660955e9.3.2026.12.09.03.03.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:03:22 -0800 (PST)
Date: Wed, 9 Dec 2026 11:03:20 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Simon Schippers <simon.schippers@tu-dortmund.de>
Cc: netdev@vger.kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, corbet@lwn.net,
 skhan@linuxfoundation.org, rdunlap@infradead.org,
 akpm@linux-foundation.org, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, sdf@fomichev.me,
 j.koeppeler@tu-berlin.de, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, bpf@vger.kernel.org
Subject: Re: [PATCH net-next v8 4/4] veth: implement Byte Queue Limits (BQL)
 for latency reduction
Message-ID: <20261209110320.09c32dce@pumpkin>
In-Reply-To: <20261208190531.72492-5-simon.schippers@tu-dortmund.de>
References: <20261208190531.72492-1-simon.schippers@tu-dortmund.de>
	<20261208190531.72492-5-simon.schippers@tu-dortmund.de>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Tue,  8 Dec 2026 20:05:31 +0100
Simon Schippers <simon.schippers@tu-dortmund.de> wrote:

> Since commit dc82a33297fc ("veth: apply qdisc backpressure on full
> ptr_ring to reduce TX drops") a qdisc on veth gets backpressure, but only
> once the 256-entry ptr_ring is full. Until then the ring is a dark buffer
> in front of the qdisc. Add BQL so the qdisc gets feedback much earlier.
> 
> BQL charges one unit per packet instead of skb->len, as veth takes about
> the same time per packet regardless of its size. On veth, the limit,
> limit_min, limit_max and inflight files in byte_queue_limits therefore
> count packets.

Why is that any different from making the 256 entry ring smaller?

Isn't it also likely that the packets will end up on a physical network?
In which case it probably makes sense to count the bytes.

If the BQL limit is configurable, then counting bytes would make it
have a similar range to other interfaces.

David
