Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796356590;
	b=0uy5aQd5DePrU8N172oTF/hETtwFaR432sNbfR33zvP5GCyj0oZwAX/84AKfhPHIRWBv
	 jNq6SHZz/LKRb+FQGHzuhxURfXufDcCdi6rp+zOwA1XUvTJIUulMQGwd+tfrv61PZ5C4V
	 QanRTjruQGyFFtAexWY0cV01gGYh/IORdOa4Q0+FENNJyyPVludH1dKRTjKH3vBcn8vun
	 aLAxrVK0BfOZ1iZvoejzst5UW6nUNVSWyoEXr9MIPJ1rELDtG6U81oJA0zSGpYHsV4kUy
	 77czJxdP1Yf05heTgcb+dipfrHn6FhdmK0EKF8qAy4HUFmA36ETd1Cf5Lvw4ar7vP3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796356590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Cc:Subject:
	 From:To:X-Mailer:References:In-Reply-To;
	bh=wJ0S9du2GbeyTF5ZpuYCoY/cWZqO7dhUKFa1SRp9UAY=;
	b=EQ2c4OAvE9soNr3eRT6SLHOjHVspHfOp0E0pCXBbVpMhL0UIwlm34QMRoaZMun/4ULIE
	 Jqng9ow/+1ZCqikFXGUaRt6h+PPs9dz4T9aoUTfWpqIi10W5IdUSDQ6h9Pj/fBr7kQ7ZC
	 XfKI7prqjRCdu3h5196v8KszJs94JBLjfoblvRXXFXlsYkbUaWXEIKpRtoy5xxz0vBHWT
	 RX0o7MdNmhndZaykvH2BoDbQITlZwGEM6ZVaDRwzJdEDPHaHuuu69WnEH72tnU8Y2os/v
	 x0e4qzt3u+NRUfViHWzkWNNLfodNxQvvdQ3QfxccbecpuT9epLRd+IKjyTIQ4zKfBVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clBadmfS;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4104F606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 03:56:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4104F606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=clBadmfS
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3ac78f4c10bso290493a91.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 19:56:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796356589; x=1796961389; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=wJ0S9du2GbeyTF5ZpuYCoY/cWZqO7dhUKFa1SRp9UAY=;
        b=clBadmfSl6YdilsjWvqslCmNwjTiCsJ2gkQXUHjofclV7KpFf5aiqzinBafzCcXlbo
         paseLb86m4YwzyAdkX2pZcFHFHDfCyefCyRR9amP08yx0NXIT3MiEIEC8hmv+pxyecjL
         lKvhJN4uJwj9ebf+wMM8Efpt8VWjTGyBP/j1tWVId64y9igI5AeFhuLYkywXJHpi25KJ
         os0H7aHQ2IcIyzPjn2sBN3OvLzxg2Lz5xPmvui6WJqf9o7Dh7h9VZMpRUeuoihz98l/w
         uDPL13vN8+QBiKWZJUhdLnAmOtFGaaLh9AbUHeN0Ma0uzN95lpyMqF+5cruXSZ6bjTeS
         /D3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796356589; x=1796961389;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wJ0S9du2GbeyTF5ZpuYCoY/cWZqO7dhUKFa1SRp9UAY=;
        b=Q7rlDgnDfuB37rgyaQFGT8BiAUqYVWKCinQ9zK1i+33FOipL/OyMvkXnaRdFD8rvVg
         xV+sJZq6iL1kD51iup2OfrrhHQvSWtK/ZS4zDYR41RpLPYA20nJ9L9WDwy/bAdi9+98o
         iV/XqduzxeO3cRTdnm7IYbK4VDmug6avnMNxXXbiSRRGAbg6CiOrPJQPCvZO+jLvh8lg
         CnHUg6PYKUk7Eo8wuXjuUhr5UDHYLLFOCEcfaU6T7HUzjWu248P+v1NPn+eIBfehGhSU
         IgT/lNoYcBlYd8lgK3qae57s0hIBJNhasls4/NrOmY4rCKXYT1eMzMqa6YIbZgW36Nxs
         63RA==
