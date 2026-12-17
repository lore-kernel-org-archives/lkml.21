Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534525;
	b=ByHpJh/pKCzeEftRxF2mRdmG+P3mGIpJMp7P3weKI4CycsDTAqRaNyf11JfNqdHWVNbw
	 XSKn9S/QnY9neWcWsMpKlbdKv6ONxNKY6BfWSswYMDXx0meeLkPLneHeu4tvjIFyM3g8x
	 cFPhq8elO6fdGExt3DUgokW44Cgie8Guf+Zgyee2Nd+Tylgbo/TXHJizBjTd5T+qRllRI
	 AFOnT7k8nFJ/dqZHyzF3PVokHfN68P8YI82J3jD+iaV94LRhGD+LEEycAwRysmv6I+uSD
	 VDhqsYr+UCGYie6pa3zX/KYWtfpH7RLVrTWd3vzrS/RY56QMKihKMOdMCuG5lu3RHpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Yud33LrrZ0YjKLysOZrR5VwisCpF6hFmxuoTfFJSMoY=;
	b=ehpip0mTHNMa2Pzvq8FS5r004H+tIXlIvkevO2AKWGm7mCknh8Ceohh0w6mbyF+67nFZ
	 iwit62fhMk5KtMrCwTA67VF4zgnt2+ZOEpNZYAgzRylC3w70j3+iA4QYKfhbTR47qj+5B
	 pkEXxLyns+KGXRmYrPiJST0PYf0KvqnuTn8LDxnYnFZxi3SscswRrFLhGuFsp0etxBaWT
	 qqaw5mrVh+y8inKGyIC+M9bzd/ckSSZ6+r6eZ6NJenev9zng2PIcND2HYjzzHmdznvT/A
	 m4jOse+L9C5O2MMVf7FUsL4eQBU178cMKivWzSpgALmkcAcUDDkA6LkiNrhid8f0N4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b1toCud0;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC364606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC364606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=b1toCud0
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f146d5607aso17135ad.0
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:08:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797534524; x=1798139324; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Yud33LrrZ0YjKLysOZrR5VwisCpF6hFmxuoTfFJSMoY=;
        b=b1toCud069oXnvbbwygac65PM1D1BI8f09D4RkOO2gKEFyN+vUCc57tKvd9NN/Fyws
         roSV2NxaBLiYXYX3ejRR+tMIATgPXkij/m9n+GGdrx4Mwc0YIBzUu9HcqQenOclhL0/x
         BkVgZ5Q6OGuevEW/vEnqz+FSUZD/BM/ALUCq/nFQRI+0QeTZI4WQD/nDMd0Bs6fMJtw8
         6vHTG23n3Kx0ihpO0W0vn0nw2mHKxufyompHARQv3yb57/Qrk8wG3X6rZwKHbPDrLAij
         tWjZZOjlyBP+cQbdyXjdVAeoJSvNhV4N5VW0ZqFf1Zf9ojsQUfO2PyJFCA3hXk36jyUF
         C7dA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534524; x=1798139324;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yud33LrrZ0YjKLysOZrR5VwisCpF6hFmxuoTfFJSMoY=;
        b=FFDII7mgpOzPbLIHW3LQT6FYU1yDk1h9t7eGh1exZL3iNC4eS1+7Vof5whQW0b+rFD
         DXDpQvqhAeB/3xY47P3wZAMOQGADLG94eayinfDQXwSGVXpMe52O8kr94fyBs5/T6SC+
         YU02pxf0Ug1jihMehvQrbxiSQmWCfxVQIP5xEf86UgajMTaQr765HFG84Q2QfROLNJ3m
         ve2L0B03KLZsJ3jso+U3uWFnPGKXAj0VzqCBOcqYR6rEXtNOJfFXf0dRcKpp4aCIF6++
         9b6KZAWwXl69mb2dY66bHTkLzCB+vCq20fmxrHimVcAAk1eOocJ3z1S2lCgLdGcpad+5
         Q74w==
