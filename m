Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797238279;
	b=5tNs7a8nIP/ZgmqCclvfn2wL6c0Mv+Q8Jn/lXQEliAsDPhqP7oII7PTw9CD/qz8kPZNx
	 7wnZcqXoNP/stCbz/F4gd4w667/d3kU7IvEXZJf20Ml3r0lZawiuRg3SzE9DQicBFWkVV
	 LIUHvABTGVO1trzDRcSPYJaePMn32ZG7lMAbZo0nzWrJEfRUyrkuSecmbBn3UONREIru/
	 UgNFpxahhoXhO1iQ7i8ungX7a8CT68X5FWUK69jNQwSdLUNUOkTyrU66lnWWlJajcq4DS
	 d3avECL3FL/BvkYqPbyndh9tfkswQm0X66dbJ/hn1aF1ON1w1Axk61HhRP22qHUxvLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797238279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=rP+6ZJOKcsNC/7bzR/OUWMXlS4edQVD+TcW4soYy948=;
	b=DVyaiiPrVGTDJQbbZF6XtKVQKt/D3+bn8w3D7lvK4bDM5FrneBIhPNDZr+q4WLAtKHwd
	 k86AtwmZpo/430GBhESLJCpUn6GMGkGpD2Gtm/aI8fXFy4N1RXbLANoRdxAtcwmOHPmWZ
	 9wr9UKVeVsZz0hCtKXNRjdG2D1F32U5nzbK98aDUmutUK6frBAgk0ROg1uoI/I/ABaHDu
	 8mWz1znF4QMbpgK1XbL0a7/W/NnXEnmQhnd9QoBgOpCERFtejd/Pm3LB2e5b7s9xHJa3T
	 /i+m7EtLxtZ+HyxjmoLn0u4rrq4nekqIT2USL0Uk3V13VWXtsqvfTE21/ORgxgT4Dqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YL38dCJx;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07A39606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07A39606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YL38dCJx
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c530a7692bcso412565666b.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 00:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797238277; x=1797843077; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rP+6ZJOKcsNC/7bzR/OUWMXlS4edQVD+TcW4soYy948=;
        b=YL38dCJx8iseRbn6TaW8fI7Jynde5dckr8ij9IxqvVkYnDQ1b7Z3ee5uEVCo/5JdHq
         CFgqyorlkMnLlXTXmf520Vg0JrecaNrOwFEgE79D1AYg9+cBh8xwoDt4DzCUpyYf8m7H
         cPISFqTtMO8yMur90RcElm5Gju0s2BsZR4eaz6U01G+okW448LJvxHMBkJYQeW2xpM4I
         aV9/RcQJh4fx+6jC1zP4jCDJ2TPuoklYBa6+Pk0O6u67c0KGxzz9U9cpUdT4NmN8T/Tx
         04ZXqaa01siQteDiThamk7cWjLV1tNKuEr9MpntbDnA02M9mgI/szL09ULF/ufrtGo7W
         xWFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797238277; x=1797843077;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rP+6ZJOKcsNC/7bzR/OUWMXlS4edQVD+TcW4soYy948=;
        b=H12nKlE/wb63HAZ0DGWO07GIUW9CLTAE+8dNK+xduKzDJ66r/JE1cvNcbXu6irTsge
         YHgth7XFobYykaTWMXCNGKaNugZKg3qR+w5ODLO+/HK8nnm5zkcT4ibA4QiN8OktJ1NX
         yBB/Nir0uj9BPxFIfo49a01BT2SCa6SU1qWEFbO6ARqPW2Vv/JEYuFsE+WuN+bVS5chp
         ahppigyRiFKEW8tTI/rNBprIxRzCAQccFVbJ5oCUauLjP2SPpu/ycw9vtjX478jsoaAJ
         ufOPkp6/her9yA/X6UYMcWZG66NJMnqsVSjEYqMfYrUibh67WdlpxfXJ2fkpITCy30nG
         lkug==
