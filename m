Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797986310;
	b=H38E3yXqOmFpIw4EUZ/D0eZOFbQ54lxrnYgZ4ncRj1ZjCbVLbT8e65NfE6/PVnlRbqLd
	 6IgM1lZ9Wbgw6amRI6JFFVi5Lk6yQhGwncY8jJtzc4fWPL9RNU9ZXF4aKIXWHEKqQhkvq
	 jajke9y4swWOHMH+OjEvtXQw28m2iINsSdyvGBaFEH/ZQ+SDf1DDC6bP33GTN+RqO42/j
	 xI8VitXAEh/z9FEskkkA3rEskjsEAvkr9hNmbuYHH/ymyeITk0EkYZ+zCASJSvqsKyl9c
	 ylVOMA7m0nY/aKC1uOYVz7nEYaaicMToENRpYHZDYD2MxUsCDNWADQHOQscVoEV5fUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797986310;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=3qBjSt/lIT5h5AArEWBcZiQry8JBeVkr+arVdZjy1OI=;
	b=JY0lfQH1rZoa7wpWLeM7Suru7goKH9cXyNfjqhECiyFxAF3fu11OBs7o57vWLNgf2Wep
	 Vz0XrKkZOJAePFdOukPu49umCH/E48fPz/mo+RNqiEzacSkOaev11L8eIlhKAKKVb/AyR
	 w0sO1xnjEV7LA4Bmk95CzxdKM6durNcmB34cG0MDZ+PJ5c7BkCejlFuO+buLFfMDwPqhV
	 4uK+OjJ1zs1ZwE8onqfRRm1tEF3lYby1Nxx3qh64DWhPk4dqi4VOr59OFYMdFaT8u8Vay
	 P60FkNEimVDUzXEI+9OcQBkwyebyxjLQkiaLkvzXZUjt9gHpLjTAkmtqWWhOvynn9Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akC8wrLO;
	arc=none smtp.remote-ip=209.85.222.46
