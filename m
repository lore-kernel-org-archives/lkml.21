Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703958;
	b=oqrHogcPIOnSEloaRc0ugXfsLhld5F1jRLoVQwhiN0dH4MNLav1FanRzd8yBx/j9T9vK
	 x9pWSOWYfT44bWPBjT8110mPlxQCGoHoVZG/3FPvPOqbDKVRupQM9MUuo38A6j/8ftf4n
	 jLPifBH2sG5zQBSU9YKlECuQ/ADrIFWT5AGhov9tMAnI5bRLdOuQHcJk5eJ/XQJPCOfOz
	 rb1z581NTcRMDqk9OusFZwE506jzyr8l8qQ483ECNHSCCOngLYMKpqheVA0tZhFBUQED5
	 L18oWk2PevGX4Qd3aSGxjBOCu4vH4Ilvkfax53X4e1585lomi70+VDy6nto9P6jav+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703958;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=gqmMdxBkDe/lcWart36fPaGNS6c8wz8lo4/s31od63E=;
	b=MlPzPp/mvxPfqkTfzxuvQWvHm7W+p1+ZoYAVcBiQR5SlFcazakCqKJAKgkWh9xDfXE/h
	 YDHkI2Wppa4dG9xVT3VzioF/77WKTbw+yvSJXv4Q5eInzdJPr61bcPcpezkc9B3RDvaaP
	 q/3ubgTDQlovnU0tc3JeLtV7cxAZm/aQ86uZ41PrwwiiaigzPIfNiVh74ZKDeVFin0eO0
	 TeEzeVdWvp2fQmAzlYOn/vfhbugTS0bH/+X6xFxUIUecIt0uye1nd4yDJ6Jbc70A2k6c9
	 SH1QKELD2oFIkOxPgQgqRfUJZswX51HtG5L0pECP0jiV1hugf7mXpdTV8kRu0g7MERA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LROaseUx;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C4E3606A31D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C4E3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LROaseUx
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0213202fdso2365885ad.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:25:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703957; x=1797308757; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gqmMdxBkDe/lcWart36fPaGNS6c8wz8lo4/s31od63E=;
        b=LROaseUxfQu9TUCYVg1d6rVRpSqHSRNlU/M3eEAH6tORsm9ie+CW1i29uUM9VwDgkx
         MH31oFGWlShfVTEsPCrYmP0Jv4mGkttd39JSnR3XPv7eBqZlTTHZUq60KEjwTlVoWwxr
         qj6rXy14GyeCVEXMCoCvFKQXOXo3sHLmnj+2qZChojsWMK1a+dbLACdyS5133GUNw46R
         ENhR1TDMH/yK6PTo4HWAAHwTFqTtYS8E7S+3eF5YDYid6qOw0sPto4vIHLuWLRHuZ56W
         cFl0CJuHOSVKO2h24fbdsYzhDxSsAGezKoWJPp9f1FwJde3RBdr689yBy7kTf+J6ndjk
         92pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703957; x=1797308757;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gqmMdxBkDe/lcWart36fPaGNS6c8wz8lo4/s31od63E=;
        b=ykS5MOXTm2iyvm95nYkUZwtSTNY8VlfCRU7Fu2OyTXR0VUeiBBpqhvDwZryKMDrnFm
         utVdWVjtei8MwKaxC7wz9ekvOehHwi9BaRz22N0r9ZqHM1NG4Q+ggzDKlXiC54zrC0Nh
         25Z/PFI/+i5AOr81DqWtRJI+Or+638Izjf187kOAqrEatqTcrYLyOBRUziQP/Ttl+8//
         +b4Y/F7T+SP+Opgw510+rjyitNusRnwZSQXGV+mKKOQAUnJqlXVVm8LhEN1SGp+IEeyJ
         hvN964oBiKq+Gwye8Aq2OZ5L2iy/eVcIQUhWnZFwaL5oBuOCxSVAgsOujBDBfO5fNIA3
         G1sA==
