Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796973299;
	b=DQ5SJ8jmwch88wQDazSmisEPENiA+dT/kZ5v6R9nCU9/YBTUhmvWzfqc0N+0zd0JJZcJ
	 DmHAk/S2uukASbOw5+XJe0a+7ikg8aU693cLgQl4IuypPSwUHN6TzqwJFVEYmE+McLGYO
	 nYU/D13/JACdNAkOEs9tLjPlA7VdAe29lY9xwVZtpbraAcGROiCs69y2d4FNXO806PRr7
	 oE5ZdlZdtrAArkKqFDjJPF+AwEYJ5EXL23mIM3OUnqHYuxSjKbT9QWKUDMSL/Uw+PoBqb
	 zHwQBl6+ysWRFYGBB5mCoiQMfjONmcbfO6GM/J1doa0ZInY9qw+40Udd+6kwCEP5ZMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796973299;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type;
	bh=GmEpuUeWBQxUpJg65j74HVSvZbE1MowFIDR0ORrFo4s=;
	b=3OeedjRVZ7vVVgUNrMLxqMf30nsLu9VQiieUbd0jz32E3WT7jvTMMEzo+PcKjIG7PioB
	 wKqm3uEKbDkw+n2d5CJklSkkeyWCqAU2RdzfTD3swZwoawhrRG6lqdmnn6QzYi3u0Gu1Q
	 jQtWUKKDIo5WAK/yuTpVETaurnPnZ0uvdDv78zgPeZvbqfFLD6RXbjrpLUk0NFZBeb7SV
	 OWTDbziFMREgjlnZhm2NvFzmjxU6PFnZLYCSEAPMn/42A/5g6QQNXr33XgRE+7eK669U9
	 hDhHd1hXLqzdOSN0ZKj02l/x0QThk3/TwRuZH3ibF/nP/U4ndgTrvLsQ5cBIENBPZ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=T7ykOZ2p;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A82E7606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 07:14:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A82E7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=T7ykOZ2p
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c505b2e1cb9so98115866b.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 23:14:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1796973297; x=1797578097; darn=vger.kernel.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GmEpuUeWBQxUpJg65j74HVSvZbE1MowFIDR0ORrFo4s=;
        b=T7ykOZ2pLoBYCTG3BHN1FiJIf89L+ozs+qE+k5x3OG8+RCwbParJO3U0bLNEtlAhgb
         uGJ7bN0oAkZvld6UFhjxz4yxwCjWphRGZBRjzs0Mc2/UXZCK7SX7KRsPluqr6fXG8wJs
         sxNygH+3JPlC5rlE91uc0McrycFHKvNbQ7FG7KglOzHI9kg0DxgbLE6Hr/0E/3zjVqJZ
         wQ9NyYvKf1KM1Y1bKRUQIerlPoU4cjZS0WxmTEVAfsJvGyG4IWlBojCZcj009EEGyM7v
         hHCfvMm1+12d0ETA5HWTlwK3ZVuIuEdbPJNc8ERXyyj8YV3trecpnMhNpxkH3xGniDS0
         +gew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796973297; x=1797578097;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GmEpuUeWBQxUpJg65j74HVSvZbE1MowFIDR0ORrFo4s=;
        b=1RzJUDehyLONM3nqX+CPoDjVfd0874DgDyiOX3tEiytqErKtZFlcbdMHaJTIP5NR/h
         wjF4NykcasEkb5YtP6MV84x/vU/zMkkkoPq0LsLyhi+PfQN4ARxeBfCfGMkvE2HFMiW0
         U811lo/2hdY1pvWCYLKJww1HSkBhxMa8YsRQXU5BU8MxOiIeTDusgSM3C0bPVRPQyCsM
         j5vFUNaXRe262TP8iGJGEXtlYVGUavmSKZDASalE+iYpk9sAghE2NGB273rqJ8MPs6Q0
         W3zLdrmrztnCBJBItkQPItn+MsdEjWREDMuye1DCt2WKSszb1xStnM4P2eL145Zcsauw
         Gahg==
