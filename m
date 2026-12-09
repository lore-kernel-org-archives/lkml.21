Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796851654;
	b=Qal0kgIAvuGhRzXELlN4TYB4azToyCeJz1fC2fCRwgZNjd6QKx9RNTvrrxlxZrHv1Ltp
	 PSaKnP0VI7oRoeSyZlzd9d/5xpvF/BIKo6noVK3x4b7ukZcBsV78OGvv9Z0Tjo08uxk+W
	 lthOmBpHFGb7ftMPAUVvRr3Ly91JsuDOoVBdSi68jCby7O3+NVSUhE7Qb753XtLleygUa
	 /eB5l/eQYONFAeC4ZqMEm6BXxGHsVgwns8aSuIb3DmBGK6zYR1TwzubFE7Uvz2oihrAgu
	 QKh3LMEK4AuyWpxIdgKiDfxKOIzf0TM4rlT1vKQRSDciT8TcgJTHuxa8f7S0YNvD9Kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
	b=uTVs3Y5NOXDoI5ntRTzo3Qw1I4teSvC5ABCYKANt0NPYwOj/n5IqQbgFVrF35IEHw4KG
	 snO2x3BFwpOhQmdgvYdMO6K5lWQMOETSQfVnCIprcaBkiFfnu4K69+2snAZKopz3B81Pz
	 UtC1vyhFDfW/rEzF2rCUhRmUaU9DxXT6ElpUoAIWuxnnGx7UxB8jio940RBPYIDL/k76W
	 PQU3Y6u+EonsceRgmpS7gtlSnYe4mwdGghnGlTdmk10x9sMOXmwh5/XKIzz7HS8Ik1Ex5
	 5Kb/2ARDcXgN4+VCo86nQ0H5dfhiur1oul6kNEkkAu10Xn/eUxOAdlapLuZjaMSN3Sg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9334F606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:27:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9334F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=awo68d23
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c5545be0390so207177166b.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:27:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796851652; cv=none;
        d=google.com; s=arc-20260327;
        b=AhopY/jdcgtE3EZzGCw/uWG0i4MHvt8q9JsmjF3NBHBJEb0puICfinDUOyb4E9CP/A
         56C4DtyHTM3ZXbujUuUrfAemJJ9wBHAXoeyKMBCzSnAgTZF16qSsymnIG2uYD1CoIWHI
         5vAV/xKI9m32NS927sYXyxJcrBj9lq5ONMVlVMgTYpxQIFXidjCrg0HTjjEJifauC2YS
         bOh/C4LlDGn2aIcrzjtJ34FxNDHW7rlOiYkfiuiE5jrPtskz93BX3WmymimbAvpUI8Na
         1axi3WR5boWkHb/hgoLAULQ6QD46zwT9LsiExzHdPgb9NmCzrBderAo+qZbo5P1omWej
         ZLLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        fh=aDDdL2dbvUK/DjQYpgC3gWI9o1wSyIdUAMCnN2b0pk4=;
        b=AXHt6e1cy8cwGp9eYS6VFLnukTIkP2guEji754kiK8LxKNLpP869tD4/UGsyvGjT04
         FcgWBKRg+osM8r+hxYmt7bSPQCF9AQaecs7KErktNvVwwCdbP2aZOiZdHt4IqE9O91Ws
         aweyvyMLfwLWGUhsocbx1d7P7Pd7lWYPZ8xU+NWWuFDhoXgc3MfRre7GjKwcwCP1bFl1
         yQl/o5npaPOvNuNxp809FKeFXZ535zWj0MMLH62SdMxt48QVSPFFhwxUiCi0fp3uQpvb
         F59w41lDkcSU2Nra7RWA3CSc63TM8gxebQYxu1u+gWw4oJ9jL3mum0WUtH1UwIGe1kvy
         RgMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796851652; x=1797456452; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=awo68d23DioApyIzeQQKANPAroLQbXfinc0z9Ws5mpQw6aZCYHcaurRu/x37LNRdIz
         0/+ydaRR0amLzgs3c0fe8AT3sp10+1nXTqotbh3Z1GBmVJpcqHCnQkkRHN1uxNflbkUy
         HJGejxYH6C5PB/KuNcRygFXLGCxWF7U2LopQM8VirGOua4yW3H0YPdRsDc9kX920pe7T
         +/VyjCT0JBFJlc0Lh26MS89kYaeljlCJZP0nRERtfb3ddd/gdgETrDRfVLFPyyYOpxdv
         lmaYWYyhLN7Lsr6pEQyKWG8zhvQxY7qFw40hdZJItXYZ+YEX3rtNjo1cqHjjkbUJW85t
         VD2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851652; x=1797456452;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8GKgI5geKtXQGpVUkIK5q/SwRc/UpkXdQc5UreKRbU0=;
        b=v66QBMdOyrA4+KnRU9s6N4DTkshAbPxoBMuTSw5DQJ6ATV7yp/FH97sqbUP2rhU2iA
         XIUdDar0nUEOeLolfQh+JZvuQXb/w51y9ZfZxbpo68AqIGauEYmpDtvA0GZn0quWPgao
         WoNKJb9eqCVSeFinNsQLNNpDgPxlaQrGE78eQNam4i5cb0UWnGbSLJQiNa7OkcWcRxUU
         KaOSItazxGrdeqT1zKMvNnlKtc84FY0LKuEH3LMnv3oWSXUa3JzOXufN3aJhDFgOVoyd
         SgMqC4i4yHhcc9u04Udje3sHz8cJMx5bjCB2WnJPpG6gC3YvWxf5dBlwCd3aQH44Sn8/
         eUuQ==
