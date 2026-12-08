Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796727078;
	b=jMBYfKXjkxkFIlgP6Ek0Sq2A95ixPh8RBNcO2nWCHtP7cE+uOiztxuCn1XPtznJVJJqd
	 64NcfmEFhteCS9hsVXu9Uy8aCzjgGeQ7mJLP7Cx54pTv2j/HltUXp+SNUHrSSRyThGrnT
	 JyN84912G/ZOcqrU8fHf1W+YIG6T9+soUFAQlcMDtJWNWJVfYXxz6hoZHnwYgQNfo6Ela
	 ZEGKvjJKuq0iksSLDzpJqW1J/4ZmxQlcFOtE2zKQUsAt2wnNPuEesEjgAYQE0J3zRbpAP
	 AHBR+o8he6wDVFJxbDd0A9LaDlyZnVpgdbMcvCCWKuQICLaeotQdV1DoKUzX9CeWvsg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=p1bd4wRgOzMjkISlISeDt59oO/37EhaXEh4B1ZIrvHc=;
	b=1t8nAWJ7IcO4gHZD4a1aFZBOKErMPagylyvED8z2Gu4m0kwGRYYVZaCYPf8Tss9W03NT
	 wz+o/+ae81BcFaQfwFaAWehQuzeOJT9ignoFu/r6UF8JMrtIIT8jJHMzfVtZbo1gLD/BR
	 YJM11gwiljGSCrPpKTM2l2QLwtzfjsI5jf7w2riyv3y3lbsrQYodKq68k9Wlq6X8mv1VX
	 2XINgr7BmA9qho/XOo6QZJbic58SU7Vjq7l1iaKRznmoe9YfSwI7PzqerrIP8VV7Q1pj7
	 ylY1kYhFwQPw46kcTCHfRsf8gQxMGi2orKn47fpq26mi/Y40L/RAwAvp1zWXIKVymFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVb9ZLhl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34A99606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 10:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 34A99606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HVb9ZLhl
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c335ff4666so282546e87.2
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 02:51:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796727076; cv=none;
        d=google.com; s=arc-20260327;
        b=N95TcuCcOXoXvw2mFNA9HXGcEfVj7YV4KMB2U+Awq5wGiSbJpDCw0aoYvnAXwJt6K3
         8WTqHry4YVr85fyxfJMtM2TbUamWdZjDrwWez18fWIplgFPnN7EuE3B2AxoFpudoJRrZ
         6x6VkC5+C1vYdeNAnlERemH86s8qwY0wFTeLkK07Zh9CCi9tbfQiIU9QoLfl0wLAH3/V
         i/ChjGRoVXcrj5FldBPocqsHTT2E/BYf52Y7y2BjgbAneFlgSvd5zqci5j3oq9i/XieX
         RArECafbVVTSoKlFS5kZsaBVyep3iIfGPmtEjpzmO8pIYf5qwPunQqj/HGmiE5yiumWQ
         D6Bg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=p1bd4wRgOzMjkISlISeDt59oO/37EhaXEh4B1ZIrvHc=;
        fh=dGjQjHo4rQ5eXHjH8W23MVanNwuN6ct6GqdrzQHlGLU=;
        b=DnDIUSV8nNmj93XIrpIPwoS6smG5CGpRXYuAW7uOPODaRMrO0ajPR8wzzdQ+u8Knhg
         Z4rPW9yFqvPAUl/7AAvPBPkHuw+CameXupThbSY8EeMFxG8MDX3SH6bVa4vqmRcuObTp
         ByNmZ9WbYAPtcZbJtIPTONV5m22v04QikXCGrkSx4IzC88PndibrwhuR+JF+WB0xiFPi
         9bB3IkKmYp+cZleaecWM0IkxqTt0MNOOygyUYh/7Ebz2L63v7ROXCDaUeSIroQtDtnyj
         rfJSO+drqwgMur5yhx3Y9Y8n0T2ik2Kcu22zH7gySm111EOXr9OkxYHJeaWlO/eoTwly
         tc2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796727076; x=1797331876; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=p1bd4wRgOzMjkISlISeDt59oO/37EhaXEh4B1ZIrvHc=;
        b=HVb9ZLhl4XljOWReZIoYicKfTKzxf3oRWMmLBB1r2a00+M/+z7X3bpMAtFXv6JVqyV
         nLyT5DAxNn7q7jvBah95gU/MfEsjujANrhaPjz33fD+s4MnIhFvTQmoY4xoDTk9g4EWy
         DaMAy5IqSOjuaDKDuLidUucymwpp93CzIhJ/AB1PIZoNJloT4xxlOb0xImtW9xYgJ2/a
         teyaWkAQfzxvRoAk/YXgMsvkJ5fbX7tjNvBIQTwi6WtLvhHazRlBR8WVwSaNXDf8bMrI
         xJmkg1dwCI+2cyWAqy61oVubJQ3q0naQ21psvQiztgNppm3552o7yezynQ++Zzjib/q8
         O4Tw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727076; x=1797331876;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=p1bd4wRgOzMjkISlISeDt59oO/37EhaXEh4B1ZIrvHc=;
        b=pPN1cQ+EljNr4wUtmLJC2T0aTjurUJnwC7nbyCAO5Gq4VOY6fyFeA2JlL3Ki9+t3t2
         5uDJFxt2I4phgg+Apoz/MVRHIo60p/GI+6713JN9//PD4nk1LhCa505bPZgxsMxDVpoC
         dZZEBIZQHRRNvwMQAB/1+ZUXIjE3T0ClbFtCe32pKu0z8Sfb/uC1oile4j5IaqOvlE5J
         XLZi25NPNbqtzF2pswSYAiPH+EwlvE12RP60JiP4zbi5Sh1GjOgN0vhtnYtTNJBI/8vG
         4nF1gm4gP8O1mQnKyA/WxgW58b4tQl5ebQyjvtQUdPgErXAEoI5L7o4K2AjpUylypATL
         GE8w==
