Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798052279;
	b=AF97nLzeZH3mwSyDtaOoexKdLxKg/iVU/XmfJgidXpVuxXItQbdoYOKvTc88VMuktcNt
	 LsuL+/b0tN9T/lSAuDzvl7FQ+jcdz+uF7wL3HAAq4c2qGPs/6vLDAYeWZ6Xbmmc9xlrX4
	 GV90/bP/rW1PojD/vjYvELKogJG1PZTo1JSuRS4gWkhq7N8Jt8GOellbD/nmqsWqXaRU1
	 Z57n3DfVLaIpUNG7+9XbnK/1MU6mUFWfKbYWPmPYzISRWLVGA2rla+3rpB6z1hTelqMXv
	 qmD2SS1rgcyMYtwlye7zd07iNxegwwZbT5+QMto/S4lYzjnOCChpKe51E7SjvlGrxkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798052279;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:Autocrypt:In-Reply-To:Content-Type;
	bh=EPD1ZLMaosWxE98C/b3I3b9gAGzsqZbQOu5M59T0Hfs=;
	b=xnGOQz0uQD+44Yj/M8JmwqJvfq2lCZHPioErc1BCA+s3/WmI5Bxjq7XkW2BOGCLgB+Wq
	 +DOW3pB4pQJJni/8JptDyaeYWFuC3Xga3TeJESxRg9Jzsphq9I75TYUMNqEbtnLJ0QYwi
	 a/4yHbna+oHEFU70i//SGetNbRHlnU3ACa0moxOBr2kJoixHjpOqXmP7cB+9BYPnT4pPX
	 v6t22oZgXM0dsbQYzu04kXiL0ci+J3MejUqgjtomFx5jY/quV5Th/ewezWo8VaGEy+Eb9
	 G/wkTpL3v7/ZHrl/3+AayU3iPsirxlsdbe0+VHUlid7Oq1Vh3+DNg/WXlSyeAjyAuhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Or4HDQ7Y;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD82606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 18:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CD82606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=Or4HDQ7Y
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c598f0c533fso311246666b.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 10:57:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798052278; x=1798657078; darn=vger.kernel.org;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=EPD1ZLMaosWxE98C/b3I3b9gAGzsqZbQOu5M59T0Hfs=;
        b=Or4HDQ7Y0JIdXsn0G1dyFjSt7NWecjJzCYLf1gn3SQQe/CcswFDEtVxpccCwDKdjiI
         zFyGXw0F7Y04HR7QfwCxP7GYPFm4LluvlP+PVyr8HAmFmPr4wtvrJK4c9WBEKuP89sP6
         2xHQxT8W80gaKrMnb0vo2B5qYtAyJMR38IBeSzsxCqFbuiM8/Vl6q7MXQR7oRjaKpIP7
         Dsv7C1SRS+7uwSpebJjZMTT6b54MS7OqlcHM8JwpqaAKLmvkZTu+F+++8y3/lOSnU15y
         L8QHcyvpWi1yyJk2jiBceMHlk9PxBhecmxyKKJMzMoSP/Wv2B7Hp05yV8GEl6uFrICpP
         t9mA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798052278; x=1798657078;
        h=content-type:in-reply-to:autocrypt:from:content-language:references
         :cc:to:subject:user-agent:mime-version:date:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EPD1ZLMaosWxE98C/b3I3b9gAGzsqZbQOu5M59T0Hfs=;
        b=mA9b6LVxwKLzuzjXMU8DSzwAY+HHDX194VCfb3JxyptP88fkGAWWHx+9yNWs/5mNFB
         +J/okerwJgLKVgIW00O89JqphG8FHA1PhUw0Usbt8CM/vygtWpW/zhBnaD4lS7OuLSdP
         NqcPLE/CLfN5t4mDAwN+Dna/KhfEyefSMKmEMj+hVji7/CgFXk6wCSS+st65cIwB8F9E
         psHd5kmaNSyhqjqAfIJjCMjlzu16tVRvd0b6eKqlrkqRFv9GOZ5mgB3mWzKBlO19vISp
         0OMJCOOVJ4Zkd9mwiMO9ql0JOCQiIV+1g6XZ/TpYws1GbgSTivvSMjYP06jLl2U6gByC
         iuLg==
