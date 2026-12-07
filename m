Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796653134;
	b=KqIZi+a4AUHzdubRHfnDRYqTlRItP+RmoG90ePWPS/dHNWyNplYWCqbkClS5yoJySPRU
	 uIuCQbbx3ZU8KF40Wst9h5K3c17E8nQlDAMpOc4wG2S6IcrzHityZLwTIKJ/ncijHtK6H
	 pwBeGgwKNUC+DhoHyc/f6YvgrGWpKVsZ9fkVNdxZ7MK0bCpu3IpxebsGhT7LISR1o/QSQ
	 lTLnJxl+/btqVxaE4b2N5+kIxPolRchDPihzVvjH+geCg0FGBETpUznuIDRMI6dYxSxKp
	 XccZvfLS7iDDJIZ6P32Pht/E6qpNCvS82Ke9FK+H9yoI6zWyzESmJIolVVMUvfbc/Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796653134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DVLUDdpIjCA+hW6qooQTKGaBbCKxDH41SXbOOf/o7Oo=;
	b=qlZXmHM07TspG8VYDR7bp44Evuf/l+YlHN9ZrbtEi5kwygX0Qy7hskT5s9WUlQF1+XFX
	 NCWP9VYa+P8HfDCHU+n/mqPAceHPYeB31UwPk0K4fuK6sKgQXw3djCUIqhEb5pZ4wIaDa
	 gHs5ehYwSR2V+mY9nUZmlgqC5oDqEAMFrx90SyJAu9zBXftTzFh+SqVGDz2gxMPtuoDbs
	 FTXj29V+66I0trvJSfe17cgCqt6FNbAWozx4YmJfye4Fr/fb22oRgz+8MbEaS2AvC/6O0
	 AhD5HkxXSZ2ARs14GFhhyiuEyVxkGB3Mq5tsFcd00E5CsacoIE0t8U5DlpWErPCd6kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpXdTgvU;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53D6F606A681
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 14:18:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53D6F606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fpXdTgvU
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso1300785a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 06:18:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796653134; x=1797257934; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DVLUDdpIjCA+hW6qooQTKGaBbCKxDH41SXbOOf/o7Oo=;
        b=fpXdTgvU+d5ccs7BYjLlT6uvnW0KwtR7QsSf7zN/s3BdAxAEQjvGgXzklDM7zTwXzY
         BZJy5mK7FYJBwhYeHXC2N6mZZ8dBJHuswZaFXmMXQ4evZN3179A0T8MVUB1MHEzzMXK3
         WwlYYZVGSj1RmbIlWnZf6jE4yQnk89TBhG6d8QEcuzYvnqiK4ccfrf9Q1fomwyLljheC
         zFgnifuZ054RCf/yE+0ZqtGTk35lnd23gGYkV0fmHbHVJOjK5E6my58ICiQsN7QM/xh9
         9+RkW0wAjPuhnvNLBiK7vYOr7A59MTrUO3ktA49fYiR4hsPiaM5c9wpVCI6jemzRFBNc
         UTXg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796653134; x=1797257934;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DVLUDdpIjCA+hW6qooQTKGaBbCKxDH41SXbOOf/o7Oo=;
        b=U/OGy8cBxC4L7oi7zL+cmBUynIkGGzVB//FKMlt4desZ5uZfHCtGKvOhR7c63XvYQE
         QzfZpUoqK2jovXLBKxvsd1kp0YXX78XWWhQ/BPgJAxRn4aJhCis2ji3+uZA5nle276iP
         MWbiXsAh9nPGRMMtgY5Bft222QpfW/jnMFR9fAQ8NlXf1qsJvzC+2HknppJfn5ssHDpL
         2tjxE+GihP0bAAPbYYjjseJf8lXQbc9VYc+unxXdHNaUM3RCVIU8DHb3+181WHZwLvPN
         ZysloWElwWSEoUjfQfX2a+CxVD6KZ3PHJRCd3hNctH3anR6oG2vTvTwSdYTNDnI9Isbs
         ONrQ==
