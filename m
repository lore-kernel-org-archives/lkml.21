Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797173911;
	b=2jr796HRtx6Wargaw4BxxeletmxbM41fjqVOjMtqcfQNQHjypfm958mCpkwnsuC7qyR1
	 ISKCMJsMit3s0rDkp1wSJ8k52eHCrChfvqUFvQ8mhkS5Q6ScI/ZN9fU7yQIYfaloNAmkH
	 07yKKyZBLpMiP71N5KQLoUI8mBbSjfOwbIosKGZPcv1jpUcrXYmLRiuHrmtuCW2cdoqwf
	 WIJ5jNE9anIpqH1zWZiFgl+kj/qMUyEF5Ycc8uUgBk0Z0MihZCzooptHYf8tcSib5DQzT
	 pIORZtsxF8AsWD1yvQuwaDuEN5/x9IMS/M0xLfrBB00A5QlTBsLf2MTevZT1KnskVZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797173911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=k1x4IqcUjSeFa2Or9AAPVWrNbWo6CSYibAvlJYOz8Ow=;
	b=C4CylBuV+fDn10orHiW3WE2uEKt/8KEpIqCTH+vZbrivjtaGQcRb7grh+5ShlErH8EcX
	 Yr1LTLfDWZkY7iISp84XYh/AhEVK+7LNOZ09k6+gP/87/1CA/DEXXKfirDHUDXn7b5TZ3
	 cxexMmP06Qk3Q5pqeZik46u07gTelnQklbSDxLZo7wCZjLw8Kv1odLzGMpcglAefICTHt
	 XZ0b3pVg68998c1knZaUK3tBg+BlT0HjMm29eArEou3Lm6tfXR8jlBmQ17kRAFZ3m9Ely
	 o1+z1Wr029Iuc10UpFN9IbXqZvhHc8w5Jqc2MZvSEXWVbRmgp5K9JoicksdXkqAoj3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdfWTeIi;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A2B606A32D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 14:58:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A2B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BdfWTeIi
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-71b945cc4a6so1681993eaf.2
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:58:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797173910; x=1797778710; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k1x4IqcUjSeFa2Or9AAPVWrNbWo6CSYibAvlJYOz8Ow=;
        b=BdfWTeIi0u6puxnD/7aDUf45Pf8znU412yxmknXihgLk7vB355/8Iu1sQ1IUgBSoSz
         RJ+jMbTD6y8H5r8YXzEeo6IHwyrIEuxPmLC13FHujHOTFbjz28T6CXKJfBQLx03aGEwc
         tz/0EAzwwPL1A5p+sp3q6xu/ilK0eJXn7quOON32a8iGzqYGcUxml6ZXyNGz9cteKoXe
         ypRRyn+sAxqTzRNW0RIG7AayVZzM6nhhcnaYjVNA1+r4J1+F6Z7wfswiBZw2af7tRCd2
         O0ZbcBMHBpaJCOi6ZFVaXVd/+RkkaEAbUSOt7fZrovo8K42nV3vf1lgwyFPNtf0FtYp3
         94Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797173910; x=1797778710;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k1x4IqcUjSeFa2Or9AAPVWrNbWo6CSYibAvlJYOz8Ow=;
        b=tctOhxX0hXeOWCiCUIjbzKjrz9GsYXBh85SE1vfsm+i7XF7Bl9kBvfRn8M5V3DqIDR
         QxtESh2+uR4vVFOYHraXqeMoRIFInVotbhJbzvs8AR5MT5pQVG0qLldtsTYLs++WpArK
         UILmPdE+8GCDtTAzS6n3NqAjzFlUB3VrWW74aKdSP2j6WVJsPL50WmGzdEqV00gOH28h
         WH+KCi3UN3CKPENZ8bKLJqMybg+YchnJUGcBgRAf6wMJQGmQbYo7KUDPjSV5ZuhuYQ9d
         Re1PzGuhytiDe24y7V8QcNXXBSukSphae0ERFpgSXalT/csMKb2aolIrNB5BjrTenuKm
         jfcw==
X-Forwarded-Encrypted: i=1; AL+hErH0wPa3VJ8OHdrmLiIUD70hY23uxYxveSiUrhJd77WWSNmeAljOdI0+MU6i6DlTaQvPruixgpKTbMAt2HE=@vger.kernel.org
X-Gm-Message-State: APuU4Z/ZfVpKs9QJLc8f1jd5obNztxr0EMpzgrbcJHN0oxEhv2h/Koi+
	U3PEszm2X0hf+6GOKmbBNpyWPeDP6rHLzoOoF8MFUQod2rhj2ffDsbaF