X-Forwarded-Encrypted: i=1; AL+hErE537LzG4XtnuBoNAYFbOZCl/P2QqazIC2LsVxkm1gANvNFXRCo9sAs3gjzKgk3PDe1uq161lXvkHpKTI0=@vger.kernel.org
X-Gm-Message-State: AB4q+uFJOEGi+6F6hhaHdlaARJEPM7XqZIWcs7Jle6zXjTdKLzUz7eL6
	c0AAKNX+BQjR8mMUksEQ9hfy9pJFBWdjWPUxtjI7bloMi13CP1t+xoe+j9ZrWJK8Ujc=
X-Gm-Gg: AZFdTZckPzi8uUGksMMLzW+Jh9EjdWO35Jn2iFHXKIB9GLKbcWn69IDPP0xitISstY0
	qYfrOIduAq1tmPZNZnWG+GJKKebjhSaET5vTprmotKsH+z0C7OvmMx0GPikcniQV0p/XPsg8Sk4
	KzwZ8nYw+/bEAyx0BsssIck7qDj8B8GxGYRFu8Y/CkSy5MYCAKSBhj5rznS868sZq6Zhm/XhLhb
	P7F49kUakqrXddON+HSoQikmCoPGnP81wTFVnFujAHnaVnJeqSAOq+NZDQDPav5WsO9rAQDI/Jr
	k3VMODldD1noQk/97iGP+AiAuySv5rP4/w7O3lzzfvpNJnlrpSAHZH6FHjKpcUdj/0nX1XWYYdj
	Tyx0/pLAznIjswWl3g4cAUJtb0hKP22y2vmazp3d8tZfiC8YKVyyfz0KK1pGnJRtQBgzz82kagk
	fzSbh+mZzGn3KJfgmDOQG2FqCb/suDkMH8YOHy2AuyJKBk0Tl/n8T8rX/AUrjze16OO/AAa61nC
	3p/PvKXX3QqFPxLlYqnAqm27SBTX8brxlCElgLRiHv4Qdi+lHhIqyf1vKk+rUu56qoRF8vtxc8U
	KSupeD1IxNGieC0nqQ9j4lodKZ+kOAzs18FRdQnikFrCLeOhNPAs5I8Nn7P9BrwOeaW5Nectjgj
	PBAhqy+fNg7vXiMI4q8wfmvFHpSYoStZ8ptwmaxLxR77PKRtv6Nc/+GNsS8Z9zV3OLXZE6YUj
X-Received: by 2002:a17:907:96a7:b0:c59:8e91:1044 with SMTP id a640c23a62f3a-c59ea937379mr461832266b.38.1798052277831;
        Wed, 23 Dec 2026 10:57:57 -0800 (PST)
Received: from ?IPV6:2a00:12d0:afa3:c01:92cc:e257:77ba:97a1? (2a00-12d0-afa3-c01-92cc-e257-77ba-97a1.ip.tng.de. [2a00:12d0:afa3:c01:92cc:e257:77ba:97a1])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632746sm348463066b.49.2026.12.23.10.57.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 10:57:57 -0800 (PST)
Message-ID: <73655b31-46ef-4492-aad0-11302e3c30d8@suse.com>
Date: Wed, 23 Dec 2026 19:57:56 +0100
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
Subject: Re: [RESEND] Re: [PATCH net] MAINTAINERS: xen-netback: move Wei Liu
 and Paul Durrant to CREDITS
To: Jan Beulich <jbeulich@aol.com>, chunjie.zhu@citrix.com
Cc: xen-devel@lists.xenproject.org,
 Stefano Stabellini <sstabellini@kernel.org>, Wei Liu <wei.liu@kernel.org>,
 Paul Durrant <paul@xen.org>, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
References: <20261223020640.119272-1-chunjie.zhu@citrix.com>
 <f6a93d88-59f9-4cc1-b188-9a209a1bcc92@aol.com>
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
In-Reply-To: <f6a93d88-59f9-4cc1-b188-9a209a1bcc92@aol.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------INKw0N0GgfSCswqGL510iGbo"

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------INKw0N0GgfSCswqGL510iGbo
Content-Type: multipart/mixed; boundary="------------ALrQ6fSrkEcIAxw94q5eg5Zf";
 protected-headers="v1"; hp="clear"
