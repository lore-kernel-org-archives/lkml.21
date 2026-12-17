Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797534738;
	b=MpPFl9LG7arqKJxI3GhbD/+ssyW0PcX9ADfV3y61LYnQYkGZhTz8gw0RbhUUi/pa9M3N
	 12ffMK6WfOu6sCG42M34RD2qTu0IldFlfK4DF1mo6kf8rLfh8/Y1ee+t5f6qZRwQKEY8E
	 VHwYDwNidqDZwM0rQGasCjiFwdWPZyLdL5QTh4KVV+yzugG0qx5O9kM7mf0aV4CddH0z+
	 iI6BdWZwazqFS32i9Jn0jHzSUZhW9lih3MPDrJAGGuSbwhuJe2+zxga2U2MKoCcw7cHMw
	 DuSoGeBPxadcfNKNV7ONUYUC61s6Xc8+FUE+PfWL+EUzpUnlA9P4sjmM6bNbbeutlBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797534738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=b60NFJQ0FLvC4xsiidBYN+o4CWMerbt8PGAB3FzS95g=;
	b=ikHrMtRx/74SUt2codDap3rz+9Z4zjA+4vE773mG9suk0Qx/aVWi1owGvp0yLzkzf0Cy
	 m3MeXgclUKzCXIcqrbIyWccU1INFLe1poaugmCpN25tphY9iXuQMB961aFW5+T6InnRrO
	 UatILonQojjxZopIweB1wjvOhXmfUsassHpZIEgq95N4M+0F5xGgWC8n4KQPkaU20HLj5
	 BUadaa7N7NTO9lHV4vxhcZ9zSuWuOvQVU74GA6fnl72WBKkS+Iqp5uPFbSjcxhdU6Xqax
	 l6ErHijWHtcohIZySJ0lOSBFNrR9IE2/SjjfsOJHajQ/B+00yONeZkUGBXkD9YLD0CQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FxGK7AHJ;
	arc=none smtp.remote-ip=209.85.214.170
