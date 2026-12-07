Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796643645;
	b=vkNn/xcAN1fE9WxpmPCw10Mq+B2e6Lw8GhbjCaLUnz9397Okx5A/OZLkubxmXHPBufDm
	 KJMkPljs2gzttEtXSz0k6C9a/tcGZknm5r2QzzR+zYHHaGE+ILVgwlWcQXPcFZPFPsPxZ
	 yRovx48C2/XKkQRw11BUUFcmyxllOLKbR5KpC/zK2qgQCMK9/mFOW4fmvjXcpeZm82R8E
	 h+1L0XZHX+pdF9XXHocHe3ZUvriihGvuVMOBMGaD4yWCal9YmtWV81AFBui/KV6Y+CnSa
	 eU8kUO/mqgH114zJoQQ4dDgBN1OsKyH1Dhq9hXvuNOi367vsDZ44+LpKmCJ4pqB64Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796643645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:Autocrypt:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=EJzPwA76Qx0kH4+tjAtrY+oENV8nMxWSh41UKv+s3x0=;
	b=t8y0O27p68Ei5GLcgzr/kYlEl2dXWiEprKi17tQUlY54iipitNo1N3/n3VFcX/RzOYj/
	 zYJkvNWIjgPc6U34n2ShHodFGVcLX5HT2tRopb/zrqaLg4gM37citjnoSBO900KkLnxwI
	 Oln0AipB1BAic7RvoWryXJHuhtooyhF8KyutP/iDt4jsZc5xbhVTU5WI49CbImXq/tpvo
	 Gs1ob3hsoAssjhyg6CTqLeNAV7bZXcehzu4U3D2jSTwY9aAA/C1jNXwN42md1jjptrP9o
	 L/4yzPupGlObSiBsECPuCsWaLgqebT5ZQS3ixJNYY9KdnLhnjzLpetPpHPQ27jpIymw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gMoC83e7;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5027A60A3819
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 11:40:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5027A60A3819
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=gMoC83e7
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2099197f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 03:40:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796643644; x=1797248444; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=EJzPwA76Qx0kH4+tjAtrY+oENV8nMxWSh41UKv+s3x0=;
        b=gMoC83e77fj8OX1gbfZMrTxQcQQQaXFUjqk8trg35j4ze6SKqJUp5Xv8wz7HMMx01i
         VEUgJWh+jlM1VxdNi75uLzF6d69rDTacxCKgOM8egS/IGILs3cgwyVzxQGzrZDdkw1yx
         ZjUUeKJpwjYp2+qm13X/mPU1z6cq0I4Nz70eu3HWY3kZ3OqK9ZwmVmlolY/NsniwMyVY
         1GbpT0bBGl7vSYGewp1TGx86WR37AD3vl4NnBhqOUl/IbeKC2yrvMa5iBbNzKKYCNH8k
         vQ6l41nxn245PEKWY58J1czhHQB2D492zJqJxbooudAXD8m/tGBVZKQXdvl2wgvlT9FH
         dJ8w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796643644; x=1797248444;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt
         :content-language:from:references:cc:to:subject:user-agent
         :mime-version:date:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EJzPwA76Qx0kH4+tjAtrY+oENV8nMxWSh41UKv+s3x0=;
        b=I5m61A4i7YQh3p/RK+8Ac4OPY6KFpZolfnqqZqIKGuef55hdh9Q4zseWSpU36J150W
         /7FvIT3z1YD1WUKCcK6pnvSIvsppcycsMSrfvE3eKgwesfs8zxClhHxQPRV5xEHyZA37
         EEk1pbzfdpfx0KaNBcrzRkd4iRmUNqgHgIEFpahO8LNW0PNrWgKBHI6xQzhqO8eNkvpt
         GYyEFltg2GNR2BoHhvbY4afBFp+Ha0YanEpSrYZpxG59raVPP1TN+HDCaPIZyL759tAZ
         47Zv9yDX5Mktrsun3SIQ9E5SjWRdhq+nie62rIM94kKLxHHALV8yNv9QeytglhlEPTao
         Lp0g==
X-Gm-Message-State: APuU4Z9F5LN1/2J3nc84lIV7ym5ofJ1eehcDQDZahAGV75cG6mawJj1B
	WtBlNSxYblO7cl+kN8YpRCqNygfa24DEsgQ1FF0nRIXrgFjSLBdGqnyuJp7ThYabjdY=