X-Forwarded-Encrypted: i=1; AL+hErF9uYanwZ4eAFbU/47HvjIygRrBndUIL1UtZHqZvYlnBw2g9vAat5Q2vvh1Jk5ibonJM5v2kLpvAYm38VM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHdpSb/bYDV/q1ylv33F0wF4dCCulI+nAEFW1tpCEWD8RPNGTcr
	ehXCXPqfV0QGj4vW1E+LqLZ/pu2XerCc2lZCdhmsuWqkSstm6YLUjLnyO4sRa0xKgXQ=
X-Gm-Gg: AZFdTZfd/OfMIMv/nefc5PN5agFQNWIST9H/MVphPVjA1Az5j3+soGC111CmaHwGRJd
	pwTTOzOzpYFtnw1nuh8xa0r4wD1Fkfanf6wpYn9egXEDJpQR1l8aLxmB7VcImxpQZlFVamXRYrY
	APl0WYYyUOvnDtQzjHiS0eBHx3l/PT0Hl0ciqSue+HtcWVHlKgJ4F224gk/l6yMdl1dI4aVpqpg
	FxhsCyV4vVNuakOjGsUVUQcmX0cCRQxUNI313lF+DSTQm7JXZwztmx7zo+kiuK4w6iqW/eU6wzR
	x5PcNvrjQ5EOiUlXSWFfNtneITlgeWz8tiGX8bEpzL5y0RDpdM3zlbnt93CNiXgDILXbeCW/UcE
	xj7g605UJjDy8p5tr16co10kPt/y2zd24L+YafFWiVqApRSpFCNVygn5JSxCUjiOUY0x15Zcq5X
	WsL0yd/UHVyUq6XH5M5joQm5bcrRJm3aUBtnStAQctqlrO6q4ZcgH8C+OKnZeqQ0HH5pVy8c/fp
	XBLg/euh7H+spfzwJF0saQvU2nbN+C+rB+uLbcqsTttw5N89dXxJ97u8C4iYh+i9oOUvuF5bLuk
	+M933Pa8Sxi2Bjo3u0xmJNAO4Z9QaMUm4VoqGYuEsX+9UOPB3x7rLtkefcBRcQpi56290JP3sjP
	TjcIMrQOvcsyBGheFD4+iPfjgTeYdtax+DczweRV9QOsrBDK2V8Y=
