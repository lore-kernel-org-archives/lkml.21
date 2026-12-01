Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144492;
	b=4xNkAcfXdeji1wdXnfOWEXey3IPab2vZaK+xFbeLX6aUZUK4uPC1Mxt4sOtTO1BhZYkg
	 CN3LO8e192YZqPqLH786ao9dGPp05Kk9cMVYwH2D0UJph3qAO9r0xBxmWQAN+J+kwjclc
	 ChXZSPGlJqfmAP/y8gyXqj6YwhVZfGlfLl0dy/Lp5EYSw9Rx5QOoPU2+hOTCQ1YGFfWpj
	 wyRm8AcqhFK/Z6rgUSi1IIRxURT2B4MRDnx0xlXgOR6C2CU3fe0FKmES9bSJF6pCuq9OL
	 25DoSPGu4ieTN0WPaX/s1sUL8BldHxLd35PjjdlIfUOXP8injthz3i/gej8CLP7EIBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144492;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=iZ1r+ESWVIk8hq0gffYXvRGh78FFg2yPYc5ewxWCmEc=;
	b=OGUd1h5yCgG0Bhsqezo29GSPnq+0XDdEIYyRb469JjDhfP9SmkoVuUIdbueiysTT0El7
	 YddplvQgxErCPFA86qn2L4FpR231u5u5XpMoTNcHRPFVjM72KXZGRp1ibQG+bAAeaDZAg
	 rzvwrPs7wKj7WOzEwZlXjT3ABo2CkelVxjJhvdWS8JiDISE/1pLoWeZRoChwli0GP/AYJ
	 3rwGcjK55DHOT/9tfPCm6Kep12TE/7J5g/K7JEOYqWmn7pNzjN+/Rdip9prXg8Ydx/nOA
	 FMK7DvpzmPCSa2YBxi1ot0uG6tr52otUTT0Vs9dfy+pvzC0QEnBX48R9+KAF8/vb9Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=bSUYsVI9;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78DB5606A329
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 17:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78DB5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=bSUYsVI9
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b7ddb99db4so15570918a12.0
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1796144491; x=1796749291; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iZ1r+ESWVIk8hq0gffYXvRGh78FFg2yPYc5ewxWCmEc=;
        b=bSUYsVI95OecCcYGy0gwQcW0lz4RYHczoTirOodEzJEi1biyO+qDdLqBpSBMRtpEnC
         UQXEg1h+Cx1AeuTeJ/YS+HrHBmLW5gkNeYTjiqzAAvPp2lrZyslO7DvoGQebLZlyt0fl
         cv8u0IBigXyQPqXdMVMBsZUZVKE77aznbmABw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796144491; x=1796749291;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iZ1r+ESWVIk8hq0gffYXvRGh78FFg2yPYc5ewxWCmEc=;
        b=QTiNohJYI9g05Qg/kto06l9Xq4l3YeovyizIy2UjlMuhei9c2LoRL209rh81zrpJSN
         cnaFHK6UdvgBt09O9pE2itNtMB+oAajTY5lyNiTvVp8QPJsM2qcux36KtiusLPU16y9V
         Tw66W7s9fCk5Q3RAxAvyCmKwkVL1PBoYxsMe+1CHVULPO4rAEDxD0y1oo/za3OLbVVYp
         MFUt6uxbrKBAHN8nXR4Z2VVujBVXtQ/wxdS0AxQ178nnveuJcbti+IP77JFJ4pFRTMLw
         lRZ1ix2uDa3406iqkOjakilKz4RkdlN4cVVJ4N5oYdLKLkrhu1fvMraRXDgG0428jA58
         UifA==
X-Forwarded-Encrypted: i=1; AL+hErF8AD/auVu+wQDhgZBXjpkWqEZBbvbSzyeseRAgq7l0aL7QTlxHXVuMQ9jSUn0Ez+ctMSCWn/zd2jZA/bg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Sie41mE5XWj5M671QEqeT0fiL9eIippqtN43usaC9JSfmUW6f
	O+5tlXaQ7eE/yCefA1w0dMTTMpoPWJ3qHfvVWW1/aMgA9rg4q16lz5aNTG1uBKwVEggjJn3FR1d
	D0RVTyeA=
X-Gm-Gg: AZFdTZd9M0Ax32VIrivHc+sIvlMpXjA5tkkowZbf65y40aYNprip24qYG8RCIVm3I5a
	4V1Ik6HhuzD9j+gTg6SeZT0oKwXm/i32jRnKNrWiZiWWcx77zWR6eh5+/1JxooclHMqdNXMo0LR
	Hq91xOtxlUc763UNJJKahlnH6YdcNh9QiTVkyGmbTRWJgIwKMCm1SOPOptT3XpFUQvi3+x9No1l
	Wm27lNgh95kc2gVPPEi9pdQ7BF2+uV6+lfUHgoI2lPezQ2na762/k+WUcXbF/tHDsS6twfJNqPO
	kYFMvroiFdD5cfKUim9yjPv7eaYu5g4+03KvlEqh5w5OUi12dC5hXtOCKvwBlklgjJYHZcc0jXF
	jyjmQ/JlxSmdUvcY8MKMQNhghuEKo+/wJkaeg5GWRhr4FHxwsoaKLANy5GhoT7Y0V6ey4GIIRS5
	Y94E8XfxJk1LYRgxu9/fiXBe0diAiJF7fBtkOmMgMqFtvR3z2onBV8o4VAIft04Xc0t3jUyRuRJ
	UY4C0wEmK3MAwNDDqvRTNfr/lC0SsYf52JIse8hX0uLPiHYoqzYezwpX9MeKge5+LVPuM3d0q7x
	BM5GLiRDVTgpD8U4hgJKAsVjlThc+WYTB/+JbOK28UmWCsQHbf7C1UYpDii8MQG0C3Siwl99FtQ
	SBQ==
