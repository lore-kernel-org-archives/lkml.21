Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796468474;
	b=MkHbZrXF5mAY8Yu18ltSdbRGQJMWDBG4QV7MYDh4chETGxJ3VpaqrdqtFFdpaP4qoyle
	 6RRyI/3Nv9IjHpU4IvtSxe+lU5MMjHJdy7cm2LvgHgCKZ/dwxGrKmt727c6P1w+znUpnv
	 gHeKYXRNpLde4q5UU41/UifUYE3do9u/6KgD8Mqapr0PKTwQLb4FCDacAQzQb5AsqOvAr
	 c3m4GIfjehvgBPimHVQiiAJdSrMZmJjeCkBXh9RnixKfynFDWm1XiYE9LncMQ+RwSoYCs
	 KSwpndbHl1pjoMzjBNTZl6HJGYQkODukJydUFa1+3+EICksKhFzzkbTd7cj5bieqKDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796468474;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=L71wMf+t1g/ab8VOK9xB2qDz53qK0xyv5lcdB51QFM4=;
	b=b1I/oBOFAn/xBOBlTaOeQztmt12/BgGHoCdwn4uY9qrf6I77CU956tIP9NgBHXUywfeN
	 qHHiL0xNDN2cB0imvWg+lcLHBPHnjGmDwSOClnwIBHOPE6K+VYMQefjOBMLVVAZLTPstY
	 QFzb8NWqoTH8d8PP9qhNO/URgiRDIaOslFJ/CjaRdKuYPmUgW4haJSoh3uLYBQDOMbZUh
	 wRUlDrlNtz0qdzPf/AAzufsqRvqGKMGDmXiVM/KmiHiZrKVZ0dkDQosBZhtAFcGJix5WL
	 3DNq6mOqEyOS56MZzzhcIXDvrAjD7P4Tnh7rWLqAX5vbhfwy/SB5oUFzYG/ddLb5CLw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q75RrTxL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 439E2606A322
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 11:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 439E2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q75RrTxL
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b5d5df1f13so1860631c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 03:01:14 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796468473; cv=none;
        d=google.com; s=arc-20260327;
        b=WMYvYFgCC8EqIwCKCCsNYZMrlzu4rsnR1zp3oN/ekr1DjYMkHqO1eLa/CQ5YDndWax
         w/BQQSegP1DiG/X0cAneKZ7gECymQciw14Ls0F1LsUKspHqIXuSQ9kLcDpxr6W65rG0U
         zxWW5/pxkgYnu0vf4oimERjBgfW9fdFJtxSkzRrN8nR5+67cXDeb+fePve/XKQHCbcFr
         4r67/CVJUgJk1Kn1VrFQuxbyrFW7x0/Atc7ijZ9qu6eNgCzgMBuXjtGkl7UMH0lL/DXC
         PkmS+Ouvy3FtqHegJYyOil5aztj+XsQfpU6M+by62gHrYiTrCszJMHtBYuFUMSAeUn5r
         I9/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L71wMf+t1g/ab8VOK9xB2qDz53qK0xyv5lcdB51QFM4=;
        fh=Q68E1hrCELbZ6Duqx3xangVd4QfhHFO13bCnNhsAoPc=;
        b=j6c5UjW0FAjUsgx6GoQW5yqfKc5hJDghA6HrCWo3ye6M4jTlhlVlvYKgAqQdpqAtsv
         1z5fiygh0JLMF0H4/n1WLlg+Rl6sYxcg5wsjbevX2BMfjfBLf9Tzieofc0xAHmh4Z7rj
         GdZscJ5n0yVqhgHzHG6/R7un2jTb6k+nUYAXERahzWt60bJymMK15+TD4nx4+uIdv8e0
         k57zGjYssR7en7mGeJwmHVc/xpbYTZnR5eerGbn6c9iZfDKk0hcMciodTK7U1Jzk/ws3
         +4tC546hQ9TQysM3tqqdWvYo3Y2Xq9Shz0ZHu8HUqYxgpwLQJhoVlqQX/Yj/nh7yT2QY
         1/Rg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796468473; x=1797073273; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L71wMf+t1g/ab8VOK9xB2qDz53qK0xyv5lcdB51QFM4=;
        b=Q75RrTxLFQbKx8Pwreq6nPqNFgMtru/9S1Bp+Bw6nK6lt+ZXXSbkeNzoEHmapj3WvK
         wfjUplqLOSVjwXqAIFMp5gXwYhWwH+bs/ax+TJZL2bx0VHkTNtUY2nQzfV4jN7JEjOuR
         x4LMU7sNyv9tTNmoLHKCO1DWeeL+P2/gD8/prBkf7LSMlcb9OiwaMeFdIUHKCzgEkZOK
         ZzCX/s86M1HTulAGD/K4gBGEQJaWb+Zl5GeawXMW1fxiogmDgNvntYKq3twJkb0Bq+iq
         AFWDsFf8uN8aiMX7T8QVna2OeI1krd8BFJ6yW/9dHOEnj2xbL0d2WtVMuNsbjv2KiEzD
         o7Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796468473; x=1797073273;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L71wMf+t1g/ab8VOK9xB2qDz53qK0xyv5lcdB51QFM4=;
        b=JeqO+M0DSQlwRzXSh8LuDni9IoL2Oqz7RYKk9KD52Q3ycrm0f2Ac6ANQ4DIj6QS4QZ
         ncnN9X0s+s9GgKC+I5yeY+/Bu4uY/4whX8pKXhe9KKbnhs4d2ig1vWaAMBfk7Z05GK4K
         3Dp7kT62P6aSGu8gVGsmp3fLg9ODrKD6NAwQSLGlrVl45sKgTi5DQuPuGWDy21BXYYZL
         haSJopLBORYDx6ww+RlNS0mBVkKTsQxJJZjMhFRwQFGmwpBjxzXCPst2YvyjAHZS1a4b
         xKbSrhEfwsOnonJ6LkXGFu4LcSrBkQ52IEAM4/QqBJ6iQJWHAM8+/kCAfbl6YSuEGZVS
         ZcIg==
