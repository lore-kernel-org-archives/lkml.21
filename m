Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796098000;
	b=QK5tozEsUx2gpmwqtAGmiK9fAfFfta2qUXpC7GQwvR7KEbhMfst/3oDJy3XH7ybUghHa
	 QWxeDYHtarv/g6bnQ44YLjjjY/9tIB9ZUS9O4rROOak74ZM6REPThiyXBUZ99WqZ//49h
	 8JeFNDQmoBUDijpiy8v08+t/RC2QQRKZYHk0oHKEhSVR/jAuWfPcQTX5K4bRrjbIfh3Cq
	 yq/d3tNPVSpONbE+OpSQihm45cQac0/b5l9QWaj00cG6Jmu92V74qNPKc4vc3ucjIVI6g
	 GdTXamFxqBdyfm9fdZdgbBvjuOhZbXs/zKuNxf5bKwEnwGRtUagS3pzS7NkwDv1cvEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796098000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=SFJDS+3BFfrkJl1GWSkPzmcyIz9+NMA60UzVOsJOxeA=;
	b=AShsycd/dgVdWhKOhKe20rY1r5wDSrbK1yEhOZLeZyx+hxh3CxcbM7h0M708i1+Axz3z
	 QTe66yxO+llPChzdTZTy5ieUSMqUiBPW6P5806XgpGsY9CRRfyx/VM9bqXLDsB1TGB3Am
	 kx8nPxAItuSMZwpQTDMFgxFuVXotIcUW9zaj/TQfMGg0HBo84GJQu5fdgL6yoAQkRKVm1
	 5wuPN42ei7MiwU8J8iO3If4Nrgn1P6mO1czEv5XZMzoX4QOVgsfpG75ZL66bGfGaKrRE6
	 B7q6T4/yaInkQnBzq6sGQgghwtJh9wOy4oha8tap9yWgQ7fzjCfAmzXC2tX7borp/4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrfafG8+;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D66606A332
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 04:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D66606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hrfafG8+
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-cd69954c755so8093952a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 20:06:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796097999; x=1796702799; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=SFJDS+3BFfrkJl1GWSkPzmcyIz9+NMA60UzVOsJOxeA=;
        b=hrfafG8+a7U2zpbtSMlAudR4tLig+c1gnXI8Kx5j2kjjFfXDNttedHlTG5e0Y4SdHo
         XV2TmbwgcgHlgAorwpsPddTxqqADSeJG5IG3a0WkObx5laJp7wlOZzz9iaIo1JCQYOHB
         PVO1Gg2qMdZN59LJqbeOP20Z0limz8C9J9jr2htBFUYPFNpJawAUQMBsnYK5p12gQCbM
         ff/IGwWSBXQeXGtbtjneBtCFBoN7A/Uy5scUKmi26eQowrSMPJq/QmjczeE4jyGEpUbu
         WsICSQ/pKIRXEPNEOyft4fx4qn75g/IrQSOHVC1pMCP7H3j9Vh4g7JFYfqKe6WhiIjpU
         j60Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796097999; x=1796702799;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SFJDS+3BFfrkJl1GWSkPzmcyIz9+NMA60UzVOsJOxeA=;
        b=NyFvKiXom7xDtWmb407lkmGRcBy8aPszh/qxIEDeVW/H31YgNEzx3hmIT1+4y73fXd
         0fE+yPnGMd2OTaAhkt7ckxAaKTCkNLq1LqT7ANuLrrMbAvxCHuYn/ctG4OJ0zKa+DGpM
         4Ysm1Zzh2JB+q3vVmILRU6cNYgy4jRRt/5QPr3V1gfzy3h/9nnBaNftHpcvlAIM3XrqJ
         2FLVuH4sFnJGbQLy9Vjv+xoui8EJeR703hVqL1oENEE5E1uBIiTeMudBFq7EVlNQmnxA
         EkPslwLUVFGTTessE8P8RJigvZSdUg9nKe7bchLM9CKQH0m4yc+xPArgCvCqQePO8TFx
         ZXsA==
