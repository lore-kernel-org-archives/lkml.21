Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796386366;
	b=Kc4bWh4WFEWreNPiIVjSU5gfLRlWDOEHjrywr+HNS0IRd17CutqKP6U3xXbJLjYkeh66
	 4nKDlh19Z5ughqyL85UDSqCRjxrDpM/6EBQw9IfJVimmcf/HCqNoqddt401XhcwlOO4K7
	 BOV4B4xKhDqfA0TTwA6gjaW2NaUOlz3siYzTH15M/hnnP08KC96zYTCMgSataJysI8wUl
	 xDM2BkZU4ZTyY4TB8LZ5YNCGElenYfa7nozC2dJmsNOXLSpwKGnvm+S21kPEtCD46h+nX
	 Y4myW6Y4o33jgMRDj51zogivTE1Em5YO2q56HeBiPcuRFGaDHkDCseab4nPawUIuDpA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=UK6wEh8W2XrWW+xK4OsRZ92luMyvQfvaMh/oOMcryR8=;
	b=ijb9DiMRv7JyWRZyxM1x07AYc0vqp8zncEXZW7usHXkWk+H8SwSi4HzX2guDljihSrjQ
	 HHoO6GkPJv3JAG81yLvnpUEYEcSdAI00cEU+9BXZSnRvTvA28R7l+XsBbGIBCole/WMjK
	 jWneS2VGHGP/IpX4AdMzs6brNK0MckBksAU9TpV4sYXRD7YFxT4i+xeLptnGSIXPSKd85
	 41yKnW4xFb9824Xjr0q1+BQbdPhzvD4PCFix/pXgmqtlmw5yzncdx6U8XSNewWrq90obH
	 s+eUXcLzJNtqiETBlRQuABYk9cTieeCe8XAT7Co2HlFTd3bQnNBCGmWOSDFxm5pl2yg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3egL7HX;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.231.139
Received: from mail-oo2-f11.google.com (mail-oo2-f11.google.com [74.125.231.139])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F585606A337
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:12:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F585606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f3egL7HX
Received: by mail-oo2-f11.google.com with SMTP id 006d021491bc7-71baaabbbb1so220252eaf.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 04:12:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796386365; cv=none;
        d=google.com; s=arc-20260327;
        b=mCgls9QEYHWnu5IlHbKqvVJi9+IZfGEczDm5iYr5Nn+/FiaBf0H3nrsfNfBM6N8rYY
         0HlOkC7V2cX0TrzMY57b0cMt6Dj8HsXEjiRHBXZ5UbzctmNEAsqneYiRVfJrsHPBDUqB
         aLp9c3dcz6QzoDtdG2GqZFU4BHhlb6LKe2J9NBPNnRTB+DjSVKWW7J8mpJ9bWrd9WZCq
         dhEmVnqzrkKfbI316zGRVLr6iRzI9m5o5td+t40i/qb8XBqI4ZITq4ssCb0kzQMPN0hC
         tc3kjCOV5kdN6AFkliB5zzMSCPWQ2RyfyMCKTssHnuFVDy1cNavqtpOdJyGhjjHRWAFW
         n/Mg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=UK6wEh8W2XrWW+xK4OsRZ92luMyvQfvaMh/oOMcryR8=;
        fh=xGliy3L2nPQZX7t5wVAbCB+KEG32bnZ9bUaTrIr1Ako=;
        b=FqfcElB4Y6f1GNZzR9NvTbowiR4702NFflI4AwD7cNUIMsmoUObLd1TG5oUqPgfg47
         a/KKwvR3XJPft0+KngsaL3jsazcVnSWIhkrhn/V+TgciJ2TBnwWEoZmg7zxTqROPf311
         2aoVk845qRyRpCC325lnaBlp2pAze2ZrqLJ/Y/CsJSjIkZO3amX/hSfTGu/gzNPCC462
         vZ+7ksDoYqR/b5+lOjPNkqVC/NZ/QGeQ8I9jfvhKrIsXrj/Hr7B9KET713Mzeu+rxnVd
         WSkmehxAkZEwI0TIzh3l//hB7o1IfIlpgRs3vcW6/16xsmsqlvzmYGjBYQUb3yPrq0h5
         lnJw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796386365; x=1796991165; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UK6wEh8W2XrWW+xK4OsRZ92luMyvQfvaMh/oOMcryR8=;
        b=f3egL7HX7D7Y/bxXi3rAaZPdfUzvE8rzrO8opwWTQOVQzuX4O0dGMaWPWtMjWEDol7
         LzSI8iPB4nnXLyXCL1gXR5FvYgfTxDjWdjeKz26GeLPDyFy9R9YUB0M3YWRxaTFyInt+
         w7mFxR+9uSowtqzuamP4cWZrL/wyPGgRRO3cQ41UfOfY04rRORgmWIBqjWKa7wqtX22A
         Zd1vOtvMe525+Tr3fIidd1tgsmIFymlt3d6lVe9jkoSU6rq+hroyc2VGy8rWhFeFzpMb
         VVy0LRHX0rXEExHn1YOhManzGSxzK01+WmnbIzPlXJmQepZKavYxv7QO7gSC0lMUz5h7
         TLYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796386365; x=1796991165;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UK6wEh8W2XrWW+xK4OsRZ92luMyvQfvaMh/oOMcryR8=;
        b=wH6dVI4MduHEALOPGJ+X5LiVaPbvs+cY0Bhh7FfI642HK0Xc9OyN23QL95jq4ipXXr
         mLsBzr5UcIKRle0M5RTI/2SHKpj+3Zr10/qX+4xRzgp+g5A3ESF5/OXSqs2/jXuwqxhM
         fMeKJAJdZnlvlFLxjlJzeRC0X+p47s+Bdeb+kt1ywtPWcYRFDRn6yQtazN3K8/PtyzGj
         NTHD7IS545w2M30QKctA0NMNYSWnYglYYb6uP4r4vejWTqgXltDnWs2dC+B4z50+9r7A
         aU0AMQAIO7ZYC15FyoiI24wEn6zhdN69bGDKjx+YtMv7V0AMI45S03QYQgtLU07uZCbV
         iGOQ==
