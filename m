Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797997192;
	b=pi38Ekd67sLIX8uZAZQoHs5E8aAWmRCUOxBc0oyMuRly08SFE6L9lihZp+z1O34ztGV9
	 4z7ByD6o2EGGs7EwdS7NHvIYvBWQa1NwffPyEM13ggJAGl4HCE3USFB9jGeEo9v1Cuovs
	 fqkR1VGODik6AL+XhTUmnarmlZRDs3xzJsqhHr/z+KAunAeaYc/pqEHxiVAQAMWZS+0za
	 fmQbY4Pxr/s+QZR4zy7iPHnmv3hFM+9DmK2GdV40Y80bbNfVdHHE+edHJbYa816g/CO4v
	 DK8MHZ0mn6rqgcnfs/eTriF+RYcYOKuiaFCqusjwpRa+b9EKT2LqhZ09BJ2Bgsy7k3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797997192;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:In-Reply-To:References:Subject:Message-Id:Date:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Mailer;
	bh=OjX9h3Zkq3vtquWRS4ps2T3CfRfgkNolMb47cxYb7u4=;
	b=UzLZjOpmmQ95rURPxqdBOaHscoWXlEMQbKcIb2jut5DWDZP06wALRKaz3GCtlwptF7n4
	 CN0kQHOiy4PBHmMQvXoqMqOHdhd1NiBMozDfaABjRokQq7Z4AsSwBjD8uLiiMWslGPwPW
	 eMc7K/AwGg1fffYaOSNQqMfLRWe9bZUQBlPy16gCW0wfYpnGyXIwEvqf8EjF2draioHwK
	 c+uPGPDMfNUST2dAapjA0grnBri9gOHb927tJ/DTZ/j+BNUhj/pwvhhXfAlOl8FKWu6rc
	 Pd/9/LhoMrH0SeY/uOAzMDw//T2cPRpnPhL7E4VBuGAHFZuZqI40v03ewILG7GpoGww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kernel.dk;
	spf=pass smtp.mailfrom=kernel.dk;
	dkim=pass header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FmkyGZYu;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66217606A337
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 03:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66217606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=kernel.dk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kernel.dk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.dk header.i=@kernel.dk header.a=rsa-sha256 header.s=google header.b=FmkyGZYu
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1bbf8d5afe9so1001553c88.0
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 19:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kernel.dk; s=google; t=1797997191; x=1798601991; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OjX9h3Zkq3vtquWRS4ps2T3CfRfgkNolMb47cxYb7u4=;
        b=FmkyGZYuGtwmcUzo+J11h53mBbKoAFpx43vE9Q/wIAHRpI5XW+TYGxkdM1Cu7ztmEK
         Zco6qFq+adBe08l1Se0qp6Q+ZTEclMczPZZQWDbHQpX2lfOiYQUPinnRvACwx6j7sDHQ
         NfRMg/6hAdbZ8D2qrVJ1+lzPYUjvnp0HSusWbxfmw3aEvmDTH9aQ2Lxo6kRiWgp3vVw+
         2yqvnEnsoj5n9CBPNWSX2s/SN3hWi6vMcKxgmS98K0f8hZwur1OG1Pc1uhkh4qA5f35h
         fn0Uf4tR+aajpeNY7MaRWW5eysjLIV7yWgSoSgJrZSjQBh9uSXqaU0YYFgucAV3yKzlg
         3D2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797997191; x=1798601991;
        h=content-transfer-encoding:content-type:mime-version:date:message-id
         :subject:references:in-reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OjX9h3Zkq3vtquWRS4ps2T3CfRfgkNolMb47cxYb7u4=;
        b=GJYa3YvRJjka3ho5D53gIKfXcXWzaDod3EGCZmH0M6wqsuuwGlr+28EHo064dTJGUS
         4MlLdgayMl9J1Qm5Fd2rdYrhqfAn2K5OoRqj6zoER8pvGOUJ3idpKIMHFnPXYSe2ZEQ4
         Kp+ORP6D1vQjGyGGBKeZkd6Yp3US5pUuyuLnraibwu2uYQe3fk/hrap8KmQOuSLhnkB1
         TFZHZR3J94WnxYIDvMay5XqdFELus8roH2Z3bd67Zk7L+aC6F8qi/VMRbKs/6APHm6mc
         WGPsfMavwk1VLFojV6ujNBsMAwgF+OXhsfD68ZdWKedbW+YQK5VSgLy4SR+6LiSXqRqb
         Jo9A==
