Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796894071;
	b=XHn33EzosakmhH8qzVdefCfnkXNwn+4NOqo+MHfiUN8CkTPtbH/NQeFYY2mFEg5eZmxn
	 dF7yTdw0QBEDUk/4HUIDqRpOZaFMqAnr3gdfuwAUsKNMFuuGZ5RGMDFtXNkVS5br5Wf6B
	 ILgae+EmOXqUbGRS4oOIToBMxJU6/fDXrxI44xkvH1CCNj7alw04AdBj54ExvgTdjCEwK
	 3Tz0rPvYaZGa7/9uAAhI6Ublgjvin5m9/mGOCUFGF/kr/bjaP/GaNCuRYlnYEfIQId+Tz
	 b5VHtkGxG9LKHktnc1ArwzQAONS3lCn4/SGTJmshFrr1WOP+hlk1erKIsVqiXdkgh/A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796894071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JRNCw1H1MdSgt6/VZAI/dqiXyvkVQ10zmYqoQL+WdSo=;
	b=tYzK2XUOKX7tf163auSqL3BAYUN0m+fnTSNdbvlb9favgp/9FigyCPUWJUN299XWbNPg
	 AfaKYbYTOyEEPKxDzgJhD2VUsLdxiqz7x0xDTLPs8zdbY87jUZcRkdaHj6zH4HxL82hSz
	 rcpCkEasmiVK/otpFlFz8oRtESaIYLJh35TJ613jZYD1l4cyK5EkmjET+SgNsPT76Yg/y
	 d8/v4ECAJ8jTc2PPti0DLzt6INtNuzXABTxWT9TAYdM6LWnmjiphH5sIHvqi4lvv6Q+L9
	 GSye/VIsQSt9BaycEpYQcNojIocQ2KLrvk8AR43QblUArigzDN0psIFyCfN9PeVLAYA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9WI9+We;
	arc=fail smtp.remote-ip=209.85.208.175
