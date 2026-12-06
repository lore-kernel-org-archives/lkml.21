Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796588030;
	b=M3t0TWQne6TSlMb9oIcnXOiVtgaD4KrGAK055aVEnmBEAxOdo0lAp5gi1XRCqqjgX39f
	 Jl5Hom+BYRen+CEWeFr0Nfv+ThzRi9FEfZlYFKbqUQHgcuJ2uo+PhJZNBYL/F+fbsl7df
	 55bUTF16D+vwe9/M5lre1ly/M9oL4FGGRWUJTmGe/bF+wLAss/EYEfsLbfxQcNBPpm/Ya
	 MZICJRgV22A55E6NQdKDOWwUk3sMal6H85Hp/pQyDDr5tRMHwyYdcjlCvUkCpyISPympp
	 IjXSWobs18QjEWQ2Eib8XTZ2bFqg5eIWCZybjC5UOyLVGSAA7DMwx28UdZzNA0XZVUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588030;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=IFumU1WvN60uCfgZwPL7bbHhYTHbGy0QB0zfmB0Gve8=;
	b=x1Yy7mO2q2EmznproufxMrQw/uXo3qVUhBPMl4q9ulVJgM7BeWCA/ciwyTRgFf67b2Pw
	 9LzxMVX0gZIsoPqRqNU7IKmva+r0opkzDZzpQ2TrAuD9n4EM/O6TERrhOykUqhhJIYEOA
	 RdX7SUZ8RbIpZofEXBNBEtKDugTXZNdEilyjvVMXOLGfbdE0Pl6iYru7+0KzfKfX7DeOF
	 6kqg3mtf2+ygjGTr+VdfVmYcBWKYVl7IUWPMfK4b2lqhxUZluLtVhhxOgHZKKTRTmRiST
	 /4kADd9W3i+e1z0FNV0Se9MY9pmBgQ3+vw2KPYxURuGAbEule/W46ZaPWho/OUMlqCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=linux-m68k.org;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.222.50
