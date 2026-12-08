Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701302;
	b=YKy7WWqKH6CnNyIxFRmHwDjymLtGQ5nY0GCZcvwBaraocv0qi2DZKLdbO7PefUg4jgkl
	 HKLydLqp4qMWiH/LeJ/EgEaolAugLT5A0wPUrRmEnsR+vfCC1ZdtMB5JQhGk6/vsN+8f5
	 a/DbANzC5TbYibOUyxDDbsIRGBdeBMtGsQKWe5jyNfRRGycfUVz48TXQ6+4W9AvWQ6RCP
	 Sd/C/eGeiwbbiuhQ4ipbYyfsag9Gl8syVKQCxc1xufG8hg3758f6IL8jYfz/aDjdkJdVx
	 j+3YSc8j1Gc7bYtCHWF6BneDawV9dgWXo8qFKQ35uYdE67HriBdI9VCbX0b03/yg/TQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hIU8a2o1MLF0XjGsYdWZtUxFyhZh2bxmWkOzeyBTLHM=;
	b=B8/lOdbUjks1wPvt3mK6iYrmjYnEHsxeT0Nafs4yzGUio8++apw2u9B5Z0x7FzovVJmD
	 VRuA+3KWV3EqOC5BMyNHhsHMbDeZJ+M287Wm1FDTvli4A+Pf+NmRIvGox4er9HYyFlCoW
	 8gA2rBtYrDDlgMb7M9YsmsAOUKrUxor3rghZOMcq9OXN63TAmZOUlcpMv8ei63hpQ5XJI
	 6Hxnz4y3jT43Vn1I+Wg0CY6ff8K959QO4lDjQ2EDaKGUyvOi8f86rfy9itW8i3P96NpWS
	 HsuC1sSfl6jNu3N7QosUy6AaBqHRFGrUt9QafiLMgLH+/UFsBALLlnN9dWBdDCBTVPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1QRIwbz;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76786606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 03:41:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76786606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r1QRIwbz
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b83df6b9baso462547a91.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 19:41:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701301; x=1797306101; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hIU8a2o1MLF0XjGsYdWZtUxFyhZh2bxmWkOzeyBTLHM=;
        b=r1QRIwbzobrnZExm/RCFZHZc9apfP9ACjLcRg1+IXlCuey7fn/5erdTh4ON3Gt4PsI
         1qnzre4MJME0prdRmngjhgfPbJaASwv/CvarKsuWWwUBfQbn+IjK94SYPtLdd4/BYTaH
         YA1cuNEJ/5Uawm6rgYxE+KWj+JC3uXciFyOKiinwyLAA/gCLRguOqcL/DZ1q+eL5EktY
         q+bC5ZVFnItRKNsXoj0D0/ow6i9FKjP972pLOL3DG0myeJkO1HPxE1M8/6xQ6MyOb83i
         BkAUQiw2/KLaUeyMOSpPlh6MIwiwtVccM7Ad4rj3xEMIO1a5bdXCGfpi8/PAunIvNGBQ
         cqVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701301; x=1797306101;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hIU8a2o1MLF0XjGsYdWZtUxFyhZh2bxmWkOzeyBTLHM=;
        b=XoUz6A0mLv9lTNe3JYEbWF5yZISWt8DIw/kEEeNL3zvG67gSNSQGNNG4UYazBncC53
         y7FysXqckjoCfxxrG29llA+Q6Mk7SIpdlPucz4JYzrU9/J8qkBia/ufj4cTUYpNHp0Du
         GeJ1OYVtnlPuUQGxsZodpj+f0y8KiJgOw/1uXSJO0MlLarrtqifHWdXDOCUrejEb/1Lw
         k89GAoGq6AePXw3lteWTQKLgN+lGI67H6qUVxO/sut3R7X61/wrlCOc0KlWtRc2fIulQ
         IzCwTHvnKI9ars2WFOFdOa8YOOKPRn2rEXbb1EVrSsRHTOBqnHezpLPulnJrLPb6Jm6W
         5rbg==
X-Forwarded-Encrypted: i=1; AL+hErGj1pu95l9mREsjkxPXHLSqGpse3xdS40JpDQpcHy/y10X3DoVVNDeT0aKz/s5tAZFsg+v2lUXdRkAPwL4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHMrXOBcyzyM0cpC3VjrGk78jgAEmm59SbQ/c9XyKA8Icq0QKTl
	vIHvR8jwYNOQ7lMlk6BsS44TSvUBP16/FgRgnRStm0UvFt/0mbpcun4G
