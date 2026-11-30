Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796062004;
	b=mUqCRBsGn45QvsYVjR2jMrrO1mqOzBuApEhdZABZ8c2nDjcPUCQBAXAy66nAQ5vGpWTB
	 kW9PrOlT2H9qs+bFBH8GE20RXlatqWmq97yAmP6zncLrvTMeH+fzolp21Cje3HoAh7s2A
	 Eiw2FXyjSfo3sCDarA9vuUji14RhgO31WPzPhBRZZAbNWF2DHKKWcpA9sHoRne80JV4mj
	 Q22xYcAhNU6hh2FByFT1ltSxlY4K2/duTkDjGGQzSGatK4KCtuq1pLwjTavNBKZ/+BlL0
	 ays5PaumIvM0q9bTdh4yyORdgEMpIjLX6e9252Lcib3Z/yqj/W8+oQnEk+C/atvoxlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796062004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
	b=tDvq7z5lqsf0kofB88UNvyjmKlMhlNEa9cG4viA++fOJCuYl7FRuSRX4NVDtWY071jvO
	 LTvuuXgIIAWV8XDa6RboBdqH5MwCEzNqxEko6AQNkovQb+w7lDYwGwa5ys+GNZvB7m7J0
	 nKlqZegNhmjBzu7EcqbIW7zA70evf4nx0BQ9ueTzNrOmrXMkspuf+L77W4U7/6VX9jklN
	 EGVI5CpvrB9LcsUssnmi24172ruJ5WlFk9fWQe/a7J2j+e+shnwjC6RkhCBg1mye9aXAS
	 nvM8CnkliMo5PTc9iQ85MbqITifuaE5Hk+IEwLwdsb9MtQeS0tqMgZcJ3+fRCTZpb6w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=tomeuvizoso.net;
	spf=pass smtp.mailfrom=tomeuvizoso.net;
	dkim=pass header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=lBWbXU+5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72F7C606A327
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 18:06:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72F7C606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=tomeuvizoso.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tomeuvizoso.net header.i=@tomeuvizoso.net header.a=rsa-sha256 header.s=google header.b=lBWbXU+5
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-94962d80d34so607536985a.2
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 10:06:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796062002; cv=none;
        d=google.com; s=arc-20260327;
        b=lsTlw6bnGej8ZHh1taUSK3tdm4Vw06AdBexVl67ZzTp1eZ8xMcl+XZ3J4GvZv69RdX
         WJP83UQZVz4kRoxMu4wFIYj38B03M8Mw7iViPQBM9NQVEWwjeAOZL5gFbotT5ry1I20A
         SzWRE3BqrQ6rd2FsXSv+VkCTtqZJg5aspS/kkXXwHb/2BGBW5ALz3mDwfPsu71Yb32UI
         k5cL40bkRfcujIskkXhqWT7QuI/WZt1cQKwHxBGiXWw20O7mltsWmC7f9PpkA/qZkHnE
         RkCxe94S1oFv3n4Fod+gdSXaEBrTH7ngxYnekfXeIiSQyAiFL9lOhpdkij1RbOpc0HES
         IypA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
        fh=dOQPt2dGAAcrtg/chlJtcxmdVmdD6tnWAO7cNiRA3Cg=;
        b=ny2hxFvOO6++iI3etazULwOriFBemZeHGilBGyPm1WMKEoIpejPIFCDyl/ueDcxU2I
         j4GU7Y8VNel41vb5NL86DC09iS3s0jfpk9rYnJzi98iMlb855EW8cNRApQPqZW+eCkyp
         nhiTuxSE5URUnfKW1/3F+BQ140XvQQCHxFR4lC0JWyWpMoV6q0oDrGgBGXJpx96UzDiE
         mUKDyxtt+Fetk+0isBTKeZ/S8DnCdk8CBdWOarK8hCfaJxWtFhGSNCb/2XouUuZ5HN/P
         kpYbiOcIgUdX7DmNDZR4l4cwgUBDWUcG7jIn1nSEiS7D2J2a9K3TTtfUrxejFG5lwTpe
         ft4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tomeuvizoso.net; s=google; t=1796062002; x=1796666802; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
        b=lBWbXU+5YwVI7cbn1pmaPwxBdXZ0H5dDTqIRc0STAYP18Pqy941d7hVjJz3gwSkm9U
         K1bz4B/uUFjcj5Jf0wvW3ZfyZv5fardJxvw15iirIyCkP0TgqxGIVzmJNM0GI6HiWzvf
         52pzx6hO9YbbZL8c1OG+YwBhk0DwPbjYNV84+6TwTH3+/Ygl6mLTKabABatWDugdGyyU
         9Re9XYVHes4qmfm9DAwDQni4CZBlmAWhVSCy6vicVgIO+GgVsKn7X3G6Rvv/BcfAb7QF
         DB1L2eEQZ7FynuqVoqOZCicriszd6519TqskLl07w+eP7NABBkBX9mVBBM6sLVt8MZ9g
         VMfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796062002; x=1796666802;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NyCZJWG6ERdfR3RphoNHFD2+hwbCRDRSK/QS1R3iHz4=;
        b=Uqq42kAItLGbTYRro4BC3iZ8KmTY1XzrCSfDTkdENQOMXE5SINlF1t4qL0/vhj5SgW
         EjNvN9XEgYrmh5o7cmYgQHaVEM+ZYAldxDxoSvv7CqoLy8C9G3ibIsR7mxLqmBjPrgLI
         O8fzbvBTgTqRLZ0dw2hZ31jWiYsTDkZ1RU/7FJyVB6FIRfkRFZ84UYTizSJ6zMHdWtDv
         6UB0BzvX5oErJWVqsSPzPkRU8yc4hoSXIBTtxQe98v3IULvXC3pH/fpaWVVGPP1YEEfB
         GBFPeqkmKfKlKAC7UcMwKgrMi5D2okHOX4EmqbL4wsLPygE5V7jrVzYVBwvUuarq9t78
         z6Nw==
