Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797224172;
	b=1k5kT4DXpQY02bhKpETfWjc8VVx446hW+mo7oVXRfaDJr1j7IEzNINVrOgQ7ZbX/IZCR
	 kkqq+mUcRF0uS+mrEptdEVcR1vTwY63E+8qypNBZ9vpR6BaAhwbUK5LIP+siErN/TfEaZ
	 2ev4qXF4X0NjuozYHrum3YNvo6l0K5y/cuzwv5ZBs6w9Cfgu/Clt/ad+yRiBqHHyQO+mQ
	 b496+Jw+2hzfxLb9Z6I/CV4w3ymfl9GSDZiZgbhHwOOkUEjpeOT/9C4PDBpI5pMc9Ba9d
	 7nLFSp1+92t1QIxvC+/SiSGcZt5O0B8tYaPkTiWj/S2TNCVxlUGNt5xe6PsKakmYpPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797224172;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=PazrnyAwyGavsPSSzx2j0EzNXjJEmpIVoB3W6/6WCIs=;
	b=UIaesl/tMKA/gbsWfcxQJZwetMNGjazoZvXlIrbjeEXuYcc/xJOK79zAFGHwT2iXhQqT
	 +wp7Roh8HJ2KkbpcFcgSr1zDw0lRXy+oOqDdLnZvmL+/CdqtsCo76okbvkCStUipWhSID
	 oeuS94e9Bju9KCcE22rmkBySNVlvxCsdYhrA9ZEHEGna/t+TpfT5LaPoFRUVDZfxVCn55
	 zSH7eZDxkFd2iioZebOeH1o9MCUaTfPC9pnLN8ugS6Ebhqfi7oAAVb7ZCJErxyPGdAy31
	 m17fYzQhIyegZJBrzE0YC4sZTngqLGQx9cZlfYx4JRQ8VvsuBshzx58vSfsJIClDU1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x4h+tPoZ;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7954D606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 04:56:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7954D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x4h+tPoZ
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso1249454b3a.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 20:56:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797224171; x=1797828971; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PazrnyAwyGavsPSSzx2j0EzNXjJEmpIVoB3W6/6WCIs=;
        b=x4h+tPoZboARoowO1Ez2cG7PpRuuUSVfXxqx6ilJvPanpb8qNVs43h8Tr+V124KsNp
         kkdgKjgZDn2jWbdl8TVs5f8TK7BlpQ+zLmwzxq0eKr/uAmeqhEdcMP13cmgT2b9Yp37R
         uWesJwe73YpcZXAYVyxhKKX9LrYlxKTZcMeEj2OFN8N2lI4l7Rc7iVAiliCqb/8TAZ/p
         RtyqT7VhOT9zSqLAFf94KbZQ5Wd6aobIrhXy9WE+8GvgqbJFsQKMehWb0xQiBowgCvrI
         ZZ+VjR6qvvbbgM0/Oqdd4hl7pwfr4aVgz74lZIZGbbCUvXHwGO8QHA3hQj1tQi0+V9OY
         PIcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797224171; x=1797828971;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=PazrnyAwyGavsPSSzx2j0EzNXjJEmpIVoB3W6/6WCIs=;
        b=aCO6RN87jwRy1rwHQyAeqQ3x8HhCnrAJ6OS/L/ex61jiBB4WHklMcwCBrBVDNpUOnB
         r6MnIhW3YEqlsCzQVQddmQB6mgLrZQsI44KZ896dMSokAfB6tLipmad250jJ4agg4ry4
         7aVMLoRgsenna5IRfOYxadmbi4mOZrmRDlPVBLs8gOsardhVZoJZkUQwkQsw4em+wfm5
         pLeFXtY5KAPoCiBfYxOBIAP3q0SGZ30+hM3qVxGMBpyPjsT7deNRAsEtywFJxotqld1o
         PJRV9GMe4uA634+q7LIaNaWDrGln81uvEBrM4uheja+1qshY68ChzMdvOAYfthZpostk
         zI6w==
X-Forwarded-Encrypted: i=1; AL+hErHlo3Wonb+YIiUMeeW5O7WaLpl1fq0W7eMtf3sFhUZ+63biBf7tMfu1SCIxw5zXHevvHWtw86ECAIPkbkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEEhHuKCzbzqkuBgmBGM39SJstTFa20jlBBzWRzowlVMvurHcTP
	GkJTJYF4HIzyqZMYAhcC3TMtGI3+HsTaNL96UemsaHQUvPoTf/yyBtK82NHjySzW6wA=
