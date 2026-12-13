Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797122100;
	b=Eqm09luUz2iac3NdHyg/6dBREf3BpKgkMwjAetHGwpLaR/olXTbSMn70LUT843ZNZWpI
	 khUJuDXIwRVHLesiabS+tkgj48irK7fD0sIdH+1dwjL/7RhaM5yEK1onPVvlWnesrqdn+
	 Az0F74HGFS6HuApQZXGnSpED9hreqzJexf/oM5aU8p54slXaelUsgpNHjGitxnRDgolqM
	 NQB0EcSuXfQE2YGHLK1LFDDEJ07fkK42/zQN4Jv9PwXj3BA58x42PQEthLR5oIJDMogjx
	 GXWTGj+vmGUWvp93DLzneHu1TxF5U4PbuRIm3GhXoVBT7yZIO20sYcfF1ror6TtBCVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797122100;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:CC:Subject:User-Agent:In-Reply-To:References:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PsluPg0AwoyfnWno5s0pHFJQz8Aq8G/Fa1go1jxdVUM=;
	b=2+CeiuR5iIOaWCBVSD12P0hvsJu7CxYZOvFtXkOskUwfvopqY8jfTiZpnEEJ9D7HKhbj
	 ucXBW60JslhTlynQIC+84Em/SPYpeP1KBNgm9XkkfUxc8I2hEVRJ0EEPzo6Bw2aTInWm/
	 na2MiFWrYZ16v6csbiibIlh/YVThuZmYOHWRVs0M5ZYklmKzo7jvEKDT3bysZ8apds805
	 vr8K0FvtZklUIpxO7d9+gEYtIU4qZ1Z0YCCgtzbS7xXQGZJ0KHyeu8ARhZ7khA0o/qIrT
	 EzX0kHOTxpGl5UeY/0Ns0BLAqTNBHPFzE57HI7mWZW2pJA6aqmKUCwPQgdAB16nvlEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="o9/FpeV4";
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A3B606A325
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 00:34:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29A3B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=o9/FpeV4
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so1129277a12.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 16:34:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797122097; x=1797726897; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=PsluPg0AwoyfnWno5s0pHFJQz8Aq8G/Fa1go1jxdVUM=;
        b=o9/FpeV4BfkKw1NUQE4kdZiBiMqJRkK+sjkGTGo5GIOyNW/elaidCejp8jo5g7thM6
         zSk525U3G5XjHAa6xF09sLOHeIOTzK0u6yDydEns7jw1lwflrHFA74b7WOyu1FQzbH6c
         mevII3zLt23GPe/TZOAJf4oR/byOWcfT7FMCQQnYtSlIFe3jjCbFvrkZh94AUujrT6RC
         snEzRa49EWsvhBjDJ6q9IuYrRdTr0k1gzROEVDmDlLKI7I/sX8CQrkPLmrv3Mxb32WQL
         igaGjqYHpC57Kdt4NVRMNXSKrZJQZfueuKcJ4kqVMvoYHjy2WN9UTKycEQhyUfWTby8D
         gzug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797122097; x=1797726897;
        h=content-transfer-encoding:content-type:mime-version:message-id
         :references:in-reply-to:user-agent:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PsluPg0AwoyfnWno5s0pHFJQz8Aq8G/Fa1go1jxdVUM=;
        b=hHOQaojF6UfpxfmKKaRebrtx4L5Nqv5vjNNJNdXRh2KkttvOXieLDLo8C08DQJY8UK
         +zHSOvRAtTM5ceeK0kVRv1w/oG2sAklcR6S4he7sPiuyEH2jRQC69AKYe6eJi6sm9oBE
         1ktSBpJ1sCXyhMqm62eZ/6m5QTvuPJZuRa2cMn+fPIvModW8u+6ocO+JDPnpvhg/rPav
         U5D4LjgAtBLimUGFJnjJsagvIyRIlZ977tAi81BCJfL1icyOQmy5Tz8dQqrVYsL+uUjh
         Vcdii6lyKRsf45XsIEZAXm/lzlsKa6+cvL3rZcggo74AuBo/meI5zMVDwVt9asWORBuv
         +4Rw==
X-Forwarded-Encrypted: i=1; AL+hErH99i0l0i/0PyjZUzxwfTe0WvSa7u40+DSD9+lvaZpAnYaMCUYJ0q8G3DPcyHkeV+dLALSzgNFLgWtqdk4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHQRBMPBf6mw0zgI8EmzJWr0dUbZaPOWAFXimOuj3K9fIWxz3U9
	Fi3yO1xw1HgRZ8eAtZZWlaBKSo/Oq0SDH9EeJlTCJpPvqyljdzhxowUC
