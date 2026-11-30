Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020875;
	b=TCrXJgoK3HU+gOmSpLQukjFb6wtepBmbNprkUmMwa0rO1kz2sJ9ZJrQPzahOjc8AO3SY
	 +0CP6DdIhsfyEyvXc4QYOG9vQHY7MjYXDeAeIuDnUdy7NNcwKvflHL1QXUG+lI1ODQ9Ef
	 k5h0VQ58KWavMkQc06YiNsoPRgrivPD/5cfe47msBV1C6KQi+QJGA0ij+fECBwgcskdxv
	 q+InWIudWeu8aGRcpcu1cq/u81F1UbL6OLBYUJXDMV6cTWZcgoyWu7WqNn5AzCl5t7ZC2
	 M//dlsw44hBH3Wa2yYQFApYRpwyONJUofgp3msE+7iKifolsM7v5q69y637Vr0P8XIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a94CZ35/XuSIHGREg7b/n8FjdjNlZ5kutCkPmV8JDl4=;
	b=lfIdlyKQ0rs+tO7VtWma4S3S7Ppjs5KQUTH1ExJb9ViAQVDroVyhe8jvdDLCyqPb3Suc
	 phJ/XDwDgnT95LrgZ6fyyCseCvkG+Db7R5Y86FyQNt0Wbxkuzd3LKGyWj4n8JR++EZrSN
	 liMuE9Sw2t9p36quCRImo15gDEhWTWEgTVigizSMaFBd1bB7feBe+A4h1rlABR+8TWlT0
	 HvRuETP/5H6/Z+dkQ55yYjkMZb/4jv/otmpNM55pvIXl/7Eo9ZrnYUrZ2kv0equwLA7d4
	 f5XafWYnwlSceMCyWknazgiPIzkuHHu2qAifjCQ5wmI5eTTXrpVIr2JhMnoMLN6tEtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=blockcast.net;
	spf=pass smtp.mailfrom=blockcast.net;
	dkim=pass header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=mOhQ4sIZ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD092606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:41:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD092606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=blockcast.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=blockcast.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=blockcast.net header.i=@blockcast.net header.a=rsa-sha256 header.s=google header.b=mOhQ4sIZ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so13535664eec.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:41:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=blockcast.net; s=google; t=1796020874; x=1796625674; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=a94CZ35/XuSIHGREg7b/n8FjdjNlZ5kutCkPmV8JDl4=;
        b=mOhQ4sIZlVivt3svlCbt2YgC8UTIz+3TMaOVJdxubRZ9B17Fkryo3o8fZNGQk6euFv
         ZC/knylnONBnazI7oJhBSQoUia5deV9tr5oRIg3iT6RZ3bYMx3eZ2c7dPDpvP8Bpwiti
         qJ4057UDr8rSTNorILSernhAfa85VjFJnTqzPAd0RQ4drqD/j8mNW1YE0SIir/jOFdpZ
         h0zDXJDu5CodBjSeIZK+GhI5TSuRWwsS1c6jX/kwl3E5JfuuTKKq8I6xmZWlFTAagqYT
         9ibaNiXjCtDBnREMuaesivr3pDkb/jy3VDQX5NOeEihlzFJdqkPUNj496pN8lmQ3aI+a
         9DPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020874; x=1796625674;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=a94CZ35/XuSIHGREg7b/n8FjdjNlZ5kutCkPmV8JDl4=;
        b=QPzY3tHhjYz9BqlfR+dRVZcTeeyp4RTTpvj0tq7h2uSiGT3+ODMqwFTWIC+Q+OWbWs
         Al0xxksKa/00Ybxvjct4F9D0TAlWgLrEttxvrtFA9cliYtEOwikFhf3LH2zsL0tPrxPT
         YWXJzQ+7rafWCmMvPTptxiOATnrsBdk6Wtg6iR/k9T59RsmjxYwwPw4QJ43pLKlPqdxY
         LCNoU0xQcewfue4A8j1078Ua80HNi0lsAWSNzW2aLsHKhzpTH6FBByAsQuNlPe7IKo31
         SLYY6/At8OlM6SnGfsydQeqtc1CCGhYNRSnFsyE7VZJ7haukn0E4zfqbOBqnAnuSUZIm
         BfHQ==
