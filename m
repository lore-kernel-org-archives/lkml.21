Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798435789;
	b=1zwPogGBhM007Dk1N9QK4ASfYgtEQ+mqfIJmwCIx5+tJtYsYv/bNQ4kbLt8MYiizU3oZ
	 IxeoW9GtF9zv7rzt5OMbHk8b0TrfoEKROKq5LHeMgnW0ofn0FcUYVt9DVaknSXERI0aUr
	 9oybHcdQeeILBsIFwysp9FHIzXrSE4NZTcUhDfDaB0L9t2SFVJr/VOHGhS4SIn/Ks94FJ
	 ON4p0R3S3IOS5irXIMCvtfp/nt1EZcRqhMszoMbCENPHYODpCqHq+/eKU7xI8KMn2J3Bu
	 jC9gBrQlExPgEhVyWOXwPl/0HQUu1kJHXnc6mCACitCNdOOvpo37h8dzR4TD3IRNdMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798435789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=LufxbEDh2HxBOKfukrF7k7QKNHTLcmr2UCeJVUQe3LY=;
	b=JB1FAknTz3HV8UAOsP60VuEE3hAuBNsMh3XdXK9CPR3jYbFTFYI/MJ+pERJCjpyvg74H
	 YeitfKEl4Rx0THtGKoez8lQpkv4vs7cYll0Z9vb9KXwxYD0RPr+v7kn2utNvQm1XJde5a
	 IQ4o9H8U1qYdrrGUtXLtvxSIdkPayH1CgNz0wK4WHFboeHJofM0FE0XppglIx1Vge+opL
	 kLaMidJ5oodNLF3RYVIE8DO/Yp4RJkeR532Vy7FAogbsP1nvPxYSnGwhB1V60hdbgJ0N6
	 lqXQcqHH1niA3xqjaudXfszGLg6qCI3uHFHs13Pc9OrAfoTLx/jnynRMSC0Y1cm/YhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmYhASwh;
	arc=none smtp.remote-ip=209.85.222.45
