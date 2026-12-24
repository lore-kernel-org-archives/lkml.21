Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798099000;
	b=O09jiLzWJxXcgT5JLe/0TAN+qd28cjHsa+f/x9tMVEKTMiVDHXCjVMB2lJ2aiOOJDoSj
	 60/cPNZuxxdMQOjhMEd/Kqg0rMJjlX1KL7hKq/gkeWJNPxHXWs8gR/BsR4XxcT27qUB+/
	 rzKYz35c0CnZWt8K+zzYG6VVXfy6Zwbi9umL8R0KNeyC/bQTAdkV8FGyRhzoe3knNap+6
	 eGwxrvduQYs/nvsT7NAg2vTqVgM7wrQvYUzR9Zt9fzuerPyjPGl+2Fo3YkfyyUlMaeJMa
	 lPrQ7TjMp9dU96GkxhUZUgMp/J/gzN/FXLStrIHwn3SMeSlGcXLXpPxXnE5qz8ZkIsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798099000;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type;
	bh=MM19197ah+bvOzZjO2D1YShtjRFtafLfp+6RB1STnmU=;
	b=MZ6vBgLWZJafD0rFb8zLRKgcy9WR0bb5dBiIeMxvpx0fPy2EL3orASmz0lPaLQHT+9MK
	 fZh0wDjj8GFyGuwkSgIrf5Iyyu4hz5OnJp+SFu6MmttAsLmwYMh5uj3NwOybnFPEJnYH8
	 KHjHi6k6QtKyWYrZOKVmwwXu9fFd71fET5ZMY1/tGrO9oqH45ZwNNTiNMcvJ94bS8tw1a
	 djEq52nA2vXh9kOE/9R8J/MD1NT4pXRPGrtPJuCGRmzD9iM5Xi/olmaa7EnH+EstJxKVF
	 qAONjrWBk+rkzRSBf9gPYAdwiVKAUEZRgqzn97mw7sTQI0eknisHDZsA4NgaGdrNqRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DlG3t9Ib;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D71606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:56:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1D71606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=DlG3t9Ib
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso2995237a12.2
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:56:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798098998; x=1798703798; darn=vger.kernel.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MM19197ah+bvOzZjO2D1YShtjRFtafLfp+6RB1STnmU=;
        b=DlG3t9IbwLsme/raL9R6Xfs5mNsDRejbSl6eT2tk4UiSZkF1gugxJs/RZ8pN7/R5DR
         ySeXAI5crQsofWwpSEH9Sa3x4Ur2J+BPPGcfjk/GCcY0SICsNPDs7Bgvowz+J8P4s/5C
         Ar8jKd0VnmiZeNYBYg7xfoGuQpxqyH7i8SzbHa3Gf+38yz7Sm0yXNxeQYsmBnmOpcF6w
         fUBvqFb0KJQvWcrfNSExhPOWwUU+RTyDyjx3dJ0GSW6ZBOLzlTQXak2dqaGZkRfTmZRz
         hA2pp1weYACMu6/mgcIf5Fsrr6lRdD3xTaVzZTNTPPiPeGtIC18d3u8WYzTusCS78Eko
         7ZSg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798098998; x=1798703798;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MM19197ah+bvOzZjO2D1YShtjRFtafLfp+6RB1STnmU=;
        b=W61vhEaMsUbfKU4k5W2CNFs2UYp/Tyalgq6q22w/s0ZwH58RmxRy717QtXFtjT0pWw
         lCuV0g/m1o1fj30HPaMuX3MsBQhHx/lroF+jX3PP4mc1F0IjtoEUvZbGof1v5mIqXMS1
         uvAQEUxSJqwRWtuKvW2ZDyqAvsK98COZYxxoxA9rlekUBh1yAAnBfQhD3pTU0Q1uDLDt
         t0/JQBwUcSlhEe2U27bYB0H4VMq1JbhwG0NNi+sz/jNVbv/MEx5KUCUe/1ld5QxQBCEJ
         YYjNZK2CaqqmLqglr0+MY4XM8yKFz/KrOPG4Ztr4VAKNQLVcngcba/OFsoM6+g81u2gu
         WtvQ==
X-Forwarded-Encrypted: i=1; AL+hErHx5x5bLZADz0ANelWMzA9BP1qJ6o3PsqPmMxeGCtqycglcI0thGV+yA1JdXY2nog/XrtA0/lFeqtb3KJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uGeiq3pRk4Us/0K/5/Tglpq6pTUlp6RmxbTDR2BXCEJByAs7aRc
	pSzfyMPwATm15MSCEOBDCIVrQghxl8UySETr4us9NRWhCCheKHV3zQPdXR0qJy2Z43U=