X-Forwarded-Encrypted: i=1; AL+hErFVE7bZzTQFKxC1qPktAGiPRaUKuX+Z7zdg8IjQDnHENxyZo/Anw10v6Ne//Ds+/6N4S1q4moHos9GzffA=@vger.kernel.org
X-Gm-Message-State: APuU4Z/3losb0A0WMjNPlJK7ZaIIoAFF9HHneCTnp4xqD4MMoUHRQOpY
	sbgPqXCwJew/tFbi87nIYQhbxt/+V9cijo8P19C/b+NyyuIUHTOm47O6CRDPGWY7gyE=
X-Gm-Gg: AZFdTZcBkwLfPyVsB1huA/KJ2aM8Xxg0B7JfgihLLgTVq4aBadgYkEiwZp8luy7Bxqm
	Pd9fB09cH3cZcMWxXg7dyxQYIUZ4sgebDJ4DiZELiYyQ2iMMe/HkkMH4kEeRNtkIpCIADCT01WT
	zGxXLIWkvJzNhHQdd7etT73M7gMWhXeVGjmW0uESu8ZcERnROnKb1Bbe+N76/ZDuuoaahpcZ9Ft
	hyEVHVZQMjQ9HWCdxoM6ba5zMUH3nEE91sgbGFgdYVP51ZvRV4A3uLfBGBiyInfqk6KkGa1vlEI
	AUmOsoq3qpOHBwBBbvfmP+u8IeJJYmQLhfVkQowMijeJ5XhqPQyOZV/91KdNxhAiQWeoyt8ZhCz
	bHeErO61XD4fDOjXhyKGxERAg1RgTtKxk9b15aHZu+h7lLhTG6v05jcIMjYnnbPChO26d1XEuOS
	nfEM9e8FRtuLkfOzEAHNTRToHU+Jioqb3QAWdASiH6b4LoO3/4rSRlRUYyu7dkWm1zctWaLGr3U
	R7hQfVsgVhRgtJzdwbcCWnX4fWRr99s8uyW5OqqCalxxG7CgcEfEXNt/FgOFr2rKOv7Qa+sinnW
	qw2vfr43jKvRYCKR86W11hIS9s99uRpFC+O1227KCQF7kcxhfWE9BJjr6S4Q10khkvu2dyClL18
	vxnBOZzYE2tiFvKX4CAJ3Yy2Azd0=
X-Received: by 2002:a05:693c:69d4:b0:36c:a154:db1d with SMTP id 5a478bee46e88-3856c6b41eemr31075697eec.4.1796020873953;
        Sun, 29 Nov 2026 22:41:13 -0800 (PST)
Received: from devbox.ts.blockcast.net ([2602:f74d:1::32])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3866f299d0bsm84193898eec.19.2026.11.29.22.41.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:41:13 -0800 (PST)
From: Omar Ramadan <omar@blockcast.net>
To: netdev-bot+sashiko@kernel.org
Cc: ap420073@gmail.com,
	andrew+netdev@lunn.ch,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	shuah@kernel.org,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	willemb@google.com
Subject: Re: [PATCH net-next v4 11/12] selftests: net: add amt_v6.sh for an IPv6 outer transport
Date: Mon, 30 Nov 2026 06:41:09 +0000
Message-ID: <20261130064111.1858582-1-omar@blockcast.net>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <179601051449.3146.7267005649784031183@kernel.org>
References: <20261129034652.1853485-12-omar@blockcast.net> <179601051449.3146.7267005649784031183@kernel.org>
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

On Mon, 30 Nov 2026 03:48:34 +0000, netdev-bot+sashiko@kernel.org wrote:
> What happens if tcpdump is still running but has not printed
> "listening on" after all 50 tries?

The loop ended and the sends went ahead, so the ff02::1 check could
pass with no capture behind it. v5 kills the capture and returns 2, the
harness-failure status, when "listening on" is still missing after the
loop, and test_mcast_discovery() accepts only 1 for the no-reply case.

> Is the "amtr is NOARP" part of this comment accurate?

No. ether_setup() runs last in amt_link_setup() and sets dev->flags to
IFF_BROADCAST | IFF_MULTICAST, so amtr goes through DAD. v5 drops the
parenthesis; $RELAY stays in the accept_dad loop.

> Can the inherited ERR trap fire inside this slowwait?

I checked on bash 5.2.21 with set -E and an ERR trap: three failing
`test -S` calls inside loopy_wait()'s `if out=$("$@")` did not run the
trap for the polled command, and nothing was printed. I have not tried
the bash versions CI uses. No change.

-- 
Omar
