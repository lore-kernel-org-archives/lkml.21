Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797414612;
	b=Yazymmps0oUGkh5kcEzr/VwCVARGjLz4a6w9b1CuGJMvUJBq8ZvXSqS6qeihXHseVIjF
	 9bVb2YlXupYvllwCZyp05+J47hO2wECgOtjizd8bmURajpkvpv6WqLTDngPApP/mhyXH+
	 ChZltxtvzTwqi9BquVC58A6H/5N6NP6IO12phqCWp/3nXlCTj6PiSo8YZ/fBZPY8gW1Z8
	 SRCHXnky7TFd1KOpRo3smCqYy2LhQzu4EK2Qb8O0qxUM9FNsSYYAmlrSfKgF/tM1Clsi0
	 5AVUfIWrEEIzVDXHAOGdLbOMZpYsc8So2eCJBDlbVkukHHa29f6H+mNtBWAkjMfrzGA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414612;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:In-Reply-To:References:From:User-Agent:X-Original-From:
	 Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
	b=slBhmziP/ThmxBTL0maeWVBMm0s67fpEax1K3UKicf02+dV6Ue44N7VvBCBRKVuDj+F9
	 Mik6cDCde/9PmYISOuA4O9twOFFLrAckl37Wyu3/zrL/DXp8LSXiYcDafQz50xz4l2J6A
	 WBv9p5NlKPGmlroulHOdyx6NfwyQV4qQHj4vsr0igjJ8948Y0x406UR9aDDqrTNDiwTNf
	 9zV3my+ta9bcnfPC6AL7AN2dcdavMFfR9peBmyjYUKvYCSg4grvFQU5TayYMaEp//gtT2
	 9CxMqJEO3MLpa/GkM2tibGTTffaQHni8kYsVcp6NisxXCsxLuTiNV7qbBPuHfiO/yPA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25BC6606A321
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 09:50:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25BC6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b30cbfa628so13247437b3.0
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 01:50:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797414611; cv=none;
        d=google.com; s=arc-20260327;
        b=Osg9zHPNz7LyI3OtFS7BZuSfIuV5EUzDeFYXbn4Wd3X1/gA1stbNJ5oOfUYFoO51BJ
         l+NinRcxjFrOa+/HgfHveXw9asC8apPvD/K9XU6McGNLBwpQAB2QXCEEMwFDyyUO/lsa
         /e/zqAT72qZbAvkaq2kH0/lQXO41VEzKBYzApusxE1XHOihNwiRSWqKO2EWQTh7hTKjm
         qfwjnZAanZu475x+x6mXudT4yvCIsFJ4pBK76pErVvywsUULjXUvr5eNuBB+AzWRiSlW
         Vmmh6jmumZtxX0PjjgCoGV3yDqEYQehGuKLnpCOIXFcJzLDUqUxBRP/yuNLTmirzeNRy
         gufg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:user-agent
         :from:references:in-reply-to:mime-version:dkim-signature;
        bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
        fh=Y3b+0tARa5EpcGH1oJjER2SbAh+ai+qXS4fkgnGyap4=;
        b=P5BA6YWuG+niBfyFK08PfdE6ALHkwE2bOn0Kgn+eeWbUII3VKl3CSuUtCs0wk15cdO
         Aut4BxLKfHfS37c7ubSk/44yJkwkbtqh/FuNJGIPG4iRpFi8S4VZTF3j9IVRJasGnlrl
         pzTy/iogpDjqCIBMFzC21dfg7cIuA6fc09u6t3xjlTOXVdwxA+ZGSyntX+KcDc/d4WZe
         di2Pha2JnrN3DVOrTsmVaVuWNrFFzuAZ/hKO6z2KNiZwmCrme+X+pShN4Fuukcp95MP4
         Jn4GcNbM0oyU2wWN3RW0O+Vh2XPfD152SIqGyupCfmKy3S8ijSyHuZPVSY9M1nyUczg7
         gF0g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1797414611; x=1798019411; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:from:references:in-reply-to:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
        b=eZKa3pwncl3e0AARSw7sl17L6oR7ijQuWU9Y0kZW6bDn5NbpPRHyLW67o5fpAlUpEr
         E5SeGrEP5o7XBlv1YEWzB5968YBiuttGm2lF0loxnKiLKjK0BLNAm3pymvZDffmjnDvS
         cFqVUOB3VkJ6DleALlV3rXkKvg6ykQ3BLaIvrC0apPFGQGTEbXjbnT8rQw4fGFtMRA5a
         zj/2zox5X14YWEAdJz5QHhvrfwenV1pk7LokDzTPOM182aDfPGufmoL7GBMCooi5cVg8
         AG6h0BPxrTvFYGDl7esb3snKr0oqIL2Fq9rBpmingt8HAykmzP5Am6mhKIRLj0roul6a
         zNfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414611; x=1798019411;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:user-agent:from:references:in-reply-to:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OmfG12IxVggjD0zLWhdH9HD7udKEV6LFHgb9DbLx8y0=;
        b=tUQ3r9bq+QxvNHbOj0k76UTiwPhHTs5670YpgmWFF5QXT66mP4Y5zaS2j9BGY7EnGk
         BqNChWoniETbN0HTd3xSC41TKi17MPEjU4RNGPffR4Zd9F06xFMCe7fuetsdKa++ZvxN
         wlsHuqB+alT24ywbfTz9ouPataSmufuXWsVLzzOP1X4tmzy+6wY/zUM+yKhmE+medpTA
         SYW5ULKE+0uAWzR9RjyxDvE+mtPPIJKvmXS2WWnnEN2mW7pHP39Fc5v+LWreA0sOtExW
         mwQ9rsekpifT4jf2cGWBA7fURIFD6uHthaxdWGj1WPGhV61hFX7nu2JOyJDVikYqi9dg
         87iQ==
