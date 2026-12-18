Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628840;
	b=DODu+p9os6kZ+XSjfA7S7S/NEqYg3dW7t3cIka9qStFkS/cdjBuQMg4OHeLNDfuH81/E
	 exuDluVBugwFQhV82F2cD/BqmIA16UlqDe0zG+4APX2yG7qFfNzbejGR+mOf17vsTleJX
	 nEKkLgCAqzymdLhhbY53WYTeu/nJB1SBR7E4oc4Wy92E3jdfnqNCis/byATkF4McdO96j
	 KL0EsTGwMKSVi6Y+y2UkiY1VMxYzdP/FtWMYLRck/47zb2GcHo3JT0YYxd0cWM3J1K0+x
	 QETjB6xxTUK2RWPNgheoV8eF5F1WWWwgwYEc2VWyUf0eldTunnURfHyiHxp0l/qp10A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628840;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
	b=cfkG69A9jKzioE7mUbb59W94cBPD19uuelP6vqO40cvAfg16Hnx2Dk2/Oy9e2dMtSW2t
	 wOHi/G9uNhEKw9RwGbNVpbY4XTWFtC8fWXVDA7Y2sGn9Kjf7LZ6hP6aTy4xxipsmVdUo6
	 rR/AF+A9NU09C/kS8rWm8bNQKcpI+PeZvraM68BPmlCieALtVyRUzcqLlWow+klQQ3N+y
	 eTq9QnhZ+AjWaNbYMuW2GPiymZ63XbGqsebsgHxFTGBigpuzBcgr2/whsNsg/MYjpMS5X
	 TJNuMwg9WYNLO/u++iV8ELu8YK21UgEZxYE6TMsVoYp3qG3akWF3QBLuY3ynnvCl6Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=CwR11HfO;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7902606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 21:20:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7902606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=CwR11HfO
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c559e9bf774so340456466b.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:20:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797628838; x=1798233638; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=CwR11HfOus0hgawlkSe2xfkepG1vZlVfr50iRmCGoiKFyozHpD1JGuH1BJwhOHSRle
         yVspXexxKG3DgFiDUEHb+qrmzTMwaJMHuXiIr43v9NoGFnL0DT+7zxz6+X9rsLXil7o2
         v9eYqydpvmvhJhGINuET44P8jOH8zmDlD85os=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797628838; x=1798233638;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rgQxglEw4ZCRDHCZOQxSwSblOnUQw+orOZRZl837YJ4=;
        b=OGCjMK7cHQsJ5xSfSVHSOWC8lwWetJFKeUgzalYGkQn6Rc97XxiQS2qTTsitIL5fSl
         TGkiB9eSxXHVCsIA1MVVsXjdQe7UPo8/X71vJD0lasDy/vmAPePt1Di4z9ReQ/4wUcP7
         sBanbfH2HhCuSzoaS+gHwjl2+bkY3rwHz9NC2B5pX//TtDKTmyyX9Tfeqfn0isj3ivHQ
         shmNY4sB2fcguGDdaWBxXcAEeiahcGcHWOGXhhtUNVy2AF9HZOFZtlD+zEVvLwfAvMUY
         XXiIlwDi4qmjK2qgq84QtGZPmfy7447MkCruivpacm2GSiHCfvPHK283bDQIsfLF54aL
         MT9g==
X-Forwarded-Encrypted: i=1; AL+hErFSQiF/4fwFYZpi8QNCXRZiFdRqftYx20XVgtTMOfxr4QSueMP3vSMktZlG/iQ6JpyyH/BvDCYNwFoPX70=@vger.kernel.org
X-Gm-Message-State: AB4q+uHhnuiz+WzzKyBDSmPJ90jMnIpsYGHRreWpVeL20e83QSVD9iNL
	kA3ctKSdifrRpSCqFB+0uCIprAlsvfD1C55/VhWxm5EDtbwJT9wqmpxLkfs17TBgePa47Tj7o//
	+plVXTw4=
