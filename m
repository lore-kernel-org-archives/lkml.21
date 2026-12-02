Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796220328;
	b=PKVqo5TqUuhwbO1IRoGIStHymQCgGfnHZnTTYvyiLI5T4CGhwmNLlQ5klfUTv1rcLVzS
	 Y1dKzI3yKNUl7087EdQhsMZjVsbxyokfBRsVWnKoWEg5W8/qBFsOjPNLXIiEPDCZLnctF
	 cVgEdljCoW2hp12wi2pdqSVMyLMThSJjjCX95ztD9L+Dn9w9Qkb9NoNB5FAp/NIXutmzZ
	 QhqAqKmpvqGwMb91CtCrZrjVIfRR06swELs5DBc6Gvhrx5BzT0+8DapZvaYlztWvnuBFP
	 LK96xp2FTp/twclyeo5erY8x0mfEenW0Pi4g25eQAoV4y5uRJtYqG3MYFa2sP2GiIBw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796220328;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zFxMfAgigZZqkYiW24xewli4gHWzIeKCMQy9uK/CteE=;
	b=N8NJMSbo0Wwk4A76h55l6Lh2a9Himc05Kehi+UgvOjcddIbBQryhZpzEQdhe/j/gZDow
	 gUcDSd2tFwug2rUmxnu8ss4qV9SKFg8kB7rJwonQSspnoLsutm5i7GSeOPaBhXgQyXrIf
	 yWCGMTEVZrTjAP+ESBGee4ME6j4U4gqJ3SR9iRWASwpfI7DgEQ0vKyitMFNMwRToIEP4R
	 hlijHI/QOMfw0qQzdj94BAFQifztvgq7+3J9QekAbLRyHb0EoXatkhIf9NRDsfmrs0UJ2
	 cbX40m99bQQ8FIvTV62bEBpc+E3rXETjyAYvnIx1TE2mFCy4RtJ9ziYbepHXX7BmfJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkW1UPKK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E8B4606A33C
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 14:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E8B4606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZkW1UPKK
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8a07078200fso6927222b3a.2
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 06:05:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796220327; cv=none;
        d=google.com; s=arc-20260327;
        b=kxYGByVDA2AKCelDp+zK16PcRCRifYCPPx7l7tPmJiWJAedT7yZye8042qS6vj9oaO
         hasW+HAL+pCdij/6drJJpfirT+fz/8OiM3ugtS4geweaxFU05zDwwFl3c7YxHgJ5D1Ib
         fF/Lh5qcueKj4+LmRWqEIFaBCm1BVut/Vr+3VNuPzqHcEy6CyZ3aAaFPCM9ts9q+i/VH
         WNbKo02xq3oXIXJcxGzjX3qyg15LO2jeVnhnQX2JNaKc8hZ2YYV2/yUz9EQIvhhaTG8h
         m7Fy2doxYxn+POeHUsENJLPK9G4vvTr93IMcLBhzuJS1GTKtlAP5/r/FX5wqmgmnCUtK
         lksA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zFxMfAgigZZqkYiW24xewli4gHWzIeKCMQy9uK/CteE=;
        fh=6f9chTrlDgBXtngd1SrhbUXKElSrWWwXI8qim1w+sGo=;
        b=RdFVY67mufPn9RVy3yPOCEBz+dyNZF4BaUQUtiHUMFlbvWRP3tlDUtxbKUfimvIphu
         POMSwYUb/Q6eZORHf4UYHAQsAqXG5LG79kCsbvZ8RhvOSh0Fw/FhgJg5H3i3PJzWtX4b
         jE106zT7JMTYIO33nGWP+Z7/ygU/7l4YYkyiKlvVJr5G61G+cOfcRcJ5wcu7JF9MUyqE
         9MLhctW0ov3/Lwm2XGIoFshiIhhFU7ScnYEst6y3RbJHvynXKE9J5wPLaglGSzN86a5s
         bNrUIVH3UUCJa0ow8xmEcraE6H3zApEw1tP9CIwhzb3Mq10HRz0Kp1opzcO0rOkJxDFK
         Lojg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796220327; x=1796825127; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zFxMfAgigZZqkYiW24xewli4gHWzIeKCMQy9uK/CteE=;
        b=ZkW1UPKKgjvs6VgQjv9ZPbtJneCjohq2/0WV0VVkAd9aAfYEco77VlkGC4EYe6na5b
         T9CDrkpCKGV9hUTBIg1f5/k4uuEgEDqgfWDflc1IDCRiVWZt6Hf1BkMUhcaxSX8vMz5m
         Ymg5jaoE0Ct2Ztk7X3Fmb1g04wjfQCdtZeGb0lG2lGdv63RSmIdrsRPIw4P3+tO7XBXk
         B6R3sHFVP4pUGfS7IiXJMuPYoDVSLhxdRPyxojmusqmCZz86pI4jcmPrp8fJBNQfKg32
         sAgPipD3HNgnXigjhuTMRDjedf8A4KdRalARZgf9hg3I1iLDpMLD/pfmyPSumRyhk96k
         DtMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796220327; x=1796825127;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zFxMfAgigZZqkYiW24xewli4gHWzIeKCMQy9uK/CteE=;
        b=QzvHKOEFfkc2ypgQ/oAnIBpeIyZBeEC9/DKr6c8lzu+LIaJGfzA9KAUqi1BQa+bBP4
         iq1SZiC8mEvS1P6QYW4Z76S7Ku/2wnPLSGTyUCLGKJfGBviqyYLrCxZ/q2ix+KMLE8kT
         wzHuL5wbw7EtFVEwSiyBglICNhLXD2xlSYiTzT7ZRr8e/PyPuKZsGgAlMylgfbBlvNal
         Q+CAhweGNMzDbq2uxT6kze6n6vf7STzD/GCWtj6mPSPowkN2H7Wd4DeQfiO4SLA7VYIx
         latwRju+s9p6xS3I9RWV8zxeglYYQEmoeE7noIuUWnnjBvTmEiouH1Oja0WkgMlHDuw4
         PthA==
