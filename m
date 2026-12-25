Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212773;
	b=3Oh3zJsle3an8Q6fVS7scXU5DQKDZzy4PTHFZoXhB1y9cU+Ae6Ww1M6DlbgkSHcA24xO
	 K1gfB8PIxSzdtGHGSbhSUFBE0WMiX1Udl+5pBJvvYu1UJOoGNacycIiCRrynQ984FuV4A
	 BaizT46vvbz4/BxGHcS3/LB8FdfOPOdHzwk4S39kRyL1rluF0cMzeAmTl8eQVzB2Y+oVi
	 +zu4U4WvNigyNeBhqs7Am8PPdW14boQRAB0H4hsc7ZpSWzr/2H8PzPOcAvEhZs1fSh5bF
	 3TpJgda6pDJVj4lkWSklKKlyMGhPzYN8OW1Iy7wrseH/pcIrBu2JScniCClMwM/Wlgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212773;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sBuSJgZr4v8B1Xa8BoNAVqAYggI52LhjpfVhNq9nwf4=;
	b=thDE28qseenfuPpklEFNII1IkqMnv8Sv0idKQyZH05NFvy8FqOdlCnzvytjE0cnYPgEA
	 ilBN6eAwoZNFd202IkLCazbDK9Ezi0gqPptMUb1tHMDo0Q0ZOrbapyDSNq3lnTtxThcK9
	 NbLK+IZMwG6vZPHGJ8EC0s17INPuCghccChKoOpsEwtdrHiJf9lElMWgQtvhU6vuDg1GJ
	 81dEIdpbVJDqPuDWIMlVjGRYnbRUtdJeniy/R6atX1ue+5bqzl5H3+wa7MhCesJiknMkR
	 cK6gsH3UtXDlyXwN2CcceOss0wRqZIir+mnYGWFLr1AtKanZ/RDujnWVMV8GShqrBPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klRKZKYc;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E23B606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 15:32:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E23B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=klRKZKYc
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fffso4147299a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:32:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798212771; x=1798817571; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sBuSJgZr4v8B1Xa8BoNAVqAYggI52LhjpfVhNq9nwf4=;
        b=klRKZKYco+HuozERA0bM4gsskcKdUtd3hapwupkz4NzS6Wj8H8HQOm3vL6XxOvqtnf
         uxvUkHvsjdGRNHXTrvGGlK2pEGxpEJtV/xEFLLN23vPgh2T6mYCYwsVJ05q+6UN/dF3D
         tBun1mgUU/gdhDOj80xuRUsosFUUIMR48dx3iBNGM+iy9HotMFWHfGHBVY3sBaRxpWr7
         BPRi3IgfqSQkra/qJ5cF2IysGe31fRlX3VSs00xqcFduaUo6peHuCaWbnu4MEUDqYteO
         YLSDUYpdsPcNjLGsKxT++KJLc7w24/4yXpBzwTkgJqs6ySsgfgD3O4UYp/2PSQTv/6nW
         3zNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798212771; x=1798817571;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sBuSJgZr4v8B1Xa8BoNAVqAYggI52LhjpfVhNq9nwf4=;
        b=pC+rpi4IdoAeMOlRNHjb5VRl48RSZrMMvWDSD3BZzkkVanxEupANTRanJ3oMN1Wnk/
         qW0TVTtl6t4yjgCL2o1vYBs8KEcDSwBxmVMOJ/nOgsis6XXOyk6zbIifD0hvXrTnPWcQ
         w54ANhqnsDEANeKTrOFNn7qDaZoI7vIJY2IMw+UHHsoOeoJuK51XbBgQMjENbbP3qdnO
         bP6S6HaV9yfMsrE9E44bkosIYZuxMt20vcpcFItV7xxFaF/khf2hWrF/ZjjMlgveuovu
         cQrzyZgP2B4vyKl1mu3Itvxe5TYfZ5Vnl7FbOczRZGrr96YFszG1P+0cSRwZssnDChTO
         ajTA==
