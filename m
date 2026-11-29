Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1795955457;
	b=oGzMGV0agRoVbkq4n9Qxo0Axz57iO/yyDjVtLMPevtCnwZTA5RYlyFZ9IgkaZ4KM0uFx
	 fObFJB0DngadN8om9JWsDQbB8dmA5jEs2Xfkn8/2m5E6QYPN3YE85tpBmDDFDi5Uv2aE2
	 PHsTxVItr14HmpwnR+AZWBKAaQeYEFA+g6V95QVv3deq6m7O6aF9jk+WYkdq2q9AlQOsc
	 PAwPGrG/LH7z7nSLykdJBE8cAFwJtEEwbeNnCCAziJILhdhy3VveTNsEl1zDNiVObCPhj
	 3EoZYaOdBZOEUh3jYxGyrveRVZJi8JQaNQ0obbfhYRT7a3wJ491GHy1kDLYCCrHFcRA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795955457;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XBdW3/PRNJ79Z5MtY9JXekhT/hV8wcJjrYBoLagyy24=;
	b=cGC3ki0Ow1BSitvZwR87bbSGnVg0rh3DZm9Be6SGUc1rzdnLflW+eiQBNK+W0WfDN91r
	 Da5GZmZAB/qOuu5DNnuahIlREjoGfncv5+0bcSf0iTxCeVgbcoXxzOiwsqU0rhFzi/u5s
	 Lmzq9lR7Fx5AvN0wTMO01jWdl54tTaF7hiLoealItMwEdy811C1Q0F4RmGiTTtJUqhmKT
	 3a2gmqAzEtYB4dwNG7H/8ybugvPjhRQ8r03LddJLW8qy11nKMHAdbSIQfFxQyCrQ1QVIK
	 zk2ZH4mUwdK2rs4yeNbM5t7ijlhTsIIyeYxBkZR99G9rnOk9LpeWEObaAxzALJyo+WA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=brainfault.org;
	spf=none smtp.mailfrom=brainfault.org;
	dkim=pass header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=s2wRH6gH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F683606A323
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 12:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6F683606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=brainfault.org
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=brainfault.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=brainfault.org header.i=@brainfault.org header.a=rsa-sha256 header.s=google header.b=s2wRH6gH
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso8523589f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 04:30:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1795955455; cv=none;
        d=google.com; s=arc-20260327;
        b=C0vr+O81qQrIUizyOZwQeXIE/THKwsWa0mrG2mNYnra7uUnnxhyic3ZHJs8CHR0TQF
         kkpbjcMvui8gpyRX0xYbLfjG5T0512WHy1+bjqFb9MFRgEDXNi40Y4qz9ksCWOWuF+TO
         LUassRfXtpVeY4Jotgcy0MBjsvXQx0xrGf/cTNpzqrnK6lh0Ji/aq2S0ijZX/OQoqJTO
         z4KYxkogHcMHQKu3kfLjQMkerDjs+CdlHKW7F4xu6UO4kZMgy38ul8VjswDPBNeWzqYj
         msufyfBfsfIyhPaP2RLiUkxhyukEn4QAn+pHkLx+9K+rzUjdXnLp0zKaoP1SkNXj0Qq1
         MowA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XBdW3/PRNJ79Z5MtY9JXekhT/hV8wcJjrYBoLagyy24=;
        fh=7QyvN/51ezhziIIl4ogZhxy67C4zckCqUW78RL7+OR0=;
        b=qNi3/Qc4K99RT+R75azR8pWko9xEYZDtODgbnlXq58PFqFhcTwtaHCaYB8mWdD2ryE
         7rwpVT3VWja9xIwHUfiPjZwkQP0+HsUl8zbEi0dYktQsl2wGHUfPqQNjHg9Tht4FFt8o
         XKePr12XIbLdSX6CNK8cSvk/Eulq56dK6ULrJTfAHM5RCddfOCNxO3m8Airkl01mymW9
         1Js++D/IDK/D++lhLGanmFOqMIgLdcKy9mwdCEuTcWkiHLPwUdlFZDMmgwRqnT+/m2wn
         GuTOJkQvzDzx/kRfpV7ICtyqAzgJRVZ4pgddqFJCA7t7uGAu8A0ydoFkg8/I9vB1/S8A
         9Ipg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=brainfault.org; s=google; t=1795955455; x=1796560255; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XBdW3/PRNJ79Z5MtY9JXekhT/hV8wcJjrYBoLagyy24=;
        b=s2wRH6gHZHMI66XJzzMndgsrfWs5KJ4zA7xc94Aqxda6f1XNnGfBvVzOxxqRDDeWuS
         +uxxi4BkknQOOMh3PmX+d3gHK9Vp5B0e/2SBkNimm6lC+liqf9T2MUywp2hlurLNCiAm
         bxFxXO4HO6CYT0GIKq5JRMgfJeFS46HUps3rr+sNJAVr70q6ZurXia+Xt8xEoYCjxPUL
         OOXyLEUxOuX/RAh/KGsrtcf7AHobHrP2WnGzS0VGEq9DOAWcUUxwAYlk6C47f6f374OA
         jVL0b4yRU1KVCX5yTbtPHnL8LjWRpXBaj96e5yJrZJFJca661Z2rH/8f905v8GoIte/Q
         ZVvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795955455; x=1796560255;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XBdW3/PRNJ79Z5MtY9JXekhT/hV8wcJjrYBoLagyy24=;
        b=yOzH6xxs9s3jfRNzNXgLMQqzpspYhdUI3UbhM0OgQ/76tfUnnD0pza2GrOg6mmYT4F
         EppL9HYn6odTDM5jDh0XjLwuWFwUcgVOmVKlJgvQl7bCC+oXIYitjzND34BXn0+cncla
         nKyn4+cM29F/BxFwkzuOe1Gy7VJZRh23jU78PZFLdWJ/O3nRIEO24Tz+0XiSxYn0L4Db
         KpNw/EfJGVIw2HnLbLbbxdi5QYAkBBKVU9n9gcuJSRHbUaK+vcc6rvaXJU0NR0HRfFLH
         v37yL9CkPFXEgsOyOTZJCuRXxJr2ZKONQl7jgBgYM6BomJHyaGih8mSUYVVtIVBEfrcF
         mXkw==
