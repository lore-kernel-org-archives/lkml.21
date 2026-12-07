Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682152;
	b=K9zvCkBsl5Da1iIf8Srt/UFbCB/IfpAJwXXo/w1LGkqV/CGDzP4L4nvke/jMoi17EvSK
	 gclU+rr494MFuId+/iil//iHU98gJAI1hbvRoSZSZ87sbWY6PCukTyaXCt4YWjjIl0kus
	 Yak/le8hyS5r/vsgmByViGRQptMpwuFN6Qu664JzbbAottUnemiyUQwQFzZxL8hP/ki5X
	 gVSD7oxzW2fCTlom9JbXlcRmIMQ+JpBnLyZOrQNWgeyer3ddFL4u5r2ZmLYFNrbTBosFi
	 x3m8MOQOh2UHG/6YaPU3xEuRaT9lbyqGuzvIIsBrpKmebEswfzTU+9ulWZKuIn6ulgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
	b=WOvyKshPLixQOaVblVaL5Bt/n3k7B58KgH1Vkx9g9YO4qx1MC6DyWD1FIPy6Py78SUoM
	 lD9K2U5ZVkomluSFY9DOr2GtsFVF2LrKC/MiCjkiGBd+5diflErrjp8tU6FERct3TLT3v
	 HQxKipl2ECZm8giQD9gOqn7isADPoimWnodPWDv5QW9sRkN1LQLKgZQVwu7FwYIF0D9ID
	 KtpWDiAhwz49QuEvDKluoop2reA5yEC+aL5Cgoe4lgeWmlOmy9vRMKgC9T0d8SsCTA/dH
	 wmNZjEBtt0NkgEZBM5UaQg8h5BXw4bKuGz3j4DHSctVvGEu4eyRrnrzdfL4/eWbLPnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVtpEDEN;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FD42606A690
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 22:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FD42606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVtpEDEN
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-491846221ffso3371419f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 14:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796682150; x=1797286950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
        b=bVtpEDENLB7GacjU6J/qRcwjPB2Yv+CH+///AQe2Y/lq91dIWYTZMmAr4PthY1oBmx
         tZoh0fJoKMy9aRBIJT0C2swwFtCssMewFq64yGj1RL9ZpBpl4Pxy5BcjxXWZLMvMWIbG
         /gisaAN0mBlJ0I/yKeR6Jj0aJ2/6moVRfQ6cvNwElfGkOKVV1Fx+pmryJRs6IwFbYFeJ
         h6cKgAvN/xj0V6/xzsCsXUC7FHlWnY39/FFWigi3R2T4TsA3VuinsQzc5Ks9bw6wYsza
         tbMufrBZdiuGDx9WJyV7yyVHgodKfK4qpJmJLEkuQGOoInHFX+s4a3HDokrhhqr+tgfK
         IUzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682150; x=1797286950;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
        b=e0T+1bofJy3+sKn0tcP93Cnrfmo/gXezeiiTZG+JICuhCTrTkaWS/N2fiLPwkFQ377
         pCoOdWMTdK/ZYkayG9O+Q4LvIh31+f1/Z5/kJysRR7W+pwVfu06MtL6Ob2CK3b1Sqh3O
         LrVHnfEl7oyL9RJ3JGnxAv+zYHBuiQf2OqUmew0NKabQm8X+qpp4Q7BN9+JTZFlN7Mxn
         QmMOnaiqdEdL/gaIHE9f/2L8cLy/rkmil67Ji0jIGcgu0NIfQ6X2+7ZnoamEFoHyP0ri
         e/QojazYDG1k9JEBgBlBBwDUhaucdOc6t9oInO7xCCDaLz4xZjyxTM/byBAxKk8qdK1b
         qTQQ==
X-Forwarded-Encrypted: i=1; AL+hErFhOFhFO+MXuVmrxMPkla2NTcW8HC87BUF7y2fV27p5j03TIu5tgMy8W+FJGJEkcXl06xZCT8p0yBVkxn0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPFFFML6f2uyg226Xb+Aq2+V9Jbf9izM740Yx4NNYvLikghDi7
	WiKbWNZzmDdI9sbZIX/jpA3CETGlp2fY4pHqIEc9TIhzmVQxV1yJ0+t/