X-Forwarded-Encrypted: i=1; AL+hErHvcVXJFX4WwE3ownHN8mfNcZUOVmOhSvRx094/A7q4fTOQa3fDIKTdZnjV1/prmshYlLUPJnf/mXMuzbI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdUKiXq/qZbbja1HBphjUIUUCk3fjffIyzz0QioBw1xpVDPdtG
	GlR20CAMxLcEM8RRImlWZuSN93LTKkG/D/V5BTBT+te2/B+Uo8kBERVe
X-Gm-Gg: AZFdTZeecxUcgdxoEQJkfaBFO+pvBISZeguXc5sry3Y5SvbCtOmjt+rYzXzgDdRPl47
	Pm0lQvFz5Avmpvjaf53SrcM9fkHUZndXLZ3GEYElvCQuac+NBlM4txLU8zQ6QrHGVojoFZXGc68
	cCO8A5bkcShNBD7/MozGdF80c7Yd12o56wZeu6R3mT4QRa8Te0kL5V6aMgVWp6/KyWMD7/akxwX
	5eJobMoWEQeB71SMo2r4RCOuY9LhgTXLbNspMhmqbmOC+nCSA5GHVlIjqvelLpgxZdHP/MG8EGe
	kfQnM/eD3A2aL2nk/8Te/XMWS4FNitwYAxB0iYAQ3ZniaKOe/Usefpx41BkzD9X9NCOTzzncLVK
	2TJJV90O3nXiSbD19a80Y8aSTInH3DtnhJpj4IVEAnep0a+40+0JyMLyJe9BVOVmVGF7kngg+Pz
	O7ZzpOiJJ9IPEWCyPTYy5Ah8zecZtLEJRnUSexNLFxOQL0G3S4YmzzERQNmeg1mbHSqygNXcTHa
	ETT44dOj5ttLEGCxBVI6EcrFg35h9Vt2crQFP2o17OxvHiyD62X1FtoNX8xVgBDJO3K3m1t9/jz
	+VYQ9w2cFfHSt2zwvNQTtgHM39yYtKMs6D3fICBaOo+eMSIGf30r8g3nes+W+5avNgVKvGj9B9K
	iWJYjoZ315WtkGr9tK4ddke0rlQp1fLCiZQ==
X-Received: by 2002:a17:90b:548c:b0:3b3:b704:119c with SMTP id 98e67ed59e1d1-3b5e06baec8mr11189215a91.37.1796703957495;
        Mon, 07 Dec 2026 20:25:57 -0800 (PST)
Received: from localhost ([153.61.198.252])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd044bbsm2095174a91.1.2026.12.07.20.25.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:25:57 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:25:56 +0000
Message-Id: <DNF2EAZH47YZ.COJV5I8150K5@gmail.com>
Cc: <dennis@kernel.org>, <tj@kernel.org>, <cl@gentwo.org>,
 <linux-mm@kvack.org>, <akpm@linux-foundation.org>, <chris@chrisdown.name>,
 <acme@kernel.org>, <yonghong.song@linux.dev>, <eddyz87@gmail.com>,
 <martin.lau@linux.dev>, <nathan@kernel.org>, <nsc@kernel.org>,
 <linux-kbuild@vger.kernel.org>, <ndesaulniers@google.com>,
 <morbo@google.com>, <justinstitt@google.com>, <llvm@lists.linux.dev>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v3] percpu: do not put btf_type_tag on per-cpu
 variable declarations
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Vineet Gupta" <vineet.gupta@linux.dev>, <ast@kernel.org>,
 <andrii@kernel.org>, <daniel@iogearbox.net>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <20261207192655.247988-1-vineet.gupta@linux.dev>
In-Reply-To: <20261207192655.247988-1-vineet.gupta@linux.dev>

On Mon Dec 7, 2026 at 7:26 PM UTC, Vineet Gupta wrote:
>
>  include/linux/compiler_types.h | 8 ++++++++
>  include/linux/percpu-defs.h    | 2 +-
>  2 files changed, 9 insertions(+), 1 deletion(-)

Nathan,

this is a prep for GCC build, so kinda in your domain.
pls ack so we can take it via bpf-next.
