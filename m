Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212293;
	b=NzLUczZ5ypX/4xOvyG0ZPC2u5FYGbDTgiUIauq+dUhHbtOTysGO9U/ekDHgjsLMKfZuv
	 zGu/ciZ8oifChJyRcp+dbVJmmH5CQj0t8dlDXrGKVkNNU0T4COV5UBWg8IEkvmIgXbdbe
	 7+9U6blpY6Xi31Ab2ZT0kabyrZhXldfFGBNpN15YVH/FIprwIS8QrenQbMTE/jBTHZHky
	 yDJnDZCX5xxiVjnCCbgeHMpx4qEEsI5kqDvs9athshgPHozH6m4MWdkwTYyovjBlwHG7e
	 TXyIhcpdKayftDws5R20wzDgKZMsOlQ3P83wtV/VwAzL1ivT0a3MQEijNL/nMLZeW2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212293;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=HsO4Gh4lU2zRajg7GBmtU9ye/uP5NfXm8dBPz/knwFM=;
	b=o6XJaVBUh38UWFupay7GFj2p+KidYQswv8K/3UTPQfmzPlLaFinVXHnQyUeWmDlC4Uuh
	 fDSCtRJ3TPwoMj1/yziOmiYOFBzXAfWtYpKK9RtODLfEGQu5VlEoYtA/UCM8+JfJb5BvZ
	 1jub8Omo2ekjyVe5rA9y+bwYHlwcFQonGQJysSLc7G3u0ZNEx1aqEw9Ts/LvYLj6kT4Ef
	 O1tvgxlVYPqwRamevqS6fgv6MXm3MHQVR7jC1tN4tB+HE0IxlwVf7q1v0DM0B6Mkj/ZWU
	 BE31mYfCx1Y+u4kMl2YnJGoW89a1txFu7Xp4gIDzOCjeuCt7P3xBFDMO64cZeuISD4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tWoDuP0w;
	arc=none smtp.remote-ip=91.218.175.247
Received: from mta0.migadu.com (out-247.mta0.migadu.com [91.218.175.247])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BB97606A338
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 11:51:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BB97606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=tWoDuP0w
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=HsO4Gh4lU2zRajg7GBmtU9ye/uP5NfXm8dBPz/knwFM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796212287; v=1; x=1796817087;
 b=tWoDuP0wdakRP9Rwzq3VxqqvUm5kzi1UmAunMSZ5PQaF5ipac2bTDHaSWfpZ+9ZPsSjJYr1c
 eRbRLV1SD1ea9yIUe2dj4mI14gDhHv9tGiSRV5GbHoStc+Hh4/+jJ03vBJc9m7uMIgBGl1C88C9
 9qRn4KYHP1ab+97PhBOxoVc0=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id bfd4840924a82380;
	Wed, 02 Dec 2026 11:51:27 +0000
X-Mizu-Trace-ID: bfd4840924a82380
X-Migadu-Flow: FLOW_OUT
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c00d7ac49dso4091e87.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 03:51:27 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErERbEYpLC4rZAYOsjjFrqEKhRirqB5IPqgJCAMZNx4w0Qv3j//Nyjc/T3L4M8Pm4B1lpm9NP5XMLLWpdng=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9LL7twAnJvquYg9KuQ7r+wiNQkGeI7UlU2L4vde2mnufA4x3r
	HiG/pa5r45qVyI3eYC61/f4jI9iMkvrr7OqqwqFXmluymjY4axFPku3bIkt+i3BBx6F24sj7vS/
	8XPOaKWfn5Yc+C8lO1CaHgYvrzKyaCWowZ5eSt5gK
X-Received: by 2002:a05:6512:1110:b0:5c1:26d6:ef64 with SMTP id
 2adb3069b0e04-5c36ee58b81mr101869e87.13.1796212286094; Wed, 02 Dec 2026
 03:51:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125-host_gicv5_fixes-v4-0-0469743c47d8@arm.com> <20261125-host_gicv5_fixes-v4-5-0469743c47d8@arm.com>
In-Reply-To: <20261125-host_gicv5_fixes-v4-5-0469743c47d8@arm.com>
From: Fuad Tabba <fuad.tabba@linux.dev>
Date: Wed, 2 Dec 2026 11:50:49 +0000
X-Gmail-Original-Message-ID: <CA+EHjTyd5KA-HBXDnUJoYRys8TrnepKCO1oj7thpCJswBauq=g@mail.gmail.com>
X-Gm-Features: Aa3M54qkllz9qT7GNB94oiqfriTr8XThv_KQ8B_KZkny0TpzpT-zsW9B-bS2rLg
Message-ID: <CA+EHjTyd5KA-HBXDnUJoYRys8TrnepKCO1oj7thpCJswBauq=g@mail.gmail.com>
Subject: Re: [PATCH v4 05/13] irqchip/gic-v5: Use linear DT and ITT when L2
 covers all IDs
To: Sascha Bischoff <sascha.bischoff@arm.com>
Cc: Marc Zyngier <maz@kernel.org>, Lorenzo Pieralisi <lpieralisi@kernel.org>, 
	Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>, Timothy Hayes <timothy.hayes@arm.com>, 
	Catalin Marinas <catalin.marinas@arm.com>, Jonathan Cameron <jic23@kernel.org>, 
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 25 Nov 2026 at 14:40, Sascha Bischoff <sascha.bischoff@arm.com> wrote:
>
> The DT and ITT level selector incorrectly chooses a two-level table
> when the selected L2 table has exactly enough entries to cover the
> full ID space. There are no L1 index bits in this case. ITT allocation
> correctly rejects the layout and device registration fails; the DT
> path instead allocates an unnecessary one-entry L1 table.
>
> Select a linear DT or ITT when the L2 width equals the ID width.
>
> Fixes: 57d72196dfc85 ("irqchip/gic-v5: Add GICv5 ITS support")
> Signed-off-by: Sascha Bischoff <sascha.bischoff@arm.com>
> Acked-by: Lorenzo Pieralisi <lpieralisi@kernel.org>

Reviewed-by: Fuad Tabba <fuad.tabba@linux.dev>

Cheers,
/fuad