X-Forwarded-Encrypted: i=1; AL+hErHJuiP51hxhgSI4WF6e6mlNatZ/byKuVRf0w0eU9hBJS2tB7nGJfAkmngy+DNa+ArwslB+R6ze9/YGNXlI=@vger.kernel.org
X-Gm-Message-State: APuU4Z9bhKIS5/QAE+tLOWHM5iaeEU6Jtlg0Jwne97oTPx51UjG+7eLm
	QQkH/en3bo+FOprcyDpF9b2Un34YpgYSPXipZko7y7m9mCTGTD1RUUOhoekQncndJ0igBTsP2Qj
	DRuGrw6C9PFoarKux1j+4R0fQqqdpNfLZnenecqJi
X-Gm-Gg: AZFdTZfkfVlMER98EvvXkds758vTY8FEJiJTtqcbt4q0gocSNQqVHSVwtndossUA2IB
	AdrdCYXj4UYTixOmLxwKgLo1qO+y8rEnwD/ray+p8tRrA/cpD3PONRLplQNWsd1d+vComWu3cVX
	ECWAziMtgmkjNr51V8f50RfQlwyf7ykgyVD7vq1NqZCNkxZ33gL98if/1JBCQ1JDwgS2mpJxhxp
	X640Gok0eu5tJJi6NLfptto938qxF88uGxmJKPJHjKlV08bzcECq2cUD2T1ms+cqzs7o+XatMMM
	Q45CftTk8bJ0O64bAYqVkGZ1CclGBif2dDgFTWSZURxJiWm4knzmSTek8D273jRe7bon9DVEkFq
	BKnDjA5+TQx/E6GYR6bvoYaZ5DltIMuz+TkuhJL64Aia2XOhvCmBYE35Y1WK/MNYTkQbvwR47Eb
	FHSoEPmxr/gR5KIPoghXyr28ucD48Y6g2CmFjt0hqtUh+Ff17it9ZcBbHc+Nqr1/ufvFQW5kZlB
	Hwgm3v7FMEbstm+VpsKT92zOBI/2RqaG0Yx4pV/8F8hjTS999xT
X-Received: by 2002:a17:906:ee8a:b0:c50:95a4:d2d9 with SMTP id
 a640c23a62f3a-c5596706b9bmr321341666b.49.1796851651546; Wed, 09 Dec 2026
 13:27:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209163830.476066-4-jthoughton@google.com>
 <bebae30ad1c86873b94ff81f011ae4da1a01773077e26f3f6c1389be73d16dac@mail.kernel.org>
 <CADrL8HXptMk8uP4CBD2fjOuMXxNxQBx0+9vQ_WuUC1X=UkaAuw@mail.gmail.com> <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
In-Reply-To: <DNGI0HTHQOYH.126408EK6MJP9@gmail.com>
From: James Houghton <jthoughton@google.com>
Date: Wed, 9 Dec 2026 16:26:54 -0500
X-Gm-Features: Aa3M54qiLkTTC_9kb1WwB_oOUDxHOLXcV6ADhg42TOZY_4Qzc67bGggvyeKPowo
Message-ID: <CADrL8HXs11TPmjPMoACAgwJ4x=3fFQF6fxJ7ZZJH5+Hke2jLXg@mail.gmail.com>
Subject: Re: [PATCH v3 3/9] bpf: Fail sleepable user copy helpers when
 current->mm is NULL
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Cc: bot+bpf-ci@kernel.org, akpm@linux-foundation.org, viro@zeniv.linux.org.uk, 
	arnd@arndb.de, seanjc@google.com, pbonzini@redhat.com, jmattson@google.com, 
	axboe@kernel.dk, chleroy@kernel.org, david.laight.linux@gmail.com, 
	david@kernel.org, chris@zankel.net, jcmvbkbc@gmail.com, dinguyen@kernel.org, 
	schuster.simon@siemens-energy.com, dsterba@suse.com, daniel@iogearbox.net, 
	andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, kpsingh@kernel.org, 
	matt@bobrowski.net, peterz@infradead.org, mingo@redhat.com, acme@kernel.org, 
	namhyung@kernel.org, rostedt@goodmis.org, mhiramat@kernel.org, 
	linux-mm@kvack.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org, 
	stable@vger.kernel.org, martin.lau@kernel.org, yonghong.song@linux.dev, 
	mason@kernel.org, ihor.solodrai@linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 9, 2026 at 3:52=E2=80=AFPM Alexei Starovoitov
<alexei.starovoitov@gmail.com> wrote:
>
> On Wed, Dec 09, 2026 at 11:02 AM James Houghton <jthoughton@google.com> w=
rote:
> > Thanks, yeah this is a good catch. I'm not sure if changing the return
> > value in this edge case is a genuine problem, but I'll add `size =3D=3D=
 0`
> > checks (two of them) in v4 anyway, unless someone tells me not to.
>
> Pls stop acting over every bot comment :(
> -EFAULT is fine.

Okay, I'll keep it as it was, thanks Alexei. I figured this Sashiko
feedback was pretty unimportant, heh... I'll try not to be overly
accepting of its suggestions.
