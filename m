Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850103;
	b=jKMkfwpyZYpWnoSqY9VLBvbI6Pz6cbA+BZnoeJgjeKclNHeqaU+OgZHLrN5pYrkZniUp
	 xpFgPkUmhbKF98ayX221ecvVCs5QRx5AS336gB4Gf4jEqJGLeB7YIQBfBWWnWRdWWsEr5
	 BpLdmSFpZ9DkkdPzN+7xiG6/rckUCacQRYZlFU4LDiCM7RkaB5WPozda56Wy3yHL9iUlJ
	 tDlIkPkf3jFPRCqXC2cH+nxQGM31OaT/J3vDjTgYe+uOt+D21y1brejhxIURTaDTHunMs
	 vlvWZir4ryB1CRjhUtN3N/NJv57E2JEe6PY2g/ikT1TAMrdKqQ+M8KGzecsnmD5Urtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850103;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=EOXCw0Nsx+oriJVPPlEO0oxklY30v82HtHvXmbbjmPY=;
	b=j22aS+Z+6c6GBPsE7hrWP8fbtwsK+IDKlBTru0RONnus2ayyp5c5oENu9LVNeU1gZmNF
	 +Y7NETea1Si6euvSYr+JsktaNwPKfz2DhCeziBGx+t5GYvv42+OJhNHbgG+5d8YZ+QV9P
	 iciHwtj7wp9vqZZ598WbJMcfimt8/KdH71gyKe/rE2NT0KogORxQAnWW3uTp2imXJtrqc
	 1lbR/Wws598rNyUlFi1QhjzEGGm2tXtiv8UNu2wlU70kgjCIhSTJMfxZC6b+hHH7bGPju
	 z1wMKrz85FreishFWKPIFgJG7381Tl++ozAQlz4cn69kFEc8ACwKlfTAlsaMTym0mww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.133
Received: from mail-oo2-f5.google.com (mail-oo2-f5.google.com [74.125.231.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79759606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:01:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79759606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oo2-f5.google.com with SMTP id 46e09a7af769-8643cc4b31cso551726a34.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:01:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796850102; x=1797454902;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EOXCw0Nsx+oriJVPPlEO0oxklY30v82HtHvXmbbjmPY=;
        b=QOpWvZzT7Fcut5x32tBy7v0VlHitP7HZdu1C+jL+U6vvXKn80rMEU6c5PmwlXSE6OP
         ifrPDJsYThlvhIl0kihpoj+IJPa7NmunMzXnysVIqoAriOZ2ONsglaB3FfmNJblg1Ukz
         i7NVN6xhpo+lJh+2gRv1/dB6yjjjFkJG8GvFgqfhFqg7QNBXlJQg7yQpFdsVexC86ciW
         MZ0jcEBzmI1Mf8kxvlay2h8fwc77HF73hC4me4vSijXr4yxqH8dynTHa8GMTJ4dNy5cn
         6EbSFzb9ZLIsKWCdWIf1ESLuADWoFdZI+nJW8ivlZThz2dHfQGmLA304AW9R2cvf+Vx6
         r6mw==
X-Forwarded-Encrypted: i=1; AL+hErHJ/9djVfqeiljQSmiFi80IKI1lZjYaMaicY4oTFYQdE4SrInvlk1c3LIFs4++yXJtWGRXaDcF57RkMNBA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cacOs5pkzlITme3H7FqYvo0bECjvy0s5aK4S4h8cY69+iNPE5
	1zO+/g4THRSGz96pamh6P6H2rB4d9snD97PKQM3a8Nuken7le8Itew5l
X-Gm-Gg: AZFdTZfwZc9QQW/mAYsI4CuzWVi9Os6UE+B+GU9a/no5RpgNN8NllSLoFXyVABNAI7X
	J3LZ8n3wBjjE+9TdUEsuHebwzHXXEQg1lEW7fxLACE+k+rFaj0GITE72AMQ91kHA/PWqIjWi2lp
	voZMr7XJz4tKUiw6ng47DJyWpgxS9nFIB9SQS+bxJ6dAUl98rAd1RbGHkVE589zgGMwH1IwTBsu
	sYOFViNa0YlHk03REylCZgvW6e5cE+yt0zrVitziO+mkRp0vzk4iZKDlsOx6GXIzfKYM40ns0D+
	g05tDY6iaobenFgsE+xLK7cVBOt+C985vqGW6DSNDrFJXR37d742sOGj1KA1d/26L6CgkM+O8Gk
	DIgFsBmju5JM+9fZ+qYMrY0KRe2kMLTf9MPcGbWCwSKMvYBBp2WUlhg9Xws/JXrK8IbQ9Uh8U9m
	VL3Ej3QRjvqkNAJj5diwS+Kgp2ECM4104v56LyI3CVB2LTNHSnW4JNO94p0isdsz8gLb4Fl1mW5
	mRwoOIuNdSZcMGFPX+WOHTgKUMo98+wXbzbZf5vVn2oSWhkS2QLqgcNhH/6+bYe17S/rGKMPrN1
	UkOx9VOa3eaKcdZYRHVwWKOdVw==
X-Received: by 2002:a05:6808:4fca:b0:57f:56ad:54ba with SMTP id 5614622812f47-57f93d9c0f9mr4226147b6e.25.1796850102349;
        Wed, 09 Dec 2026 13:01:42 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:86c7:5ac1:64f7:f6e9])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f960542c6sm2381957b6e.10.2026.12.09.13.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:01:41 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: netdev-bot+sashiko@kernel.org
Cc: olteanv@gmail.com,
	andrew@lunn.ch,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	edumazet@kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: sja1105: Limit the bridge ageing time to the MAXAGE range
Date: Wed,  9 Dec 2026 15:01:40 -0600
Message-ID: <20261209210140.1618888-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179682159107.3148.17789623330508537543@kernel.org>
References: <179682159107.3148.17789623330508537543@kernel.org>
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

On Wed, 09 Dec 2026 13:06:31 +0000, netdev-bot+sashiko@kernel.org wrote:
> - [High] The new limit `ds->ageing_time_max = 0x7fff * 10` in
>   sja1105_setup() can be bypassed.

[...]

> The wraparound itself is in net/dsa/port.c and predates this patch. Still,
> the guarantee this patch claims depends on it. Could the clock_t to ms
> conversion in dsa_port_ageing_time() be done in u64, returning -ERANGE
> when the result exceeds UINT_MAX, before the min/max comparison? Or
> should the commit message be adjusted to describe what the limit
> actually covers?

This is right. dsa_port_ageing_time() stores the result of
jiffies_to_msecs() in an unsigned int, so an ageing time of 2^32 ms
(about 49.7 days) or more wraps before dsa_switch_ageing_time()
compares it with ageing_time_max.

That happens in the DSA core for every driver that sets an ageing time
limit, not only sja1105, so I think it should be fixed there in a
separate patch. With this patch, sja1105 rejects the values between
327.67 s and 2^32 ms, which today are truncated with a WARN.

I will send a v2 with a commit message that says what the limit covers.

pw-bot: cr

Weidong