X-Gm-Gg: AZFdTZcRt00f7zoadBNrNbNEVYXXu9/jAwazdS2S2d/EzhIwZk9RepW+EJEjBU8iVIb
	Bhb0VwWFySrYfIwy/F6ybjqC0wySMW3zWilNVgchDcsuKTc79aTNMKM7diCKLA7ViW2u6/tDY0B
	mE6XmpQKlHxVpV4FNkFbcNdaCsOxCOCp8gHozOpUPnUqd4QlWBwj+fJpeN27QUoB2EEJu6CI/0i
	f69S5GdSxwUIzH/F8iRaaHfr9MeuzcIioB7VueRjXi2Lq87XVPOdyIKonY+HNP3/SOJxfxCyt1H
	2wT7ltRuBemF8pxXvVcUpXjjUYBI0saMrZ2kdloR3qAxNxNl3oZhuOk1FLH1Pc1kEsIvvjMIO/k
	WnnMb+vXd92/wEkmYHto8AObJi7ZjFnUd1co4KD0qTOs+94YDFY8IOZrbF+uiQkChMCeH4nGDqg
	b+HgUJPNYslX+skoEOH5beX2eZTlkxU8nPZ89FEcGaRGWlVCsR2isuM7FpM3A3ox2RD5RbokZWK
	28W0px/OAvEYAU78FQhFzWjtW5EkPQ9p7xRu49sgTZBwoDjVy5K4fb7FzqBEOcCUfpQBxJjUOTT
	Tf0ut2/vfxptFAfJon8PhHB1tenKUnjhX+cPTIpZinK29/n+SVdtVf1ymjwKKXNc4jFscN4CN/d
	PU+mfZR+y/pClkmiMYjg37fow0kxVzKcGo/X7mfIhWq9v6g==
X-Received: by 2002:a17:906:794e:b0:c56:c702:9c1e with SMTP id a640c23a62f3a-c56c7035d01mr230072866b.4.1797628838064;
        Fri, 18 Dec 2026 13:20:38 -0800 (PST)
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com. [209.85.208.49])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5889cff0d2sm60297066b.41.2026.12.18.13.20.37
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 13:20:37 -0800 (PST)
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6baa6f27904so3061956a12.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:20:37 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGjKxBapy5gWb0SAsPCWIcbe35bDGtcXonHposedLhehN83MYXVs9hES0eBOdYEqTd1j0gzCPaDpO3Lfvg=@vger.kernel.org
X-Received: by 2002:a17:906:99d2:b0:c52:701c:eab3 with SMTP id
 a640c23a62f3a-c56a3781140mr474633766b.43.1797628340420; Fri, 18 Dec 2026
 13:12:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261218-work-pipe-mutex-legible-spinlock-v1-0-363587629cf2@kernel.org>
 <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
In-Reply-To: <20261218-work-pipe-mutex-legible-spinlock-v1-38-363587629cf2@kernel.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 18 Dec 2026 13:12:04 -0800
X-Gmail-Original-Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
X-Gm-Features: Aa3M54o95HNiAYG1zexdfcRGdsuHP8w27qUlDj0SQ9b4LELZMjN_mhH_6d3haMs
Message-ID: <CAHk-=wjMxktsdQ=_9e2pT4V814rPpK4eM6Y4s-SznC5qgBFCyQ@mail.gmail.com>
Subject: Re: [PATCH RFC 38/83] splice: don't hold the pipe lock across ->write_iter()
To: Christian Brauner <brauner@kernel.org>
Cc: linux-fsdevel@vger.kernel.org, Jeff Layton <jlayton@kernel.org>, 
	Chris Mason <mason@kernel.org>, Josef Bacik <josef@toxicpanda.com>, 
	David Hildenbrand <david@kernel.org>, linux-rdma@vger.kernel.org, linux-s390@vger.kernel.org, 
	netdev@vger.kernel.org, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	virtualization@lists.linux.dev, linux-unionfs@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	bpf@vger.kernel.org, linux-mm@kvack.org, Jens Axboe <axboe@kernel.dk>, 
	syzbot+002fb7b2d0bc53bf7e75@syzkaller.appspotmail.com
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 11:22, Christian Brauner <brauner@kernel.org> wrote:
>
> +static inline unsigned int pipe_end(const struct pipe_inode_info *pipe,
> +                                   unsigned int end)
> +{
> +       /*
> +        * READ_ONCE() as a watch queue adds to its pipe without the pipe lock.
> +        */
> +       unsigned int head = READ_ONCE(pipe->head), tail = pipe->tail;

This reads really oddly to me.

If you need to read the pipe head once, then read the pipe tail too,
and use the

        union pipe_index idx = { .head_tail = READ_ONCE(pipe->head_tail) };

pattern and get that head and tail atomically like they are designed to be.

                Linus