Message-ID: <73655b31-46ef-4492-aad0-11302e3c30d8@suse.com>
Date: Wed, 23 Dec 2026 19:57:56 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RESEND] Re: [PATCH net] MAINTAINERS: xen-netback: move Wei Liu
 and Paul Durrant to CREDITS
To: Jan Beulich <jbeulich@aol.com>, chunjie.zhu@citrix.com
Cc: xen-devel@lists.xenproject.org,
 Stefano Stabellini <sstabellini@kernel.org>, Wei Liu <wei.liu@kernel.org>,
 Paul Durrant <paul@xen.org>, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>
References: <20261223020640.119272-1-chunjie.zhu@citrix.com>
 <f6a93d88-59f9-4cc1-b188-9a209a1bcc92@aol.com>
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
In-Reply-To: <f6a93d88-59f9-4cc1-b188-9a209a1bcc92@aol.com>

--------------ALrQ6fSrkEcIAxw94q5eg5Zf
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMjMuMTIuMjYgMTc6NTcsIEphbiBCZXVsaWNoIHdyb3RlOg0KPiAocmVzZW5kaW5nLCBh
cyB0aGUgb3JpZ2luYWwgd2Fzbid0IGRlbGl2ZXJlZCB0bywgaW4gcGFydGljdWxhciwgeGVu
LWRldmVsQCkNCj4gDQo+IE9uIDIzLjEyLjIwMjYgMDM6MDYsIGNodW5qaWUuemh1QGNpdHJp
eC5jb20gd3JvdGU6DQo+PiBGcm9tOiBDaHVuamllIFpodSA8Y2h1bmppZS56aHVAY2l0cml4
LmNvbT4NCj4+DQo+PiBXZWkgTGl1IGFuZCBQYXVsIER1cnJhbnQgYXJlIGxpc3RlZCBhcyBt
YWludGFpbmVycyBvZiB0aGUgWGVuIG5ldHdvcmsNCj4+IGJhY2tlbmQgZHJpdmVyLCBidXQg
bmVpdGhlciBvZiB0aGVtIGlzIGFjdGl2ZSBvbiBpdCBhbnkgbW9yZToNCj4+DQo+PiAtIFdl
aSBMaXUgY29uZmlybWVkIGJ5IHByaXZhdGUgZW1haWwgdGhhdCBoZSBubyBsb25nZXIgd29y
a3Mgb24NCj4+ICAgIHhlbi1uZXRiYWNrIGFuZCBhZ3JlZWQgdG8gYmUgcmVtb3ZlZC4NCj4+
DQo+PiAtIFBhdWwgRHVycmFudCBzdGF0ZWQgaW4gaGlzIFFFTVUgTUFJTlRBSU5FUlMgcGF0
Y2ggdGhhdCBoZSBpcyBubw0KPj4gICAgbG9uZ2VyIGFjdGl2ZWx5IGludm9sdmVkIGluIHRo
ZSBYZW4gUHJvamVjdDoNCj4+ICAgIGh0dHBzOi8vcGF0Y2hldy5vcmcvUUVNVS8yMDI2MDIy
NDExMjIxNS44MzM1NS0xLXBhdWxAeGVuLm9yZy8NCj4+DQo+PiBSZW1vdmUgYm90aCBmcm9t
IHRoZSBYRU4gTkVUV09SSyBCQUNLRU5EIERSSVZFUiBlbnRyeSBhbmQgYWRkIHRoZW0gdG8N
Cj4+IENSRURJVFMgZm9yIHRoZWlyIHdvcmsgb24gdGhlIGRyaXZlci4gV2l0aCBubyBtYWlu
dGFpbmVyIGxlZnQsIG1hcmsgdGhlDQo+PiBlbnRyeSBhcyBPcnBoYW4uIFBhdGNoZXMgd2ls
bCBzdGlsbCByZWFjaCB4ZW4tZGV2ZWwgYW5kIG5ldGRldiB0aHJvdWdoDQo+PiB0aGUgTDog
bGluZXMuDQo+Pg0KPj4gVGhhbmsgeW91IGJvdGggZm9yIG1haW50YWluaW5nIHhlbi1uZXRi
YWNrIGZvciBzbyBtYW55IHllYXJzLg0KPj4NCj4+IExpbms6IGh0dHBzOi8vbG9yZS5rZXJu
ZWwub3JnL3FlbXUtZGV2ZWwvMjAyNjAyMjQxMTIyMTUuODMzNTUtMS1wYXVsQHhlbi5vcmcv
DQo+PiBTaWduZWQtb2ZmLWJ5OiBDaHVuamllIFpodSA8Y2h1bmppZS56aHVAY2l0cml4LmNv
bT4NCj4gDQo+IEFzIG11Y2ggYXMgYWxsIG9mIHRoaXMgbWF5IGJlIHdhcnJhbnRlZCwgLi4u
DQo+IA0KPj4gLS0tIGEvTUFJTlRBSU5FUlMNCj4+ICsrKyBiL01BSU5UQUlORVJTDQo+PiBA
QCAtMzA2MzYsMTEgKzMwNjM2LDkgQEAgRjoJYXJjaC94ODYvcGxhdGZvcm0vcHZoLw0KPj4g
ICBGOglhcmNoL3g4Ni94ZW4vDQo+PiAgIA0KPj4gICBYRU4gTkVUV09SSyBCQUNLRU5EIERS
SVZFUg0KPj4gLU06CVdlaSBMaXUgPHdlaS5saXVAa2VybmVsLm9yZz4NCj4+IC1NOglQYXVs
IER1cnJhbnQgPHBhdWxAeGVuLm9yZz4NCj4+ICAgTDoJeGVuLWRldmVsQGxpc3RzLnhlbnBy
b2plY3Qub3JnIChtb2RlcmF0ZWQgZm9yIG5vbi1zdWJzY3JpYmVycykNCj4+ICAgTDoJbmV0
ZGV2QHZnZXIua2VybmVsLm9yZw0KPj4gLVM6CVN1cHBvcnRlZA0KPj4gK1M6CU9ycGhhbg0K
Pj4gICBGOglkcml2ZXJzL25ldC94ZW4tbmV0YmFjay8qDQo+PiAgIA0KPj4gICBYRU4gUENJ
IFNVQlNZU1RFTQ0KPiANCj4gLi4uIG1hcmtpbmcgdGhlIGRyaXZlciBvcnBoYW4gaXMgaW1v
IGEgbm8tZ28uIEl0J3MgYSBjcnVjaWFsIGNvbXBvbmVudCBmb3IgWGVuLg0KPiBBIG5ldyBt
YWludGFpbmVyIG5lZWRzIHRvIGJlIGZvdW5kIGlmIHRoZSB0d28gcHJlc2VudCBvbmVzIGNh
bid0IGZpbGwgdGhhdCByb2xlDQo+IGFueW1vcmUuDQpJIGFncmVlLg0KDQpBcyBJIGhhdmUg
cmV2aWV3ZWQgcXVpdGUgc29tZSBwYXRjaGVzIGZvciB4ZW4tbmV0YmFjayBhbmQgZG9uZSBz
ZXZlcmFsDQpmaXhlcywgSSdkIGJlIGZpbmUgdG8gYWN0IGFzIGEgbWFpbnRhaW5lci4NCg0K
DQpKdWVyZ2VuDQo=