X-Gm-Gg: AZFdTZeaCvc9GWM1n8pPGSiwi3sDcdlNkW+C7hYbhqMCJRe+IB7RNWPndMvds9DOCPH
	rmjdPs4j+Ei362YOD9JE3rPnXfJJEC1fPSuNF1P/rQLNOyrUPZU8nsIrjunaSRgE7TSIVUHZ4tI
	qrRsnUkXe2Uk087Q10btrvZlzo/dTW0j/N5Dr8CXfBCi3Wur86K4PW6xqfUTVbrIzauTO2tYMER
	eIyICURLYm5VVIQNwcRYXxn1XN7ZXwR7qVAZ2Z626MjxlcBKF2bgf6S59HBIRc4ltNEE6+LPpZ3
	ebdhPsX0T9wYJw2uXQdLmiDDCt6kkLsLW4fwRN4H4ViY+03cPuRiCp8hLOHmlYTo3EXFJPEsmKQ
	twPrxkR1hg0dZhAOR2I4F7AkgcXCrm82itoOr2ORES/i+OHVZgdfWEpLfjxgcYbYKQBunwuLUjM
	TDlVGdoRNDhislLVcdq4RZ77W5s5B/VLLWWfMCKbtBn5tlgc+j+dm768Wji1KtbWskaPTupIkEO
	MfHDunPPuKp/FebVDYUAgY9Ws+tGIwt6tpcUJbX+eK2G8kwisGBjkIPbOBcFskfRgrkfv+gGH6l
	7TmhhJ44Ji5JocuYUmg2wr8Y8TZlbg2GxyAuHHcffHWMlbWka/8zvwVXCCY/snnLE6fLvNV/j4q
	a6AwLDg==
X-Received: by 2002:a17:90b:1dc1:b0:3b3:ff70:4d0d with SMTP id 98e67ed59e1d1-3b5e061c180mr9950694a91.14.1796701300745;
        Mon, 07 Dec 2026 19:41:40 -0800 (PST)
Received: from DaejunLaptop.vivo.xyz ([98.98.232.248])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bbcef1esm1973738a91.0.2026.12.07.19.41.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:41:40 -0800 (PST)
From: Daejun Park <pdaejun@gmail.com>
To: Christoph Hellwig <hch@lst.de>
Cc: daejun7.park@samsung.com,
	Carlos Maiolino <cem@kernel.org>,
	linux-xfs@vger.kernel.org,
	"Darrick J. Wong" <djwong@kernel.org>,
	Dave Chinner <dgc@kernel.org>,
	Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] xfs: punch delalloc blocks past EOF before mapping a pNFS layout
Date: Tue,  8 Dec 2026 12:41:33 +0900
Message-ID: <20261208034133.33-1-pdaejun@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130130206.GA28398@lst.de>
References: <20261126-xfs-pnfs-delalloc-eof-v1-1-509deb79a255@samsung.com> <20261130130206.GA28398@lst.de>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Nov 30, 2026 at 02:02:06PM +0100, Christoph Hellwig wrote:
> On Thu, Nov 26, 2026 at 10:45:47AM +0900, Daejun Park via B4 Relay wrote:
> > @@ -192,6 +193,18 @@ xfs_fs_map_blocks(
> >  	if (WARN_ON_ONCE(error))
> >  		goto out_unlock;
> >  
> > +	/*
> > +	 * Writeback stops allocating a delalloc extent once the page it writes
> > +	 * is covered, so speculative preallocation past EOF can stay delalloc.
> > +	 * Delalloc past EOF never holds data. Punch all of it, as
> > +	 * xfs_free_eofblocks() does for preallocated files, so that a layout
> > +	 * never maps it and a LAYOUTCOMMIT never moves EOF over it.
> > +	 */
> > +	if (ip->i_delayed_blks)
> > +		xfs_bmap_punch_delalloc_range(ip, XFS_DATA_FORK,
> > +				round_up(XFS_ISIZE(ip), mp->m_sb.sb_blocksize),
> > +				LLONG_MAX, NULL);
> > +
>
> This is basically a xfs_free_eofblocks.  I think we also should do a
> xfs_inode_clear_eofblocks_tag here, and we also need to do a
> inode_dio_wait to settle i_size after taking the iolock.

Thanks. v2 calls inode_dio_wait() right after taking the iolock in
xfs_fs_map_blocks(). For a preallocated file it also calls
xfs_inode_clear_eofblocks_tag() after the punch, as
xfs_free_eofblocks() does. For other files the tag stays, because
blockgc may still have allocated blocks past EOF to free.

Best regards,
Daejun
