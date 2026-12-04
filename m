Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796385091;
	b=P66H3z1FhusjDRnJPWTQtXDBqcxulyTk50oVu6t/DM6kf2uGBXA3D5j8/apNC+08pcsg
	 Tp+Gci4R5KJU04866a/tI6zd9+0bZBAf09lNlVEodZqSDfjTsk+AHHyxg0RZQUjM3tlUB
	 Z5z79TP8U0juntjvFOyUdQKOXyHCnCWoa5hR33ws9sBs+KpFa4np3eReO6Zz42WWNIBMh
	 I0ukYIwbgGCt7n8k/tuJgS7cc0/w4JIKLZxpIZnUYRC54GswLY567rB7DWcpP7UnwONGe
	 9ekTG9gzewXQjJA8EJ5HZqwxFSjJxjrGgCznChkgh/avCabXptaX6vdqMh7zcB/wI0g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=yOk7ZgSxjmozPJ1iU1kSpGu6AILC7lgaUSNf+4pzb3c=;
	b=ftv+PN0J2o7+/exIM/M9YZb5cBkU1aWLgiIkZf2C89ynsVI8LjxKfZoOE8xWifdV9YSN
	 S4+Tn0Cz1MA9lg4/tu1yrfnjbvexM4jd47sB6JomdHG44ywQSkABBv4/uRdvSRGenKFfn
	 bsigdlwDFoyThfuCCmkNrcxVrhU8f7fT/8uuj0LDlYWI4Buh6MZKiVzfae2l+pDzYYzhz
	 eiYv48c5vVpt8vytWgQvSLR+rnQaHG0+lrmYn1+oOHnYmGRzsv//A0ll1lgHnmG4uND7y
	 HXvHH8Yryzdl0uAhXXkVXCNlT7DhItTezVZhLYVwF1/pF9C0NjzLjH46yYXF8jb6UIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adV+FwAx;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.128
Received: from mail-oo2-f0.google.com (mail-oo2-f0.google.com [74.125.231.128])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5F8606A322
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 11:51:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D5F8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adV+FwAx
Received: by mail-oo2-f0.google.com with SMTP id 006d021491bc7-71af372c22cso111862eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 03:51:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796385090; cv=none;
        d=google.com; s=arc-20260327;
        b=Y7qoLa4Hlnd21LoG45Ix1F25e+GDKUd+wAoz31aBJBBEtv256QGciR/jmblWkrGXQ7
         Q8VUhv88zwHs5RN3R12/EaiIizHYIfvpEz1Oug9T1b4+/jj883X2wdv69hRKm4sKDpI4
         +jhSDkc6r4PJuoUWpfw7VmYnnHgqpqGMiEMFOa3LCa7Kdixj71kUpS+3ZJ2ZQh+h23bl
         vA9Bovd4uU4ThFbfZP+0iihxp9hAKCDXECpgfamptwjYCqx1negap1HQ/d+js9GOCiMi
         Pj3j2y0iFkKj1v6XdDkR9Gq74Kd7tH81tE3AMyDqDFtbutpB8dx1DQpNODB5jvLRz3iD
         g1zg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=yOk7ZgSxjmozPJ1iU1kSpGu6AILC7lgaUSNf+4pzb3c=;
        fh=wrfj4+KnQS+5c8pVv9A58DGxAyiLp87WbKaWAd1T1pk=;
        b=Oo3e6lj6QG6C08CF4XRJNfZ+NSLIRzouNh64CoCI6mV6JJAAsLC1TLozTxMdllGrx4
         sVFpJtrDzG1COYY6AgqBMMhfBWyeS2p+EMplAAkdDf+5c10oOTPB3dAJjw56HSjOINyq
         z2EXjIkh2UieTStwlZ0y08SW/l28xB+NZoxArqOSiz7iYRJXF+GNOZY3Zayys/tSC//p
         2DOv32k2FWQ08EF1p6XzGJy7yAZcCVqPFewdGz51EXxyBBKJhL7j+Y7IXO3YCfrMHtAr
         ZkYNDx95SqKxerX3bRFYfZL9nqjP1Cgv22dPYjGo97OGHO/fjIWZlqfFeTVkOJXchc49
         OAjg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796385090; x=1796989890; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yOk7ZgSxjmozPJ1iU1kSpGu6AILC7lgaUSNf+4pzb3c=;
        b=adV+FwAxe1G2kuHq/SG8Kv9OlImO6wAFM3+UAXrlnV/tdSBK8QWQkJn10NgxDODQVG
         BXT76TniOL3fp6b4uaFM6Br+WD9HoDOy+G2zakk5Y6jMjOTUEPYTJsjf95O2gvUhC0W4
         DPGp2LSl1j3ghu5qpb76r/3aqYS5l1UV5d66s0lt0hzQUocB6sLxDQeeUcJ1K9T/mCP+
         oa03jchE+kqTP7dt23m6KcCEZAYeWOI2j8SpEHX5GiG6LPt7G4Ii7hhoFD1XByLcqACG
         I2dw8A44Eu3YxQE6iV8+8Dqtrh7vCxZ3KNu8kJJrmaLXQ0cfKm786H49faorunnZ/nzQ
         MPAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796385090; x=1796989890;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yOk7ZgSxjmozPJ1iU1kSpGu6AILC7lgaUSNf+4pzb3c=;
        b=VfwZ03urU/KPPH8U/ZbqldbeRIiUfHC96DOmGHr7OATFSAy6lF1kUXpAnHPRpDrPTT
         XfUFk0uvkKwWUgP8/MNni04k8S+5JQfNkX23ZXKEmUNuvSIVTmm8CXt4mGB/SjQKX4XD
         ycIMHg5uDPpC0c/r+jBH/or7l0IM3lrEdZxr3Eit8dQsq2V/ENVCzjr1bE4FZIKgjrhc
         pY/aek+U7SdiWXiSFc9BNS3/M4XTY872CHo7z3lcfTbGVAFjN0bMJnhOEDONcIXiC+B2
         2go2GOCYWseEPH+WrqbwlY8yjLLWzWpde9HRXYYqNv2k9Xpq4B/3dJstyhg9aJyG5G/j
         v+Ag==