X-Forwarded-Encrypted: i=1; AL+hErGUJHK1nr+AQEmdyo8wwaHetJvnT88Q6lDiW6ZqioBsUbe+7xruoakIqMLG0QrXURid31RKzmG9i4gQql8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGAUv8SclA/Ngd2r/LOGgAENYXOmjdX5M+JnmkV8hETuV3DAycg
	gHJ86DAy8HJukORpP1zgNQqFVE827GMOT6H4Qm49sX4uC3I4utdccWQmovVDDAZH2kHsXJxhEps
	diLs9MPz8/zwHkM8rUDQuO04WCEItV4hEZyPZISe7YA==
X-Gm-Gg: AZFdTZdF1+e2D1uiNf/PlLTUWJGRRd0lkISmhvlBJdngdAX4tmPolg3vvQ7k3vZnuJm
	CTVAHSl1isZo+2maYGwFGMPV1k9pEH0Bpx3UKnbDnM3/6WDLc5BAQ1dN+8EKJzFI4hs9NG8cycg
	mWbZlJhgn5yqwYe3OdGzjmpwWA1K7HTdMHX54NhYi3flSqUb6BQ1dJ9/308UG8ejCQBkvEIe+K3
	C+4cEgcy8648LJH7brPmJDjfe9uqhd/KxNtYP/PuY/pGQHITcVBsgxjZBLV17FNbE89SY5ux5oz
	xz6p0mt38JDvVScAJpHSWQxpgMgeKKkqaUGXpdnuBdXHyXcUIA2PzC62sZ8GSDGs63PCnQm4/Le
	iMZJLiz8xIJb3NNd7gNdA23LbtHPb0qidMeZLyAMg9GxRupsxx3kzBkRmLiDi
X-Received: by 2002:a05:690c:a213:10b0:8b4:ccfc:e38b with SMTP id
 00721157ae682-8b7bb0fc5b1mr5770027b3.24.1797414610871; Wed, 16 Dec 2026
 01:50:10 -0800 (PST)
