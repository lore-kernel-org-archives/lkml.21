Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797603811;
	b=3IN5eJjIrZiMGKc4NpJf9gAOwKeuvAh24dU01CKtf9tllGS6dmRA0p2PU1bsooumoJlJ
	 wpLvR7XI8ScGK1dUAEJXZuOu/2aozOEnmLrEeuvId787JZj/qjIdgRqkq4QHYs8tngt5d
	 Ryhb1mKp9z3mPBP3Lpi3/l7F/L8PMsRyv/CWpnLOXuZeu/MaFkCJD0GsOUxJ2MLk6j7aG
	 baHBboRo2WpnIIMP7FFgDCTtSLOxfgIKLmpUdWtsmhY6u4Au/x4F3hKeeu6NgfYzx/Nks
	 8YdewJhPqdI4bVWVy12D4Y40GJTEiPyZRDE24HC+dYYXL0TF6heIsfkZg4a+wWI/GSg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797603811;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=1ywNoeIlI+LXuYofzP4FCnARuyK1CSsoLGJ86fXy2W8=;
	b=l2CeGl42uNzNqQ4/3wm2VRI9BbVhmBUdyyXgD/XXlhtsdJLzPqb7NTEJre9uR5Gv9djM
	 5BFElMJKKx+DN82Re144JSNZ2CXAYI45wF6T00FH5ZgdNEH/Rnfanxpq3RYHLtyVtv1kw
	 ukVuWwBON76nQ+gEr23i/5vZ22SmA2GfddRfnpTAAXaA9i2/Qy+t0Ih+TTvVwHzxnyTWv
	 h8X038G7HxvXpGZ2ISGe+qdJ+H39sdUfFIjhdgEWQ5En1j7nowxlIrouOCAG+7hACv61o
	 tI3WMEJL3fjqUx5f24pjgOEAdiXufPkMkWgycyot8GKG9rIzGLtqNfIwoq7Yhzc49ZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lRTDpm56;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.41
