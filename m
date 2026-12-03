Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796286011;
	b=ZHKFt2mf7bdVgnlKedo3OwswU11X8npkmaZnHn3HNueV4LuhDt2w5MqyIwWVQDEEPjkO
	 8VsOK2fvpvZ6J/XCi/HFoMlqdd68a0oyPWGf0pZjUk2x/rVEW/oFbK8dSJpjo86rlRZcJ
	 IkO4y00tnVNrXICZZiEYXIEUUNjAMGwlsdDBW0c5KiwKuhT23h4EXV5aA4dsFra36T6AA
	 igRD4KYamj8EIGFmFU1QVFVCL98MRkjfXDW6iOXU4E35MBW27DbzCyI/m2EPqI+lSRju5
	 Ia8IocaD379v7MURFcrv0JIIC5BFVOrMF4n3/6nb2dGi4PppeRVUF8R9l3/4p8CDonQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796286011;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vlp6p3EFkMYom0+QIPYcM92Sx/ORnQuPBv+sZRTDVls=;
	b=BLCknIvB7arDbJkbIMKaHdLOzgLt+PQAchSGoSKkTVtVobqgnUeXgogRMZWp3xqf/z0C
	 sS95tnJNsHNPiuNo44MNGw/nIFLp4y7JOavX7M5whFoGSlSoVV58+yVd3w2ccJptstKC2
	 G/AUbkPoSdrcFvsLxRE2WmcgVgsSCqxctPaPiUv+DHXrZZoWMNbayjTdfQdMfWipDlOOs
	 y6fRxBqhFDIsEbmFWE20wr0qAcNoIH/YveD87n7sB3p0ncCQ2sc442XuUsdseWEx16XJi
	 CdV587KYJrqBF5Y1A/2Kz9VRUWFOhfwQLLutBk/akoa+YY9lzpINdcVQ6fCiWZtM7Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="Yt/76qlg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC525606A322
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 08:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC525606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Yt/76qlg
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-49412eb1474so9394741f8f.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 00:20:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796286009; cv=none;
        d=google.com; s=arc-20260327;
        b=MUdQBykip10C495+8YKUo6PjpsEQ3FhOJ5RuTosX93bBM7LCurNEqTEz/VlwlpVeEQ
         YzhvnJ/7eznx1+eAJBVYzaUsby4Z3IUAU/ALUJyaXgovc0mzZlgfl4oqp604JbvyoF9s
         LG6h0KrRcpbY1S9dkDqd4Fv0F8cIXr9aRgzsXfjXfHLD8QI6yrKbeCZy7sk93v8rYyHE
         4nK8bnyr3wZcNLcxh6hhugp2riDRNp+Eu+sgehTmwwiZsFXkun/h/b2S6lM+VrRoyP16
         C58dfI/O6IxFyYS+kTjAPCcPn7UuYw4SJsmpNjxo05QrxxmgfIWsVSzcErPh2sAJ0RSg
         cuQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vlp6p3EFkMYom0+QIPYcM92Sx/ORnQuPBv+sZRTDVls=;
        fh=ONIC2Eb7p5uvDKNSfpSPsPqdT3x8GmE8HyjPqC2Nbz8=;
        b=H01AYgEvEp3iTLXuZqKpYAdLN7XYI7vCEeHTds5V7onjRMnKuJmSskIdKNKROkn7jl
         kV6z+NvFfjUvax+KTDT55OmoF0rppoSNTxpGbuPR1+YiBdwRwDvd4m8MNESLauU1LoRL
         KuIpv0M8RUy+bHQ17ddpbYjAA9iztKsc84vnfMYPeNjySb4PAInONtKqHM2dTXKSYiDE
         mZag4dQfYs9hbDBjYDUT9bujo/AEhtyjkXC/2LKj7s47XV7A7Wxgy5wZcdJX58SSLBvw
         4j7wfSBu1LHLp5rQw+u8q38aEkwyy5lIC0yuv6EZQW7jKnLLHbgCgFiSHF0EHw1jrmEC
         f2qg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796286009; x=1796890809; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vlp6p3EFkMYom0+QIPYcM92Sx/ORnQuPBv+sZRTDVls=;
        b=Yt/76qlgCri7TzdBOt2IvEGa+zCC/fxiBNJ01WPufBFPIxkjJCLw2nbsKgQOKTkR9w
         ZYCIQ6+r0+9r1pAmiB5MH6CXmFqL/0SlDFNgbQEJ47ELgbktD2LSFen0VP64hQpZcLNV
         yxSpB1WOzd+2ISYdNHdiYHFgC8xtHRl9CoCWLYwHFMetLkKs+pIfhyTRuVIEWWjTO0oc
         H/NOVQSCJms37bIUWoKjY9ZaO84TjxP1WhWOslheXRnAzUZVNe20ZajjAAxOMVg4f7dv
         S8y+89YE9w/iPOHoiZKvjtbwfJOSBodL+z9pM29YGMpJ30f17pjwJ8gYWD1GZp01nhyo
         5CeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796286009; x=1796890809;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vlp6p3EFkMYom0+QIPYcM92Sx/ORnQuPBv+sZRTDVls=;
        b=iUWT1kKIUNgwPK5hywq/ZH1OJqqo140Mx95aaonyGyS73ZjhBew3zdn4Mn2dB9HBEe
         y/RNCxhqalBMUwqEn8Kq9KLq2rZ54vcUDY2qh5CmapQhxnhhaEBW6XEnA3JEpmp/W4dj
         xVsM61/fB5yTBk1ppRdBh2iX8VOw5dQUWRvvOlPx4wyuNTwg6ze0V8YAZFGt+5dDZKYP
         0h4o6PKIDJdHknhhGdTSgy5KuiPgsBjsNYBDegHmosMY7HpI9D0B+5iIBo3ryryyiwBh
         Gok+ONad93h/O3u4Y/supq2qK4ROQmcPkokc0V5Oawoun+IvQGzup+QZmnFAQ61MbvC+
         77gg==
