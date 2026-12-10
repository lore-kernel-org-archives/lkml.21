Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796921297;
	b=tR/vs4PEke3XHdqKD43qDfKyN/eqgVUfupaA7pLstHy+iwv14y5MTrXXqzzeP2/wyP2S
	 nisZYA/8xChgpDqd5kSoucGpBQFESMDMY9Yh7sBbfkbJx8N/gF0CEAGcJ7vd1xkiSSATY
	 7nMJUkc0qeGrO70feoQ1SqOJfJe8mA1nTKxMd0vZ/ZC0p5pfMV78wBZalF33cNO3P3e+2
	 bQyly8/nifqcpbMLa5M8SU9XPgRrhLbQFVvirBRhKly6sB+RrwS3cP1N2Q/v4HbfGWNCB
	 AD/itRab6tBUL/GTHxNikIpjJRFC7Nk1p9oe7mrXnVSph0jsLfFZZLgmWe7q0F3p9sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796921297;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Try3d/tRcmcvHJhf7zKI2H9L/fJZLx5u0HQ4H/X+Vwo=;
	b=II7iYb8NcEZG+u63GKSA25zL/Ig4CXS/G0yhr4mULp6hiXat/1bs/6AwJf+EbIeuIYvj
	 tX2RX72WkIYr50a5vvUxtQ8EG3+XAcxhWN5hzM6H/h1JwtQFhtzAus88McyOT8vyNiA0R
	 0vOIOMhwVpSq9io/LKJCLc+YWioWJue/xIRfDh+JlMa0tRg3ceufxSKcn4pgSpJQvFmgk
	 7hHclrnfHmFpgzDBvfOV87sywl38gMHT+ydlwvrjlwaBcypE/3AcF355qPx5IJTLyxaz3
	 h5q3SSt5sjD/fTtcs4RdWz//ZIgprIe8GAs9EpXVVMYG1hp4FJI/scgH4iif5Qbggrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=cloudflare.com;
	spf=pass smtp.mailfrom=cloudflare.com;
	dkim=pass header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Ltxvq4LB;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201DB606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 201DB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=cloudflare.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=cloudflare.com header.i=@cloudflare.com header.a=rsa-sha256 header.s=google09082023 header.b=Ltxvq4LB
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a35a60499eso329575e9.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 08:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=cloudflare.com; s=google09082023; t=1796921295; x=1797526095; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Try3d/tRcmcvHJhf7zKI2H9L/fJZLx5u0HQ4H/X+Vwo=;
        b=Ltxvq4LBoqGGDTcHTS75osGvS2llGFOO2P1bBEAZ964e13G5PCkU9mnXOAWnKmdzcT
         DbKvuPprh1XAX9283rQDJA4l1GR/MA3bGh+WNbkCpc7+pa4vav/0l4o3yIZ8Qa7PN8eI
         XfH6HYExhh+J5yVvxuAMYmCwl3LrpEoj01fEJ9QJYvp0hea5/3MziYlZgDjntsS0ZVk7
         MhTZb+SGCMNlU8PnTDCK50uMeI40BFdjLP9Cx1+umEC26FV9Mt3U/iFni+uU4YC9JcLp
         GLVMZ/Dw5wPQBSzw6fYrg8cHrRgyPxYgD4ZSoximOiKFGazm6SbmSvvr+RgoHYKgk3tL
         kAiQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796921295; x=1797526095;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Try3d/tRcmcvHJhf7zKI2H9L/fJZLx5u0HQ4H/X+Vwo=;
        b=GoxAX+5xweFoGiBz8lI//KdKgjJpceW5xKkRMd46FCLzTG0XNltrq8Sb4iLD3JDBOs
         GBs0cVS4s6xvyw5olLL+vvT2nu/JFMuFEaFSkuIyLL7wZ9Cn5M7DigN7t1eu6bwbeQvq
         iqtj5lHnp0gBGugqPKIrATEUr0qtoH1FKhsjWB01EAlWAQ+TV3kQaFRfoNCHi916jm3T
         uUR2HwtXBPvZWfVZo9dnlCd08HjfQQUuUeJFK0sKIEz9JfNQjXVeKzXEtshicQ5YXUy5
         JWuHDv6JO1n8V8zCJJ2q698PTd6xJkGeV5NZQO8mXAUAh+CIylRdhJkX9OKIhfJGIdpf
         ECGw==
X-Forwarded-Encrypted: i=1; AL+hErEJAtNJhcE8IaKo/2t6L9AwmQyObp9XSv2+ik1hv99XRlyH6AHSaqM0LeNAFQ9g+RPZb4rLnjDUtFmRf3E=@vger.kernel.org
X-Gm-Message-State: APuU4Z9zl+VQshqDJP1ebGhzRhcUD9sFg3Yf5DVQDYtUQ5Fs+yKeAh/n
	HF/+344LQ/yecTDLbXvn9ImcfSWemnHGq+S4lZqNegzoCqgUg6/0XKNxZgsEEygcNeE=
