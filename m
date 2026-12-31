Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719354;
	b=RFJCF0wCxY125uOATUFPrpCKc8CRkc0PWkn42u0otqaK8WgK6Q1FW5perR+Ufjzt7ELV
	 YS0K3c7KUakvYD7WdW+SsyXSxYUH1YrWC9TTWpVEo+L9to2ClIk5EtJOaJw3Te3rNbBAn
	 TWHy9hN3iJ9HJ40MfuHgOUI/Qq0b8dWoCp9LSMjnntnDw9b3Abc6USm6pNAD6/swEXQg/
	 rmuZhB3VSVul/0/8MsISXmLkDmV27ynT8Dzo6RCDtLKGJHGBR22zsIGDDFNWuJ2ixQeuh
	 m+WVw4fdV5+V6+SHhLKC1XIFjOluvWIcRxGa/5DwsvhxXCMxpmbbEDkLRzafJI67jwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719354;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=F7NRvI+wzosopmiZTxYRt/4ps3NX9vRzRTjaBOWQ+ag=;
	b=EWUciARLx30boK1rAVU7KIY0oB5sXZhjqdZAZsQd77elGCBmOt0lvIKdPu5mu2ed8IRv
	 f24S1BIVkwSLYwpud7d8EszHz+LMDBaaMIvMQi0Sgt/qmOTI25BrYk60da/B3ZqF75Ium
	 AD4DNCLlLc4jrXU34a+IqWqNvs73nUHyBVLs9WLsV91wmjDXE2pz8XNJFvFxAkrSuqNUO
	 eEmzPMEPod07iTkxEcu7v5IjQGHVka5NB2Xm0jIkFH/6CotpbklHq9QK4/QnfFolGqmI4
	 3NYq1X5/MZpP39T/HV86erFddLg74dF174pIuEC7qdHnCI4YnIEYLYkTPDwbinX0LZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2CnDtdf;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB813606A683
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 12:15:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AB813606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=d2CnDtdf
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4eff3b8cf92so4467661f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 04:15:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798719352; x=1799324152; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=F7NRvI+wzosopmiZTxYRt/4ps3NX9vRzRTjaBOWQ+ag=;
        b=d2CnDtdfYQXhZA1I/hn/S+IXxoK0S7MVboT/sPMrTCW40p2Y8ixLaskxDB+zT/oKnP
         T1VtbIdJZIh2jWsAT3S9PNUYOiddBG6+CEUn+ciktwHCAzK07GpDsdZQnp8A6PPXtPR6
         TB/a8Hj5RI13LnEOA96mMexF2/qAESma3OJwvyZmLutE+H6N8U0/Nob5mBCHBP6izEG3
         nOkO3u/EJ6s9ZxWxqAKzGa67E0kFxHnTnyN4QymVOvrhJ4Ik+Pu3lEoBboMAdIvHI8If
         aNEQrTny+rRmjyyfHUvqsruDx5HGKxpcD+FsDrXzl2dVhYLgVZPex1N71u5q+OrWktZW
         fx7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798719352; x=1799324152;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=F7NRvI+wzosopmiZTxYRt/4ps3NX9vRzRTjaBOWQ+ag=;
        b=f1fzfWkbgVKfbacSJM3VGjGlgmGjskMSLpGN7G47Q6bGlq4kzJ/0T+yYtjYcMiOwdb
         IYx6eD1yv8w+tHfEsE/E1cAjSWTl+Go47g0qneM7UQZCEKAUCdwUIz5pyqPG9O6kI02X
         Dp2sbXejXzWK2Lz4Kh5++qOXZTjgSVIvO81DrMSXIGbLPrzRmeOj46X+aD7LiC1iTZI/
         yiCJ8Cut/p1vBMObKU0xQ+ffMgmKPZZhXl63oZyDZywsiCcvNZSwdAwP+K607FlfWW/f
         PoyNYRKTfZN7FKujqizFuINzrba29usAr73eMmMgKtDL9iEU0xF7vqeqtYF7lpUG/P+A
         ml1A==
