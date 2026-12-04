Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796345530;
	b=BkJuBf1W0krwU55D1jiiYsddttA0EX1wVCsMB32vJVjvO555sCGs8fN0ESrOXvTZ4elK
	 T4A7KAKec9biZJ+ZT4I25kQTWrD3PSc01RP35GiM221gCpy49IAwsCPuPMf5NL4lgwHf3
	 N811SS57LCKPbqFCgbKoDinCtssomgoALfFAv02qtncBsArl3Jsm+LM1A3SQxZC0EbC5N
	 GFYne6dwO2qOsPLPJucdPnsuEsqrc5LlqoMcpbzwh3na0xXVT+5+iQ3BCUpXuS767safT
	 I9s3r17bwM52TVx3vD1+kvvgKFYEyConsWfmm0oGDiyurcZwsVdt4WW+zdMulC6gqHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796345530;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Type:Date:Message-Id:From:To:Cc:Subject:X-Mailer:
	 References:In-Reply-To;
	bh=tjWPrLPLWxsoy5otV6wMQViJSUvhaaTDDTK7L7Cpr7g=;
	b=XAim1EpqhnoiC9lnIXpUw7/qzvDAviB4HFzpupm5mMwIh30rdNQBN4DgkKAItXIkACk6
	 gnCacO8MA6vjmcTihoci2YKhiFGtT5rE3t9mF2emWmsarWnAf75JKvf1w9JSHmnlAqqz4
	 YEKF7EVV0P/zXxljJxusDE+khunP3/f6/laMNx/s/7AWWLIhlsnD774AQj8OjDZk9XNVm
	 wB+4wTgu4eW6gyMYaK+DnGBahqli5PKzDI8llDSsiX9trV1VvsYHDGOVk+kGxaghb3nhD
	 FXAFy1Y8mUJ6Gtw0re1nyXLpa4ImZyZJ08I6tw2OKPhpYdE4zENMWQHBUrzLF/R1YaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4aim3WR;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 053E0606A334
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 00:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 053E0606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u4aim3WR
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bb85e07aadso3925085e9.1
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 16:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796345528; x=1796950328; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tjWPrLPLWxsoy5otV6wMQViJSUvhaaTDDTK7L7Cpr7g=;
        b=u4aim3WROmAOyuIr754992DZ1jST75kWxrWPTFFIRnZh3ilKFSQnOFkglgyrnXnk8f
         L5pu03jJGAp7Kyh1cIdocFvz7ZvjX3G64542FbI77xb920u45FyuVjvqEv2u+6+He6WX
         x8BluRnLH7iL8ElMqZSjqY21Ax2mh8xIbj7sgXjPRDUEVQzz68htgTknBPHw4tgW033B
         d3Shhf/HCraXEMMAIlNX62dCMlaQi2g2QY2AONyy2Q9D248vGZP7pWhduqDstFlNzBSE
         Ea48vscwr0tcnhvLEMmRuRH2axYQowACBaSs/CBqBevBfzhfgxF+ixAa6LMbAuypf1x4
         1ZSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796345528; x=1796950328;
        h=in-reply-to:references:subject:cc:to:from:message-id:date
         :content-type:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tjWPrLPLWxsoy5otV6wMQViJSUvhaaTDDTK7L7Cpr7g=;
        b=gjeus/Fy+Gj2EgLqeLOJ9sZ4ubfrcMJAWLzKW/LeVV6qqtOqqbnZInYdtdnU7qlPrj
         kCbgl6w5MDYgnOkB7ZVKLQymT+gMBkyGnNNWLE7R2e5CUV/EmWEgV0Juen+BEdSagHWh
         u6KlYqnjLUYDAqVS0GAhUSZh6h81+LHGCkgAkN73F7Pw8HRcvNE61Yk4lQCzhCfM1qvk
         Z2df7WnOT8Zn+WVtO2kKBKhzrFLKx5xdX09t21cz1L6ikUPShet8MlzbB7ZSHrxAgF8G
         oHYHSBXwK834VmC+KmzrvKMqd1LWVD+J2N9APG12w0piL8DZ8OdqTPYAp2v5OazJ+M27
         ZJCg==
X-Forwarded-Encrypted: i=1; AL+hErE6Bdfa7HodrEC1Hh1zwINvifcka1ro424+nzywD1zOUSTW6bLz6aPgnDjbF8HzDbKaepsWt4EJu9Fnlgc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/CfXVqZxRxhnK8r7OqB3DnAI9LWqJdpeT3iQc8LxSLqfZXvWnt
	+4KX6erJ3VWXZtDT2CyUWg5OGTyo7C9xwuqiKEQdBmBP+ym3DrtHsKin
