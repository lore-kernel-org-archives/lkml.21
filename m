Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796644867;
	b=naFGSWtRSk+A21RMcAG6fAwmrJVgdmvy9/cR/ruT7R324MspPYEI4bgE56STW82vbo7D
	 GXC7fv5mWZG6y8wJaC+qNMpw+hezmnXvUZ86R4E1xxZtHmKNP8PEXoxuRsKM14SXB4TyC
	 N47KS7bCDg9P5fyHWsR9ZyVIdSwdHg1STSyWDKI2qHDs3UF6djJXYaURD0ozWoiPlOdWI
	 hqwc1Bx8Oazpvf0A0LHCUvP+OVzBMFLU4hK03iz9wfvP9U01RRrgPcqgRmX/Aocb1J0xk
	 B3eEjKYwQ47+SIJOqSqFTZmN5vyVi8+8+WPqg/ZshO9OiUPZT8uMXgmBgLmI2iyj44Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796644867;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:Date:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=tAcCt/ex55ichQxl3zxQkYakApaZqZ4MAtug+CgGldM=;
	b=lCVGlfO3L/Ya5uwrt+UpzQNkPvWi3XowlhInVP1Cy0iWujeF47MWHjIdhz9M7Z6bLony
	 7dCsC/YZeJgJGuq4iU/2Fb+2GQyczBR5nR9ZjUogpuPCFUjNI5I3TVMyfq54qWT37CitD
	 VI2ezjKSkibahkswezzBHH1EhFV5cu+TwYbhkdowOm2idpEOnVz5huCuha38DQzcFmzRE
	 9BOBmgtbTjD5op5flM6OzhGJoVk4D9w2Zwb/O7pNt/r+xb6ZL5Z8lTV1RjsK6XOPJMWum
	 4Rr8uyq0CvzGAHBNU7vJUItrFpLxuFxiCR2GiTxaaGc9qSNgiShpFB0V/4ECZ5yz88g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Pe33QrYh;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5507606A336
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 12:01:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5507606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Pe33QrYh
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4a2153c8525so23711345e9.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 04:01:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796644865; x=1797249665; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tAcCt/ex55ichQxl3zxQkYakApaZqZ4MAtug+CgGldM=;
        b=Pe33QrYhcQidSDv9SgpZslawTQMx9NFZViehWsjd19emILFv7wMJAU9ERUISLd5gAM
         6j+g1WfsMOgHkNZMm8vJQwe67q2Mu8QAnZ7GLxDuE+YqzCpawHByPWzr9e55pbHreEee
         yxg7fEwww3PF42w7DhrAs8BC7zRGt8VlPHgAyS+CLcDiW73ONPM9j5x+j7BC/sGnqp6c
         rWT+ff+I4nOmZIa9lHJg2pMwWWtYfhSpfKh2uTNFDDj2jvlV9aH3oiNwSwsdA+HQwWPd
         xcVrBJj04khJ+ycZKv4z+c4HInMxWivSwMFRgPdapvftGJ8PVGNhlp+0h7N4D6A3hCMg
         aR6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796644865; x=1797249665;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tAcCt/ex55ichQxl3zxQkYakApaZqZ4MAtug+CgGldM=;
        b=edT11flLd2k/YtYEOgU9RbrZZM8mTNSFToxjhypueH2a4NjQpOiWlzc3AehMxcB2uV
         2YtjnCY8LNe+kQJ6BBHM4/2aKwkeHXOmvx7HyrlhLbJ8S8UYTknv2teJP+YTDOdBCLwY
         Y6wIDnX5BqVhqYLeCg1tDGJPNmPzUtA5FN66lgkRBv50+ctwooyDlYFLRN33s+283MMS
         TNCJ5VIYHdEHjZNhXaSQ5T0gl/iuxuxQ4E4JSNPqqDG+1wBSwOreeXoI31CRuxKAxEUE
         ADQHS5iHZpdgPd92JbrkiAssXJJ2b7mmOEz2t0qA6uBr86+lK6GQgcBuQj24oy54zrvB
         IMpA==
X-Forwarded-Encrypted: i=1; AL+hErHty9Cr55vGIQP67PHKWEgZa15uM0PcBgTqjOWlpErZkmciRC7lJWeysmlNrBF8xs57TZOMcn/+iAJBFc0=@vger.kernel.org
X-Gm-Message-State: APuU4Z9rk2J2traGMjNHJGEFVQcHRUlRl5sRKu8nhrDI3oVWaNCu55FF
	FjTv+acItNez4G79RkoHwcDf+uYPZwAZGICj5VsGNlatkYyVZZzEc3d0YyhXRTfXh1w=
