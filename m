Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797573216;
	b=cx8q0DzyRow55CdzHcG4Wptz/bHnnrBEfbom1kwF2SKVZ9HeMN43b0TGdDrMWCiWElF7
	 vKIMMRDPhXmWBB0jcrTtEteJTXEjSttoj7LAJspiPokUl2xAiFFEM66Vte5deij+X8cZq
	 MM/dOXjrnyAzvFJQLI+moOthNqWU1bz3std7tdN9SVlphIqJKZvH4zA7twtYB6UUimFMJ
	 HaqnOByUnI4BJkagNp+aP1wXTpaxyPo1W+M71vO67MgARpx+Sj8kAhBELk5AK5WG6tGiv
	 tl224nLpHsg/dCcLP5hEXWvyrF2+wSHXCBn1Q5NRzYfgid32+sbU8m41bxVcbEoTbuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797573216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=U+/R0ywgEN8NRa7lq9iU66WSahDCVtn0wFnauAVyDDQ=;
	b=KTkGWz2vPQW4qnwrMNTge9329MNxgEjiD44jUJqHitWk0M8B+eBwbc8xycwo+XaHizAy
	 MMhYUv+JevOEGtZwXvhvVmABzJljotWZo1Ns1sTbiBFXKJxfyH3EAALnodS0U/6V09cBd
	 sfUBFIz3IuT41s9EMB+cPAcNpwMgzsRhuBf31H0elI7mVAXuJu+p+NL2vCWuhHmTALdty
	 3n5Skb0e7bElDinfx6e9quYyyfHNuKYmJhTaMc+6WTk0LXxHGUJkwZt5s7lpL8Ckqj3w4
	 lz5LuxfG7AdTbHrzu2t4mNPzic3zcVk7rAGsnFYCetmgDI6+lZ3Cx00xMKBjn0XYXUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="P4/BRB0B";
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4964A606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:53:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4964A606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P4/BRB0B
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f429e7f22eso36685ad.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 21:53:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797573215; x=1798178015; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=U+/R0ywgEN8NRa7lq9iU66WSahDCVtn0wFnauAVyDDQ=;
        b=P4/BRB0BmUXEhf/mw2fO71D9v+f78NK58ErUJISpVnuLKyMu2oOA0wsl+43tfAk6Bl
         BbNpW/Xsx2iGBIME7DNkvkJn3Zpk8Tv6ZctXUhl2SJT+/K+CPpKe4QB+I/iWACSHmR47
         4zefaWbK0LZjx48Re4Di5VZoO3gb8p8oQHA9bOowIWG2g6zqSIE02gcgU17vu+BvcRYA
         8L+l1Rs5A+FYhRkx2OVS8iDbpv53ma7IQRbjxLnGQKjJw1F9eHUEk1U11+eK/BnQZ1ja
         yagH0letIT4UyKZSLhZoiGTKiT6IOztgNwre0OBw1kKY5WKvxT7mhAdv9Wz8WR4phSkB
         f/0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797573215; x=1798178015;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U+/R0ywgEN8NRa7lq9iU66WSahDCVtn0wFnauAVyDDQ=;
        b=QJ61IazUWX6lyCsyJIWOZm+f1c6sSsp0WGZUOB6eY566F6YSJodop3FSr16GeLR0v7
         hdjebUVkRfLv4Vi2m1QXJoQ2wv2fZQjKzqTIEJU9axpMRszjbuLCkGmyD7+KLoCJ02u8
         X7bJwIMvG1yvNcns5LLwq7LcIBtwdxeRSG2D9Rl6XX2ApAb4+6LFjX4r7lDGrXyxDKWE
         nkJOg7YEmjQYaMrvA90eKfwR383mIeFC82h50gRiMCCf4+Ng0fPaZay0pSTIfIrMF6nL
         mLj0b09/Adx1UGLoeRXzpHmlGhB9sFcbD/U4/sFa9Ls+obxRZUt6S7yEswLVVUhSbT51
         j9rg==
X-Gm-Message-State: AB4q+uHoz/ocJjkM8Z27nBiZU2ELKTiYuhuFNHeoEdW25SApJUrnV688
	QFqGCh4yM2/pwqqzuCfbUcFWftiyXj818mMEPV/KfRCT2fOXexqLT2R2Yxg4vnQ6EA==
