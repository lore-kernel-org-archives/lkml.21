Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797090972;
	b=R0SPw+qBW8VlsR7FiNKadej/ApZPYqA2QNW/oAjTiDeBqwwgtRO9/APFA1oisq7d6Bnb
	 CU8wxKpUZ6fb84oGl4v8MXNKYCCyXn4Bcx8T3neDag7KA1NdvVpFVlJbcvl7wQN1z9W41
	 x4iWvVU2m2fTytjmzQsV/7c5r73EHzqUXUhLGYkxFplz2cOEWlitSLxcdDZeg0kVl1/6j
	 R5Lg+Vd/o6ZLlOdYQkrNePifhJoYP4I8BeiGcj0yIlMY/maHtTynDFe4yOpoa4hzWxX8E
	 z1fsjf9SlNPGKvB12fPLNM5I8XI9hX8cV+2LHBzbI188s55/5ruy3BnUrwHXcByKcLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797090972;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=966TeK4TnhNk444iFcf2CgSjkLpE+Sb6EQD1JUKiFJE=;
	b=xmS6DTUE2UsWWbVlwcf/9QqdSvqtV/Bbb12ZNmNk8xFgqvrG84OYgR75XzBeS/D9Y19j
	 qYecXPrCPj91vmI2xnR28Iylj7y0a3uXVC3sXcNt2DGJQFTmzz/tKRe62z2WOo7Npy2wt
	 0wC10LlRSwF26HocjnDzFUOsZxfhob6aqmMIDJJvbtiw55EMVKSTDasUo3i1UjmqoDgQk
	 A2zAcWv1BPccflYcJwxmfB2fCu+ysmMpvSEOXxMuAhuUuGwBXKVP48eAW80ZWlep3Y7NC
	 ixD8UarCo3mu188cXxsrj6m4zDf7HSk8jbTCVc7okwy/BbX3/i76t/SUNicZEHFdBeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bairaktaris.de;
	spf=pass smtp.mailfrom=bairaktaris.de;
	dkim=pass header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=daghnE8k;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75B04606A31A
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 15:56:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75B04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bairaktaris.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bairaktaris.de header.i=@bairaktaris.de header.a=rsa-sha256 header.s=google header.b=daghnE8k
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so2452154a12.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 07:56:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bairaktaris.de; s=google; t=1797090971; x=1797695771; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=966TeK4TnhNk444iFcf2CgSjkLpE+Sb6EQD1JUKiFJE=;
        b=daghnE8kVleRwhjaqf+SGVcojwRW1Ukg/u7UG7kGHXhUHZf9i32kVFXtDPGx+tOpxE
         p9Bh5v3Jq5xuRb4BwTYdFYdIdPKVdYQZQeKM5DikMb+hcMTw6+LTi2dVd8V59z8wlGmE
         twmRkIJhQTULqb8DaO3pWWVs6XRldFvc/zTjku4wDBPLBR0BTacwU4zHRcKg6uYkdreE
         GCLS6hC1wsfe50hFgNaveVu76z4JE1yIRQGcAGKqHBlD2byws3HpwmuAVdoXVgMRE4n+
         q3qQnBFqL/Yng5GjxSpmGMg0IWYrlTmIGGsh44UjWW/kRTvUfqqefrmb5Y2Q5MIfSlXb
         FSYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797090971; x=1797695771;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=966TeK4TnhNk444iFcf2CgSjkLpE+Sb6EQD1JUKiFJE=;
        b=1u+Oyme+0HbxS1fCYcPPWh3LqpBK+a4i+YAWILl/kV7wecEjeVB7A/XI9SR7ZWN6w2
         yj0BowGYVjPsEYB0f82BrBF6rdE1RTSm3svxlJ9eaJS++OHqQ9CYd4tHSUVoWyzk/lgY
         8W/7F6JAGrK9XA/ya+OrW0sMcmAGz1YJi9k6K2TlyqyKclcgpo+mlqYly7xJxMwH2Etp
         DpNxhSmsX6il118RSseySGcQl8FVoJlz/xJ7TPGtm0nrweNTrMsozekVAmA+4hsKgyCQ
         bTHaWSqw0u3MNK5D7MPunTGYn6V8dr4gAQ6Z3lS2DCKocFbzjf9Us7oC6cSX+nl+Ps4k
         oh0A==
X-Forwarded-Encrypted: i=1; AL+hErGXEocmSgZdY2ca+O9gKTgKb+2ehWww+hF2QWI//W9cfdF15RBTUFhd7RQg5/esJ2UVdupfCxOAo4Gcmm0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHghYOw9P0xKI/7IGdKET83kNQE6BlMRIKm/qg3js7ubnm/DucZ
	9SQaZHkxAdUUHJZpn7D66JsWbTQzNGf3bX42fvQYRCD33mjz40JK+y6fzXinDkNVkw==