X-Forwarded-Encrypted: i=1; AL+hErGaGoj/tpLkgEX4zzpd4FLWLzawijb/7a2/KyFw7KjOZYod2C/1/UnjVlXlYjCW/NCRuuGIRKeOWfRyeA8=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBhDOdHCeMV4N+7hLew5Ea5Q3XzzN+sz+jOtbQ5x0liAWTwyHF
	WtwNWgposQN9L2OCIAE0zxGlC+GEBvbBDpTmHRS5f6KmaEHYWtI0plMkDnsWLatA7nI=
X-Gm-Gg: AZFdTZezX4ZqBVosxhT7PiCtcB5odp9/G2lajUPasT5HpOa9c/jJ2VqGkrtvwH6lfkI
	8rmPFcjM6hVA1Fxqqz8AfoBmtvY7sMP1ruUa7aiAuRo+LpfwipwQJ6mQ/uC95iqUDN/oCv4kgP2
	gQ/J4H9X/PCNwa7wacdbXulZCjI/wEdS3zfSEKXg0xslBUCRTV3Grmo7Izq4X3D4KaOubT6eKut
	Vi+rfB9TqBH9TjHpG6rH4Lz8gwnMwB1K7afEi37jyCaaO2ExtMSTKBRHUiYYhup+GlVGa+jbfhn
	ZLx3MXKEA1KAn4iQX3rf+2oKNSXTtnJYCaRyCwz+N6AfhOOkbd847zYUffmcKFADf1pxXQGmm2x
	MCDWg2Hs8j/2XNfi94lGM/+8b8sE8ch1zSFBn5oJsaX5GIrj0HoH3Cfs3KGp2lGd6L6yNjGrWNf
	53PTVA4JQRh1DjiXpPrVs4JrVf9EzSiN0ZwZmYSw7iA8B9MrMEMfwPcpRMWlEwPjVQ3lWzW0REO
	yP+MPon2uZhiy57BB0yPjE1bi8lKq2fezkc200E8ywC+5a+kwrTdppO54O3Ka0jCTR+ojd+K5fv
	e+EONtSMLejqwBtSkuH5GnE0vSlwpX5iNr+5tsIr4jaG3EHgAmUbbx36f+pKcQ6ktXCNHta38Vn
	kSNrv5gAZ+dn9NorxHBVeMowb/al1K9ZS6zTPxhDmfRyDdQqplkdjqCdelt3q3KI9ZsDYiS0Q
X-Received: by 2002:a05:701a:cb8b:20b0:1c8:2aa:425 with SMTP id a92af1059eb24-1c9b8e1439dmr3859762c88.12.1797997191468;
        Tue, 22 Dec 2026 19:39:51 -0800 (PST)
Received: from [192.168.1.142] ([198.8.77.135])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm37831921c88.7.2026.12.22.19.39.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 19:39:51 -0800 (PST)
From: Jens Axboe <axboe@kernel.dk>
To: Pavel Begunkov <asml.silence@gmail.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Yun Wang <arsenova@a7snv.com>
Cc: Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 John Fastabend <john.fastabend@gmail.com>, io-uring@vger.kernel.org, 
 bpf@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261219034738.2729132-1-arsenova@a7snv.com>
References: <20261219034738.2729132-1-arsenova@a7snv.com>
Subject: Re: [PATCH 0/3] io_uring: fix bpf_link release deadlock and loop
 task_work wait
Message-Id: <179799719037.13110.1515211093001580428.b4-ty@b4>
Date: Tue, 22 Dec 2026 20:39:50 -0700
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2

On Sat, 19 Dec 2026 03:47:48 +0000, Yun Wang wrote:
> Since commit aa001b5a2660 ("io_uring: put request files before posting
> the completions"), __io_submit_flush_completions() drops request files
> with __fput_sync() while holding ctx->uring_lock. io_uring files are
> still deferred, because releasing a ring takes its uring_lock.
> 
> A BPF_LINK_TYPE_STRUCT_OPS link attached to a ring has the same
> problem: bpf_link_release() runs bpf_io_unreg() synchronously, and that
> takes io_bpf_ctrl_mutex and then uring_lock. Dropping the last
> reference to such a link under ctx->uring_lock self-deadlocks inside
> io_run_loop(), and across two rings it is an AB-BA lock inversion.
> (patches 2 and 3)
> 
> [...]

Applied to io_uring-7.5, thanks!

[1/3] io_uring/loop: check task_work_pending() before sleeping in io_loop_wait()
      commit: 70cd010f372233edf428b085b96a17b889ca88f0

Best regards,
-- 
Jens Axboe