X-Gm-Gg: AZFdTZcgMvx6BfN4s4oF1p90B5r7834d9xw6vDmyVer/4KbnLcpFpBHqJe17t+/UYay
	N28ph2mY2LeHPOU9HkxCvAYO0JT/UQW8M3Wm6126mz5Dz0TxetT9W23qz47NSzprsUaj0olnsaS
	rAf3+inXLBa9afyWPteFbU94aUZJZzNlJTBdLUhe8fRTcbZKhix+vr9UWlrJld8ZhwsGIUDM/PP
	8lNYR/KPZlQX9S3TXAyIEZ5OLl2m34gspugehb3lCrw1hGDgd6Sa4l1nzCuJySR6rlX1uS2Z+lD
	O3Oz4MjXIyzo+f6TmuTHPEePjygEQfA9VuIogY50umIEF7J3bFmsXYilibyEbevV5FWEv2o92g9
	2LVkt1dqS3NU/KJWBfWJV5UWNTCMmim5sTNLokfhGDCtVRy6B6PU8VWq6dniWrnIfmM8e3xZJ2j
	jiOWHDGjhILW9ojFI1pgxFAyrGVDGMInSJ4ICIbHBcRLWr/YTvgD3h5n95cIemqy3eNrhZk8ddL
	rJVvYCUCxy01rH0zlzVTP1ItqhP5/KOOMppl6ltcWVTCNfN1ML5sBr3wcGRhQ+cMQAXnJPkDEqC
	xNqwW9vPnsSkkpvYLEfJxl3MO/ptmtyxSFQearqd5YBYPxpfiVEB8KDL55skT3eibWAMHAKZDaX
	VUrGx/SG+1sD+K9steaq4k2H98hsxqolqXStPmmxxKuZbdFOPMIcqplA=
X-Received: by 2002:a05:6820:2016:b0:6dd:9701:6305 with SMTP id 006d021491bc7-71c5fc9d404mr3764467eaf.65.1797173910024;
        Sun, 13 Dec 2026 06:58:30 -0800 (PST)
Received: from fedora-laptop ([172.245.82.59])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fda084csm3473216a34.19.2026.12.13.06.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 06:58:29 -0800 (PST)
Date: Sun, 13 Dec 2026 15:58:18 +0100
From: Ming Lei <tom.leiming@gmail.com>
To: Peter Graham <petegeeg@gmail.com>
Cc: Jens Axboe <axboe@kernel.dk>, Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <shuah@kernel.org>, Randy Dunlap <rdunlap@infradead.org>,
	linux-block@vger.kernel.org, linux-doc@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] ublk: clear UBLK_F_NEED_GET_DATA for shmem zero
 copy
Message-ID: <ax6yivwZA0cTIWIc@fedora-laptop>
References: <20261213140524.2c30e5e4cc5ee07f@gmail.com>
 <20261213140538.d235cdb9ec748da8@gmail.com>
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
In-Reply-To: <20261213140538.d235cdb9ec748da8@gmail.com>

On Sun, Dec 13, 2026 at 09:05:38AM -0500, Peter Graham wrote:
> With UBLK_F_SHMEM_ZC and UBLK_F_NEED_GET_DATA both set, a write whose
> pages match a registered shmem buffer still returns
> UBLK_IO_RES_NEED_GET_DATA. ublk_get_data() then overwrites the encoded
> buffer index and offset in iod->addr with the server's buffer address,
> while UBLK_IO_F_SHMEM_ZC stays set and ublk_start_io() skips the copy.
> The server decodes a bogus buffer index: kublk fails the write with
> -EINVAL when the index is invalid, or if the bogus index hits a
> registered buffer, the server silently writes wrong data from that
> buffer.
> 
> Clear UBLK_F_NEED_GET_DATA when UBLK_F_SHMEM_ZC is set in
> ublk_ctrl_add_dev(), matching the other zero copy modes. Fallback
> writes then copy into the buffer passed by UBLK_U_IO_FETCH_REQ or
> UBLK_U_IO_COMMIT_AND_FETCH_REQ. Document this in
> Documentation/block/ublk.rst.
> 
> Fixes: 08677040a911 ("ublk: enable UBLK_F_SHMEM_ZC feature flag")
> Cc: stable@vger.kernel.org
> Suggested-by: Ming Lei <tom.leiming@gmail.com>
> Assisted-by: Gemini:gemini-4-neon
> Signed-off-by: Peter Graham <petegeeg@gmail.com>
> ---
> v2: per Ming's review, clear UBLK_F_NEED_GET_DATA in ublk_ctrl_add_dev()
> instead of skipping it in ublk_dispatch_req(), note silent wrong-data
> corruption when a bogus index hits a registered buffer, and document in
> Documentation/block/ublk.rst.

Reviewed-by: Ming Lei <tom.leiming@gmail.com>


Thanks,
Ming
