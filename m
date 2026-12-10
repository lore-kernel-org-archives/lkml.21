Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796904029;
	b=wUtJrpSuCIdrnSgQDHKmIUHLRmBVy7XdOhyXCStEWMH/YrkL2LagCzlMDTGyvoGIQAf6
	 vLkzSyhVORVJhy9TDITVrh9EhLCcFyppeqQ8amxkljUaxXtq6K4ziRplXs6QUgMmQ3cvZ
	 +tAYwjlt1nBLzLo2ONE8oErKBZJeQlNciXC5tic/KIsaB1Ryf+qh+erW6wWwjhQxJPKJE
	 oAYa0IWO/UVc8G1SCdDefgRGHf+YqksOMg9/IG4PzLx6Rlq8vE2oPQDjnCMjnro2nDdwn
	 8pLN8AqTs0IWulTbNRSlpCI/lSU6y9KdpIiQBFNxYJblRO+cVEQGUr6c93wTXaD3y4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796904029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
	b=CsgIXiNs/GOIg5UUo6NKarvKaaiTCcgr7eWy7OMvBonHnov110yKrtQFOJ9xYSu3C1GC
	 WV7ymtSE+YFl/rlydH7P5H+GYgEGK5HWVe0WXT3aTNjSJs/qWYlckMP3d/OqzT0EW2O5u
	 dWiLnHkTV2GlwznR014YWwfEsMXcQRf8Du+EmKkfhYRpaoj2YQroyEh0Kq8nfE53cPaQ7
	 Dl2YZeZBHQg/9qJlBBeV5Xfl9BBMawDbqPK5JwmYpn/mLu10gQuf801p5C4vxfQnpCSNm
	 2CTNIgvgxVOs5us/gheVMe7ShHG8+2H4nD9C4eKDbXQcOYpxu/fc0AD1GUCNxvOJV/Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=scylladb.com;
	spf=pass smtp.mailfrom=scylladb.com;
	dkim=pass header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=bViFMNuU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.173