X-Received: by 2002:aa7:ca4b:0:b0:6b5:817e:4bd5 with SMTP id 4fb4d7f45d1cf-6ba37d3de4amr20569635a12.18.1796144490620;
        Tue, 01 Dec 2026 09:01:30 -0800 (PST)
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com. [209.85.218.44])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba854bed08sm13669366a12.30.2026.12.01.09.01.28
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 09:01:29 -0800 (PST)
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c51d016c75dso726388766b.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 09:01:28 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHXeIhlqtaMv9FMtzVHtDbXoEuDbAEdMO6lGgSTLb32eTjfFjlaNdPgxp/yYrVEphqJa1JVwtTe1KwvcdQ=@vger.kernel.org
X-Received: by 2002:a17:906:4fc7:b0:c40:9839:c892 with SMTP id
 a640c23a62f3a-c513a88a001mr2951081766b.19.1796144487380; Tue, 01 Dec 2026
 09:01:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <auaFhOa5EBz4gJwK@gondor.apana.org.au> <xdzcyoou73blpfdlgy47i2ktrcsffnclerzojpgrxphid54gjc@nicdcvzqx447>
 <auqtTjXhD8is-y9f@gondor.apana.org.au> <CAHk-=wiE0KG+jkhmJWifXuAVivtB63WCWtdEpGAex7-T0SHd2g@mail.gmail.com>
 <aurAxRpCwzeyXeVj@gondor.apana.org.au> <CAHk-=wgPvbYRcKpQ8WTH-EYZRgMG0KSH+cZxY5-Hyf+X7JjWsw@mail.gmail.com>
 <aurJZ81qnbiHH_P1@gondor.apana.org.au> <ausS3LQNkdc6lBy3@milan>
 <auxDm_YO4oACA_d2@gondor.apana.org.au> <auzOjphJ8DWpXwUy@milan> <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
In-Reply-To: <aw6KwbtmeFFSf_MS@gondor.apana.org.au>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Tue, 1 Dec 2026 09:01:10 -0800
X-Gmail-Original-Message-ID: <CAHk-=wi4cVNLGXR_UTQ534JqXEep_wvPv14oztj+6RDG=U_WLQ@mail.gmail.com>
X-Gm-Features: Aa3M54o4YRFOIhFpTTTTHaTUqsgkpLv7cOUx-aLfi39RHLxJAz9mLJ9-N3eNqFc
Message-ID: <CAHk-=wi4cVNLGXR_UTQ534JqXEep_wvPv14oztj+6RDG=U_WLQ@mail.gmail.com>
Subject: Re: [PATCH net] bpf: udp: Do not call kvmalloc while holding BH spin lock
To: Herbert Xu <herbert@gondor.apana.org.au>
Cc: Uladzislau Rezki <urezki@gmail.com>, netdev@vger.kernel.org, 
	Willem de Bruijn <willemdebruijn.kernel@gmail.com>, 
	"Liam R. Howlett (Google)" <liam@infradead.org>, Davidlohr Bueso <dave@stgolabs.net>, Michal Hocko <mhocko@suse.com>, 
	Baoquan He <bhe@redhat.com>, Alexander Potapenko <glider@google.com>, 
	Andrey Ryabinin <ryabinin.a.a@gmail.com>, Marco Elver <elver@google.com>, 
	Michal Hocko <mhocko@kernel.org>, 
	Linux Crypto Mailing List <linux-crypto@vger.kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	Thomas Graf <tgraf@suug.ch>, linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
	maple-tree@lists.infradead.org, Lorenzo Stoakes <ljs@kernel.org>, 
	Chris Mason <mason@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	Andrew Ballance <andrewjballance@gmail.com>, stable@vger.kernel.org, 
	"David Hildenbrand (Arm)" <david@kernel.org>, Jordan Rife <jordan@jrife.io>, 
	Martin KaFai Lau <martin.lau@kernel.org>
Content-Type: text/plain; charset="UTF-8"

On Tue, 1 Dec 2026 at 00:52, Herbert Xu <herbert@gondor.apana.org.au> wrote:
>
> Fix the UDP path to not call kvmalloc when BH spin locks are held.

Bah. I don't love your previous patch, but it's better than this one.

So I applied the one to just not support kvmalloc in irq context.

              Linus
