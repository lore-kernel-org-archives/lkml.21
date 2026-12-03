Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796262794;
	b=CDOReTEFo2+oYl58Y2fc1cZxfFBNLQuZWfqQiWX0csoJW9afv/HOOMghfdhE3TIxnSV9
	 PXS7FB9FlqtHgRtRUNkwz/rg0MfISYTqwJbjEIRRZ2/7yCzViweWXnRlzM37tLoxNu1D+
	 Z1BHg/QQTEwQPDVmqjrDlQUjigSrB551nUZ2sBm2yzLH7vNDptrjf8czmAe+177+RxcC5
	 WQTCxVFvGfTmzHhzPqqZFYnFkeaxMea9N8HRx0YEq93cwrmu4R3xW280ecPp2Ou/suhbK
	 Diccdod4a8Y4Ajn3YkjejjCjVhWtGUPkNGnlUXhuIy83fZouqHIPjPvitSSPR9yxs8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796262794;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=ehiKQn+utCGTEKpxPzC+XPn7N2leZQtpBXztSzNs5l4=;
	b=dY+EsHuKK/pAaikVpCa0A9NrV6IJ0Ox03KH/XBigbTPIRcoPRqtOn3jLQN40GnIAsCI1
	 zYvE7Wu4y/mfPAtdPSi/7/yQ5mk3Ekkday1ohYJ1HBS8DBzEA+FI48MqRVBaR2KDBSnXg
	 avmKbhdPx8iv4v0ZPQMRbY4TtM+Y7180AZ6AUP+8iUI8BoLrz+zT9YvIbv21pMmFGk58Z
	 pmM7nIVayL7dCuX8I7K/6RyZnuWQYmG8HzZOD2jpc1XynhAqjofAvC7mU6e+CeYHLzGIw
	 YA4a5D20oay2xJDV0I1hD7rSL692k1kSYp1SsElAX/1pKQLVK9+qPqlqHDE6TDwoxrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmlQY4aE;
	arc=none smtp.remote-ip=209.85.214.179
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com [209.85.214.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EA9606A681
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 01:53:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2EA9606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vmlQY4aE
Received: by mail-pl1-f179.google.com with SMTP id d9443c01a7336-2f04e3bf46dso103325275ad.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 17:53:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796262793; x=1796867593; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ehiKQn+utCGTEKpxPzC+XPn7N2leZQtpBXztSzNs5l4=;
        b=vmlQY4aEREssYHDiWwOsJrlMzEC2YJKZ0uGKLBTvRQwpso0FSSDLbw1wj2K3lN5YM9
         UIUyK+PvuC3wvBfhO7NC8VoB33XtVqHwcW79+hlEK9zI/Uowws68sC+RduQLxebj6g9J
         zJ+GiGJ97Laa5b/H5B5llVczdfueXiPf0qXFCc9bQmHEkmUsyMo5ZSvwQmh9Z49j2j0v
         iDycVhEdbHNZ9lJ+27h38bDmmR+GN4pnc9/fcDlPPOqthGhbxaY49/PDNJDPG+ou7+Bg
         Wpv3/3Pkyl8Un8IQtBjpaTpmRqxrJLPBSsUUtCR7H5RY+PI5q43tky6DNTXXQQ+Bn8kR
         bLiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796262793; x=1796867593;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ehiKQn+utCGTEKpxPzC+XPn7N2leZQtpBXztSzNs5l4=;
        b=SwKzwOLO/uW+BMg9osP18zwxRxU2+HgHZjWtmO5mUPVWW+Igf4KqowjKW6Pcm8SMre
         w6ZC7ab2+XPSTij8gnJS8CFMbPsvr9iHU0cCNXOGAAbaG+Ak4B6omuTUQDEFUBwKW7Rn
         xHIDtdhxT4jqInAbF8vetxnM3Sx0e7cZUhJZpE/Cq1jVtRsq0H7+KDqMDsY7cmjMMZlg
         LRUto7p7Zjy55+bX3JjBXj3JFZs2PRzAQZc5uglr56knkmZWaSsxtGKW51ZXwerQbYxn
         9aOUNov4Fbn2qxSSKzaGyqEiYaFlyL980l5NcPUhXP50HJATuWEhp/OZr93H6c32pu6r
         KZhg==
X-Forwarded-Encrypted: i=1; AL+hErFwvywuhes8NhNMOOl5SS3C3+61ULzBYB8VmFVwpFgaHvl733k7JKicdatVQmYzLZrrBMoZCiJCQLVfEqY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9qWQXmdEdkFmnjRMr9kUzsBoGxElJ53KEPHX4a75xAVTvF80WM
	f1t/UF9Obg/QMi4kXaAR99BlcGusDP8ui1nUaZD7Y37oNj9nNZRArsEa
X-Gm-Gg: AZFdTZfiDtp9beeVMO8+M4DHdhLoQGgLgrRzx1IU0l+R2rpABV6Nruc70dvIUJkKmEL
	02j31HiYHZgOH9s0FVUQqxn+VLEoFThNpujH2H2g6PFxcwnyS+Rl8mi4fUV0aeGz5mVz2uu5CA1
	TXhgcc+glM6qHVGz/cythookqei/bCpu79LIW/VZLE+ilfvM/Ty6MgWL/jXlgsNSBbLLlHO3w/Q
	CJrGOtLrDmgN8fr5ukeVcYp6AgCI30/wtUMCE6ass/h/Gh/1TkD6om51Z/gHhstsaJXOiRUkpH/
	dLuE5Tdwj7G+eoGKf6wnw1TGBt9xl20TyP8L2XXrP71BSVT8+jF7gB8+wXlQ6QBc57mVgVYyNSS
	P3tRK89Pn4y0sd9Qnz/oULDZjD55SPWUBoBO8Hbn36OnA4HSvtP0Zwd/u/f8F0mQ4ztuhzKRosY
	O527pEA80jqGZpz7mVsXkm355VTmNOzE98UyVY9aNXLZSTcYisYe1HW2SxXq/LYTvAQX1AUHYlc
	OILVX4J5cTpBSYKqxm5SNvxR6MFjmySCwgIYxBpwPy4R4R75aCpACY2grJsW8jZ6bKjFUuoH37R
	bIXT/MA6lQodlAJyZyPM3k8eBRxwbndMYq4XNj8wUjqrlMTTP7rTeKwBPkDWY2p5L1Q4UPn8ogh
	ZEp6we41hgC6U3z3vHTxOcX0NDoPKT0DZlA==
X-Received: by 2002:a17:90b:5348:b0:3b3:b453:2453 with SMTP id 98e67ed59e1d1-3b41c94ce8dmr46952360a91.37.1796262792785;
        Wed, 02 Dec 2026 17:53:12 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b82e624sm29617817a91.4.2026.12.02.17.53.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 17:53:12 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Thu, 03 Dec 2026 01:53:11 +0000
Message-Id: <DNAQ0MPM7SRU.V7FHAKJTZJT0@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-trace-kernel@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <x86@kernel.org>, "Song Liu"
 <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>, "Quentin
 Monnet" <qmo@kernel.org>, "Alan Maguire" <almagui@kernel.org>
Subject: Re: [PATCH RFC bpf-next 15/31] bpf: Add get_func_arg[_cnt] support
 for kprobe multi functions
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Jiri Olsa" <jolsa@kernel.org>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Masami
 Hiramatsu" <mhiramat@kernel.org>
In-Reply-To: <20261202123035.10335-16-jolsa@kernel.org>
References: <20261202123035.10335-1-jolsa@kernel.org> <20261202123035.10335-16-jolsa@kernel.org>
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

On Wed, Dec 02, 2026 at 04:30 AM Jiri Olsa <jolsa@kernel.org> wrote:
> +	cnt = kprobe_multi_entry_args_cnt(run_ctx);
> +	if (cnt < 0)
> +		return cnt;
> +	if (n >= cnt)
> +		return -EINVAL;
> +	*value = ftrace_regs_get_argument(run_ctx->fregs, n);

cnt is the number of args, but n selects a register.
They differ when a struct takes two registers. sockptr_t has 16 bytes:

  sk_setsockopt(sk,  level, optname, sockptr_t optval, optlen)
                rdi  rsi    rdx      rcx:r8            r9

  n  fentry       entry, this patch  inlined, patch 16
  -  -----------  -----------------  -----------------
  3  optval, rcx  optval, rcx        -EOPNOTSUPP
  4  optval, r8   optval, r8         optlen
  5  optlen       -EINVAL            -EINVAL

optlen can't be read at the entry.
The same prog gets a different arg for n == 4 at an inlined instance.
Should n mean the same as in fentry?

