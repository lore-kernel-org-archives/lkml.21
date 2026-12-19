Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797704056;
	b=nc0l2/iVVWBORtnwa6EdP2YbsSwMNQHARWClt9QZ2RBfrK/w/tDHhq+ukC44ggSTGo1r
	 rsOnW5AtWKsBE4gwhAu9pSTBsTf2oBQ8gUG7p3ZUikZad03RPSkgB6SsH0q0TzG84O/6L
	 vxNo1o/8D40lUYFihpSXGVjOm4IBEvazQdGS3VVyZC/AMIGSXhYekvknyiZqNtGQmLn6S
	 TqJs+3L6HnRQwa2OmewwIfeRLUig7FuJgers/lgoWB1PqUO5pXI8Buj4oCMj46CShQSum
	 UpwBRrn43A1hqe/UPZM0Fc9P686moxlbKPE5jCmEf94jsDujaYFYOfnIrF6XaGxFNQw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797704056;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=BFBwD91ZVMMgnF38bpavQWXH+grdWe2LTBw9JcE2UXw=;
	b=hiRayu0eRU7Ltakl9vGfk+Pdw3R8CZII4r52VCQ6FKevNEG1O67Ku3pMuFYxQMpmuakq
	 6NhfE5aZ3I7106BdjKq8mLXcpRo/sED70jkUfPEHbVULKbMJF2rKmWFCyHAMdT11N/IvT
	 MCjU4mQdmQ/RLo0L/5Jr+0t7RwYK0M0XxP4fmTERIolKlRED3l7ohKDkyEWJDgrKBOis0
	 p6GdhvUk8Hn4OJfud3NxZ1S5eQTTdxz38BeZA9Dkr0B1LBcuRji+TDr7p0/0AZetokCg2
	 3fVeVVJh5YYnk1MylyrukPFfVOUThBCGHk2zqDpqj2e7Sk/j0N9aCQBASI2+qEP/bPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=omnibond.com;
	spf=pass smtp.mailfrom=omnibond.com;
	dkim=pass header.d=omnibond.com header.i=@omnibond.com header.a=rsa-sha256 header.s=google header.b=MSI35ykm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C554B606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 18:14:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C554B606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=omnibond.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=omnibond.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=omnibond.com header.i=@omnibond.com header.a=rsa-sha256 header.s=google header.b=MSI35ykm
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8dc85e3adb1so1393451b3a.0
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:14:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797704055; cv=none;
        d=google.com; s=arc-20260327;
        b=DvIesyx7BV6qSMhElaikcRGDSSqZfDGc64D9purjWCQXJTWsrCf+D/fC06mNjzko9X
         /MAtyFLgYQlP5ap2N6dmydvsZmItXht7ZmVixWEAC3UYkhWjoHhfqC42zvs1YzXx+7TM
         BTg/mZpNi1sWMsKwgag6lrQ2cEPTA5u7wqMPac6gzKxgdB5w8Zf7I9q6RPFp11lMwDfr
         SxmM3qcU78KxDmPgfZc4f6R7byXjXSjllGxCR/xgfxVstnSZEih3O2RQf9zvfP7oS16F
         MOgkmOKMV/SvWmbyzhvMEdpv4mWBLcvriU0wPKv6GVZsaXzA+l9BCeOAoJEqN7EFISKc
         vlZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=BFBwD91ZVMMgnF38bpavQWXH+grdWe2LTBw9JcE2UXw=;
        fh=rXfD2OQwaI4JPpix5rBbxndhcSNwMA8snpNvRoKfLFQ=;
        b=dPaZLfadwqOkuyjn2o3cZgHKn1AhWi94IlT/S4PJM2vbohE1rmglbwWoMvr/QqNL3V
         rNjMEIZKfLsdL+Qg/Zrth3I9DWDD5oxPzk0asSN4IO+XI+WwEbqEb4aAEodxeak+KLtV
         bsFlg0sVskgDfESQ/b+9xIMMjMyb0thUKAL8N1QYMrc1fSgyyueM6QfggTY7IqZgdXYQ
         cQpLj7eWfQK8HuOqKfPQ+60SztXiLyw5NbHGkC1uaBTvl4R36TABCnptG/q18KCeWVwY
         wd/5aCsLRBD22LKoN0jGIHXLAkeoVbJsDlEiHdK45pLd3kCYjiplz7cFdL/2a0H2c5O9
         Xp/A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=omnibond.com; s=google; t=1797704055; x=1798308855; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BFBwD91ZVMMgnF38bpavQWXH+grdWe2LTBw9JcE2UXw=;
        b=MSI35ykmSjOaMh9LXfZFYei0s/sKc5zerVKNInL3Ji2hE5kiNWV+7eH5B4Cf0pZNOL
         gNb3tyqiBx72EdejQxsX2PRd6dpt7ILHeKyW1UxivrzoD9peV5SMGYJklqWxeKahzoOw
         /sMU413ZPtQGIbYDwbWrewPb3ozd3JszTk4+E=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797704055; x=1798308855;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BFBwD91ZVMMgnF38bpavQWXH+grdWe2LTBw9JcE2UXw=;
        b=aFYKLnJ1EwZWDJqpQgbYHN8UC2Ea/f2VGVmCnihjZA/VPV9+K5KEiv/RXdvePS3v49
         HJ8BQTqfGT/CAi5bLUrZ3QwZjd/O0QqwRngeKhcEQieqfPAEBAFaam8sDNXLiiI2uyES
         hU4DuHu7Zfck8Nm6TcdqqPKKwvb6Miw6GLjJmAdLd+2bCqNxt4pnW0c1fXfcbidCE1ru
         2trCBjeOwQ/b1488nsjG+1aIloGmfl3yHPPQN2p9GbDkVM1tn1PumTU5cGa2lD+MJcen
         gKm8YObLtw8whU9mWmo+hBe2bXkgJ0ubJ6MWZc1kRFnJAVRLHrltTF3g1gfHF8j9MIBu
         rfuA==
