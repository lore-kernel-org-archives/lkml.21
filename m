Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797006391;
	b=xZAs6EiH5MgR8yfNE+stqVQhQQvpTiVnQ6tteeIj8wSabJ/e0H5zKIl7f5/kQmHrNpJV
	 PfnTvJlhBl+odRLmMDQMoWBvmSNk34sP4lKnrypAGSZvGpBr/5avsDPdx557mQ0BdXqQb
	 0qq2bF3w3c1CU8Dc2GBOiGx585ODm5Duno4aL3107TbJw4YMd5LmPMZeRAPjXQ4UfqtAm
	 0nbXVt3wlGdGlFJ8+4P8fh0Kxd51EA7ebf1gw/eUjW/werKMnom4Mai39ZPWS2ghtLfFE
	 Lewl0fSD+vtd12bgR5zRhmdMdsEKEBOWiZzLsEQrUc1Gd7b6oXiBp0apxojZMKKmokQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797006391;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CfC1lPEETyAhDLFoltewn6k7wOdQOtzoZHnFWdOdUcs=;
	b=1WcoLxhEdvlE8HRZVIfdJfcLygVeEiRXQLPE1WzSoFODrkrT9l1qEn57Mx2+lKfYUplh
	 JRbhp/3+0c1iIOhFu5nShx47nMDlz0Le33EwfLyR/pg/9O+ocFX7PUssBNEDURwuPzNmf
	 YzQTGxVPyCo3ccRihPkETVo2tDvRLeAiwLOvkwjZErLVJ8zCaamGfycRvTSmdW1Y1AIPl
	 Yp1iv7p1VBq1aoz121hxLd2UN/R9EJOJnQP3IQqNt0jX3qdz9hFDMxomXWIID77IzK5O1
	 ntIwl6Dc2s+dePs77a9JnYRC8m1Yfw9+xUx3POoPrKjIEtzbOtfLurhEukSpHpbERQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=iGYhTHet;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E3D5606A33E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 16:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E3D5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=iGYhTHet
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c55b2b09e44so184531766b.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1797006388; x=1797611188; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CfC1lPEETyAhDLFoltewn6k7wOdQOtzoZHnFWdOdUcs=;
        b=iGYhTHetYbJQe4AQqPeP4mOQeeZnBiwomDSuKaCYKzVrV3Xp6deJ+CyY9A+j6j+m5L
         uf3RtkXf7+S+hxu2VAqrALjjetyC4Ui4EsQ8J5PhaBFaGbbVRxcIe3VO6Jqmc3MzTOAQ
         Xi85fChFYd0xDvN48jquPXNDSHb7r5INbxvQo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797006388; x=1797611188;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CfC1lPEETyAhDLFoltewn6k7wOdQOtzoZHnFWdOdUcs=;
        b=DgdbVx8E/hJkCSTMejanx+ObTXUNWhtmLyH+46L81xlxi5kTiCqPYrpxfg5cjEHdLA
         JrNUiRIlbdj8IVNPvTLjiHLIaFt7i37WrW+KcGhXgJlIc8ACe2dZ6lUfUpTNJ2AHyVQ2
         iRhvxj3qKSW+gGqlP9gfTT2qUE+mRHtc4Spm939wlvhLr+ovB1w3o8QzZcO1OQhyyo5g
         pT0NfloLutDVi9x0SdH4UN7kmdfV3/t78p3jyBkE+Yu9KUbH4ttPOKKxY6aJwHKERiaw
         9zgHj144PWxDm8y66eaQHlhYushTzmb4SMht7yejKB9GfDJiKwMjBEQmzxHs3Chj6ljA
         N2XQ==
X-Forwarded-Encrypted: i=1; AL+hErFTuWdQJRkHOT33oqi1ZYo50u5LkdR2xvCm/xau1W2knYzNJcLbXbtNZFzWly0b9ilCtKzw39+Li0XK64k=@vger.kernel.org
X-Gm-Message-State: AB4q+uE3o6kyNDPF4636Dtev6wa2JDKeHCt8F+cdzJmOBt153OnI7AuK
	TCEmHHZZd/Go50JiNCcShDwEWl8aSCoZ6R+h0LbfMEXIzqnlnv4JH3LuzP7/KfMhZVHq4bRehPC
	4wmqZtY0=