Received: from 44278815321 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 01:50:08 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
In-Reply-To: <9bb9b397-71a7-4e9c-9c21-977edf0ccf5b@linux.dev>
References: <20261202070003.42491-12-zhangzhanpeng.jasper@bytedance.com>
 <20261202070003.42491-14-zhangzhanpeng.jasper@bytedance.com> <9bb9b397-71a7-4e9c-9c21-977edf0ccf5b@linux.dev>
From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
User-Agent: Mozilla Thunderbird
X-Original-From: Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>
Date: Wed, 16 Dec 2026 01:50:08 -0800
X-Gm-Features: Aa3M54o_dyr64SMpUSK84_YJdOqQJZ4_4mlvZnputBR6KtGNhYmXyWUtC8w64Gc
Message-ID: <CACnXVncQZxm1PovnN2D8sV2WL+eos_cCh-NW1vurc+iO5uKCoA@mail.gmail.com>
Subject: Re: [PATCH v14 02/10] riscv: add support for SBI Supervisor Software
 Events extension
To: Clement Leger <clement.leger@linux.dev>, pjw@kernel.org, 
	himanshu.chauhan@oss.qualcomm.com
Cc: cuiyunhui@bytedance.com, atish.patra@linux.dev, peterz@infradead.org, 
	aou@eecs.berkeley.edu, mingo@redhat.com, acme@kernel.org, namhyung@kernel.org, 
	mark.rutland@arm.com, alexander.shishkin@linux.intel.com, jolsa@kernel.org, 
	alex@ghiti.fr, irogers@google.com, adrian.hunter@intel.com, 
	palmer@dabbelt.com, james.clark@linaro.org, will@kernel.org, tglx@kernel.org, 
	corbet@lwn.net, rdunlap@infradead.org, shuah@kernel.org, 
	yuanzhu@bytedance.com, yang.susheng@zte.com.cn, conor@kernel.org, 
	linux-riscv@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-perf-users@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kselftest@vger.kernel.org, anup.patel@oss.qualcomm.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cl=C3=A9ment,

On 12/16/26 4:51 PM, Clement Leger wrote:
>
>
>[...]
>
> Hey Zhanpeng,
>
> While developnig tghe KVM SSE support, I encountered some crash when VS-
> mode is interrupted and an SSE event is delivered. The problem comes
> from the fact that hstatus.SPV is set by the SBI when interrupting Virt
> mode. By doing so, if the SSE assembly handler doesn't clear SPV, if a
> trap happens while in the=C2=A0 handler (page fault or whatever), upon tr=
ap
> returning (sret), the execution will resume in virt mode and it will cras=
h.
>
> The fix is to clear SPV when entering the handler:
>
>  =C2=A0 li s5, 0
>  =C2=A0 li t0, HSTATUS_SPV
>  =C2=A0 ALTERNATIVE("nop", "csrrc s5, hstatus, t0", 0, RISCV_ISA_EXT_H, 1=
)
>
> Also, try to do that as early as possible (ie right after saving the
> registers so that any trap happening early in this section behaves
> correctly.
>
Thanks for catching this!

Since the PMU counter delegation series has landed in
riscv/for-next, I'll rebase the SSE series and post v15 before next
weekend. I'll include your suggested change to clear SPV early on entry.

While reviewing the entry path, I also noticed that we don't
preserve `htval` and `htinst` across SSE handling.

If an SSE interrupts the KVM guest exit path before KVM has saved
these CSRs, a nested trap into HS-mode could overwrite the original
trap information.

I'm inclined to preserve both CSRs as well, along these lines:

     /* Entry */
     ALTERNATIVE("nop", "csrr s1, htval", 0, RISCV_ISA_EXT_H, 1)
     ALTERNATIVE("nop", "csrr s2, htinst", 0, RISCV_ISA_EXT_H, 1)

     /* Exit */
     ALTERNATIVE("nop", "csrw htval, s1", 0, RISCV_ISA_EXT_H, 1)
     ALTERNATIVE("nop", "csrw htinst, s2", 0, RISCV_ISA_EXT_H, 1)

I've run some basic tests with both changes, and it looks good.

Thanks,
Zhanpeng

> Thanks,
>
> Cl=C3=A9ment
>
>
>> [...]
