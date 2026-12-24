Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.128.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1798105562;
	b=16nAAUFLNYJFGwQgSW5f7TPi9V25smCvSBe3d4I6141zPExRyxpaL78+SDH9TUXASwBO
	 mYRqpZw5WtMH45XJUNFhq/DdwKClwg/43MhOEorKbhghbBXjuGspMiXnOrCq73j8CsFX2
	 z/79MMCpKmWv40ARdxzw+I9+tqdHHkdJf9BaUEt1bkNR/QTTwSf1Sd16vUn4WHGOIIJo0
	 BRDBmVjkB7dsMZqIY0jPKKVHgOQJqHY75Y7ShDMHInEUN2DiYilYGahjxXK5YLbLVX8gJ
	 GOoROhA3HYr0IOb3NVrIknJoRfYXiEqbTaG0pF/vdCQ4oJmi4pmG3zpleF1kP16voxA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798105562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Zgaf+uhSnLKKGI6V37Q7B6soPTrki1DPbr5RTYGTAB8=;
	b=cHfrmQQsPr3ikxTimYSGN+I7dlxGDsusAJnTlvnH1XLnH3LJL0P4S2F3j0VeRwBp3Nqa
	 /u65bCro8Yjqhk3wyJFK4sF4sICbKQV4CnsP/lAs9vz2/2mFQXD55J5a0E+2EDrGs7UNN
	 molQgflx97uL/G0JplhcvnBn6IlQCyNGCfLl3NOSjY4NTSVfkrGP80aFcfNymGlJ0zuQ5
	 IvEzetKMdDR273F0ZlcTT8Zo4PToOBNcWgzRhqtPutnvPRfDFQFZDoYTTHY9mtCtEpXEB
	 lFMTuAfPx7YkKkeA+33juYdMKS4mCQkPPYvOwTSX2DymKM/FrppxE022X3l9C+5ILgg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBzbWbDq;
	arc=fail smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB460606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 09:46:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB460606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dBzbWbDq
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b8f515db4bso23293917b3.3
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 01:46:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798105561; cv=none;
        d=google.com; s=arc-20260327;
        b=Gzf5IorwfICBbHWHeoNVOhPj5IOFhXZai8fNCOuhvaG86rJDJfKqjgVnzcKO6d40Ni
         h9U7Du6WAftBgdG4X/VhqRgRuoAl7UicnLVMOwAZKi18Sb23yU4+0zN9RkXNNkOj70WN
         rwotTnQV53xYGpzOGXXL3bJ/kPIEPc8TtjUKNAvz3RRUPeJtAsegjbvvUPPHyN4Zlk6A
         hLegP1dP+vmZTAAjADr779WE4UmGR4OWTiKPgmEJgKHnuxZyoKGFju0fAjdRKRO39eA6
         aTkqLSLd+yc3//bcD5c1HlEej6txFjAIcEvg0UOsmqkNyYMXtkTpSG4L+1+MVPIq95IC
         eCHQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Zgaf+uhSnLKKGI6V37Q7B6soPTrki1DPbr5RTYGTAB8=;
        fh=5Om8nmnfZd7HHnR3XBsek/gkMA0Ozdd2bb5f6u/frrM=;
        b=izOtEJBxTfxQm5ncP+Cho3YfILDK9zzb9Um5CfLwOdMM9uG5aNvs9QOE3pgwKyTYVj
         NGmJ0GpU82Ykjh/awSegD8SQYJ7hObBzLcsgnB+AwYVzI4h5/VfT8tw4JbGBj25PS40G
         RN4MPtWi4gNVv3jeAE4zXDarIrZ/r1JBbz+uMLjiWQqsfjjDsWCwud4C08voo7yb7BdN
         x4C0FwoExGSkxytqFLaGZNqIPT4o528PAs6+KbpkSTV5Y+5thVKD/RJ4vxa8mmLgAihS
         WzTbCpWN7n5FphJdBsyPpfz4IcS9jjy+lLrou6A2kCz0hsKYXYvOVBrqTmcBXKddqDx/
         1Odg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798105561; x=1798710361; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Zgaf+uhSnLKKGI6V37Q7B6soPTrki1DPbr5RTYGTAB8=;
        b=dBzbWbDqPZPQtnnG2tBsm/y1FBUcc73hsOzyi66rvY5VF/BpOCOuaLvZVrdcm07Mik
         AuyvbIqeJeitdU+9Czn+Z6eJUFGFCetLm3IRMdDvjCU3tB2hCcskdsoezjvc6hDLRYX3
         TEEln3Qq4f4Gjetf3/z5o84dYnHTHP9jNqDmsC8SdwG+OddQ+GUBNijA8QdNjt2a/sat
         F7S9YqPgAPhv9yI+yDBZqIGFNPzOwd4XpcZDsphD80Jh6vn2x4FU6Voj/U1NA4FkBLLj
         Ynb1ZOvckcr2YT6Z07s3gnYcVOM41xCbR1CucieBxFaYT3p4BYjWxe49SxC7KvMSrSGv
         YwQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798105561; x=1798710361;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Zgaf+uhSnLKKGI6V37Q7B6soPTrki1DPbr5RTYGTAB8=;
        b=EK8EMHvwXj/6WFecOt8omTfI6lrlcFSNPIh1XIQD1mnnelJfTtb3nryx2YQIiDrvuC
         ue+ARxPexkmxS/vAAQS3MH1BzZtTSCpSGTHppTcgaL9t1OIqKUACmhR2eboJRXZQCFyE
         3e/g1bOmvtglR8rtDy2OfWiFSLmtM3HYT1RcqgJO24AgLkQ44N2Jmar0izbAN3HZCwXk
         xPNl+vRdMm1LGC+I74JYc1HD8GilJHEq491+cGANG7l3Rhvj5dwp7Kz2ulHYlkdDsvTo
         6lJYoyQE0TUM5AsEMUxx0QfCbz9MFNMZsllkYMpxeI4+wYbmG4lrWOXknA+nNZL83+iY
         YwEw==