X-Gm-Gg: AZFdTZe0kGiFHPsHHiaSo+XQeaia1F7o8iPJEHQb4Ztbnf1aVD6dZAacub6lI3c6+rL
	8bALABx8hg8k7nxItfvd9nuIaVlBhqS/nOuIFJGFdLywJWhA1rNh1QDd0YuhfO344qNacgseXol
	LZK6rL8NPsWOdJgDt1NKEaSMe9c0U2R6eOPaHJ6en6SSRAPWqA2/Ifwiunb2hdMxrUosFVSzOmw
	8xnZL22evPzKdGD4lHB8omcH9fKes69M7ddrg36fbXmBJy72ZnZu3EpEkUbmF//J6/65KDXbUeW
	2Rd5gONMVWbTsBM87x2oBmDKV7n8MscNlUjCEn93aIXntrmKvKpFSHLWSqb903FblNAyo10ZJQF
	xNIaHz25/ghuHPpxDkEZa8+AnpaZsAxAoQta3GVhvQUnxqNiDqQ+n/l6/iC9/vwO5vW5e0T6ftO
	r8xGGHItHzdW2L8/TSSOvm7DSdotOwDdQmDjdfPLXyn5BwOPopHUCwpA/9SrZdhm+jksMt4Qs/X
	5Y4nMG8wAej4tGOn4NwKTnq42kuz7DAhuD2xGLN98a4vTIEq2phx8jSzHJgQHZJne1bCCMONnej
	R26veI2sAkG+R0b2bVw951DFAkF74drXn8R7W+TExYdDyXLVpGfpzoq2qSlxRvtmiSF5H83gX+V
	5/3LYhIfs6eGTBmPh+zM+sOxTZg==
X-Received: by 2002:a17:907:9628:b0:c55:a0c8:f8fb with SMTP id a640c23a62f3a-c55d0cc2126mr223147566b.7.1797006388252;
        Fri, 11 Dec 2026 08:26:28 -0800 (PST)
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com. [209.85.218.42])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0656a69sm97064366b.6.2026.12.11.08.26.27
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 08:26:27 -0800 (PST)
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c55b2b09e44so184529366b.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:26:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHK1KrRONYcJIal1u1kXYVP2RCgTN0v/b4FteHdBW5NMxh5QWKr9O0Yjd1LqIcuezW3vnmir4alqMBOYJQ=@vger.kernel.org
X-Received: by 2002:a17:907:c1c:b0:c55:9ab9:970a with SMTP id
 a640c23a62f3a-c55d111120cmr231258166b.16.1797006387361; Fri, 11 Dec 2026
 08:26:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206214429.50817-1-mjguzik@gmail.com> <axwZuFe_PVDj22yi@infradead.org>
In-Reply-To: <axwZuFe_PVDj22yi@infradead.org>
From: Linus Torvalds <torvalds@linux-foundation.org>
Date: Fri, 11 Dec 2026 08:26:09 -0800
X-Gmail-Original-Message-ID: <CAHk-=wh1V+3FDjOK58CSXz1L6usLSQe8BVAtK3e_z5GjcsjNhw@mail.gmail.com>
X-Gm-Features: Aa3M54q4ohDeBhqtbC8e8CqZpre8dVxW6eZxHNs70MoDIT1u9NWh-w1A9WkYXWI
Message-ID: <CAHk-=wh1V+3FDjOK58CSXz1L6usLSQe8BVAtK3e_z5GjcsjNhw@mail.gmail.com>
Subject: Re: [PATCH] fs: fix sparse warnings in fs/filesystems.c
To: Christoph Hellwig <hch@infradead.org>
Cc: Mateusz Guzik <mjguzik@gmail.com>, brauner@kernel.org, viro@zeniv.linux.org.uk, 
	jack@suse.cz, linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	kernel test robot <lkp@intel.com>, linux-sparse@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Fri, 11 Dec 2026 at 07:41, Christoph Hellwig <hch@infradead.org> wrote:
>
> On Sun, Dec 06, 2026 at 10:44:28PM +0100, Mateusz Guzik wrote:
> > --- a/fs/filesystems.c
> > +++ b/fs/filesystems.c
> > @@ -247,7 +247,7 @@ static void invalidate_filesystems_string(void)
> >
> >       lockdep_assert_held_write(&file_systems_lock);
> >       file_systems_gen++;
> > -     old = rcu_replace_pointer(file_systems_string, NULL,
> > +     old = rcu_replace_pointer(file_systems_string, (struct file_systems_string *)NULL,
>
> What version of sparse warns here?  I've got v0.6.5-rc1 here, and it
> does not while it sees the other one.  And casting NULL pointers is
> so nonsensical that even if sparse warned, we should rather fix sparse.

Yes, if sparse warns for that,it's clearly a sparse bug.

We should *not* add casts to NULL. We aren't some hot C++ garbage.

               Linus