X-Forwarded-Encrypted: i=1; AL+hErEehM5B8916FTv9JjLBY9wiSc8bMIydA0Rjpyjx5A1ZdbyoRvyw8xwV2v/Ew/KReGd8N0ZYJEoz5Ty/74o=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/Cl6hpkeEKfenBiAjKXXRJpsmHd1BDZWZze5N1ll8GpQOJuBk
	HunEi08TOPsdPDzRhB+jgtMJvf8fR7XKNVJxfRXPlu17vM6ZFLBkimXL
X-Gm-Gg: AZFdTZc7LOZureTtaW0GrXEkCc0mpc3KEvY67UydlfHomShMv/TVbeOayzpBZGWcRXa
	kRhejAj6NmBOVpPSkYWFuNbH1go23tOwGwGwLs7CEEeDWeOFU/AZH7tnHkhQBYjRKgDHblSWKAs
	XBbXG/WeYTxyWsk9hXAaE9/ncQx7sZCJlqhRfx4eEWVKtaXB+YWWTNjq/Ha/RPXbyx5JpommiCi
	+Dh1TqNiVIb2U4lCj+FZ98lwfWxc4BzNpEPwomXRGEMaos0Nd+Ge/ghPvIgXqxNp1pqwCOYkZF+
	Ep7dkR8p0QRDnEJnU4Bo1S8iT/LhBmif8Kd+vw4XLB4JbgCO8wY4PUUGnmGXUnlRCZdtg6VbS12
	YJJGmjpZ8C6UApFOcvIikDjijLwKJHW3Thru4dNw+rG7Ngexjb6tZ9w9b044Jju5EhLO87HZZOY
	ZJ+IWYz4LCYcsWs+oB+c+PlQHKC8FIaT81Sd+EiBTf/Df7zo9F469DrUOaCfuol6aqZh1A5QmEV
	AH2p7NUPdgLjdTSkqSRy7c+jXe6kOsG7bfzVLVU4HF9sMIXQZs/lFB23rxA5Mgp8EA7FSKPvI4l
	Fl7D3w+yr4S/lAuTia9Rt7UkPWWg9R/1j5UqIqyZZVBKYlwkP6THaNt+sosp+qv9D4oTj5XvcDH
	1LFVRxr5Ffq4/ohqHdend7iVxxQhgTT+6Fg==
X-Received: by 2002:a17:90b:248e:b0:3b5:29e:11a8 with SMTP id 98e67ed59e1d1-3b5029e13e8mr15164126a91.8.1796097999454;
        Mon, 30 Nov 2026 20:06:39 -0800 (PST)
Received: from localhost ([153.61.198.247])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4afeaaa84sm39707241a91.10.2026.11.30.20.06.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 20:06:39 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 04:06:38 +0000
Message-Id: <DN93LPR1X2QA.39YLUWPCTW4F1@gmail.com>
Cc: <emil@etsalapatis.com>, <bpf@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>, <linux-kernel@vger.kernel.org>, "George
 Guo" <guodongtai@kylinos.cn>
Subject: Re: [PATCH bpf-next v2] selftests/bpf: Use unsigned loop counter in
 test_buddy_alloc_free
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "George Guo" <dongtai.guo@linux.dev>, <daniel@iogearbox.net>,
 <andrii@kernel.org>, <eddyz87@gmail.com>, <memxor@gmail.com>
In-Reply-To: <20261201034459.20785-1-dongtai.guo@linux.dev>
References: <20261201034459.20785-1-dongtai.guo@linux.dev>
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

On Mon, Nov 30, 2026 at 07:44 PM George Guo <dongtai.guo@linux.dev> wrote:
> test_buddy_alloc_free() picks an allocation size with
> alloc_free_sizes[(i * 5) % 8], where i is a signed int. That is a
> signed remainder, and building the BPF selftests with clang 19 fails:
>
>   test_buddy.bpf.c:109:54: error: unsupported signed division, please convert to unsigned div/mod.

In June you reported that clang 19 cannot build libarena at all:
https://lore.kernel.org/bpf/20260630025809.74043-1-dongtai.guo@linux.dev/

  fatal error: error in backend: Cannot select: AtomicCmpSwap<(s32)> ...
  In function: arena_spin_lock_slowpath

arena_spin_lock_slowpath() still has the 32-bit cmpxchg.
libarena/Makefile still passes no -mcpu.
By that report the build with clang 19 fails with and without this patch.

The answer is the same as in June. Pls upgrade clang.

pw-bot: cr