X-Forwarded-Encrypted: i=1; AL+hErGwoxUVhz+7ukMCXzq9E1VLu3aqSNRBIe4muxNDNamA+TzUcFl93k1yMk+pP9seSZaUpMrPvMFSAf2lfQI=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPQxu/MXRWJjGiwRpJHZ6UmrGInniyja/uoIigVE1UvbBJY0vN
	MFsA7tBi8dMBGw/ZEd3+K6rUMwjuUm07LFlv8SomBLyKIrTNJa3A9dBYF8XCb5f6ROq2p/o4CS0
	KbJ9LDKLuMu/DOsl8lFu3XfStpU5TmFg=
X-Gm-Gg: AZFdTZdHXjVrCMhRZBobo+wrqnCfac4cpYl/Lt96JdhtLdoP1gIMHGrR9qyNqrggRes
	/vNQXdqdUOPIspjSKHAIy0rFS9G9KjuhRCkRYI7plc4xeV8NiYl+j7o+5gDVyKQZUk/7igoD+dq
	/XuJ0c4gY+9P15ZdjrU+wE9Qush7HA65BfUDR+0w2iqc0NIrH0RkbGpOOCp+S10385vMQWQZxy1
	k1NxMvr+QaxwX4C2kDzt3f06Bo6c1SBbNW1//FjtFpNMx/wpqpgk2Qy2XCO4WTLcrHwFSIPXqLW
	IuySUmOb2lZjWbgnU4ExkaYGdz+h643xz5PjMV5y1rr/w8eOlYIZ3NJ/J6IIBvwo0h2slbokCG8
	yGSf7yVqaR6bBGk1BzNlqYuU8BaNWq+BWF+zIkU9z0vCHEhsCW5xV3tTHPdSFcOmtDkRUd6JsEp
	M/wMRD49taBHt+LNA=
X-Received: by 2002:a05:690c:fd0:b0:8b4:c989:d936 with SMTP id
 00721157ae682-8b91936b817mr25643397b3.63.1798105560806; Thu, 24 Dec 2026
 01:46:00 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223191903.2113888-3-bestswngs@gmail.com> <179805383129.3287.10813347224467306489@kernel.org>
In-Reply-To: <179805383129.3287.10813347224467306489@kernel.org>
From: Weiming Shi <bestswngs@gmail.com>
Date: Thu, 24 Dec 2026 17:45:25 +0800
X-Gm-Features: Aa3M54qI2Tmu-mT6WUpismV6sMiYNQ7ob9nRtxXTc4elCnqtSmV3I9aRElR_cjk
Message-ID: <CANgPUi1+WEn4HhM+52=zXCjOaE4u0hcXe=gWXW9vpajA4f6Ndg@mail.gmail.com>
Subject: Re: [PATCH net v2] net: mpls: keep transport offsets valid across
 label changes
To: netdev-bot+sinfo@kernel.org
Cc: "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@google.com>, 
	Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>, 
	netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
	co+b3e1928dd33a1bd6@bugs.sh, Xiang Mei <xmei5@asu.edu>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 3:23=E2=80=AFAM <netdev-bot+sinfo@kernel.org> wrote=
:
>
> Hi!
>
> This is an automated message. This series looks like a fix, but its
> commit messages seem to be missing some information:
>
>  - How the issue was discovered, e.g. hit in production, hit during
>    development, syzbot report, manual code inspection, LLM or static
>    analysis tool scan.
>
>  - Whether the issue was actually triggered, or is only theoretical
>    (e.g. found by LLM and not proven at runtime). If it was triggered
>    please include the symptoms, like the stack trace or kernel messages.
>
> Please do not repost the series just to address the above. Instead,
> reply to this email with the missing information, so that reviewers
> can take it into account.
>
> *IMPORTANT*: If you do repost (for other reasons) - please include
> the relevant info in the cover letter or commit messages.
> --
> The evaluation is done by an LLM so it may be wrong, if you think
> that is the case please reply and explain.


Hi,

The issue was actually triggered and resulted in a crash, rather than
being only theoretical. The crash log was included in the v1 patch:

https://lore.kernel.org/netdev/20261011041436.1424222-2-bestswngs@gmail.com=
/

It was omitted from v2. If the maintainers or reviewers would like to
reproduce the issue, I can also provide the reproduction script.

Thanks,
Weiming
