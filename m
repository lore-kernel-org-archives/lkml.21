Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798408029;
	b=B+uCx5IBBj23CbrVP9nQL4uMm+dvPxxAtnYrbUlHkAqcm/pHfIDj2aZlJ5bggyLQUYkM
	 0SgOA4ICGmZW4ISPAAPTvDmusy7jJNP3ZHbvQg5axKnuHxJDELU15hJqMms1V8z0oYBtL
	 PQvXkqlBuWnb6CSdrT0VjL7olKAKvVeErqSDZTQgoQ8m4VkBXZ/IFFXK98pT7TPSioxqy
	 Bsyx2tUWH/JyFlaFPznblgZQYTHnBmHX8QAcxpw273py/SVSWZOEpR1aDQU35TB5sAS+e
	 zeH9b85zc40Wn5FQwReabmNFabkPh8fIx2aqPau6a6MsWK9eeK//I63pztP6KgreIvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798408029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=lDLCRDWYbZx3EEy9RAvdRCRjW0jWoWpVsqxH9lFbOro=;
	b=U91ZBD3zHLK7Tx15Qzhfnfbc8dSuDxnDOEnhJqkUVGv3Xk+sLI4Hg2KcTPCH0Cm0oQN2
	 Bnh+X8THd2mYd2ZoAXSTk0yj+3mwgONlDfHqqdG2PJv3rOVORtbbzRqVskkEipO8StGjZ
	 gIUTfnl6R1hqtoFAWMyjpuOQuglO9jU7IfpjqT84Q05sb1GqC5dMY1xlhfctz8xrpOLsR
	 kE0XQTd4d5b55KuaNCp6Qo+MJe9CPsr3GI2+B8xU79h3do7KD9KUvs9HeynXysP4tDCn/
	 OaXMtwuvxKV/AhtDEIG0tWZskTCt3XOwtTl866HLpzuSn+K0RQem1c/g+pQO0Dw5XGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=biA42h0m;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A5E0606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 21:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A5E0606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=biA42h0m
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so34510265e9.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 13:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798408027; x=1799012827; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lDLCRDWYbZx3EEy9RAvdRCRjW0jWoWpVsqxH9lFbOro=;
        b=biA42h0mthVpHxFNe8CmIoHsxbM0bk47eWpg1SUjl1uYh4eaBkAvxBsn8ofJE7fISe
         KOkfWO/Iz8JPNjLlD17kC8KKpTjBYHTXXumrBa/r3ucruwfX8eA7gZhKtxRx3f9tBcIM
         9rhCPkIHsTEJqgTkBk5vr8YFE9TmY0o5XnVP0uKgaKtzKqzltWUH5HNWOrA+BQILhaKp
         KmnaelvdCSU+rEJi+pTXwB1NAC9GMsTJ+4eiKZ3Al+U1+FbhlpNrZTXmMjlzyiPkzVo6
         wY7xmrRuN9hW7YGYBAEogI5m320hFvx+Ft2ERDTvQKzvXenYE71uXPN5fGXle3i7zbdo
         4tJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798408027; x=1799012827;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lDLCRDWYbZx3EEy9RAvdRCRjW0jWoWpVsqxH9lFbOro=;
        b=M+HaUC3htqJPr9ZewJTPKb2gTChH6ey0h8XpJ0WxEImLAGc1tNLrcI5/kgiSe3Nphr
         NO+MpL4kD9zrlCs/PfhQcvgjURXt54O9DX9SJahefLpfYqdOdvXe8kvA396VcTwb5eeb
         fOtVjYjvmcuOoJiBaQ6JKcBRzYeY2XrFOE8r7u1Tp5ji+I9G0slpjxmfPmhkPX5TvkcV
         abWF+fTItdpwgya1Aj/15TmdpLLX/N2cvq8gtLZV8smkZjTok2/HN0wGqEPb2sMcK9Iw
         5SJZo3s593isLE5RfUZOlfrQHrNqIEAuCTlcaJL+FE1EsCaVh/8jhnXsmVkNd839gxNy
         sHZg==
X-Forwarded-Encrypted: i=1; AL+hErFhHnLTze4eOyklZ59+VKi/P/UjSdFMTRLOnwXYKeko35zegeOR3dva07GBApkZrEpScUapGQyA1e+AzhM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNkycYVIG87t0l2yxUC5HXGZrBDhxHBRh9j7JtXWvtBc1jqUKH
	MikWaL4449MFHPB0gfIXOT2ES+Uj0Ev39s04zXIffwSN7+x4bCjvoa10