X-Gm-Gg: AZFdTZcBYTfsVYXAER36UWtvJ/6PQW22w9wvwq6F2RJqa1sZmmQez291bz5UGUBrYL9
	0ijO2cWGD6fAAX1ngvQ97eU7IGMpwU31lHPZjJB0WL+I+i6KkciByfyXQd4kd9Xoqe8X+pdmktl
	gqt9Wwhtv4FBFjXiKFopQ0d4Y6OB3RPoGh5RKUZ7WtRLuOQwH9xxSVmyo7arpQEIGpbYTgrRNdW
	+acu/iPnTgUhJ9zl+w+7Uy5SpkhnEPyxdk/akLs3GTi43k95AqaSOg0FdEV0ly+jh8CwKbgycIT
	bB7MSk5q7Tr02WXj5ZQaFyfvF19dkJWe3kZQHEJMOY2fAyeeJAY5KZnCKESfVWBaPq9+uZx8iRp
	JcB8trliBKOc+LGiczZn0pTnZS2SKg1cJBEKTq5OSE8c8QjGxEQ5R2MBcQ8BatQ1BcGpCdG0JAc
	u9SWHZAKqOV7U7c/mh1QgXWKcLO5ld06vjL1qdJCPmm/qq+FplTUp0QiDeUPWqG6cRtn/BbWdMG
	2gj2Xbs5XSeY2XoAd8f19eJBKz7WSW9MQuhy6li/mZNprn3yKdKi2yAa1CQKjKFzIqtL3fS59Op
	NOEV8EePJcVWuVHkgOwfNk73sHI=
X-Received: by 2002:a05:600c:a48:b0:4a1:fa27:df7c with SMTP id 5b1f17b1804b1-4bbeb8f8306mr206042075e9.34.1796644865221;
        Mon, 07 Dec 2026 04:01:05 -0800 (PST)
Received: from localhost ([195.94.148.180])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17302edc3sm22961073f8f.32.2026.12.07.04.01.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 04:01:04 -0800 (PST)
From: Andrea della Porta <andrea.porta@suse.com>
X-Google-Original-From: Andrea della Porta <aporta@suse.de>
Date: Mon, 7 Dec 2026 13:05:05 +0100
To: Lee Jones <lee@kernel.org>
Cc: Andrea della Porta <andrea.porta@suse.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Naushir Patuck <naush@raspberrypi.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	linux-clk@vger.kernel.org, linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH 07/10] clk: rp1: Propagate determine_rate() return value
 for PLL dividers
Message-ID: <axag8VeJr7wHDkhe@apocalypse>
References: <20261127192620.3443537-1-lee@kernel.org>
 <20261127192620.3443537-8-lee@kernel.org>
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
In-Reply-To: <20261127192620.3443537-8-lee@kernel.org>

Hi Lee,

On 19:25 Fri 27 Nov     , Lee Jones wrote:
> rp1_pll_divider_determine_rate() assigns the return value of
> clk_divider_ops.determine_rate() to req->rate and always returns 0.
> Because determine_rate() updates req->rate in place and returns 0 on
> success or a negative error code on failure, every call overwrites
> req->rate with zero or a cast errno and discards errors.
> 
> Return the result of clk_divider_ops.determine_rate() directly.
> 
> Fixes: 41c9570e4178 ("clk: rp1: convert from round_rate() to determine_rate()")
> Closes: https://sashiko.dev/#/bug/linux-ce521c83-c4f2-4949-91e9-1e9702c8bbd1
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
>  drivers/clk/clk-rp1.c | 4 +---
>  1 file changed, 1 insertion(+), 3 deletions(-)
> 
> diff --git a/drivers/clk/clk-rp1.c b/drivers/clk/clk-rp1.c
> index 1dd276dd2bb3..cfa7cbefad2e 100644
> --- a/drivers/clk/clk-rp1.c
> +++ b/drivers/clk/clk-rp1.c
> @@ -770,9 +770,7 @@ static unsigned long rp1_pll_divider_recalc_rate(struct clk_hw *hw,
>  static int rp1_pll_divider_determine_rate(struct clk_hw *hw,
>  					  struct clk_rate_request *req)
>  {
> -	req->rate = clk_divider_ops.determine_rate(hw, req);
> -
> -	return 0;
> +	return clk_divider_ops.determine_rate(hw, req);
>  }

Reviewed-by: Andrea della Porta <andrea.porta@suse.com>

Many thanks,
Andrea

>  
>  static int rp1_clock_is_on(struct clk_hw *hw)
> -- 
> 2.56.1.839.g22a8290db9-goog
> 
