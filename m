Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918335;
	b=ccyi1ZwnrdVj9KaWfTQzpAvsZh8Ev4xWJQ4TDOJZ1BQ4BKLOqVQ8CQi9bxAVZ2/cbDcI
	 3pSpnVjrXvqHYfqxKfU/bTKH5j7higNIW4I6auoqNo7vtFVEVF6GqfFMuuq3FW17QHsh1
	 RXSnadWiyYe7uvzL646a4UlAUVBqMo0jI2SpT/fH4kenMxALeEOMVRKKPwDaK20xwrdkW
	 eXsq59tyYqdip+FhONMu2zlq8renvkwwGZmrDUIPLLrPMJAMRlt9khiw5fi+ZqJNIDnu3
	 Tj7GkUdw8WJQjiUolN1ES8gkJur3RnT5WQRhkWe3dB8GqC5cv09AG44+LdpMCPUeIgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918335;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=ggOSlpiKeNKBiAU7nTjNmFeXDNVtgQIi4xn4/fqyXuc=;
	b=1x6PHxzown0qe1qPdm2HLBe97aTydpXP3uIgJRBXqKaF6WHmRjGg0CCIzybdofJWYMMi
	 EoRUiXjU7cCzm3AUD4nd+pd7YG4HFsRY+JSv2W6u96hXcGJj2GsenipL9DIco6YaFGaSt
	 VpsRis30v6SdGXep7m7QfvZhkUVIlWCFk6MAgl5DQkdRBL0wCPBYuXzC9lMPo3+ttMIat
	 0cZgmVYEX2C1+HKNhbtRlfpcQYGLaGwkcDCrN41awrmkrIfqQKfknz2kJn+3R4eMk7vQd
	 YV3+ekQqHlbnOkU11Pv1Xtdg6C9vDA2P/igFoH2jfW5xH+siP37ewYSA0VZ6OTDMn2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=ziepe.ca;
	spf=pass smtp.mailfrom=ziepe.ca;
	dkim=pass header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=hloF+GDM;
	arc=none smtp.remote-ip=209.85.219.52
