Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796828958;
	b=wKrT0m3Bqrx4yyjd6sIlIWd/XCIfNN8Q/nbZHQmcc0KOZV2Alrg5W0C+mvb/6OlRx+1E
	 wdrpvyfnylZESLSD5KQ6tOozsGAIaxJQvsJ3gLeu1dU/pu7GXt7tyB+lpKxpdc3ki05k2
	 Kk/BBV2cRGYqINfnFmWvp043i2kq0MAF1SVIPBj2RljdldTR3nsTns12kP5+47MSPodPP
	 kxHTeN7ptZgir70yZ33UKQjjHLP3wA8qP+xeFVA2Ez6LcaeHJyfsrB1vhKIYNbRoRYS/f
	 5m3bPyWtmtdq1XgxDUgasRmlMavXrN/GojDFM7eUnDTz2MWxHuOx6x2hHs/lKtMJ/kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8AiafsY1xuKGwsD8cjiMxBEzn6f5HHxvbKPE0WTdHyk=;
	b=qzuWbA/lMCPLQa5qx4gOdc13jsVSV1xTaAu0S4q6pWzAh2QyWxqp9MDYzS+DqL3JMFEI
	 dcsjjVLo9QqAKk1kAcYO1OCPi/xmGQPbaFPn5t9GL1pbUpa4xKVg25KXSq5/dr7sLfCom
	 3azXgdQ6TBquR3Rxq6W6VIBMjR1smP/Rf9kJ9DfRD5DR8HX8g4INaR1JWL4oxdMZcO5Fo
	 s2l3sIzexL0CnuWDpBZSYcfISF3tm7oTFh8Wq0dMI3NotfuVjTHkCJcwzN3VexmeDVPM6
	 Lt6lMPlQFzkV/JNM0UEafKRG02AUsUF3zdKP9sslMTZu9Zaq1/acJRyqLK3ZnfYpizg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=boyQwTqX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECBC4606A6A0
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 15:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECBC4606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=boyQwTqX
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a2d841d2so1046128e87.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 07:09:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796828956; cv=none;
        d=google.com; s=arc-20260327;
        b=PCHf5kKA7yWvlZQclMDyYR/t20Tnmzu/xyrTkbjol7W9/CC7iBJCcyV5G+fuY8FLFt
         RN1mwd2XTgnjzERGRuDifOmaDiThZOWhbOZvbwcWPilbBOAwRwR36XqK+v+WjE9gf+fI
         qvst5ctIGOwle95AxRURH6L6hSlazlLtawj/O8uFMgIWiRzM4N8SuOvDdkolWoECqadD
         ZfNj0Wq4cX0HPJMHbnKLG6kyNuDzVb6T66NZm0SkwvlkK4UyFfmm3pOYOGcsMtzkOcsy
         3xlcCWUpseX5NHOrvcjZxxb7cqZHppvhHhpr4uAEQ+C4k/9sWFxT7RYkoiHLOwZ8nRiM
         vWJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8AiafsY1xuKGwsD8cjiMxBEzn6f5HHxvbKPE0WTdHyk=;
        fh=Hr4kQctfhWjEA+FOUIEINg1x2+b1dGqmzg/yOVlPovQ=;
        b=eo5F7HYkEn2cqVv/InYiEIBYjujV3vjBrywU1yHaCYVE3fgaQEWsB13op9WNgI8KKM
         guNfQyI5X/zvTDQH6gLMhklG5hCgE5b8Nntg8IqBPb5DHAHuUwdCFOGFlqDnGBPkdNBb
         L1DYgtzV0GzLfmnaHoq/ptbB+9drZ21YkBnl47IqP0cJPsU9+ITnFmcAtDlWGoJ2KAwR
         xlEKJKq0hi6WXa+RC13KaU2msthswkMmD2PJHRPMsaAHDvnAHjHdFXhw/YBvhjlYv8I2
         WpSsnrXkqjB1GlH8dp03jKRtYM6FNDTyB2dpg7AEWADOME2cd8CWgnoUz6Ueett+8+73
         /SBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796828956; x=1797433756; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8AiafsY1xuKGwsD8cjiMxBEzn6f5HHxvbKPE0WTdHyk=;
        b=boyQwTqXLMgY7JY0XWqZmFuPcUWB6YTdtvcliCX+TrgXgPJvq48mBFjka5WNFaE6b0
         TneFmp/2fP4DyqCP/rtYn4UiLmTR6nylPvUiLEAinUk6kTl/ckuP7FbC/cdXEonEGh5M
         fIcvHmaAk/hpcCeHkiWEXnK3jx2C8+YPJSF3b29bZ479aESVgAE0CKnsA9kxe1uqMmeo
         k5WUr+mSp9JRt60HzAH53vfL0zikZ33AKBWCYE4nIfFbTkX3fn9rzCHMpRWlVEvxF11u
         ChBLAg1jM6WH1UR0zl/ZEZsq2W6OOeAVrVYV14PLOjxKAXsl6726K6xVFdQsH6Ig+M34
         M1wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828956; x=1797433756;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8AiafsY1xuKGwsD8cjiMxBEzn6f5HHxvbKPE0WTdHyk=;
        b=Umi9yN1wVhiyKth52VH4vdngVeZMizjPejXuPt+45QfSMvR2c2eEdRYWdng6lyqf/7
         NbyzyprA2W04Nnwykf4yyFz+dFam1qUEMGV6B6z7XIS1l8iyQllUpmPnZ8GCqwV/5A98
         fxREctlKC5Gi+yx+eEJ6E/q7RweNTPx0wEm0ag3kBcwO5BMPLycwulAoo1Ks2+qhH7oL
         HbSLaP4H/W/JkxJY5q+lHjmhvdDHBpxOyWJCFKJeW+jeLQmggVOcv159fR9iptj7N00V
         WYJ/ooKEZt6EAsTl0MKtzL/3Ctt7VpRoEojmcUDOcsZdlV2kdK+4NDNW3xDyMmjv9V++
         EROg==