X-Forwarded-Encrypted: i=1; AL+hErGSvD1Tl5LTj1yQJcLeg8shJA47ypudMHOwCJsNx/iK7nN+U3Mvcwcn4kmOKuPEvYCy6CxcyQtwlpUTXPE=@vger.kernel.org
X-Gm-Message-State: APuU4Z96QbJQRg+NnY2JGyW2xPoqLKRJtu4QKzNJ5vqVdBOy3OtDE8J5
	06x4kdruedPpIWCgDhULNGihESGQwW7okXz7WfA0lfeLnYGVfGfcNPBfbNJ0Hh+fxGSYnBoppJw
	c4a6FIOyJt4n9sNQomXo2rxJiSAGzwcogDXoOlrX5yQ==
X-Gm-Gg: AZFdTZeD3196V5LJorn57W5Stvfdp4I9uNxN+E66hN3uWIlzD/zPmrJpbWi1ak4hJK7
	m1fLndscEpZkhAY5ws5xSITPRKwUU4NjQLmZ5YDVg7WXNMScgRBu8V+FvIAiCzNcN7cyH2K+Gdl
	72OuazVt6AbER53J2OCMsWp4YyyXt0qO9EhWWIuM7Zj1N5MhL7+lZjEd6X7JVTHXYhHUkn7Wqqd
	1DQ4ezsYk90d02GTkjYx24xIMjMFCFsQ7+++0lwybKKh9wN9cHmOftpML4UHCxsCGIf1CVGycnN
	kk4babqKnepZq3UeKf+DbxJWrdZbhJo1QHv1/Mt5TuwkXPbhFsn3vmNPrVorXPGbInCHktmXOCF
	Y2N6gxMU5kI+iNJyEbd3gUKYFxfdvB2RgjwPmbgoFvSEoOIfSIamCHRjlFBylUmxKQHyiQBvLqD
	SZ9xc28BWC/BCCFbM/ueVwYA==
X-Received: by 2002:a05:620a:a012:b0:949:e60b:e0ea with SMTP id
 af79cd13be357-949e60be137mr3875570885a.16.1796062002115; Mon, 30 Nov 2026
 10:06:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261102-v4-v4-0-88f2f24a5f0b@qti.qualcomm.com>
 <20261106091121.3958523-1-tomeu@tomeuvizoso.net> <50b71f96-a8a8-4d49-935f-2ca66205878a@oss.qualcomm.com>