X-Forwarded-Encrypted: i=1; AL+hErHoO470h8jM2u6JyJpe2h736u/IWdZKaBIQwxauGOqJZKDkRlVL8Gl9UgWMq+izl0gvntzngQP+gChj57M=@vger.kernel.org
X-Gm-Message-State: AB4q+uFH5KTeTpvw5jn/zKuodFpYqlLI/NTHNk8hKwaNW4JC0cw2jG3R
	FzpTPk7wkRsqfqvUiyEl/LJcHWDqO9mZ8Iwk+ZP5fu17vNvtTSgoWjwyg9gTSRcU9YtfxY5p5vq
	91Sa/X5aVo5uKgoeykKkgaTokIaglvhkDBWhwShaU1ebnqXPbQLrjvA==
X-Gm-Gg: AZFdTZdDMoxkBWVkYgUf7h3hX21MM9eXk4pp7l7r7TCsVsfkAgIo5hGxde5Xyumf6mp
	BoRHI5d5CuozcVAZC2+eU9E102aLFzP+tbsRZxswqSZMAD5S9NK/UC5y5aL367C59bPTwAF70Tw
	LL9VGZboGbzRluxbCs8VKA2uBXT7GxvCda+rA4VxFO5Y3cU7ix4rQsgzSvZjdClVgu+NqnyiVdW
	bzpkgS9hSZzFoS6MOucnnsDPPOpZhzAGaQiHa2RnBl8SwpoRAUvGmizSVlE06tOUrnjQFu34MHZ
	22eWrG/BSyiVNRtDFgUWtOR6i2GcbJlhz1poIV98Tj5hCEfQF7ycOUwbtPzfpIa3SAo4479V94K
	Qizuyo0EbrSpHw/kGsXNEaLl4XLU8sNqZ3kqq97Q+KjghYhtinZhGEu0AyIscQXueR9ujU/k=
X-Received: by 2002:a17:90b:4c0d:b0:3ad:8a14:bc73 with SMTP id
 98e67ed59e1d1-3b9b6969119mr1727934a91.50.1797704055000; Sat, 19 Dec 2026
 10:14:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <72E52CB0-6860-424B-9DEE-23BA39235F2B@m.fudan.edu.cn>
In-Reply-To: <72E52CB0-6860-424B-9DEE-23BA39235F2B@m.fudan.edu.cn>
From: Mike Marshall <hubcap@omnibond.com>
Date: Sat, 19 Dec 2026 13:14:04 -0500
X-Gm-Features: Aa3M54rSAQSkb1jHlT3f7Y8opmLo0arQN7z_ux7M143YBKX48p6IguRUWWFEdrw
Message-ID: <CAOg9mSQ7PUbOnDi9S7R0yUcuiTnXBiEgXMo-8TBVvnTg_7SP0A@mail.gmail.com>
Subject: Re: [BUG] orangefs: slab-out-of-bounds read in debug_string_to_mask()
To: =?UTF-8?B?6IOh54Sc?= <huk23@m.fudan.edu.cn>
Cc: devel@lists.orangefs.org, linux-kernel@vger.kernel.org, 
	Mike Marshall <hubcap@omnibond.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks for the bug report. I have generated
a patch and have added it to my
linux next and added you with "reported-by"...

-Mike

