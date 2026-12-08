Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729872;
	b=ouqPAkJ4ngrbbs8rewowUCUc7KmGrkRwTFF/N+M0+w0nPp4Z5TwyqTtrtACwiJDyK1OM
	 GgjNwbAVBHQNkVncv0Re33HAaAjp1hjohNSbDu5qZMlRNilp8LjoI+Z/GFVrWBPM/QBhI
	 5YaWxWUsyraitK8JBSnTiQ8V+HAZ/HBAQunAasxQKtG13hQfAGPsllYjavICDyzvimY1k
	 OTlnljL5iiQJQEYcAnWZZczztS6VcFFjeILSnfF5YtAhMmO6kgj4tEeKxiz88PCu1OnTF
	 V0yPrhZSyiNPDfYGucYlmNuym0994L8tm5JiRX5Co/GjoDc37iFU5LxexHza62HZZxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=IwEwVqoHbgkZrGwQPszhO/FIxojwx0Ty51kiUSiY5So=;
	b=N/Tnc25ZgEuHhghrw7hc5+0ONmarDognSYyKcGpgu9L0eanFhl3uujziKhlppv2p5ACo
	 GMsKgMBwLzsW4m3weZ2/4KAWqxcBc5l1JurYmzXxTeOYtFn2s0vBGZnHlz04mJEXbbiC7
	 RqYonlbI6M0hhA79qVU0jMcKHHrGWOeAQlEXeQVYNpafVPd2Xu6Kn8gf7lbywtm7G8I/D
	 kJnoLnyyrFsYeuh10fTVKRiLI1FVM9yH8wHCXtiRtceuZQxn0Ws3JH1vvzcoXixT84+L5
	 QEwF8IsUctL8tJ6GQzTg97G0JO3gaItJ7tpdl4BETHspUQ55+mt5KieaJyqHAY64I9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEZ5SCQ3;
	arc=none smtp.remote-ip=209.85.216.43
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com [209.85.216.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADAE6606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEZ5SCQ3
Received: by mail-pj1-f43.google.com with SMTP id 98e67ed59e1d1-3b542b4d7bcso1697150a91.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:37:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796729871; x=1797334671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IwEwVqoHbgkZrGwQPszhO/FIxojwx0Ty51kiUSiY5So=;
        b=KEZ5SCQ3kJGaMyIxXkQRZ96NSWigEywZr6fpQGcp53BPxeWX+6LeiqGAGJbk29pM3m
         8G++A8/brMfkUCgtum9TKqEM35DKzrpmvGfGlpmEAzFY4PSM7WLelguZjn+GtytNn+9t
         moo4EnkpFk2NpIvxrs+vtxrmY3kyHScXS21VyO6myMbwWr4SacWswa0s3tAHfbXgTs24
         02aoRwlHmHTnT93A6cY3daCfapMGg9/hhYK/kiZYoPTf0SLaEoEKhA22zt9Re7dgUrz7
         LH1qpeMqsU5UlwFHjzSveNnukC8WR1f2CJj3+wAa2VuYowrFScLlAMObRfWt7U+6JAYj
         khIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729871; x=1797334671;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IwEwVqoHbgkZrGwQPszhO/FIxojwx0Ty51kiUSiY5So=;
        b=rC5KYglhDoqRApVZ5TJlN70As65yaBWGQVyJbkWtK3XHbFTWrPxC+1U5NACBlbYt2f
         kc8WWTO8NwKyR3o3Z3ffiiORzs5Hzb0/ZD4aWENC8RKi7S9FnzZKRWzOLg5O9tVL0bPq
         o2WQ1B1b0nK9XULW83qutty6Rov/HYnnUFjJ9IAgOW2KkOWCEFpq23rY3PAkuezn8TRU
         zzQwqKG64IEIJDNBLfPBKZDbPV7mamVU5cSwZzhjOXnr4IlNasv4bNJY1FVCU88lepki
         URz3CYIVhlZ6JU6ZP/2bbfm1IeOxj0t3wa5xTDnKWoiBzQlWD+jKbALN40dv50n6V79U
         cguw==
X-Forwarded-Encrypted: i=1; AL+hErH/Wu2z8fhpdG97Io5OfembSj8zp0idmMh1IYg8SjYW0OnBIKcMxBpCoYhAKnFjoGsjRCXd1zuMcsRtfxk=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2nGzmCQybKzheTrg+jv48BpSV1eU+ZbeLpe4hBRrPF+iMdJiK
	WhuqKZet/uV/hHqfvx3oCmlXxCF5/vXfWZ0noFe3ZcD4PZwSwpttAgwQl5LfFPFHJ9uQRQ==
X-Gm-Gg: AZFdTZfyMrWodwDT7+o3BtbHxce62dbtpfqpU8glATXV4Fo03GWdn6WrnU2ItgYtzTl
	7ZhWaf12NmKMLGYnJS1TVsW7Sc9vNxItx6LB9vaCJK3gQhu5tnodxDsvIHK9BsZlyTYVNqiJ8D0
	BlmJAwR/UGFj4mK+0YGHh0FQ85tP4E89At9gf3whW7YjNlSE3iMtPFB3+sOKkm2muah7fJbCjjy
	hlvOspD3b+hv620183/RvU6mseHR/ddFztRQZExYAt9nSXbtgi1mr3jZ9y5yN3amhFmq5tu0m4w
	1wj687H/52rvsqKS9i9vIgCwRmgiGNnIB+RzUU8/00nlWQxOcc3FNWagLBTethB8MUdFBOnyv39
	AJ2p3eIpDQ+eDW6NtnrQ9ys59xqwdTVfTgdOZceq3XGCo0xfNxwmbjiy692Rg7zsuQ/WaHautSl
	TkMuquHT9qFqyzF3TG+cxEQh/21FCgRBEXB3yQz+DoXO7fzsrUSXHq45sHFUnD2oN7AZKtLbC+q
	Ws/q6JeO/OAUVy1b4jbth2LHGpFVlxJ0bNTr7C2Yk0y3tZCwPCjd/m1q65TziQfKJXNmGD6zy7V
	+J0tYUUlBpOQs7oTckR6Y+SRoAtLxXcNUtGcog==
X-Received: by 2002:a17:90b:4a84:b0:3b0:ce1c:e74f with SMTP id 98e67ed59e1d1-3b5e0636945mr12802466a91.27.1796729870949;
        Tue, 08 Dec 2026 03:37:50 -0800 (PST)
Received: from m3pro ([36.110.14.169])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce16711e4desm1002634a12.14.2026.12.08.03.37.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 03:37:50 -0800 (PST)
From: Harry Bit <idleassetsd@gmail.com>
To: theo.lebrun@bootlin.com
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	conor.dooley@microchip.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: macb: subtract TX ring DMA base when computing TBQP index
Date: Tue,  8 Dec 2026 19:37:42 +0800
Message-ID: <20261208113742.39658-1-idleassetsd@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <DNF9OEO3JZFT.2XAXAWLHF2SR1@bootlin.com>
References: <20261207155916.60538-1-idleassetsd@gmail.com> <DNF9OEO3JZFT.2XAXAWLHF2SR1@bootlin.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Théo,

On Tue, Dec 08, 2026 at 11:08:16AM +0100, Théo Lebrun wrote:
> Is this commit message LLM generated? It is super hard to read and gives
> too much info.
>
> The only way I could check your patch was sensible was by reading the
> code, then using example values to figure out that the computed offset
> was indeed incorrect.
>
> Please work on that! It doesn't get better the longer it gets, quite the
> contrary. Thanks.

Sorry about that. English is not my native language. I can read it fine,
but writing in English is very difficult for me, so I used an LLM to
translate my notes and let the commit message get way too wordy. I will
keep future commit messages much shorter and simpler.

> This paragraph is brief, clear, useful. It however doesn't mention if
> you faced the bug on Phytium hardware or not. After all,
> macb_tx_restart() isn't called in the normal path.

I did not hit it on Phytium hardware; I only noticed it while reading
macb_tx_restart() during bring-up.

> Actually, re-reading macb_tx_restart(), I wonder if we couldn't simplify
> it greatly! The whole computation you are fixing could be avoided by
> setting TSTART in all cases.
>
> I'll send a patch and CC you.

Thanks for taking a look and explaining. I'd be glad to test your patch
on Phytium PE2204 once you send it.

Best regards,
Harry
