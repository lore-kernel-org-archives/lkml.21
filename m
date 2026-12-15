Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360051;
	b=ETkkIr8LJJv5AGleoe6MsTpZ2cJ9eTKXjRRU3oX9WUUfnV8mC3HQUo/f+2NlFBxdgRW0
	 N3hY1aF12lFmZYUhl7IOoHE8pwb5LVIh+cocCV4s+fr40VXP3DuDBXo+et3WXgEzk0EC7
	 MImU3R2PDcFa7hd3LIaqTPZSAD6Ti/6sBYAKr6+yhRCyW1QkpBF3EBM8H/631NkRjk737
	 Uy2JRuJB5NMqoC4YFPukRnAiUpOx5Kxx2aylN6v75sFA+0iQsWtKq9QGPel1dyz5/kOH2
	 zksM58jTZHqA5EvY3R2JkguwYSYxWlqWXlQZ6BPergo5QXIHUh6wm/RvhiTVRbq6wKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=bpEXbqhQFF0Z3nNBYG8J4N6/f5oqWMzW9vK7l9/KDAs=;
	b=0Te/RrjZZ+a86XzVZAwnLoEcfVa8SVQluvqQMuLqxXQQB9HFOqtCm5Zmz6oexUChbs6T
	 5keyn9s8TEYehHahAjwNyGRhh8g4t0ZYVjRA+PVbJ56XOag+zAMamEdLdO2cjYuoJ1d9S
	 Qe+sRRFLy5mNI8Kna00tj7ncBnf1dC+EEwosssQ2HiQ1R+dD9qpNNUEoD0m8g59KMuJki
	 2dVpbsvoTIpdGM/4ORasc61NgG4y2KxPBIWeo37PERYscpsaprawD9vngtHNAAio3EZen
	 sVmz+4cmWZudVdJuqf9zjmpug80T6LFPmkdtalbw84mCCcXTHY897Zi9vCGXZOKoL4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xjvdbVVr;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAE00606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 18:40:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAE00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xjvdbVVr
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a357b1c649so854852f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 10:40:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797360049; x=1797964849; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bpEXbqhQFF0Z3nNBYG8J4N6/f5oqWMzW9vK7l9/KDAs=;
        b=xjvdbVVrrOuhyqSYzxJ4w5ljsWcCJGnY4mOma/IBakuKo9mw/NrBC4FwB7WkU8BBH6
         56ziA2OJUeeOVn8Xat37xlfUrQ34PhBEBLd8X0sE7FCU9hNA9q9fu4miWE72fhsAypx0
         e6sR5GCCao08TNyIZvCzzNhJ91gHyZrI6YkPPsNrc1TB6J05DwLKHMCmgpHjU58qMBvl
         rG09XN4LVXSw4GASv1jBPMZjiGRhBmBsxaFg02FOscvccJEvBpGUHVhbpwaHxccbLg4Y
         jJOjzCqvWNDNdR8m5KC8FDpo1PAbtDU5CX0+EjwgLlRlG9PaG7nrKOs24xL/iWoBJ6OD
         BZBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360049; x=1797964849;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bpEXbqhQFF0Z3nNBYG8J4N6/f5oqWMzW9vK7l9/KDAs=;
        b=ar/ECIpAJWwirRsWDd0bMenBqCs5ICghmo6WjCtBb1ZwWXdXJwIhFsZ4sDE61TaVZh
         46He4PZUh1+hTqbOyBum96t5awF6rtOQnluT3QRKHryWITXhiPsn4VGbfKY5bmINgGGO
         lXP5GA6iTFIG96umYC/8B+18TH37iKNQiY4EkT4GenNqzz8uz2XHmFGwlXlwjBqFSL8b
         kau7Ib9vFx8KRhCjh+bpbsZiHCJyRnm7Rb1s3/V84khwxhg80h9htmCR2zYwOWvZV5Xm
         Ra7sCU9CF1A4ItG0f6aozALCXpv79Z+QUQNbKaAqE+L3ThrCcLV0vXyt1B4+WXSJ8u3r
         wa2g==
X-Forwarded-Encrypted: i=1; AL+hErH+znR9zC6itWa50KRKq8e0QxEb+0CcI+xW0o+WmFRkfqoEXcnJXLyndfjV+/7YUBFgv5BZFWfbQiHNCXs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEbnkhxJjijkv/G1WP/X+BsFAPxaA3LpimeETNuOn5dTTeprP07
	2BMOt5d3hhNOp50kS6AL/oTzAkg/7bHWxBOO3ZMtKiUhadLksj6OS9PO
