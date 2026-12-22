Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797959735;
	b=cFAuZMd451oowNa9hi++o5RFGr8BzPSZvEGnw8pZgtLW2jKRjZkLa18PL9nr0GI/Og50
	 vuXt2YYduUhX9FXk+IWDO1qyTaMuDglPu9u/PlT7VH5ZH2q+f7Q14jKP0DuMB3IPijYnL
	 PbvQskO8K6vDybYvAXUSfYpBz7phrl8fcMvGHzkLSytBYjh9ceWavsW38v/KBzexi68EE
	 Ef6f34VP2vHSEF69iCUBA/t2027lGj7Zlukt1MiK85z6MlWZ8ZnN0zSpuK5Qn6L6eUJXH
	 DIq02KLHeojnJyUYFmEcOQGqiq7pimfJGGtE4zhOJ+q39gdttVkX93v7ZUlXiQQQpjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797959735;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=V31T2fpsq4Pwlot5ZGDchTR3Na8UNheb5L2MdvmKgog=;
	b=Le/Y0/3nlgdVj31VV3jt6T3TDgoVYIFsNdell1k9qkPBHPhCrBnOGjGVwAfehkC/yyda
	 D2UwVn1uXFu4L5CHfzrxZOG2Oj1+lUXhqMhGDQdHNys9/TjiJRjE1+Ew2AGkbehIVOWkL
	 OpMVdwGpa1x4iIm32ejBFLZ4aDLaV4F4O0VyXCrxza2GDqZOu5eARtowIp1yMooo5EG9/
	 tzAbEvnGJ/L4XvIqiEwRmU3kWg8qN/wG/AvbFyT0t77FpUKk0sRDrifiortpuOflh490M
	 rnwHvdUyAuwIUKbf/L1yV9qvW4KJlO1ivxXA5T/QY6Ru/Ica6GZt+HzXISN7T6eG4Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=CdbooJZ6;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F85606A338
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F85606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=CdbooJZ6
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so1272660a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:15:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797959732; x=1798564532; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=V31T2fpsq4Pwlot5ZGDchTR3Na8UNheb5L2MdvmKgog=;
        b=CdbooJZ6hZv6A7AN8IKHrnWbaKA68ykW5V4BR1S4lTEN9pg05s/BO66yRuMS4LKvFu
         o3cB7JR/W4uqYn4bAgyuTb10KV/UzqdQdI4sZWyU1fwhJderoCv3kFHV3gDuHxKEczZ3
         4XI5Cx3jo69PfhkcdhXHbXIoyvdYLkc8pVLkA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797959732; x=1798564532;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=V31T2fpsq4Pwlot5ZGDchTR3Na8UNheb5L2MdvmKgog=;
        b=vvcJowkPlZGB0VS3pr7OBjfyrnuYo/W7ACikRN280Rv8dX/XMaENp/2Np1t46EvkC3
         u9DHpEg32o1UU60LHpEsoqJRziEOhIvUy2MceLcbCj18eWprhEprNXxdZ0QKszXLCaid
         2VYs/uG4HpcIm2imG9YgF3lcHwJkIOmNqts9WE0gIgutGZxKHKWR0JNqLmwL78Uu2bj8
         qEo2zviKL/2V9jemrH9Mm6DmRk9/BxoITgy5aDI89ROgxl2CbKDSYUBQY1+jGSdWXHoy
         STO1ifiKVPPmohMws7ANZS/HC+1n/q6VU0McWa1myPWeKLYnNodLTG4Qk53keJh0ni2q
         Ut6g==
X-Forwarded-Encrypted: i=1; AL+hErGEq/hifESnsJJqDSXAz7g+BDMGA1nkoO8Bk6X0dvxjRtT8Udk44wXKH0OTnTIjSO7RYX9L/jHs7URiubI=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3T3/sEx/v+UJQdc62fxgWtz2P+jU/w8J94mcabTAu85GWaSGG
	mTBQFhNbjLGNcvJzZpbjY2QeOm2KzhSiKwbmZwbrvvriyP5Fhh9Io8JgDi52OZm2XhjvdX2Sx6R
	b7Pr7Gto=
