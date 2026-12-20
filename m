Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797790423;
	b=pyvKA60TYOZeBcdVl3FABwZeCdIgz1hAvAZ/uhnNV4zBuxRn0GAXxHBAHNknvx5ktoiJ
	 xog9YXTi3B+k9kInwx8V//UyyT0ejVEZxPDadAmiO/mNxGOkO5/3WI1y5hIRBYir2vTv1
	 T8YxMkwaw+1WvG2NeXmOlERi6aqSVWAhRbJdPI9b+GMYI8Ufjf4owT6EReiR6RJfEUaK7
	 5x1yGToK5moBvMRtaylsZJyI3CQEeyuS8bUi5HCIgMJRJEGhWJ+yJn/yeuykxZ9wikunK
	 FzoPex503qvyzUURAv2GKIXVPCmRRYaydr6uuwRflHsSj07kapa84kUtimHhFaq07Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797790423;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=YrZBS0NQxkf6Qe0HQ+oyilu4ZbqYW3HQLjaSHiMk9CQ=;
	b=lKy//Z606e6K1SBwZ8TGDNKnmmAUdIvWZT3dSzZkqxG0zI9kY6i1J4PVot0DjIlcD+xr
	 jCcXq+qDyaILzIlzKlf2SqfgPGzS2JPBu3OQBPTsUKgaX0L6ulkKVcMKCsmzyhSqp0kKW
	 RWCjjVa1t8VXTH3mUe8cO+36XilO0q9WT1EBr4rWuBLCSC3edrgl8sOkHZFIB09RLqEvE
	 30ZkHqk8OioAPwcZYlh0HgCpgvrnPkjbk256IJJqi8YCQpHqDcuha3Z2rMJaMuOcNjYaZ
	 GUH+izVMg6xl2FsGlcafawBzHfyvxhgSrSm1VLXBm4zwJMLmaXouD0N4zvwm7s+yuAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kenhou.net;
	spf=none smtp.mailfrom=kenhou.net;
	dkim=pass header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=n7AY2xjI;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1ADD4606A32F
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 18:13:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1ADD4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kenhou.net
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=kenhou.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kenhou-net.20260707.gappssmtp.com header.i=@kenhou-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=n7AY2xjI
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-38aa67866a5so99451eec.2
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 10:13:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kenhou-net.20260707.gappssmtp.com; s=20260707; t=1797790422; x=1798395222; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YrZBS0NQxkf6Qe0HQ+oyilu4ZbqYW3HQLjaSHiMk9CQ=;
        b=n7AY2xjIC73tfWAZqbZt5w/kAIcCitUMPeiWjduQZu0CMhq+oSRaAra3p6cmKEtA0+
         Bm8jXsJubBB+Td7tGVVmlolyeDEK6OPQF+FydCVnEY1/25yD6y9zAuWDRma2Pmq0coI+
         2jmGatoExcaxY92Sd5lri/nt/TQHNOeKSg7yC2QrROa8oYmO2em/GX3ScrL5CjF9131p
         1wRM2xMsONLm7v0yAxKhAezMdCHtKOcXu/kkDtNhfronyzlQ9Mu/0XG+FyuUg5rD/rsQ
         1TNgg2j/HV9T5R52BRhUKy2DlK9kmru8oFrmjUCXI9MeV1VCQrBcljsj9T1k9E0hu9Oy
         MmiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797790422; x=1798395222;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YrZBS0NQxkf6Qe0HQ+oyilu4ZbqYW3HQLjaSHiMk9CQ=;
        b=VRMUB60wncarHve/ifD8bnuZkjkBPB9aB+JWwn3EBIz3yEgC9kZliuiNgWGlLTZfVn
         y5kzgfzMkb/y2SFy6zxMs/gtBXkhYSmMUXqGLEzgIeGN9nTN0ev+o3OOZAVOnnd3YgaO
         kOTOiqmwxLOY159RHZQqBLX9wf5/PUO1lhCL0sxwOLpk9j914ifjm5GfAZVITPiuBqww
         nZsdWYqEl1d7Y8xFAkZjo+zNJnqKjwhXUyeQqX6nrwArMsJBXvIXp+Tw0z0Vx/EFvB2N
         QpFHmOnCTlp8IVjhm4ycNU1IZkniKtMqmwwsDybndoRQKq8HeCpPT8XfYx0gKaq9Tix7
         /PjA==