X-Forwarded-Encrypted: i=1; AL+hErE67InRUtiPER8rBn0NDHIb+TJ0c5nD1i3eY9dz1sfIsN8nlxNGNWJf2//STPXuk+GaNfbbuzcZIapmxys=@vger.kernel.org
X-Gm-Message-State: AB4q+uH3SamwUsyNxQA9ZbwS0DaHGwzTcm/MsW/wpXf9X9ZaxGy10psZ
	Q0AD91REQM5A5IsXI0xCq4orY6vDDu8o4I3oRGcIzpd8xcpeHiCJOYmk
X-Gm-Gg: AZFdTZcuwiw7lzpn+SlICTGmZ0FdPU1JPDvflpH/NbIVF28NbRy1jsuQJf+JFV5GUJR
	VbeeZ2KcvlgFRTULLAhVjF64YGSTs21yj//tNqQNF1SxfqulfDIjn5/usqp6dwRB7AUpxcIx/Lt
	WRwCVkP+DQ/s8gb1KUDUCsHJ8cHcpjO6bhA0MhejpXy7niSArS/RbnWPi5k5O8VrIptI6wABBGY
	jYxCV5KkJxjz9U+zQtqUZw5cNHxCvkF+deSp1SIgeyRxAuaRQWLPfxibRwr4Vd/aAyLsjyXrbeJ
	AjssSQBtZCKeQn/fdwSnOK/YboCS5xjXLX8gNdYLZPNsSIJDvlq0+PWiiU7lB/s2/huCiRV5wIN
	MomLKABMo5FNokvxuUkyTlyVY+X2717iMUZ3a4jG14mMU+JjooA5/EsSsQLlg2/G7B3VQZRejx2
	GVseUfB3eVqjTUIglNRL2McKUqdesQ2yUW9WR4+qK9D/9WX64qXiUOO6YK+2B49zSe41UEtRDg7
	g2KgV+ptc2kxkGU0/5ICpXUWzAhLzUWlBzWd9gspPnrSTwlL+8nXjeo5DaE9CzXjvQKCuV006fc
	Tj+0qN5rZj+7r04AXlNwgyF35T0aRdZNN59p1er6cs92Z3G64e9PGo0p3Ahi2QX8ozb74u0sBsR
	iOiwEtJ/9wlk=
X-Received: by 2002:a5d:588d:0:b0:4ee:1de7:eb66 with SMTP id ffacd0b85a97d-4f1729534edmr12782841f8f.27.1798719351719;
        Thu, 31 Dec 2026 04:15:51 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f134464036sm56857192f8f.10.2026.12.31.04.15.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 04:15:51 -0800 (PST)
Date: Thu, 31 Dec 2026 12:15:50 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, baoquan.he@linux.dev, pratyush@kernel.org,
 robh@kernel.org, rppt@kernel.org, saravanak@kernel.org,
 devicetree@vger.kernel.org, graf@amazon.com, kexec@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-mm@kvack.org,
 liveupdate@lists.linux.dev
Subject: Re: [PATCH v2 0/3] kho: fix FDT property access and stale handover
 data
Message-ID: <20261231121550.357f8641@pumpkin>
In-Reply-To: <20261230185325.3308678-1-tatashin@kernel.org>
References: <20261230185325.3308678-1-tatashin@kernel.org>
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

On Wed, 30 Dec 2026 13:53:22 -0500
Pasha Tatashin <tatashin@kernel.org> wrote:

> A couple more fixes from working on kho-ro series...
> 
> FDT properties need only be four-byte aligned. With
> CONFIG_UBSAN_ALIGNMENT=y, a regular kexec exposed misaligned 64-bit
> loads in kho_retrieve_subtree(). With reserve_mem=, the same problem
> showed up in memblock. The first two patches use get_unaligned() for
> these reads.

Can you use a type that has 4-byte alignment for the relevant pointers?

This generates two 32bit loads on sparc64.

typedef long l4 __attribute__((aligned(4)));
long a(void *p)
{
    l4 *lp = p;
    return *lp;
}

David