X-Gm-Gg: AZFdTZcwmA73mgUJQnsVscbbV5EqD2nLh+6OlV4sk/+sqQnifCAJedn3FXGHqkxYz2v
	vDtB90/geh97WNP4YfWQbCvFLgJngy216GB61hclSoyUKnl4yNrt53c8A9mEt4/Mux15BRiVRTm
	5hlBGYUOmPt7DWqdVLZOQ96fEGw4Lon9kG2SvB7WPPor0PbFvu6o9mjyOUVBzPwx1zFIFT9w2Nl
	ZqtudsRGcc7WoqVIV8SxUVJz9FyvC/mukIfqHJeewVCLJMkszmPxsHffbX+cjKkScoIkEaPwNVH
	f8KTWpNV2tEIm8JcUGIZxTQb3fUC/pyOJCz3qF5jeNcqyJDAv47fTbDiV+V6ZwcJqLK+QBgk2rs
	eiFvCoVCK26T+3zro8NNAtcufflZWlltNiFhJRqE7w8VpJzbZ9npqS7SViDIwPcW/+PBIYokfqf
	Kn9W3E3NI83rYW90SuU7JLx5PwcPyBdu8zqePV1/6+WJpl+G9hmBWuRMXEqxE7wiBsWJTUxkIt3
	fOte4HPOinrkpCzOAG/htYqOnsNlOiBoBKlxiJcyTQoO2wtpD8MscVMrFYH5k5cCc6OJ6YTAmME
	6DMyZUWl60rqgo/kaHLuq6ylTlmz1AptnoOw/IzWauWQVuVQK1wY
X-Received: by 2002:a05:600c:8b11:b0:4bb:840c:72f2 with SMTP id 5b1f17b1804b1-4bbeb8f750amr185508065e9.25.1796643643723;
        Mon, 07 Dec 2026 03:40:43 -0800 (PST)
Received: from [192.168.0.20] (nborisov.ddns.nbis.net. [85.187.216.251])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2a0484sm291452705e9.11.2026.12.07.03.40.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 03:40:43 -0800 (PST)
Message-ID: <b7c1a6c6-3539-4c9c-ac18-0ac4aa71bdf8@suse.com>
Date: Mon, 7 Dec 2026 13:40:42 +0200
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] x86/entry: Implement the SafeRET fixup check more
 compactly
To: Ard Biesheuvel <ardb+git@google.com>, x86@kernel.org
Cc: linux-kernel@vger.kernel.org, Ard Biesheuvel <ardb@kernel.org>,
 Borislav Petkov <bp@alien8.de>, Tom Lendacky <thomas.lendacky@amd.com>,
 Thomas Gleixner <tglx@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Josh Poimboeuf <jpoimboe@kernel.org>,
 Pawan Gupta <pawan.kumar.gupta@linux.intel.com>,
 Atish Patra <atishp@meta.com>
References: <20261202122759.1436053-4-ardb+git@google.com>
 <20261202122759.1436053-6-ardb+git@google.com>
From: Nikolay Borisov <nik.borisov@suse.com>
Content-Language: en-US
Autocrypt: addr=nik.borisov@suse.com; keydata=
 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
In-Reply-To: <20261202122759.1436053-6-ardb+git@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



On 2.12.26 г. 14:28 ч., Ard Biesheuvel wrote:
> From: Ard Biesheuvel <ardb@kernel.org>
> 
> The check in __FIXUP_INTR_SAFERET() decides whether the RIP of an
> interrupted context points into the SafeRET sequence. It does so by
> using back to back CMP+Jcc instruction pairs, comparing the RIP in
> memory with two 32-bit immediates that represent the start and the end
> of the 5 byte window.
> 
> On Zen 3/4, this is optimal, even though the 12-byte CMP can only be
> decoded by the first of the four decode slots, and does not combine
> into a single macro-op with the subsequent Jcc: the first branch is
> virtually always taken, and therefore virtually always predicted
> correctly, and so the second CMP+Jcc pair is rarely executed.
> 
> On Zen 1/2, however, whether the first branch is taken or not depends on
> whether the interrupted context lives before or after the SafeRET
> sequence in the kernel code (i.e., in core kernel text or in a module or
> BPF program), and so it is prone to misprediction. When it is not taken,
> the second 12-byte CMP cannot be decoded in the same cycle as the first
> (unless served from the op cache), as only the first decode slot can
> handle instructions longer than 8 bytes, and it does not combine with
> the subsequent Jcc either.
> 
> Finally, the 32-byte sequence (26 bytes at the NMI site) is longer than
> necessary, resulting in needless I-cache pollution on unaffected cores.
> 
> Write this more succinctly, by comparing 'end - RIP' with 'end - start',
> which yields unsigned 'below or equal' if and only if the SafeRET
> sequence was interrupted, and where 'equal' means that RIP points to the
> LEA itself, which the fixup relies on.
> 
> This needs only a single CMP+Jcc, whose outcome is the same for any RIP
> outside of the window, so that it is always predicted correctly, and
> which can be fused into a single macro-op. The resulting sequence
> therefore always takes 3 macro-ops to execute: one fewer than before on
> Zen 1/2 for RIPs in core kernel text, and one more on Zen 3/4, where it
> makes no measurable difference (-0.1% +/- 0.3% for an exception fixed up
> via the exception table, on a Zen 4 KVM guest using safe-RET).
> 
> The resulting alternative is 7 bytes shorter at the exception entry
> sites (25 bytes instead of 32), and 4 bytes shorter at the NMI site (22
> bytes instead of 26).
> 


Reviewed-by: Nikolay Borisov <nik.borisov@suse.com>