X-Forwarded-Encrypted: i=1; AL+hErHfR/yP5r3Pjo+E6I7RvdSDJIdKi77KpGCN9EB4dtFUwau9gGOYKawU7N5qXG8m5QoovUsX59Jx5SMJ0qY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9nAiLS1S8jqu+apRPtyNoq5t2BWPLy/cdMlO6obilfAC7lqKO/
	KnXk/xav1eWxkVLObmSWPlr+ggUuQBbEZflWQ3j1zBLdaCxkh6g1CaqNwZjv8N2RTmEPgUg9lcl
	NZXZkKed/wuU2li4EdzaP6wPXP85by5Vt6irJlYLn
X-Gm-Gg: AZFdTZdIM80pFIJdFou74NjQPQPw2xcWgSZypbZy9G8o5uK/XQsCKMxfX/lEN1YtWjk
	O3ep9hIo32FtHLwYJ55KRXtACNGEfhInzGRMA3AHd88XruEizjSHI7r0SnVGkJcgQ3simu5NgoB
	p5as4RDEPyGrIeFrmADVNSySc7lx9i27rqcbZh2lNIzLrX//deCMPYqxgBC8dBlmXYdkPO8or7y
	cluT7iMWbREaI8RCfmjWfRpA2/TzqaGlMbHDWpWQm+1Ip8CyBAu5cW2l00L2QPRRyapXLsXOmpg
	JPytWa6dDeAr75U4VSuLZmUBCe5TOB/3auDHkfCONztjDkrzI0FiCw4iuNaGrluPaQQzJC7RhBA
	jcSpfafql0686YgnQNo5BpUtEiZ8J9fiV9KqEcHDtUtMPRODS0JLerdkhu7C/ItQC8s8P4MU9cp
	8pI0ILJxHPLezN
X-Received: by 2002:a05:6000:470c:b0:4a6:ad0e:6cd4 with SMTP id
 ffacd0b85a97d-4abb759dd4dmr79704656f8f.48.1796286008512; Thu, 03 Dec 2026
 00:20:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203032206.1039135-1-poilandgginchi@gmail.com>
In-Reply-To: <20261203032206.1039135-1-poilandgginchi@gmail.com>
From: Alice Ryhl <aliceryhl@google.com>
Date: Thu, 3 Dec 2026 09:19:56 +0100
X-Gm-Features: Aa3M54r6FfohZ0gZo-1d1eu9YSfZ_6Jg9qYTxCi4dZcIBvU3XUvE8cTsVw_wsmg
Message-ID: <CAH5fLgjDuAi6-QQ9q9X20oKZdOPr_j71Ncnzpyzmk+dY2jhbxQ@mail.gmail.com>
Subject: Re: [PATCH v4] rust_binder: unregister shrinker if binderfs
 initialization fails
To: Poil Zero <poilandgginchi@gmail.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, =?UTF-8?B?QXJ2ZSBIasO4bm5ldsOlZw==?= <arve@android.com>, 
	Todd Kjos <tkjos@android.com>, Christian Brauner <brauner@kernel.org>, 
	Carlos Llamas <cmllamas@google.com>, linux-kernel@vger.kernel.org, 
	rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 3, 2026 at 4:23=E2=80=AFAM Poil Zero <poilandgginchi@gmail.com>=
 wrote:
>
> BinderModule::init() registers the Binder shrinker before initializing
> binderfs. If init_rust_binderfs() fails, the driver returns an error
> but leaves the shrinker registered and its list_lru allocated.
>
> Unregister the shrinker on this error path before destroying its
> list_lru so that active reclaim callbacks finish before teardown.
> Return the original binderfs error.
>
> Fixes: eafedbc7c050 ("rust_binder: add Rust Binder driver")
> Signed-off-by: Poil Zero <poilandgginchi@gmail.com>

I think it'd make sense to also update the safety comment on the
shrinker's new() method to say that the shrinker must not have been
unregistered. Or just make unregister() unsafe.

Alice
