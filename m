Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796338931;
	b=dpOPbKPiOC1fR2Acm+fOOQqVLY/kkstiVzE7072jNDbljs81AALDyXdlq4PNzqBe5F9P
	 VQhV5OBCN7GBSH6reR6ELqREpGXCrq3lVWcRBJm/KCM1Izblya5YVIuUx2TmiOaRfyZpf
	 Y6TUU4tNe0ev3cOL6kKUDd0gSnLpECpeZ+j7pnkuobyoqU/eh4TLcg+YsBAWOKxv9Dhkr
	 u3dpi8ZjYrKZxUEcc5sYA+X47ChsNXaGJj2t2g32PeSGTSxumeVqTkLpH+s9ozbC1gCGU
	 p2CBsFXp/GdTSKM64PXbAJJEF/bikKEbeKV03eTr00IgihJlcY1xFuphXkKzTmZTeKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796338931;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=e0ez7cBPN4XJiWcBOqeM94K1VAgUxk+6kUeebLI2occ=;
	b=Cp9J63mePFqFMqeEu2mvYLWG1FzQ7KAvMF+tOaEAzOVrZdLSnIu/ehSZQNi05itBH7Pd
	 2F1Ki7LtE6IfqJZ/nWwNd4SCdr6bqod+4TAARtr8mlwhamdXTeMDdF5rKn7oGb9PYkwEz
	 usxssdfiWCbf7czPEFdI1wtONBSvA5MEuUr8w8mNXPnhleolI4PbS4Rh2JpO/BKzlXtAC
	 35TKMXUfvv19A0tNy6aohjVALey4D4JKBg/abZajQ8SrB6dFukYHy8fzMSZ0WYh9g6E62
	 AHheC8HmwL5dDPeXvlutbVa6LEiYGJVHq1pCV+BkCq/jnmlXhiiXQVDSg7LxwrhqOoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51F8C606A32C
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51F8C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b0ca1ebc8bso2932927b3.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:02:11 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796338930; x=1796943730;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e0ez7cBPN4XJiWcBOqeM94K1VAgUxk+6kUeebLI2occ=;
        b=nmQUqdN6Gfgd0FsRb79VvXgPIyNPZLGATBVu81IiI2oVE6LsHFjko565qYkImSQzRS
         FrwKgjlFDVWvfMdP0LZwEVD3ZF+MqPtU+FsDc17eVlNdZ7a+Cz0+Gkb9a0IOGd1vTS5O
         t05EVjwZ0JMZWMi7+fT1B32n8n6Z++p+ffixmo7tNQW9H7335Ucn7apRLPo0ZVsTvIC1
         bzCKUPgYHkXCApy+P7g5pCcTjtPDPyRTRtar5vF8iKgfUENhVwsU1rnv3KqZeAhH3eTo
         EKjUCfLfbqV4NdoAM/YZuvV0wH7WvfXE/WL/rnwxSK+4STSPvJHjzXYGKEVQLi+BErR3
         I4wA==
X-Forwarded-Encrypted: i=1; AL+hErE1bCZXCjJHnO/A/NBdRdyUDdwb5Qcx60QhlkKknpdZVd3jBsngQZxUJM5wul0PHxoV6gN0FfpBTAEbAKo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/RrDi7dBunDdC2Xpp3MPOOBsIanOkKRkHeN88VML1402cTEfkL
	pIwgLzXBqHyNaQT3fS2RyCREDBLateqqEIDogkc6AEx5LccaOrlk0c/n8G1Y3rjLQKw=
X-Gm-Gg: AZFdTZc1J8cCqWIU1qxusY4lEgSmDDgZr72827zeN0z6IvtGmtDF3NPzs8qlVAJBktv
	ibHgETa7TE+j3+yucp74/DogbBO2QilKHXZozW0/MFGUy2pdW7AM8nph3qelP3vYZ2zQHW1nLa3
	WElGaO7T8CT8NT32JBAK1u9mkn194YKCFBybk2N6Xxa1QnHpZdspXIWBqEmWYTDRwbyHtvHP3NP
	GFSQw1sjfRYX998WLAKz995rcN7wvk2ujSJgpwVFD6Wd220lDQKZvn+ozbkg/uVwevsV9oFMU5x
	2lI+PP3eE3w3I+5NheyuAL58BQfLKgFvtnHa2qq76j27QMbExacTpQkh4VpTrFRu3CAoHqlPQm5
	AlheFGU9cFF8e8fjMRP4E/pfy85jGkCpTwZ3p5sYiXWTkX7GfwaJprlP+z/4NMO+ip5VODTCyX2
	Z3GJNOFMX4du/Nu8PtWr0SWXNVo/bULAXBOV09RbLOGOxOy01EaVdwBQehk7+d0dJy36tFD8Qb8
	gF9oL7y7XfxUp4bVNS2JJDDi3z/9RhceOlNwdRHzukbbWvczsisw6fX+Q05YnpdgbvchBrnBmB6
	EmfeLUfB/QsXABIHlqVUu8DZM3a/8O/lPXyRcQn95Zg2C4AT+kZrccd0Ge9tGwFYnK+nQZPCZmb
	T6SXjPbCLybHM6jJvHSLxrbt8SAecxqm3
X-Received: by 2002:a05:690c:e3d1:b0:8b3:4b5d:b26f with SMTP id 00721157ae682-8b660da0ef6mr2281597b3.50.1796338930304;
        Thu, 03 Dec 2026 15:02:10 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660d547e7sm1830147b3.17.2026.12.03.15.02.07
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 15:02:09 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Tony Nguyen <anthony.l.nguyen@intel.com>,
	Przemek Kitszel <przemyslaw.kitszel@intel.com>,
	Andrew Lunn <andrew+netdev@lunn.ch>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Russell King <linux@armlinux.org.uk>,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH iwl-next v2 1/4] dt-bindings: net: add the Intel CE4100 GbE
Date: Thu,  3 Dec 2026 18:02:06 -0500
Message-ID: <20261203230206.80920-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <179630953121.127483.54201531801061673.b4-reply@b4>
References: <20261203-e1000-phylink-v2-0-0a8f80515363@telaak.dev> <20261203-e1000-phylink-v2-1-0a8f80515363@telaak.dev> <179630953121.127483.54201531801061673.b4-reply@b4>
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

On Thu, Dec 03, 2026 at 03:52:11PM +0100, Krzysztof Kozlowski wrote:
> On 2026-12-03 01:13 -0500, Joseph Telaak wrote:
>> +  managed: false
>
> Why do you need this? What is your intention?

I meant to keep "in-band-status" out, since e1000 has no in-band mode
for this MAC. That is a driver limit rather than something the binding
should describe, so I will drop it in v3.

Thanks,
Joseph
