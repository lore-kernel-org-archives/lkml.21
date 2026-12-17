Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523027;
	b=LzHdPa/GiM5VXTMY291MDm2x5p097s6OKHjhku8iubYAnexglmtpeHpPeEfqB9htdeAZ
	 EjJhTVZwHmwod+Qr4tS/bCOsxzGTEZogPrSWtrEegXt8lEicLlGuWXaKx3lZeYEFQsw6f
	 LPQfV/PBRJVUWMPNnSbyEbavg1ntusOTocE1PPJCQMP3RIpiV9b1Hrqc4+rBQh9c0P35z
	 f18aH+8uL0BEiR1bW1EGcycgw/fX9KajsMRMETeTLBV0fhONqJSBjvgizcekW1UhP8H3d
	 NIdXH8a8ruU3mcPday3eG0DLyRyqWLx7xnQIbsLJXE7MvuOaL0LKDSs3CfS7THTr62w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=khjH7nWwV5QydN+teRk5U0fcyUKn++X/9LLHb5OszV4=;
	b=TcovGKwnU26yiD9NXxo7FE21IW6Bh7bm44lFe7FB8S/do9rEnZz7zEg2PgAlM8aDi4qH
	 3VLHfV9G6ZItJpfwMFGhSi6sxLDcPCfVkkU3wI21dJF9lpbs7gUAXGccUXtP96UcdfVgJ
	 p3TtEzk+XSz09Pc5P8GwfyRfOMQq9caAyvpxepHJV12Yle8M3oNuaCpihU1hJHgYESWAO
	 qbuW4zgaTi+Lgv/rM8xXcjICw25ZebTfcIocvvdG12d1T5Vg2TvFa+8IvtTbDggYpkTHg
	 nJD2nGlo1TttfFMYYFDbcmImWKwT0MmxYPbyawed8U0NM4U5qTiWGIa23TFA7OfJ7tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Rg6+EByo;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D878606A323
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 15:57:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D878606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Rg6+EByo
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so8017625e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 07:57:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1797523025; x=1798127825; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=khjH7nWwV5QydN+teRk5U0fcyUKn++X/9LLHb5OszV4=;
        b=Rg6+EByobqCyUZRD5Rws8JKz1WZNzzN+mzQVCut+FotbvAzsGI+9AG1A0WBrOEN2qh
         3QsFcT+ztOik6gn2+M4cRMix/CBK8LpZUcJGubCloCNZI0G31O4208+bGEmVRTwAT5mJ
         1IfwsDMZkPVvBcTkWjpAzksqgAPnGn3EUaD2qV0XciFptCPm5otCGCUr6H6nAk2ky69T
         u8CxY4dVY89Poskol7Aps+rWnBfOO4Vex9fK+QpbzstX6KFYz/BHJ80Ehlgs/uIY3MU7
         3B1uN3PZX/MP3jHDano6Qz+ivJw4zfRZRXaGDuuVDBLck3vdE4qxuKc3UtIWUgY64Z8l
         XdoQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797523025; x=1798127825;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=khjH7nWwV5QydN+teRk5U0fcyUKn++X/9LLHb5OszV4=;
        b=y1fZzTqblHvqnmb4kPz48kwvnoS+1rDmvrMS9pmo8pYNxvwfsiTA0gW4NtX52jLo3N
         hHkoX/6w9hpx+8lyvGeExFq39tB+ScPy0rWtXl+Hk9XVXl3mScosGKoaT7kN3zUO5irs
         R4Bq7XAXCMGVJheh3b/xAo85MtEelpTVEUa3+4kgwuGB5WeKdSykkt3P4lLUi/zSBn6F
         C6Q1Ee5MrNI1p1GtrNw7+mEPc1Q1lXRIdG5w4CcWO8FnJVKz+TkQ7BNf3Yqc1o0foYQ/
         ybbOAUzstC1LyLyKlnCpJX8McTxYLHAJoF7uPLg/00t1gWf7kmoJZgmXCsQe6JITRLWU
         +yng==
