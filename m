Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797286006;
	b=FeGCetouxd7GrxvxHiVzcr1zunbbTqGn9DDui8jhfBmik0c3l1n67X9CC0tfkhT9+wTr
	 +JGuuFInAFElVrpodCC50Ko1DXbDE1BwkfadY+CIobIOJKoQN76t8VGuPNVtjFVhraIix
	 nF9tm727emOZJJRXTl4VAu/LNJV0qYs2fvXygSDuUJiQkM/bwDqWQQ33HfvDemBEEoeha
	 KgmwA1jBvo4ux0hWfLq4FCZ9+mZr4UqeO0MZB2b2pyh0SQRnjwRNNULH2GLYyAiEYDSIm
	 y6fB6kkLVzHnju/9tUiFP3jZ1QF+tBHz9RaeJVyn1YF+w9+6Cbl6Z1UZfGN7hUO16JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797286006;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uYi2mKb1l3VXTpmP0Ld7pNmCoTw8mKqngurbEZimAlo=;
	b=nXfUHe77u47jkJtUumip/hBC/2IO0JRznnE+5I01jRoTaFBEGE9l/6kCnxyQDhmVH2ZL
	 DhDSdKvy67VFFoJFFFmZdKhLVLhmdyvegoy4j4NiXEWsbb2/54jHMhQ54dShXQPqXfCj2
	 wbDfvxBr9b+KjbbAIzV5kMkvIsbDkK0qlqSDq7rFzWNAxej2UIa86vk+ixg71NI/NmP8F
	 JjWo/E4s9pU/TW9N8o3gndL3YXvQRnNxpRUKLv6sFFN+HtZkizVv8U393fMs4HF1zdN3x
	 bUHQ4ETKK7MoNxYYvzFAhLUPkb5zl9WOIDV7XlVQp+d7h2l/kE7+czy7ylTHPWB1iLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B30A8606A327
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 22:06:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B30A8606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94960131b30so12508385a.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:06:45 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797286004; x=1797890804;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uYi2mKb1l3VXTpmP0Ld7pNmCoTw8mKqngurbEZimAlo=;
        b=TizmjgFhFdC0DxqSrjp8gWlzobho/hlv5vZdEOIQ0/ZzVJTH1EHf106fRW0Awvw+/s
         S6Ledjbj8lZ+vd0YIyTtuZHaVSkIVxDw4lHVv3j2o1MYtM9z3oiRdI8Ceefc6wicr6ig
         g+V8dra55Mz0xjeUBVGY9csQCmur6AQBpCJewe+mopJ8f2KVZ8Sm5lJtpEJDbdRlWZwe
         ftfKxVsJgfuo0gzy7r0kScpTOLQM56Ss3tXsjN/CGhHXgV/uInvL+iOSZouCjxObVFMq
         XYeDiRQ/Fhr6Gf7AnuilrhHXmuSjTRdSslaPNGbM9XrCngwqzaHm5TP1D2nh5TfZNfSW
         mToA==
X-Forwarded-Encrypted: i=1; AL+hErEWmnzuZ2Ei3yVNkI7EttQcLHrMuAIPK8uNj7r2CNXXva5klqxX6gGdYHk+qHkwGJMFvGxpru8gIVJwpz0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jShrVZrJw4eRB3UHqxu992l59q3va/h+WUCMR7ib+4cZ4jYJT
	MKwg27H6uvOlJAq477ubTYCmGN8hVMfHmohPLiTr26S9pki5VWXcALYS
X-Gm-Gg: AZFdTZeKEJePn1LJHyS96zqViETWHheHzsgVGuHR4/TkTKku1hJZC2ZXldHOXki+nRU
	vzl80faVpDnL/e0HOwlS/P+QpjuT17cuv6aZyrYaJIkrKBAxKWkWd4YaOv2w9gOJE/1oIApjSxx
	caD3WXJeeTJY//bikhfAsetsTNpdv5kiTg4RmRQwsvQAhexfwYTpCLKJBW9XJiL8VT8apHRYZSh
	JTcvAgnSX/aA48Gx67cj54DwJqRQ3zf20RSIaeg2bSrNibClTb2KXbg8kS7QTRaoV8vkEPfWmgN
	vxZjXwUwMCK5tMse6JTK9+i7eeulcBNNQYl8hOalDvfnGeIA/PvjOodQGRMVbY+qkSmjFJKK3AD
	U0vSofulsq5TdElQ08zrqR8i9Xf02cJSAsnVJgRQxenJoBw/b/SEdWc4wQKifkq/GFCyukzo69s
	bQLnIj9tLdMzBzoy2tybD43xI/4AyClARtv2TkZ3TwKwu1MpLL8hEK1lwgvW3YnI/NPd4YTi+ij
	yHdFt5KEVL8r0C/hfY7yuSm6xbqoEf/pLinF2HiKRA9+nOjpDvJ0s4TCrCUiA81g2j3xXiQxRgp
	K+ccN+8zZ57bJ6BJOG826HUcE+tq17W0MDzn9WhrvpTx/iqfk4zqszBudTH3chYatUQs4qVbRqy
	4AMvSrCbU4e9lVBUvO8XrKLnqNxqmsGFerKqJZ31VVRSyg9xFnT+lsg==
X-Received: by 2002:a05:620a:2913:b0:94a:d48c:440d with SMTP id af79cd13be357-94b0030b095mr1601658385a.29.1797286004506;
        Mon, 14 Dec 2026 14:06:44 -0800 (PST)
Received: from localhost.localdomain ([71.68.170.161])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cad735400sm24956585a.24.2026.12.14.14.06.42
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 14 Dec 2026 14:06:44 -0800 (PST)
From: Joseph Telaak <joseph@telaak.dev>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org
Subject: Re: [PATCH] serial: 8250: Check THRE in the LSR on polled ports
Date: Mon, 14 Dec 2026 17:06:41 -0500
Message-ID: <20261214220641.21664-1-joseph@telaak.dev>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <ayA0ToQoWc7K332G@ashevche-desk.local>
References: <20261211-serial-8250-polled-thre-v1-1-4ec23e18149f@telaak.dev> <ax0FbCZrYomZaZlt@ashevche-desk.local> <20261213212818.21672-1-joseph@telaak.dev> <ax-ygBnSd5hm7Uy9@ashevche-desk.local> <20261214093152.59086-1-joseph@telaak.dev> <2026121420-ice-parcel-6020@gregkh> <20261214171951.84166-1-joseph@telaak.dev> <ayA0ToQoWc7K332G@ashevche-desk.local>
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

On Mon, Dec 14, 2026 at 08:24:14PM +0200, Andy Shevchenko wrote:
> If it has an ACPI (as far as I understood it does) I may help you with crafting
> the missing bits.

Thanks. For now the ports work fine through 8250_pci with their
interrupt, and I attach the device on the other end from userspace.
