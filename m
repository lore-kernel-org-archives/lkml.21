Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443888;
	b=a1uh2ubmdaYvm0q3jNUc6ZF7alaq/sc4zJoQlK+T47SQe8iO7/LtcUXdvBsUCANkoVzU
	 lrCMRPa8P+l9V3m6NsTi2qfDnrDNmJop5aaaeueOd5GRVHZyYsLZWL+Zd13AtkgnrLSoQ
	 RXHG990N/4gklGa8Mjmu/MwXMZFXSD5HJMgQLcETife7yWU7FjUfR7oAldc4zWQVwSD5U
	 AFHmPxtDSxcD18M/9cbpAYYuY53EZ3NLdOj4PRHJ038CPQxjkItMpu2vQNW6MIL8pxYP+
	 wH2R5aulyXpWobcWRcy1wzWEfzN29JBc6bRiNMn1i17bcNyHdHfIcuDrAnfOTMT4+GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443888;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ZNUNC781NqeuTF7OP07+RMIaK1Rac+P5bc/5CKpwdxA=;
	b=TUr7Hmfbtt5cuVRuW9ShE9hsc462CiOnN+ldVdfnp5L0n2Lv/CcXi3JwjyYCJbL8oFH6
	 sEFdwWunRM9n3G4N6d4HGjyaCfNW0zm0wfg3WuP3IJBdtk+mQaoyiuxP/3joDpgpsimpc
	 gvMuOMUQII/q5nr/ECCIL1uCz8S2qvZur1KInezWmm7H/w2jK7r17S8zqFxFZEBPA8rVQ
	 5NzEQQmmz6zwWtaQPARjNxW2buNahrnl9AplOSI3/jZXYXZHX0i5lfw+KObm1/162Xvp3
	 OzZpRYIAvysX7jBM5CP/qCMKExeQhPxmNtiM2szPw9d+8IMeZIhz4zfCHBSO2SW1+Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bXAcC+9S;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF79606A33E
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 17:58:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7AF79606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=bXAcC+9S
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f048bc09d7so12485ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797443888; x=1798048688; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZNUNC781NqeuTF7OP07+RMIaK1Rac+P5bc/5CKpwdxA=;
        b=bXAcC+9Sc0BfzWk/Z80Bp+kc2Ufa1LT5czn8LPs92wmjneEoMQO6kRWxZJQd2BUC1x
         aTEa8kAQnuP9q2ch57pVQCSHZ/WcRXTRNT3aAK+p6rtxdBqKCtuToJTEkonY1YeXazzC
         C56xZ6PqoIdqO5Np0Xu8XnS09uMujBac11L4ENvG6jkD6g5AOOu0fPpBJxR4ZyAvG30C
         wRYE1MxjSqfjsRsylSN60PeOcgWxrW1rMBlwVkkFCziq2wQ2rCSTqYM0mUd1wWLa4jEB
         lO2wKRnq3Ags4UgI4n88pS+UQ386KpvoJ3seRDrz0fVRYGYfDu2EshiNja8vWJvW20E5
         mQ9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797443888; x=1798048688;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZNUNC781NqeuTF7OP07+RMIaK1Rac+P5bc/5CKpwdxA=;
        b=xYTdkslEgxh6GfVfVc9C/0SmVuxQOzqap7P0tbySmm5FshnP2Hvyxv5S1CF43xxKmW
         gMIlMhvWpAHr9+gF6rJ2Jo10a0guZA3nkhDO9z+AzeNf9tuaE9r6GncZoXMUyXBrSx7x
         VJ8hnTjmqKDbDvvmF01gcD+9HxwpBt4xtZM7v6i2WhuKW/ReDKB+rmimDdTHv9OE2u3t
         DHk/jCV8v9a4/xvge8+Uqb53fkmb3pdr99a+57BEmTMT+rKOBPs8IlyRLF/pXdA1ujNd
         P5H4S0waS99+Ep4q+ZQuSlbF/Eaqj3ZTTusm6ycQa2eNZsvV1Ku/eFDYVPO12yGUuRwb
         zZTw==
