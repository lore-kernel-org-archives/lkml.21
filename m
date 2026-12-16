Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797431325;
	b=AKJi22QK7lSOTZHqm5yh8c1ySUFGtQZBNkVMDGpxOvNRTUY4fQK+KflaMiSTrhhDjVfw
	 OVcncT6APGddeQYqbVjLLR08NbvcHTdfKewNNOHjsbTHngAjmF5A12YTOmhvyAEkq0lzq
	 wGWmg1Ojz/cLyvx+1ORVJb2rjhKym4ZM7T3X1UN6abRDCv/2S+s15DSpQwskaE2Sa6MKR
	 boAiCLh7TSgET/C0VAqkkeTcP9H+QRiqbjHGnFbzOBFFbBeJaw3FtALKbJ5Szo6HhsuLP
	 0o3c4tc/R5r0BjzM9wNbLK17vdUncFRyQI1i0ulcOFZePPgZJcU2v/YJnImiN6xsQoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797431325;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=H2XyqJVIdsuUDWhSRDvf0wTSAK/S0CwW7Bdqii96l4Y=;
	b=zXbu8n3YwzxyHeiIYEJQo8L4g5I0wliRLo8ariasDeOl8t78RWOcnE1xth4xVMqMiVcB
	 gBIcgSRXTJPCDPWtPJdUpOybfoqMwbwh89ojK3JTe3FoYCCkp5F5hPi4q4HR9f9Ygmv08
	 QCV37R0yz9Wk1egPBvzQAwqfF7W0hIMBGePdcPeyqzDm3cToYsTsaH3nDXpitC9ADM1vu
	 1XB+hHYXuc8kLpFHu7vyk62xdpIDFm/LOvMAS4kghtJnDi8ZAi67KJdOFXPo5D58L67/6
	 A+ZF9CzVBNcqDfuJLGUyZcQDRjPkoVfVQ2K6imhfYNeWI65LtMPVfL1rFa+dJeDa1xw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W4dEffjL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87E69606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 14:28:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87E69606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W4dEffjL
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-387486ad5abso3664857eec.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 06:28:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797431325; cv=none;
        d=google.com; s=arc-20260327;
        b=hUzD1aw63S+RW599UdNLB55p1ubR6Dens7+CTrI3Q/wRgm5t4sVycgVmoOYJr9J3EQ
         yq4/Q2yzqEEJ/LD8YWE3zV2S5aJdPjtIVRVJohym8R8DHBSBGY2hkMbfGpoSL+t5arS2
         dyuSETDVyIPIObCGwaW/iI3qjPUFqp3gLWNuvPGbv8b7E5Ncx/d7a6TwsuKGulCwmrO2
         krmhvtOLOpxxQ3qku4QzkLS4lwmOrMkWSMSepQwj4GKGUgXOx1MV8/rWgww3tqoZ4FmS
         RpVvx5GJNnoRC0k3cc2wctMPyUHfBYDPYBfhTH5Y9j/7XNZmVxU69oCr4T4M55w0/FjH
         AqnA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=H2XyqJVIdsuUDWhSRDvf0wTSAK/S0CwW7Bdqii96l4Y=;
        fh=eU0hvf1EzjySCGgXOJHgD4qSJe9KN7OMJxgLGEDkS9o=;
        b=TX35v8TC3KS3Yvpl8Fsm0KTxebA+9pNMsUc5dmQRB4VdtRYBBEtLX3iPhwvyGQafP4
         hAlGcVWB1pj+aamQXuSQ+2HxSMd/keV+DRcnK2E411Y9eXZjAqUo44fgf/HRpbL5E6Sl
         CEo/zgDN/IUGh/AmGNz7GZhVXKutGlduB7kIt/0ORP/RA54NvOrzci3iF2yqSmfWIRu/
         0v3KI6D0i2PbZELh997sie/UVhOccb2c46WLF7LrbcrjOTV+3XxDluCdfDqxP4HDSWEM
         iGJaGoZh8tDV/MamnVswhGFG6xB6p7Cgk6LKHyHlp4gKwZwrTYbQa4umaofx6AQ1+9cH
         JrRA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797431325; x=1798036125; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H2XyqJVIdsuUDWhSRDvf0wTSAK/S0CwW7Bdqii96l4Y=;
        b=W4dEffjLjec0CBlk5MA05MCdSbY9lxNeEWk6l13QveSFF7WNTBxo/WN3pUXbbhTSfq
         kl+f/o3/jYJekgiDrFnIZG1smPiO/ZUaCLOQbDCzja8+AlygIke50yCpEu+po0Y4crzR
         U+pKIzIxD/HMM87Gimaf1jRomrcxNAYMid9T5vabhI/3w4cnvYN/ds+w+nd2KYUv9UhY
         1yv4zl1yylibeau8OJp24sldVBne9yf5spLSwled0T9qEGS0/YYbRNz8y9x7Or3U4ym1
         bTU/pRlvNXxlbDbjqrIyseE4g78t+p7rqrr56sJCAN8kcHpA/JdmyZTZUCSmdBxpbOHj
         Jhfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797431325; x=1798036125;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=H2XyqJVIdsuUDWhSRDvf0wTSAK/S0CwW7Bdqii96l4Y=;
        b=w1oouwU5jG63fEMGJcDQy12vG1ocPrWVsVVKPRZIxT2Xz/DE2QRCXivXi53VEhjOnY
         4OPFUOegkYAzMOo76fILnO7rKDs6U7Z/XgQhN3xGTAxhabTCd3z/DzoX8EcQPzEEZaTf
         vwcNrFcaFTGGU5u5BQyhIyqPvCBnTsvW7ozaswiFCKRacb8O62txEBeHmzlFn9rFyWkJ
         4OFGckNAV9FrQ72nKYfLqtxWlWteIRn6O4aNXZtK/yXggDp3NZayqYYkpp5BNc33jVdJ
         twey4xzf13nzE1ZjpQMnB2qg8Qb63+/1j1CSXg038mtMQy0mxfanuowzHsMJJ7n9b++G
         eUXA==