X-Gm-Gg: AZFdTZdcCGH8TcbyTU72j5oZGk2U0j1NZDOslG/2XZB4/M8o9fNxwUcDJnSA+3EURl0
	BUGU5SC8ET73k3ZsSCrTzt7/QTZSf3jY2rato8Xx1Xl5veRDBqtGGrVu0Ze8XN6vaqQ4HMEQvi4
	QqSMYPXrV4u7fxJ1HQDlqb6LYZ17bV5M11+soW5DwYKgNPwy4pKMt8pqzEl+3Yb2yhonyDCXf5s
	Vv+VYVSN8bNZD3uH9Q/QodV4oWfQ41izINOzuzaoFy3dTR/sdi6k7e5hbGQGSKN4J9wBRN6COSl
	NkSbcQD761aHBVa8T5GiDkvtVgr3MkpE6a2UIZKOvXxbVdx+BlOhQq/6WJUd3AnuXvaoALd+riZ
	oxCOoWb+/skpMXUVG2FuTd5fsO2izGLLxesNjUtb11zF+E6yE+zZ0WzBH+XlPQmxKaCLJmGYSz5
	mLGJlAWqZPOi/76dAhHGtVEmqsLs2L5ctLhKG6O8fpJXrmoiQz0aDJgD8Kzsxr8C8H6Qsm341Cd
	23zYavlQI6uGhpcYLuhwApyxEzym0w6ZaOSbb9+aS39vyLtO305Bnt5xUkQlzVxDs8FuQHgn2P/
	8CXwCR++jdNQH7ot0G9vo3T7x8vrUvfKFgGc3bgYTnrb5lgHL0qlm5l7fEHqKnnEvIFzwAEZy9O
	l5h8xBer6dS4dJ2MMHLNvNuEkjMwUviS0Dmg5hWWacJ9ZRjaIA8oD44IeyX5LESvVvu+6mM2xF3
	IoVYwtw1Fma4lMq8oCC/wV4HFqLQxlhgC4wrsGFbdc8n7OYjFJJ3wQTIosqzInbjvKGYl569gef
	w==
X-Received: by 2002:a05:600c:4f4c:b0:4bf:341a:a8 with SMTP id 5b1f17b1804b1-4bf341a0169mr37639505e9.28.1798408027143;
        Sun, 27 Dec 2026 13:47:07 -0800 (PST)
Received: from localhost.localdomain (dynamic-2a00-1028-8388-a84e-a031-d5f9-01fd-ca52.ipv6.o2.cz. [2a00:1028:8388:a84e:a031:d5f9:1fd:ca52])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46af74bsm454854855e9.2.2026.12.27.13.47.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 13:47:06 -0800 (PST)
From: Josef Schlehofer <pepe.schlehofer@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>
Cc: Russell King <linux@armlinux.org.uk>,
	Linus Walleij <linusw@kernel.org>,
	Imre Kaloz <kaloz@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	linux-arm-kernel@lists.infradead.org,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] ARM: allow big-endian kernels to be linked with LLD
Date: Sun, 27 Dec 2026 22:47:05 +0100
Message-ID: <20261227214705.1537-1-pepe.schlehofer@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261227193039.GA885922@ax162>
References: <20261226182336.25194-1-pepe.schlehofer@gmail.com> <20261227193039.GA885922@ax162>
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

Hi Nathan,

On Sun, Dec 27, 2026 at 12:30:39PM -0700, Nathan Chancellor wrote:
> I don't think there is a point in taking this patch now that this symbol
> is deprecated and made not selectable with the dependency on BROKEN
> added by commit fe91e4e9da70 ("ARM: mark CPU_ENDIAN_BE8 as deprecated")
> in 7.3.

It is deprecated, but still selectable on ARMv5. The dependency is
ARCH_MULTI_V5 || BROKEN, and ixp4xx_defconfig explicitly enables
big-endian. The patch leaves BE8 behind BROKEN.

I checked that defconfig on a79543c10b20 with Clang 23.1.8. With GNU ld
it stays big-endian, while with ld.lld it silently switches to
little-endian. With the patch it stays big-endian with both.

IXP4xx can also run little-endian since commit 2262f02ac2aa ("ARM:
ixp4xx: Relax endianness"), but OpenWrt still uses it in big-endian
mode. So I think the patch makes sense as long as BE32 is supported.

Thanks,
Josef