X-Gm-Gg: AZFdTZfr53Qanwd99gLssFUwsxwj5ZmtCLoc1acuJ+RZP43GSIwmN6TY0WNHc/YAygw
	Cy7AqjQQQ+kGJuKKBXU86nke9UkjTLcFGwo+usSkoCX+qKvTQDh0l3vv8NM4S9G3pHIKnCyDaLX
	I22j28e+JodeNkEDYeYdjUR9oSBnxg/krF+krWYuRNSOOqPKc9tzxHi1fMWX2bNSu6Vf1K5YCV+
	LallsrAxlY/t1wGSPQqBFTID45KykCxKuplX8Atm60bP26AnROBKFFWanAejG7gMhGd68DIDQm+
	8cyOmBlj7MYkrz3G6eCtzj5K0InVI3gJyzKPjuH2vtDwIFZQDH55X/ItogmM+VsBHT+qX/VTPww
	SgRhEWbmLWkJ/dKUDII9afs/1DTSvm0AeFkjrwaIAWvZx84x1EsJ98CIBvD3HtYhc5J2NiJZ35t
	68HXNRTVbNsiwmoof489n7BC5x4j36KxN6roxf9pYdhHBbe6S6ZfyToXMCClljMiNcciXjJWaHZ
	YPKgPn6XVZKK9Cz3Wpq9ysYt+5S7z49BABjYAdl/5MX4/Q7kuCvDCi8T2S54zp7xdqfxSSqFFjk
	UsbJhLfkBuavnaPUrV8eK3bg48CYYRr5OK7CfeGrQ/OrUbq8k5JX5+hmiLr88DyCbKs27aK6kcE
	InCsAhnIFmaB2
X-Received: by 2002:a17:903:b4c:b0:2d5:db38:8010 with SMTP id d9443c01a7336-2f568a30fa7mr1542205ad.15.1797573214734;
        Thu, 17 Dec 2026 21:53:34 -0800 (PST)
Received: from google.com (105.211.142.34.bc.googleusercontent.com. [34.142.211.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f22caada09sm667968b3a.55.2026.12.17.21.53.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 21:53:34 -0800 (PST)
Date: Fri, 18 Dec 2026 05:53:26 +0000
From: Pranjal Shrivastava <praan@google.com>
To: David Matlack <dmatlack@google.com>
Cc: linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-riscv@lists.infradead.org,
	liveupdate@lists.linux.dev, Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>, Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jacob Pan <jacob.pan@linux.microsoft.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	Jordan Richards <jordanrichards@google.com>,
	Josh Hilke <jrhilke@google.com>, Lukas Wunner <lukas@wunner.de>,
	Mike Rapoport <rppt@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Parav Pandit <parav@nvidia.com>,
	Pasha Tatashin <tatashin@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Pratyush Yadav <pratyush@kernel.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <shuah@kernel.org>, Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 05/18] selftests/liveupdate: Build vmtest.sh's
 binaries with the Makefile
Message-ID: <ayTKVmUhmP7lIQ-y@google.com>
References: <20261214182938.3188494-1-dmatlack@google.com>
 <20261214182938.3188494-6-dmatlack@google.com>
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
In-Reply-To: <20261214182938.3188494-6-dmatlack@google.com>

On Mon, Dec 14, 2026 at 06:29:24PM +0000, David Matlack wrote:
> Build the test binary and the init process for vmtest.sh's initrds with
> the liveupdate selftests Makefile in NOLIBC=1 mode, rather than with
> separate compiler invocations in vmtest.sh. The build output goes into
> the workspace, and is removed first, since a workspace given with -w may
> be reused for another architecture.
> 
> This leaves a single description of how the tests are built, so that
> any kexec test added to the Makefile can also be run with vmtest.sh,
> including tests built from multiple source files. init is now built
> with the Makefile's CFLAGS rather than stripped and optimized for size,
> which doesn't matter for the initrd.
> 
> Signed-off-by: David Matlack <dmatlack@google.com>

with -ffreestanding in patch 4

Reviewed-by: Pranjal Shrivastava <praan@google.com>

Thanks,
Praan
