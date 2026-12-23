Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798056934;
	b=veL6qXWT+6/EM1XEDiEQjXIQoUToST5eLJyayMh4YOr74dk3JHeIEhw/jaU123ZKbMn5
	 gJFSTL8NAw9pZ8KNGfOOcH/R0bQKNY0s84fQ9gRn5WG32H7wid2t2Nbnz61bqccmwQN4m
	 x6ERVTrR/D5XI80x6MX70jDdlQY3FtOk7lM5DVYt8uunBB+9JFTsEklOeezldqsACquXG
	 vMRLgbOTUJSWahs3KLRjL5LiXX+MpsNx/a8cX0ODLDwFrcsIwJMagK99wOksIyBSUuwbA
	 6MxABLlzHjx9VRwuVqmgawuZyqIIxHS8k6IixKeu8mx4ElWgsdqS5n2T/1IeU0cTclQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056934;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=jefIdVH5yplfiU8jWacBR4E5ZQVwEUJzjnDcLERNkOU=;
	b=yAj0tpjml3Eavh81TlakpaX/HALWWzW0+mMytYEaPt/VKzC/e02DBuVm4zaZ4wsgkUf7
	 BZm+XtNYFbRvf9NqGewmCtUrZ9z6yFLZECwxkxz/ufa6A6GAgq4FAyegDQvxxWaScRlm7
	 wfy4V/8EdqE/BwUv/9UN1RTfKwWE01ISAYmHhni5tzNUEhfImP6CZ0kbsN0gPIiAbW7wE
	 5p6YJToYiCOR6Cn2DTq4X5hsr4y/yWo0ttPLlWFwpd/Q2XaqdKnxSocS0RQTjG3Vvf4w0
	 3GHQjg+NZ5hlSiqZNtIAo/+qQ/zYFSOq+5Kfp8aDJarjGXn89bln9YIpIiVQNPzhHNw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NFMTg/RB";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECA18606A31F
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 20:15:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECA18606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NFMTg/RB
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so2898535a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 12:15:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798056932; cv=none;
        d=google.com; s=arc-20260327;
        b=Yh/27RJOgREF+xYR2L0sWyVzhw7Z1NhkV2LnUSO7MT4Kjb5UTaaTKN4iXSXWkOIIe7
         0MRdbkMQf659sMh1mRJjpkVGkgpKx0po5OtgXO3b8y+wNxuzVX5HWZlzr9vXBVRXKCdf
         yUyrUgFMs80B2OicVNpNmcysB/Z6DSRxdbHb0SAfF7nTvs+WfDrLACL7cPBdYPSeOOjL
         SAGWuG6SNTtYsfY0aPq/AQA7z7Axol5YBnd4onN1eMCepoNZ5PvuLzav6qFke68Wnsgs
         EJjmfXSjYdusdD0ki87QEsJyB8K8E46fA/K/yOKFvOOhlX/lFyNWbabb2QzOTA4dA080
         Km3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=jefIdVH5yplfiU8jWacBR4E5ZQVwEUJzjnDcLERNkOU=;
        fh=bRS1R2DLgkOKGPSALaVLBNcfOelNX+tFKm3DW0oKARA=;
        b=jqp29xkAbew4Iqtzbj3KE4nSv7tB0FI12xYSsE0Bc4ZFQnPXAClS1t/sQIFmfpUG2V
         RgDvB/Z64wXrJ+Wwq8cZrUv9XD7xlnpxZhO8Bjl/oxIuiPzbbMBkVJINwX1vFNck/KqL
         +JfIzAGR+pJ74aIuxzuaVKtHWWeIqRSfxmhzSTTbpCKgPel2Wy/Dr78yEg6EnlIFSasY
         bSnMdaTrzshi4eDayfvmIu0hUrTFF8/lCe2ahQuzDz739ZtjeqOPVdtzj/VQA0XEiigv
         sU+CKz9/mxRHzL+FAth3SD0BpbInbxOmwztfyoA2nw1J+scEDO5hqVTCCseUJCgAgZOX
         QZEw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798056932; x=1798661732; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jefIdVH5yplfiU8jWacBR4E5ZQVwEUJzjnDcLERNkOU=;
        b=NFMTg/RBEcbpL0qJDaBdxPsiIfJjMnm8ZVRQxSJrNH9PVwB+rxAhhdTE4gjYFVovmA
         1AOgKd3YGdQce8MF2JDbkqfImMr4wM5NhxKwcsfjnSesLnUhXVILlRB9JkvJa/sNsscX
         qNT067u/DMzTObp82U+NPw1wp0SphJZBQlZXZjyJYGCYlOdisT6HjtnpclODGQcNrWhu
         JaPqldhkNNtN9ORHNdW6jRdnH/pOaKy2+lZTOAPWMFMW44cPvXveRDasqarQNeBurrF5
         QsoOcdORhWF7l5KoYVJ7ZsW29PsAQ6r1u+1J5v2dN4HlA8ljjp0WzGNH2jrzwUP+01R4
         xx7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798056932; x=1798661732;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=jefIdVH5yplfiU8jWacBR4E5ZQVwEUJzjnDcLERNkOU=;
        b=cHdsYgErELxZv3XtZY40wlL4aSAKm78qIsA+O9Blk6wjUNO3y9El51pk8VTFz+cxUC
         bkYb6MrTv+gfJ627jxzSgQUbryc+wHu8CzfNoZuLuT4nzAj+Bsu7zH3Ywk3g5I+cI7Lw
         X0el75aeWd8cDKyjjpfIWxeHl5/iO3sWN1R2gj7HoscnG+swpOV2rlDI+JFiR9iuXycZ
         TnPiKg1UQ4GZeSG3fxH5a66UItzLLeIoWATWqJkUf9ULZJedCFQjjGsAHNN08+W40y50
         FsSTIvMNllMePU/G7NzctyUhRe7H3t9ulebokAtwuP/FHEuQKd/dqNI2JGNlyUjcYhpJ
         6+Zw==
