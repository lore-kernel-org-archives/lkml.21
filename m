Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797089048;
	b=w03IXKt8r4PkF/GvodKnKchhkEQQUZ/rVtGrsP8AOH+TobueJMnxMqE379pk+CXuaEv3
	 9p/BCM+5YexCAF1JAqvslbATdg5nw7jEtq05unRSLzvu3RY/hALFpxEdgA0QAbhikVC5v
	 n5pdWTA+eSMW7YSMOAhv3dj03okhH0fJ10V+qjJOzBIODNzn1/0gIE8emJ/UNUrBY/Jxw
	 bJKbapFwkdYeV2BytQJ4YLuGvAdBIs0VV05XPkPzJcaekn4V7/+DJHtaI2LLpeBp95wNb
	 fYVU+K3nBvHl2u7xMEwkDxUo8eUYuphJZtIcyZmPywrLsJgkuXovd5sdh26J2aTdB6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797089048;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=YOKesQkSLYNMppXeBx0PzOk8irXqfv3EsPhx2iaRfr8=;
	b=Qq2QzIU34mrxp92eR9XmsEKMyxIc/jluPHg+K66YoHii2e61UiQWGsEVkSmhTwJGLFyN
	 rb0NIK+QBU0nwOodzUWqx+LFgheU6aLNJjVznFs+NQtA7pZPhYtgTQWCRWWViwYmkgda0
	 HipRYkYgTgvgKz6lJB9ClYTUuIUPRu6GeMyqI0oD4K+rGFWRMaGtg1Yk06FyS7DjH0HN+
	 qJIa+k+KK+orEWSDSYQHzPfq87CNs8J50fNZv9w9+mt3hr37hYUao3Fc1s3Y/HEm0tjjR
	 WnxFBNWSuR4kJHNcIJmlb5OYG5eTxvLeCf9Al2R26XIAqzo5jIss4weKniUrEcN5tCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TtBKKLvA;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21185606A686
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:24:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21185606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=TtBKKLvA
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c521de65d01so314350866b.1
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:24:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797089046; x=1797693846; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YOKesQkSLYNMppXeBx0PzOk8irXqfv3EsPhx2iaRfr8=;
        b=TtBKKLvA43KqyW652WD6IBWqZBVvTG3f8bL0+TPi9+/Acyqp9hvK/4dbMLokee0pS3
         3ZUnc9C+8zhzzx2sv9rka/dIOHa12cOoI2JEwbTnzrIl1EbQBVJMvFih7QDj/NUgJVzH
         Y/uzXY/bmfHUYOwjwlaKBYTYhj/bvaSztcQDZfhZYG4dM/7OtpbEzm63YYGzEp6CaS+F
         7dKatRakRgd9q1+UbEImB4ACbDA4Kgx/eUu5BNmivMvhUR2mn2aywlQ3gnW2BWVavjOq
         Qg7HQ4jz4tgGK7wQak+A2osDNU0n6gUVM1wXUIRzyKedKIrouLoKxXTYfHAYlLidG3qQ
         2OUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797089046; x=1797693846;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YOKesQkSLYNMppXeBx0PzOk8irXqfv3EsPhx2iaRfr8=;
        b=Et23nQjKs/UU/KavPnJ0+35Q32lqK/64ASVIQL4raTbNcibgV6lLWYzWeH8FeqZ904
         FasUhkLyCtZTWmMXLD6Boci9hFopruHDNTedQp3ci+JtBWru1+2nZudngvSmmaWIWaqi
         HS2cwjaTUNkVJMzky9/cuoWpSc01CKNnyizsm5UhlYkchmdc7prOZ7MSixHl96AmS4uj
         ehXPZEtPhluB712BhMo2xWJy0SOOzx8LaurpEEciy288Xf8K4fgTigeb5q79OQxjOkDQ
         ndCMmLlFbPjSHt41rFE647BNXKNPPc++nnIX7zaA72wzVKj5a0G1roiQUv20pWute/16
         XZHw==
X-Forwarded-Encrypted: i=1; AL+hErEPZSyNtkRtGfot/0IsWyHOatfFJFtAGsr0XmM5Vo6yBq2mI4+Kk01L1j6sQE43YNiTBc/njAQt3KlvZk8=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+pPKfRpVEv2vNt0LnmHBUAqkjemfAUw4n770KXCbY95wqUoiz
	z7b007kFHLczO/5Vyvo3iEwJ8umU+IhS0azeBrPo13v/tXTuWknlL4jeZLf9dEugTg==
