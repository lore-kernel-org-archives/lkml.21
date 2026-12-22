Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797949256;
	b=REuBWLLZz2AIizw0XGttgC4rlAs7fePFcMkPQ82lyHmlaHUbB62fGHeoQKHb3GXLF1q8
	 PqjliDTdSIf2z1kP3grQrktzGEOoPbs6IXp77rWcO+XKWKWs9qpl1QUx0KQlvzKa0w2Qx
	 gXt6IopDP5WEbKduG1hAqVfDuhZRrBEW9Y2KIHHaWUcydWfnx8DKKdtVQUsihpshTFh+9
	 IAhZxsU821Z/nc4ePo7WMorWMrzj/ze+gvjggmi/Tv5Y/3ycAvo3BztxeQ+AFpWhLyTHw
	 u6nkpqnu0TKQBynVtmFR8hNnBR7kug8uo6NVb2dpV4ubGbujCvFXPfUzJbOJMQbGcrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797949256;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XWhNJysKX+kseMKiNncfBwPhsQ54jHKY47LYztI82HE=;
	b=wBoagbhddr8FlsOi24hs4F+C3EMRmCvZvaIQ8bCo3U97gDV4fl4iSXi58AGZuap5CSZz
	 HPY9wIu8L83cAti2fhsGG1klpbk42BlgIXIFnMWnGUM8W0B62Gl8AOpEmxu466Y0Y86cr
	 ImK3CXW1awtjuw1QByYN/ptAFrZWKJIuvcGLRde1i9jHsaCbdMY3YQJicASu9VFFb/nJQ
	 BrGGfcjhLwHZ/bYQ7Uz3NTIOi8EChvNBJLgzULOCND96h22GCf4nkjabR2V+hSWyWANjR
	 EuM8Civmm6VjgZlAg0eEdTXn0xTseVFbxqrXIgv646Sjzt65C9gh6hMkvgXSt1dLnUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=tle.id.au;
	spf=none smtp.mailfrom=tle.id.au;
	dkim=pass header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=O2mBQ1Et;
	arc=none smtp.remote-ip=209.85.215.175