X-Gm-Gg: AZFdTZcLTT5DR+Ebc/d8J44zkR3zG1kWaaJ2yxllriybI1CHAd9tW1V3qO0our9Vg5D
	SG1b4JrZeOvejU6pl9aNYYWvw/tms8kVdQysNU7yyVsu5fUqAjaoUV/Kr/phIxaknOm8bcYfIzI
	s2tHQUY26jXLWWm6c1hl2AHyI/Lbg4fSnxlMgZGwvDjHc71yYR0e38+UWQ4B/DXR1xpoD4/TeR1
	Ufbz9ukI9s3qdsriiC2Zd9tIznBcYSkbDgvApW+cNp1IsqislyOrOk8E34Yv+0jn5rCloM8ObQx
	JzgBZ8QY+R2Ed1uvMg/Mn3RFVnlNPnR2SvmSp2EI3i1sWPsc5vGfyQipm9BlRsKIy5k+WJETkQr
	2VB2OPTlH3r+egGyZ+/1/QyQdGzXvw5Stj2z2NHVdvO3CQEfOs00Lbmy7xSc6r6Zo0tPTzNzzeg
	DRCIZALV9sllGegVpUe88jyQmj0TBYghyOwLNa3H0pkISbiXU8WdBsvxpyjcGVJ/wimYe2n+vh6
	GZSi+UkB2ymBlXIQrTalh8BeX0MwH4U7gasT5qLDc5t+j/mcpqTMFnaJBox0PFmR7bewdSCieuK
	C5JBR0cclpdPog1+5dZuVEPxT4p/p57ZSpX+qp+nm3CSENjSc39J/AS/FXSeYjFTshddgGrtKDR
	3LB48magItwRUf8K/y6l/0BiB
X-Received: by 2002:a05:6402:42c7:b0:6c5:e8b1:4b64 with SMTP id 4fb4d7f45d1cf-6d2ff300394mr1737685a12.20.1797959732378;
        Tue, 22 Dec 2026 09:15:32 -0800 (PST)
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com. [209.85.208.43])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ce44827310sm3011179a12.24.2026.12.22.09.15.31
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 22 Dec 2026 09:15:31 -0800 (PST)
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so1487166a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:15:31 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFF0OdkdVIFIqmL7+7sofW2PeLt7jkI9lQFsP1jReY0Gh2GC2AgGuZgqmPulzST7LtgwGGMtzN0Vi/WcxY=@vger.kernel.org
X-Received: by 2002:a05:6402:2750:b0:6bb:2a86:1a37 with SMTP id
 4fb4d7f45d1cf-6d2ff8cc233mr1901319a12.31.1797959731604; Tue, 22 Dec 2026
 09:15:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261220222308.3384451-1-kuba@kernel.org> <20261221185453.GA3464525@ax162>
 <20261221114912.0eb5b8db@kernel.org> <CAHk-=wgn+wu3fWZze1HAwmhhdc59Or2GRxNM6zg1YOfuhZxA4w@mail.gmail.com>
In-Reply-To: <CAHk-=wgn+wu3fWZze1HAwmhhdc59Or2GRxNM6zg1YOfuhZxA4w@mail.gmail.com>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 22 Dec 2026 09:15:14 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjSq7kaj_sCywbG-kSJYEnrgG+++aHsWOtNaMOOT_zvvA@mail.gmail.com>
X-Gm-Features: Aa3M54ogJDBz0R-kHbsPlHpE9L4E_uEFbEJCLcBU1lPZzjdnVGvzuUnUuLZOVn4
Message-ID: <CAHk-=wjSq7kaj_sCywbG-kSJYEnrgG+++aHsWOtNaMOOT_zvvA@mail.gmail.com>
Subject: Re: [GIT PULL] Networking for v7.5
To: Jakub Kicinski <kuba@kernel.org>
Cc: Nathan Chancellor <nathan@kernel.org>, pabeni@redhat.com, willemb@google.com, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	linux-bluetooth@vger.kernel.org, rosenp@gmail.com
Content-Type: text/plain; charset="UTF-8"

On Mon, 21 Dec 2026 at 11:54, Linus Torvalds
<torvalds@linux-foundation.org> wrote:
>
> On Mon, 21 Dec 2026 at 11:49, Jakub Kicinski <kuba@kernel.org> wrote:
> >
> > Linus, if you care would you be willing to take the "fix" directly?
> > Or feel free to slop code your own fix (pretty sure the posted
> > patch is pure slop given the author).
>
> I'll take the fix once I get to the networking pull.

Ok, I did something different and - I think - simpler.

But it might be garbage. So please check out my merge and call me
names if it's broken.

                    Linus
