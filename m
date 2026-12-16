Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797446362;
	b=oMpjP/0YOT6NooCCZateDe/LvA5D4REpo0B89FJ6vJmJfy6pV1MKmALD5drIF38kKrXO
	 +KaqbJOxAad8eCFoyZiiwDP716eT8gyuDc9kugH6aBl7Oj/+3pcdXYaRWRbfHsfFvrfN/
	 j3XZOOziyCsby/MOxPOPu3kUzhsbAafGtx1KOeJoufc7aIgfwh897W9xoJuLX7GNKrgDJ
	 N7SvrsEoto930nWOU697FI2vmzxENk8s5+ZJPoKms8vVOpFxp2/A/hOEWyPmvFrUX/ea8
	 fiH0gc9APcQEFipB+KpK8n1HES65ZL2u12mqrN83H1UKu/51juUrZU4dsts+n8n4uTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797446362;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=YVp2T7g7R3TMlZIfZdV+Cos06wvNzjp1gL6yJY2v4L8=;
	b=Wue4qXftUKQ4XajTAo195zE3CkON04fGW6is9UJDz2JxwoqFETAnb86ImmguG8Gjivn6
	 PS2YlB0TSHW0x+3UmSk75+tUTmHyTKSYsBDgXcDFXuPLUP49FX1Lg+K2la5T5VAMMJGsw
	 SvpdzrfN7Im7apG2DDXwE4vaR/jmkXzpeyDO1wDCnWOgqxks6NkIK4aRHd+DBFnyZvChc
	 kUMuBvLUl+C9YJpEXSoRRwNa/22Ht1nMw2KkXyQW1FByknfK9AWSUJRO4Uh4NMQkAIF3K
	 yJH+lfJ4uuh/49p0ujkCZVTHjW199JehnPS34FCXzY+rqSGhLMMNxcQidoacjLEGnow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lwvG6i+4;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1678A606A320
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 18:39:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1678A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lwvG6i+4
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f429e7f22eso3345ad.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 10:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797446361; x=1798051161; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YVp2T7g7R3TMlZIfZdV+Cos06wvNzjp1gL6yJY2v4L8=;
        b=lwvG6i+4dykTiUCjZXCL/vWUxozDG01jlSULqb/nOMP3MDYgNc3GFh/E77wvP3i+Dg
         mi23JCRtbNgU2qqaj3qQ0zPCh1MKbi6s9Vzan/BmA34Ytw+DogNprSSuzipUZwf0wghf
         BWmdlwcsumLlR7KWZXEqucLysugPnUc2qBhMsoB5+C8Dyg4onOXfz7WaDUxTd8UTqMKM
         3fY1DRcXeQvQ5h+J8EHI+H4yV9dRFtQ2M7iw2HJV0Oyxtg2LmDYlP0YIe6luKyPhKgCt
         GVqE+UdAgBr1+VXKztAEtyoCLWYoek8hJ9QaJrHYycjNWyHAt9Aha/5lyfVk5ucr+IOn
         kg/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797446361; x=1798051161;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YVp2T7g7R3TMlZIfZdV+Cos06wvNzjp1gL6yJY2v4L8=;
        b=twiykT5FbSHT8+Dye1cggvA7WQ7fDF1O4qkXUyCI2oV8A8C6a4C5aY9JMrmiNIv/Un
         W+uV+yh2yYOaQpTes89iaBJPRUR0SuJH/hZjS5mlrUKMqKqpikGaR3MJ7SnmQlL5iDC+
         /Z1/GweQe5MFhLSFDSq2/mi+MpUBxyLxqR7HPt/cfnfo1HwjPsDu+fakV/65BGe+C+Wh
         wXmOng4N+MYWK4VnMf0qBGRsmNnnkHNMd1IVWtYG9qV1oZgSzRkYYUrQJk47ghwQphJW
         sXT/i47J2Szh1xFkTTgGCaMQ1QMWUg+5uw2G/K2xj6OF2U1FGdyuQ7xwFc/ueuXcIr/T
         oWOQ==
X-Forwarded-Encrypted: i=1; AL+hErFwpD6vvKzb/R0LxoiwXpkSsClTgFocluezARd8FndFkiM/Qg9QtiS39QhJ8FRty1XjzpoAFuSYF0gXVkc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWeRrjWFqS5OOPpkiRG0KeTlSwc7e1m5AJ6fGJ+Gguu23J2ljd
	Mwy0rrWU9ZbYJZr3P6Bf8rdvq9H59JQorpdZm1rO387ZjrD4OPvgHiul6YP3QCu9cw==
