Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798132143;
	b=Rt8A4A/6yp2Sh9MHEJFsq/uUWxMFyJlUE3djLK62TeWSOQd8xB+/IuLLi9XVTKY08t0h
	 BuNPfusj8K3g9r+w/IPnzK5jBf92i4RcbUUAliBvkeU+9GeH3/Yr52Jmj0aCTON+eXfIl
	 0+ubwm+KLD6LKwbNmTkrloVP1MozRuaOQKdilITy22tFRFE0wL3iYKHdszZ00QkDQm5K4
	 Asy0q6jl5SBODYBjV6ndWNvPq4xrXTOrHPQvcNhz+uwOhqb1CoUG6jCu3u7VztBVQpD0s
	 XrHvbJpat4takwq7ePxH0Dk2Fai3NR5B5tux4dqF11sZICq69S1Xw1DJ4Sx6ZVQd7Tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798132143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LyCtljEuWAKrm4NDoiH8Te8AlQJdqpUO6C1mOKtnhGM=;
	b=LUBUjjTeOWQQaG4nzW27epBGK9loXBai2uvqxEltv3QQN7/bJr8ogdGeok9OkLgReRX7
	 Paf+NawMbm7x3ar16hiWqzDmvyFhQiAD8RapR8nJj/FperjrtQ7QVqZjnOSZt4yEhysMJ
	 2LXciAAPbzKby+zRdHGgYhaGOSDEKGArrGfXV9h8xQwVxLow59FKKJNHHXGVj62/sm9Pm
	 YEnL5pOU4jhsCdOyb68gR9TPXtLrSKr8xR+cimnyNgEcINBo7uvjHVp0h1j4csw1qcbkq
	 FpV6T0zjgNSAeS0qm7urSCgFPlS0nsXsyvoVb7OLCJB3widLfv1kb5bHzUAG7XuTywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=faSdxT2X;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63CF8606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 17:09:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63CF8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=faSdxT2X
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4f154008758so272422f8f.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798132142; x=1798736942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LyCtljEuWAKrm4NDoiH8Te8AlQJdqpUO6C1mOKtnhGM=;
        b=faSdxT2XRUrr8IKflNMGuOWo5lSuc2/4Q61SF7WDw9ZDlxc+zuxplV1RppBfe7KvbE
         n7re0rlqOL8hSL3nqSl3TOOkQ9vhoNQ/DIEb3hxfmY9RQ7mB5f9+T3H5kV2hD4AfS4b/
         9hxfp6a2JofKUKmZguVCKT7url40/3y4H2dUC8XnyhAHMOotV5Q4GhrYUaMvgKFhAHff
         A3mHS3JL+KdNPVn+trdvmNTj8c+k3LsjGW+lIQmKAKZFnerymydVSz57Z3SWD6nio7ft
         O1ZhhmAK/hDjSDoVRnu/kcmHzhNSK4DcAYb8yG6mJGvHpNRTuI9hYcsllkDfS9aYte9y
         GK+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798132142; x=1798736942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LyCtljEuWAKrm4NDoiH8Te8AlQJdqpUO6C1mOKtnhGM=;
        b=2oIotQvph6fO25qiB034rEL23P7bW0kMcMV3quV9nkqXnvWKuKl1Pm+f8Ut6xVEFGY
         LIlTEYxyXMWWa4+FN0iYIrgLbawbSorsqr+arr5D9xUMIX5qq8cd1XvRRWT8ON1CFrU0
         L7atcyGcjJxhYMkgFi/rE/G7BP3RXFe8Q8J/a3NcsGQ7Dx+BhKVyveM9V08s4KBjMTAm
         lA3eSepmYu4Nekz6SzeiUJ+6GIkF8+c4yxKiJJeSnN5oxFgOvE1mW2aK3wu8MN1rdHcJ
         oGWfavYTscj9bZE8fnqJVdrXJVtU7HcfwuXH8ihMMAWc2808p7D2CZ++6h9pOyWGM69Z
         nFJw==
X-Forwarded-Encrypted: i=1; AL+hErGDT1j+FwkouHeEpChlHeVtrttloJiouYGR5yA7l6L87KA8NVSqh+7THmIlFXv1ssHa3kHBNNG5m8EbUdc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHUpfIyiaa5mgPE49yyHzNJqPfrLPKvUeKjQVkIaoY5gJ++wzaw
	DEkrhLNcEHxtEXwnjsIjRjV7UL7/rqnRiQSCwkAzX10xYwL07d64OVvD
