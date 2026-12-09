Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798632;
	b=1lwnKOUZBagG4jm5gdwgsgpc70zVffY8Bvp1zEZqbb5eQIatgbaLtzSH4NXDwTjoz72v
	 BMrhsi0kkR8a+3OlYpwNDCasYFTsMwmS79KN60JsGwoMx8XEaSSmvYEQ+C1dyqo2Lp666
	 AhWIlDd6QFTv+SNkO8SLdRRJYH39bIqAOI24j/Evrvs9/2jRTJ43tWn5B3gMabCfDKAAK
	 9VErAVI/ocSLYZWisFq0mS9zW01ihLFELuUmQrkKPC+NAq0tgL+KO6IVHkhfgucsBSgDz
	 uopBHXl7Rl9JBN/EMzUG400fmiyLu+CBrc8/txsMGEv0dN63QCvcxDEsdU/dqo0ICaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798632;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=cQMOPAbjHT/GhF3rvaJYTc8jk+Fxrrnhn/N0zmbVLEM=;
	b=f39rqWtsE90l7hhBb4buWL5zNS1hYzpmmX94H3NGhx3H2geglp/u9n3Y/415T/18Xn5x
	 vmnBHD4YnlEAK1AZC7bI6sQ6wFutiX18QeafHU3Ej2VfJsV2dcTNYyvV2PHvhxEegLb67
	 siNo5q0FIHpHStrm8mz2cnMq9cFKbnSCz2KYrhYFCSk7C8kVU2i5rK51nVwlJdxKOpHIV
	 05awEWeOuIg4qB6nRrU+Yk58y1au+JDI6u82xLK84l/2BH/Be8CRbA2FHNwmmtpj3f0Db
	 QT5eLU1Y1u+bssmDfYa0SrTfswHxmtgoOJ6Z3bPqdti4CjHRyg97IWa5om05d4Z8sjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=philpotter.co.uk;
	spf=pass smtp.mailfrom=philpotter.co.uk;
	dkim=pass header.d=philpotter-co-uk.20260707.gappssmtp.com header.i=@philpotter-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b="KN8/c3dH";
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0DA7606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:43:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0DA7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=philpotter.co.uk
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=philpotter.co.uk
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=philpotter-co-uk.20260707.gappssmtp.com header.i=@philpotter-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=KN8/c3dH
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so432192f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:43:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=philpotter-co-uk.20260707.gappssmtp.com; s=20260707; t=1796798630; x=1797403430; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cQMOPAbjHT/GhF3rvaJYTc8jk+Fxrrnhn/N0zmbVLEM=;
        b=KN8/c3dH3zhvMS44tPpLHor90ciRCFzGAqTU2wFhjC+Pv41u/0KNQ3eryLF6wZ6k0k
         v0AS2O1exCs039mOkdPiacz8ZrDsSxLp6nb5uGEBfLg9/Szqt9s/1c2RQcExEGS5xxKG
         ndkCS5UR9fxDmRrSKeu7ng3rDsnszy4ToSPL1F59hmd+6plkGHXImVDrqHIVGCpr9T+G
         7OXYeUNbcK9Q7FXO3994etU2hERwIX53mCaZ219L5fPggW+6ONEMjlInOismErO9u1JF
         SXdHwrogjGNSs5kxwP5Ws0bS+6W5sr428xVHgGH+nN2QjVmOMxV1zfCyeUg/kVbYESCx
         yeIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796798630; x=1797403430;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cQMOPAbjHT/GhF3rvaJYTc8jk+Fxrrnhn/N0zmbVLEM=;
        b=fdUjL0Go9RivpVNEX+LTZB2WrKpvff52iT94k3Ib0wFCGwsGVfX3Pf9klW4LjtwT1D
         xf/0ybQA+kg9J+R2292I78/dqtLoZIUyp8FTy+ypVgjXpmFNWnkVgP95bcLoCYZ2D+D/
         5Jnz7owcSPkiKarZMJsi5PaV4ig9mFFTpCHZWCm05iF5VgcbX7NaUHDgvaHGPE8g6v9d
         0F3+LKFPXAsLtGbelGoPD4tPf6IemLK9ayUQZE0CbdRN6rAWXAZaF3lzxhVodnNLrdnw
         xhmE6UA8A4eqQ7zp/7aaFqMTv6yM1XCo4Dc72GB9PnVwrZIQHzcLgJxJ5P7gzgKjH6Hd
         qN8A==