X-Forwarded-Encrypted: i=1; AL+hErFeJaCzEG/celdE0uirACsIVT7kVjhgDYfve/5K/xFRELTXZNtSF97PaZkcgSpPPwEWwDYQ6wDklMTjTgY=@vger.kernel.org
X-Gm-Message-State: AB4q+uHvwwDpbVptJ2wzgKJjZwQAOtowKSRSNJcUIEQpQW85IGVd5SMb
	3yX2IYI0EDTjhf3R2vbnoild57v1GeHa3P72C6DVA1KCm97+Zmx0mlaQPv67uLQBlo3AdRyh1nY
	P7LBrMqjoGFGT2XJxoWcQ86Bgaz6qpeM=
X-Gm-Gg: AZFdTZc93aqVNixCwu7ATriZ9Ndq7c1F/LRskXARntR25CcCUqaKxVGVa+PRO4060Qk
	5svGQ1Ok4wX92rVXjEwQvruL7NRB8Oe51hsOgaSFi45CAlDBGWz3k2m9+mJ8QwS6GGTxNp5lG8m
	69h7T3Yoj1wRt1ElJWjNCRvrBByAVRNgGpuRIvRNDCQ9vPLCG2cezXwO9UHWNoeDxmENIuSFGyt
	R67EV2iSi0+21uC6m4DoLGQqCIEacoioEGiLGeJBoG9CxS0YtQSH+5KaRGgZnoefQ85MM1nH5Mf
	CvvULUcykFN+9B/w73C5Mvm1v8Qj+IlBEmrW1cZwCB3PjYakDDyHhYbBDLbbJ4lpgQ7hkWFnCqq
	yJHOZIxSHpDm68DkpL1XvAh4Ftbgd0wxMfs9gM8f/euO+j+de1ZchKfT7
X-Received: by 2002:a05:6402:3717:b0:6bd:37e2:d068 with SMTP id
 4fb4d7f45d1cf-6d2ff300e76mr3992155a12.8.1798056932171; Wed, 23 Dec 2026
 12:15:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261221171316.1184659-1-sashal@kernel.org> <20261221171316.1184659-200-sashal@kernel.org>
In-Reply-To: <20261221171316.1184659-200-sashal@kernel.org>
From: =?UTF-8?B?0JDQu9C10LrRgdC10Lkg0JLQvtGA0L7QvdC+0LI=?= <alex0plays007@gmail.com>
Date: Wed, 23 Dec 2026 22:15:20 +0200
X-Gm-Features: Aa3M54qvPKWQeFpYwbsH7qeVah7GN-0-sLXuUiLVbYnDsLlOKLH4G50mmwj7HCo
Message-ID: <CADv=UDdSxi0YCUSkA0dnF_xQeE3K21GQ_HKPM39t+HygqS6SEg@mail.gmail.com>
Subject: Re: [PATCH AUTOSEL 7.3-6.1] ALSA: hda/realtek: Fix quiet speakers on
 HP 250 G6
To: Sasha Levin <sashal@kernel.org>
Cc: patches@lists.linux.dev, stable@vger.kernel.org, 
	Zhang Heng <zhangheng@kylinos.cn>, Takashi Iwai <tiwai@suse.de>, perex@perex.cz, tiwai@suse.com, 
	alsa-devel@alsa-project.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Mon, Dec 21, 2026 at 11:51:55AM -0500, Sasha Levin wrote:
> Hardware testing of the chained form and the physical LED outcome
> remain unverified.

I tested both forms on the affected HP 250 G6 (103c:832e), 7.4-rc5:

1) Upstream commit as is (no chain):
   - speakers: fixed, coefficients applied as expected;
   - mute LED: broken. The fixup is now picked by PCI SSID, so
     ALC269_FIXUP_HP_MUTE_LED_MIC1 is not applied and the hda::mute
     LED device is not created.

2) With .chained = true, .chain_id = ALC269_FIXUP_HP_MUTE_LED_MIC1:
   - speakers: fixed, same coefficients;
   - mute LED: works again, follows Master mute and zero volume.

For reference, on 7.3.7 without the patch the LED works via the pin
match (ALC269_FIXUP_HP_MUTE_LED_MIC1).

So please take the chained version for stable:

Tested-by: Shredrum <alex0plays007@gmail.com>

Mainline (7.4) has the unchained version and needs the same chain as
a follow-up fix.

Zhang Heng, Takashi: should I send the follow-up patch for mainline,
or would you prefer to take care of it?