X-Forwarded-Encrypted: i=1; AL+hErFlUhr3LgVXmxz5QKIK4ABtttVV2/jDKfY5HqHo7MYA7bygqq2TyIVxm1CEnOfiRg8y71FK+bzGSRGJsa4=@vger.kernel.org
X-Gm-Message-State: AB4q+uF1K4nZO1YvLaPKXZ6lpNVLPNzyHyqtPFtmJHAmYJ3+BPE+WvsE
	Q1/G2w2uLelzpZJBgq8560U5bSflyX8gW03B/DgVbh9w0f0+Y/W/tWn3EY1BMAxCA1Y=
X-Gm-Gg: AZFdTZeFyXD2mxeld5wl/z2jLMgmnxPcRVhJ3JNQMbA/cDqIsuD0xMliWv9dGMG8N4g
	GhIsZBhg3drvmSndtW2mMkxga6yZ1Qv+EG4pH73SrmLuX9/Ga/OS/QeSNCx3V7uu1xrtHFB5xiS
	hYuZ5qYST90XQC3tJHzOtA4aMRxLWvABQaGU2+Bii6u7jSOcb8norwV2Rg3SXdxrCsBIyFfi1iS
	1v+pPZlrdIKNbxJ0POmIV4srWopRkMcv87eWvghTVnRABl2MHt21IYaMS/kIlHyAk7m00ejU0x6
	eDri0Qve5GuTGFJ3YyUQ6EWVmX0Vf9A8ZufIE4BBQZtGBHxJwm1FJyw7t8PrfZUZdmt5Lyd55YM
	sEEaivp3NJs8H+ewQ9aVPTLN6zsjNF1EAYcrJC4lVx9LS7xD9fe0g1wZcqOfBpaBeI3J3Nh247B
	LZZ9hmzim0X7LgLa90xF8wj71HJqhjCVEV0gTtIoRiE7BLuFK6RSqNGbKC9IGu3OwvXycID93sZ
	1wVxUTDJ4FtKmSjfkQ0fC4zc9zZMLz6MIY9rqDB9L8pu4s3Posj8S406ZmCddBxQXj+RjWC9fnQ
	5BjY1VM/gArNmdF9iDTVzLBXfpTAqS0os+ao6sH752Xja6niVzYuGowPHCHk4weK
X-Received: by 2002:a05:600c:e552:b0:4bb:d58e:eaa8 with SMTP id 5b1f17b1804b1-4bd9df4b2dbmr35025795e9.1.1797523024927;
        Thu, 17 Dec 2026 07:57:04 -0800 (PST)
Received: from localhost (109-81-27-207.rct.o2.cz. [109.81.27.207])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bd7dbb6sm213140475e9.1.2026.12.17.07.57.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:57:04 -0800 (PST)
Date: Thu, 17 Dec 2026 16:57:03 +0100
From: Michal Hocko <mhocko@suse.com>
To: Josef Bacik <josef@bacik.io>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	David Rientjes <rientjes@google.com>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Alexander Mikhalitsyn <alex@amutable.com>, linux-mm@kvack.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] mm/oom_kill: don't trace the raw value of a kuid_t
Message-ID: <ayQGT5LGDUO7VD3b@tiehlicka>
References: <20261215-b4-oom-trace-uid-v1-1-848fe92db73e@bacik.io>
 <ayP_t6sx_bRHmOWI@tiehlicka>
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
In-Reply-To: <ayP_t6sx_bRHmOWI@tiehlicka>

On Thu 17-12-26 16:28:58, Michal Hocko wrote:
> On Wed 16-12-26 15:17:53, Josef Bacik wrote:
> > The mark_victim tracepoint has the raw value of a kuid_t, which only
> > happens to be the uid in the initial user namespace.
> > 
> > Use from_kuid() instead, like the rest of the file.  No functional change.
> > 
> > Signed-off-by: Josef Bacik <josef@bacik.io>
> 
> Acked-by: Michal Hocko <mhocko@suse.com>
> Thanks

pushed to mm/memcg.git oom/for-7.5
-- 
Michal Hocko
SUSE Labs