X-Forwarded-Encrypted: i=1; AL+hErFcwwVP06+R+W1n2P2/EjwvFKfIR/xxov9jAJv7UVBgC6io6W4UUqgw019KFbVHYRM0ATP9KVpw0wdix8U=@vger.kernel.org
X-Gm-Message-State: AB4q+uGfvFPFHY1Ar7P2b7oUlpvBh+3oJV1Z37c19uRtmuU8oa6I2Iuf
	w2PUghdvvayvc8LczND/RSwDwtofL/Y/YopNC8pqAqwbIMo3VzQt50xSCNfHTfSA3bE=
X-Gm-Gg: AZFdTZda83yoZ7tJfWR4gpdaGW5fZJK53BdS6H9xFx4SjoFPQdRwap75Oe6xja6WXkA
	TmR11S+ypdrZ7B3svKzOZDumA/NbFMS25IYSsgYjKMMh2QBd9plOdBl7kKNJvZ7HkxzrLDXLb5z
	lCMP2MphP7fa8vqkIYU3XxLKjKe3hsQl4k9wBR7lxqcRPKz1s1JnB9jVVlazUCJVEIcD2XwJYHz
	586b0uqX0fVLVIf6BqXJNYqXQ5sPN6UH7tGEAz43vhVcRzJTPvVd/lpxdXIVjnpkwTAoeSBRJRF
	/aG+iI/Aszjvb3yDk591Au3witKzpAhRKbOHvwNdWk0qIwUBUWncQxjM0Fv7QeV5H/n5kp3shxm
	hU4A6/ShgoBe0hdK4U7KMpqXOHLRGTGCgKKD9+BugZl2IWqLGwN6ynlyq0ERn6EkUY6hxrE0zio
	5ekF7GIVWRh/CRw2yLlVr/XkAwuyhSYXv32Jp4XNzYwvgddQ8HdyscImdmPag+YOsmV0J9rbWsx
	DJ1xCyVN/vF7aUmm5gULvlNr+ybM0Gbf/L93YRKPxiK/Fye/685BO+R8/kjaZ/JRhRvnbHUmCXN
	r4KAwoEptFMsLh/Kq/L4HIFQ52swGS4Mbo9vcepb53RiABmYco67ecsri69dfx/B5CfOY9c3j5I
	VUam84L0olhWI3qMVdISJ529kVxzlOz+4ag==
X-Received: by 2002:a05:7300:7241:b0:38a:8823:f557 with SMTP id 5a478bee46e88-38a9a0a6875mr8717880eec.1.1797790421981;
        Sun, 20 Dec 2026 10:13:41 -0800 (PST)
Received: from [127.0.0.2] ([2400:4051:e0c3:e700:9032:18bc:ab35:53c4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a337b35sm18334666eec.12.2026.12.20.10.13.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 10:13:41 -0800 (PST)
From: Kenhou Iijima <kenhou@kenhou.net>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
 Denis Benato <denis.benato@linux.dev>, Zhouwang Huang <honjow311@gmail.com>,
 Ana Veto <green.koala2979@fastmail.com>, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6] HID: hid-msi: Guard against delayed 0x06 MCU ACKs
Date: Mon, 21 Dec 2026 03:13:39 +0900
Message-ID: <179779041946.1965787.16935089807882098996@kenhou.net>
In-Reply-To:
 <CAFqHKTkjV5VU37Bs7BVU7h3=XQUV0vb_39+b9td4iOmWP1BTGw@mail.gmail.com>
References: <20261211082859.97967-1-kenhou@kenhou.net>
 <20261215182941.774873-1-derekjohn.clark@gmail.com>
 <20261216104519.1032985-1-kenhou@kenhou.net>
 <CAFqHKTn5PZ1D1oTKhNGAnVmoE9zi4WSarAEOFKmO4sJTdV2EWg@mail.gmail.com>
 <20261219155948.21434-1-kenhou@kenhou.net>
 <CAFqHKTkjV5VU37Bs7BVU7h3=XQUV0vb_39+b9td4iOmWP1BTGw@mail.gmail.com>
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Dec 19, 2026 at 12:52:09PM -0800, Derek John Clark wrote:
> Hi Kenhou,
>
> Looks like you missed the message about be sending a v6. Not a problem
> but there may be some more churn. Trying to send today, but testing is
> slow. I'll let you know if v7 applies clean or not.
>
> Thanks,
> Derek

Hi Derek,

My bad, I missed your v6 note on the v5 thread. No worries about any
churn at all -- I'm happy to rebase as many times as needed once v6
lands. And sorry for the extra rebase cycle on your end, Ana!

Thanks,
Kenhou
