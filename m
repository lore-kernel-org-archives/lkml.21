Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797240670;
	b=WA5UH/TRuRIkmeTG8FxNYfJHno57keI2oWAAlV1cBjDW0NYd22EOYEqzEZ0BjWWbUm+7
	 vKhOM3f/f+utStFR/s56DwSysRGNb0e85Rn9tVXFJ5vL8baNEfKvgr68zD4LUS+QqM953
	 +AnUOQeK0KzVkdNURTrsBh0sxYS7HegAcEpQM9+3HFaVtCcO5ZlJRIYw146LjCWUezvUy
	 48CrHRBtxe7XXHueUl7Sb5ncPjjZKiJw9ke+y1uTaRBVVfnpV9U2bC0goY7CbesdhFDLh
	 bGhwGVsdETFvsAr/EjfR1jNZcZFLTg/rUFa8yXRTmmNHk5BO10/gW4MzTi35BEoLMyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797240670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=dYh+bXgZSQTrRYlgwz6pdrBrPY4yTplaAqk8gdMZvwo=;
	b=FOxBZHTi1YRJDKFWBXl2Jekxfw4CFfpoi/9jP9+uHqUHnpq5UKSv/Z7nuvb3+uyciN0H
	 r6v0UKsIY48TiCguG1u/t/yoy7MUzVhZVpA27hxc2dBFYIAygx9HrxAwIzdj3UH0V/PCz
	 c15XHXywdA9QNYfrCs+Qvw9UK83x1/kV22/40Vf5qOUWi68jXIgXie77h6p+bFfblvFmf
	 oJ1mxVi59XP75ckXtX/OU9nVzHHF4SeGkUPin15mI9CaNzbYvhxD7HxpgKSf4/5sFKWpY
	 7roln3vGpv6a0NphYGClnB+IpFUHVkvg3BALL3/EAOhCPRpBM5Q1K1k+AaUhgKX7wzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VEgHAXfc;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23E90606A330
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 09:31:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23E90606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VEgHAXfc
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a358881793so1855749f8f.0
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 01:31:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797240668; x=1797845468; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dYh+bXgZSQTrRYlgwz6pdrBrPY4yTplaAqk8gdMZvwo=;
        b=VEgHAXfcA4EG7SOXj9/d1oVo5Z8nkEDNulLY2RwknTtPwIkySANyc3I9yOJFwwaZ3x
         +sS8hNTIX3PEcihdoxPbyyX5iNHZh7XUEweSbMa/rbjTdXWaCchPQdmRww9S4PSktcmA
         UFJq3pZ6hYLxhar7mjjn7YFQbuyhGPzqVacYAUmA/LpMY/mYQ2dvs/Uz/cY2hyVDjKKs
         tecMuNixyO95GX0G4dp/jVVa/0y8iHqC88GqbUPCtUyZKxy0hRznrKxEOeVNswscXy6W
         WIxs6mRsKlLuRL51xC/Bfa1v0JWREGpJhr4EfxZmVyNxExibg0rfOSps1e/kf+r0AY85
         NXbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797240668; x=1797845468;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dYh+bXgZSQTrRYlgwz6pdrBrPY4yTplaAqk8gdMZvwo=;
        b=xg1ZsxTSabISCMoXSPZ+Hin2WmACqNAAPaavUTNUZlnHK8eInZ0Ft5lKDd89L1w/Me
         yE7RW5GMzc/fOUq67rkBwysReDwbkIGiWSwjl9ukWUgj9G/v8wVA3U0W1OyDoTARo+2n
         7Wwb2TzDNmtTu6jHiEdBkA5zbyvez86Q3+4uyYK8J04UZof9QUSWmEz4Iy39LSpaf2Fr
         I8L23XTrlrQmVrolmbk9VsNpy3iKXOMfa18uaOc6HU6GGs5o01ICmiWHSKp3JPV0dw/4
         bHbz6eLQ+Qks9LdsISMfc+t+nLOz0KO/0vFSZvQ3CNqkxj7Pgst5cAhoTVUYY0PAhQkz
         rdpg==
X-Forwarded-Encrypted: i=1; AL+hErG7xIQPk4TMAO3gY1hUAF86DHFqRAiipOhrNRhML+slrNVlv3nOYin/XMBIecDhPZqJsTJigKGE9rjop40=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHsbrU6nN8AvHSm1l63406rVEriwUgW2yxrY7zbkI3Z4aMmcw9
	C+dGgrWjHn6rhV+hICs+94r4VHu/ASD+E+XZ3/YnIqLI0d8/hYiuJv/dPQR0c9M8eA==
