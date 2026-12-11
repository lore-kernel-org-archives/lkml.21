Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796989571;
	b=j9qT9SOIKxtgbBf4GxxyLTC8vQ75/SHc//KOFKwzUKx8QkHQn/IhKh9hofcSGU0Ep5HZ
	 fEmBWZiL/bTn0uvfLmOgXPs3Ne817aAzMqnh80wpiB5XwHZE0W5tTHJdFhIvNGrz7Mi5s
	 gRjSM/YPtU1Ray6Kkuy3Y8SbZmPtZx4qmGze5VkgnG0pxRxQMQswt+ktymmFmRRwiH7r4
	 4TgKV40kMnyqHgBb9smwCiySs0hU91QZZlC77LAN/LWly+nE8GXOts8KR1nL9Oz6RA9JD
	 pqabUTF0TG4NWiy7guWVs6CLEgDT6qx6jUYK89ilzkmShYhYO7qv+8TZx+3C1UaOXpg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989571;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=vkdRi+BIpMqgDNd2OfatmZJmblDmcMlPlQaOzIvS8ps=;
	b=ZocRTyZQmNlPJ6sxrFPVEJAXCjBnwcU99JcU7R7h/MdMMZ8z9Wa1CslZkMsSiktfU5yy
	 M+2AsboetidPvS7zV1Ld3fiPRnK8iffZdhPAvgAQuQ2WJetFzq2eXKLmOPXXcbZobMnlv
	 HhvnXluSPphdr7ks7ZLoOqrYlUBSMc2rWSTQ4sP2MhH2eDqb9jcnw/kNEUI2MmcXNYOIW
	 mFv37vVQYWo0T71DLoY3BdXAxXEGn7uDwySOHoJdHMZszGgm3HLZCkiZmBV/MF+fViahf
	 l9m/laL+0O3HPh7Y/+wQPYowTUpLDZKyVmyeA1SIb9i0482gaWuCG4K3ZIMl7vy1Usg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NN9uI3rU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.51