X-Gm-Gg: AZFdTZe1mhCjb+K1WfhnAdCD9szi68/QT2FFUdjnDIwMlG7W+YY12CK1opgOuLbLcMi
	XcNidFDYmB4WvKSXbJ9TsIhyFva0v7oK1pUug+8fQEG4hnOoWeIlg2czH5acZSdyi28emdo37rs
	GCwzeZzi0g24gav2SXu0Jhq36yDGjygY+xBwZJORg9CjQY21hTY2UPz0DiXcd1P663GnnRUWudN
	a+QYj+kelm41YP/6qRcsPCJaMTycQJDZkOH/HsYlOlDX0VByCqJ+PtmFXEtJyJFRgI7mpWudUf4
	FXOi4uYCftEim0wLdfQ8lJjaN5Wzlb+o8Y4QR5B2wp8/qOQGwD9nZt475J0xCLdWXxtpiarEmv7
	U7jt3+pGp51n5W/dsATtKm3Typme8y9ZqH3KyddGXBRyzIKWjIN8W92kN70snIjoRS0/xmtBEif
	fepXj+vNVfdqM0VmaHq7aiGCgh0boVY3Sbl86t/sR4jF5RghEmXDilL4Vkc5LXZS+alkJlwY//G
	VlAv9B1VbAvhzbwLm4ggI5xIH/c3IQbPqGMVpah8Rb70l1+NPODPS+vYTNZn5B2MKz9WWvaVODJ
	kZFswUdR250FJYAl4LzlGuQ6sFuAewSm76LvTiewiFdbVoWtDnKCjvtFHeDJsbphs4suR75xZTD
	i9SftMlhP7b4elUXZh7av/qJcd6XqgJ/+Cr2USOasmxJNV9/GGlD0tcPDJpTODN6QqvdoEAN51q
	BJXeSODEqRQoeciQXFxJmqhZauEAaGKpCZX+wMHEsdSHR++v09n+YUMvK/7rokcBLdlLeichoNB
	NNAlslrP/6bKcBPi8g=
X-Received: by 2002:a17:903:1c6:b0:2e6:1013:ad57 with SMTP id d9443c01a7336-2f53decb183mr375005ad.12.1797446360462;
        Wed, 16 Dec 2026 10:39:20 -0800 (PST)
Received: from google.com (130.155.125.34.bc.googleusercontent.com. [34.125.155.130])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef9b5sm12012445a91.11.2026.12.16.10.39.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:39:19 -0800 (PST)
Date: Wed, 16 Dec 2026 18:39:15 +0000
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
Subject: Re: [PATCH 2/3] rust_binder: record extended error for failures
 without errno
Message-ID: <ayLa05F5aQFYFJr6@google.com>
References: <20261212-binder-batch3-1-functional-v1-20261212-v1-0-4b0c320f9aec@gmail.com>
 <20261212-binder-batch3-1-functional-v1-20261212-v1-2-4b0c320f9aec@gmail.com>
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
In-Reply-To: <20261212-binder-batch3-1-functional-v1-20261212-v1-2-4b0c320f9aec@gmail.com>

On Sat, Dec 12, 2026 at 10:42:46PM +0800, Shengqiang Zeng wrote:
> Thread::transaction() updates extended_error only when BinderError has
> an errno source. BR_DEAD_REPLY and BR_FROZEN_REPLY have no source, so
> BINDER_GET_EXTENDED_ERROR reports the BR_OK value installed before the
> transaction despite returning a failure to the caller.
> 
> Record these failures with param set to zero, matching C Binder and the
> existing reply error handling. Leave the extended error at BR_OK for
> BR_TRANSACTION_PENDING_FROZEN because that transaction was queued.
> 
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> 
> Cc: stable@vger.kernel.org
> Signed-off-by: Shengqiang Zeng <poilandgginchi@gmail.com>
> ---
>  drivers/android/binder/thread.rs | 6 +++++-
>  1 file changed, 5 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/android/binder/thread.rs b/drivers/android/binder/thread.rs
> index 4ce6fc533203..5f60bbaff681 100644
> --- a/drivers/android/binder/thread.rs
> +++ b/drivers/android/binder/thread.rs
> @@ -1337,11 +1337,15 @@ fn transaction(self: &Arc<Self>, cmd: u32, reader: &mut UserSliceReader) -> Resu
>              self.push_return_work(err.reply);
>              info.reply = err.reply;
>              info.error_line = Some(err.line);
> +            let param = err.source.as_ref().map_or(0, |e| e.to_errno());
>              if let Some(source) = err.source {
>                  info.errno = Some(source);
> +            }
>  
> +            // A queued frozen oneway transaction leaves the extended error at BR_OK.
> +            if err.reply != BR_TRANSACTION_PENDING_FROZEN {
>                  self.inner.lock().extended_error =
> -                    ExtendedError::new(info.debug_id as u32, err.reply, source.to_errno());
> +                    ExtendedError::new(info.debug_id as u32, err.reply, param);
>              }
>          }

Yeap, this is correct thanks. Same nit about the blank line after Fixes:
tag though. With that fixed please add to v2:

Acked-by: Carlos Llamas <cmllamas@google.com>