Received: from mail-pg1-f175.google.com (mail-pg1-f175.google.com [209.85.215.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13B18606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 14:20:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13B18606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=tle.id.au
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=tle.id.au
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=tle.id.au header.i=@tle.id.au header.a=rsa-sha256 header.s=google header.b=O2mBQ1Et
Received: by mail-pg1-f175.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso420266a12.2
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=tle.id.au; s=google; t=1797949255; x=1798554055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XWhNJysKX+kseMKiNncfBwPhsQ54jHKY47LYztI82HE=;
        b=O2mBQ1Eti2eiaeGJMYu4YoMKb0c4Ll6zFuAG7hxRewi1w+gbOm7982F6H36f5yAYYe
         +B5aT+PyT5dLRpEN4OPxHUR498XhBnUcaY0cwszc3YPNXI0UD5yKjtp2xVueATaN4YRA
         LzwfsP4POYUT36XMZTiZRO80p8HczeETMY9/e2ShSHDIDnt1zbpis1NWt4ru9wovOUo7
         7fLo3DgCaeQ9A3wuaN7RMoZJDbkfkz+wUatcFk/0mQ2YmfHPEpCEfAn3H3hFqXwEbXzL
         gTWQM/31ZV6AwTtQSm14rwEmal5i6bcCRvLdZdDtCcXURMnZaRd7JumI4zbn3BmKh79Z
         AiqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797949255; x=1798554055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XWhNJysKX+kseMKiNncfBwPhsQ54jHKY47LYztI82HE=;
        b=rlc9MdlseBJu9pn0XIbs3/vrPGF4X49yCGxENaFkaUCt/mzC74YEcxPcXiRwU/oA7C
         acwpwtvfyyFi8IF7aL678UQ+EXchg5fNE0dCzJMfPVv2SqvyKLAwO149HMvjqkOnicxe
         KjWpKY4hxyaOlQo/DzWLUzlzVsD/iIFQqCCXyLXHLx4etYRp09uB3+92V3opQVPOZlUZ
         PsI5iw/83oP/Mv+kDHSt+wq8kpK6hS1jHylbtTXO8B/bkZqscUuNhR2eiCdKBBjTW82R
         8E0Ab4G2NpK6YJC+tafbkLTAEssDTHZRSTMNMf9LyqurmmvCwlehmHtARvrjhIGnrwHi
         inGQ==
X-Forwarded-Encrypted: i=1; AL+hErFexvY7y5B9tiJUBAoY6wkZxbxCHNmwbgUtQ1Kpi3Q5DWF0KWtABr5QdqPySXft69zl6gLg7Az2Z1MOsmM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFY7h8wc8NH0klWZR4uuyZVGAb1WOJLYzlU+O1PvMF40k/rbdBJ
	nKxy0vOPbGq5WLRYkjXIQmv1rBaPWzIOQ2qAP6PfGrHCGNAT5P0L92iLYMv+Ue2tFV8=
X-Gm-Gg: AZFdTZcUXyq8xF8vND1HnASj60MeLCZ2NKejQW0ty37TmM7nVzwP3TBF5LoZdmQtpNt
	cBGkfpeNBL04H7dmgxfQJZHuWKsSv5X7nNdePxPx+KAucGePd9u+s7ySwTDAgfceDBq35mQeyAy
	45MgltG4F20u0cuj7ewzb2EQHGHB95DVZGmk4K2240HoX9hQVmIAEDZx7ixEHf+b7/pUlirMiNo
	Efy9pWysCkLHyp8xZN/oIjXwFqqjeZc/7vqlVgV3FcSMUnOY0dMfWCyyozKqrvWir6t5UVz7LPq
	smed+iIkzC5YbFowN9h1PJitZRB+y8icrhbWD8WapqtLWXLxKImJvJjbsxE4s5kXG+joGOxqH9f
	IzwC2JwQpfEZEyuD97CYVXNmQft/RGSTj2doTB7bAKD/zuaVMGdPL2AdvdE/au/U919vpBsqxP/
	Mtuwsnv+UPDwfLGs8Oob+9cftdKdnmxaogM3hNuBrIzJc9xy7wDaIjWaCHhQNl6RCoD99HeZtLL
	RstaECl0MKycN95++6yxBcyFyFhp7d/RAXgXfUxfFhW8APjSXI12h+DlcRM99Yys7FzKFrGBrta
	AS/tL3bw+oVaL18igHn9l+owMiJFXcezoGBCn189hQ/q339HCTzi+XUMpzxIiA9LQNsMOCezRT0
	zBF+tABkmpSX6wqAc8jbJs8auCbki1NRt3tG75GaO+Vwp2SlQJGdogxaZCgXYeoHvDK+QVpXyBf
	z1uHat1/X7VowzvUg=
X-Received: by 2002:a05:6a21:2c17:b0:3f9:6c37:4b4a with SMTP id adf61e73a8af0-430dd41c94fmr2081314637.50.1797949255305;
        Tue, 22 Dec 2026 06:20:55 -0800 (PST)
Received: from MacBookPro.lan (2403-4800-34cf-9200-e096-8d40-4dd5-751d.sta.dodo.net.au. [2403:4800:34cf:9200:e096:8d40:4dd5:751d])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce42ba555c7sm6496527a12.3.2026.12.22.06.20.49
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 06:20:54 -0800 (PST)
From: =?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
To: Arnd Bergmann <arnd@arndb.de>
Cc: Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	Ritesh Harjani <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Segher Boessenkool <segher@kernel.crashing.org>,
	Julian Vetter <julian@outer-limits.org>,
	Madalin Bucur <madalin.bucur@nxp.com>,
	Sean Anderson <sean.anderson@linux.dev>,
	Andrew Donnellan <andrew+kernel@donnellan.id.au>,
	=?UTF-8?q?Trung=20L=C3=AA?= <8@tle.id.au>
Subject: Re: [PATCH 1/2] powerpc/io: Use machine word accesses in the I/O block operations
Date: Wed, 23 Dec 2026 01:20:45 +1100
Message-ID: <20261222142045.21101-1-8@tle.id.au>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <aeec8edc-bff3-4d0c-8b9b-0e7b49852cf6@app.fastmail.com>
References: <aeec8edc-bff3-4d0c-8b9b-0e7b49852cf6@app.fastmail.com>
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

On Tue, Dec 22, 2026, Arnd Bergmann wrote:
> The changes look good to me

Thanks for looking at this.

> Not sure about the reasoning here: EEH is only used on memcpy_fromio()
> but not the two write-only functions,

You're right, that sentence is wrong as written. Only memcpy_fromio()
goes through eeh_memcpy_fromio(), which looks at the last four bytes
read for all-ones. That check could wrap a generic copy as well, so EEH
is not a reason. I'll fix the message.

> and I'm don't see why powerpc would need an ieieo() here when the
> other architectures do not need any serialization.

Patch 2 removes the eieio between the reads for that reason. What this
series keeps is the mb() at each end of the block, and I kept it
because I could not convince myself that it can go, not because I know
that it is needed.

readl() and writel() here are "sync; load; twi; isync" and "sync;
store", so each accessor orders itself against what came before. With
the leading mb() gone, a writel() that tells a device to fill a buffer,
followed by memcpy_fromio() of that buffer, has nothing between the
store and the first load. I don't know whether that matters in
practice; someone who knows the architecture better than I do would
have to say. The trailing mb() looks redundant to me, since whatever
accessor comes next starts with a sync.

> The way these are defined they are only meant for memory behind MMIO
> windows, not for registers,

That is the other thing I was wary of. lite5200_pm.c and fsl_lbc.c call
_memcpy_fromio()/_memcpy_toio() directly to save and restore blocks of
registers. fman clears registers with memset_io(), and ocxl reads an
AFU's global MMIO area with memcpy_fromio().

If the powerpc maintainers think the mb() can go, I'm happy to move
powerpc to lib/iomem_copy.c, keeping the EEH check on reads and
converting those two callers. I would rather do that as a follow-up
than in this patch, which only changes the access width. Or would you
prefer the conversion instead of this?

Trung