Received: from mail-ua1-f45.google.com (mail-ua1-f45.google.com [209.85.222.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F61606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 05:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75F61606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WmYhASwh
Received: by mail-ua1-f45.google.com with SMTP id a1e0cc1a2514c-996eeadfbeaso2859437241.3
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:29:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798435788; x=1799040588; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LufxbEDh2HxBOKfukrF7k7QKNHTLcmr2UCeJVUQe3LY=;
        b=WmYhASwhZf30lqW83XZqB2P+XJqkESgfCG/611ZzwBhSxbX1eYxcYha+MMwA2fbOdK
         eFPFNs8gH7NQiG7JA+HzbObGc31hmpET++qVrhGKg86ZDhzIf63aAcsjgaLiOgW6cSdi
         h4L6xA5RwedW1wU9zj6AmKwA8FRd48722JwzVOmxXQ+IgFjs3kXJ/8n2LrJAFJoGPxOc
         s7zELCnxXn2nqz7BOTpCCy3H6dc43+VL9pUz5dzcZJ4v8h6AuPgnNHUVSZs43v5QEpZq
         KvV0jm8OYTqIF4GPigaru+ePVV7boKIQnswhw2uZmVxuOknwFT2DMiBcPPTsZlNpjy06
         kooA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798435788; x=1799040588;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LufxbEDh2HxBOKfukrF7k7QKNHTLcmr2UCeJVUQe3LY=;
        b=gHohU3F6gwwThmbQLMHN+TvHY4fN1pLMkhxcxrmw0tOgfHXlI413NSPZz4tU7bsxYp
         7tT/4K9GLzB1Nx3ix12JiNjh4FHTtc1vhczFXZxy/hgx92XJKVSFRppcBTdQqp4L1f/D
         bfR4kBL3kprAWlO1UJJmbHsBMDDf4GNr4pRS1+QxTuG8o6YySnzuAf/ZxJCB5B+M4Lp7
         V8ze3q9IkjZDYq93mY6LMtEM8zVb8Tpyd4rhsoLerGazpTqWAuSY/s+YGKfC6yDzyHUD
         17PbxfHgriXW7FIM1ag2UFTbQlYI4ilmFnnuhc5F8LSwlDrqwRRwgycbDToXkcN/zwQI
         6Ztw==
X-Forwarded-Encrypted: i=1; AL+hErHRTPJxf7fiiEOouPMLkQGke5fUvmzdhkdJ6Erq+DLoHHdaJ7VtXL1TtKfnZ5Ltv1GVmU1XZhP3RmmR+1M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNy8eRtRNnlMtVgkyTjSPO6JtoXatHB/NRGH7b9KmBbjDUdTll
	3PqATrUcGoa/Cwzu+OkcprpS6Vog90kZKoOFlQLJ3Oxv+M3W6hnfVxIZ
X-Gm-Gg: AZFdTZcrwXG61IWjYo46PJ/Ibkrd4JUnpxOigKOcdLV9bt/Ny7hc7pblF4SoXM9/7py
	rVjqb7U2DbAKTc4DzPi57oMBCcNitVFwaJbD3RDqQ+b5vJLXtLYWLls74mgDFWQcuEPjnLzeS/h
	nijnMcI00IVayqKKgwxuOVlJNLlfPC/5QEBmc+xHIhVp4CJsX7Eqs284OV88JHy9EcxNsXgaUfY
	HZON24S32CheYugq5yerCA+asAF5Nu+Go+zU8bpEPoFcS/FxiCQdx9Ucm8iCapAoIT9AdMQP+ZJ
	WRHqvEKpKDa8Dflu32Qii1mZq/oZfLUQr1mtX38dPtIjiD1oyb5ciXIPStzEEvqneso6sCGET/T
	lKKB+R1Fa91FGjTaUxdRkokCdHYDdkpfwTyeH/oHoAK6YGSw4CTR6wngug5e9iiKTPON0Av8cen
	NdYBzZi0ufIjPqslGpKucc3jj0Kce24pqi7YyQ31vGaPHUIRTItdHY1xiSZKm1KIxcQRlh4KHjM
	NwlSExbsiO/IAkm79Kh+nlgQ853MXfQYEZCYaqFiPG7xyKaI2NFVgt1nznSy0bt+1qsF4+A0UVr
	EIMtwgekdZiW/xIeGC2NcZVaJn9noVXUP5t6kusnLUkRKVBuE0ExxnGcdIwG+MrbiiMvShLfAMV
	l4YnDFOqznbk7pq51rkk6h7h3eoHsj48oP2g2oiICPC83+L4XCRYx5nimaPrp3V+bWlIlAtDBcQ
	==
X-Received: by 2002:a05:6102:2c02:b0:7cc:2c52:47aa with SMTP id ada2fe7eead31-7ddbfcad5b7mr6143278137.0.1798435788203;
        Sun, 27 Dec 2026 21:29:48 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd9037a9e2sm8609908137.1.2026.12.27.21.29.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 21:29:47 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sun, 27 Dec 2026 21:29:45 -0800
Message-Id: <DNW4A29NJGZU.1X208OLIFJCS1@gmail.com>
To: <luob87709@gmail.com>, "Bin Luo via B4 Relay"
 <devnull+luob87709.gmail.com@kernel.org>, "John Fastabend"
 <john.fastabend@gmail.com>, "Jakub Sitnicki" <jakub@cloudflare.com>,
 "Jiayuan Chen" <jiayuan.chen@linux.dev>, "Kuniyuki Iwashima"
 <kuniyu@google.com>, "David S. Miller" <davem@davemloft.net>, "Eric
 Dumazet" <edumazet@kernel.org>, "Jakub Kicinski" <kuba@kernel.org>, "Paolo
 Abeni" <pabeni@redhat.com>, "Simon Horman" <horms@kernel.org>
Cc: <netdev@vger.kernel.org>, <bpf@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>
Subject: Re: [PATCH bpf v2] unix/bpf: fix wait loop and ingress_skb check in
 unix_bpf_recvmsg()
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <179843191967.388.7807124409604389024.unix-bpf-wait-data-v2@b4>
References: <179843191967.388.7807124409604389024.unix-bpf-wait-data-v2@b4>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sun, Dec 27, 2026 at 08:21 PM Bin Luo via B4 Relay <devnull+luob87709.gmail.com@kernel.org> wrote:
> unix_msg_wait_data() has several issues when waiting for data on an
> AF_UNIX socket in a sockmap:

Let's reject unix sockets in sockmap instead. See
https://lore.kernel.org/all/DJHKW8E1F6PI.P3WUIG9DZE1K@gmail.com/

pw-bot: cr
