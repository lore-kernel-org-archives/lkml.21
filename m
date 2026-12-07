Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796637235;
	b=rnNoJ8u+sAmXMuutcIosjMWanPcrxoJ6X8uG5hPMkdVTJHZG/jxym/VcL9rBmCf4Bv+a
	 NB1/9QMCNs04Tpx6msHbMAhDQGLI7eo/0ZVeYi2Os+zBBeLw8M/+e3eNPC+yuaPTO82z+
	 bAC+9a0JdqCiB/EAtUCTRMQF1AAwYTgDczDPzEpBMaOR5WUSPQzOZgan5fGd02KkFwpU/
	 fX1M/0uhcW3gBx1MJbjIH0NcCxFk58hUVgRqK9jRdpIKsmWcNToHi2EmQ7wOMtTV0gnkX
	 yN/tMBLfIlQhUI8HKkHyQTK0kvVtomFPiafTC4FrLdqwZ/TUSnAz/T/0lb9SY99ZdPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796637235;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=00RjpA+eEvJC2RMKqYaCWcaCAxEC72HAaLZ/0bOniJw=;
	b=iPl+/yxyiPBWH3A+vmX3oisW7VXXzZArNYVoFcyPDs510kLs91poQuH90srNVJ8BO7PN
	 1vm1/YqGxP0/LTjx/ESRJ/twTTa1RNjoa92xmC2vNG9EoXRZR3H7WU17gEOFYSQMbk6xo
	 TlpeqJPD5V1cn+FoEPShQ2zgvK3UQ8KrZnC9dnzRJazfSiWKa+sWDSEBZx8qLmZaTYX5F
	 aMzR3lUivI4Hfc5JdEgE4YQVLQDUGVMVMulkEyE7Z2eNDaEy+GXUc1p5DoXfX/OyN/zsp
	 gSSueahi4dLFEi1Usr28p5KmmN/Cj20QszYK1Dy18MordA2fxTKkOR6y1pZsYPnmR9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1ue8J9t;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CF5A606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 09:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CF5A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B1ue8J9t
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-490b7266f7bso358890f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 01:53:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796637233; x=1797242033; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=00RjpA+eEvJC2RMKqYaCWcaCAxEC72HAaLZ/0bOniJw=;
        b=B1ue8J9twrNv/WSBzkv5zQanHYlrhdVcJAZQ1KcmYxgm47cb5wH1n8AEs5JqbVsYMk
         qOa3C5E7IVModOzNGiev2PCA/xsBqytPFWH9WSKMjMI3IpNn4hH/FLFANEORxYFQuFcE
         wmzvoUf/w9M/f3JFclHu8+58nVHKTkaI62YuDQEnbWUTtRp9KKH1hV6y1+tNCmNToVGw
         sjmClENYLSOQ8T4ehiCfEgOen40NEDfm2j73rqFqH6ZzARzTNczXwTeCOwOonpLdhBnJ
         +r1hv/VoZqgnf3UuTY3wDogW60yq7qH+pxVdNxy87ui4XhuTJXZywFDSLBntGUyFn74p
         tL8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796637233; x=1797242033;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=00RjpA+eEvJC2RMKqYaCWcaCAxEC72HAaLZ/0bOniJw=;
        b=2PMdjzFJli+7Ew3RPUvsFs7vNtQIY7NDPNG2ZtNfnYvzYOz3luVirOetxvSwRPWdd3
         Q09cMn4IC6LNEtXJdI3BSLg92H8MCu2V3WavOlIoiehmx6+bl/wIRLt9IbbElaXWP1Bl
         pdJuHepKLHQXuthNhL/4g9YtKg30cq6mgJbbYomM0xrdPJ4tIDRCkbSIwJGbga2AAJiv
         YchiVfRYVKS0EE3KIIxgetgQUh2htMLl+zZzVwTPTjAaLXLsnf9xBYFN5iam+JvQLrvP
         nHbE/cpPWJRGg0MNcE8jcy8YS28w/21uFEeZbCxnrl5TjOahoJ5gZHMbA+rZ0BlnCEXh
         3sDQ==
X-Forwarded-Encrypted: i=1; AL+hErGEq1MyKz+WnciXufZJcnjmn/IgKUZq2NayQSZR5lPW/ej/sHSFCdmocq1yA563JdimA9apsoG5gGiBkSI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8jrwv0l0i4lpDyEspSXW14oPN06rz98SXLrTGOwwuC9RVdsgmM
	uCGJt7WZoHktdJKPqri8t1zKjR/q6fBDMfAR0R7KLve5lJWOki86eWN0
