Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798889589;
	b=3a/rKqJS0xIxtj9YyY00KaF9QHIkqOX4CWAyrUBr9lvlezBfKovIYbXcOBxh7WxBxCFZ
	 nhJzWsXCQ2WMr89uG5NRq7CHuC/lg2DrO5MLgtwfB+LAtRZw/jOdl7OBkudBQQEdW4nXF
	 8UlOB5Mycp4BWm9JLssaOxITOFZXVcN8SCUrdP55vrzDS7mkPVIWakDdV+F0BKxzV185I
	 jw9XgB+S6llLb8rUOQJTioEe51cYFNHgtrap7JBktC8+UVvj0PK0jT/tzCzlE7mMMSAZN
	 AhtlCHaXRgrWUB09RlCWZlNt0KpLn1/WPVhyxE05A9vOuaFqdi7k9+pSUjls7hkMnJg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798889589;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=X5JqAEHhlVDjqlVfpNJaTlYrs/uU1mwVT627w1uYEgM=;
	b=E5D60xDqzEDIBNcJDP+MEQ5ZXcqAy4Xw3dyTbq6taOZEj3RKb946tcHLATNBwrirQdN2
	 f/+MyX/AqQ1ffpzn15VCte2BF/MV5qPdYmaRs0NgIimNAu6cmWznPJikFlpW0Afs/jUGT
	 FmckYXXJOB7m1RR2iRsAfwM7+BDuShXN+ssyBLlzxWksBG6o5s0WReyAa9Q4vjKcQ34dS
	 JAspGugdfli9G/7uRAFrObKDT4OLw60OSa1Q7FavG7EqJqLFauXlDpN3Dg4yhvX0fZeMl
	 z//+A/cbnqmcNakBPmEMO+MVxUZt9DdbCZAdpS1lWedK36Zihvx8M/DBygI/p89VQrw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TEyTQGLX;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TonmESXm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDDC606A686
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 11:33:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FDDC606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TEyTQGLX;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=TonmESXm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798889588;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=X5JqAEHhlVDjqlVfpNJaTlYrs/uU1mwVT627w1uYEgM=;
	b=TEyTQGLXNg77dfsBFkE7m3AgBjysx0QNA1t4/7osplS38/n4HYaO+BARllWJxG2wKy2WgL
	gnEPRZInuTSHQ7pAaw4JhXyDlxlGPxIClOhod6LGvEevyYraa8Q7XsGLBj2HnvQaKtOzbN
	Q3FBq8TkCYzKbiDiCK2rxWylRloHPu8=