X-Gm-Gg: AZFdTZcQ6zqsiR60eRegtZKASSLMBfYo2dpt/nJvprAvAyKKVpLJXIWBuBMwHIA1qV/
	fSEcteHJ2LiSLEcUNo7FXNCT2kJT3N0Cs1wLCnfo5ehFqAot3GJM5KU6bElJGT6WSnJlVSS/Ru1
	fZPQ8zGiqTppCBpWNHcpxvUYlU4EQC8d96y/2PiaNzZg0rdjnew93RInHP/uYwM9/b6CC8cYgyp
	G7VWUpMsOwnTXR9pwfFyIE/YpWG4szpjMkqHyfqi7UyPnsLtR8CyedEWcsHgZZ3yMNoBtf/rEwV
	ABRoD+PxQZSCL6zcnICfLRpAlEiQaiAnKG5jWYzc0HMXIE409d5tSt2ZEm5IOBt0uEXKOXiqOlh
	Th9APAGjCn7IhbEnHy406O0PK+wfltilbyGipVCIxC5w+2xzL+YWKSZwpA4CdZVmKJlXNeHmvF7
	wR9bTGprbZkeVY4h6RhEKGyKLv7do33XwdiYOBFdZv4eVqMEGF5jQiU4IFCvvbH00YyW6Eb+ht7
	ggsqVCtqm9JtbjYDLqByc5bMMLjPjolk9D6AyFJl5RQS8c5Hq3RgDouZNAvrQxiMgfkYYO6eIfA
	cvhAnLj9Hsx4HGsr3764YMLcZHHP2qGu2sSjJVPcg2s5FwI/hEN971tx6eWYh80zVbKBoUCIzpo
	Mztm1YgkEym0Njj/ikuQY5oCDIzylLhRIc7JnA1+EkeZ3jSaD81BEglwd1+wFkJlnVWFlos5fyj
	zyj7TltqcTtjYBEwCHEp5zTeMABSU5XQYpH9+lp9jjDBWkFnfMCYylQLVF6tWG8Ss9PzhaYz1Z1
	ocBKXtAbJUdncS6OzQCMTMN6WT6/hghKzPkzw4y0lFyww7B+2Vd+N1jwscRN7oAZuThJXCRMq5q
	5SzWTTCCZ+M=
X-Received: by 2002:a05:6402:4147:b0:6bb:a807:c915 with SMTP id 4fb4d7f45d1cf-6c3c6d5626fmr554163a12.9.1797090970847;
        Sat, 12 Dec 2026 07:56:10 -0800 (PST)
Received: from Desktop.tail070c67.ts.net ([202.71.146.25])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c407a2dbf0sm246140a12.0.2026.12.12.07.56.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 07:56:09 -0800 (PST)
From: Julius Bairaktaris <julius@bairaktaris.de>
To: netdev-bot+sashiko@kernel.org
Cc: andrew@lunn.ch,
	olteanv@gmail.com,
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	paweldembicki@gmail.com,
	joey@tinyisr.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH net v2 1/2] net: dsa: tag_8021q: undo a partial VLAN add on the ports of a switch
Date: Sat, 12 Dec 2026 16:56:08 +0100
Message-ID: <20261212155608.2532227-1-julius@bairaktaris.de>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <179677645387.3148.4792709934304731919@kernel.org>
References: <20261206083139.1730290-2-julius@bairaktaris.de> <179677645387.3148.4792709934304731919@kernel.org>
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

On Wed, 09 Dec 2026 00:34:13 +0000, netdev-bot+sashiko@kernel.org wrote:
> If a later switch fails, do the switches notified before it keep their
> hardware VLAN on the CPU and DSA ports, and their refcounted
> dsa_tag_8021q_vlan entries?

Yes. dsa_tree_notify() and dsa_broadcast() do not undo a cross-chip
event on the switches before the one that failed, for any event, as
dsa_port_bridge_join() shows for BRIDGE_JOIN. A VLAN_DEL sent after the
failure would not be right either: it would also drop references on the
failing switch, which has already undone its part, and on switches the
add never reached, while the CPU and DSA entries of a bridge VLAN are
shared by every port of the bridge. This patch is about the ports of
one switch.

> Does deleting the VLAN here put the previous PVID back?

No, not on sja1105 or vsc73xx. v3 adds the VLAN to the CPU and DSA
ports first and to the user port last, so a failure on a CPU or DSA
port undoes only those and leaves the VLANs and the PVID of the user
port as they were.

> dsa_tag_8021q_bridge_leave() seems to hit the same problem the other way
> round.

With v3 a failed add of the standalone VLAN leaves the user port alone.
dsa_tag_8021q_bridge_leave() cannot fail, so it then deletes the bridge
VLAN, and the port has no tag_8021q VLAN left.

v3 (net-next): https://lore.kernel.org/all/20261212155523.2509590-1-julius@bairaktaris.de/

pw-bot: cr

Julius