X-Gm-Message-State: APuU4Z8uM7g5NGDH3/3qP3H5UKA1pfb1Ey1Jd6TzcwyyQjxE5IGF3Gq9
	wWkdo6VxDiePtgUBr4K1NdPQikmt5v0AjVD2g5jC78BG+qYsMfgVLpTz
X-Gm-Gg: AZFdTZei3e9MFoV4gzlVlkEvQZUbAFpwj4wvrQbRUvqbTrSRku46blehe1+5YqjObU6
	f37dNLB5HM6MyTM5P5T9yIXKHtmQeTqWCXsMA/kgFbx3RVUz9/gUV361maZe3Ctx+oD5GlgjrhS
	vLhPyf2KEIsU5ncLONS0dByw37kdF4JQ0NexSKwf7cOkQXHWnU+SJV9bsxvIp3q1XEMi7NJ3NTw
	lWwkwEqZrOodIowdnj1BcaL/4ykrLNHLoUjky6wtXm79aJpZMyyeZa5chWz8Pa6FKCEh/+IVD7A
	NdVQ1CZRZQXqhbsNqlh5DC/wxy4j5VTfKrgosl8vc5Rt8wtwXK2JeLJd4/LKkkzStTzLrNnGZNs
	YdlMAQpyolu/BciM3lpBElfzx05pV/ylUPQdOuYkSaG5+st4uJwsHY31gWMyfyFqYG6XrxGuO49
	K0rRqeigC4zdeFDUBzoxhX8WWw+qK5KINiKiW+/Qqse4TJBOSoOsyQ9BQFuN4iLDnP3cdDxTR8r
	0xwcaDD4gZv7BuTAp5Ko8yrrFdfDC58vAeR5o/9JHpRPblN2Qa4ca5BwFRHyPqJBmitgqFn2y58
	GbIO3MwzIEcs6YIgLk7tGYTduO8UxwT8+LvtetLQ2TfnKk+wnSig9kImfn0JJLIFvLBd0G8MS1v
	OiWdMmVzhveHqOCSTeA075anDk6eUOIg4Ifo=
X-Received: by 2002:a17:90b:2647:b0:3b4:d00b:d0b3 with SMTP id 98e67ed59e1d1-3b5e06ddcd8mr552095a91.51.1796356589297;
        Thu, 03 Dec 2026 19:56:29 -0800 (PST)
Received: from localhost ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8de13a72732sm614070b3a.57.2026.12.03.19.56.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 19:56:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 03:56:28 +0000
Message-Id: <DNBN9K27PMWZ.9QKBB7PQ9HXY@gmail.com>
Cc: <linux-kernel@vger.kernel.org>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Eduard Zingerman" <eddyz87@gmail.com>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "John Fastabend" <john.fastabend@gmail.com>, <bpf@vger.kernel.org>
Subject: Re: [PATCH] bpf: ringbuf: add wakeup coalescing
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Michael S. Tsirkin" <mst@redhat.com>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <5663e1035f52f0b358710721c1c77e5c73552a2e.1796135892.git.mst@redhat.com> <DN9T701R1EG3.2P5CO3XIJLEQ5@gmail.com> <20261201192254-mutt-send-email-mst@kernel.org> <DN9U4ZGYM9RU.1E1JG2E31R76O@gmail.com> <20261201195613-mutt-send-email-mst@kernel.org> <DN9UONU9XA39.1482A0DDDYWDR@gmail.com> <20261202020853-mutt-send-email-mst@kernel.org> <DNASS50ALPB1.1MW0MMZFIKO4L@gmail.com> <20261203014921-mutt-send-email-mst@kernel.org>
In-Reply-To: <20261203014921-mutt-send-email-mst@kernel.org>

On Thu Dec 3, 2026 at 7:00 AM UTC, Michael S. Tsirkin wrote:
>
> I think I will just have to carry an out of tree patch for now.  It's a
> bit of a hassle but hey.

With that attitude don't bother sending any more bpf patches.