X-Forwarded-Encrypted: i=1; AL+hErEnY8bw4rLBBKKz11itQFG3Buo7lC1lI7HzE05T2WY+tGyDmZu+LEsD0Z8dZ8PsWMCxZ4fk7JAx7B3RBDs=@vger.kernel.org
X-Gm-Message-State: APuU4Z8/4SNX9yduy5FcL1uhVNlRHV0A4fGpGAJcZjMiaH5WgbNhzo3D
	L8/PGpSjRBvNflOr6VL/5Mb6ZyIKjeASt9bN+i58TlM7Be/NhXRggBAt
X-Gm-Gg: AZFdTZfLqlXzFFag5oFMDzcQ64gUvsCt6mSL46q0IEqMMe2KHYPlwXmT/MStmng42Zl
	6zRWktFm+6Pz7EzGjuKOB2RB/47IpLtWHP4s/6+ekiThEA8BItmjGB8W4zHk7SmurvNsWk0y5x0
	1S1K1OtJ66mNzFPrOdomdH+UBUgmIPiMT9Av40N5m3YOlWuykI9z+9Q+jO/xn1VSMAUTK/3AUuP
	EOtxZOK0/yMxzvdMZ8jFXmtIA1kVI9Etd5j67I+pVTGHcZjL6qyDlfmSi3W47+2I6m9VXwfp6ls
	VPbiQlifU+k/PDb5m/LLQXoKESrx3v3C+9wNhjpSFmUQ4EYYE8GjmBqG469wN0f3k5vo2/88gDa
	1Eksnm9ke3s1KG4QDlJVK+GFlO5JsbwgD9bAH3wlzvAELPVUpcXG99tusOpP1NWshlcLFnFzG1o
	M5x2jH/Bsz9ZafNrNrD8PZLciRzwqNqRLFvxVHi0/5qgzZ24E/Z/E0mmu1OiDxCuEq0nDtyCB3G
	n+vBajPBF91zMbigsqmCtUEbnU41LX6xqsSEmiaW8Dcl5XURvCTU2kL72uLySIW5veUBdRw3UgR
	y1mZPRyRy8mv
X-Received: by 2002:a05:6a21:6111:b0:3e2:aaf9:3a17 with SMTP id adf61e73a8af0-4156173ffc5mr10394244637.25.1796653133557;
        Mon, 07 Dec 2026 06:18:53 -0800 (PST)
Received: from plex ([2406:6d00:a27c:4200::7be])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1237e81c0sm5085334a12.26.2026.12.07.06.18.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 06:18:53 -0800 (PST)
From: Chris Scott <gilroyscott1970@gmail.com>
To: lorenzo@kernel.org
Cc: netdev@vger.kernel.org,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	matthias.bgg@gmail.com,
	angelogioacchino.delregno@collabora.com,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	pawlik.dan@gmail.com,
	zhengping.zhang@airoha.com
Subject: Re: [PATCH net-next 3/3] net: airoha: npu: use coherent memory for mailbox messages
Date: Tue,  8 Dec 2026 00:18:43 +1000
Message-ID: <20261207141843.99971-1-gilroyscott1970@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <axazK1i6rGKqvSIs@lore-desk>
References: <20261207120955.88611-1-gilroyscott1970@gmail.com> <20261207120955.88611-4-gilroyscott1970@gmail.com> <axazK1i6rGKqvSIs@lore-desk>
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

Hi Lorenzo,

Thanks for the review.

> why do you need to use __airoha_npu_send_msg() here? I do not think you are
> waiting for a reply. I think you can just use airoha_npu_send_msg(). Am I
> missiing something?

airoha_npu_ppe_stats_setup() does use the reply: right after the send it
does devm_ioremap() of ppe_data->stats_info.npu_stats_addr, and that
address is filled in by the NPU in its response. With
airoha_npu_send_msg() the reply is not copied back, so npu_stats_addr
would stay 0 and we would ioremap address 0. It is the only SET caller
that reads the response, so I kept it on __airoha_npu_send_msg() and
left airoha_npu_send_msg() without a copy-back for all the others.

> can you just move it in the for loop above? Maybe you need to move even
> dma_set_mask_and_coherent() but I guess that's fine.

Sure, will do in v2: dma_set_mask_and_coherent() moves before the first
cores loop and the mailbox buffer is allocated there. The DMA pool is
already attached at that point (airoha_npu_reserve_mem_region() runs
before it), so the buffers still come from the pool.

I will wait for the other reviews before sending v2.

Regards,
Chris
