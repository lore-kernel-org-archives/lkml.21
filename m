Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797061018;
	b=Cv/++UCoI9VHU8SQspizaafQOxwlXI/gV99YRmEK41XI6glyOXZFyDyGuIrWa9icEawy
	 YvMTw3vl3dRcnFt5+9ZSLh4pw7H1HalPvUXB9Y3z91r2ty6UzJu/r+klczwPEg8dLata2
	 Pcu4b9rRuqr6M4F91NeL3cV0lv8xUHu+tJUk3p73TETKDdAjBfPs/m9UJOmlmXIFgXSjT
	 1ftP0qedP+IRtcJzItahiXhCqVEb1MpYwQZ3QKGyEmOCdLaanrK+Q3y+TXh/BedPvNabn
	 GWKUI9yaJMQKEFZIFIkQ6we/3Mg+n08VpOffQLqX4FSA8S3FusCt0c5KREnqBXNBVzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797061018;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=MRmFjUGEU4pdumBOKhEnuEeJFs+FLrTYfOMM8G1tQR8=;
	b=kFPPhHJFg2aAb5KrM4cPX7lJu+zMwpIgl1S/6ztXYvh+qVPpF2fMLpiVqgaDrxpxzYTm
	 X2Jgo83PNDdieGUsTzx3WROiyVWK4sSbZcZgCe6IG32nCvgllbKqZWavpBVlUR7nWTwvQ
	 IY9deEyBviVDrUylT+r9m9qg9x5Q6qLEbiyPsHkaaidMAMHEx706R/jLbgkXiUAjPnU7A
	 r4prFrgkU+h1htXPxzu6MVJpSvtCx655hO+9x6TgmE4Jo7Aze7TbMpYsu8TeAZ+BLpaSK
	 DKd3jCd79Au+v3EDszrWu3WfnirOD6PB2poiHoP5WNCnLwViYRMzaLO3acbsLEHGlSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="V2/UUIVQ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 343CD606A31A;
	Sat, 12 Dec 2026 07:36:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V2/UUIVQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E791F00936;
	Sat, 12 Dec 2026 07:36:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797061017;
	bh=MRmFjUGEU4pdumBOKhEnuEeJFs+FLrTYfOMM8G1tQR8=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=V2/UUIVQAtDD4JXhChMaM7bYmYjHjrtv2SR59KbmelqA+6Ow0jPNUdpNmGUW+0zsv
	 WMw3XALrkg/jj1JFu5djUvVp6oQNH498ygvD8dho0pjJ5ULLX33QtBRZzZWZi2XgxX
	 pzOsdA8Qb6T7Huk4Ykw7ZFVJO7YI+oVpPonyq9DD5iWJ/WVQkPFyGNRPJtKDfc7UiO
	 GIpqB9BY/ADipUwFRej0d6nUA8nh5WvqPdSiTe6recRsI5zbqB37P+XHHRdRqJdbgP
	 Pzqlwbt/nffmJnW4oydVRVYdSq7YT5rHSGNNYUlpW8/IXu0Dzyw+N0FCnW7qW3CMeG
	 q2c71QJvZApQA==
From: Thomas Gleixner <tglx@kernel.org>
To: Alex Elder <elder@riscstar.com>, kernel test robot <lkp@intel.com>,
 Daniel Thompson <daniel@riscstar.com>
Cc: oe-kbuild-all@lists.linux.dev, linux-kernel@vger.kernel.org, x86@kernel.org
Subject: Re: [tip:irq/drivers 64/66] include/linux/irqdesc.h:82:25: error:
 field 'irq_common_data' has incomplete type
In-Reply-To: <f218fe1e-8b76-466a-ae46-41b70b08eb9a@riscstar.com>
References: <20261212004313.QTsPUaG4-lkp@intel.com>
 <f218fe1e-8b76-466a-ae46-41b70b08eb9a@riscstar.com>
Date: Sat, 12 Dec 2026 08:36:54 +0100
Message-ID: <871p7neyqx.ffs@fw13>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Fri, Dec 11 2026 at 21:37, Alex Elder wrote:
> On 12/11/26 5:50 PM, kernel test robot wrote:
>> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/tip/tip.git irq/drivers
>> head:   2204e3b351575f9afd192735f7fa7defbe48bf7b
>> commit: fb28e33fb45cc12c33753b022f929f2c02eb2d8c [64/66] irqchip: Introduce TC9564 SoC MSIGEN support
>> config: s390-randconfig-2200-20261211 (https://download.01.org/0day-ci/archive/20261212/20261212004313.QTsPUaG4-lkp@intel.com/config)
>> compiler: s390-linux-gcc (GCC) 8.5.0
>> smatch: v0.5.0-9187-g5189e3fb
>> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261212/20261212004313.QTsPUaG4-lkp@intel.com/reproduce)
>
> I need to do a COMPILE_TEST build on this.  I'll do that
> tomorrow and fix up anything like this that I see.
>
> Sorry about that.

Happens. I redid the commit with a depends ARM64 for now.