X-Forwarded-Encrypted: i=1; AL+hErEqrmgRFFUtLds8+H3ddeBy0DHbg2N8jUsr2i96zq9+Svd/BFXNQCwTUEuywRkpqvgZlVjhwLF2/qoLUnw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFKuE0lECNHsFI49fGPfwx1KM9d8zG5quyMQiSEliE9tCBHt9os
	bgA+kBCaw7S09U0CB+6sPgvbyXzsr+0dS1xM/rLVEXwN4Z55pdm2HZKDmBdzzRxXlQ==
X-Gm-Gg: AZFdTZfMwy5SCyOEq1vi1lCXtpbvpyPPW64b3PB6+kaWmX81BDE514jZRoZEnpSnD79
	XP0EC3lU8aTQsOpNeVax515z+H98uj2QCpcsgH8pba1m0zdxaS9ZBM1RlY7TD+Q49X3Ce+ALDAJ
	6Dwj6nelo6wF+hAD8IOwiAT6hqs6bIKQVoQvvjRJ2Rvtc++hq0qTvRIqAziBxoCtV6NI1tuesGH
	+TfDc4uW0VqIOsbrj3n78p4XFMd4RHktPpjoL+Yqql5QkLQ2OXcMExVAUJxlAfqkRluj1I9jV98
	QhkAnINhYwXb4Qn402x3SXsuwq3pLymDRI1bGtJwJCmDGs2aAXAGeCTDhw6PmKmjHZZm1Cddm9f
	wKzSOVoh7z0MR3O4Hmo7bxy1TLdXmbNzhtZwYWbWCYa4jw/zHUgZXl2o65A4zvMTXIt0BsuynCz
	RuszRm8Rg4mA/5EHINOicKxnd7ZetYKbc55kAgjSUjnO5EPsK62swe8ALNIqmIPq5OonWfvCvaO
	q6Pn5B6QlT95nalrAsaM9V/EsH38wrF+oXKHfXt3zMqtDygKenuD0q8Eg+P/YzOQDAE9LMRuyB0
	UIXJf/0kOv/ztUYkdksxIKYiWkDIP7rQoSlNKwA8sXXRxfLbK6NBsRZQ5gWSMqKIG17VVBb57TI
	IFGgCa7foSgZkZ19kbsH4uX+WraWZzsZgmEVGWMleTEWFQVOx/vpHLGlM9WTtb0sQRoc5mWDgmG
	sxbvsNVaN8sozipp9RXN92Wdm27LuSVxHsjmSqZonuRGxyTIh20Sx/QfW3Xj/TvsjsfcdiRxhS7
	y/bnLEoSjcrIPVyexc=
X-Received: by 2002:a17:902:e848:b0:2e9:7ba2:a8bb with SMTP id d9443c01a7336-2f53da1e0c7mr324265ad.3.1797443887232;
        Wed, 16 Dec 2026 09:58:07 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3e6d5786dsm2068448a12.6.2026.12.16.09.58.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:58:06 -0800 (PST)
Date: Wed, 16 Dec 2026 17:58:02 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Alice Ryhl <aliceryhl@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 1/3] rust_binder: use KVVec for transaction-bounded
 vectors
Message-ID: <ayLRKkfRWFEnHegG@google.com>
References: <20261215-binder-kvvec-v1-0-ff0fc90293bc@google.com>
 <20261215-binder-kvvec-v1-1-ff0fc90293bc@google.com>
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
Content-Disposition: inline
In-Reply-To: <20261215-binder-kvvec-v1-1-ff0fc90293bc@google.com>

On Tue, Dec 15, 2026 at 02:32:24PM +0000, Alice Ryhl wrote:
> These vectors contain values related to things embedded in a single
> transaction. Since each transaction is bounded above by the 4 MiB binder
> buffer limit, these arrays cannot grow unreasonably large.
> 
> But it turns out that they can still grow larger than KMALLOC_MAX_SIZE,
> which can lead to a WARN_ON() in certain cases.
> 
> Thus, use kvmalloc() instead.
> 
> Cc: stable@vger.kernel.org
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Signed-off-by: Alice Ryhl <aliceryhl@google.com>
> ---

LGTM,

Acked-by: Carlos Llamas <cmllamas@google.com>
