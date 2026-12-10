Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796930462;
	b=YQNVEb6d1IF7x7TayD/cjDcxuLL+nig1w1bOurZtIfKH3NMyiTa4m2+Uzs4ZjmFNwDpD
	 HmN3uCB/xGqV5LgblbEThaFjT6pIdQFSecqTVdHB51NbXqugtoetn7aimOHwOB8ich2QI
	 jggbGQC0LkS0RHvBD7LDVCDCSt4GuN+uEb75b2Otg4Dop5kfM6oHgZJuj2uRQjrDEMv0x
	 4HdfRU5uP5O5NKeVE5NZTKxJTJb4JRgUPgwwvPZd6ZGyYGy8BsaQNa9cMxiNLmhaG69DS
	 fpvpZJ4cmFfV23KHpi/OxH0xDNmrwvkar+5YFEKhNMiNbns3lW4k7DmOkKXnZQXwWLA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796930462;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kgp89XWy6YwJ4NXPznw7Kd7QBVTof6OliqWzwAuWxfc=;
	b=Wii0FY5EDDEaDhcVP24YXeTe68K3hlBNg7KM1w91F8FfQjFYU0JN8jYPtNuz/8JbpRHm
	 yrESAeTCkddzFay+5Cf+Ld8OABGYP9drYKd25z5WsQE0IRjeqZRK7nEbvR9WYd3OnbMb8
	 iMyo1XX5EBfphuixCDzIseZ1Vv7tNoZuPfofiIm+IIxf3yg56kjhWq8WC0VlOO6CyU5Cd
	 ElJt4LKtsjIeLDZrrfN2fMGYVj/NIcExDssOjn5eJNM/zjk53FJh1BlrE1j9c+fF6RQ3w
	 Umddz+3i57q7G5SFMsx99aWtYtrBam5QgQSLboeJ/gyPpsLBRGTBCpmWKcxaKDdUtQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JQkrA3Ep;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00007606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 19:21:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00007606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=JQkrA3Ep
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f0e8bbc7a4so7365ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 11:21:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796930461; x=1797535261; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kgp89XWy6YwJ4NXPznw7Kd7QBVTof6OliqWzwAuWxfc=;
        b=JQkrA3Ep/bctCzeL+o7HxCOF41UMKRqmNym2gc3d0s4o2ZuTFIKVBRNq2JenN07+Qm
         IZieYY+9zICkN6bQNGaG1zm+IgV+mx1P765ZE1QWNpMhC/S3A6BVm3Oop4PvxK3T2l6L
         DF73x0EZuXMXgyu+mUYGF9BXu2DEvTJke96lbTXv+jzN7JL+W00BevwfhBlf6VUHh/zj
         Zn+MdUsMg2DySd9rT0jedVCIbo00awTPgR2Tpef3NivFdoihqUhZUwFl+D81NbIb8ikE
         oMwXw/Y8Wupf8vHIlymAfP3ehY5RM6srNGuR2e+3Te2ZCY8EonFhHD8rMyofXleRFiU5
         7RJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796930461; x=1797535261;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kgp89XWy6YwJ4NXPznw7Kd7QBVTof6OliqWzwAuWxfc=;
        b=sZeesZoOIZLfxHMuaXZYc2xpUejQPmOwFPsH0ZS+v6brCJN88o0h2o6V2CKAw031Pc
         IXb2AwRNrVgfXjY8JXs5IEPljM4bE9AVUHrLlHlHmXfTQsugkhy27dTn60ZKgJN8RIud
         BgDo6xtLZLE0JWsHg38QeJ8rf0iE0MtJkmtIyg1LKmwWFhiRNMFj+nWUJ8bU+6EMI+n6
         NRBH5s2gztfRbyxwLfGX0SZPBdwX33WfKR1mPgiqlGT5keno862eR5Xoc0Pn443Ul2Oy
         jdrvPUzMDWPaolRiQzr1sv/SRM3QE0hVdq9ZB+D8+TjEI35FP1dysHwZJg+jMMKoX6Iu
         GZ7g==
X-Forwarded-Encrypted: i=1; AL+hErGxHWROz7Zl/JyVjf/QkilVv1UIhPOGLXkZ/QKGsVzkvamuatRpSoKSIPgmEFP8rneJ994ix+8SHN2DFrM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFkynZDv+9RlgAtbiiWaha0R9BvhxxjDwHwn7G2eZv6StfgPlKa
	0Ky4c6q6zKdUf1mD/EA3fIfFSij6S4TjoPQjtUmI1nQpiSFAyQ4ab6jI3fTrOU2riQ==