X-Gm-Gg: AZFdTZfjne2ZVXJYdlA88Xl93pqa12uhh6fKWZ3WlSJtrxGb6yZCHlPJjpRszsrBiv0
	8DTARrTdW9AP46fAAGrcikCqKWV+SkmdQw2iFe6MdnZWcOW8pJJHTvtTcOz/Fb15bNEOTPd2wjg
	hhfDdy/UTja17cd9733A+e0oAlC+Twotw8kv5ZycFbpwlzK48DIZOigtXqCu6bSed7QU8sr/xKm
	TCsWD0Iqe7Xtr9iiiyt2i2651yBxhKltdRYchG2Gqnqixose2Lz+oT9qSbJwO7Ic2XTm+LEbWyZ
	aNPBX5JROn9sFKudhiE24i3zp80NVqKzfJCPl64CHxEcf4JlnWNXosv6UXGiPyLNYIc+0SzxAnY
	vGE7NQvfjW37Gc14BnMLpraXtYxvCHZx05i02830yDJZAT6dlem6uM8uGcC3N+ykQOfqYDIQ/nj
	Kut11gzIfuZsJpKspbFjnkdkVdLw1MsRpwzXq9WuorfzkJBMEtYBw70QYAU+oweawaMW9x3eO7X
	X3QNOqT7qok2Vg4MPt0+465V3RvHu+CMAp9U95l8Hgs+q+1xQGsMHGjBdk141nh6ahyFme1hGUt
	xBp0ydZZHYGyGutDQ71U
X-Received: by 2002:a05:600c:4754:b0:4bb:7ad9:301f with SMTP id 5b1f17b1804b1-4bbf10aa453mr146503735e9.2.1796637232879;
        Mon, 07 Dec 2026 01:53:52 -0800 (PST)
Received: from skbuf ([2a02:2f04:d204:2901:9a7e:f3cf:f681:8e3a])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbf17160desm173148915e9.2.2026.12.07.01.53.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 01:53:52 -0800 (PST)
Date: Mon, 7 Dec 2026 11:53:49 +0200
From: Vladimir Oltean <olteanv@gmail.com>
To: Julius Bairaktaris <julius@bairaktaris.de>
Cc: andrew@lunn.ch, netdev@vger.kernel.org, davem@davemloft.net, 
	edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com, 
	horms@kernel.org, alvin.sipraga@analog.com, sdf.kernel@gmail.com, 
	linusw@kernel.org, florian.fainelli@broadcom.com, f.fainelli@gmail.com, 
	paweldembicki@gmail.com, tobias@waldekranz.com, daniel@makrotopia.org, 
	linux@armlinux.org.uk, linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 0/7] net: dsa: bridge numbers across switches
Message-ID: <axZ3u564gg6VdjZN@skbuf>
References: <20261206100504.1409651-1-julius@bairaktaris.de>
 <axWZAlNxFFH4Vko6@skbuf>
 <20261206230910.647001-1-julius@bairaktaris.de>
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
In-Reply-To: <20261206230910.647001-1-julius@bairaktaris.de>

On Mon, Dec 07, 2026 at 12:09:10AM +0100, Julius Bairaktaris wrote:
> On Sun, Dec 06, 2026 at 07:19:57PM +0200, Vladimir Oltean wrote:
> > What problem are you really trying to solve here? What made you write
> > these patches?
> 
> While working with an LLM on a tag_8021q tagger for qca8k in OpenWrt,
> I had it review the bridge number code that tag_8021q relies on, and
> that review and the ones of v1 and v2 flagged these. I reproduced them
> with dsa_loop in QEMU.
> 
> Julius

OK, so it sounds like the LLM used you to write these patches, rather
than the other way around.

You can absolutely ignore LLM produced feedback if it is irrelevant to
what you're trying to do. In fact I even prefer you to ignore it, if the
alternative is to produce a soup of words that reviewers will have to
untangle.

There are a gazillion problems in this world, but as a general rule of
thumb, if it's an LLM that pointed you to them rather than they having
real world impact, direct all such patches to net-next. dsa_loop is not
a real world driver and may also be used non-real-world conditions.

Also, the stable kernel (to which 'net' patches will be backported) is
supposed to be stable, so changing the locking scheme of a framework is
a major decision and the justification must be strong as well. Please
consider updating Documentation/networking/dsa/dsa.rst with the locking
rules you want to propose, explain why they're this way, and please
hand-type that part. It's not that I'm anti-AI (I'm not), but it's the
one thing I can ask to ensure that I'm not the first human reading it.
