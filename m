Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796546059;
	b=vAsPqJNY2/S6QLfaFuq84TUGY7CaaIyTAUQ0hYnPErLpUfc/EQvCkO03HTyTo9q3a79O
	 Qwl+sTADgc+X7R+sSI5WJSuD8GaAkvpS/bsKGr27w/L0FBxJfLSONBEjYpHuuTXbgK7Dg
	 KCPuuzFVlmX6LgTfcMmxVdwNK/q89ADyaE04jxH5WnZFAeG+91UA3qgGQ4LIxsmrwN0vA
	 IdJydljoVpDbZApe2e51MDM9M4NDQ6mjlLqjVq/D2uVhM/sxbPg9xsrleH14PnLMStvFK
	 hAHw1YoprzqjdrvjyaQ8eDFUYDXoy0Hk0AjG6+4ggGDmgiC345l+RjCA29XwSrRM8zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796546059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+90DBDBwYQrc/bzqQcJCK6nWOpN6WfTkDJsTTctd35E=;
	b=BGqmdGt4Y4bHPRI9MkbXL9hTKe30EKj+VB8X971JYtEwDqfeLlOi85QvWkkGy2VSCLni
	 lncRXmuu64COWoSnsSPUTV+ERtVFDw4c81IvOHHN8/pXmAAaVkvLto5tb7G7kUST517SQ
	 XL7INURNsPNGsOfUoe1FSaxI1t4c7x10cNWGQnV8hrdFLylMIkLADpLem4lN7B+SQa0Nz
	 1Sz4rszMywuJvemgfd0wlGCXpdanWNn8rtF6d/YOHOjPjdip1ptwIjiGazdQ+TFi/7nyc
	 nyF6N0F0bF2bYvrL0IknaYnOvX/KkO4UOIGr2vbz1MDlehZCAZ5kuyvmIy1vxLDN6Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b="X9HOSMX/";
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C39B606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 08:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C39B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=X9HOSMX/
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c50aaad19fbso283788566b.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 00:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1796546057; x=1797150857; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+90DBDBwYQrc/bzqQcJCK6nWOpN6WfTkDJsTTctd35E=;
        b=X9HOSMX/DgwhYhD1RH9VBQfN0sa4eQ6Qv4cLSPk+8McPrfFnItRLIOayqxK36OeWKW
         FKU1QZe0xrYEP0mDI9zqMTzSc4ePUc0dH80xDRBuSqdXKcmJ1ys5BaK/3mBH4CJoXNI5
         AMw3GKyTrE+16eAwZu+CcZ1fkketolLONURp76a6E1tNPASOw2WteKlg39BkMcKEze0X
         1mug29TmnSvBgadYVZy3OUGdqmfoylAVDj8ceOgqECSp95HFDS0z6ld90qh4M5IWsuyT
         HZYoqwqkus818UwqfCT4mZk742ifK3xBY64GhJPozcDIwXcsJ1GfNDg76qeKPEQWfrdQ
         pjvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796546057; x=1797150857;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+90DBDBwYQrc/bzqQcJCK6nWOpN6WfTkDJsTTctd35E=;
        b=x2MNLK337pLTwAscC1DTYrouwnbLawtGBqCTDj/Q2kvFyxPjNNgbig0IGLlk+tEKHB
         ugYnn9rVDRetYOKu/YjULUfD5M0A/L4oIDmVv9BK0sJKq0HFLXfDA4xNoM5QkjdLgsfM
         3ylI6yjo7tlta5bwtBWeaaBRghVY0vyI/ScNyuT3T/V6pdiocO4McnRoHqTLqeF+MKQI
         LcZ+vPxzD3vQwWuto8VMFtGJX+KhuXkARKGWMWu6Q3avdWsJawWE3hfYNcNS8K0iPrwz
         CmFEEQbdVXnCDuKObBSyBA8lsvionLxRQxcqd7NW1VfNmwm+fhoZ5ETKbnL50ExO5iz+
         6zUQ==
X-Forwarded-Encrypted: i=1; AL+hErHHejC7DqRFwaf7UoyOqplbbK/SBk/8aHmzic0uzWOmX7FRNKGzNQ1FymjdyQGLJ1BCY24cRlZbq8bXFKk=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fTQL0NRJKq2Y0HaAAy2vM8JvT/YDVTrFO43voJAYwuEcKu7VQ
	1adG7wU2EQQs3JCJdTQwFQ/KcWMqiPa/ixrWaprcOx9DMwBHy0ASNSUZRX2gYZqcJg==
