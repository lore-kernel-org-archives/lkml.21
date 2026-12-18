Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797602878;
	b=YU0Xr+9KScrFRRCjxytZNgWhr+zh5mW8gckbzj+9u5oHJhzz9rxuf8bqLgcglps4qWl/
	 HjUabLzeCZbce2bmZWRZKwQuHrtTYhVV/1LoNb5ldhKLJoVDAVF9+P/LoTGszWAWkqaz8
	 1PfXukWO3Kb9YXJ951PJCD/tYMltAKFfylWuu0MNJrlneZGkYZBccLoG9bqnTinnenPfC
	 HEZ43AxxamXOjzvPIWdkylMsbN8lTkIJg6AjQFv3jAiVH57Bfu8lGk5hsXBsuG5TGBdtI
	 4KoMkynsMkPYq9TQwwu1g4r7bA/M1zJFigDSFLtsNSMLfD3GNxLtDKg9HeuRAk4Ikbg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=Ot9RBXJkNpuwiZnNbDP1hPuCyeXo72GULTAFrjBqriE=;
	b=Uo3TTjqNQB9jOUN8HUvQyWGN9lg+g4mJ+2dljZijyyvsI91nzB2rIDeKIW/emkJU62Sf
	 kF2O0FX9iLNk8EQEJRzmd2AxI1PFMAETDx+AKO7xyJU/nWY7KYCmMokLPNMnPqt8VKen1
	 GWg1Nz6IDQWNEsSswJ410firBX3LGOCN5xHGL2bDFGwkX9H3QyukCOR3BxRejYhyxJ4Wq
	 EkfwxQP4f8MbAfKeQTgFSEzgmezNEodRvYjhHmeWHu974MA92dS33XRIFhq7sOKpJygI8
	 MU+P7VYjG/K768Tn09MIrx1gLDGJny8/9QMF+jtyrDA3YTsC14huumd7EPMw8XSfXOw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nATZc92E;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B43606A682
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:07:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5B43606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nATZc92E
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so2243575a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:07:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797602876; cv=none;
        d=google.com; s=arc-20260327;
        b=qp4VKB0g87/hNZOu95qTqNEf9Amz9bLN1dp14dMMs46q7ts0uhx/QrQ12CNTC+jEL/
         2/oMx913f8NAW4Msnz6nmV4wxjJvZmZKsWXVsGHmLXuPU33eQIO3mywaroF1KzHr7AKQ
         sRN0c64mh7fESuEfCei0xQeH35e3DNA2YMjM8hr4VQiO5QAMylTxzgmhNw20HVgtbooN
         08MmW9OVqwcbcxd98GiJWQMeIHr72IDSkygEZzpJVKEY/TS4SF5i0T5QXSrID4K9W8dt
         uGe97VRUyWP0k/sZhUU1rbdJpyaxec5a6cZ/xbceTVlleQ7FCwqvnNK7JVVUXZIxA05k
         VSag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=Ot9RBXJkNpuwiZnNbDP1hPuCyeXo72GULTAFrjBqriE=;
        fh=KIr9S4uGy3JdEHPEKIu/ObLHmaPRVB1kycWOcQibjW0=;
        b=XPv8LSmbxukH+5ejHG1jnQl3bBKokX+zpU04XgRODwvdmMECZIo0aDgrbpuzwQksvP
         AX4YrL/88qR9r9A+2yHUZFCCDvHRG0zjpxBUnuPSzLiNmISQtw1wOGsdeVxX8nm4XwBs
         Jd8bYjy6HoGOxHAAnbdTD5GM3iCZ4PJftQLAwY6JkogWrpFrLGuQ0I+wmBNL3WZseKDU
         ilgt4cqKCwzJWKEJch6mavJxGUfDPxNIRqiAjaPwjBADdei0QTMziIpIs0ISe7ZEKdZP
         vnIwllN2C/mx+NTuUq9MluBOTtc0/JUtq5zXHVapt72d8KxeU9IyP5GV8PyHA1PkDjSB
         kPzg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602876; x=1798207676; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ot9RBXJkNpuwiZnNbDP1hPuCyeXo72GULTAFrjBqriE=;
        b=nATZc92EnocClD/XwAOiM+wGll9dk78+VE7dJTPx2C8e8Jy0KTkbU+eOfV4WdcfOiP
         B1rMv/Oae8XMBpzP+Ricw0UFDATZau4ZI6yQABwUbpZoggCjGq8yCRBLJIX5PB0aumj8
         4xJmyV9YrP2sba1d/GMNOWR3OtKjbx24lMHPyKWr/44XI1Xmm4WVewb7pLdY07NkL0DL
         vBWp5v7LNwiglwjEodv6VPCYJTqS5WdVAIRTdO+6qKi61h2yP8MTLodmMs4rgDPLvD1M
         qg46ZkH3rzPydLbtpusD+sBxrgjxvYGQ8kxvy3sv/eYq5mMveCxjQIzY5BIMXhPRgHlv
         rMpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602876; x=1798207676;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Ot9RBXJkNpuwiZnNbDP1hPuCyeXo72GULTAFrjBqriE=;
        b=GAQnMK5k/ngAjBlS8NeOg6SNtUkF9BSxAo650KXbN9Pkpk17s2xT22XcehNJq2OQMN
         ajWjr3dv2MgoAUL1Ww07l5t0P3DC1pCAyruAGKr5qEhuBMn9eiYPrZfb6XA1IjjwlAWW
         Bm6N52vY2/M8+1G8vNsUQUjfvq+wUMyr39u2geyZsyqkWkjVU8swKgyOb4VOeZVy6GvH
         rBUM+TLYZklqCk74EqgebuqXa019ylRgY2cGhrRpiibcryFO4IJvXD4kJeamh6ZRXGV7
         Fq9m1AGTlTi6FDnI05YGVY5Xgn5tXpjyHCZPYXoY942WNnRAa+n7xQ9wDI6yATDKyCC/
         lYug==