X-Forwarded-Encrypted: i=1; AL+hErGuLxfwWD3VYX92IGE1Or+Er0DGOtA6wQAriwK7GVvcAba8DsAyZQrEpHptRHKDvOYrWUa3xj4SiBLdUwM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHN+z+QLTJQql/cMZczaJ+9HW23xazlXN9jbyVphkG1snUyqZ4E
	VXM9MAvV+gRM0UCge1kTFmXIBdaHapGHm9TIsD1wW4UxkRq5N2JgwR8weaD7Srg/S3DemQONnB6
	srl+/PFBASkJeIwJu257AcZDT7Jhe4lc=
X-Gm-Gg: AZFdTZeRVDZxxPAIBtudhGHsMiaiEVJTyt4ZudrnA03nTtnWzD1V8g8BLrAyUfR7jpH
	BlLc3ZFzibHCxLVDn8c+7VUGSINiR4N6XhYEcO9MLRaJWlhYLLfh0PwlemLVawMjyFU3V+egQ88
	b9xnX4DUyDVM3FR7wR8fEL1puw7bRPNrK0Ivtgk8do9EGicZqgYaxcSie3naX5w7dQJYQD98Zds
	JrR4Kfv0Su901WawUgPCDWYZxyb7PaugqOnqLT8F7ml8ENNuW471NPCNS2VLBrXYTvLpJHjOHvi
	YBZbZG+jU8XWz8NvYL09K/F+AdsKe4aP5F2S5HSkv1yKTWqggMGfAfQxpKSrCbCZ9Mh9ZDLQKxu
	i84UGOpoVUoknhP+yCuRVrF2ftq6QqU+yJ02R9ixu/4zRk/EF5nfGiv46wA==
X-Received: by 2002:a05:7300:2201:b0:38a:4b1b:1b3 with SMTP id
 5a478bee46e88-38a542fb013mr4543872eec.20.1797431324593; Wed, 16 Dec 2026
 06:28:44 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213062917.1520799-2-oss.patchbox@gmail.com> <5e28ef30-c8e9-4e86-be0a-910c7a4179a2@kylinos.cn>
In-Reply-To: <5e28ef30-c8e9-4e86-be0a-910c7a4179a2@kylinos.cn>
From: Yuho Choi <oss.patchbox@gmail.com>
Date: Wed, 16 Dec 2026 09:28:33 -0500
X-Gm-Features: Aa3M54qH5NAIwpxXdKIJtKianOcK-bQT7h1TLYBIxgJFgeFRfr0mZ22FUKnSZe4
Message-ID: <CAGG=RgCvT=xNPQKvJ3voWStxpRY8USx2Y0iZB4azRoJYfTguMw@mail.gmail.com>
Subject: Re: [PATCH] virtiofs: flush the done works again after resetting the device
To: Li Wang <liwang@kylinos.cn>
Cc: German Maglione <gmaglione@redhat.com>, Vivek Goyal <vgoyal@redhat.com>, 
	Stefan Hajnoczi <stefanha@redhat.com>, Miklos Szeredi <miklos@szeredi.hu>, 
	=?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>, 
	virtualization@lists.linux.dev, linux-fsdevel@vger.kernel.org, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 at 06:01, Li Wang <liwang@kylinos.cn> wrote:
>
> So I suggest rephrasing this to: between the end of drain and reset,
> the device can still raise interrupts for completed requests and queue
> done_work again.

Thank you for the review. I will send a v2 incorporating your suggestion.