Received: from mail-pl1-f170.google.com (mail-pl1-f170.google.com [209.85.214.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F0C8606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 19:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F0C8606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FxGK7AHJ
Received: by mail-pl1-f170.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so5465ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 11:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797534738; x=1798139538; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=b60NFJQ0FLvC4xsiidBYN+o4CWMerbt8PGAB3FzS95g=;
        b=FxGK7AHJPy1Qp5m5hu0LJ9vWZ/rOyDmUARh16uguZSuscTuEhPY3UXcyLUqbYKfMsh
         wdI4Etd0dsQD3tDLSM4sDnuxca2Q0b6FtlMiI8XwNvdDVY/63/j0yYPwKsiYI41C4NKl
         X1N+HLz0eEOm06mHhVQeh6HZ4l95unCYH3oRbNo+ixeAEE/KKQ0+RNZFSBEr4ui6SbMg
         1dRA6X+sfWlWwNzQVq7jDp85UGiA+R7Xb4VLUsI28Xl001F3gk6Lorc8nEhmcLvh5UId
         pAbGZiuGvJ9nulkRUpJgXiiW0VErQ2ftpgIBoQC0gGbXqnFYepbCyaoruXH9XpxYIkcR
         Fb9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797534738; x=1798139538;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b60NFJQ0FLvC4xsiidBYN+o4CWMerbt8PGAB3FzS95g=;
        b=SeSrXlNnPPgGUkdd6TZh3y+rq+WGAHGQ7Q89y1E4hIBmsF/THIS/n6117AxVc2kffZ
         IWMcaxyJsxV5sFMijEBnDFjzEGk8KZbftqsVisBt19WeP8vDmOEfwSHvWdUz1VQoEmJw
         lmvrqpkshaNQRI1yGewmhCUGfKFkwk3S70hPGUv76lmhOUBCwfcEg4OwmMNmIWr55Th3
         1cXUDUq59HtI5GQKIVrQ7UhPnYafKxWB/zWWHP33CnwacLy2dHIZac7dWBLOfm7yQ4k0
         8//TAWq3kvZ8gpDAgGtKY3kY3Svbs71+dqTX1kBznS2QhGv+mmhvDPAweqx9jpLhn0qv
         E5fw==
X-Forwarded-Encrypted: i=1; AL+hErHlQt48EeKQFA4c9aBm8h9QGJik7SMk/EjEvQxcA4kLWpo7u3lH7pD2eniF3LrVWsk99KaiBL764qzGnYI=@vger.kernel.org
X-Gm-Message-State: AB4q+uFnwEvb2XHjrFZ/OG2Cjlfw+wzxkzEU8H1emfonqoko+Y6cIPnO
	Kxb+bCNlsnrOTVROoveh0cAG79GMiyN5iR/NQrhkQ4jzkPC6o3vYGXcrqk3ashY+hw==
X-Gm-Gg: AZFdTZd5c6q/APduExHnefdfnSTErvulTo/reOK6LZJYQrgCzAv3mZ2oSE8FYncym4j
	8I5V97jxFBSUwIEdLxwLb3B4E2ItOf4KhEacRqLdN1A5Ud4/H4KLAKDfd/CyMMlGqpXQhRV8NB7
	0oCl4hwGFqLrNIZNidckeaVk/2GagkRf07Zl5Odn32fGN4fwvUZzNv63nn000SsA2y+xBtQrg1H
	tZ3UBlPJoWg3Exkl21rZae1KVbngIQ2tS5WewAmacABLBpb628BxyFzYg+n8hMO3ZNoP2ky/3x3
	8Ke6ks8piy7z2RMia/fYGS846LnBJuRX38GEK0h+U3wejPboJCXsqaiiLVmV7EHqLF0m8iCf19l
	yZzLkpBOIu7fw2QdA7JXTPhfmN5Zuhf9PY51VqSZDdLj/7sp7R6CiTI08opRP1X96uibC50DD8k
	tNOGE+I+s3rQJqs2KptD3ingbgK0NYH9uODQniTrllnffDeNzQeveW7OprrQottfSHEXvoTZeOw
	WlhV6IpxQfn9aKAVHbPa44DbdX23INnv4ZXqhvGHIfL3coUxYShozz++zZKJumEDIHiZN7d4Pdw
	YiQXv76ivcZrhNtdiAuyaXHhMK35Xa4HlOGfhQUXFFqsjBwAN/gS8w6YpB19UcUG69WEF/aDF3x
	APcVN2ljBk+4O9QoRMzWF8K04MVo8ZDy+4PNW2f6WJUtg+6lesLr8HVJuajGJj9Skly51CbBZQh
	C/jn5RTwahHN638W7Yohfr5W4Ue68ZV/5SIzi8FBkNYLxYzRDN+8RcnOvOQxPRpEVuB6kpxMdYz
	xuUk58fw9YqjXySgDA=
X-Received: by 2002:a17:903:1d1:b0:2f1:b890:506e with SMTP id d9443c01a7336-2f567615eeemr532205ad.21.1797534735846;
        Thu, 17 Dec 2026 11:12:15 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98c52b78fsm130567a91.4.2026.12.17.11.12.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:12:15 -0800 (PST)
Date: Thu, 17 Dec 2026 19:12:09 +0000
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
Subject: Re: [PATCH v2 3/4] rust_binder: return EINVAL for overflowing
 transaction sizes
Message-ID: <ayQ0CWJoo3Yl_CxI@google.com>
References: <20261217-binder-batch3-2-functional-v1-20261212-v2-0-3508f53cb975@gmail.com>
 <20261217-binder-batch3-2-functional-v1-20261212-v2-3-3508f53cb975@gmail.com>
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
In-Reply-To: <20261217-binder-batch3-2-functional-v1-20261212-v2-3-3508f53cb975@gmail.com>

On Thu, Dec 17, 2026 at 10:20:15AM +0800, Shengqiang Zeng wrote:
> copy_transaction_data() checks the sum of the aligned payload, offsets,
> scatter-gather buffers and security context before allocating a target
> buffer. An overflow currently produces ENOMEM, even though no allocation
> was attempted.

Agreed, EINVAL makes more sense for invalid size input.

Thanks,

Acked-by: Carlos Llamas <cmllamas@google.com>