X-Gm-Gg: AZFdTZf2pXv93aGqpBNxdyXTOW/I2cGbsdeW0Q5QQWl95KIQlEaA4ZNb291zUzRln/1
	+JcLZbb4V2MLoQPFeAdjAerVRPuPoVCudK0yq4IMJVrdihNjN4rvn6xgWwiZmN2yHW5qIFbDWyU
	RwL4U91PS0PLJQM4f1i1RjneaQdtMnGjOQdhcpHOyFA1wcKFjD7+2gpo+HjGuyFExw9spytbdLN
	IQqryxGVw6XJ5P4UTF8sc730BnnV2PjmIdD4d8twSsL9rClOj7IxzudXdwOA8MUQTlTZ7dP3fB0
	hX2WAJDf5axhm7GgiCdcHxDzElicWhChMNEAtD/y5mu73Ffx+qluYVfxGpd4ir7jKeDoyGrT+SD
	FhBEkXAkjhAAAxVci3RSxVPpWbw4aq2nFFyqmZu1Dgi/Cc1/axlObrq2MiZZAXoQrCt5eZPyNUa
	fB6tsCEypb6P2y1jao87W9ZPTORXFl7PU/UrWLzH4elpi6ImNU5yjB/qofFdW7ixLlxoXsiOCVO
	RZeGprJy5jV3ixKG2+9ttyeGGyD556C5AV6FX8WTkmTvguU55K3eB5F1DzsIXsSw+uX/uouZEqz
	ZSTIPG6GYIKSUhsCw+3AMBOGA1ATX26ExXAFgovhDOTcvO1cYwtylDEXxSlYtxC4ywCVxzxf0Ji
	C4cQS6Ut70UboMv7vPZj+XdHkK5mtBMn2m1egrOCre0uCCm0Yc6vC+wG4bvhAAL2U/8zlqUF15q
	7rQ9gvWTaP6La6/V5notdRB1Lk7ca2z7rfY4FVMnvg/a5vHjMbXqfrQFYY4HRYbVqr1Dji1Gy6x
	f6jVHi2kKC020lWmE0w4BRiozhohf9GiTDTUPU9BJXvTeqnY3Fvzr5zP0pyloSDZJGTxA33cSnT
	K/xLwJYx5iZg2sB7NZt84hwfl2bIVle34RcgJgLBmSM=
X-Received: by 2002:a17:906:7315:b0:c55:4376:f908 with SMTP id a640c23a62f3a-c55eddb612amr113166466b.27.1797089046553;
        Sat, 12 Dec 2026 07:24:06 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (pd9513e7a.dip0.t-ipconnect.de. [217.81.62.122])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d09931a6sm203716666b.39.2026.12.12.07.24.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:24:06 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev-bot+sashiko@kernel.org
Cc: andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	shuah@kernel.org,
	qingfang.deng@linux.dev,
	gnault@redhat.com,
	bigeasy@linutronix.de,
	26031212468@stu.xidian.edu.cn,
	linux-ppp@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net-next 2/3] pppoe: transmit without the PPP channel lock
Date: Sat, 12 Dec 2026 16:24:05 +0100
Message-ID: <20261212152405.1188163-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179605359860.3146.12572744025587000630@kernel.org>
References: <20261129144319.1489366-3-julius@bairaktaris.de> <179605359860.3146.12572744025587000630@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Mon, 30 Nov 2026 15:46:38 +0000, netdev-bot+sashiko@kernel.org wrote:
> Should the second ppp_disconnect_channel() caller wait for the first one
> to finish the list removal and the grace period?

Yes, and "ppp: serialize channel operations with unregister" does that:
https://lore.kernel.org/netdev/20261119084333.371234-1-26031212468@stu.xidian.edu.cn/

PPPIOCDISCONN runs under chan_sem there, and ppp_unregister_channel()
takes chan_sem before its own ppp_disconnect_channel(), so pppoe_release(),
pppoe_unbind_sock_work() and pppoe_flush_dev() return from
pppox_unbind_sock() only after the channel is off ppp->channels and the
grace period has passed. This series depends on that patch, as its cover
letter says.

Julius