X-Forwarded-Encrypted: i=1; AL+hErGD1zpVxl7jkwkknXmdtVM6guwOpMMiZIryq+5DLdDm/tJ5XRmLFpYWPcgRxJ8c6OiXpZN9kFSDEeqlv48=@vger.kernel.org
X-Gm-Message-State: APuU4Z/h15vIlQytyezzviMgEezwM6GZ0m7tokapaQeWwyP2CjJKoj3Q
	oFcWZqJg6iKwkYaDGwGN0QjZjKfw6WQt21wfqWnSBFwcyoKKI40t2l+fSTThCeefRucrg5gerXc
	v2aSGZhh9pdmuU5otgM1ty5rYq99/sQwk/QslH+Twug==
X-Gm-Gg: AZFdTZe8ZSvRrkkF7UROtlfGiPrh7fHW+kdOnN1qcXQe/8uzKVKFWu5Bc4oiXLi2sp0
	Qm8CkF2BQfFvV2PyQ4wWwgiaYO60nX52AT5Z03XkMV64ckXO6bgnfFtfGFoWCaizxeUV5FlEo8S
	SkfAWQbdJ/Q30I4z+XmEYEFLAEErIMSSGuyvf3A2QYkp1gN+a3vgV0I+BYj+Sq9oRR06/CBEQOD
	ZNI4WTP769Fw7QGpoPibTqgufxHI4wka8XGYhME9WTqNBkugwmL+0AR/a0d4uo5yC0EH2ybUsjX
	JoUScXSgQ4JFrHWkUjfJgGjgDJZ+rn6l6dD65o7/pNURbr5suZTaIYKhGWMF0IWzUJPkWSS9U3e
	KyBoaohVQOs3ZojOsApFdyz9HsOZZMtg4LjKWlwEF8/J5t1EncGbhg4xjU21LItAElQ1aYcMbma
	plN9zSXiqumD9tzXaCBpgvXk0XjWuc3G6/7CeGPo/hB1cjwCZz3Oao4Q==