X-Gm-Gg: AZFdTZcEBtUDOr4oyfYx77DySQ7FLpHWNbz0beIfmbKXVoZNyPYHDr9svMXxMVOcqEu
	vY5iBUczPCZqqQNQHlNVR84BJ71OaAv+nkNXxlI4BLtjg0o0QuIPyByaFQpqmvLhDhAGPyvaD7G
	PDLlQFTUV3nXS3sJeSHJ5sTHefaTGnZCWUJvi2Is3zbOBNR8T2QLsPJGyCzJKN+mkqkfU7Yjzvh
	wxJffRREr17cnIxF51socS1qLzyXYF/T1D6AwGBcFuM+0YOp+J2ukDcons0Vr9xQnSpMG8qlTnK
	nLU1Qf26jgFAM1AhhZOx25m3G4YnZrpJPwLHUhO2EV4CtO1xffRh40QfAuLVw8vIgXQTwwM1L0l
	iHzwnb8Lo25/516fJ9Rn3lxqFqYJQE2BbiTysJRnL666fEMPYFksagnuhI4JGoDCjj1yYsf1pBa
	PWEJBAx852pgFDuajABwy3FFQecV6MkoMgOr6Wod3rj7bnSJUcJmXRoNaM7OlDyrvaXlilts8P/
	V76Dl7WaxZzPLr60p5Wrudczqv+Ae5cp/ns+NWkMVxNiHhORq/hvsPPKTpDbMgrRKpliR0vbL7C
	9emSris0k4uLd0ijapSS6vPlXX6z2Ak1z+tZN8F/EA0lRShrUXQadi1+gXT0ytSDx/vn3928rSI
	slq4qFZljL3UshexQJG2Tnh+dBHVdutWGjqAMSTPkojckp1BCS1WTXxEqo4Of5DJNKwHIPoZa