On Fri, Dec 18, 2026 at 12:31=E2=80=AFPM =E8=83=A1=E7=84=9C <huk23@m.fudan.=
edu.cn> wrote:
>
> Hi Mike and Martin,
>
> Racing writes to the orangefs client debugfs file against client debug
> string updates via /dev/pvfs2-req ioctl triggers a slab-out-of-bounds
> read (and occasionally a GPF on a concurrent thread) in
> debug_string_to_mask() on next-20261217 (4ec6bc80cce1).
>
> In orangefs_debug_write -> debug_string_to_mask(), element_count is
> loaded from the global cdm_element_count and passed to do_c_mask(),
> which dereferences cdm_array[i].keyword at
> fs/orangefs/orangefs-debugfs.c:918. Concurrently, the ioctl path
> (orangefs_debugfs_new_client_string -> orangefs_prepare_cdm_array)
> reallocates cdm_array and updates cdm_element_count without
> synchronizing against debug_string_to_mask(), causing an 8-byte read
> past the end of the newly allocated 24-byte cdm_array.
>
> Note that the interleaved GPF line in the log below comes from a
> concurrent racing thread.
>
> Tested on:
>   linux-next next-20261217 (4ec6bc80cce1534fe02ad10f031a47952b7affa7)
>   x86_64 QEMU, gcc 11.5.0
>
> Config & reproducer:
>   https://raw.githubusercontent.com/pghk13/poc/main/configs/linux-next-20=
261217.config
>   https://raw.githubusercontent.com/pghk13/poc/main/orangefs-debug_string=
_to_mask/repro.c
>
>   gcc -O2 -pthread repro.c -o repro && ./repro
>
> KASAN report:
>
> BUG: KASAN: slab-out-of-bounds in debug_string_to_mask (fs/orangefs/orang=
efs-debugfs.c:918 fs/orangefs/orangefs-debugfs.c:904)
> Read of size 8 at addr ff11000018274d18 by task poc/309
>
> CPU: 0 UID: 0 PID: 309 Comm: poc Not tainted 7.4.0-rc7-next-20261217 #1 P=
REEMPT(lazy)
> Call Trace:
> <TASK>
> dump_stack_lvl (lib/dump_stack.c:94 lib/dump_stack.c:120)
> print_address_description.constprop.0 (mm/kasan/report.c:378)
> print_report (mm/kasan/report.c:482)
> kasan_report (mm/kasan/report.c:595)
> __asan_report_load8_noabort (mm/kasan/report_generic.c:381)
> debug_string_to_mask (fs/orangefs/orangefs-debugfs.c:918 fs/orangefs/oran=
gefs-debugfs.c:904)
> orangefs_debug_write (fs/orangefs/orangefs-debugfs.c:480)
> full_proxy_write (fs/debugfs/file.c:389 (discriminator 4))
> vfs_write (fs/read_write.c:670)
> Oops: general protection fault, probably for non-canonical address 0xdfff=
fc0000000000: 0000 [#1] SMP KASAN NOPTI
> ksys_write (fs/read_write.c:724)
> __x64_sys_write (fs/read_write.c:735 fs/read_write.c:732 fs/read_write.c:=
732)
> </TASK>
>
> Allocated by task 333:
>  __kasan_kmalloc (mm/kasan/common.c:412 mm/kasan/common.c:429)
>  __kmalloc_noprof (include/linux/kasan.h:268 mm/slub.c:5601 mm/slub.c:562=
6)
>  orangefs_prepare_cdm_array.constprop.0 (include/linux/slab.h:988 include=
/linux/slab.h:1305 fs/orangefs/orangefs-debugfs.c:564)
>  orangefs_prepare_debugfs_help_string (fs/orangefs/orangefs-debugfs.c:666=
)
>  orangefs_debugfs_new_client_string (fs/orangefs/orangefs-debugfs.c:989)
>  dispatch_ioctl_command (fs/orangefs/devorangefs-req.c:700)
>  orangefs_devreq_ioctl (fs/orangefs/devorangefs-req.c:719)
>  __x64_sys_ioctl (fs/ioctl.c:52 fs/ioctl.c:604 fs/ioctl.c:590 fs/ioctl.c:=
590)
>
> The buggy address belongs to the object at ff11000018274d00
> which belongs to the cache kmalloc-part-04-32 of size 32
> The buggy address is located 0 bytes to the right of
> allocated 24-byte region [ff11000018274d00, ff11000018274d18)
>
> The buggy address belongs to the physical page:
> page: refcount:0 mapcount:0 mapping:0000000000000000 index:0xff1100001827=
4700 pfn:0x18274
>
> Memory state around the buggy address:
>  ff11000018274c00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
>  ff11000018274c80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
> >ff11000018274d00: 00 00 00 fc fc fc fc fc fc fc fc fc fc fc fc fc
>                             ^
>  ff11000018274d80: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
>  ff11000018274e00: fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc fc
>
> Note: this was found using automated testing with LLM assistance
> and manually verified on next-20261217.
>
> Best regards,
> Kun Hu
