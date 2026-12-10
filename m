Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904326;
	b=KZFdM8HLygjMe73ANfOhbmO8aaiw5N4XcNf6nkUjnSwgIBrUDBg8J87zpG2F++d74oRx
	 a0tOfFP75tH/GOoHCKsqQiQT7MpUH467FxNuRrFj5dMsTDgiL06RPkpx6a6ptE9995LAz
	 KkrKlFi+Q6rvaomSW9StxiTsthpITwiNFieYFRol0/5s18IlXWGxnQHJZFkk+EQ3XX+zy
	 AnQPmWcD8WMxjwjjizHmUbKJvaZ3365DgONw6+vDhtet39dq1/cbVs7UpKedI/p9e4uk6
	 ibXYh5DMxzUR++bdTpttPWjsSM8G7KF5BWpusA7v/Y4EZZLQOtkiuYI0KnMI+wvQWGg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904326;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nc5iLJeguF4xcuGNqxdxOCqLPLpJGLe4NVKo13Liaww=;
	b=MP2QOGwJI/ExoA/GkCHcuMO0kcrk42BFBuYjdFkbki5xPbBY3zXFBx7+qLtdpC5DtuCv
	 9Vn5I7YOvU6KS7uAi1cgjnE/GxSmgT7jBcCbfxunRUUK41h9VxZQ/DCReP43WBmvhnDJH
	 OmdLckb8rm8BZcOrCUcaW9YRYk3wx8EW3kdQAtlegGc+RU8Qtann1DknKqWJqkUB/ma7l
	 TjBkD+8qjlH80Wi8DNic2go9Gkqe52BeYf+z6vSptLqyKiosmjBW3kS8rPrUVFfDjCaNq
	 fSIvyJZJVu+OnES6oEPpQjAz8ct5/V2JqyTTBmEMIHa9VWsX0hYj5bAWPTlBg9q0p8w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jntCKmLi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.48
