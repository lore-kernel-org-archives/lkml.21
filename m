Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446557;
	b=IDPrCFp5ggIuQaK80HeMzZriq8/Xr0hJsWdzPVyHHt3u8SeIzfg8n6Tk4UcquRhZTOmi
	 RFq/ItvQt43RqwE3qMbP6oQuu81gVeBoBWjTeFR6snnbBuQ+1YRNlSnl/DAFuieavyfIm
	 Cdw7DyfYwkvxzJuh0Wl1GW5P3m81LVpWWXoA9MgU2W1oIobduufaUQ2q9OfKdH2tLB2sU
	 M2qmwxpyqnlID2b8EqaIuPgJj3LAHBpJGrRzAv3Vg4clNkOyuT8/Nivww8js0epXiMyeS
	 q9QMhDyX6JKUJp3cAg/5yJ4xNoOg6YUvOuyjbeLY6VnmzgyKQgE0cUOixBzsDy1Q9OQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=K0jts8bxoZ9Q6FwiV+UWMAJvE5FJs08o61wnZ3dMKqg=;
	b=NO9s3HZcKEABRB13ShlqRjIChsRJHTjqqLgRaxvdi2EHjjVdwk3IDzNO0w3cM60nyaoF
	 YWfjzJZFH6Se05kr2ZvDe5KSthxmO/yuBekP9Dj5I2vfLGjDeQlJk94OI+N0DyLTmrdj6
	 fGZNx1BlUF+o4Wr6b5W0xPkXna8h+sm+Jag/Vh9h+YfWPaAPPatZJk7hYzbGsNxTPNCKr
	 kZOqO2DlwALy82a7SjOvXSe5dgL9bKmQiIsHTfFk6TOxSC2YHAjSf06ORloW2Z/qoYq3W
	 OebPNYilBOJ+ahV3tVe9OZ0ly42wa2/JaUjE1fXfUVso/ZSndaqaz2zXA5d1AeH98/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c2a5Fu53;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A13606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:42:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69A13606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=c2a5Fu53
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f048bc09d7so15855ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:42:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797446557; x=1798051357; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K0jts8bxoZ9Q6FwiV+UWMAJvE5FJs08o61wnZ3dMKqg=;
        b=c2a5Fu53SdydhpQBwlHsWCxktpfvTYcDL6DI3KvQdsK7V4iPmJe6OmNFUNTly7Czjq
         Cks5QuXOsHoZvItD9egDhnxh7iM1Z51DhEb1s1za2Azl9hBRm1nxWrACu3NVMCVSXZwH
         Jo7YVbQhKj7F6oHsEe+4bnsu3q9Lm50afF/1W9LbtQNrU6eqEvrLrUHH/dACCdrlirf0
         eHXJ3+Td5vbi6d0bqTU5BNaPTQ2G2yJwR/PWdAzgl+ayM0QBmlUMPoKOlOCrBcEiVJMa
         AN/xvHvlZG+g/an2lNG0PDZdhfNJSQcUrt7sZdDOlpisAuzFNAtTsLUdY8YUDtVnAhaY
         fXaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446557; x=1798051357;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K0jts8bxoZ9Q6FwiV+UWMAJvE5FJs08o61wnZ3dMKqg=;
        b=pAR/dVXOdlTHqppJcAJcy1XsLuJeQuimuNua4byBlNqfyzO2wGQhfyAgZtd2RI+QqZ
         G59qUs6AeoQu36eMcY5j7CkpBsrxCdVQ1suZfo3qQguBR+y7PEur3vYTuYcne3YurOLa
         LnFbi5/4gov5G/XclOE2AzN0YR6Ld1KOZI5VyKehEGZr+/8cKMDRu6wHf2M8hf0uTeii
         RMQnAw4FXHgs3CVDq1OYO1/QWIzIZLmg5mjHCJlRqReZ2ouviRy9SLCpxmmkCpaWIdsW
         3lWnO1HvHPjhIefHrjvSWXxqf8w9X2b3xj46z7AysLa/giqjGwHHd2V28XewSxnLaZ4X
         mwkQ==
X-Forwarded-Encrypted: i=1; AL+hErFHpjpWnV44c1HG5rAeNdxD4CHJPfbn3T29fibFmkogiYoX8ARYffLRxLFA4V0RGPRzjTpaf93bdc7Kja4=@vger.kernel.org
X-Gm-Message-State: AB4q+uH1wJqmF0UfT16HjLzkuTHcSzJJbGsTG7U05zbHn4THhqRYKct4
	lyMk8GbHwcYWxEXD7vI+w4y/DS502haaqRKMH3/BJoRNHKXdywXuhrrMTdQJj7fDhQ==