X-Forwarded-Encrypted: i=1; AL+hErG6v6yvC6j28L3aPfAw7qvyiajKm29H13L/swiWjiVyBQm0Y/QHd+IO/PIWXBt6GQLJxz8Yl9EUxrRpxKw=@vger.kernel.org
X-Gm-Message-State: AB4q+uGM/+hLMnPQuF5q4ll0NFJ3iCQmLzPa0/hwxfjX02J5qrpvjXoT
	ErO/oXjH+P3DoGWwBeBRFQ9kEXnQl/4c/9l4gCeAlwbdDtcU9sRUF+dIoSh/3MGE0w==
X-Gm-Gg: AZFdTZcSOv3h0DjROm5c/OQRWP6Bshi66HfM7PdcSHLqBKW382QX/jiN0Ekb/+nnFK+
	SsoiwvbmilW+366tlHQG7mf1tu1tDudQ7TpxiJZqu7U0OYs1XLPlco4PwCaND7Ad27JdZ1tXMge
	7nqY8znltQ5LhHquQG8ruQlYwdzr4iwtImItKVqUFpURfYPd9rIRDk5nSFYKVcF6WE63lZwiR8f
	nsqia51OFiM6No/U/16U3/el5g45yyvX7UbeyP3p7r0RO2s3fGkypBBq9yCsk/guYRa+4IhGjL4
	SZ0pGHEOI/BaYZwO1FnY4ForBmG5vcMmM74TdiWKBmqqKnq2HPxghGI1srviUh7WxrGZqF4BiIj
	Kd069R8fIg+9cY9P1dn8TT8cI3BrcG6FBqV6OIYhMjf5VdCbJAdbPu1FprcZZU6JQ+d583BcdSJ
	f6b4JsqaIpLm+9B496K+6g3fXLXWgFBzZeo+vrVT0kJAsyBifA3if5CpbtLcHQy5Vy35cjE2ihy
	CToGLL3LXz+rECMvbPOiH6qDS6ndoRM++1UkB3UCS3aoKxwMJOFvzJvr+QtUSl/QRCi01Oc5yyg
	zfKY6qq7z9CMwHb6TUJ6cLfWyjuIPZTAK5zxUeCJloeAoAHdsWo1RNhGTLL5G5xtP2JIt+V97fc
	LhxOlphgtbkxRgVsvxIFui1Ahn+YivlHBzhhUfIGYEq/X1pI0dm/aV+IgD+C0xBzoC9aIuJsCp8
	7S4b/6MV30h5ZVI5VeXd80ZM9mSJcFfYxsRFJw5yJ7D3vMzJ2i7DsNkgZRKTsX0D9JEf9MFTyKB
	Z4gjGmPfw/fdn6H+Ko=
X-Received: by 2002:a17:902:c40d:b0:2df:42af:2f9f with SMTP id d9443c01a7336-2f568b79342mr152385ad.1.1797534523653;
        Thu, 17 Dec 2026 11:08:43 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509cc6895sm80736215ad.64.2026.12.17.11.08.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:08:43 -0800 (PST)
Date: Thu, 17 Dec 2026 19:08:38 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Paul Moore <paul@paul-moore.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 2/4] rust_binder: return EINVAL for failed ioctl
 argument copies
Message-ID: <ayQzNqIVvTknqAmb@google.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <20261217-binder-batch3-2-functional-v1-20261212-v2-2-3508f53cb975@gmail.com>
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
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-2-3508f53cb975@gmail.com>

On Thu, Dec 17, 2026 at 10:20:14AM +0800, Shengqiang Zeng wrote:
> The C Binder ioctl handlers return EINVAL when the BINDER_VERSION copy
> to userspace fails, or when the BINDER_SET_MAX_THREADS and
> BINDER_SET_CONTEXT_MGR_EXT argument copies fail. Rust Binder propagates
> EFAULT from the user access helpers for these cases.

Really? Then it sounds like the C version was propagating the wrong
errno. Let's keep the correct EFAULT values here.

> 
> Map copy errors to EINVAL at those three call sites to preserve the
> existing ioctl behaviour. Errors from set_as_manager() continue to
> propagate directly. set_max_threads() only updates the thread limit and
> cannot fail.

Yeah, let's skip this patch please. We don't need strict parity with C
errnos, specially if they are wrong. NAK.

--
Carlos Llamas