Received: from mail-oa1-f48.google.com (mail-oa1-f48.google.com [209.85.160.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA62E606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:05:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA62E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jntCKmLi
Received: by mail-oa1-f48.google.com with SMTP id 586e51a60fabf-4add7c3a83eso38077fac.1
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:05:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796904325; cv=none;
        d=google.com; s=arc-20260327;
        b=kP0LS2dN1agBrrfpF4/9iOhtV+kykU3xXMmG3apSVHZQy2EDWIWE7GBn6UkH9J8p1J
         YW1m4gRliFo4s/vR2sJ1V55i2wth/XC3dF1nkeEAboI+8WPGqhbrkAMywJUoWS3u54li
         r8LD7GBBmP2jcc1rHcJTJI17ZWY4qVhvqV+BXfjFr2yTBrRzx5iBgBPXKWr7kSBcErjS
         mpI9RP3H7/jjoWw0kfcAPD1YG1YrqzT/8bUKCzdlx9oIHZDXlhL15XLCZ8wzxyY8wGf+
         lPobPMwpV271Cw251RN5TcWu877NyXgW7M6pyak6TPV2O6DGUkAGq/vuEyExyNvPmvZG
         zLYw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nc5iLJeguF4xcuGNqxdxOCqLPLpJGLe4NVKo13Liaww=;
        fh=yoTkKGtZa7ITGSZ7z+1VDtqyuDh/2Sfru6TziI3onCk=;
        b=YP/KNvQ6CLQePfumgXnP+Fe8XhzOi7845Kkxr/PIc0+5m8GL6j/cGTENGbKfzWLLKX
         rmFtcGJUkry1s+Wdt6nH86cQJrOk2VfCzEgCJj5Ae/PAdB/0SC8cSRr4x4LDp3nl7OpG
         084BKBxfFZn7hzjJK40LMnWqAIBRxzFCCXMg2AA8w1KNENHvwsoOEiqx6PAzR0p+G9nl
         gsNwSJvybt1rgGHFov0jpJ/14wczp3SS3sYXe8R4db04rkj04Kmo/5fT7NXirHiu5km+
         nArhesvuxJ4cyWYC8SpNZLxPmYj81X21e6CUoIOXpLn0VaTz9YKAi+ac7Bvo3knVz6vv
         TX3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796904325; x=1797509125; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nc5iLJeguF4xcuGNqxdxOCqLPLpJGLe4NVKo13Liaww=;
        b=jntCKmLiDrKVdWd3rwFKD5lOCd8HS0A4bZOOjuIbmsyf2SUQoVcY9RMWZzh0Fe2fWE
         y9oE7EZuomlCn6K9Jq526sBhFgHaZ59Oj/IKEcAV2cuFz3qQi4P8DqXYy1TpHkSk5JFd
         +UTdAM6WtOmZh9CD3Fgyv3ioZBwzFOl0hZG6zJ24+ekJkx/VfxecbqofgnRYgL8mFDTa
         CwMF/EMj+ZtlRf4Hj+MI9ERJsp3BWQ6CxAkI3VRd9AE50Rrka4cwceETAl550G7w1LZE
         x3xDJ6YAkM5mULWa/7dGsBaYpbqyj2ATDH0pVnyzx5qA0pI6uoHYe/nnUXMBF5WVpvIE
         SUcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904325; x=1797509125;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nc5iLJeguF4xcuGNqxdxOCqLPLpJGLe4NVKo13Liaww=;
        b=16hdFRHUxurhKsDhQWsEKkbR0G1KLta9gdNbzvvrsEHfotWKGOGpAVx7h6NgaSn/S1
         bwwj0teFatdjyzlwbO59GisAuwjoZkfmg7VyoCL1bl64o94pYRjfe6hWwgZCypCfdNye
         9BvVtq4iHLa0MkYwzjEe7LqKeW/HgkP/T9ByDdjoTkF+IBlSuamvSbGHqNw2/z3dHlyC
         uphZok5IxOAMqiNtT7hD5vsisBf9VHqI3MYyMcSrlBVRMFfWvbLnrWD9ViuWLJHDw33r
         aEL5BuE3IgY7uzddfoGVbr1oOWEzBv7B76TvLWbKacqwjiKoLe23qrPOfTqpJCim2eV+
         CHVw==
X-Forwarded-Encrypted: i=1; AL+hErGNcP8jI1QX7oeZ0k7Na/IsjLN+pEqZ7YDd1ENdtgUZETGno7H8qmIC+jo22kK3H4M2CDMxqO/GGoxFDbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uFTJ1ZkzZ0P4IAboLK+IxC0sxWbrOFTbwAITovVFq3ER1Y+KIDI
	NexquiS79dV7Uc13e/vcmj4iVbvkyWQMzMXlvE0md9PrAjS7xEdbljid1HiN1/TJhyqizfz8NUx
	ROtStOWcGhNBERr72u7OoegpdEwBgYUg=
X-Gm-Gg: AZFdTZeR1bEEv3CAjTBW06kYqbfM7qc2div1OrfuxqlmwwEClexU+vxeWhpQdT6k1d4
	YZ+KZMsNccHFpGQFKOFnnfZYYltUCCAvQU4iCyTv3QRjF6Nnf5RonAA5sn6CWZC9PaykwE8Df/2
	nV4i5WblHqqsf7FB14EYIH6YScKqcq1fRHEhXzhlxbq5G6Ls7I8MmNk9IY3cwg9HL9JBNqx/LgX
	rftGY6XfJJPe0nbOtO/howR03ZtEhCGhFxKyIZnTq+U/6kS1sy5BSb9qakWilGEfWrBxn4jQJKS
	tX+k1O+i2xhPiZEkNLwcqtady/2qsnrLGgKo5nsobHQy0ceWHnvwuYY44xL3c5XBZjzGhGg0m+W
	4gAkHJ5uYheoSsV7Z/MaKbH1OXwnb8ybDagX0xObuYd19GIDBv+s/lD/6jcAXlEpVol64J2SLaW
	BMynAYdeAEz5B9jfiHI3BxCLhn6QMHlobmHBG4RKOiCVSs6FGLWfyX4TVK4ERw6U89E9mgLDuDM
	pwRTD9iurGyp2VkqJIP5ZCs3BStOMG1LDQiSGrPUDchuAPaxnLdikET1ilZn98hBf0QJHKAnw==
X-Received: by 2002:a05:6870:c48:b0:4b6:e0e2:858f with SMTP id
 586e51a60fabf-4f50cb86498mr7724030fac.1.1796904324814; Thu, 10 Dec 2026
 04:05:24 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-cv-v3-0-bf8bfa2593cf@garyguo.net>
In-Reply-To: <20261203-cv-v3-0-bf8bfa2593cf@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 13:05:09 +0100
X-Gm-Features: Aa3M54pwe67DMb695BGNl5vUM9qsE0bbZlRku_SUdS84p71hzLnIfO7pqGGSgGw
Message-ID: <CANiq72nc4zF5CLwvP=R5qqjBq2qE58n1qed0swo7=MxnDXcYqQ@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] rust: const_eval: add `#[const_only]` attribute
To: Gary Guo <gary@garyguo.net>
Cc: Eliot Courtney <ecourtney@nvidia.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 7:25=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
> We have a lot of helper const functions which are intended to be used
> during const evaluation only and runtime calls should not be generated. A=
dd
> a macro to denote this explicitly.
>
> This is similar to C++'s consteval keyword; however, I did not use
> `consteval` as the name of the attribute as it fails to capture that
> annotated functions *must only* be used in const evaluation. My preferred
> name for this attribute is actually `#[const_eval_only]` but after sampli=
ng
> people's opinion on the attribute, it was settled that `#[const_only]` is
> the name that most people are okay with.
>
> I refactored build_error.rs to const_eval_select.rs to make it generic
> enough for any functions that we prefer different behaviour between const
> eval and runtime. The rust/Makefile changes are generated by Gemini 4 Neo=
n
> and I have validated it.
>
> Signed-off-by: Gary Guo <gary@garyguo.net>

Applied to `rust-next` -- thanks everyone!

    [ Kept `libconst_eval_select.rmeta` on `make clean` so that external
      modules can still be built. - Miguel ]

(In the end, I didn't do the `--emit=3Dobj=3D-` change I mentioned
yesterday in the call, because it turns out that there are (unstable)
flags that print to stdout instead of stderr like
`-Zprint-type-sizes`, which means we would discard that output --
which should probably be changed upstream to match other flags.)

Cheers,
Miguel
