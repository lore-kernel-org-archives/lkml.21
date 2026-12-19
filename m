Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797678482;
	b=PSBj5ExQc5oorz8ELlQaU8Ram7QT20I1FmZjYB653hm6AWa3uyg6gK2tqL9PFxtSw/EO
	 q+nGQPKjEOasMnsmXuRijrEgqR9yDgm52/pXnPF6R+1DwmAOa3NSX2rBQ74nfgU+q6FlE
	 O+CczhkLLDoOweA0wXAwz0HGG4ZniBQDZsPneeeWXhPSbaK1SgK1KGeNtGRFcEmuuzo2p
	 CTbrFfG4cRhKwHU1HydiBXSkP54YmnBvq9N7CbN1LcOEr8hXcVLriuo6eoeo4bSPLzvMa
	 GNxHpYRM1lCEapxhgVzxNcK88zKNgjbp5M6ZXheo+MNm6oz+P5q9GuIf/cPUZgsvWTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678482;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ViiOPB619+0CNi2iISNApj8sdB6Kls9eDiaYYWw1wq4=;
	b=sMkvHUXEN1DmOPtGE0kExwqYtVroihOxOlQ0K8NanmU9Zn0WkUUebsQsd0JZIVPBQFro
	 UDvoeDeKknfPM2WcYale22Iuyn5Fy7GRxJHEK1c08F/6FFOh/s3DSshIh+sUx6QEYoB1A
	 6iYJZUcoYHZqmnUEBgvhAmiwMoZXyYOykNqTYa7XiKuEab2Di+1+fRGYYI7UtdQg73m9+
	 o/X7lIH/T47kLIsR2vCX+c70pxU6aH8STUVnZq9GPulFxFPvJh/or9FIPTzGSjaUTeWFH
	 775x4RZ4UEbHmFffeXPB9MMO+M6Qx4TQBvkcIpNjSNHNz+WuGH0u7Kl4kmhBWkQbpvg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W22A2wKL;
	arc=fail smtp.remote-ip=209.85.167.44