Received: from mail-yx1-f51.google.com (mail-yx1-f51.google.com [74.125.224.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0FA1606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 11:46:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0FA1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NN9uI3rU
Received: by mail-yx1-f51.google.com with SMTP id 956f58d0204a3-68025ff7ea2so728723d50.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:46:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796989570; cv=none;
        d=google.com; s=arc-20260327;
        b=ksgBS/CGRC8gxNii2G54F4uw6UBQuk+/3qCb9o37dJFrcKDAxiJf4axQyVupRjro3t
         j/Zx0CQXvTEnD5VKggD0dA2yuwF5N1ppnR5vTIvVYSWw53lTjKTAGtFg8rxaAYeiyce1
         Kwr0WSnMKfO+0V1BZu3pdBZ8Ncma950Hag2OTUKu5F0uXIsnGs+AFPzXbEIEK/vNjWXJ
         M4uJuOwDxtK0WWrIvTRG8XGs4FpzvPzVFLPhJN6ndGgn755EYdgQUHTBKScFmDnuIjNk
         z0evZiQ1rWIOBiuZNhdMZbxJeScX5qMy1S01Mu1Kefb4wkwEHmkznP9cnlKhHgO38oLf
         fdxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=vkdRi+BIpMqgDNd2OfatmZJmblDmcMlPlQaOzIvS8ps=;
        fh=NoA+5GT1YBTlIJQIRc0pNkrRVrqJ7GQxCWlYbZNBKbw=;
        b=YaYKiULLq9WiPd9OWuNKGgttWlpLhHOavbfZ6OXBnnQdfL1mli2hHtjhvnRVqrPtN8
         EaXJzf7VMg8J1Jx316HKeSZc+FSkwMCLr7llj0VVlwghW0oZQcVQgKQLvqoJwwlU0ZIn
         PfBUjhxqklEa5ByfleiTIjbGHUi4AOtcbJ5cvPXJIWMuZo5O6t7IQKifxH3/AnxLDuQG
         OaXgUmLVBU+LVCqrS1w8bcjXMAyEUrrr5ahv7Jm0F9Fvy3hdolbEMp0tiWr2+IgoksK5
         eFMYvDjOVExZl+xrt+3OwEswr+7GaisPvvrgyGQEjY5TxVFA0gh6uuIqmAAWdmIjhHLY
         H7ag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796989570; x=1797594370; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vkdRi+BIpMqgDNd2OfatmZJmblDmcMlPlQaOzIvS8ps=;
        b=NN9uI3rU5UqvkKtBAbAVv4subobcLnZb7dvrSKJQGck4YE4opDj/QY/6wPDiUvq70X
         kr3dw4CD5S6T1y1pyGGteImRIS8cyuF4P7uY6tW+MpsrCnJQR7on/LRbuX39UslllsGh
         aIFUUvjSAdHH5WZjE3Aa1dB1Sif+C06l0CVYBg5u7a5HfNYTLcYH/Bsl80GsruzD5Xa5
         8UOgIaqN/D1Aqudlv+Kv/87TF0jIkoGJqSA29GJsnnUlb3P34LPf+FuBd/5zRbbDZM8j
         DBUcoJh6wiEiDJlkLuajaFS2sPJoxpY94BHHaYi/1mUeq9s6fVVaYIi6QXkZkwsxfICn
         rKGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796989570; x=1797594370;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vkdRi+BIpMqgDNd2OfatmZJmblDmcMlPlQaOzIvS8ps=;
        b=zRBCB1ZMWdWYJ/MHLCe9boowzE+VyXodSiAxMbXlU5GrodWU5P+v4oiIDeEa4D3lIf
         L4ByaXrwWjFCWNjJcbM7KhfoWnTwgZ2zDR1HwfjryNB0Lg2Waibg11cHFZc3IdmRbCuC
         LUiOxKmR8o0lSoYz+sFP2AZeoTUYdSrYpgEtv8yv2dxcC2pyHfJRd2urhhMh2Vhi4FXu
         KRVFEbs8ETe2JQSD34BauHEtUTphhGIE/NTkjx97T+CDGWKs7LvLPezObh6XaPmpNtt/
         +iJNHf3EBBnXeqDftrEpCntWpKbMkBZTOR9qdQeJGOvAV+OtFOpsS4KyOPjGtmxGeuCl
         VLSQ==
X-Forwarded-Encrypted: i=1; AL+hErEn7fUcwrPMADsy8NZmZeVwmIFFHdKr6IfKwvK1VW+NA7pE5b32cVfWqQH1eqBbGQ1xRsYIbIT2uJMoDi4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHq9CAplCjOz8M1Nw4aQ3Bd4grRW4T01RsefMI+dgwBLe2LKoes
	9u7J/CH+3XDXcvCHR8dSsABZYJ3u0s9cMHX6A1RynNBO28Fo7QwsOr4hBsJ5U1EoI/5gnJ1n9A/
	QcjZr8ksl4qvLa7rmytIREGmEYjpfj1E=
X-Gm-Gg: AZFdTZfqyhruHyeIe7UTpr2r4mXbdUPLd2a2byMGvSdm2Q+d0vHRgOMzJ707+RWilG1
	U3wrORikQ6fUEdpeWzj9306ZAHKTw/WO2mozXUKsdIuJTefXG1VWi1dMEr5dwgv0XEcDJnSRcXA
	6Gah+FjBjtbGF91LbUFq0IswiJZUYi1VfXxiVlb/t/OzSG/AI7TB1y9baRcMf3KpjzZ3aY1sJr5
	iggaOOtJb2hWakt4gfQ6adnngSnPsTqSfQk558RyeyUI0eL2Uk+5Ws/NF23KZCDzNNw9Z9lyRhP
	b7JN6iIt4ZO5wwXFH+blBgnff9gaZJYkOY7Z0HGVHMBAfDA8qNEAR7cWIJRxLkaLko84sf4T9Kz
	8lT5jPpkQBmiXc/9vdgEOBk+V92b+o0DgVVKuxJJn6Lq17eEuKrFPDrLKY3A+Lsqu4meCzboAdH
	XsRdOmDKK6HwRWlfOsRg1MaxPxNlRX9mV8EWeed1cltjnSpvZa
X-Received: by 2002:a05:690e:4510:20b0:67d:b299:df5e with SMTP id
 956f58d0204a3-6805010a52bmr759921d50.108.1796989569668; Fri, 11 Dec 2026
 03:46:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-slub-calculate-sizes-dead-return-v2-0-cb6b2be5e5db@gmail.com>
 <20261209-slub-calculate-sizes-dead-return-v2-3-cb6b2be5e5db@gmail.com> <axtM4l7aYKZ3sLS5@minisforum>
In-Reply-To: <axtM4l7aYKZ3sLS5@minisforum>
From: Sang-Heon Jeon <ekffu200098@gmail.com>
Date: Fri, 11 Dec 2026 20:45:58 +0900
X-Gm-Features: Aa3M54qn8r6e3atR1MDYx3nHPAYDbj_tosWZaUo1UsR8XqdobNRvAfVu3EEMgtI
Message-ID: <CABFDxMEk_QLmqap-hayFxe8CbYin9kp0Pt1-T7dhnvO2cZS46A@mail.gmail.com>
Subject: Re: [PATCH RESEND v2 3/4] mm/slub: copy only the requested size in kvrealloc()
To: Harry Yoo <harry@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Vlastimil Babka <vbabka@kernel.org>, 
	Christoph Lameter <cl@gentwo.org>, Danilo Krummrich <dakr@kernel.org>, David Rientjes <rientjes@google.com>, 
	Hao Li <hao.li@linux.dev>, "Jose A. Perez de Azpillaga" <azpijr@gmail.com>, linux-kernel@vger.kernel.org, 
	linux-mm@kvack.org, Michal Hocko <mhocko@suse.com>, 
	Roman Gushchin <roman.gushchin@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

2026=EB=85=84 12=EC=9B=94 11=EC=9D=BC (=EA=B8=88) =EC=98=A4=EC=A0=84 10:13,=
 Harry Yoo <harry@kernel.org>=EB=8B=98=EC=9D=B4 =EC=9E=91=EC=84=B1:
>
> On Wed, Dec 09, 2026 at 01:58:10AM +0900, Sang-Heon Jeon wrote:
> > If SLAB_STORE_USER is enabled, the requested size is tracked and
> > kzalloc() zeroes only the requested size.
> >
> > But if kvrealloc() falls back to kvmalloc(), it copies the bytes beyond
> > the requested size up to ksize(p), which might be non-zero even if
> > __GFP_ZERO is set.
> >
> > So factor out realloc_orig_size() from __do_krealloc() and use it in
> > kvrealloc(). Since realloc_orig_size() returns the size of big kmalloc
> > objects, remove the zero handling of orig_size as well.
> >
> > Fixes: 590b9d576cae ("mm: kvmalloc: align kvrealloc() with krealloc()")
> > Suggested-by: Harry Yoo <harry@kernel.org>
> > Signed-off-by: Sang-Heon Jeon <ekffu200098@gmail.com>
> > ---
>
> We should probably pick this up as part of PR for 7.5-rc1.
> (unlike other patches that are less urgent).
>
> Hmm, apparently my suggestion led to quite an intrusive patch to be
> backported :) Sorry.
>
> v1 looks more appropriate for backporting.
>
> I need more thoughts on how to refactor this and improve readability,
> but let's fix the bug first.
>
> I'll review v1 of this and either pick it up or adjust :)

Cool. I'll keep an eye on that thread too.

> Thank you and sorry for the noise!

With your suggestion, we can now see which is better. So I believe it
was quite worthwhile.

As I replied in another thread, I'll continue working on this after
7.5-rc1. Thanks for reviewing :)

> --
> Cheers,
> Harry / Hyeonggon

Best regards,
Sang-Heon Jeon