Received: from mail-qv1-f52.google.com (mail-qv1-f52.google.com [209.85.219.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8901606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 15:58:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8901606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ziepe.ca
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ziepe.ca header.i=@ziepe.ca header.a=rsa-sha256 header.s=google header.b=hloF+GDM
Received: by mail-qv1-f52.google.com with SMTP id 6a1803df08f44-921d2f3d65dso7996526d6.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:58:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=ziepe.ca; s=google; t=1796918334; x=1797523134; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ggOSlpiKeNKBiAU7nTjNmFeXDNVtgQIi4xn4/fqyXuc=;
        b=hloF+GDMbrnUcMeA/BcIqndfdWyJeW/uhgyohSjR70jbguSsAiCAoRbBCslxA4SB/a
         8CizZrPvgX8/h0s3glEBYoTw4V3XvQ04mAjfxLX/jNRvkplf8Ccj7hFEi7rKnGix27WS
         wM7G8hcb35SHEMiWyRwYiXytrqbSFJgnBS6kMiROwpt1qrif4rDpz4M14omQUKORlvus
         2FGJj/4rUfcRWY4M+3KEdkYRFpVmteUePBflqk7SI9c7jG3Pfkn1vMjhkvgDjyok+dik
         FBbCcbcqA76dDAddkGmYD12WzUGtI0Uk6RVkIhX4OAfCImwL38QP0eCt0FqYmUVR2UyI
         sSug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796918334; x=1797523134;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ggOSlpiKeNKBiAU7nTjNmFeXDNVtgQIi4xn4/fqyXuc=;
        b=H3KkxsmAV11pK+1LVVfXSgE48T5B2Jfo3JDjIuOdSqPjANSj04GQTgjTWIvRdqAbCS
         x+W9P84jJZdxt/vgct8uDjAEJN2AGM/AT55Mx2JbQdV6MoDcu3FFi4c4LdsFZhK4MtXP
         sWQw6QrH243la72Lxij0BpN0sTDWpsiBpcprE5i5S/Znz9d3Myzi4EBuDhnNRiVZnBf3
         HB3xdJh4QWamb1aGqFVpfvmVdBexVLAQf0nmxg8ppub5KKuUMI6YVR+5TvhCMy/I1KRC
         OH6qwvdxqxZ8HbT/Ex+NjYc/9Ug0bE95Aq/wa6hkWi78Sjlwx8N15dts31jCahwED772
         UfjQ==
X-Forwarded-Encrypted: i=1; AL+hErH2n7rHd4EbTbWsiz6A62xgermkOBg8aMnAdnwcFbAlzAsmP27WmPRF5tfrJGFghNgHWd6RSXJFPxqAnTA=@vger.kernel.org
X-Gm-Message-State: AB4q+uE+Gs7s3KKgU1JGm7Rv29L+MtYhK2DrmgClYgC67GrFSj+WzdhO
	n204qSOj9MvByGYRvLkfsq365lWM/wY92gjRrMFUJ1togj7t2JFw6fqTFoQYL6fpJM8=
X-Gm-Gg: AZFdTZf9v53jve6GxZjNW81a0SNSeegUWzWBLmxhatGljztyB5UHWJirNBBsc8NZCAJ
	XuZyvV4ta+obNsQybl4iGovgConPZtMRhyt0DnrwZi6dqBhDTKQppVabynJW9T1stnJYKuxuPrg
	BQvtXadYgjt16X8CGqGG2nzmN5F3Cyia2ATZxJg83fG2DxTuQu5NTv/y4Ih3xgul1ClV+L4vRJG
	REBJKuUhGRGdrWa2KuQL5WLLQGYY6r04FRn1NAJLZwtXc0gfDgiie5/zw9hOGrSzdZsuKo+lR6z
	VUEdT2pvhTDCiutOxIfPTq0sHZH8fp/+JVHJ0Y2X/GTwt+45vliY/cbtwm5fZR8YFMURs3YCKIq
	Nvq0HYCvIVsPEzxmR0Qguno1/SlcKrirKNeAokpxzntgexvEiFs+i9cZTE4kaTpPl0LJN+B6dhV
	Qr9b7WMJOIa9P0J5LccwXiLiBMB6Xd2JGUbX82dOEBxBWWDb25SQatdD1RYr7CgBtczjrlbOCfa
	/4HppMHLd/xNDSoqQbGnxZUuMkuv+qDklsfrlkyn7DJHxPDDbAJoazg3EUyRn+czId2qBgwIkJI
	vwyWdOxPdf+IkXRfZNe/+YnK07PBpGnTFwKEesaGTjq6SHa4HNP4WmhQQi1viHV80VWwBCyMD62
	xBjQdisvyCw==
X-Received: by 2002:a05:6214:19c4:b0:921:f096:e47f with SMTP id 6a1803df08f44-923c3714301mr96461136d6.48.1796918333720;
        Thu, 10 Dec 2026 07:58:53 -0800 (PST)
Received: from ziepe.ca (smsdpe0106w-142-68-97-81.pppoe-dynamic.high-speed.pei.bellaliant.net. [142.68.97.81])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c319ff58sm44264486d6.43.2026.12.10.07.58.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:58:53 -0800 (PST)
Received: from jgg by wakko with local (Exim 4.97)
	(envelope-from <jgg@ziepe.ca>)
	id 1xbgXk-0000000AGvR-2Ie7;
	Thu, 10 Dec 2026 11:58:52 -0400
Date: Thu, 10 Dec 2026 11:58:52 -0400
From: Jason Gunthorpe <jgg@ziepe.ca>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: Daniel Gomez <da.gomez@kernel.org>, Miguel Ojeda <ojeda@kernel.org>,
	Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>,
	=?utf-8?B?QmrDtnJu?= Roy Baron <bjorn3_gh@protonmail.com>,
	Benno Lossin <lossin@kernel.org>,
	Andreas Hindborg <a.hindborg@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>,
	Danilo Krummrich <dakr@kernel.org>,
	Daniel Almeida <daniel.almeida@collabora.com>,
	Tamir Duberstein <tamird@kernel.org>,
	Alexandre Courbot <acourbot@nvidia.com>,
	Onur =?utf-8?B?w5Z6a2Fu?= <work@onurozkan.dev>,
	Andrew Morton <akpm@linux-foundation.org>,
	Julia Lawall <Julia.Lawall@inria.fr>,
	Corinn Tiffany <corinn.tiffany@inria.fr>,
	"Liam R. Howlett" <liam@infradead.org>,
	Philipp Stanner <pstanner@redhat.com>,
	linux-fsdevel@vger.kernel.org, linux-mm@kvack.org,
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org,
	Samsung GOST <gost.dev@samsung.com>,
	"Matthew Wilcox (Oracle)" <willy@infradead.org>
Subject: Re: [GIT PULL] Rust XArray for v7.5
Message-ID: <20261210155852.GD1855835@ziepe.ca>
References: <20261112185748.8877-1-da.gomez@kernel.org>
 <a9955f1f-83d0-4447-b757-05458ed6fd4d@kernel.org>
 <CANiq72mMjSgSDCZRTRayyjbvvxQg9WrEPnks5ksiOzqvXbfcjw@mail.gmail.com>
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
In-Reply-To: <CANiq72mMjSgSDCZRTRayyjbvvxQg9WrEPnks5ksiOzqvXbfcjw@mail.gmail.com>

On Mon, Dec 07, 2026 at 05:59:01PM +0100, Miguel Ojeda wrote:
> On Mon, Dec 7, 2026 at 10:33 AM Daniel Gomez <da.gomez@kernel.org> wrote:
> >
> > Would you mind picking this up for the next merge window? It has been in
> > next for over a month with just minor conflicts with other trees.
> 
> Perhaps Matthew does (which I think would be ideal), since there is
> still more than a week until the merge window.
> 
> So I will wait and put it on top of everything else I will send if
> Matthew hasn't picked it up.

I looked at this and it just isn't xarray. It is a perfectly fine
textbook implemetnation of a fully locked radix tree, nothing wrong
wiht that. But it doesn't provide any of the special properties or
unique design that motiviated specifically what xarray is. Nor is it
clear it can even go in that direction since it has already made API
choices about how locking works that are perhaps inherently
incompatible with xarray?

I don't think rust should code entirely different implementations of
kernel datastructures and then call them the same name. It's confusing
and stands in the way if someone actually needs real xarray down the
road. eg because they need to interwork with the real actual C xarray
struct as part of a binding.

Jason