X-Gm-Gg: AZFdTZfTJ2H4ORphmeB0hsZzKhyaXHgJeG2D1Fl5IadsS08a9M04LQ/+Vm2vw6sZGEK
	7Phhcv9f8lV1hZv/uhkmD+MFu0G8fWBZClHgOGvye+bQdl27BZrrHrsOE6au/mSEIkMLpZeinpn
	cYVkZnH42RuInChlnxy0gozlhgUODggmqfUsR7rXQiNknd57G21jAkRjkfZdaEnx5eWZoolsNL9
	bZqwwUud9s1tdNxj7zsTXMtLukkvkR7uPmBbkM0haOc+r3AJvA9kMh5lozVk+VaBBWRUMCfb4nB
	7dGRwrk4MZbZjxZlBL24WgxTQTYDW4ZfAsSNg7mQlw2HXgTgM1hH7Gb2+a/vJ9Mhnv4XBPwbtwK
	PKYrEXDMLu5ccdgOgElVpcnXEWfLCx9KW9BBCxcHRZAQ7rNbbVSIFSvFXiO310odKMcBGRCR+bw
	QxOMM/xaS9p4v6BcLX865eKewjCgbDsCRAP43V/X6YHyFbrxXkDj1qliW2J6lKRdLmY3QH9uTnq
	9A18n67ZTmqp09uwMywKX6rR9yOg63tJi99GSXhb+n3P4ladeMjhrQHJQoWZQk+OljTzejmclVO
	a+Wrem09YZ38ad+LMn+DwPohVvpDLkJQ8N/bq/2Hao6q7Bld8Skn6LgHTVN1GfQ9ugBAKw==
X-Received: by 2002:a05:600c:3b18:b0:4bb:6687:5394 with SMTP id 5b1f17b1804b1-4bc0ed14a7emr132997715e9.9.1796921295367;
        Thu, 10 Dec 2026 08:48:15 -0800 (PST)
Received: from L9JK9NPFH9 ([2a09:bac6:37ad:ebe::178:127])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc273244a2sm688345e9.15.2026.12.10.08.48.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 08:48:14 -0800 (PST)
From: Tianyi Gao <tianyi@cloudflare.com>
To: Naman Gulati <namangulati@google.com>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S . Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Willem de Bruijn <willemb@google.com>,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	syzbot+7e247f00fa813c05826b@syzkaller.appspotmail.com,
	kernel-team@cloudflare.com,
	tianyi.gao@linux.dev
Subject: Re: [PATCH net] veth: check NETIF_F_GRO in dev->features instead of wanted_features
Date: Thu, 10 Dec 2026 16:48:12 +0000
Message-ID: <20261210164812.3232-1-tianyi@cloudflare.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210010619.2951903-1-namangulati@google.com>
References: <20261210010619.2951903-1-namangulati@google.com>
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
Content-Transfer-Encoding: 8bit

On Thu, Dec 10, 2026 at 01:06:19AM +0000, Naman Gulati wrote:
> Fixes: d3256efd8e8b ("veth: allow enabling NAPI even without XDP")

This does not apply to stable trees before v6.9. They lack d7db7775ea2e
("net: veth: do not manipulate GRO when using XDP") and need a different
fix.

[ ... ]

> @@ -1268,7 +1268,7 @@ static void veth_disable_range_safe(struct net_device *dev, int start, int end)
>  	if (priv->_xdp_prog) {
>  		veth_napi_del_range(dev, start, end);
>  		veth_disable_xdp_range(dev, start, end, false);
> -	} else if (veth_gro_requested(dev)) {
> +	} else if (veth_gro_enabled(dev)) {
>  		veth_napi_del_range(dev, start, end);
>  	}
>  }

In net-next, 774a5a756d20 removed the last argument of
veth_disable_xdp_range(). So this change conflicts when net is merged
into net-next. The merged code should be:

	if (priv->_xdp_prog) {
		veth_napi_del_range(dev, start, end);
		veth_disable_xdp_range(dev, start, end);
	} else if (veth_gro_enabled(dev)) {
		veth_napi_del_range(dev, start, end);
	}

I will also send a fix for another race in veth_disable_xdp(). It has
been on my list since Sashiko reported it [1]. The fix adds an else
branch to the same veth_gro_requested() check that your patch changes.

I tested this patch on net at 08d0d57c8b4e with the syzbot reproducer,
on a copy of veth.c built as a module under another name. I removed the
reproducer's global fault injection settings (probability 100, times
set to -1), so only the allocation selected through fail-nth fails.
Without the patch, bringing veth0 down hangs in napi_disable_locked().
With it, the reproducer hit the failed GRO enable in 3 of its 30
iterations and finished without a warning.

Reviewed-by: Tianyi Gao <tianyi@cloudflare.com>
Tested-by: Tianyi Gao <tianyi@cloudflare.com>

[1] https://lore.kernel.org/all/sashiko-outbox-206173@kernel.org/
