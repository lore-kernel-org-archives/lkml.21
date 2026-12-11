Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797013665;
	b=E1wn9pIjYE7y2wDb2hwGeboElT+QzqwUna5JLRnPdtsLwNjo9a/jJZ8cioh7YePyUedh
	 InVCYnNlvG4zkJc1C4N29fsgJPH+8W3CmFLhewZXRig3W5WkVsGlcudd5l694xriQNk4r
	 mPP5LoZVUpipMCsZELI+EAFxHvhNWWa2lmBf5OoRz5DTPbU4KJXzGnSexI7lsF23Y/ek+
	 vAeu9qWD4p5JIOgAJ0HQqowCnuHN519dIKb4+W+lVm+0pV/mFzYIsIWtsCUxdWOsi2C3T
	 z4624sLGSMTsYxS0n3HW4hEPIAWU6vzQ4HpEyu5Zcfm3dCDdNCtDej87GEF2H1wm8JQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013665;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
	b=rrcK7gjN8ZeQ1QgL6hRmggutdskbtExOe89FbhhewELhWU7GtzLP9MUCb0xdt890LwD0
	 xEql0OBe1PlVJ/PpaQqzzBQGkWeGBcWviUQhhZ5b3ZCx0lSODMkRh81I8xCdKcqS8oY4J
	 03pxNXRPL/jD9kUY+3Z/HWJdP1CkneO1SvW1mgPbZyiJPsjhV03REm0qmaPhuz3ZxTTFh
	 EVukvGpc9WyjcPCJarVguQ1B7VDXaqSz+LM1q9u3IZjKT+X/a+/Qo4tO2JGCDxp7prlIq
	 DLmfAPXwU2j2jcenACjwh5OASjJ78drbcdyhFDjPxhsC+YlBgRLt5r46gUEXCr0JLHg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scS1LXpI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53246606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:27:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53246606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=scS1LXpI
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb72b44a97so7495185e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:27:45 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797013664; cv=none;
        d=google.com; s=arc-20260327;
        b=WzHvTnGybd4DE3AtFdpG5ynpiBRKivjqJdrle3UEtLUn8Udzg0NpEJTESGAvRUY5Vd
         aaGWIFRExtFI2nO4Rdf4wlbAqf/ZESz6hbwLkwKNMHupQV3pr8giou8PL9Ez2UV/Mx8D
         Ng/la8Ou0zJo0laE+s8kQcPn2DyAbd0gyiZqzYqVjraumH37Dt4BlGWRBG6mKuKueRs5
         umfl3SLORgRHXZFQZDhJNSIijAL/c+JQ51WOSZxMkcn1RjBKprpyLrs38dCmUfqR9j29
         VuTfh84/iHVa/VLtNtASa8NVJ9v3GF8oU1SOy8mDgptCX3UIDI5kwGUQte0hEI2DhqKx
         uT+g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        fh=V6VfeUzj9YDQsmCDHYtw18o9QocMKL8XT4X36fYkXRU=;
        b=UJtsjhGmxEYvfWIPNYg9ml1iU7PuApfturNkfQxrx69uapvFq5Q0X8Io93vv4xJrt5
         l4IAdlA3I1Vx+4dFlyZVrffYeY4HcoAJvHEzhmZo6F59yTMHQW92sGFFZSc4RLHnqwVv
         aeWA92jn0QGuGLehMOPwhiBdZR1a05HPAAg0EP03BXbhIb10+6qQVC5FVZwBUQni1CdJ
         E/tbwHOrlg99OXUqVM+SLsmGCmhbCq1nPgf5wLjamfeKNeL4vlrY+/a+4sIdxRDkT67i
         dtoumhsByBeYXmZEJqwmBjjxgY3sUzmKEl9gipVBkFatF1jGtOm3YJ0OWHidNq/dhtpL
         PQSQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797013664; x=1797618464; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        b=scS1LXpIVvkRf2J1OrLz7Ita5zuLHSi5c/iiFdfyUNCfCykD0xd1i3f4H/dWdYihS4
         mgSr1BfsBnYpKyJkW8nBhXWMMdh9nl0AL0ey7/OURBUDFto/cO2rGXksr7dnDS6hhIpn
         b9eq8Mp9nnqlYRoRA3eH/5hNDKeNEg7YC7zMTud2JhteGHGnF9ZMThbbQ/NvJLG9ltId
         g0wN2DEf2Yl9iLsnQDrKdMNoxyopi5un2Q47zRozbGVDwM/OMUNmOGovW1ae7Iup41BJ
         smIYX4Hcx1qJ3k6GXaaM7XJJo/TJ3JIP8Iicm27CT20mWoOpQSRgy5Pbp+RyjC8q3D6c
         WfwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797013664; x=1797618464;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IodGmahmUuwoi+NNcq9sqzNSMhophr7vDrwIGMy00UM=;
        b=pte6ZX65o/wv1PfZaoEsdW7LlVCtLeRbborJhuqAqRl5L/7am6GSSIWbOtVSiZNdyD
         LhkT5DOfr5ncPqBWJDmvBxc4pHzsG5ooLpgsleWTVlVqL/VAqRIwYLVtAEpBtAt0z+QV
         2H3papNmTrNZgJvyRejuB2b+Pwi2H6YYuEFwxiXDCdheZrthGemVqbXyN01xduzLsSlv
         3yRdgE+WdY1OF7VG2FOYTqZzN7fwsFOE31rS2KwrDB2Wg9n+mcFCp23uahV52lLiwh/r
         6BBqSbCJnHYCWR2Jopfc0qs09Qj+ik1ayTo1MAOdw7unlk3qAQI6RS6wWds1E/nuF7Z9
         oZ6g==