X-Received: by 2002:a17:907:cf87:b0:c56:8cdc:84d1 with SMTP id a640c23a62f3a-c59ea5fee3amr479814966b.2.1798098998280;
        Wed, 23 Dec 2026 23:56:38 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1? (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de. [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca777sm412448566b.17.2026.12.23.23.56.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 23:56:37 -0800 (PST)
Message-ID: <1f52aa81-70ad-4cd7-aaee-7d41337b5cc4@suse.com>
Date: Thu, 24 Dec 2026 08:56:37 +0100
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
Subject: Re: [PATCH net v2] MAINTAINERS: xen-netback: update maintainers
To: chunjie.zhu@citrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: xen-devel@lists.xenproject.org, jbeulich@aol.com, sstabellini@kernel.org,
 wei.liu@kernel.org, paul@xen.org, linux-kernel@vger.kernel.org
References: <20261224072918.146125-1-chunjie.zhu@citrix.com>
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
In-Reply-To: <20261224072918.146125-1-chunjie.zhu@citrix.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------biJkW7ywC6lOamb62q0AAYlo"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------biJkW7ywC6lOamb62q0AAYlo
Content-Type: multipart/mixed; boundary="------------rxDPX5ce4harFr4Jwl0Hbie3";
 protected-headers="v1"; hp="clear"
Message-ID: <1f52aa81-70ad-4cd7-aaee-7d41337b5cc4@suse.com>
Date: Thu, 24 Dec 2026 08:56:37 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH net v2] MAINTAINERS: xen-netback: update maintainers
To: chunjie.zhu@citrix.com, netdev@vger.kernel.org, andrew+netdev@lunn.ch,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com
Cc: xen-devel@lists.xenproject.org, jbeulich@aol.com, sstabellini@kernel.org,
 wei.liu@kernel.org, paul@xen.org, linux-kernel@vger.kernel.org
References: <20261224072918.146125-1-chunjie.zhu@citrix.com>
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
In-Reply-To: <20261224072918.146125-1-chunjie.zhu@citrix.com>

--------------rxDPX5ce4harFr4Jwl0Hbie3
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMjQuMTIuMjYgMDg6MjksIGNodW5qaWUuemh1QGNpdHJpeC5jb20gd3JvdGU6DQo+IEZy
b206IENodW5qaWUgWmh1IDxjaHVuamllLnpodUBjaXRyaXguY29tPg0KPiANCj4gV2VpIExp
dSBhbmQgUGF1bCBEdXJyYW50IGFyZSBsaXN0ZWQgYXMgbWFpbnRhaW5lcnMgb2YgdGhlIFhl
biBuZXR3b3JrDQo+IGJhY2tlbmQgZHJpdmVyLCBidXQgbmVpdGhlciBvZiB0aGVtIGlzIGFj
dGl2ZSBvbiBpdCBhbnkgbW9yZToNCj4gDQo+IC0gV2VpIExpdSBjb25maXJtZWQgYnkgcHJp
dmF0ZSBlbWFpbCB0aGF0IGhlIG5vIGxvbmdlciB3b3JrcyBvbg0KPiAgICB4ZW4tbmV0YmFj
ayBhbmQgYWdyZWVkIHRvIGJlIHJlbW92ZWQuDQo+IA0KPiAtIFBhdWwgRHVycmFudCBzdGF0
ZWQgaW4gaGlzIFFFTVUgTUFJTlRBSU5FUlMgcGF0Y2ggdGhhdCBoZSBpcyBubw0KPiAgICBs
b25nZXIgYWN0aXZlbHkgaW52b2x2ZWQgaW4gdGhlIFhlbiBQcm9qZWN0Og0KPiAgICBodHRw
czovL3BhdGNoZXcub3JnL1FFTVUvMjAyNjAyMjQxMTIyMTUuODMzNTUtMS1wYXVsQHhlbi5v
cmcvDQo+IA0KPiBSZW1vdmUgYm90aCBmcm9tIHRoZSBYRU4gTkVUV09SSyBCQUNLRU5EIERS
SVZFUiBlbnRyeSBhbmQgYWRkIHRoZW0gdG8NCj4gQ1JFRElUUyBmb3IgdGhlaXIgd29yayBv
biB0aGUgZHJpdmVyLg0KPiANCj4gVGhhbmsgeW91IGJvdGggZm9yIG1haW50YWluaW5nIHhl
bi1uZXRiYWNrIGZvciBzbyBtYW55IHllYXJzLg0KPiANCj4gSnVlcmdlbiBHcm9zcywgd2hv
IGhhcyByZXZpZXdlZCBhbmQgZml4ZWQgeGVuLW5ldGJhY2sgcGF0Y2hlcyBmb3IgYQ0KPiBs
b25nIHRpbWUsIGFncmVlZCB0byB0YWtlIG92ZXIgYXMgbWFpbnRhaW5lci4gQWRkIG15c2Vs
ZiBhcyByZXZpZXdlci4NCj4gDQo+IExpbms6IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3Fl
bXUtZGV2ZWwvMjAyNjAyMjQxMTIyMTUuODMzNTUtMS1wYXVsQHhlbi5vcmcvDQo+IExpbms6
IGh0dHBzOi8vbG9yZS5rZXJuZWwub3JnL3hlbi1kZXZlbC83MzY1NWIzMS00NmVmLTQ0OTIt
YWFkMC0xMTMwMmUzYzMwZDhAc3VzZS5jb20vDQo+IFNpZ25lZC1vZmYtYnk6IENodW5qaWUg
Wmh1IDxjaHVuamllLnpodUBjaXRyaXguY29tPg0KQWNrZWQtYnk6IEp1ZXJnZW4gR3Jvc3Mg
PGpncm9zc0BzdXNlLmNvbT4NCg0KDQpKdWVyZ2VuDQo=

--------------rxDPX5ce4harFr4Jwl0Hbie3--

--------------biJkW7ywC6lOamb62q0AAYlo
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmss0DUFAwAAAAAACgkQsN6d1ii/Ey/z
EAf+L0xc38fiZTmdaf2hrRmZoK5gsar9wMj/FqQYMG+GBAkVHs9pPqWsV4nXyqZL7Ugh+ILJP5py
ostMLIuswoxZoERW5Uee0fmvEdEPBgyqncUNxu4RJyiRxu+Fqg4NnAbAn2DlA25q3DOosKF4IxVw
nQDOy83g+dor0yyllVroHyk6W8ciy5xy8ZaMYohXDZvHXXSeyZEcFyvlrft3XjWZ9qeVZXVdwCx+
Wy4FvOSiYMR2D8i7iUobzlKnU00bblUAs8Eltn+O1RKaPR0ckqqksuA0ihWm/O/m7aY8JUlJ0VyO
OqN10AjSyfmJ30sTshiR5APS8LSldGE9xsoAJ0zMcQ==
=MsVq
-----END PGP SIGNATURE-----

--------------biJkW7ywC6lOamb62q0AAYlo--