Received: from mail-lf1-f44.google.com (mail-lf1-f44.google.com [209.85.167.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24BAF606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 11:08:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24BAF606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W22A2wKL
Received: by mail-lf1-f44.google.com with SMTP id 2adb3069b0e04-5c56dbc6da9so107785e87.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 03:08:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797678480; cv=none;
        d=google.com; s=arc-20260327;
        b=O5xRjGYrmxP3Wo+y+SFriSpDdAgOW5OKQiQ7rFz05ltkaRZ+IghHqC3DLYNmUYfSlR
         xCjfifm5idFOYYhBBHOWBUSHkafoACH4AZyr7wq7DdXac6YvHRd2VQthPFK/grojz+ms
         XznHAQv8MDabJZb4e6Db+Oji+GFfkssWfM603BZ09Oof/3wCpUF899KqgEGrUm3WjCYI
         PBqQ6iAOsPoK9tgLc1ObpZGdFwYaWV35lR37amKw1nJZExqEUaDvTn4IabWopB/C7b7Z
         DpvmSmcqcb3smNMF/t+2PeD2HWnH+FftFpykHd2I+abW3ERSvnR/DEkk2JMFXXVlp4TF
         784Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ViiOPB619+0CNi2iISNApj8sdB6Kls9eDiaYYWw1wq4=;
        fh=dcNli3MEVxixAxrh5dG5W5ufSITFdlcXnpaNJMQSZd0=;
        b=VX/i1qJscqbU0eUs6vD4zG1k8fBVNHJlClbQArAhg68Yu7T1XwFq6DXWBwowMM7+YO
         SAdfTRkBDzpE2fDsXGg4Tk//wxyUvgaCOWaEmcX1lFLDPh8B4gBsCppZJrXW1ijiyshM
         XIJsI329jeFopnl2Ioi+EayS8PJoqRiSvXfsgvUxpey4PbzPHcNxv4KahHPktPtvfJv/
         jq2PsuNIo22gZZX8Z9UEEDoRZPV829LskonWlM+cZ2oPyPuWlwWXBMAU6r25NGMPta1x
         Ul2KCCowuT5eBOryy+gGIa3/SvTvDreWX1TCd17EXePakmzpBQ/RLF0J2P/xFuesaBp1
         LzGQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797678480; x=1798283280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ViiOPB619+0CNi2iISNApj8sdB6Kls9eDiaYYWw1wq4=;
        b=W22A2wKL7IpBHdoA55Nqces+gIxUJqbiJp+EYIOuGVy2KwZD1OFBvX0BfuJlU+Y92k
         p9qmMN28xjc0ac12bhWHQfM/3rBF+670H7l3xDIiEfV/TWoFcWajVb0axFWKoqTLUka7
         Dgc/PFcxMHnqz1z4W7uXHoS8+M8rQkWUJGcJWLHT3g8vad4qen8kmY1Y4qoD9v2lW34G
         LRbPXLx4EnccEW3rIQoC8k+GM8CsL/n6ueTs09otF0riUXZpxv+is0kipA0hNkDqR4Wg
         13E9QeHOZDdjVjedtc85RB5by6E7emydwSb11xAfQzjkrgEYNqbtPOoMnqHx/fMWQcuQ
         ZGeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678480; x=1798283280;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ViiOPB619+0CNi2iISNApj8sdB6Kls9eDiaYYWw1wq4=;
        b=rFW29NfTpo4k+QJfzdOJc+AUR1uuCOuSpJpGJgJqYJGSz2OhughV7WXZTZKr0+mji1
         eEZ/wI2TXwW1MttBUfv+ylnDnGECK8enFeaj42NJvtKB7xLFNss1kMzIpdPwLwQgIiJf
         tCWokmp0Z3ip7pPjyav6X1J/hGyVs2qXfWcjW+NEqO/OiiA0hlIiW7k5+f53lZAaZdRZ
         vidy3ESDmKfDviWAk6WBq6yS0UVbJVezFSap8DxjTAc8zdtJTvAFRmiJXmSswvImPSML
         PYKdzZ+CS13vb7Oj30AoeusGWDEckzRmxNnq7pv7w+3gIKUdmYaHaBPpYYJEu3x8shVJ
         NuVA==
X-Forwarded-Encrypted: i=1; AL+hErFX7mntrhwL8LeAPn7cmd6yXFROBpKi/2A1VYTEWB8kv6gxl/zCc0Rx7tNTCrWg0MwToRnFVQZ9Z+sks2s=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWguOt5Mty+cSrADG4WzgSqb0EKPybdKOKgy+Bi/ZCSUBYnIXV
	/YsdtJQP80gRkI56ljYY7PN5GxaB5pkaBEOok/S22OTPWhwAAQla07taoV1W35b/Vw4xdD4NePP
	fSdxP/wVJ9zdh4RQbGbQj1bpzxoNAmWg=
X-Gm-Gg: AZFdTZclUF27a9p8b4fEmJfGENLNitYyb6s8zafdoLDIAiMZ7qUe/o9xIA8F+Y9uLbi
	UIkHEg04vAiUOYjTlmd65ONZs7na7HytGxLoGBGXOUxXUT/5IrNZPbStNoRBZAc8+/fMQgTQJ9T
	fACF4fL+LaI7zoqPxskHPHb+Oq13Dogpb8SAN/+SbPB1lj/tT0okem9m60ggSLhPsd+APXIrr3T
	YFGoKTiz4FQy5qpWkS/f8CrJkMeswUF6TjiTPZd6DXsX2RNabwNFBNKD7SP9PiC5+Z2JXfQe62s
	In+IAvMVm3VTMayYyWXRYoiN8IaNQUZpzirbVWDUWdV6DLNT3HchC4VaNlAOsSzafqB1R6k+Bd4
	LPiAkwyoWO8xnI1BeWogES/Aw4tMkw2Tz1qPkvE+5quYNCr4C4X7cBEc+76Oj8cmtqAnoJK5F9d
	zdY3b4SSXrPztns0EvdnPJTEHU7KqXOFm4jY1VfN0dPFC4UgBv0ENNiqMDWrAYEHj9DXq7XlGHK
	FBBaO+isii9PyGjbXTQsESlxzTB213S1v/hMWnmEYsbbExni74Tf8X+WtR6DEpspLghNPgL3Af/
	wcYvV9LFUgnq3ezem0k=
X-Received: by 2002:a05:6512:220e:b0:5c1:57ce:d4b4 with SMTP id
 2adb3069b0e04-5c5808df110mr329998e87.2.1797678480018; Sat, 19 Dec 2026
 03:08:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CAJF0BdEZmTchOTsEpCeV9T5rh-THy3asRCyHv=Y5jJ-B6B4XBA@mail.gmail.com>
In-Reply-To: <CAJF0BdEZmTchOTsEpCeV9T5rh-THy3asRCyHv=Y5jJ-B6B4XBA@mail.gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sat, 19 Dec 2026 12:07:48 +0100
X-Gm-Features: Aa3M54pM8kkIlH85s38W04QaSFv41GDOR9tOKNPLUMQx5__c0Ad2DoZoTWU0T_U
Message-ID: <CANiq72=5qMr=q4vs=sjN_Xg6rwgr4sY2e=RXQG50htpLESJSDw@mail.gmail.com>
Subject: Re: [PATCH] rust: alloc: align zero-sized allocations to Allocator::MIN_ALIGN
To: Nicolas Ceron <nicocerond@gmail.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Lorenzo Stoakes <ljs@kernel.org>, Vlastimil Babka <vbabka@kernel.org>, 
	"Liam R. Howlett" <liam@infradead.org>, Uladzislau Rezki <urezki@gmail.com>, Miguel Ojeda <ojeda@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Tamir Duberstein <tamird@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, 
	=?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Georgios Androutsopoulos <georgeandrout13@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 6:06=E2=80=AFAM Nicolas Ceron <nicocerond@gmail.com=
> wrote:
>
> Fixes: 1b1a946dc2b5 ("rust: alloc: specify the minimum alignment of
> each allocator")
> Closes: https://github.com/Rust-for-Linux/linux/issues/1277

When fixing an issue reported by someone else in public, please add a
Reported-by tag if possible:

  https://docs.kernel.org/process/submitting-patches.html#using-reported-by=
-tested-by-reviewed-by-suggested-by-and-fixes

e.g.

  Reported-by: Georgios Androutsopoulos <georgeandrout13@gmail.com>

Also please consider if this would need Cc: stable as well.

By the way, the patch seems to be wrapped -- I recommend using `git
send-email` or `b4` for sending the patches to avoid those issues.

Finally, please use `git format-patch --base` to specify the base when
you create the patch.

Thanks!

Cheers,
Miguel