In-Reply-To: <50b71f96-a8a8-4d49-935f-2ca66205878a@oss.qualcomm.com>
From: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Date: Mon, 30 Nov 2026 19:06:30 +0100
X-Gm-Features: Aa3M54p_ldsE3kQ2GLnW5mVGwpYoX5ScTGRfSB3iXSALF0lxrxcEKkHoWMpbFmk
Message-ID: <CAPsqS2SbdJS7KZ8RNrJMASdHGpbe-=8M6imGjJLoofKszvjeaw@mail.gmail.com>
Subject: Re: [PATCH v4 00/25] accel/qda: Qualcomm DSP Accelerator driver
To: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
	Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
	Sumit Semwal <sumit.semwal@linaro.org>, =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
	Philipp Stanner <phasta@kernel.org>, dmitry.baryshkov@oss.qualcomm.com, andersson@kernel.org, 
	krzk@kernel.org, rob.clark@oss.qualcomm.com, jgg@ziepe.ca, 
	lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com, sandheep@qti.qualcomm.com, 
	Bharath Kumar <bkumar@qti.qualcomm.com>, Chenna Kesava Raju <chennak@qti.qualcomm.com>, 
	dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org, 
	Bharath Kumar <quic_bkumar@quicinc.com>, Chenna Kesava Raju <quic_chennak@quicinc.com>, 
	Ekansh Gupta <ekangupt@qti.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ekansh,

On Mon, Nov 30, 2026 at 10:17=E2=80=AFAM Ekansh Gupta
<ekansh.gupta@oss.qualcomm.com> wrote:
>
> On 06-11-2026 14:41, Tomeu Vizoso wrote:
> > On Mon, Nov 02, 2026 at 03:51 AM, Ekansh Gupta <ekansh.gupta@oss.qualco=
mm.com> wrote:
> >> User space
> >> =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> >>
> >> - FastRPC library: https://github.com/qualcomm/fastrpc
> >>   (accel support: https://github.com/qualcomm/fastrpc/tree/accel/stagi=
ng)
> >> - QAIC compiler:   https://github.com/qualcomm/QAIC
> >
> > Hi Ekansh,
> >
> > I'm still confused on how userspace gets to execute its compute kernels
> > with this uAPI. Let's say I have a compiler and have compiled a functio=
n
> > that reads some values from a buffer and writes to another buffer. Coul=
d
> > you explain to me how should I use the uAPI so this kernel executes and
> > I get the expected results in the buffers?
> >
> > Regards,
> >
> > Tomeu
>
> The driver doesn't take machine code directly. It carries FastRPC calls
> to a Hexagon process on the DSP.
>
> 1. Open the accel node (find the right one with the DSP-name query).
> 2. Create a DSP process with
> 3. THe signed or unsigned Hexagon shared object/ELF is loaded(a "skel"
> containing your function).

Thanks. It looks like 2 got cut off, and I would need some help to
understand 3: who loads the shared object, and through which ioctl?

Do you think you could write something like the below for QDA, with
every ioctl a client issues? That would help me understand how the
pieces fit together.

---- ioctl usage in Thames (proposed driver for TI's C7x DSP)  ---
code   =3D BO_CREATE(EXECUTABLE);
params =3D BO_CREATE();
in     =3D BO_CREATE();
out    =3D BO_CREATE();

BO_BIND(code,   VA_CODE);        /* addresses the client chooses */
BO_BIND(params, VA_PARAMS);
BO_BIND(in,     VA_IN);
BO_BIND(out,    VA_OUT);

mmap and write: machine code      -> code
                { VA_IN, VA_OUT } -> params
                values            -> in

job =3D JOB_CREATE(code, params);

/* the DSP calls VA_CODE(VA_PARAMS); returns without waiting */
JOB_SUBMIT(job, reads =3D in, writes =3D out);

BO_PREP(out);                    /* waits for the job's fence */
read results from out
---- end of pseudocode ---

> 4. Allocate input/output buffers with GEM_CREATE (mmap them via
> GEM_MMAP_OFFSET) or import DMA-BUFs with PRIME.
> 5. Run the function with REMOTE_INVOKE: the remote handle of the loaded
> module, sc encoding the method and argument counts, and one (GEM handle,
> offset, length) entry per buffer argument. The DSP reads and writes the
> buffers in place, and the call returns when the DSP replies.
>
> So your compiled function runs on the DSP via the module-loading flow
> and the QAIC-generated stubs.
>
> Srini is working on opening up a minimal example that can be built with
> complete open-source tools.

Sounds interesting as well, thanks.

Regards,

Tomeu
