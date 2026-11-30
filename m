Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796018699;
	b=PnDOPy0ZyuVMZaqAPwaO5pdJArNsMijG+wmLT8vaptcyUTEHZiRnd5TmECpKRAZqTb1y
	 4MbaJnVe97f/PKPaZpGVfxJayUK/aoMq9QwjdRosZCr3e7CxxvyR/3MNuoKF8BeeP4NcE
	 6dI5RyCKhaS6GdgBAVM1T4zhccke68JAK+nnqzfbrGshtyEL8RrhB3YtP0OnkQR91VrEo
	 F3nLB3Lt4E3VT2GfLTi9UBVQ6l/sS7Ffrw/VVZuVAcfr4c1NTQCpOTfKXZwJyCHmlLwLm
	 H506ijXhxWDc/VK8GbXJ1gFKuzgOiFy41rPcEw8qdR50HMTqnEB8FqNsvsWs3Z+pM+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796018699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=e3lKqZsl+XdQjXiPpT1WOZVjFthyv+h5VKdVPQn7KtE=;
	b=ZRpi7FMpEfZOdPwVCYQqSqX/ktS0jdXT9ol0craAcUnQ0eLcCEHVwZNAPlqJA/hDQ+Q3
	 Sz18qurlcXAAy7ADtQdqV8F/+9WVr/GeUWP7YaY1EfEqnWMuTTze7iA0rRJiuyK6YwJ4B
	 p2xR4+YhMoHIr/MdTJgNoN4PAjJHtahZKp2AS0EFXl4aIFYMBADxQ9gqoWV3SOlofZiax
	 wQBA106SOcyttTgtEKUgLSSwls5zSKV28gWtO3KFhDIz4rRHKAb2HL5OUPay9tmQz233i
	 SkTRqCBo3P1OUzanewnAC1HWKm8qjtYuKFRkKLArgPrKPbQ1hhm9yI1iRE/t4UJgSAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXCy0jvp;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3504606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 06:04:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3504606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CXCy0jvp
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f0634667aaso37645915ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 22:04:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796018698; x=1796623498; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=e3lKqZsl+XdQjXiPpT1WOZVjFthyv+h5VKdVPQn7KtE=;
        b=CXCy0jvpUq8jG0JrGAMBSXtu+BH7nWv3tGafKL2YB541+TAJFTW4xHPNGBL4KnhdDc
         yvptB85jLgue3s6aRcPClSIPNlPqZW4R6JosJirg49GJMyseVy1yhowpSfN+fPCoFe9f
         ZZqKIT4CCV9U5ka0ZIIjYzGjIH62a0MOhNib4Y1llGaMi3/e84KdIfnIOLmjZ1mkDpJb
         9sb8uL1AWf4XN/38FFgrtAjecncw2NG/kWy5arNYnMB+I59a10YOPAdQabcj6IN7w3/k
         aoaO66k46/J2cJuQNTOJOgxiI0M6ZHi+OTiFcPSWPgk4N/cH1VWbWSjmHyL8cpYpPOpk
         a50w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796018698; x=1796623498;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=e3lKqZsl+XdQjXiPpT1WOZVjFthyv+h5VKdVPQn7KtE=;
        b=evfRX78YWN0O3ZsNB+lSW3huR3rOR5Otma79nE1KesGzgK8a53IfqGXCEEUsl5k78P
         3xgD/GFuGW8EgTimPVYvErbMyxxu7LWOu7ITDNeePwYA87+9zd5YU4Bh6K9uWVojD3Ht
         fI6yLakj7qcoublkfctQ9M7tYL8HOMhtuTh+s5mEQPk9uIH77AoUj/4OumQidWCXg7t2
         OO5s307OL4MF1mqBfYrLyj9PyJQV9++KK37lR2IWf7Ty5XycaMd+cFIv8fBKNosC6miU
         cUslylE+BDj+Bofqy17jrxYtCWlhhSh57iAsjRe118KsSPtErMn3LInTVpMa8MmScLKt
         rbbg==