X-Gm-Message-State: AB4q+uHzD7xC7BlgMDZPdl+rl3x6y+BIqJt23uPUshraX43h9jCC3TjR
	/BQz4R1sIU2onbPFNVLXp/IF0mrkOKDz/cJA8O533BUJIlJkXKnKyraZmH/bqA2LK/lZXBv/F+t
	nGGaVVxRu/GxDyum3jCivwx12/+ZDmtQ=
X-Gm-Gg: AZFdTZfieNteI1XYWOAx6m4rQE32m4cyuvvXPqEJSOnv+oHr+TaqIqZc1N0oLrDxx0X
	0hA5Fy3YoTYgRLuewiEJd1Aiv8wFKoVYSAs3Tz7+oTJ/wFT2wIYqikCQB9Z7qZGLgDl9iDFwgOS
	LDLNdRkffUCcDpkfpj6rvdYuuVKsZL35gYRFTiWkoZiAVTUkYs5FVyj5Ci/9eUvXQ2rrd8rUlP/
	VFaPUGKT8JkXwuPZJjX9e7j9Y5SqRWWwOdAWiQnVFQDgY3k7rYOQ3iqXJkoug47UbBA6oluIiTs
	hbd7Lf/OlBLSmgxaXxpJq+rjgpu8bXslWD8DpbuPpcCJAxN4+sGwDoCr3ZOHUDL9BxEz/WHfvzd
	4umuvBIpwdemtFmw6KBnaFPUS6+gfIILUDHiG2PhvLxuRK4ecNQV/DEWq3LrLCkKjgCOuWKCxtx
	vIlfv6zoqBlHglL97yrjB/CE71v3LUMjnZ+hRjY+gju7dNQK1iZtvi+QpWgt32s+hV4Xgn2SYdd
	OvG9hkhdZo4yAbL/Kbl3RkODhQwuCO3Fz92wVDZ2tRyJreWRRCCR7JcjMLA14rCjKMz/1l2
X-Received: by 2002:a05:6512:304a:b0:5bf:ce24:38c8 with SMTP id
 2adb3069b0e04-5c38bb0a5edmr2852854e87.4.1796727076051; Tue, 08 Dec 2026
 02:51:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201195847.3692425-1-jfern@kernel.org>
In-Reply-To: <20261201195847.3692425-1-jfern@kernel.org>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 8 Dec 2026 11:51:04 +0100
X-Gm-Features: Aa3M54qN1gZt6mtS6dDwntFo3xTxzlI6mpNe7_j49-WKbvqnBt3_WNhk136vF7M
Message-ID: <CANiq72neNHdfeOTNh0_moaqkYjckhA=JnCDf=hScdcoWCTqk4w@mail.gmail.com>
Subject: Re: [PATCH v2] rust: rbtree: remove redundant comparison in find_best_match
To: Joel Fernandes <jfern@kernel.org>
Cc: linux-kernel@vger.kernel.org, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 8:59=E2=80=AFPM Joel Fernandes <jfern@kernel.org> wr=
ote:
>
> In the Less arm of find_best_match(), the current node was recorded as
> the best match only if its key was smaller than the key of the best
> match found so far. That test can never fail, so remove it. It saves a
> comparison and reduces lines of code.
>
> Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> Signed-off-by: Joel Fernandes <jfern@kernel.org>

Applied to `rust-next` -- thanks everyone!

Cheers,
Miguel