Received: from mail-vk1-f173.google.com (mail-vk1-f173.google.com [209.85.221.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1466606A327
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 12:00:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1466606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=scylladb.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=scylladb.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=scylladb.com header.i=@scylladb.com header.a=rsa-sha256 header.s=google header.b=bViFMNuU
Received: by mail-vk1-f173.google.com with SMTP id 71dfb90a1353d-5f02470d653so149683e0c.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 04:00:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796904027; cv=none;
        d=google.com; s=arc-20260327;
        b=GelNChtAMHNjFXB5D+bDrq0YA89b/Ypxxx5X/+w5msL517kfNPisfS4C22d5/3ukOP
         5KqGJOB2RBDoMxzBz4kb3NjNpvExtZcW0iOy6ibSOTRb69ICEvrEzJD+pMleqaRPAgHN
         dUMmy8TF8UWOzbKr2lqAznwo3/wZwNFCrNR+P0P4wmwBgZW+NAbL4x0RO6hD9Db9Gh+k
         D2xp8VwldN8kZTn2nLiv+Q3ag3d+qP+ge4lXkxjAY6RKwfE4Hrq7SG0esy5QItNur8BQ
         hfDzrOpMohlTLnrHmaBfWDYZADugVmLfRG74hGlmDmQLYz68si0KCH183SADZeKvWaki
         sI7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
        fh=nLbjzgn5kk/tGR3sEX+t0GIHc7ZeaGHeJgK47/mocFE=;
        b=As31fks+WKp5SMQj9T+8DPH+6t4BRZcKEoo7jUPOQg+F+RgpN/+jgMm/gauAnA8XC8
         AWuYF5Y1YJ5nsO2aWf7Vh965HeSuX37F07d27ML+8ThL6CLLElvnGxEmJa86zkY1ZBuO
         A7Ps8OjcXXWET3HrBF62F9IcvTjFDSMbdGABJ8liK0nBWx2vFSZHiiT6YDboo8AvfVeo
         HgsWm0ohKnFVzU47IOXX5l/7Dq15m9lY4h9iCY9QB3w3mI6AWtDXm45DhhYqTsp7t4aV
         w79HESQmMIqqnfsShh4NPnWTUo+DGIiaO+/SLKrhelf3jDkZDr9e47LGAf27HcrDgGM1
         N+iw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=scylladb.com; s=google; t=1796904027; x=1797508827; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
        b=bViFMNuUwlbsl6hGYhpMWlbV40h6cDiB/ciasIUnXsYPO1AtOaZeMCEqgxjnTH5c84
         NIiQLma0y3LZD+FuH7J/R85idcmAClYB+RlY8gtmTsxvEmMO6f0FS2KjEQnc1fqnf65M
         uF/Y6h6hNEgV/HtlANPyzuJ1/pRvwoEds7KPBOM13B0ioio4kEcipEOneZPTaL7ckY3z
         +XOd9W2T9PmPLGnMahc6FviMEnjOOrYlKIaIn/6EV8Ktzp17XB3LY7gAqTqD4nA2tziI
         OMSlKoz15sejbf2vNca3h5dICiVkqyc0FVlFLykoQHv0iLarqncvGAdcVfekCzczeOG7
         chnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796904027; x=1797508827;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mQJ3slmuPnJvVQY6ABO6HgopDDKdRxb8KesBJzdPO6M=;
        b=10iiJ9V2yXwehhzBahVE8uxQQ4pb+4SE2sPz0orEO9lPMwZHAqwAemzmuazlElKt7N
         EsjSdb+ABdFGbUxKl8JBsQ3Ww01ozWW3RLsHX4V66eZ7rL95DG22AU2WvKo8zbnyfdc4
         7fLeU8BR2D+R0zVT/PNIYBMIUhQRvQONp0x2FVEqbtft5PmWnXbdpDsyV9CotkciywWd
         7WximafRZZN2/10wm0iGycOQTEGCBJG8U2nRcoHJWxIMrQSm4xuvvWxr9Cpcyrz0jfXO
         qTPXFoSvW3V9qg7AfbtImKIQbD8KJfPFlst0CYfpZdRNGkbmeAdCuFmKNZPVY2sE6N4G
         s5tA==
X-Forwarded-Encrypted: i=1; AL+hErGRkLcP/rl5oyH8IKn9+0pTyAjDqOkMrxiHr8cy7wcw4A6tt7q/mGuN84EazdXF6m4qbvaDHkkZ5Mk7/ms=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUk1sTnDuN1toJAsJwnUQT2SJXii7vIHVq6smrQeyWZx+zFJPc
	jsTKnBZ0NFL1M0dduErze0nr9xz1nKc3QUEEOafFF1r1O7oYBwG3Tila6ZEpWAVbXxx+vku04rS
	ZaFbqC3wdHCIosg3W+JDmDF41/+dZjZs4F7rXs4e4AQ==
X-Gm-Gg: AZFdTZdXEYgfgv0i9pEpPAPQKOLlfB7iyNhqQbyuhjyNKnQ+ECQ2GlSE4AU0D6vn8S8
	R6anlt0USySLr7GSS3qz1C+cI+XN5VJuRMd1OBQyHs9Le4SYpiT38zkAdXvh03MrANHbA3El73z
	pI9iunzgmpUURcrz5+/eoiri1zshaRqAza0IVzsekAmr7ljDqxQP5dEDQBYrtAud9YS/1ehCB0W
	0UuFQDLN6BHXFKk+JQ3f1Wcu93QQxELPu22J+t6b7MMhUEu/0Wu/EyiEZGD4AIDaT53EJPYbVN3
	hPP7A2mSc2nqfUrI5w8MLEqA5np4ZIS7Oox9JuPYUzQCNSiYM+7eIxHofzFdsrJEgte8kKG7jcC
	cSmcVpMTmJb4qKx0AqpOckHQexmrh0r36o9yjjPRXsfuoL2WMUSrLsLl81CrfIZtTKegMV5+c7n
	otz1wo1Ql4L9qGU39sGFPuEU4UzkzfoaI=
X-Received: by 2002:a05:6122:310c:b0:5ea:dbae:3cb1 with SMTP id
 71dfb90a1353d-5f053337368mr2716409e0c.19.1796904027606; Thu, 10 Dec 2026
 04:00:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-kho-runtime-disable-v3-0-8ea70b1b94a6@scylladb.com> <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
In-Reply-To: <157a85c7-0742-4ac8-94aa-4d2ce64f4db1@kernel.org>
From: Avi Kivity <avi@scylladb.com>
Date: Thu, 10 Dec 2026 14:00:15 +0200
X-Gm-Features: Aa3M54rT6CpOAfoDia5N-ifbC0tYgHowmFBV9-fGpX0NnvMNJvF_0Ng-d_fRcME
Message-ID: <CAF950WJ0BtwTFJxqKpz04Y+TxNGp8SormHiHzitntjN7TNfP5w@mail.gmail.com>
Subject: Re: [PATCH v3 0/2] kho: allow disabling at runtime
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: linux-mm@kvack.org, kexec@lists.infradead.org, 
	Alexander Graf <graf@amazon.com>, Pratyush Yadav <pratyush@kernel.org>, 
	Pasha Tatashin <pasha.tatashin@soleen.com>, Mike Rapoport <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Johannes Weiner <hannes@cmpxchg.org>, Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Zi Yan <ziy@nvidia.com>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Pasha Tatashin <tatashin@kernel.org>, 
	Oscar Salvador <osalvador@suse.de>, linux-cxl@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 1:35=E2=80=AFPM David Hildenbrand (Arm)
<david@kernel.org> wrote:
>
> On 12/10/26 11:33, Avi Kivity wrote:
> > KHO requires a bunch of memory to be migrateable. This conflicts with
> > applications that preallocate and mlock the majority of system memory;
> > they may start, but any reserve they leave for the kernel will be
> > shared with this reserved movable memory, and OOM will not be far away.
> >
> > Since distributions are moving to default KHO to enabled, add a way
> > to back off without resorting to a lengthy system restart.
>
> Find a simple way that does not require any core-mm changes.
>
> Like using a cmdline parameter. I know it's nasty, but so is having kho a=
s
> default in distributions.

A command line parameter exists, I'm trying to avoid the associated reboot.


>
> We won't hack around kho problems in core-mm.

I'm trying to have initialization return a handle so teardown can just undo=
 it.

>
> --
> Cheers,
>
> David