X-Forwarded-Encrypted: i=1; AL+hErGpgoa4OjDdQL/+gKZlPhgl0lKztHQVLil+cyfUpOSy+PkALpAF+UYGGZFkJ32hFb0jKewr1h7dPV2P5xg=@vger.kernel.org
X-Gm-Message-State: APuU4Z818ugFh86y6S/PYLQ+yw2YyVsxtyoZwEF7qtCFwA2d4mv2aXPe
	LktwxDzjhkt8EhmkyFzaZQPKB0UZA2+x0h62gqPaD00/KsbdyXcbUuL6
X-Gm-Gg: AZFdTZdosmMT68c0Y8dXXh6CUFPMQneOgngJPJKKrrgmONprug+jW8kwya1kC8wadN/
	i2i50tW6rMvRwW3D/lqKdodw8lJuz26J/8hyGo+TUkK2hsKTbY8i5X1fzVE1uJ+EwBRxCepELC1
	RqvfDZCRuRmmqaSOjzn5BdE99J9HEm9THWv5NPw036SkY9spPfQ3/JoXrad3K4xneXj2/xOXXCr
	JAdnicilcC5eRcch853gNEUCdODJ3PoMMQcoNGlMHbGb2VqOxU0du6/EO3iMb8gqOtN6Ix65X6L
	DGZ14ejbsre/ifaXxoMxAFQ41dNteuv3ZwLEdI3bE1A7zPZdPCuGtAoY1KSX037rtH5Qbke6X5K
	mLxYCTzp9hqkkbz+h5JXyizNC8EJONCuvN8fQ7xo+IuRZhF7XTr5MEUU9f0IaLe+tIsj5pi03YI
	cwRIQRqX176hGf23hFfWFOrbPqB/AB3pr7DkIN6PV6kmCC2R6E9z95tAm8fiA6GaZw/6jI2Yegq
	MnBXkbNl4OpxPUEvh4ieKqROma+Jn7sw8SZ297CFCGp0SYBKk5fVvVaevgJDYqwpYr2ROOAYRro
	lBd3+zvtozchia3cCgjwAotxUM1PiPETrVyFNBrQ3m/mzYfiSri6Q5oewwLyZ1oYs7GW8EU=
X-Received: by 2002:a17:902:f54c:b0:2e3:643:279b with SMTP id d9443c01a7336-2f03f1ed636mr238578685ad.31.1796018697845;
        Sun, 29 Nov 2026 22:04:57 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:ba7e:5b43:81b2:edf])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f105b76sm160901225ad.50.2026.11.29.22.04.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:04:57 -0800 (PST)
Date: Sun, 29 Nov 2026 22:04:54 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Lee Jones <lee@kernel.org>
Cc: Anthony Liguori <aliguori@us.ibm.com>, 
	Markus Armbruster <armbru@redhat.com>, Juergen Gross <jgross@suse.com>, 
	Oleksandr Andrushchenko <oleksandr_andrushchenko@epam.com>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH 06/10] Input: xen-kbdfront - check info->ptr and
 info->kbd before dereferencing
Message-ID: <aw0SApwGUaSJ9Jod@google.com>
References: <20261127201050.3532488-1-lee@kernel.org>
 <20261127201050.3532488-7-lee@kernel.org>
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
In-Reply-To: <20261127201050.3532488-7-lee@kernel.org>

On Fri, Nov 27, 2026 at 08:10:00PM +0000, Lee Jones wrote:
> When XenStore disables either the pointer or keyboard device,
> xenkbd_probe() leaves info->ptr or info->kbd as NULL.
> xenkbd_handle_key_event() dereferences info->ptr->keybit and
> info->kbd->keybit before checking whether those pointers are valid,
> causing a NULL pointer dereference in interrupt context on key events.
> 
> Check info->ptr and info->kbd before testing their keybit masks and
> remove the unreachable NULL check below.
> 
> Fixes: 3ef8a2eeb6dc ("Input: xen-kbdfront - allow better run-time configuration")
> Closes: https://sashiko.dev/#/bug/linux-9e0f9c2c-45ab-4045-80b4-47629154e917
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>

Applied, thank you.

-- 
Dmitry