X-Gm-Gg: AZFdTZcqHEfa6fhaZcZUaYl89PyNkKTfq7jbskdIx7Fsh7wpk4bO3M0ky6WrcfLLRdh
	mSOE4ZRxsK/zrT6bxbhl3dNhlT0yt2ua3w9QlnDz9fgeYw8UmSfQGVuqO5YB5N8OHhChod8b8Re
	iV5pzB1hj2I46A6CRcNISI1RZI49a4rTu8bDy9uDDAhrTLLf1YdN5PKzDxUXkqRijMdeKankXF2
	eZABwG8Al0lvTMrIZZQfty6UBN6zNEku//deIvVhGk6gxIJVR+bJtqia9GJaCIzQgr7jFjdovcw
	6m9vdXfbJbSIn8EeFKlZ3sPTrtDUrd7XeXHmWeaFqVxqFEI/nfI2FuhICMQYoSOreM+h76bfiX4
	6PRVa2hOcBv7u4+ZF2gMP12PaG3fT41jGbvHcN6zqhdaQTzPQ/cbwYdfcztrseP37nlfG8LQ3gG
	w+yskXAJYU9XDcjRTJdMK+FjN8v/guHVxN6lr/cUMamDlI2ib6qXVhDqkAUMmzu1vRVodwAnlRb
	UmRhbE7AdjRr4iOoRtWz2aZeaIny4V1Q/NkRFC9T7FXb5HIsXsBibnV50iXFhVtsjlTIOdU8wrj
	QOqFmM8JCYfsjGwbkjcJ+6Otx0qgvrn/OzpKztz/DaZiJUufvjVo4QPsMP8YDniS+w==
X-Received: by 2002:a05:6000:2201:b0:4aa:2bf2:4d98 with SMTP id ffacd0b85a97d-4ea5d282caemr158776f8f.29.1797360048482;
        Tue, 15 Dec 2026 10:40:48 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5848aaf3sm245080f8f.2.2026.12.15.10.40.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:40:48 -0800 (PST)
Date: Tue, 15 Dec 2026 18:40:47 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Andrew Lunn <andrew@lunn.ch>
Cc: Tarun Maddipatla <tarun.maddipatlavenkatasaikrishna@amd.com>,
 =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>, Andrew Lunn
 <andrew+netdev@lunn.ch>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>, Paolo
 Abeni <pabeni@redhat.com>, Conor Dooley <conor.dooley@microchip.com>,
 Russell King <linux@armlinux.org.uk>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, git@amd.com, vineeth.karumanchi@amd.com
Subject: Re: [PATCH net-next 3/3] net: macb: Add automatic IEEE 802.3 pause
 frame transmission support for GEM
Message-ID: <20261215184047.700c7496@pumpkin>
In-Reply-To: <a713c73d-bbb9-4d5b-ac6b-211dcd805229@lunn.ch>
References: <20261215103115.3694808-1-tarun.maddipatlavenkatasaikrishna@amd.com>
	<20261215103115.3694808-4-tarun.maddipatlavenkatasaikrishna@amd.com>
	<a713c73d-bbb9-4d5b-ac6b-211dcd805229@lunn.ch>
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

On Tue, 15 Dec 2026 15:50:20 +0100
Andrew Lunn <andrew@lunn.ch> wrote:

> On Tue, Dec 15, 2026 at 04:01:15PM +0530, Tarun Maddipatla wrote:
> > The driver does not support automatic transmission
> > of IEEE 802.3 pause frames for GEM. Some GEM platforms provide
> > an rx_water_mark register that triggers automatic generation of
> > IEEE 802.3 pause frames when the RX DPRAM fill level crosses
> > the thresholds programmed in rx_water_mark register.  
> 
> In patch #1 you unconditionally enable symmetric pause, yet here you
> say not all devices have the ability to generate pause frames?
> 
> What about acting on received pause frames?

Isn't that sometimes entirely broken because some ethernet switches
propagate received pause frames to their other ports.
If that happens one system sending pause frames can completely stop
transmissions.

But if a switch doesn't propagate them they are pretty pointless.
A switch can send them if it is overloaded, or change the discard point
when it receives them - but that is all unlikely to make a difference.

Pause frames can be useful on a point-to-point link, but not really
otherwise.

David
 
> 
> 	Andrew
> 