X-Gm-Gg: AZFdTZdGwLl3omGgeiw/y4VNcK+DSA/VHaGXFv8bqdG3kiMI25NZIjlR868hl1ojkI9
	N50iQrv0Du/p63qTvwA+EdhKrBRkR8177jJTGebPzekWFlXlf5BTxKFyFVLAMoAhY+2eNK2B7A4
	JBFYHe47u6pS1XAoWxCiBkrAz5R4SpyXJIoaG52oeQxQ6435Y3etonhO+f7vxWHVMot7ZQgIfbL
	orQUWMJOXepC6B5naAygO5MXsxPFLQd4eG77mA85wsv6v6IYTkGbZF97521XHvFfALTM/xIMZ9g
	d3pZExoURr9+cqqKHmQmcAhIVyB3DBO2WVqF0Uo7WOJCEvbmOKeVPW9xdJWvo+Z7euMBIn0FfBo
	NVO/8JYrySXObTKgCl2wNXOoSgYYlO6SL9s6KysfXpJEmghcSQLUqjl9HOjR7TeHgPLj5ucCXpF
	33zhDft78EdAPD8tAHDUE/9wmZhYpK+cSIqCTBvMbWs2qvNxf9RE9h+2NUEXzMt7XyASFu4ejoB
	gbMkzmkI6rn+eIpYDLc97RiMg3mYCt1/cRJrRQWz1A1znvTTRvXOgjoYek8k7F+F02bJ9NRSrfz
	m9qf8tT8h7K9ylWpEVt0i9OhVjdV0+IF7D9wHdBqeMzZrwtUy0fmGMe9g0AOv9EJIRV0TI3sguo
	1ETJhXg5V6T6d9aAUH3JTkc19BguULQd0kmYDnD1ufgJLJOweAch9LduHco+xTNPksuMImDmoyU
	j6xpWXQ6vhsG6xhJfhP9B1XHo2onCx4t83OLygnrJjS+ZixnYo3cI8IyHw7A+CFFJa0nXh7ZGfF
	2cmBP10Rpzl5ecj1RQ=
X-Received: by 2002:a17:902:e848:b0:2e9:7ba2:a8bb with SMTP id d9443c01a7336-2f53da1e0c7mr456215ad.3.1797446556164;
        Wed, 16 Dec 2026 10:42:36 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm11396786a91.17.2026.12.16.10.42.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:42:35 -0800 (PST)
Date: Wed, 16 Dec 2026 18:42:31 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Shengqiang Zeng <poilandgginchi@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Wedson Almeida Filho <wedsonaf@gmail.com>,
	Matt Gilbride <mattgilbride@google.com>,
	Paul Moore <paul@paul-moore.com>, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 3/3] rust_binder: report BR_FAILED_REPLY when reply fd
 fixups fail
Message-ID: <ayLblx133u5xb8b8@google.com>
References: <20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com>
 <20261212-binder-batch3-1-functional-v1-20261212-v1-3-4b0c320f9aec@gmail.com>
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
In-Reply-To: <20261212-binder-batch3-1-functional-v1-20261212-v1-3-4b0c320f9aec@gmail.com>

On Sat, Dec 12, 2026 at 10:42:47PM +0800, Shengqiang Zeng wrote:
> If prepare_file_list() fails while delivering a reply, Transaction's
> scope guard cannot notify the waiting thread because reply transactions
> have no target node. The reply is discarded and the thread can remain
> blocked waiting for a response that will never arrive.
> 
> Write BR_FAILED_REPLY to the recipient's read buffer and end the read
> when the failed transaction is a reply, matching C Binder. Retain the
> existing scope guard handling for incoming synchronous transactions and
> the existing cleanup for oneway transactions.
> 
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> ---
>  drivers/android/binder/transaction.rs | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/android/binder/transaction.rs b/drivers/android/binder/transaction.rs
> index 48ac942bb75a..bd93a1393c60 100644
> --- a/drivers/android/binder/transaction.rs
> +++ b/drivers/android/binder/transaction.rs
> @@ -670,6 +670,12 @@ fn do_work(
>                  self.data_size,
>                  self.offsets_size
>              );
> +            // Reply transactions have no target node, so the scope guard cannot report
> +            // this failure to the waiting thread.
> +            if self.target_node.is_none() {
> +                writer.write_code(BR_FAILED_REPLY)?;
> +                return Ok(false);
> +            }
>              return Ok(true);
>          };
>  
> 
> -- 
> 2.43.0
> 

Similar to the others, drop the empty line between tags. The change
itself LGTM, feel free to add for v2:

Acked-by: Carlos Llamas <cmllamas@google.com>