X-Forwarded-Encrypted: i=1; AL+hErGAUjCDwJmwZ/6Jvg5bu4pOIH4sValI2L2kbxuYb3USSG3y2qaMZkUvrQrFHAmahQWdT5r5svecgH08u9M=@vger.kernel.org
X-Gm-Message-State: APuU4Z8KbaPAmCjCPQ9O/stXspQWBB1JrVqu5nh3Xxn/P/PRjZfVZFsH
	+NSPYzi3d5UHFJEhTAIWW+wHoj4DbAj+HN9KokIWkJKMxq89Otbo3XJD/dFTahh1SJyHdKqJzJQ
	BDnRES1cut3e3nF2n3PsZUxvZ7W0Yw6E=
X-Gm-Gg: AZFdTZeGKUC2PMiiyZ5/FoG6IpmTomeRc67O1uc8LBWYshFIp4cuT4byGeYKu8y5kEw
	nsQ3gbKIGrUrYV7PvDnMc0qn9WsDVloVjtW+DNdVfBL9kqcGNc7lUYHGNa6H704pEXThrzChMti
	a3B9yfegzaZzdvae3aV008dxNcqlD/DL56XPXZGgJqEOXlHh+KskLL1/k1pB8VRaWlI1INXFsE0
	tXwVXsFhyiI6AQBDuCGmXLlIwvUymCMp5CovmPtP/EcQivWJHr6opEXpExk5rVXWsnGW+Rd7AaM
	mPzAFYNhnkFOKB8u7V5Xqz8z8bVgzD5swx98Zafihkd/ZnvDDmjEigbbzwbXq+wjUn6aaxxeoUB
	XsYZ33H3f+vIXeDpzOeB/AnpznlL4xzzdnidTZsKdTs78v7dU5i0+gTDmW8WxxqHnZl2jvzlzc8
	fCkcrK4UTmOxWTgI3g41Pi+0b9agW38Wqw1/lrqSKnPne0/6rVuWVe
X-Received: by 2002:a05:6820:617:b0:71b:44d:4fc6 with SMTP id
 006d021491bc7-71bf206faa9mr1511820eaf.14.1796386365297; Fri, 04 Dec 2026
 04:12:45 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261120153939.81178-1-dennylin0707@gmail.com>
In-Reply-To: <20261120153939.81178-1-dennylin0707@gmail.com>
From: Hungyu Lin <dennylin0707@gmail.com>
Date: Fri, 4 Dec 2026 04:12:34 -0800
X-Gm-Features: Aa3M54oaoVrSbR41ilh7iNRHX25SJpk1IMk9bouVPI4X0pZIST_AtcEl1c2rs8k
Message-ID: <CAGEkeHdbSPH1aUPKgMUVjZc1t5_NkyQjysW5XSnJJ0BKkhBkdA@mail.gmail.com>
Subject: Re: [PATCH v3] blk-ioprio: check capabilities before promoting a
 cgroup to RT
To: axboe@kernel.dk
Cc: tj@kernel.org, hannes@cmpxchg.org, mkoutny@suse.com, josef@toxicpanda.com, 
	bvanassche@acm.org, cuitao@kylinos.cn, corbet@lwn.net, 
	skhan@linuxfoundation.org, rdunlap@infradead.org, cgroups@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-doc@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 20, 2026 at 7:39 AM Hungyu Lin <dennylin0707@gmail.com> wrote:
> ioprio_set() and the per-request I/O priority of aio and io_uring only
> hand out IOPRIO_CLASS_RT to tasks that have CAP_SYS_ADMIN or
> CAP_SYS_NICE. The io.prio.class cgroup attribute has no such check.
> Writing "promote-to-rt", or its alias "none-to-rt", to it changes the
> requests of the cgroup to the RT class.

Jens, gentle ping. This has Bart's Reviewed-by, and it still applies
cleanly to block for-next. Could this be picked up?

Thanks,
Hungyu