X-Gm-Gg: AZFdTZei5rmBShMLNlsrFTqGGfFVfi5xE+XcQqsoOKfHLF8qkAvvzlfmpN3cAJ0mSS/
	O4uXNA9/dVwmfEc8u1thUl1TWcvAnAH5Z9Otucw26TcP8FjoaJpoKAvo6Cg2G6oSH92McKBgVJK
	GbqkekyTNUlUG2iSMpbBmsTq/Dn2yAUpSmAzL6HJ4PRVIWAo7divSH1LNa6/Dp1zUbhmlVzEk7l
	NRB8C8hUtJh+ZMojwqZc/5ukk9QnCiRYRMKTexLnRgGvs6HTyImpEuBBexvm8dUhMfLSNyZgV8X
	W/ohFzdh1iMBi6w6zPDlxwwj85S5uKdjgSxXz78ufEc0vgOiibb/zaYVrO+N4xGF9jiTrmNgjrh
	puykOUK2k3SubDyFp2b/snyh3Q7mZUM1tARt3rsUTKaIaYPr38VZImhv5gbjRMW2kk2BKWWZPHT
	L4+L30twUzu7b0m3Fxntj4vmF9g16F3pjQFUYzhW4J7k/esMHlrA3bnK3GReai3ChjMRJ4tOLFo
	IAreg/f6fLpcF9a7qSseuEiyEVKVSRhs6c5kb/hDTj913BfqyWQAXfQe1LBf8lUWoCFxSAdayJB
	wVFLg9r1YffsOZ9X6e3Tp19tOXY4sEtXUKh1J+n314V5Kp3jC84023SxwsuylDz8graTtf4w1IE
	tL3z8j66bs2JAo4dHZHY4RYuzWwMc/TDUK7y/5JxsHzqWB4MVW6Hl7Jfe+qL1z5AozJBasioWlJ
	aVRG6C9XA1wvSjBJZZam9kSKbxA0f/CvhxhDhMXTfcdCwX+JSipmPHtG4=
X-Received: by 2002:a5d:5d10:0:b0:4f1:5659:e75f with SMTP id ffacd0b85a97d-4f15659e93amr962190f8f.15.1798132141767;
        Thu, 24 Dec 2026 09:09:01 -0800 (PST)
Received: from localhost.localdomain ([31.223.72.176])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f1392ffdd5sm16633118f8f.51.2026.12.24.09.09.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 09:09:01 -0800 (PST)
From: Oguzhan KAYNAK <kaynak.oguzhan0@gmail.com>
To: Koichiro Den <den@valinux.co.jp>
Cc: Dave Jiang <dave.jiang@intel.com>,
	Jon Mason <jdmason@kudzu.us>,
	Allen Hubbe <allenbh@gmail.com>,
	Logan Gunthorpe <logang@deltatee.com>,
	Frank Li <Frank.Li@kernel.org>,
	ntb@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [RFC PATCH 0/3] NTB: ntb_transport: Lost link-up after a late link cleanup
Date: Thu, 24 Dec 2026 20:08:45 +0300
Message-Id: <20261224170845.37113-1-kaynak.oguzhan0@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <axolpjkthP4dLwJH@z790sl>
References: <20261206070959.8519-1-kaynak.oguzhan0@gmail.com> <axa_BkalxhmrR1nb@z790sl> <41bfe971-aed9-4147-be1d-22c33b8c9f82@intel.com> <aximxIOHIYGYMAWw@z790sl> <568ddfeb-b22d-45ae-a9df-85ffd68ac44c@intel.com> <20261209175253.12896-1-kaynak.oguzhan0@gmail.com> <axolpjkthP4dLwJH@z790sl>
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

On Thu, Dec 10, 2026 at 02:16:35PM +0900, Koichiro Den wrote:
> If you have the bandwidth, another option would be for you to pick up
> the v4 series and post a v5 with the read-back changes and your fix
> folded in.
> What do you think? I'd be happy to help review v5 in that case.

Hi Koichiro,

Thanks for the offer. I wanted to see if v2 of the read-back series [1]
would get any review comments before answering.

All v4 patches already have Reviewed-by tags, so I'd prefer to keep the
series as it is. That way it can be picked up without waiting for my
changes. The read-back series and the remote_rx_info fix can go on top
of it separately.

I've just posted the remote_rx_info fix as a separate patch on top of
v4 [2]. In v3 of the read-back series I'll also address the sashiko-bot
comments that apply.

Jon, Dave, Allen: if you would rather have everything in one series, I
can prepare a v5, keeping Koichiro's authorship and the existing tags.

Koichiro, thanks also for offering to review. That would help a lot
either way.

Best regards,
Oguzhan

[1] https://lore.kernel.org/r/20261210031104.2544-1-kaynak.oguzhan0@gmail.com/
[2] https://lore.kernel.org/r/20261224170614.35695-1-kaynak.oguzhan0@gmail.com/