X-Gm-Gg: AZFdTZdUxwUW/TfYI9EyTaY8RfbB7VHTCncHjBSyqiHMxMrnwNzFpgvEVp4aMwzMVtW
	vW8xiPdy8Zki9awAvDalNrW9yTCKfXI9Xo1vG09nv7pcCnK4WQm0l6nwWJxs1oZWUn0jNlvYY4z
	fkL9k8XWqtyUin9ssNCX+Xg8AQXUrEHJ9pmasMPX8Gi61HFzfkQx8N+PlxzHKju0O2ywd8Vbnjw
	Ez0uWyLOGu34kdfmmXhfHsMT0QCNN54TWvIiM9K5XHkeJ/rNYDxscXsD7LkkCkMEe0L6f107sFC
	+zChD6enyxXrSOEl1rYfF4mL6ug8wE03EQxt7hnIwVIhYBjB8xcFCNwJmEmKy/+rRsFj/QIqBUR
	cf57Mtum0ZEwWw2Su42Lvd50VARjSEne+1tSj0Dd21bpHCMf+HJ7oCPXFeJHAtpJuvrQ3rYv40A
	MRZZDnhWkjKCOsIHQIEEJ3Lv1xkcZv6X773Pfb4CPv3F6eF9o4cC1lDLIjLl5j5YOwzjTh4JGaW
	CMFkBMTNGn0UNIDEH96jVxygI8FqlvzCKq9WpgF25aPgQEwzEhOVz3LlfI9WPOWF0XcpIt1cis4
	17gi4lST/9smCjrlCwYlfxKkfiLCV53jU+qU8nnhIrfHyrsk/rccJMZvfhV/9puf
X-Received: by 2002:a5d:6f18:0:b0:490:88e5:92d6 with SMTP id ffacd0b85a97d-4d1ec63441amr22736891f8f.49.1796682150328;
        Mon, 07 Dec 2026 14:22:30 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ac3sm25251606f8f.13.2026.12.07.14.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:22:29 -0800 (PST)
Date: Mon, 7 Dec 2026 22:22:27 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>, "Christophe Leroy (CS GROUP)"
 <chleroy@kernel.org>, linux-mm@kvack.org, Adrian =?UTF-8?B?QmFybmHFmw==?=
 <abarnas@google.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Andrew
 Morton <akpm@linux-foundation.org>, Andy Lutomirski <luto@kernel.org>, Arnd
 Bergmann <arnd@arndb.de>, Borislav Petkov <bp@alien8.de>, Brendan Jackman
 <brendan.jackman@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, David Hildenbrand
 <david@kernel.org>, Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Huacai
 Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>, Kevin Brodsky
 <kevin.brodsky@arm.com>, "Liam R. Howlett" <liam@infradead.org>, Lorenzo
 Stoakes <ljs@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michal
 Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley
 <pjw@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Russell King
 <linux@armlinux.org.uk>, Suren Baghdasaryan <surenb@google.com>, Thomas
 Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>, Vlastimil
 Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
 linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <20261207222227.0c03ae0a@pumpkin>
In-Reply-To: <axbcpoFlFd0Rrliv@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	<20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
	<20261203104925.77590A0b-hca@linux.ibm.com>
	<axF9BESVLl_aMnLm@kernel.org>
	<3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
	<axasUJOknSdOWZfc@kernel.org>
	<20261207154905.27838Ecc-hca@linux.ibm.com>
	<axbcpoFlFd0Rrliv@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 7 Dec 2026 18:19:50 +0200
Mike Rapoport <rppt@kernel.org> wrote:

> On Mon, Dec 07, 2026 at 04:49:05PM +0100, Heiko Carstens wrote:
> > On Mon, Dec 07, 2026 at 02:53:36PM +0200, Mike Rapoport wrote:  
> > > On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:  
> > > > RISCV names it set_memory_rw_nx() not set_memory_rwnx().  
> > > 
> > > True, but the essence is the same :)
> > > And I like RISCV name better.  
> > 
> > s390 would have named it also set_memory_rw_nx() iff set_memory_rox()
> > would have been named set_memory_ro_x().  
> 
> > But maybe it is only me who sees some inconsisteny here :)  
> 
> It's inconsistent indeed, but unlike rwnx, rox can be pronounced as a
> single syllable :) 

sphynx is a single syllable, rwnx isn't that different.
It also depends on your native language. Never mind Eastern European
languages, Welsh has crwth.

> 
> Do we want to vote? :)

Pink with yellow stripes?

David