X-Forwarded-Encrypted: i=1; AL+hErEvzYAQs2RDGeZ8Wa9FZVNTZfcM51NnR6hmX4xuQckGZvcLlhR/vFIeriC9aZsvMr73/DJmU2Zk/h1GE2Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHB7YEtXD+xZT1hvy+XjXMp+HFgNHstCMSKHE49nkEiluVeKcSa
	YUpYqchj4lgJv85az8oatzkjVM1hgGcWBNLyfmBc+GCPK4weqSDCucyVnsMenVjm/kEjHal4Pxq
	mWwTJPg/gy7iZycLGEu4i9jeZ71lI77XO39SKwUXL
X-Gm-Gg: AZFdTZeld+fJM+pguruYZnVL0gUP0jTE+umw2enznVIr9QuW7ZaxXfl6UxvQnceoPsp
	2TKyu1SNWRQPhSlxXXEpUdoU8F2voX3t29SQx3dnIcTWd8tAflUmQt6POHI/SyLWJ3UhlLrN3bi
	88e8cZfe/ZzqVj8hI33SfCwjh4VuPgg4HnIXMhYEuUguQfdmxoT15auNsaZNzojhPZGUURfsHD5
	+BOUc798/ZWyOnvFgz53dI4UihX54Prrlg4+FiSNENJAMsIDTYGB+c6uWSt58SYO1a2q20wo8et
	suoNf2GKjxZcvRvgpC7rbEyXSG7OKR6+eFvejrGj44Fz1wgwJa+N8qliHpuKGCsp6BWjzeSzMYs
	lr19VRmRy22gAyAnMzEfyxI/8dOTRejxtNnoJjr1+6BIUP5m2y40DN5tjrsluhvF1Jr/bxuoXA/
	eR/H1nPZDSKOnIW2omCf0QdKAB4F4iQ4zd5rjorw6spl5yu90jO5uqoWvJlU1bpF21TvU=