X-Forwarded-Encrypted: i=1; AL+hErF/EOwrUzWhEZrE1hVpSZxdGGP6YIgczSZLClFMpJeWljBx1NXeTQVoHh0u7yMFCzSJcVuD6AznmBYwSkQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeo4BSEpJL+kGwyH3xxThOMtCXgQP4e/auELVAn5Cb+DUTc7rh
	TO92Xkwmk/0bSGPuieWcS2kfudayLJ0kxBBxqpif/eAtL8wVO4GDq4D7rzWX+RiLmBI=
X-Gm-Gg: AZFdTZdwSQWu2RV+jR2SZ1y7qGWrl4C99vjl16nrapnSadt9IA99u98BuESzPukSOIW
	8U/S++Ni1G0JpjaCHWVz06KtvOOZ+AM/a1Lr4U4KFyQrijRqzr8Me/yxPAOdNCIeedxU2AHSHvp
	qXrbhmMP1/pC87fWublfEQZb7hiVPJGdcO1E30JLj5gYg63YdCmK0Q21bCvUcI08KlLUcdtgPex
	U0/7lexp2oQSrjOmiXcPp0UKGtBjVkahynWsAI+JgwBrT6F2cS5wbhWWhSAev690ZRBYgpZs9Ag
	MnxTtnd/hcVpt2YTYwppTwfMl7T+vVM22zfJ0tdjzN1eOaI4Nwkx/mIVI4riJXfgsx6eXuDULNz
	qBLkj1dTACkNKHnQnMvNHA7+3WwQDxvlTmWWiI16FNwaWj69ylkgFc9oYCRdHTN/8FRHSAINULQ
	S5w21soaTgm/8JnhbKEDOJeWNVrzlAKVpqV24cWmA4KP1cBEEUFVyce0lrmy3Q7Njfoa3Iq4ZjR
	skweA/oxGJuNNvg4uKK5woCq4GfqstlHW7atS5CEdSP2lHHKpG2td5yda+ncqTkz96IdmPr2rtT
	PaL/nBlFRR+wf22JN7A=
X-Received: by 2002:a05:6000:2481:b0:4aa:323a:d7b7 with SMTP id ffacd0b85a97d-4e047fed65amr2489582f8f.23.1796798629797;
        Tue, 08 Dec 2026 22:43:49 -0800 (PST)
Received: from equinox ([2001:8b0:df16::2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02885a604sm4219616f8f.24.2026.12.08.22.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:43:49 -0800 (PST)
Date: Wed, 9 Dec 2026 06:43:47 +0000
From: Phillip Potter <phil@philpotter.co.uk>
To: Haruna Genri <nxhoa96@gmail.com>
Cc: jay@artiphishell.com, phil@philpotter.co.uk,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] cdrom: bound the device-supplied offset in
 cdrom_mrw_set_lba_space
Message-ID: <axj4o1WQhC4BEyji@equinox>
References: <20261111224541.56371-1-jay@artiphishell.com>
 <20261208084436.71569-1-nxhoa96@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208084436.71569-1-nxhoa96@gmail.com>

On Tue, Dec 08, 2026 at 03:44:36PM +0700, Haruna Genri wrote:
> 
> If any of this is useful I have, and can send privately on request:
> 
>  - the QEMU/usbredir reproducer (python plus a small C init, no binaries and
>    no images; config fragment and build scripts included), parameterised on
>    both length fields so a conforming reply can be run as a control;
>  - a patch in the clamping shape above, build-tested and checkpatch-clean
>    against 36727e33dc6a, if you would prefer that over the current -EIO form;
>  - the end-to-end exploit demonstration, if anyone wants to see the evil-maid
>    case rather than take my word for it. That one I would send to maintainers
>    only and not to a list.
> 
> Happy either way - the important thing is that the write is bounded. I did
> not want the size check to land without the available-vs-transferred point
> being raised, in case it bites someone with real MRW hardware later.

Hi Haruna,

Thank you for your e-mail. I'd be interested to see your patch for sure.
I haven't yet passed on the original one for inclusion, but was going to
do so. Regarding clamping/the size check, Jay's patch looked fine to me,
but evidently I need to educate myself more on the meaning of various
specs :-) In terms of breaking compliant drives, I'd obviously err on
the side of caution there. Can I ask about your methodology out of
interest, and how you found/noticed this?

Regards,
Phil