X-Gm-Gg: AZFdTZc7I8Grn8iKHBHfiimJq1su40ziNYyDk/VebabFVYIlg2j1X2wyEuapo6KJaZa
	lNG0cILo1BhjyAw4pCU4LSNvZgrMU+TvCVB9A/bsnSIog75bQeBmzPLq8DGAligOFhgjKpI6PAQ
	/wdK39e0LTAkLFh/3kJITfkycylbmBY7bE6fjfxjAWuXbUdT82kAexWv+It34BSM97rP6OUyGEv
	C8pdNPpYU3Hbc/9UmJYo64gYEgtHmFnIrQzpOJ/8TCCH/pD+KO29rLf2EQe3bL8YB2BSDb/IEtA
	fzsvXB8TzNb6tDLIZf2EpV9YUsBKXQLz6y5P04cVBUIrYfmJh/o+Nwio50MsL/JGN8tA78pV1wp
	0Q+MFnc+R+4QTrTxZvUJLfY6qacefnN8wesoMaub44PxRhXrCfdDpwiV5Hg8UeO8ccuAjbeg/Bt
	KZOiYqlJUp9T12KkfWRuKM9zVS8WIO6Sv5Eb2eqNzaJ8xyf4FJqH1L2/zQbt4E0XG+e0+IV79Dz
	P/QRFV7DxXDFgiuykhF8NYx25KHwXn5FKSdHABaZ3+yixq2GExjs4+Nx0YexeA/1XM8cdjX+zQT
	XgQKNxRsQSxFur3vH85aFMWzA8ssf2jW+VPQFb/BLe5uTFK0a13jY6jWfU6F63INPBx7MrP9AwW
	B6ITc0hTCwoJhZUXCSVp/86Wt/yoOh3iMEXlcw9zEcbI=
X-Received: by 2002:a05:6000:2506:b0:4e5:5137:a620 with SMTP id ffacd0b85a97d-4e55137a795mr10179223f8f.19.1797240661387;
        Mon, 14 Dec 2026 01:31:01 -0800 (PST)
Received: from google.com (0.182.34.34.bc.googleusercontent.com. [34.34.182.0])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c209221sm8203724f8f.13.2026.12.14.01.30.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 01:30:59 -0800 (PST)
Date: Mon, 14 Dec 2026 09:30:55 +0000
From: Vincent Donnefort <vdonnefort@google.com>
To: Fuad Tabba <fuad.tabba@linux.dev>
Cc: Will Deacon <will@kernel.org>, Marc Zyngier <maz@kernel.org>,
	Oliver Upton <oupton@kernel.org>, kvmarm@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	Joey Gouly <joey.gouly@arm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	Quentin Perret <qperret@google.com>
Subject: Re: [PATCH] KVM: arm64: Retry a long-term pin of a protected guest
 page on -ENOMEM
Message-ID: <ax-3T4S_yZ1cfld9@google.com>
References: <20261209082612.248647-1-fuad.tabba@linux.dev>
 <axpsPsUK67f2h7HA@google.com>
 <axx4FRMNEwMseO3Q@willie-the-truck>
 <CA+EHjTzgWUNkoB3vcqabjLxWmTHqfo2VV7P3mgbvoWkAw0MBfA@mail.gmail.com>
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
In-Reply-To: <CA+EHjTzgWUNkoB3vcqabjLxWmTHqfo2VV7P3mgbvoWkAw0MBfA@mail.gmail.com>

On Mon, Dec 14, 2026 at 07:54:13AM +0000, Fuad Tabba wrote:
> On Fri, 11 Dec 2026 at 22:24, Will Deacon <will@kernel.org> wrote:
> >
> > On Thu, Dec 10, 2026 at 09:09:18AM +0000, Vincent Donnefort wrote:
> > > On Wed, Dec 09, 2026 at 08:26:12AM +0000, Fuad Tabba wrote:
> > > > KVM resolves a protected VM's stage-2 fault by taking a long-term pin
> > > > on the page and donating it to the guest. For a page in CMA or
> > > > ZONE_MOVABLE, GUP pins it, finds that it has to migrate the folio, and
> > > > drops the pin to do so. However, if another vCPU's pin_user_pages()
> > > > holds its pin on the same folio, the migration fails and
> > > > pin_user_pages() returns -ENOMEM to the vCPU that was migrating it.
> > > > That vCPU's KVM_RUN then fails.
> > > >
> > > > Rather than return to the guest to take the fault again, which would
> > > > repeat for as long as something else holds a reference to the page,
> > > > retry the call once under the mmap write lock. Other vCPUs make the call
> > > > under the mmap read lock, so they are kept out of pin_user_pages()
> > > > during the retry. A second -ENOMEM fails KVM_RUN as before.
> > >
> > > It feels like we might as well take the write lock directly? The hypervisor
> > > abort path is serialized anyway.
> >
> > Is it? It really shouldn't be, so I'd rather fix that than make it worse.
> > Which serialisation are you referring to?

  mmu_lock
    host_lock_component
       guest_lock_component

That's why I am not sure the read_lock before really changes anything.

> >
> > > Alternatively, I am not sure I understand why return -EAGAIN isn't a good
> > > solution either?
> >
> > Yes, I think that's a better fix. If the VMM tries to map pinned memory
> > into a protected guest (e.g. Fuad's pipe example), then the vCPU is going
> > to stop making progress when it tries to fault it in, but that's on the
> > VMM and the system itself is fine.

I understood from a previous email that this problem could occur with thigs
outside of the VMM control. But now I realised that wouldn't make sense really
since the lock is current->mm.

-- 
Vincent
> 
> Ack.
> /fuad