X-Forwarded-Encrypted: i=1; AL+hErEEYkhkG9q6dg2qolQjmyM/4dXMfF/248K2yHiWRWkhY9tMei2+yUgJLS1x0PIOwnMwnaboGBnNCjQCdfo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/1h5oea1e3XgE8yQE6xzKvXkdGE1nbAgGvWiuBseunb4B8TNAv
	0Cxb+iIHrHnE9EPjFjOyYqVSvlssXObPBOKo5N5+PuMfYfEOQs6PC+EfSFDMzVZafw==
X-Gm-Gg: AZFdTZftEErZjgel07HXk4gHRpCYlhIYAx0Dj7CYtT41ebfNcIzxPmx7YiVjFxU1fuI
	lh686DFk0Z37bQ3C5/vtSJoaVfJlI69LZk9wOES/LNsDTJXOETTXCkNjpAd6u0RqUhrBVqpFR2+
	GOd+47VeXzcuxxl6wNXH0PSq0jeN13yRp4ZoDJKplM8d8MHUbr7ZpJaS3uqHkGhNkCyzfDj3mBg
	gTzQWMQwc586Qm3qpSkdPQreXPeoK7pIy0bVvsYi1m/675exg3bkO1vDptRaeLRXk/9SB9C4JqD
	9pvLzL6+N+Phnf+hLuzJyuXlGtQUcBENi9fjCrA6t0UDGwoekwAPygeSJI5f92IyVHKYnAtpV76
	BACyCE5sFedlw2e4iGGPW9mjVDm+tLYbelTgV813w8wYaww5uO+SrTm1l3i5s82Q0I9fvW6bCA+
	Z/m8M//TzcinROPaLuOUwNHK11a3ySq0a3DMIjMv9baN5KuBysdIycuyyKTKOsWUIWfvJODrHZk
	kf9lEsrBoeoe+BlSxnmKxrirm++JOrqIVWbUCzAzkHLqQ4Anv5zlgdgBm/PD9m4MJlbN+B2Hejp
	ThvJJDOER63tD42LMtpWNFoAHVXgHrZSCVvO3K12yGzqRy+jxin6Tc4I5uDH8aQb3VFTFULCw5s
	P8LmCgckVwg==
X-Received: by 2002:a17:907:9283:b0:c55:8852:5272 with SMTP id a640c23a62f3a-c55f3c1e250mr311127466b.47.1797238276956;
        Mon, 14 Dec 2026 00:51:16 -0800 (PST)
Received: from google.com (202.70.147.34.bc.googleusercontent.com. [34.147.70.202])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017a3cdasm156336966b.41.2026.12.14.00.51.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 00:51:16 -0800 (PST)
Date: Mon, 14 Dec 2026 09:51:13 +0100
From: =?utf-8?Q?Pierre-Cl=C3=A9ment?= Tosi <ptosi@google.com>
To: Will Deacon <will@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, 
	Mark Rutland <mark.rutland@arm.com>, Vincenzo Frascino <vincenzo.frascino@arm.com>, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Peter Collingbourne <peter@pcc.me.uk>
Subject: Re: [PATCH 1/8] arm64: Clear PSTATE.TCO when enabling user MTE
Message-ID: <ax-tl7QWIEF_1otq@google.com>
References: <20261208-mte-better-tco-v1-0-58c53f87610a@google.com>
 <20261208-mte-better-tco-v1-1-58c53f87610a@google.com>
 <ax79WYTauqjMj790@willie-the-truck>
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
In-Reply-To: <ax79WYTauqjMj790@willie-the-truck>

On Sun, Dec 13, 2026 at 08:17:29PM +0000, Will Deacon wrote:
> > Reviewed-by: Catalin Marinas <catalin.marinas@arm.com>
> 
> Can you link to that review please? I can't find it in my inbox.

Sure, note that I have reworked the commit message as suggested:

  https://lore.kernel.org/linux-arm-kernel/avNjcKtuQkZW0_Sr@arm.com

-- 
Pierre