X-Received: by 2002:a05:6512:12d1:b0:5c3:8fd0:4b09 with SMTP id
 2adb3069b0e04-5c3b4b31ca3mr903084e87.17.1796828955627; Wed, 09 Dec 2026
 07:09:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261124033740.833270-1-nilayvaish@google.com> <74B03DB4-CE55-410E-8E18-E6B8A02FFC26@linux.dev>
In-Reply-To: <74B03DB4-CE55-410E-8E18-E6B8A02FFC26@linux.dev>
From: Nilay Vaish <nilayvaish@google.com>
Date: Wed, 9 Dec 2026 07:08:39 -0800
X-Gm-Features: Aa3M54qh9lBBcXzUxkYgkrG40tn6np09trao4Ht3PGvKtjBZ5CBjy4DaMPf9AqY
Message-ID: <CAJm2bjoucNhUhCG+PYWmkkORcQ_x6RaYBQbQxCrRt83z_6z3yQ@mail.gmail.com>
Subject: Re: [PATCH] watch_queue: use page_private() accessors
To: brauner@kernel.org, dhowells@redhat.com
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Bradley Morgan <bradley.morgan@linux.dev>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Pinging @brauner and @dhowells.


On Mon, Nov 23, 2026 at 11:45=E2=80=AFPM Bradley Morgan
<bradley.morgan@linux.dev> wrote:
>
> On 24 November 2026 03:37:40 GMT, Nilay Vaish <nilayvaish@google.com>
> wrote:
> >watch_queue records the number of the first note of each buffer page in
> >page->private, reading and writing the field directly.
> >
> >struct page is being shrunk as part of the memdesc work, and its private
> >field is one of those that will move. Direct users have to go through
> >the accessors before that can happen.
> >
> >Use page_private() and set_page_private() instead, like the rest of the
> >kernel, so that the code no longer depends on where struct page keeps
> >the field.
> >
> >No functional change.
>
> Cool!
>
> I like this, makes sense.
>
>
> Reviewed-by: Bradley Morgan <bradley.morgan@linux.dev>
>
>
> >
> >Signed-off-by: Nilay Vaish <nilayvaish@google.com>
> >---
> >
> >Notes:
> >    This patch was written with the help of an AI coding assistant (Gemi=
ni).
> >
> >    Based on next-20261123.
> >
> > kernel/watch_queue.c | 4 ++--
> > 1 file changed, 2 insertions(+), 2 deletions(-)
> >
> >diff --git a/kernel/watch_queue.c b/kernel/watch_queue.c
> >index e2bdd5fb0db1..eeb7fb9bc0fd 100644
> >--- a/kernel/watch_queue.c
> >+++ b/kernel/watch_queue.c
> >@@ -71,7 +71,7 @@ static void watch_queue_pipe_buf_release(struct pipe_i=
node_info *pipe,
> >       bit /=3D WATCH_QUEUE_NOTE_SIZE;
> >
> >       page =3D buf->page;
> >-      bit +=3D page->private;
> >+      bit +=3D page_private(page);
> >
> >       set_bit(bit, wqueue->notes_bitmap);
> >       generic_pipe_buf_release(pipe, buf);
> >@@ -284,7 +284,7 @@ long watch_queue_set_size(struct pipe_inode_info *pi=
pe, unsigned int nr_notes)
> >               pages[i] =3D alloc_page(GFP_KERNEL);
> >               if (!pages[i])
> >                       goto error_p;
> >-              pages[i]->private =3D i * WATCH_QUEUE_NOTES_PER_PAGE;
> >+              set_page_private(pages[i], i * WATCH_QUEUE_NOTES_PER_PAGE=
);
> >       }
> >
> >       bitmap =3D bitmap_alloc(nr_notes, GFP_KERNEL);
> >
> >base-commit: 3191063649dbf7c0d0b768e1f3655e4c5fc6edb5
> >prerequisite-patch-id: d52d42a2ec9ddc2b12b3412ec0d07254b417e60f
> >prerequisite-patch-id: d8338f943ba7ae297eefbb26dabc3bcfe7994461
> >prerequisite-patch-id: 3d99b53c242296b89d7f7b41f1995188f5a02369
> >
>
> --- Thanks!