X-Forwarded-Encrypted: i=1; AL+hErHNbXThBUsqag7PAfy9euX/84TuAyCpytTS+pB2+o60ArFoIZPOahBq6G6PXiPxlxi8Ur246mKgTxlVan0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+zCxuclW8Dlf189I4SpznUXID/H8wm534TPqMVbai28KfKqs1
	xrSgORTKSj8erdXQ1UnUDCPgxLoc9/7OyFFEYMTz+7qCTb0+ah2X3mXNAecQqr50+PBFHk77zhA
	tP+ReO/OBl6zM6gyectjIyqYM5rGN0YySSRelCgr5
X-Gm-Gg: AZFdTZfY4PmxmkufaWoAduGIqWjf+5R8avVp+GWgaWCbc7kC3gXuLvY8Aw2A02gCX20
	L+cf1q+RdQyhd/YRy0e6Nkvbv7jfIAlL/TFltpOYL/J9LiYFtiMZ3uKzInZG7TCPVG9d0G7lXLt
	YsU+h6/H52/SJEip2WmisNqY7DCsLuCdVYMtHBSm6mxSDlOGDmHTP17Wb2B8Q5WIuihO9APGNZh
	6c6euZKjAntmZoMeFwxePRMalBaFRGr+kQLuaN2/fGky/X1Ra9433ucdoLRF8hiAY1cJjtY0X+e
	Wi0FxvvAz925ByFY9ZvmH5W9wdyFg3SVWjz8hUV2XQKPTCbcmQouF0+y3SqPMNGJoA0jvLPFF+A
	u5BYoWTNno/KIjGXJc6bUMDRFuk5oUFqX3bNDUsZNSTg6gJB1eKrCE98p4lihRUYXvXzp
X-Received: by 2002:a05:701b:2203:b0:1b3:a89c:c456 with SMTP id
 a92af1059eb24-1b5d7105494mr4143806c88.6.1796468472373; Sat, 05 Dec 2026
 03:01:12 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123104616.226112-1-elver@google.com> <4f7c329e-d722-427e-8279-14c55fce7d71@acm.org>
 <CANpmjNP5DqQwUuO5jKOK=KM9njyBNnY5xHbL--QF=r3ZjfRELA@mail.gmail.com> <e19b049b-330b-4cc0-ae9d-1936a44a6979@acm.org>
In-Reply-To: <e19b049b-330b-4cc0-ae9d-1936a44a6979@acm.org>
From: Marco Elver <elver@google.com>
Date: Sat, 5 Dec 2026 12:00:35 +0100
X-Gm-Features: Aa3M54rSob05nu16ngWrbP_B5b8pYF1SBqI_FRlQusTW6ZZpSyTwuOrWFypHmIk
Message-ID: <CANpmjNO1-BZMZyUb9w4GmAD6YJ3naqk6wL93ja2NW=bH5LTYMg@mail.gmail.com>
Subject: Re: [PATCH v3] coccinelle: locks: Add must_hold.cocci
To: Bart Van Assche <bvanassche@acm.org>, Julia Lawall <julia.lawall@inria.fr>
Cc: Nicolas Palix <nicolas.palix@imag.fr>, linux-kernel@vger.kernel.org, cocci@inria.fr, 
	kasan-dev@googlegroups.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 23 Nov 2026 at 18:08, Bart Van Assche <bvanassche@acm.org> wrote:
[...]
> Reviewed-by: Bart Van Assche <bvanassche@acm.org>
>
> > Aside, do coccinelle scripts go through a specific tree?
> > Otherwise, I might just take it through the -kcsan tree.
>
> I assume the above question is for Julia?

Unless there are objections, I will carry this patch through the
-kcsan tree for the next merge window.

Thanks,
-- Marco