X-Gm-Gg: AZFdTZfl+ecvaFKC3K5bOmavNTyayee0hwtCVct5tWG9NUcB8RJWpxhypUni9F/0xAR
	slx9lPJY7LVX1s7nvZko/NkPX8PpG7HEgepsjB1n89gpLQ4W7nYe/GmaHOQzT49ZCQpu6V5/70l
	lgArupm4+0WPK5ArfntHKLvdDx1w5NDdOrw0OX+jIhBZtH8iacwzCoEeYjGo+D/RtJuOFo4ztAn
	/e8kh7nFlCK/63x8GviABu2D1OmmZoie7Pa10YIKO0rDPWVfUSJDeQu/v5tQIEDkw4y0/wvnxAK
	7XQE987zeIaNvPZ7aRkcTw45yAIgVeJp+67s2+r/cKpM5nFUq1z4I3bzv+yiUL5I3OAgxhaIBe3
	0YOOqLaUXC6QMMSZPrRp9okyMw9iZy2ScD1Wmle/MCWISZeNhjyPGeIORweaRyMbFp1O090qsYl
	49uyVP3D07eoPY8NLtBVttUV2EUcon6g7Oc0wV3bztQcsTWvRks+eJQSpkxov2q37kzDxm5gn/0
	SCc8hc/blXTzONxfUH/DDRDplauUP3jNu2n8HGrX2SbFa0gpK8NnfJ2kC9Ur5N1XD92bOzffTM5
	nA29qqt+VQpqBlBkXe7Q4jHhg9e5uQ==
X-Received: by 2002:a05:6a00:1802:b0:8e3:a91:c217 with SMTP id d2e1a72fcca58-8e983e33111mr3612346b3a.30.1797224170537;
        Sun, 13 Dec 2026 20:56:10 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea44c9e413sm2487974b3a.22.2026.12.13.20.56.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 20:56:09 -0800 (PST)
Date: Mon, 14 Dec 2026 10:26:07 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Andreas Hindborg <a.hindborg@kernel.org>,
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
	Gary Guo <gary@garyguo.net>,
	=?iso-8859-1?Q?Bj=F6rn?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>, Alice Ryhl <aliceryhl@google.com>,
	Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?iso-8859-1?Q?=D6zkan?= <work@onurozkan.dev>,
	Thomas Gleixner <tglx@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Yury Norov <yury.norov@gmail.com>,
	Dirk Behme <dirk.behme@de.bosch.com>,
	Yury Norov <ynorov@nvidia.com>, linux-kernel@vger.kernel.org,
	rust-for-linux@vger.kernel.org
Subject: Re: [PATCH v4] rust: add a wrapper for the `num_possible_cpus` C
 function
Message-ID: <ax9250MtCDKBY9ij@vireshk-B250M-D3H>
References: <20261030-num-cpus-v4-1-6b59d5470da2@kernel.org>
 <CANiq72nY0jXfbQUH5d1jTTxMSmavwB=nkG4P+h6PLZZwFV7tSA@mail.gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CANiq72nY0jXfbQUH5d1jTTxMSmavwB=nkG4P+h6PLZZwFV7tSA@mail.gmail.com>

On 11-12-26, 14:03, Miguel Ojeda wrote:
> On Fri, Oct 30, 2026 at 5:08 PM Andreas Hindborg <a.hindborg@kernel.org> wrote:
> >
> > This function returns the maximum number of CPUs that can be online.
> >
> > Reviewed-by: Alice Ryhl <aliceryhl@google.com>
> > Reviewed-by: Gary Guo <gary@garyguo.net>
> > Assisted-by: LLM
> > Signed-off-by: Andreas Hindborg <a.hindborg@kernel.org>
> 
> Applied to `rust-next` -- thanks everyone!
> 
> Viresh: I am not sure if you wanted me to pick this up given the
> Acked-by (normally you commit these, I believe), but I thought perhaps
> it was due to this coming from a bigger series in earlier versions (?)
> -- please let me know if you prefer that I drop it, thanks!

Thanks Miguel. Please take it via your tree.

-- 
viresh