X-Gm-Gg: AZFdTZfxm0fmAO3MNWQsGsNTMABjAryeRYbWTyvE1p3udFPXyjY9x2aiSO+P+uhYBh9
	59iCr/pYKTGaKmhZGLdt+4W4T8ymfry37ZeLjeg30eeYyjOtbm+VER+6Sl93xzsvCn6xmuXy1l8
	bbtXuKwoiksZMIIwaqsyGNPJGckzwHKxIfGvf0L9uXYfdgO3qY6Hu6R5lnGIL4znIgovzpVGy5x
	yXJmPCNuXbVGZqXAIEMlv346WAAas6k9f/ffq4c8iYPRtNUh7Q1w4tpT9+nGEiRn0aMHc6iHK4y
	eQGOEPZCwqNGUWJiKenqfS4w2PCjE9XjNvPhAHb/UNMB3GYzTX0ry9QiDI/bsdhkEBHZTIL6pP4
	r0xQtSM47NJ9qoJzOzhIUETVLa2NTNfkeoE+Iiq3YMnmpLmw+cILTdf/ToeBIRFb3PiWaprJhv5
	2IvvcjYWYolp3cTvyTJ5imBE4cO3L9Zv3jTVko1GHhewwDHhC5ix9gEcPs8E8HSzJx58X2Qhswl
	0oYNzDdNGwz3UUtgLQ35/c/apSjwLIvZ11WGplKIC62MJqqHoVmEbkJnUZYwc+mlIazity2Bvw9
	AUCA8kp94PY+dlQ4tQHBcrj0MHtI0Sogxo/pjOlejK0AgepDsoW8NZOHNBXYP+kIn7eIn6hEEhC
	rTQ==
X-Received: by 2002:a17:907:8511:b0:c4d:906:e979 with SMTP id a640c23a62f3a-c55ed8da033mr154697966b.3.1797122097355;
        Sat, 12 Dec 2026 16:34:57 -0800 (PST)
Received: from ehlo.thunderbird.net ([194.48.141.234])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56017b68b5sm9799466b.51.2026.12.12.16.34.56
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 16:34:56 -0800 (PST)
Date: Sun, 13 Dec 2026 03:34:52 +0300
From: test <svechnikovstanislav8@gmail.com>
To: Zhan Xusheng <zhanxusheng1024@gmail.com>
CC: almaz.alexandrovich@paragon-software.com, ntfs3@lists.linux.dev,
 linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org,
 zhanxusheng@xiaomi.com, Jonathan Pitre <jakeld@gmail.com>
Subject: =?US-ASCII?Q?Re=3A_=5BPATCH=5D_fs/ntfs3=3A_accept_=24BadCl?=
 =?US-ASCII?Q?us=3A=24Bad_one_cluster_past_volume_end?=
User-Agent: Thunderbird for Android
In-Reply-To: <20261212120401.2070230-1-zhanxusheng1024@gmail.com>
References: <20261210195757.9654-1-svechnikovstanislav8@gmail.com> <20261212120401.2070230-1-zhanxusheng1024@gmail.com>
Message-ID: <E6A7D503-B7CD-491B-BBC8-ED3CF43CBB66@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable



12 =D0=B4=D0=B5=D0=BA=D0=B0=D0=B1=D1=80=D1=8F 2026 =D0=B3=2E 15:04:01 GMT+=
03:00, Zhan Xusheng <zhanxusheng1024@gmail=2Ecom> =D0=BF=D0=B8=D1=88=D0=B5=
=D1=82:
>Hi Stanislav,
>
>On Thu, Dec 10, 2026 at 10:57:57PM +0300, Svechnikov Stanislav wrote:
>> Allow the one-cluster overshoot for the $BadClus:$Bad stream only=2E  A=
ll
>> other attributes keep the strict volume boundary checks=2E
>
>Jonathan Pitre reported this in [1], and I sent a fix in [2] that
>relaxes the bound for all attributes=2E  Yours is narrower, so I would
>rather see it applied than mine=2E  A v2 could carry:
>
>Reported-by: Jonathan Pitre <jakeld@gmail=2Ecom>
>Closes: https://lore=2Ekernel=2Eorg/all/CADjMKxV2F-vgD6kVoo58j83p9Cc-xn1U=
_L6T7V5Y+FNNHaGUNQ@mail=2Egmail=2Ecom/
>
>Tested on 6ad211033e3e with 64K-cluster images of 4095 whole clusters
>and $Bad forged in $MFT and $MFTMirr:
>
>  $Bad covers      before     after
>  4095 clusters    mounts     mounts
>  4096 clusters    -EINVAL    mounts, write and remount work
>  4097 clusters    -EINVAL    -EINVAL
>
>Tested-by: Zhan Xusheng <zhanxusheng@xiaomi=2Ecom>
>
>[1] https://lore=2Ekernel=2Eorg/all/CADjMKxV2F-vgD6kVoo58j83p9Cc-xn1U_L6T=
7V5Y+FNNHaGUNQ@mail=2Egmail=2Ecom/
>[2] https://lore=2Ekernel=2Eorg/all/20261119070319=2E3803611-1-zhanxushen=
g1024@gmail=2Ecom/
>
>Thanks,
>Zhan Xusheng






Hi Zhan,

Thanks for testing and for the pointers=2E I sent v2 with the
Reported-by/Closes tags and your Tested-by, and kept the original
bitmap-based limit for all attributes other than $BadClus:$Bad=2E

v2: https://www=2Espinics=2Enet/lists/ntfs3/msg06043=2Ehtml

Thanks,
Stanislav