X-Forwarded-Encrypted: i=1; AL+hErF3nilq+nAqi9vxQQzb1hVeZ8Rf6lHnZClz3pdsFCSyzt8ySNu/DxsYuM79pn5Tiio49gPxBwxx+5smbGk=@vger.kernel.org
X-Gm-Message-State: AB4q+uH2qhvO2pLm6W5ha+k3QkDYBuXlJxAExWZsasi83YwAFOgLzk6a
	jCczWqzn5h5rTumYW5kKE5V6T51G4vIeoC/bn0+8T9W3Cl6KY8n+Ldve
X-Gm-Gg: AZFdTZdm6a7cnSmmBbh+bed7CL04iHc/bAND39jV/7sLHMOpsSmpvKOqitrKh2m5fAI
	53DHy/tiIhmuM6RPfSq/4J+WmFv3Gz5McUCqpAi4usBMReS63RdIQisM5sx1vFPdgkq3v268yOE
	ba52+3S6sjAzBgo+5S2KRxAQdy3TvzLYKQjRvGTNg/R/NNhHw6ixcSihu4tjgIbvq4H/YDCUj2y
	CpmfNz7QqfaG49gPBXqoCoxIKC1L8x5agbQPzBIxcRGSM5Z/iL2id1TZyhjR/es/yWSLEb7R+Tr
	b1OR/BKydGLDHJtyEYnEAwV6XM+qTS5hTipGvtH/s3Y1qur/4VhCKWpirejrMAY8YQKOxO/nSAr
	ko2yFASckHVUB5Yv9D72TlbTHlLFEibtJe8f3CCNTbQl06as13nveZqIWz9Ge/ZD1JBn8RGOBGI
	CbHheH7faz8D0aRo45jWefJ9SKjWJAA3ANCVPyhJ7QobCud+71ePhSpR2k1DdLS9EPt44U8T3ld
	iOqK0zJiFy1U5Yn2qvn16vmtBfyBGFdW8G9+Q3mr1oNFGL4KBNvG9GKDVLZYy++3UOTTf7B1JKE
	wPuVpBKPcAU2Ltu3Zw931+HZ5oHo8BB0sfK5fYBtVMcpqfiKYO1Xwrff+YesDueE1s0B6VzKjk9
	6
X-Received: by 2002:a05:6402:1d48:b0:6d4:5887:36c6 with SMTP id 4fb4d7f45d1cf-6d4588757d8mr4617341a12.19.1798212771329;
        Fri, 25 Dec 2026 07:32:51 -0800 (PST)
Received: from kordpc.lan ([80.248.138.39])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3f3ae0924sm2938148a12.8.2026.12.25.07.32.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 07:32:50 -0800 (PST)
From: Kordian Chmielewski <kudzo51@gmail.com>
To: Jonas Gorski <jonas.gorski@gmail.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
	netdev@vger.kernel.org,
	Florian Fainelli <f.fainelli@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Vladimir Oltean <olteanv@gmail.com>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Russell King <linux@armlinux.org.uk>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: bcm_sf2: enable assisted learning on the CPU port
Date: Fri, 25 Dec 2026 16:32:48 +0100
Message-ID: <20261225153248.982772-1-kudzo51@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <CAOiHx=mqK0O3POsw+Ku4LMmz4zLM8QcaQjbMc65Pw-VU7dBiUg@mail.gmail.com>
References: <CAOiHx=mqK0O3POsw+Ku4LMmz4zLM8QcaQjbMc65Pw-VU7dBiUg@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> Since learning is controlled by common b53 code, shouldn't this be set
> globally/unconditionally by the common init code instead of requiring
> both b53 and bcm_sf2 to set it? AFAIU only one fix should be needed.

Yes, you are right. bcm_sf2 gets its dsa_switch from b53_switch_alloc()
too, so one line there covers both drivers, and bcm_sf2.c can stay as it
is.

Florian, you wanted to send the b53 part yourself. I can send a v2 that
sets the flag in b53_switch_alloc(), or you can take it from here,
whichever you prefer. I would drop your Reviewed-by from v2, because it
would be a different patch.

Kordian