X-Gm-Gg: AZFdTZfM295xCabZZyqTJY/3mplitMKgY7P/c4UqFPLHfUSw4J6wQnNiabLiMcgSnu7
	ONefSuVTlAyzki/cu0YXBbfUWdBppbwdjhCwqsnTieb3nk3SaBOEqmaODRHAz5hpYqpvwp7BZMC
	WHMz5UKSWQlM8GFj3Q2zLAxSwz1PSNa4mDs1fUpbWp4y/nZdiTdScBLSrebVVxw7AqpZgOD5Yw5
	vhxZi+J3HEsOBgKvDGE/cy3Kd6GzBWTFtowSavXaIZNNurTZVeZGXs575FctIirEEC8TjeRe3Oe
	pc+TjXu1DuGp/iSNGrIJgcq3bf+ewkAku2F5zFMqjsF6U2F/D9SCBezH7Y5GcBIR7xurNXzdKVB
	xUbO7VAP+T3Z8BeP7XiejMrg11sXZAhOaYX0CH8fUqDQrZYNTHOQrNmGVykPzDpVjZ3fUY5ckFn
	XaOCjpXcWrzWyPm4/LIzmbQdm+dRdE9J1BjvVTyI3j36YEzLs5FTKy0kgFrBfslvsi5ecYajHi/
	Jh6H09clx3Xh1AWQNMENPaBqs7uApe5VkPCkuMEnXHYf5cihmfTLFH+Ydtm372EkTSxiSp4cA9D
	UswrvtI+4uIYboillX1d2mzD3e1h+hricoGun9MDHPrnjwiEtzeG2j4RyH86dTjvVPgo2oZEFrv
	JVU5MW5mk4xCH6tKqmETE10eFenyl8CI1jVG8STyD8hnCIjMsYeJpzqjN7DFc/2JsEW2XLfUEYd
	ooGUI68eyhuquhZST9D4AYRS8oGNCRZRvyQjjQ4RajCNWtMLp0AewSHNh550oVcQB7i/kCT+uOW
	2hku5sEBw8SdvKJTWrGF9xH4tBGb6uZmDn30GU=
X-Received: by 2002:a17:903:22cb:b0:2e6:12af:5b04 with SMTP id d9443c01a7336-2f47c4e7f37mr365285ad.0.1796930460487;
        Thu, 10 Dec 2026 11:21:00 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f1b8d635sm34959b3a.18.2026.12.10.11.20.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:20:59 -0800 (PST)
Date: Thu, 10 Dec 2026 19:20:55 +0000
From: Carlos Llamas <cmllamas@google.com>
To: Nicholas Giunta <grahalt@google.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Arve =?iso-8859-1?B?SGr4bm5lduVn?= <arve@android.com>,
	Todd Kjos <tkjos@android.com>,
	Christian Brauner <brauner@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	Miguel Ojeda <ojeda@kernel.org>, Shuah Khan <shuah@kernel.org>,
	Lyude Paul <lyude@redhat.com>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-api@vger.kernel.org
Subject: Re: [PATCH 2/4] rust_binder: add support for thread timeout
Message-ID: <axr7l6InUwufr8o6@google.com>
References: <20261204-rust-binder-thread-spindown-v1-0-8702c42d4437@google.com>
 <20261204-rust-binder-thread-spindown-v1-2-8702c42d4437@google.com>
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
In-Reply-To: <20261204-rust-binder-thread-spindown-v1-2-8702c42d4437@google.com>

On Fri, Dec 04, 2026 at 12:32:47AM +0000, Nicholas Giunta wrote:
> +++ b/include/uapi/linux/android/binder.h
> @@ -259,6 +259,14 @@ struct binder_extended_error {
>  
>  enum {
>  	BINDER_WRITE_READ		= _IOWR('b', 1, struct binder_write_read),
> +	/*
> +	 * Configure the per-process idle timeout in milliseconds for registered
> +	 * looper threads (BC_REGISTER_LOOPER). A value of 0 disables spin-down
> +	 * (default); negative values return -EINVAL. Very large values saturate
> +	 * to the kernel's maximum timeout. Non-zero updates apply to subsequent
> +	 * waits; resetting to 0 also cancels pending spin-down for waiting and
> +	 * deferred threads.
> +	 */

nit: if you want to document this UAPI, could you please make it more
consice and hide the implementation details? e.g. "deferred threads"
concept.

>  	BINDER_SET_IDLE_TIMEOUT		= _IOW('b', 3, __s64),
>  	BINDER_SET_MAX_THREADS		= _IOW('b', 5, __u32),
>  	BINDER_SET_IDLE_PRIORITY	= _IOW('b', 6, __s32),
> @@ -438,8 +446,10 @@ enum binder_driver_return_protocol {
>  
>  	BR_FINISHED = _IO('r', 14),
>  	/*
> -	 * not currently supported
> -	 * stop threadpool thread
> +	 * No parameters.  The driver has determined that a registered looper
> +	 * thread has been idle past the timeout configured via
> +	 * BINDER_SET_IDLE_TIMEOUT and should exit its looper loop via
> +	 * BC_EXIT_LOOPER and BINDER_THREAD_EXIT.
>  	 */

ditto, please keep it consice. Look at the current explanation "stop
threadpool thread".

>  
>  	BR_DEAD_BINDER = _IOR('r', 15, binder_uintptr_t),
> 
> -- 
> 2.56.1.915.g69d5ec7298-goog
> 