Received: from mail-ed1-f41.google.com (mail-ed1-f41.google.com [209.85.208.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62569606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:23:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 62569606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=lRTDpm56
Received: by mail-ed1-f41.google.com with SMTP id 4fb4d7f45d1cf-6b8b20b2538so2314512a12.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 06:23:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797603810; cv=none;
        d=google.com; s=arc-20260327;
        b=eQuESy9lOzlS5xslgDVvnC3mQsROdk54nqfeAJc1LHlHo9E8v3k826tBVUhrOQHBXT
         Ef7MHdVf75w/Y2ZHTEnWlJP+VLy0D0tZylRwpxsZz+N8ZPXkN6RhtKpqUMRy2zIr2uLA
         xeayz5HquJSwa/0sFjzgPrT34RjXBOROYThv6K28SyYRlboFn8rFGcpA4rugvFA0CW+q
         C0y0uXfsOQuKfUc/1DjrZ3frvhZ1L/x13gMlxjeOQ3Vw2+bDle6Be3q3/1rOscaq1Udo
         UdMvymSn3O0R7lnHgMDZUf5GXRYmIrZ4TI8HbeWFg66HUF6OIOBFjIujQoLCdTTtx6vf
         fYSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=1ywNoeIlI+LXuYofzP4FCnARuyK1CSsoLGJ86fXy2W8=;
        fh=xA3O/v+12lKVyLBjryILBRGMI01JhZZu63AVZVw/2F0=;
        b=jmoNmNaCMNm92n+EoH811E6HTc/T40Pzx6SD6zI1QDI8L7fkucWAQeq4uE3TgB05Yq
         G42nK3ZnqHsL82UikHkspHATYFnyunVoA+1xYBIr5QLJL68nR16B99Gs5zrurvAQApvc
         65t0cYSrmLyE4B5mcfbGtg2m+TSwLbX38mcZ+iVLT08pz8QhOnnu7C8eQtyzs217DeQk
         X0l4wqsxOB6vitFrdwg89Kudm5R4IF8y+82yaO98eT7TkOHLIK8Ak8M8Dumb5r0nulsR
         iWRMrWkO/gSyTA6HGyzk8drW2TVaOBziMR2lRu7zGzD7ZDp7suWH5bwYle0TI076UDw6
         4RCw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797603810; x=1798208610; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1ywNoeIlI+LXuYofzP4FCnARuyK1CSsoLGJ86fXy2W8=;
        b=lRTDpm5672K16XyulzBaRbXm+Uhjvh+/nvY8pR/qIWK6RYY1CnnLvXmU05hYDIzEkB
         raeD2BZa8HQC6NvPwO8/TmoPC0YeRM8OJHP5ePTCX0Bmvtrb7yfYmWWf+tBFTEq/WsSu
         lRj+7tFYOWwaXBQjlRFKS+YnOU3U7ORnYfXZzpYHeCQwcZ+HzPF6OUSatYd4C6f/iupM
         kKiA9lUGFVrmh27Bj/MI04nx8J8JUYHigoIur5EA7vqO0par2B8ajZd17UNgzwaHdLQ/
         d8GCPJ+pOncvtTjxuMjnC6FLf6l5Mbk+4LrkU26kzye0zrBRJ+pU8E0BrmwhyPEusFUg
         NGLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797603810; x=1798208610;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1ywNoeIlI+LXuYofzP4FCnARuyK1CSsoLGJ86fXy2W8=;
        b=FJftRhjfxrR9TmsKkfOhK6biTM1Plnm/fqpoNUapmk+/jTBb8qrd0FywvocbkjW5Bs
         MOKzqLGcOfz6iafOEFqr+CBcL+EnkEXXyFQJuSEAL2A+HdfymEpxklckGxvxGpy9Vd17
         +dJHm+a47GXOp4MD0fW4KteWJZHlm/kcErV3roFXiNlMjUv4qVO5Sg4CuY+pd+iEYNma
         i3Av4SSG1+J/xFVgpPKqaF4X3pUHllWKcTWZmAU40HQ6fJr0gybNzVB2y8fG4Sx26OsV
         /naDvFr0j3gDKukj4FiZwNauSrBEHyFHABf3FowOXwolcNsoITxv1fQSKM49NjA/mv61
         5Yxw==
X-Forwarded-Encrypted: i=1; AL+hErHH+eK7yOjXjNF60WGQaqR+VTxcuOyXAueb5g7Q1xno+1UtT1qXfMfPyhYnBx8ZU0JjO74wOrB6nCRkvOY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG8NUSsH+8LG7QUO98m5Bb2aTXbFSolP5QBJyZ2V87ehwAoPKlE
	8CsnI+cvE3Gf687QTm5gtL3T1bNHhlobTI2BSR4n/sbJ9VrZBRTK9So/iuA8Xz8Wn6/03+Cu6P1
	ZC7pOQu5iCpm0aKlMHyATiQsy3UdBRa/QeXbklPAEVA==
X-Gm-Gg: AZFdTZc7gYtcrEGQcf0/NFGcTfcBHaRl+yzo+g8d7e/aym0jKQVbayHd6TsJU+xsILW
	xL8xXLjJTX0dlP++zLtwBrBAh2nua4xI538NKY8gsYxOpI5W1Fkgd7woKJoE0mVYnKDVTCOjOHk
	++vTjRX1ZXLoyJ1XbkNagMcU2BnHnaT0GKooIF83kfN3bQl8QQsC7v70PxxpNjUP6i6C1GwcFg6
	2e8SSDBDHe2EcBFd+fm7JupWFu2J6yo88XPS9sxa+GmkB6CJgw8B4+JHYdr9D30YfCT0S86EMOp
	vwOvVLoY43yeMdFJ5r+n3a7Quym5H8VwqkMmR5kVjJrFZsq9TYxrUIDKXmkXoyKgN9LRViGpxNJ
	y4Nv/Vhddp49f4WeoHhDPNoFKkW7lJoCL1g5JY0JGl35JYS55ho6YSIDpeL8umx+OlSp2bMAsOZ
	b1OyD7lQ/pIWKEUeUkXCQ8zaXerjEgVhLJH8YY
X-Received: by 2002:a05:6402:c46:b0:6bc:4a26:9982 with SMTP id
 4fb4d7f45d1cf-6cb35b4d270mr3433654a12.37.1797603809409; Fri, 18 Dec 2026
 06:23:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211141119.1442608-1-vincent.guittot@linaro.org>
 <20261211141119.1442608-8-vincent.guittot@linaro.org> <20261217153818.762639-2-soolaugust@gmail.com>
 <CAKfTPtDTTvTr7Z=mesXO8fSYG1O-DHbEPTBNGw1o8qRCqT-ddg@mail.gmail.com> <20261218123337.1812695-2-soolaugust@gmail.com>
In-Reply-To: <20261218123337.1812695-2-soolaugust@gmail.com>
From: Vincent Guittot <vincent.guittot@linaro.org>
Date: Fri, 18 Dec 2026 15:23:17 +0100
X-Gm-Features: Aa3M54q3uY_nin7lOgF4H3u7wQVfOk7C1PpIeVU6WE5EpDo1LTo_uaoFBCg83Os
Message-ID: <CAKfTPtAayVEUXGjTJ4bHjm3JNpjjkEO8U=jLjFsk7=XJqxeQUw@mail.gmail.com>
Subject: Re: [PATCH 07/20 v4] sched/eevdf: Add min slice check when selecting CPU
To: "zhidao su (Xiaomi)" <soolaugust@gmail.com>
Cc: mingo@redhat.com, peterz@infradead.org, juri.lelli@redhat.com, 
	dietmar.eggemann@arm.com, rostedt@goodmis.org, bsegall@google.com, 
	mgorman@suse.de, vschneid@redhat.com, kprateek.nayak@amd.com, 
	linux-kernel@vger.kernel.org, lukasz.luba@arm.com, rafael@kernel.org, 
	linux-pm@vger.kernel.org, tj@kernel.org, qyousef@layalina.io, 
	christian.loehle@arm.com, pierre.gondois@arm.com, sshegde@linux.ibm.com, 
	kayracizmeci@gmail.com, tim.c.chen@linux.intel.com, elif.topuz@arm.com, 
	qiliang.yuan@linux.dev
Content-Type: text/plain; charset="UTF-8"

On Fri, 18 Dec 2026 at 13:33, zhidao su (Xiaomi) <soolaugust@gmail.com> wrote:
>
> On Fri, Dec 18, 2026 at 12:14:07PM +0100, Vincent Guittot wrote:
> > For the core case, we have the following ordering:
> > 1- Fully idle core that fully fits
> > 2- Busy CPU that fully fits with other CPUs of the core idle, i. e.
> > single CPU mode and no reduced compute capacity because of other CPUs
> > runnig on the core
> > 3- Fully idle core that doesn't fit uclamp
> > 4- Fully idle core that doesn't fit at all
>
> Agreed. Matches the enum: ASYM_BUSY_FITS is -6, ASYM_IDLE_UCLAMP_MISFIT
> is -5, ASYM_IDLE_COMPLETE_MISFIT is -4.
>
> > All idle thread cases come after all idle core cases including misfit
> > cores which come after Busy CPUs with other CPUs of the core idle.
>
> The comment in select_idle_capacity() still says the opposite:
>
>         /* "This ensures that an idle core is always given priority over (partially) busy core." */
>
> is_core_idle() only checks siblings, so a busy CPU with an idle
> sibling gets preferred_core true: ASYM_BUSY_THREAD_FITS (-2) becomes -6
> and outranks the misfit idle-core ranks at -5 and -4. Maybe the
> comment should be updated to match?

yes, I will fix the comment