X-Gm-Gg: AZFdTZc0tAneIQyIqRVTY8pjGKJiR1O0WsR5gE/w1eg4dBFdMsNGNI+qq8w0gsjR2UP
	UgmAbHaJtMtpnpJxhd/HDGAIeK76IOGpESZOzuQCi7xTDQBIYHDXOoZsQOl5LlQrMSjlrspClzh
	RUlaaR/ElsHCS5VRhvnqQyldWwmlCcoff1reKeZEZCXNdYZIRVmgBGJXfdZGkYzH91Y8n7Ee4zH
	gxH2ZOOlW7yp7Cr4W9FvtKxPX1+Motnyu2FoOCQEfBBtD7Lt1BOfsSY8KnEmdBvA10cr+czWfnn
	ew+dsEzAFq+Sk/8mI1k1AK0DzbAKspSlb6QrKBMkXT240hf/ydwWhZhXYIg+nGTT2a9lM3CQYKv
	fRur0P9ElwpB+Puw15kmnucVevOi5m5Ba/Xlcl4rw6ICyoNUGELKMvoi5p8kq8NjPknY9BrOoaR
	es6LYPT5gqvI8rQkMg2dMw2fXsQSjVXWx24yfJJkEGSCMieUPEIde6HSFLAlxSkcAQNBQoOFoJC
	FB3/RUGYCm3PFCQUs7K5iYvRr0JAaGf+3WM85y8mrpIOZ+4qvXLBKpCYBnvj0qQwPPXSlR4MxqW
	BTXWUZ39unh55Y5gxoSVxdzAwbBKGT3lXw4j/xB4gtlEoLvbL/vugYIXXZ62rrGkDk5OvzJ5gU4
	mfohX7VpVe7DrNp5sh8ek1jZkuj4jtPmz94gxyrD+znnMPYzb4BHkXtQ5N+xOZ9/J0TqWInWsHc
	d8tFAQ04jaFnmqgcI84EjV02eCSKKQ8bXhtl8nQpr74spfslrrkybZm48JlDXenixMCTzI/GHk9
	B3cyLhSDWhBmuy43x5xPaPOwLgFGskMgMfO2TE2vVx5kUsq9o1BugVXj2ztYk1augSfAkWXVxOW
	RVlAIMdJRsr+uGtCUfpnwQBjP9E92PUlW1NGXYaMIqPA
X-Received: by 2002:a17:907:868f:b0:c55:4945:37e4 with SMTP id a640c23a62f3a-c5549453a53mr78779166b.32.1796546057485;
        Sun, 06 Dec 2026 00:34:17 -0800 (PST)
Received: from Desktop.tail070c67.ts.net (p54affbb4.dip0.t-ipconnect.de. [84.175.251.180])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b40066fsm329236366b.55.2026.12.06.00.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 00:34:16 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: willemb@google.com
Cc: andrew@lunn.ch,
	olteanv@gmail.com,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	paweldembicki@gmail.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net] net: dsa: tag_8021q: clear the context when dsa_tag_8021q_register() fails
Date: Sun,  6 Dec 2026 09:34:14 +0100
Message-ID: <20261206083415.1894373-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <willemb.102ceb782eaf0@google.com>
References: <20261128185520.852955-1-julius@bairaktaris.de> <willemb.102ceb782eaf0@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

willemb@google.com wrote:
> The rollback added here is incomplete: it tears down ports 0..(port - 1) and
> frees ctx->vlans nodes in software, but never unwinds the ports that already
> succeeded inside dsa_switch_tag_8021q_vlan_add() during the failing port's
> own dsa_port_tag_8021q_vlan_add() notification.

v2 makes dsa_switch_tag_8021q_vlan_add() delete the VLAN from the ports
of the switch it already programmed when a later port fails. It is a
patch of its own, because a failed bridge join leaves the same partial
add:
https://lore.kernel.org/netdev/20261206083139.1730290-1-julius@bairaktaris.de/

> if the administrator later retries switching to ocelot-8021q and succeeds,
> felix_tag_8021q_vlan_add() inserts duplicate filters with identical id.cookie

With that patch, felix_tag_8021q_vlan_del() removes the user port's
filters when the CPU port's add fails, so a later successful change
installs them once.

> err_free only unlinks and kfree()s each struct dsa_tag_8021q_vlan from
> ctx->vlans without calling ds->ops->tag_8021q_vlan_del()

The rollback now deletes those entries through the driver; err_free
frees only what the rollback could not delete.

Julius