--------------ALrQ6fSrkEcIAxw94q5eg5Zf--

--------------INKw0N0GgfSCswqGL510iGbo
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

wsB5BAABCAAjFiEEhRJncuj2BJSl0Jf3sN6d1ii/Ey8FAmssGbQFAwAAAAAACgkQsN6d1ii/Ey+N
1AgAg/0iJIhUFMBJSBkylgJUBQB4o3iBx6OkWWvAszwE13IOayl2Qxmdp1QEPI2f53kB8uBNIy/7
N7Xt46/uwPuYERoawSPFfdPU7cX99f9XP8f3E4EwzMsGIruf2rFPFrP/NzQfHHNWeDU4eJeEslpd
zX5YVS7c6E3igcdhQR7Su/Pgv+wPGUSCUfTltg5FWunVnbWrFuI+Z+GAuKwAHgSqjY/TGaN0i4Ww
2Uleu6SKvMNU2sYuo9FMa3DXgBKNojJAhnjFQrb3wE1rJUvNtIdiVN+ndyPK59bmZU0hFvN27ag3
Dm+MOwwHZ7MX6kByP/VSuXQ/Uff4FrHMmTL/km1NBQ==
=cMn3
-----END PGP SIGNATURE-----

--------------INKw0N0GgfSCswqGL510iGbo--