Received: from mail-lf1-f70.google.com (mail-lf1-f70.google.com
 [209.85.167.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-371-kSVMm3CONrq6jMPmzEwzxw-1; Sat, 2 Jan 2027 11:33:06 +0000
X-MC-Unique: kSVMm3CONrq6jMPmzEwzxw-1
X-Mimecast-MFC-AGG-ID: kSVMm3CONrq6jMPmzEwzxw_1798889585
Received: by mail-lf1-f70.google.com with SMTP id 2adb3069b0e04-5c585381dc4so2817107e87.3
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 03:33:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798889584; cv=none;
        d=google.com; s=arc-20260327;
        b=maHnfvjU+KlgMJbZDt1ResVcSgeoR5CxGnYS9Dhv3mMrYgT9tUYzVxiNgq2EIQoflm
         Q+NLOQdZ1DTQBM4j0wheJKjoLRpvakScVp5ALExBf0jokiHoO7cKx418GvSEPLaEKMpq
         ShV+G4Z63L86wn4i7hzXTLVYBnhkuKs7i+Rtx/hFGU4Vt8yTOsw7R3fvW+ondO8JVV9Z
         bbVIm0Sv/vhPzujKy2UjvTHB0pwHzgSOuBeCFHwvTKT6zw2A7YEyeMb9zST2JytiiFWK
         o3RN9JC/9kcoGFY7XHDii9WLC68dC63SpTa6SoMjXAGCOe2LJi4Yk405He3/iEUFV5KX
         QQUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=X5JqAEHhlVDjqlVfpNJaTlYrs/uU1mwVT627w1uYEgM=;
        fh=IcybvOqnpv+VbQpKEhGPNWFVxLnyqLyxq2ZuMiviqc8=;
        b=kiKATC4iKU3q3mQt9Hs4qp6ZlNwA/91zmfOOcH85L74YrhkPNNyolu+2/1zDcpZy/A
         NX6iE+mJeQl04U50Lsmf6aMD8NP9sU8e/8MbV+vTKysK9FejP0V97TAPUmHj6vCvVIyn
         3PPdVj2CVOjrkQQCDPbnISih8HVrM1QPkIdqHUPg/wWZLiw7wqafgb3iQhp5SJA6CTIc
         JVegF7/QZFucWQRP1P0wJxld125McTSEOa0UC9EVthuK9WhpTmPKxGDO9UBaJI38StGH
         x6rFXUffC7GdIIrmvwKpHZeCby73fNbRAJ8o4djUBwTj4kZi2r08jUn3uB2xNhuvVAf5
         CnTw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798889584; x=1799494384; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X5JqAEHhlVDjqlVfpNJaTlYrs/uU1mwVT627w1uYEgM=;
        b=TonmESXmtENncvRzvGyZ7OsMG2R56EWEjYVB/Cj8XC9JuYkw2Ubx99myy/iopuyGxL
         V+9XF26xN2DGbQns0L4K7fI4eYDADVK6v0bDmqSONBEvlD8hCkiRTnF9hBKEGIXaTKi0
         RbigDnHhXe3wTwjqrE5PcX5T8bQus5SsioVSAJo09jDsydUINSb/+mU4RTOSGTLdic02
         I+/pcYN0vWx9xguREB6BU0dW4poENGOy4QOQnig2eQmXPb6eqz/wIODhVtXXeB+yNKZ6
         N+abtwzfCoXYWg085JUqqib6QRm2trIdjcCDw67N43dUVNrHxXj6lnb8Go2eES59Fs0f
         h0uQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798889584; x=1799494384;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=X5JqAEHhlVDjqlVfpNJaTlYrs/uU1mwVT627w1uYEgM=;
        b=sVBKn7NJHocSR3dXyMVO79Tl9BsxuaWQ+fEdyYeucYjpY/qnUy4I1s915T98EAB2bF
         gAdCxBRdE0frKC2uBzUwKe4zYdtPqRxvi5EeNX+W2CUq0/kJg6GG6aX6aPoHllIVfl7f
         AUCmNd2CI/vKEMeJugLy4tiz21O6N/0UTOAWhSXmhCmVNAw3LIuaKHJ2npDnGvVCTu4y
         nwB4Mps/nXB05vDzAopV2L1UmZPMZyAfmr5s1TXhIENZdSwkBloVct0R0d26ZrH6RGdP
         EcCBPpqc57oMjs4eZqo91+gzIeGibARGmXipqH1SMXyUYy0PAXq9H7AG9KCMXqpN/mwA
         6gSw==
X-Forwarded-Encrypted: i=1; AL+hErHf/2h3cFJvekr3TfRaFq2tgKOeeBaeNgXoQ44VZ6736h3iv8T0dNdkSP4wBVwiihAgPXDmEFtTdMaFZmw=@vger.kernel.org
X-Gm-Message-State: AB4q+uHX2U9f3a8LGI2EhoE7GWSzJJCgU/YicdNojLg8QbLVmxB+DfdZ
	Zyw73QKZwI8P1yJ3k+OfJBWA82I02YYcq/H4g8VAeECnPnPB3rNhnO3RGhvs3HrrYeQD3/vmphz
	NPqBj6g/mrfug8PK+A/m54XtWsqW66O/JMubLXFRNkPB2u8rqknvcGaSF/BI9tsU1FNl5AShTQg
	D37socXeGHjRXOl8Kk5ccnqb/4sSOSkazJKjifZQZV
X-Gm-Gg: AZFdTZcJ8PHc49VKHQ/LOavXhipPmZhf47lhgxyU7hcduSoJgKHl/7HB32FJfaNPWcD
	+Z9/qktvJaoS4d1t5X5dg2qDY0unbsv+lN0IVvFHuDcV6AxICfZsIkHLFUQgDNJSAfrKCnK0V/S
	dIxeypuI2hdWvD1K9RSI/k5p0zXaQwe+DWgkY0jXhoDYWNehcjoKFVVbFnT5fGCMwKu482LsaRV
	syMEO31IyrPHZUeyXkAZvy8EfNGOyCOOVygUrgw4LavP/D23k4jLq5pLjBqxJ1PMpRHYhlqb1vf
	U/0/5jEpi4N8le5B
X-Received: by 2002:a05:6512:684:b0:5c7:801d:8ff0 with SMTP id 2adb3069b0e04-5c7801d90dfmr883055e87.1.1798889584385;
        Sat, 02 Jan 2027 03:33:04 -0800 (PST)
X-Received: by 2002:a05:6512:684:b0:5c7:801d:8ff0 with SMTP id
 2adb3069b0e04-5c7801d90dfmr883050e87.1.1798889583990; Sat, 02 Jan 2027
 03:33:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230142205.647388-1-xyangxi5@gmail.com>
In-Reply-To: <20261230142205.647388-1-xyangxi5@gmail.com>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 2 Jan 2027 12:32:52 +0100
X-Gm-Features: Aa3M54r2jC01vKR2EjV2pDF7IgkJVIeO74RjPK3lkRSrh65o4pf2nNU9M3q9V5o
Message-ID: <CAHc6FU7s81NLpQLjGdPX-evkyjkithQxzHo4Sc9FG4gvKccxjg@mail.gmail.com>
Subject: Re: [PATCH] gfs2: Fix invalid private_data access in glockfd
To: Yangxi Xiang <xyangxi5@gmail.com>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 15:22, Yangxi Xiang <xyangxi5@gmail.com> wrote:
> gfs2_glockfd_next_file() matches any open file on the GFS2 superblock,
> including O_PATH files, FIFOs, and device nodes. For those files,
> file->private_data is NULL or does not point to a struct gfs2_file,
> which can cause an oops in gfs2_glockfd_seq_show_flock():
>
>   BUG: KASAN: null-ptr-deref in gfs2_glockfd_seq_show+0xf8/0x1c0 [gfs2]
>   Read of size 8 at addr 0000000000000098 by task repro/73
>   Call Trace:
>    <TASK>
>    dump_stack_lvl+0x66/0xa0
>    kasan_report+0xe4/0x120
>    gfs2_glockfd_seq_show+0xf8/0x1c0 [gfs2]
>    seq_read_iter+0x29d/0x790
>    seq_read+0x20a/0x280
>    full_proxy_read+0x9e/0xd0
>    vfs_read+0x141/0x570
>    ksys_read+0xd2/0x170
>    do_syscall_64+0x10b/0x5f0
>    entry_SYSCALL_64_after_hwframe+0x77/0x7f
>    </TASK>
>
> Check file->f_op before accessing file->private_data in
> gfs2_glockfd_seq_show_flock().
>
> Fixes: 56535dc695f8 ("gfs2: Add flocks to glockfd debugfs file")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
> ---
>  fs/gfs2/glock.c | 11 +++++++++--
>  1 file changed, 9 insertions(+), 2 deletions(-)
>
> diff --git a/fs/gfs2/glock.c b/fs/gfs2/glock.c
> index d22a088..eb44110 100644
> --- a/fs/gfs2/glock.c
> +++ b/fs/gfs2/glock.c
> @@ -2584,10 +2584,17 @@ static void gfs2_glockfd_seq_stop(struct seq_file *seq, void *iter_ptr)
>  static void gfs2_glockfd_seq_show_flock(struct seq_file *seq,
>                                         struct gfs2_glockfd_iter *i)
>  {
> -       struct gfs2_file *fp = i->file->private_data;
> -       struct gfs2_holder *fl_gh = &fp->f_fl_gh;
> +       struct gfs2_file *fp;
> +       struct gfs2_holder *fl_gh;
>         struct lm_lockname gl_name = { .ln_type = LM_TYPE_RESERVED };
>
> +       if (i->file->f_op != &gfs2_file_fops &&
> +           i->file->f_op != &gfs2_dir_fops)
> +               return;
> +
> +       fp = i->file->private_data;
> +       fl_gh = &fp->f_fl_gh;
> +
>         if (!READ_ONCE(fl_gh->gh_gl))
>                 return;
>
> --
> 2.34.1
>

Applied, thanks.

Andreas