X-Gm-Gg: AZFdTZfHrsroKq2tSsmkz6bwQz0LLutF8d32CRR4CM7D+jdIDuj0czXIpqRAlk+Be2J
	d1Ui4S915WLHuY+8zspEnz0SNXl9ely4rdm/rOqvEouYwxBRD6YZ7rXvcKKgDk+shz3jpEROgNH
	8EhyjcaNcwZOm8WUu9e+hxkBAaKSpkbQm1WEXH8HZGZNx/Lkrbk2JGNXJ2PkWGb8oHL7tGhjpW3
	l3Oc6qhYwaNmog5wNn5uuvyS07t2O7jsqkk0nZ/Ju+1hu+J5DRlE4z/kglp61Mu9um6Di6pF+ZD
	akmokks2+092NT2I+QoJbdTmdYdgqxNxmFC7G4VJ1te3e5/b5jZw5wAPAIq0W/BTlG+JILA0CWl
	a9TjxDpSKC/rtUNwwGrtmMwiRA7s+1HUw8OfP0azwTuao+E2VhYL8PkCYX2zIKdf/WQfkByNATo
	bkO/Yh+xjVVZAwTcrSVKP1dR7Z6cqfWZP35sqOcFq2FFxONjqWT+4sl3HDMsJA3Eh1KrwIqt7gk
	+FiIWbGWV2hVQg3Bh7o34+iFmb75+93fCzxBT1vHurEEik7YGJMqwHUAGieUvVp0cU1yyT6pJt8
	UoW0j7U7m/PHiXmQTLeEmkzE1w==
X-Received: by 2002:a05:600c:1d15:b0:4bb:5de1:e90f with SMTP id 5b1f17b1804b1-4bbeb8cf94cmr5843575e9.31.1796345528400;
        Thu, 03 Dec 2026 16:52:08 -0800 (PST)
Received: from localhost ([2001:b07:5d26:7a6a:365a:60ff:fe0d:cfc6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea09a089sm28793635e9.1.2026.12.03.16.52.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 16:52:07 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Type: multipart/signed;
 boundary=717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff;
 micalg=pgp-sha512; protocol="application/pgp-signature"
Date: Fri, 04 Dec 2026 01:52:03 +0100
Message-Id: <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
From: "koraynilay" <koray.fra@gmail.com>
To: "koraynilay" <koray.fra@gmail.com>, "Amir Goldstein"
 <amir73il@gmail.com>
Cc: "Namjae Jeon" <linkinjeon@kernel.org>, "Hyunchul Lee"
 <hyc.lee@gmail.com>, "Jonathan Corbet" <corbet@lwn.net>, "Eric Biggers"
 <ebiggers@kernel.org>, "Theodore Y . Ts'o" <tytso@mit.edu>, "Jaegeuk Kim"
 <jaegeuk@kernel.org>, "Alexander Viro" <viro@zeniv.linux.org.uk>,
 "Christian Brauner" <brauner@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Randy Dunlap" <rdunlap@infradead.org>, "Chuck
 Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Alexander Aring" <alex.aring@gmail.com>, "Darrick J .
 Wong" <djwong@kernel.org>, "Andrey Albershteyn" <aalbersh@kernel.org>,
 "Miklos Szeredi" <miklos@szeredi.hu>, =?utf-8?q?Pali_Roh=C3=A1r?=
 <pali@kernel.org>, "Lauri Gates" <lauri.gates@gmail.com>, "Christoph
 Hellwig" <hch@infradead.org>, "Dave Chinner" <dgc@kernel.org>,
 <linux-btrfs@vger.kernel.org>, <linux-xfs@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-fsdevel@vger.kernel.org>,
 <ntfs@lists.linux.dev>, <linux-nfs@vger.kernel.org>,
 <linux-api@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <linux-unionfs@vger.kernel.org>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
X-Mailer: aerc 0.22.0-0-gc2f86b7abde3
References: <20261202215427.798262-1-koray.fra@gmail.com>
 <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com>
 <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com>
 <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
 <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com>
 <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
 <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com>
In-Reply-To: <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com>

--717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8

On Fri Dec 4, 2026 at 1:07 AM CET, koraynilay wrote:
> On Fri Dec 4, 2026 at 12:45 AM CET, Amir Goldstein wrote:
>> On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.com>=
 wrote:
...
>>
>> We are talking past each other.
>>
>> I didn't mean to remove any INFORMATION that you included in your
>> docs, I just proposed a compact format for the same exact
>> information that was in two bloated tables inside one compat
>> table, so I ask again: what information is missing in the table
>> format that I proposed?
>>
>>> >  | ``NOCOMP``       |   -   | RW  |  ....
>>
>> is a non converted old flag entry
>>
>>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
>>
>> is a readonly converted flag
>>
>>> >   | ``BTIME``          | MRW | -  | Birth time.
>>
>> a masks only flag
>>
>> What information does it not describe that you want another table or mor=
e
>> columns to describe?
>
> Ah, I'm sorry, yeah I understand now, that makes sense.
> Basically it's "concept" "xflag support" "flag support" and if someone
> wants to see the actual macros they can just grep the concept string and
> find both, right?

Updated: https://koraynilay.neocities.org/vfs-masks/fileattr

What do you think?

Thanks,
koraynilay

>> Thanks,
>> Amir.



--717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQSgVimKafU5DQMcjcDmj22qf5IGXAUCaxIOswAKCRDmj22qf5IG
XBCIAQD5mbQZY3sAxv055Q7JBxvGGg6q+pZAyxbg37Rn1CQ6ewEAqyesgk/WcS8y
g+vBpo3ZWJqVI5WH3CGhroLJScoTqgk=
=bNwK
-----END PGP SIGNATURE-----

--717d9bdb930f87d79b3096bad59598abe53a731d00a887684bf3271b89ff--