X-Received: by 2002:a05:6000:1847:b0:4ad:d65:ab13 with SMTP id
 ffacd0b85a97d-4ad0d65aed2mr56907660f8f.51.1795955454750; Sun, 29 Nov 2026
 04:30:54 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261121173526.892344-1-den@valinux.co.jp>
In-Reply-To: <20261121173526.892344-1-den@valinux.co.jp>
From: Anup Patel <anup@brainfault.org>
Date: Sun, 29 Nov 2026 18:00:43 +0530
X-Gm-Features: Aa3M54pJgJKRDM9QPYfjpCs-TbMMafWoGr_zMDxDfkslpjtv-ui2bnVyZOVpMlo
Message-ID: <CAAhSdy3kp3x7qcXkF48DXT7s8EKrEybEEcSpGqvqDjoTrbMuxg@mail.gmail.com>
Subject: Re: [PATCH v2 0/3] RISC-V: KVM: Lessen steal time update overhead
To: Koichiro Den <den@valinux.co.jp>
Cc: Atish Patra <atish.patra@linux.dev>, Andrew Jones <andrew.jones@linux.dev>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, Bingyu Xian <shanbeeyoo@gmail.com>, kvm@vger.kernel.org, 
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 21, 2026 at 11:05=E2=80=AFPM Koichiro Den <den@valinux.co.jp> w=
rote:
>
> Hi,
>
> For guests that register an SBI STA shared-memory area, this small patch
> set reduces update overhead by batching user accesses and also skipping
> updates when run_delay is unchanged.
>
> Tested on SpacemiT K3:
> The benchmark uses KVM selftest helpers. The guest registers its STA
> shared memory and calls GUEST_UCALL_NONE() in a loop. The vCPU thread is
> pinned to one host CPU and re-enters KVM_RUN after each exit.
>
> The table shows the median vCPU thread CPU time per round trip (from
> host userspace to the guest and back), measured with
> CLOCK_THREAD_CPUTIME_ID. Each case has five runs of 1,000,000
> iterations, preceded by 10,000 warm-up iterations per run.
> Below, "contended" adds a busy loop on that CPU.
>
>                 Before      After
>   ------------  ----------  -------------------
>   uncontended   2900.01 ns  2669.59 ns (-7.95%)
>   contended     2876.42 ns  2670.01 ns (-7.18%)
>
> Based off of riscv_kvm_next, commit e9bf49bbc422 ("RISC-V: KVM: Fix
> G-stage page table memory leak on VM destroy")
>
> Best regards,
> Koichiro Den
> ---
> v1->v2 changes:
>   - Address Andrew's feedback. See the individual patches for details.
>   - Rerun the benchmark on SpacemiT K3 and update the results.
>   - Add Andrew's Reviewed-by to patch 3.
>
> v1: https://lore.kernel.org/r/20261118062242.2914385-1-den@valinux.co.jp/
>
>
> Koichiro Den (3):
>   RISC-V: KVM: Order writes to the SBI STA shared structure
>   RISC-V: KVM: Batch user accesses when updating steal time
>   RISC-V: KVM: Skip steal-time updates when run_delay is unchanged
>
>  arch/riscv/kvm/vcpu_sbi_sta.c | 68 ++++++++++++++++++++---------------
>  1 file changed, 39 insertions(+), 29 deletions(-)
>
>
> base-commit: e9bf49bbc4227048685c78f97e1446845760df4f
> --
> 2.54.0
>

Queued this series for Linux-7.5

Thanks,
Anup