X-Forwarded-Encrypted: i=1; AL+hErHsQDhuDNDg6tAXWgt5tXfjCkyEB6gNqh3tFBxSBj4oxRg+h4FII34fYCbHLMH+33PtWe73sSiuPJJ3zwc=@vger.kernel.org
X-Gm-Message-State: APuU4Z89OcBRlPMErkDtC5H5HQWLA3rJJR+yH6GgUZYWaVblaD2qpgQK
	CwPyunxDqES8z256WoRKwQwI6OPd1l0u6qCZheOrZRTZVwyRuB+5sDIwZZXqnr1R+KJfNWSmG+z
	XHNCFWFrxzmSyU/vy+k4A0KM3s7N+jhs=
X-Gm-Gg: AZFdTZfbAr7oTFRtRbQkVHavMao6k5EI4Xn5u5H3QdJlxaUaq4g+PmUpduyjoUN+1K+
	N5+Ge1/r2DNbEoLPzAQT09xs775W75sxUYvtPouY3x+I3AkSOyRJ1PDCLBQsj8xOJxxvk9dnhkp
	KGgdrcsEe5byqlG7jH42PywNfhJOt82koDZ/FOJw6wVYuKSW9EzuvfNEW5f0WjKb/z4tJpdOt58
	zazdGgrOEGUC5FGOJyQjgWivh44/3t9+LTjwYaLk0KUA3h6RHBGScnqhSetqfbeeNztyrdJxio1
	MDvxZfqVAm3UEUNuNhBvYwOCFmigc+MS5rMLp5ZWR8S2L/Cs1BViU3D5U0CQBkPhIC5N16bvMJl
	vdzkpxM+7wB9J2ugZBtLXM/z8tctVLIt8jm9j8FKIAmLxr7RiTcAfSPe19Ez1KgO6J/RijmZUGi
	o1pb0Yei8lAUDJRe2ZFfC2x9I0Tgu2Ao4fIKnHInY6M2ICCtJTMbXlSSZofoNB
X-Received: by 2002:a05:600c:8010:b0:4bc:2553:87af with SMTP id
 5b1f17b1804b1-4bc27a4d92amr68946435e9.33.1797013663689; Fri, 11 Dec 2026
 10:27:43 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202001344.2721429-12-wusamuel@google.com>
 <CAEf4BzZKN-dtQ1xzByrDY9HUwWzkcLTQ5MKk9kUAS9r3Y1WtfA@mail.gmail.com>
 <CAG2Kctpx=dB6SvS812Ex+u20MhYqExMHu=jAb+0ix14L3=8HMw@mail.gmail.com> <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner>
In-Reply-To: <20261210-unbeschadet-vagabunden-trugbild-319ad196026e@brauner>
From: Andrii Nakryiko <andrii.nakryiko@gmail.com>
Date: Fri, 11 Dec 2026 10:27:32 -0800
X-Gm-Features: Aa3M54p__EgNFNCAsHF2U11xt8-pkK9VikJwdJMFLnCFsEB1SIxgQHjE-QY2Z0I
Message-ID: <CAEf4BzbVhQRvc4B8CWjnKKrnRf=vVy2ANmSgsCoA471Ha_2gwA@mail.gmail.com>
Subject: Re: [PATCH bpf-next v4 00/10] kallsyms: Add KALLSYMS_QUERY_BY_NAME
 and KALLSYMS_QUERY_BY_ADDR ioctls
To: Christian Brauner <brauner@kernel.org>
Cc: Samuel Wu <wusamuel@google.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
	Randy Dunlap <rdunlap@infradead.org>, Alexei Starovoitov <ast@kernel.org>, 
	Daniel Borkmann <daniel@iogearbox.net>, John Fastabend <john.fastabend@gmail.com>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
	Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
	Emil Tsalapatis <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>, 
	Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
	Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
	Aaron Tomlin <atomlin@atomlin.com>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, 
	Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, david.laight.linux@gmail.com, 
	pmladek@suse.com, kernel-team@android.com, linux-kernel@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-doc@vger.kernel.org, bpf@vger.kernel.org, 
	linux-modules@vger.kernel.org, linux-kselftest@vger.kernel.org, 
	llvm@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 10, 2026 at 2:35=E2=80=AFPM Christian Brauner <brauner@kernel.o=
rg> wrote:
>
> On Wed, Dec 09, 2026 at 05:56:35PM -0800, Samuel Wu wrote:
> > Christian, Andrew: with Reviewed-by from Randy on patch 1 and Petr on
> > patch 2, would you be okay with the remaining non-bpf patches (patches
> > 4-6, 8; fs.h, kallsyms.c, selftests/proc) going through bpf-next with
> > your ack?
>
> That won't work. vfs-7.5.procfs gives /proc/kallsyms its own
> file_operations for exactly these ioctls and drops ->proc_ioctl() and
> ->proc_compat_ioctl() completely:
>
>   7627a0f7e81b ("kallsyms: give /proc/kallsyms its own file_operations")
>   340f92d82f0f ("proc: drop ->proc_ioctl() and ->proc_compat_ioctl()")
>
> So 4 and 5 don't build on top of it. Both commits are in the middle of
> the procfs conversion so there's no small stable branch I could hand
> out either.
>
> Let's split it instead. Please rebase 1-6 and 8 onto vfs-7.5.procfs and
> I'll take them through the vfs tree. The rest can go via bpf-next once
> the kernel side is in mainline.

yeah, works for me, thanks!