Received: from mail-ua1-f46.google.com (mail-ua1-f46.google.com [209.85.222.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9761C606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 00:38:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9761C606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=akC8wrLO
Received: by mail-ua1-f46.google.com with SMTP id a1e0cc1a2514c-9a3962e0ca3so271623241.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 16:38:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797986309; x=1798591109; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3qBjSt/lIT5h5AArEWBcZiQry8JBeVkr+arVdZjy1OI=;
        b=akC8wrLOSVpxucYpUd36YRa7jtNzYBz4YAgDbzMhZ1N6OUYlowG52TLIwvv6FS8Aon
         G1+hh/hdzSXtwvyeiHjFOA2sRXkTaW6biH3VH6npF2nBvU+xO78rxaR7mViMi9zan+X3
         cMRJrEnJVnbu8U8/q9JKwOMnD3PSAfF6mdOEZ31XA60BIc0R2Rzhpv5CU1wA62eukK6m
         jDfVduIHli7l4c8DGi5wr3ja/Mi8irQ35b0ygXaD2RAKkuGMFH586C6Nze65e8mVRjkv
         sJpwMBa0jBiuMzv+HiUEsaMuQwmCPUhiZGlRw+sGlZY5jB8yvHtsK9kBs6k+LS5FdH4D
         whSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797986309; x=1798591109;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3qBjSt/lIT5h5AArEWBcZiQry8JBeVkr+arVdZjy1OI=;
        b=BHZGTyq4XdRhij6yMWZb9Eotc7676pSjEFSr3cZnC4VjxpF1Ca6qkbYsjzdYC7/+FW
         TrFNzRQNsyB2/luwldIH7PiqosqSNG0GilVU3xXzEo7vh6nalfstQwLBCm0PDmjIcWd+
         iMF0vbFuh/dTO1Wow6hDsvLeoh4z/e7zSHHd4YoYveOpCOt7yXmN73jkYFjzPkdhZdBk
         ydN4cPp+H3J1PFAoU+LJs5j/s4jN9ed6u/4S4LAjA7NESilLhN6gJFNq2cLIGADo34yh
         mxXevs4vQVQfhGRfcg+H5/8LPuTNLxA7EJFVnwaRS4BnsF1bpdvGkXJHgQbPqF7+8VG+
         TbHQ==
X-Forwarded-Encrypted: i=1; AL+hErGwkAKmMgUebczJlPoh9WjoGx84t6XqlxNojE1Cb4cub1stH/UM6qiJLS2yvEDg2lmqe6sDvQ1gliBTPvs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKxkh8lkxxTw72sJNzvf0mziRxmlxqqhBceOPhsXKTmynub9FC
	iodVx31HuecKdAQpuKHdor4nZHzmo0yZ7FDxbZ3BQoB0Wf7BM4y0X4A5
X-Gm-Gg: AZFdTZdAAoN85E/316fv0tQlQMsMN9boulIMjmoldNUORpLpzpHyziYONLPyy0Mmt9/
	CxGXX/g4327YWxE6dg9nrSKizjqqMFkXDXXqtpXXBIPRwrdnsNiGynstusInnXDxh43LPa4/SQg
	j99GQ2dq+vjgFjmeYR4KdvIuZb4+XdtCI/B+xLGWY4x5uvc+JNGVwwcDYEEu179DcHYHmZ62+So
	6vrONyWHl4Z6g8pL7sCTtUdICqEdaH4XxOPMdETGJKEYVAxptAtZtHokkgd/dmFSAqhe43I9+op
	lh5cHNGt8giZYbdPbJZ50YZ+BQLXZ1wk9RP2yvxFVYzDxLicJ489LlehRmsnNigtS+NMF8bo7la
	hgwJBK8OIt/FQXhKFkus4LF8Y4BoOy+ZNckQEoWdC5MIsWDSfFju1EdATvCKIPWJJbf6S7vr2WW
	fq6olSj9YLnlWE54x2+cqqvrG2FoRjOpcEEmteN76JG9Ol4Denda8e0VBbC262+D6kiGBB3xO5W
	lVxpDsgVeamxedJuaMMkgag3m5LldIHvdG5nKGH7nJ7z7Nvb3HaoAI4036Pkl8gsN9pmEOPosNt
	Msy7UbYofKF5xwXqEsMH5TrpYbl9GLwza8P6PcnuSzl71ScJv/tYlLWx1tkQ+zmRsleKbBiCEgk
	M30B59aQdHSGEYDT9i/9oRzXPTr3yrdRz15dptgUJ3eZEaSZ73kqHS2LTTo5zg/jCQuF47zFS7g
	==
X-Received: by 2002:a05:6102:3e84:b0:7dd:8006:bade with SMTP id ada2fe7eead31-7ddbffe4f04mr1300763137.7.1797986309305;
        Tue, 22 Dec 2026 16:38:29 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm3893399137.9.2026.12.22.16.38.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:38:28 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 22 Dec 2026 16:38:25 -0800
Message-Id: <DNROY9S7E74R.3OTQO0H6W9ZWK@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, <bpf@vger.kernel.org>,
 <linux-parisc@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH RESEND bpf-next 0/2] bpf, parisc: Add support for
 BPF_MOVSX in the JITs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Nicholas Dudar" <main.kalliope@gmail.com>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "James E.J. Bottomley"
 <James.Bottomley@HansenPartnership.com>, "Helge Deller" <deller@gmx.de>
In-Reply-To: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
References: <20261222-parisc_bpf_jit_movsx_20261112-v1-0-6ac19397562b@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Tue, Dec 22, 2026 at 01:21 PM Nicholas Dudar <main.kalliope@gmail.com> wrote:
> Tested under QEMU on a 32-bit and a 64-bit kernel, with test_progs
> built as a static 32-bit binary with jit_insns only. jit_insns/movsx
> fails without and passes with the patch for the respective JIT, and no
> other jit_insns subtest changes. jit_insns/helper_calls is left out on
> the 64-bit kernel, where it does not complete with or without the
> series. Not tested on physical hardware. The commands and output are in
> the patches.

Helge,
could you pls review the series and test it on hardware if you have it?
On 32-bit and 64-bit kernels with CONFIG_BPF_JIT=y:

  ./test_progs -t jit_insns/movsx

With your ack I can take it via bpf-next.

> base-commit: 0021f17128de5dc0b19f1a523f448df2440d8088

That's bpf-next from Nov 12.
Pls rerun the test on the current bpf-next.
