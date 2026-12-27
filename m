Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798359045;
	b=3nQeGGW7XLsNeD9gh82o9yEyULPz4R/2IzQMAG4F1J8eO7cT7cIIwUWt+AaQ2vqTlZiv
	 EZLzNUQ22zA3drJu9etcgBMAG5LAC0STa9l/h7Rx1+oRtBxQ1u/1F6H8DOe/G16gwT2u0
	 PS92UX5PwnSuUrKznXUQW0oSIEzAfdxnO6CmlYDK62497acfDVnMQ8EspGhpILfzdwVt/
	 k/djnbHDi7uBlvkU+6kQlRFOUXyScHOXUv41U7V5+yu5+QJEFCZvt4GVV7wCJBwkzRv7J
	 tJddggsVK9vDp+Ueg63v2wnZmVLPzeOPQjNn0ejGcQnD7qViw8UjLWL7+dvWmxinEuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798359045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:MIME-Version;
	bh=cw6POZO0O0CWVQ132tpQGZdZGq4kTuldRirvmWWOMb4=;
	b=q1SEN0DlxzDoGrpNyM/H4/64DZJVumhviQSUJRQWOIzD9t6zWq0rWn/fjc93fIipSfjt
	 1ydeeDk2WU9PHHvAdc+0X/+PDECMd9RJc1fenbUczfttL4/cWrLq5OSaNJFIcr4xKUMb/
	 fmcWGMvuq9VAPHlzQ7TQisUQ2THM87RXVCzAAP7FvXCexTjbQlZsUAClrDrLaExv2PjEY
	 ufDs5Egh0Sh5REcELi5xmcIhiWDAGNgiE0fFMrQoaCBfRxv5Qpos381rYdkH8LiYyQflt
	 9ASLTCPXnMqqEqJKiOdJutEJwz7wAgR/oii1W5cOxf7vm8YDiuSWPo5NkODhYhC3nXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L3VLvpGj;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CED5606A31A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 08:10:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CED5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L3VLvpGj
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso2783716a91.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 00:10:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798359044; x=1798963844; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cw6POZO0O0CWVQ132tpQGZdZGq4kTuldRirvmWWOMb4=;
        b=L3VLvpGjACFi0UhGvUXNoy++wC/3DCRwGj6e8gf5TjGul4/A3axRBg2uz6O4DNYrpO
         jmq6l55ToyWW9PEFKfYLC0NH9NBa1Tnf1hyvMOBUbnGKXVqZXfX8DTVzT1TU8B8vyVXk
         Z9oc7T7nowjJnj23AoHuFqF6XwTpzWYm2x7qPnRFf92seaeETzZLmHC41Nt8b1kWLoFU
         /orhaxPcKpMQ+opb3GS+fncZ11oOrsPd2FZwnuEV1Uy1fk7T0M3DuQany05+LK7aLEAy
         sSTfbsm9eXuqpztlrwV0sdVcemRuGFFiZ51yRc5Cl/ZPiSQ8fD7jwHc4tLrLar58P5dR
         lV8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798359044; x=1798963844;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cw6POZO0O0CWVQ132tpQGZdZGq4kTuldRirvmWWOMb4=;
        b=TZP3chx1Rl9uy2HQn/SLJXuL9UoQAdxaqmC2Qo/KKib4xT7V905kx7ABXgfspn4CEP
         vWgQxsjq74rBct901P9WNtzxz6cAJkrJMKLOx6sWaqqlht7T8vrHmPYU/AqHoscDsVui
         krmcVl3c/qKUP9m0/Ft88IN2t0tzlqoyMhiJTJmBi/9xf24gkE/8Uc1FWwCuYY/bD/c7
         hT5t5fad3Tjae91sQ8BNpPC7gQHo4OII0cMnfvrnjb8/Jwm+igdNpHX8kkPPIsaEnd8P
         amGLzaG9dyENU2SmtTV4bxs3L0sWm3TctdUeez8HHuTCB/IdtZk07yNtmea2a/WKycIJ
         SKmA==