X-Forwarded-Encrypted: i=1; AL+hErG4DsfBY2m706NhXgaglphd62MKIN2K+AOA3uEPxiqcEy2BHnMKoXBANFQ6FBMLul4QyhrW/V3kYg+yPGo=@vger.kernel.org
X-Gm-Message-State: APuU4Z/XgmSNT4FB/xPGSmeAi2Pri4e1a+GlQ3DyEZbaTxSrJoRWlq4C
	riC20oA0REURYm/Vbp2atsxyxP2HPwmrK20gH60uvpS0ULkXMrCwLKxna6g8Ac7AHVUOAEHWG+6
	+dd/0MNPgP7Di49RCnQTCUmPn0rlylAw=
X-Gm-Gg: AZFdTZeNfqeNfQGaGCg5BZU2GVZVErHoyr7/GEnnX1oglEmA1rO2TfSgWjnPkKLtU1X
	4B0ZwWqlHX9P52hykV2idIQLeJs9+RPbcmspzuGQEzVyu+/+uavBNOWAg6GOHnz1YBkxiyeHrnK
	F310Nq0vtpuKzqRqG2G5yrNP2sNfBONpsPh71au4xVcsUfeEdg4HY+cgXGaIjOXmV0G/+gkp/KF
	e3ch//bXSVvm4b7URifdPE/MGwUqIM3ZqpQsElXbq9ZzKnGwVgfe7z0eMKRo5VVgORoghuVPgGp
	cWQnkmv4u0R/8ZMsbxChsyozT+sdI9kmKcBHMmYxHAqYjtIRako4K1jBLnQXG+UAT72aSOfFUsg
	IRBW1PBOqBkRAHBQ9g91518SZeqJIqHpHXuv7NTI885t9QcFYnfqzXDZWkteBw0IUuvd1cCfkzO
	hnkmiXoifkSVZLJTv+OZ4GTkEr6MfzxnqyZw==
X-Received: by 2002:a05:6300:8941:b0:3e1:1e99:9463 with SMTP id
 adf61e73a8af0-4014d4663c7mr42479994637.38.1796220327461; Wed, 02 Dec 2026
 06:05:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202103431.3727508-1-arthur@aheymans.xyz> <20261202123225.45487-1-pmazzini@gmail.com>
 <20261202132255.1-reply-pablo@aheymans.xyz>
In-Reply-To: <20261202132255.1-reply-pablo@aheymans.xyz>
From: Pablo Mazzini <pmazzini@gmail.com>
Date: Wed, 2 Dec 2026 14:04:23 +0000
X-Gm-Features: Aa3M54qFqxBqsk6Qs20UXDdjqZEqEP-YoU6c47ZiPat-teRB57OD8D87mYCpl_Q
Message-ID: <CAAxh=jtF26vsZhS5j6N0usP8G-M=34_1qs7-00KKT-0jNjxMRg@mail.gmail.com>
Subject: Re: [PATCH wireless-next v3 00/12] wifi: cw1200: add XRadio XR819 support
To: Arthur Heymans <arthur@aheymans.xyz>
Cc: linux-wireless@vger.kernel.org, Johannes Berg <johannes@sipsolutions.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	devicetree@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, linux-mmc@vger.kernel.org, 
	Solomon Peachy <pizza@shaftnet.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 2:22 PM Arthur Heymans <arthur@aheymans.xyz> wrote:
> As far as I know the vendor firmware isn't redistributable (at least
> it's not in linux-firmware), and I'm not sure what the linux-wireless
> policy is on adding driver workarounds for it

Several upstream drivers support firmware that is not in linux-firmware.

These are not workarounds either. The vendor firmware supports a few
things differently from the cw1200 firmware, and my series describes
that per chip, with flags for the join and the channel switch, like
other drivers describe firmware capabilities.

Thanks,
Pablo

On Wed, Dec 2, 2026 at 1:23=E2=80=AFPM Arthur Heymans <arthur@aheymans.xyz>=
 wrote:
>
> On Wed, Dec 02, 2026 at 12:32:25PM +0000, Pablo Mazzini wrote:
> > The vendor firmware is what existing XR819 boards ship. My series
> > "[PATCH wireless-next 0/4] wifi: cw1200: add XRadio XR819 support"
> > from Nov 2 runs it in station mode. Now that the open firmware has its
> > own file names, could cw1200 also support the vendor firmware?
>
> Hi Pablo,
>
> As far as I know the vendor firmware isn't redistributable (at least
> it's not in linux-firmware), and I'm not sure what the linux-wireless
> policy is on adding driver workarounds for it =E2=80=94 maybe the maintai=
ners
> can weigh in on that.
>
> For what it's worth, the open firmware detects the host WSM dialect
> from CONFIGURATION_REQ and works with both the upstream cw1200 and
> the XR819 vendor firmware WSM dialects, so once it's in
> linux-firmware it shouldn't need vendor-specific quirks in cw1200.
>
> With the separate *_open.bin filenames in v3, nothing here gets in
> the way of adding a fallback to the vendor firmware as a follow-up
> patch on top if the maintainers are fine with carrying those quirks.
>
> Thanks,
> Arthur