Received: from mail-lj1-f175.google.com (mail-lj1-f175.google.com [209.85.208.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 998CE606A32E
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 09:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 998CE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v9WI9+We
Received: by mail-lj1-f175.google.com with SMTP id 38308e7fff4ca-3b02a46b889so1918181fa.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 01:14:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796894069; cv=none;
        d=google.com; s=arc-20260327;
        b=jqmIVPtG2zO0cwVwXOA1q4ETkRZxOQccEgHDB0zCxO5INs1JWeO/jfsl82fGbl6ght
         Pp7Be5pH2NX0a+t0IWw106om8k1eXUtuwa5LMhlbDiDlXaHhsOJ7VDhGIPL/iCvv04D2
         RPIwnY0kCGALAbn6JV+O9vLF9IUzVF2QD9cz5p0FrjrqjvljSfkd41h6qb/oWDTzHx8h
         /59LNDBk85j63r3AOllNsniJedKhwx57WKYfXBrR2a6o3cmE5SVWcCfl8v4iIaylx10Y
         ra2MneON6yl439nI4SLWqMja8axTiky7OEwzTXZMASNKqG1cP/rTeeZiKjd38a739tDY
         S+Pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JRNCw1H1MdSgt6/VZAI/dqiXyvkVQ10zmYqoQL+WdSo=;
        fh=2REePTphW5U/Z5flO9k3rnpVC5fPtyZDbyaKlqbbKQg=;
        b=rZ6ksXwQbGyrKmi5Lu4znRfS+ACHtKE8a+XmxQlLMOnAb+4CxMd4qGyyVObBXg9el3
         6WjnYQ4CJZ3hiPEi0RwH4VuneLbsxDmAI9xuzUxOXmF8aX33hWxMS1P02qvZMasAeuWa
         B2HRYXAOJJIxzfgDFfswKX7R7MXkvfEbWlLRwP+9oHf936q3SQI9QLfqnfLHwsAMN9tD
         Xdb4XKIPk7bMB/n3ySd9VTY5gTGG+8CRamUOD3cN318kTOG3MNiRDD7B+3SsE2u0ilRs
         Yz9s/1jDxih6hrqvcwlj4obn3WpB3zm6iLs08N+dlqGdYLaBREnW2B0m+HcMMOzsvnC1
         kvqg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796894069; x=1797498869; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JRNCw1H1MdSgt6/VZAI/dqiXyvkVQ10zmYqoQL+WdSo=;
        b=v9WI9+Werm6V6oL8m8IP+o7l/De8eSdW6f9N/d5vva6r++Rzsf+VdT9CM+3ucAPYwL
         z4+pyC8OJP8cdX8NAD2+Ka6N9CshmXciCq7x56DmA2pk5I/yxr156Fzzfrp7IXCMjyG/
         q5cgEsmkwSYrLYaXhGS8u1xxRpdwklR2bX5//CJZBoLmU8C1CMljsQ7WFy1YrqJiB6gM
         9cByIhR1J/b+Fq0e71sqJbpTrN7ashDjFw7gEQIzphDSxOahbGItgV0jE/MdXJRNWOXo
         d7Zd7qJ/l6s74xfPjtR2Sar8/ZGD1baeiu0LQpoDLl4lxYzXKIVKSlY3E414IK/z9q1a
         x/4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796894069; x=1797498869;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JRNCw1H1MdSgt6/VZAI/dqiXyvkVQ10zmYqoQL+WdSo=;
        b=iwaBm8I2b2rf1XLpY1o7x4dNEffsxdM4X1cbGyAeU1hhakyB9j37BnMgOb7q2XClvY
         mN6drVCQx/YYvZGvZSrvJU8y6hYeyBUL7cfcQU+m3SxAPDVah8hfU1TVrjd3k5x0sDQD
         wN/zhDXiD3Ajbbvnu3U7kYI/c937kQ51pogGgMfD7iQ8w5CH65UOHxN6/tM1T3Emf4Ur
         fP40ntbGIEer0i1brkII9PICv9BCyTe0J/2ktFD3PWvpAnk3wP6uiZjZlXi575XckDeF
         GbpF2w2mPxik+ZbNfBbg7YjL/c10ys/+mfY9o01rc4pjNmQ+OsRfr2B+BJCPXSHGVTyN
         hrcw==
X-Forwarded-Encrypted: i=1; AL+hErFoCDPpyot6d4e5peAQ/uCZhaFXBxtuXd2Tpcj2wzekzPurvJlQVDzg1Lvtl26wHENlZ9zFglkwMLqTRQQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uELvgCvK6nrm5coOy2K1YP8Nfya673axLI3pSqjNKi4SY2yUIOW
	5Q52Ds/9YaxGUxd2jjaGLDP0sbtiUuKXxBcR38r64oL0FMyVTHINGyjmQvnH4HvP3gqAdUNdDTD
	DEzyjPoh6vDy94kj1eSsFXg9X0IJff/0=
X-Gm-Gg: AZFdTZewuIaJHDNxHjWzfpbC3ysGeLfL0IicP/sFgGyK1M48t9jhbN5AsI9luZzSFT5
	OoDlhwlAqa7cXaBAdLZD2F50SzjTkP031L1OZ5HN09qPFwDeiBN5mIEr0oZQaT4C/QnnwkKlZ5y
	+mDAAMmqyDKAqPo9+SUnSGlJOahb6cdrS8Ei0lB2sXcGpbzvjhfRVm3bFbO59MPlp5pp8Lo35ie
	KLkOHPyyFOy9hHVhyu086YIPucaAIBgYRGICIm9PnjTWoOgwy4eKGPcNDZjKyiCs79KVAvhKsvT
	Dq6UqGRCzc/leKZ7Wgr6E9gmEl62Xzf19O5JErjEVAUL2bGyw7bWVbYTOEYPUMtzi4FdtebzyIc
	WTdZjznV6SSjwEB1tAZZkyD12nmj/frfUUw/2XdWAN4kruTLzWEvV0JnrJKduxa1BF0dYmmJFZQ
	6/qcFom5xIu0M6dHrj51/cLfLOQwGdgq4cdqVzwQBigMEXYw3eI1PY8nVwvD9wOpwwxJ0F/0zBD
	ij24VRN48c5eUACPmVlGtugI041vux+fY+5tM5LTYXOzKv2YFE8aM4yDr/THyen+A64iXd7jQ==
X-Received: by 2002:a05:6512:110c:b0:5c3:9015:7730 with SMTP id
 2adb3069b0e04-5c3b4f4b769mr1632106e87.1.1796894068555; Thu, 10 Dec 2026
 01:14:28 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203-macro_export_scoped-v2-0-55d1b09238e2@garyguo.net> <20261203-macro_export_scoped-v2-2-55d1b09238e2@garyguo.net>
In-Reply-To: <20261203-macro_export_scoped-v2-2-55d1b09238e2@garyguo.net>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Thu, 10 Dec 2026 10:14:16 +0100
X-Gm-Features: Aa3M54pMSJvDwboxPshrq6HSnzILZbrFPpp3J-kInNFmxRJjBE9Sy2wt9D6OVic
Message-ID: <CANiq72=A1STN1L=UiVD0hC6jttFv2WU3YYa7BWoVCyosP-jrsQ@mail.gmail.com>
Subject: Re: [PATCH v2 2/4] rust: build_assert: remove macros from crate root
To: Gary Guo <gary@garyguo.net>, Luis Chamberlain <mcgrof@kernel.org>, 
	Danilo Krummrich <dakr@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>
Cc: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
	Daniel Almeida <daniel.almeida@collabora.com>, Tamir Duberstein <tamird@kernel.org>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	Breno Leitao <leitao@debian.org>, Russ Weight <russ.weight@linux.dev>, Lyude Paul <lyude@redhat.com>, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	driver-core@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:58=E2=80=AFPM Gary Guo <gary@garyguo.net> wrote:
>
>  rust/kernel/firmware.rs     |  4 ++--
>  rust/kernel/num/casts.rs    |  6 +++---
>  rust/kernel/sync/atomic.rs  |  2 +-

The changes here are mechanical, so I will take it, but please shout
if you don't want it. Acked-by's are still appreciated, of course.

Thanks!

Cheers,
Miguel