X-Forwarded-Encrypted: i=1; AL+hErG18MHk6WzM00z4n03X8RcFLKs4UDEDpW2i3hejDL7HTatRk4YUOz5xw72M7niFb0ECBNYs/hawMcwq8es=@vger.kernel.org
X-Gm-Message-State: AB4q+uEg5uXEyCBjK3Qjp9hYwtG06M3pH7Cu1zs3sH3Uyg350UvfTfAA
	Qrjkk1CJG7UnmX22M3hLIKFIlFWWxkOvEVW70TG4QRM2lbIm/PFidXxElgc8fIHBynbeyOvg5tv
	psmIEX/54e0oauo1A/70cbXVLz+D3QgA=
X-Gm-Gg: AZFdTZev5azdOJCBkiJp5sMIoeAU69QhoArtvGdZNfehElsWwXrxCCcd1uQdwGJyMaq
	sQkCrADk5SEQJi+tRWxHCXVnFRl3i/0YXWTeFsitUbO2tBqn/IYqPhIfGDH6zgSr5crsoVQdK9J
	LnLu3LT2erXQjZKUhrT4njdDP6n5Ikds+gw/yY1h1FWLVrm4z/0CLQqVpgHLA8fnidLg85h8CU9
	RqUZyUOTNcxnvn1REZx5i09Llw+do58EL9mcsFDSdKVWzqSMPtQPhayYA8kD1Vr9yJ+PMZV6my0
	t9UlweDDmGjZD/Q6GyDWpy0R6gl5QiyLVyxSIs9m1n+kRkJsTTM22dRug+rmrJh3t6dNikElfIO
	jYCtl3k8/WniByG1zM4bo1+uNzkzsK7Q3HOUGdTLy+JpSzSk1bBFr2aJqLQ==
X-Received: by 2002:a05:6402:3514:b0:6ba:3738:aa76 with SMTP id
 4fb4d7f45d1cf-6cb3576d1a2mr3478745a12.28.1797602875951; Fri, 18 Dec 2026
 06:07:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216165236.49641-1-technoboy85@gmail.com> <gulnztskwjkmdrupnmgaci45iie2nrhfy56qhwb2cxcmwidddt@png77tel5r5a>
 <07da5c7d-c883-4fc5-aa93-1c40842b3b2c@kernel.dk> <CAFnufp2KAY00pL0p8p=rj2tgQHxB6TATonKoOtpCjmMWkLAw7w@mail.gmail.com>
 <883e11a2-6634-4d0e-ba7e-e6e21cecc235@kernel.dk> <CAFnufp1NeUHZ9sV=3a-mmU_NZowr6ecDpKUQdc_vkEf5nx2fkQ@mail.gmail.com>
 <20261218131037.241c32b9@pumpkin>
In-Reply-To: <20261218131037.241c32b9@pumpkin>
From: Matteo Croce <technoboy85@gmail.com>
Date: Fri, 18 Dec 2026 15:07:19 +0100
X-Gm-Features: Aa3M54oURwoZR1sXTyqu1YY3szTrryov_C3PHEOo5v2qE400s5eCLn9mKB3V1Dc
Message-ID: <CAFnufp2BCnVdH6szJgNbP2r62wg9OPFwi6+D8s5tPw7EgWeovg@mail.gmail.com>
Subject: Re: [PATCH v3] fs: shorten I/O that would extend past the maximum
 file offset
To: David Laight <david.laight.linux@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jan Kara <jack@suse.cz>, linux-fsdevel@vger.kernel.org, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Ding Feng <dingf3ng@gmail.com>, Paul Eggert <eggert@cs.ucla.edu>, 
	Benjamin LaHaise <bcrl@kvack.org>, linux-aio@kvack.org, io-uring@vger.kernel.org, 
	LKML <linux-kernel@vger.kernel.org>, Mateusz Guzik <mjguzik@gmail.com>
Content-Type: text/plain; charset="UTF-8"

Il giorno ven 18 dic 2026 alle ore 14:10 David Laight
<david.laight.linux@gmail.com> ha scritto:
>
> On Thu, 17 Dec 2026 20:23:40 +0100
> Matteo Croce <technoboy85@gmail.com> wrote:
>
> > Indeed it doesn't, aio and io_uring hit it the same limit, just I
> > don't have a real program doing that.
>
> If aio and io_uring don't enforce MAX_RW_COUNT there are a
> lot of other lurking bugs.
>

Hi David,

sorry, I didn't explain well, aio and io_uring do enforce
MAX_RW_COUNT: import_ubuf() and import_iovec() cap the length, and the
io_uring registered and provided buffers are limited to it as well.

What I meant is that they go through the same rw_verify_area() check,
so they get EINVAL too, but only when the position is within
MAX_RW_COUNT of LLONG_MAX, because the count is already capped when the
check runs.

The 1 GiB case is specific to splice() and sendfile(), where the count
reaches rw_verify_area() before it is capped to MAX_RW_COUNT.

> You don't have to look far to find driver loops that use 'int'
> for partial transfer length when breaking up a long transfer.
>

The patch only ever shortens the count, never makes it larger, and the
MAX_RW_COUNT caps stay where they are, after the check. So no driver
sees a longer transfer than it does today.

I'll fix the wording in the v4 commit message.

Thanks,
Matteo
-- 
per aspera ad upstream