X-Received: by 2002:a17:906:7306:b0:c31:7495:e57 with SMTP id a640c23a62f3a-c55d1192dbamr110802366b.44.1796973296942;
        Thu, 10 Dec 2026 23:14:56 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1? (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de. [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0985528sm50837466b.44.2026.12.10.23.14.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 10 Dec 2026 23:14:56 -0800 (PST)
Message-ID: <1ad0cfad-9ae0-40db-87be-6294726e84fc@suse.com>
Date: Fri, 11 Dec 2026 08:14:55 +0100
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
To: Christoph Hellwig <hch@lst.de>, Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, intel-gfx@lists.freedesktop.org,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org,
 Peter Zijlstra <peterz@infradead.org>, kernel-team@meta.com
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
 <20261211070223.GB27360@lst.de>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261211070223.GB27360@lst.de>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------Zm2XGXq1ZXg099U4h3Znvei4"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------Zm2XGXq1ZXg099U4h3Znvei4
Content-Type: multipart/mixed; boundary="------------yvnf7yWgKl4sp80mRAJtBgLt";
 protected-headers="v1"; hp="clear"
Message-ID: <1ad0cfad-9ae0-40db-87be-6294726e84fc@suse.com>
Date: Fri, 11 Dec 2026 08:14:55 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] mm/memory: don't let apply_to_page_range() get any more
 users
To: Christoph Hellwig <hch@lst.de>, Chris Down <chris@chrisdown.name>
Cc: Andrew Morton <akpm@linux-foundation.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 "Liam R. Howlett (Google)" <liam@infradead.org>,
 "Vlastimil Babka (SUSE)" <vbabka@kernel.org>, Mike Rapoport
 <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, "Lorenzo Stoakes (ARM)" <ljs@kernel.org>,
 Jani Nikula <jani.nikula@linux.intel.com>,
 Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Tvrtko Ursulin
 <tursulin@ursulin.net>, intel-gfx@lists.freedesktop.org,
 Stefano Stabellini <sstabellini@kernel.org>, xen-devel@lists.xenproject.org,
 Peter Zijlstra <peterz@infradead.org>, kernel-team@meta.com
References: <c15ffec55f0d3bdcfd88230407bf82a605b31834.1796963858.git.chris@chrisdown.name>
 <20261211070223.GB27360@lst.de>
Content-Language: en-US
From: =?UTF-8?B?SsO8cmdlbiBHcm/Dnw==?= <jgross@suse.com>
Autocrypt: addr=jgross@suse.com; keydata=
 xsBNBFOMcBYBCACgGjqjoGvbEouQZw/ToiBg9W98AlM2QHV+iNHsEs7kxWhKMjrioyspZKOB
 ycWxw3ie3j9uvg9EOB3aN4xiTv4qbnGiTr3oJhkB1gsb6ToJQZ8uxGq2kaV2KL9650I1SJve
 dYm8Of8Zd621lSmoKOwlNClALZNew72NjJLEzTalU1OdT7/i1TXkH09XSSI8mEQ/ouNcMvIJ
 NwQpd369y9bfIhWUiVXEK7MlRgUG6MvIj6Y3Am/BBLUVbDa4+gmzDC9ezlZkTZG2t14zWPvx
 XP3FAp2pkW0xqG7/377qptDmrk42GlSKN4z76ELnLxussxc7I2hx18NUcbP8+uty4bMxABEB
 AAHNH0p1ZXJnZW4gR3Jvc3MgPGpncm9zc0BzdXNlLmNvbT7CwHkEEwECACMFAlOMcK8CGwMH
 CwkIBwMCAQYVCAIJCgsEFgIDAQIeAQIXgAAKCRCw3p3WKL8TL8eZB/9G0juS/kDY9LhEXseh
 mE9U+iA1VsLhgDqVbsOtZ/S14LRFHczNd/Lqkn7souCSoyWsBs3/wO+OjPvxf7m+Ef+sMtr0
 G5lCWEWa9wa0IXx5HRPW/ScL+e4AVUbL7rurYMfwCzco+7TfjhMEOkC+va5gzi1KrErgNRHH
 kg3PhlnRY0Udyqx++UYkAsN4TQuEhNN32MvN0Np3WlBJOgKcuXpIElmMM5f1BBzJSKBkW0Jc
 Wy3h2Wy912vHKpPV/Xv7ZwVJ27v7KcuZcErtptDevAljxJtE7aJG6WiBzm+v9EswyWxwMCIO
 RoVBYuiocc51872tRGywc03xaQydB+9R7BHPzsBNBFOMcBYBCADLMfoA44MwGOB9YT1V4KCy
 vAfd7E0BTfaAurbG+Olacciz3yd09QOmejFZC6AnoykydyvTFLAWYcSCdISMr88COmmCbJzn
 sHAogjexXiif6ANUUlHpjxlHCCcELmZUzomNDnEOTxZFeWMTFF9Rf2k2F0Tl4E5kmsNGgtSa
 aMO0rNZoOEiD/7UfPP3dfh8JCQ1VtUUsQtT1sxos8Eb/HmriJhnaTZ7Hp3jtgTVkV0ybpgFg
 w6WMaRkrBh17mV0z2ajjmabB7SJxcouSkR0hcpNl4oM74d2/VqoW4BxxxOD1FcNCObCELfIS
 auZx+XT6s+CE7Qi/c44ibBMR7hyjdzWbABEBAAHCwF8EGAECAAkFAlOMcBYCGwwACgkQsN6d
 1ii/Ey9D+Af/WFr3q+bg/8v5tCknCtn92d5lyYTBNt7xgWzDZX8G6/pngzKyWfedArllp0Pn
 fgIXtMNV+3t8Li1Tg843EXkP7+2+CQ98MB8XvvPLYAfW8nNDV85TyVgWlldNcgdv7nn1Sq8g
 HwB2BHdIAkYce3hEoDQXt/mKlgEGsLpzJcnLKimtPXQQy9TxUaLBe9PInPd+Ohix0XOlY+Uk
 QFEx50Ki3rSDl2Zt2tnkNYKUCvTJq7jvOlaPd6d/W0tZqpyy7KVay+K4aMobDsodB3dvEAs6
 ScCnh03dDAFgIq5nsB11j3KPKdVoPlfucX2c7kGNH+LUMbzqV6beIENfNexkOfxHfw==
In-Reply-To: <20261211070223.GB27360@lst.de>

--------------yvnf7yWgKl4sp80mRAJtBgLt
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTEuMTIuMjYgMDg6MDIsIENocmlzdG9waCBIZWxsd2lnIHdyb3RlOg0KPiBPbiBUaHUs
IERlYyAxMCwgMjAyNiBhdCAxMTozODoxMFBNIC0wNTAwLCBDaHJpcyBEb3duIHdyb3RlOg0K
Pj4gYXBwbHlfdG9fcGFnZV9yYW5nZSgpIGxldHMgYSBkcml2ZXIgd3JpdGUgdXNlciBQVEVz
IGRpcmVjdGx5IHdpdGhvdXQgYW55DQo+PiBvZiB0aGUgY2hlY2tzIHdoaWNoIHZtZl9pbnNl
cnRfcGZuKCkgYW5kIGZyaWVuZHMgZG8uIERyaXZlcnMgc2hvdWxkDQo+PiBhYnNvbHV0ZWx5
IG5vdCBiZSAoYWIpdXNpbmcgaXQuDQo+Pg0KPj4gVW5leHBvcnRpbmcgaXQgbmVlZHMgbG9u
Z2VyIHRlcm0gZGlzY3Vzc2lvbiBhYm91dCB3aGF0IHRvIGRvIHdpdGggaTkxNSwNCj4+IGdu
dGRldiwgYW5kIHByaXZjbWQsIGJ1dCBmb3Igbm93IGxldCdzIG1ha2Ugc3VyZSB0aGUgdHVt
b3VyIGNhbm5vdCBncm93DQo+PiBhbnkgZnVydGhlciBpbiB0aGUgaW50ZXJpbS4NCj4gDQo+
IFllYWg6DQo+IA0KPiBSZXZpZXdlZC1ieTogQ2hyaXN0b3BoIEhlbGx3aWcgPGhjaEBsc3Qu
ZGU+DQo+IA0KPiBJSVJDIHdoZW4gSSB0cmllZCB0byByZW1vdmUgaXQgb25seSBpOTE1IHVz
ZWQgaXQsIHNvIHRoZSB0d28gWGVuDQo+IGNhbGxlcnMgYWN0dWFsbHkgc3RhcnRlZCB1c2lu
ZyBpdCBkZXNwaXRlIHRoZSByZW1vdmFsIGF0dGVtcHQuICBTaWdoLg0KPiANCg0KeGVuLWdu
dGRldiBpcyB1c2luZyBpdCBzaW5jZSAyMDExIGFuZCB4ZW4tcHJpdmNtZCBzaW5jZSAyMDEz
Lg0KDQpJdCBzaG91bGQgYmUgcmF0aGVyIGVhc3kgdG8gbW92ZSBib3RoIHVzZSBjYXNlcyBp
bnRvIGJ1aWx0LWluIGNvZGUgaWYNCnRoYXQgaGVscHMuDQoNCg0KSnVlcmdlbg0K

--------------yvnf7yWgKl4sp80mRAJtBgLt--

--------------Zm2XGXq1ZXg099U4h3Znvei4
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmsbou8FAwAAAAAACgkQsN6d1ii/Ey/Z
2wf+PyFtW2fx9A8wvke0v5eJwxZ9MaSSezqw8DoYu+Vv/xO48raDOqtSoOUddNyPwidXjVWipIat
po5HIIGpxR1ONeQDI14DmH0G3ecz6h/4jY/FaIwfiDZLRbChAT5JZBr8j9Dl1N1Y5rgEFZWwkVl3
xyTfpO49Cyu7P5C4XSbKUu+bdLAhFgzTjrelSqKvGuAZTkKMMxPqOM7lQ0d+noLL1+lBf07fvH0m
pM59spz2f5fSK1a+7XP2nXgcdRjOvoXSZLub5j5RRywlJjp3JGnLV4GMSclTTk9pmXgIuFJM/tdN
YUVhd3T+JO6ZsVPE6WD1eXVNrB6IC853XvYY7iqiBA==
=QNsn
-----END PGP SIGNATURE-----

--------------Zm2XGXq1ZXg099U4h3Znvei4--