X-Forwarded-Encrypted: i=1; AL+hErFTlZyOdvgx8S6SiR1kGr7j5WXhA+SLJGg9o7B54DT9SC83Or0SpB0JQUaKjTWYhuG8EOzb5iplxH3fg00=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzRwnjMwYdrmiisgt/Bp91lVLKQ75A9VFqESEfaWggufgakTMM
	1NZ+9ZB+W2xYKtgbRO/WlKOVpkrdW6kt1qdjwGpBQUQNwNi/4IoP8Yf5
X-Gm-Gg: AZFdTZd8whCW3omjyevKFs7+V0UMsZXXFTI6DxYo5OL2/6aZ9pM6TD0Gg+fZZ0K/GbW
	fAw9U7iEa6wFydqVJ8Xt6ezpr59YOS/mNnJZIUTwHODYOV87WzwzrSL77jx5gQXxeQ31MN0280D
	Oy/8Bibw8g0oNWC+CCuU6amE3eQeIX9SzB9WDJygF+U4PT1U5IyazvUX6A2tBLIggRzBNQxUez5
	pWAACK+xe7InSAjB1gsZg6UB1mIbVLx5xxnTKVwwxNjZ+4gJiNWd8LOotrW7tTgbTB/fIcFsp3F
	Ht4MBA3QwLKCs40fOxKfDdYkv9pYJL1B1p5VVeJuF8KqsnobHZqvYlcUJvZnxuZ3Xy0J0ZsOqsI
	K2VqI4tKQLL3XeIyfkwbI2Pfwpguq/2eWLlTFMm7ERFVN4Y4IM4/+Pn0VqS2rlqAxdZ56eH3uff
	7GDJcb3ssDoyvZGewxQVcqmo04yH2x0RMQZi4t4lBQM0X2q+fiqSpZOLydShV613zMlltgiHa6M
	SWKp41o5UAVlYkMZQWECtCpdai1AKP+OgWCvKVtq7Vhexj39LtoYKePz4CN/lyfcAUi24swuppO
	w2ac6hXihx9VTIitYA2+BANplt1ljNnDJVCQkzOnqVFFGSzoUJfALFWdcNVunQ==
X-Received: by 2002:a17:90b:2641:b0:3bb:8bdf:e30c with SMTP id 98e67ed59e1d1-3bbbb48d88emr14147324a91.14.1798359044473;
        Sun, 27 Dec 2026 00:10:44 -0800 (PST)
Received: from [127.0.1.1] ([2a01:4ff:2f0:3b85::1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm17781732a91.4.2026.12.27.00.10.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:10:44 -0800 (PST)
From: Alex Guo <alexguo1023@gmail.com>
To: netdev-bot+sashiko@kernel.org
Cc: vikas.gupta@broadcom.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 bhargava.marreddy@broadcom.com, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v3] bng_en: add the 800G CR8, SR8 and DR8 PHY types
Date: Sun, 27 Dec 2026 08:10:38 +0000
Message-ID: <179835903826.1302913.2545874710097389826@gmail.com>
In-Reply-To: <179835550903.179043.14062134097661684885@kernel.org>
References: <179835550903.179043.14062134097661684885@kernel.org>
Content-Type: text/plain; charset="utf-8"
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

> Can this mapping make a DR8 port stop reporting 100G NRZ, if firmware sets
> the 100GB NRZ bit (0x20) in its speed masks?

Yes, if firmware sets that bit for a DR8 module. I do not know whether
it ever does.

100G NRZ uses 4 lanes, and ethtool has no 4-lane 100G DR mode, so there
is no correct entry to add to the table. Before this patch, such a port
listed the CR4, SR4, LR4_ER4 and KR4 modes, only because its media type
was unknown. None of them describes a DR module, so I left the NRZ entry
empty on purpose.

If firmware can report 100G NRZ for DR8, please let me know and I will
handle that case in a v4.

The link partner speed mask issue was there before this patch and would
need a separate fix.

Thanks,
Alex