X-Forwarded-Encrypted: i=1; AL+hErEhJAKFZhcaTSnTDQ7hDNSZ8DRGAZSa59onDp80mWScYqlW+V/U/7zEq54aMzUvZKUSwVNsowAvmotFmTw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8ahcdMOr26GQvYpzx7OmGOdVu4Cwujy1ZsWdJli78EJTbbNnqF
	mhdWtevxkZD+vCTXOdYMSpjvchxlh3n9vqhyfEj+Umyl5wFjC64ECcPaVSbBc81HuoQ/dixPAaO
	jUFhZgbWVNXaAHyqeBGWjCdiF5MkwH2w=
X-Gm-Gg: AZFdTZfxxxKegxFnyibx3+ywfMC2AeoLk1aDyQSo6dCunZ3j6QN2XB0nsm8NmTYu90/
	Wy8iWxDsS69GL1n7LwWg9RajONNoypekwcebZFW72srLUiEGnReWH/ai1UHEe/iIaagyjJomeSY
	DeVhaDCQd62nh5/maMpiv/P64bnn6z5hLPkJzxdsEgSGgIWzw/JoES3biQjdhYRivtUnLoyC9Fk
	afCBmfVmTaNa16Tzfa6dPpx6jS9yYFJGiWidArfY7uyllhHHv7LfDDCTpethNIbI7Mzj9vba3ID
	ZBVZ0yIsCR8R6Y4pMWCvGObaO3LcxWyd59WfUt5Jel3LzPEECYz88p5hkP8r3gT0d8jH+pj/ljU
	hXg2pJcVIRKQczw6VAqu6jsqxeZD7UBtCQ7QAa9EoAHODpIFWubakVKjYM1i1tXuAXsekzwERZG
	suqShyPrvmDT0sa6xrt8SRY9v8Q4IzyOOgZLmxYl7YK4OJv8zfFWUk
X-Received: by 2002:a05:6820:1355:b0:71b:81a5:8bad with SMTP id
 006d021491bc7-71bf21b0b97mr1239688eaf.87.1796385089899; Fri, 04 Dec 2026
 03:51:29 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120101439.45490-1-dennylin0707@gmail.com>
In-Reply-To: <20261120101439.45490-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 03:51:17 -0800
X-Gm-Features: Aa3M54pB87W5juyFdpivarpTuxw6FgH4pU5qoY8lOx5FHPdORmCCGI-Bu-ZVfGs
Message-ID: <CAGEkeHc8dtJSwCe5JW5tNejC2CTAtNFa=B-_hAT7xi1vuLV29g@mail.gmail.com>
Subject: Re: [PATCH v3] pps: reject N_PPS on pseudo-terminals
To: giometti@enneenne.com
Cc: akpm@linux-foundation.org, linux-kernel@vger.kernel.org, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, "irogers@google.com" <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 20, 2026 at 2:14 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> Attaching N_PPS to a PTY registers a PPS source even though PTYs do not
> report DCD changes. An unprivileged user can exhaust the PPS source IDs
> this way, causing registration of a real PPS source to fail with
> -EBUSY.

Andrew, gentle ping. This has Rodolfo's Acked-by, and it still applies
cleanly to mm-nonmm-unstable.

Ian's info.echo fix, which Rodolfo acked on Dec 1, touches the same
part of pps_tty_open(), so whichever goes in second needs a rebase:
https://lore.kernel.org/all/20261130225404.97988-1-irogers@google.com/

Could this be picked up?

Thanks,
Hungyu