Received: from mail-ua1-f50.google.com (mail-ua1-f50.google.com [209.85.222.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6465D606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 20:13:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6465D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=linux-m68k.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-ua1-f50.google.com with SMTP id a1e0cc1a2514c-97ca72f2cd9so1457210241.2
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:13:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796588029; x=1797192829;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IFumU1WvN60uCfgZwPL7bbHhYTHbGy0QB0zfmB0Gve8=;
        b=IPF9wuF2Vwr0GtIPBdvu/JI6RFEkWVmkLu8Az8TZyH8A9lgcByQgzFu5X0wKVGKEnz
         Z9jtjY7Hb0yJFkevo5qeSDXrhuX/2W86IxhCaR0E833+JzhfXWB51WRDMCMtsG+l/2vb
         ecx+g9acyAAtRwGbU3BG/qoTJrOism7WUeZNwJJOKslSmg/uSuXRGRJ09RAhtHxwDbI+
         RPUYHjmBx6/SUrjcx6phs8rraL3FR2ThwrJ78ar+Xw2cuKasv11aezcBiT0VBfLmr9Wg
         BGeKs+ecA4x7Giyftm7IVUX+l7kK0EHtaOW6cw95J8M4VLrlIt1T3Y605msgkowPLQ/s
         kbnQ==
X-Forwarded-Encrypted: i=1; AL+hErGtX5+rruRoa6o5qe879totU7II4RVINDT4DAebTtYKClBB474Glx/gpre2xlTstT/UObDA4UXKF4Eax9k=@vger.kernel.org
X-Gm-Message-State: AB4q+uFdSF4YOwpuEsILF5sXXNGIAnDyiw0OV5SJqn75MuJkz73UCUoe
	Qag/Z9f3q4c7noWTYivoFQwik3iH7FarV7FpT1YcZq5JNio4mIyQWsitMUYo4KyG
X-Gm-Gg: AZFdTZcx9ADWJ7PZTbbCcw6G8OBevpjxWf8ESJS8tB9Sv2By6rjFa/WGswnLXqTi1Y5
	0dPNs50sS6e3tqkWgMM+uEwqJIiah1v7cFZ4vCJqMNxGa5ZMXk6t3mQbAXtd60Hi/+6kW9icEn7
	v4hCkpdUuxPsTLZGzaNDeEzolwakOSMD1XoB1CtesamL1PtFBZzm+7mlFEApjCIPZvQQHcnefOB
	fUUf5+j913uHktlm+nXKnYPA41uJ2Y9RubtMgSNbZjkNo02XfM2mhYMlq9WRKv8eDt2EIp9kZeX
	4AXs1VsA5t0/qBXVV7ibVIKkj2Jn6AUJmbR6PhADqoJyEzQ/YLdMi9Jcsne02m9G32c6TTUhzh6
	092IEiytTmlskZlqmQ0qc51uupiyh7CDUGyRzeUaCngEVCt0dHeFnMhPGRkfzYYsiFyLkFiV8+M
	VpsBsGiyb7Lo/LO/NazycnhWV60jKxHeADATAUSkio6Dis38lBrusQl9SsLea8/zyezss4bQgJb
	wqohMtKrtNvwgTcsJpGWfOhiUWioSxX2emK1b/FCjVQ663BUBXYJjCXBWFPbCkkRQYv5XE0T4+v
	v87IGdoXjFPTxkABPvusq2WjOaruKqmVclhTfttZALeK/bcESrBNxaF0gZk/7oSx1Iajgw==
X-Received: by 2002:a05:6122:431a:b0:5ea:9ec6:72b1 with SMTP id 71dfb90a1353d-5f01d1756femr8224764e0c.23.1796588029173;
        Sun, 06 Dec 2026 12:13:49 -0800 (PST)
Received: from mail-vk1-f181.google.com (mail-vk1-f181.google.com. [209.85.221.181])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f03b0c3794sm461442e0c.5.2026.12.06.12.13.48
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 06 Dec 2026 12:13:48 -0800 (PST)
Received: by mail-vk1-f181.google.com with SMTP id 71dfb90a1353d-5f0102a9f51so1400599e0c.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 12:13:48 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHYeonAFGk1p4LoWf+CDPztQEB0010QA1fQh1TQ/RBGuDrCQHhvRtP7uJiH5oARmn063a/aak/A3cIeWwg=@vger.kernel.org
X-Received: by 2002:a05:6122:8b87:b0:5f0:18c7:6dff with SMTP id
 71dfb90a1353d-5f01d10d068mr7813253e0c.13.1796588028749; Sun, 06 Dec 2026
 12:13:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261119123558.2108296-1-daniel@0x0f.com> <20261119123558.2108296-5-daniel@0x0f.com>
In-Reply-To: <20261119123558.2108296-5-daniel@0x0f.com>
From: Geert Uytterhoeven <geert@linux-m68k.org>
Date: Sun, 6 Dec 2026 21:13:38 +0100
X-Gmail-Original-Message-ID: <CAMuHMdXEjbxPJ84tcvYQtwZgUEqCkoKuO-uN9c+SgFGCq0Z04A@mail.gmail.com>
X-Gm-Features: Aa3M54pI-U1wORFs0DWOdDv58paRuEGqxVRdlko7GI-H7hkb3ZVeJHN4BzgCXjc
Message-ID: <CAMuHMdXEjbxPJ84tcvYQtwZgUEqCkoKuO-uN9c+SgFGCq0Z04A@mail.gmail.com>
Subject: Re: [PATCH 4/4] m68k: show the 68060's PCR in /proc/cpuinfo
To: Daniel Palmer <daniel@0x0f.com>
Cc: gerg@linux-m68k.org, linux-m68k@lists.linux-m68k.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Daniel,

On Thu, 19 Nov 2026 at 13:39, Daniel Palmer <daniel@0x0f.com> wrote:
> Add the revision information etc from the PCR to /proc/cpuinfo.
> This is useful to confirm the 68060 you have is actually the
> revision written on the chip.
>
> My Amiga A4000 with a full 68060, revision 6 looks like this:
>
>   CPU:          68060
>   MMU:          68060
>   FPU:          68060
>   Clocking:     49.3MHz
>   BogoMips:     98.71
>   Calibration:  493568 loops
>   PCR:          0x04300601 (ID 0x0430, revision 6, superscalar)
>
> Signed-off-by: Daniel Palmer <daniel@0x0f.com>

Thanks for your patch!

> --- a/arch/m68k/kernel/setup_mm.c
> +++ b/arch/m68k/kernel/setup_mm.c
> @@ -451,6 +451,16 @@ static int show_cpuinfo(struct seq_file *m, void *v)
>                    clockfreq/1000000,(clockfreq/100000)%10,
>                    loops_per_jiffy/(500000/HZ),(loops_per_jiffy/(5000/HZ))%100,
>                    loops_per_jiffy);
> +       if (CPU_IS_060) {
> +               u32 pcr = m68060_get_pcr();
> +               u32 id = FIELD_GET(M68060_PCR_ID, pcr);
> +
> +               seq_printf(m, "PCR:\t\t0x%08x (ID 0x%04x%s, revision %u%s%s)\n",
> +                          pcr, id, id == M68060_PCR_ID_68LC060 ? " LC/EC" : "",
> +                          (unsigned int)FIELD_GET(M68060_PCR_REVISION, pcr),

You could avoid the cast by introducing "u32 rev" above, also restoring
symmetry with id.

> +                          pcr & M68060_PCR_ESS ? ", superscalar" : "",
> +                          pcr & M68060_PCR_I14 ? ", I14 workaround" : "");
> +       }
>         return 0;
>  }

Gr{oetje,eeting}s,

                        Geert

-- 
Geert Uytterhoeven -- There's lots of Linux beyond ia32 -- geert@linux-m68k.org

In personal conversations with technical people, I call myself a hacker. But
when I'm talking to journalists I just say "programmer" or something like that.
                                -- Linus Torvalds
