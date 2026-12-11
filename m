Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797023163;
	b=YHFSMzLw3urx4AFvaLFPTwqN/GbFuu6xQ7CL37INoMV2t0Gt6MHbHZ1F7TGYufOahWnR
	 6f6oLRK3dvWN9vrI3eyF2VMjM+ydujeEiWffJaCwvqXMuMgphn2yJ238jxjzbs//FeIY/
	 a06X009IXQXh1VooZ0Mh4m1FzajP04rEUWeqsyLSJK4AW2nwQGXmOTL9VscpFQb8qVx0W
	 XLJmjxIHxD/+nJhFhC8bxq9Pe32DWssvzHMOBkZ94PRu3PWYq6CP0T5mV1c3f9QHT1hrT
	 NJJLMBiSTKQtzgWaXe3a/O2VLUkfqhXcQsLnKn5QDFlQhyhmjguWzOieRZBwm3OTnzA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=nTR063OD1ARWGg1sDm5QCmnVU1NAUkluwE1BD2ZwNCE=;
	b=fqzHFJu15lXynE6mJeuHzcKhF1fwFTpD2aFLCEF0I7juFEtMR62MgFdzicvrSk4/94Je
	 1LU/9m5LFfqVoIdo17fL2FTtO3r1eQLg6MZTvlGAN9P2ToclG8HkOh+SPIRSpuURLp7k5
	 Y04OAhcwI0c1qyAxgfvIy18TfHrbeSe+tGH0VY9bGLnwBpRiEP01lhM/dbu5uP7vXZBQ6
	 a0x96JxKkJ9jHUwaXqagnWad0sI4VmRAQ3B/CgA/aDe3skfxe01UiylhNwhgWlwn8fXUB
	 BkMstcsitv9g1BJlKaEWNmeGuDKG8x+PUT/l0CV0BegxLCNhCnRO9vbM9HHNNmlmGxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vsscaKNI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97753606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:06:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97753606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vsscaKNI
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b877050391so745190a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:06:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797023162; cv=none;
        d=google.com; s=arc-20260327;
        b=Ziq7si/O1YjbQDMsBvgYUz/U77rgPI0EDquD7nw9BKO+xe1Z5WlFtat8NyDgUIK3K4
         +UMxgKTaHhaPHSdbANQUKvY2RcOKSyVigcyl8/ECOg8WrD0ODInoKCl0R9eFG4bBBMrE
         TjsH8Aj/g9/Pg1Q8Nks00DbXaNDHFE4l4/wN7VH+cfh7okBBoBcG7byoZsfOf5Y5v7Ne
         hnq2ltWZq6JsJLrwX+HbPW5/hFbBZmm1M5bxfy3MtIyljfsic+tFAQFACGv7boHWAc91
         NyMYQM2FyAoHfpsR+dm9+6KnuUHC9LKJQu/nKl4ndwyeX7YnJcf+QRWkq8WbriTrHWxl
         /HXg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=nTR063OD1ARWGg1sDm5QCmnVU1NAUkluwE1BD2ZwNCE=;
        fh=Tvva+DsJHZ9O3jfra7V5FN48DXpUS0sYkdjIASA4H3o=;
        b=CmIWBYuXf7n1cruzQyzo+TS0xX4y5qnWVyf6xA5EUQFSsXVk6eiRNaDu+cpc3Bui1Q
         c5o1upRwjkGblldjQ56YegBLSpKlK1xd8orlyEW0LJk/CRNtsJ96g1YFnzdZwDJTmbFo
         o3y8HqmVxFjr//QPh01J3wsjBor/pW5DoDiksCbrY8FOjUpB21HveCvaB4T52vHjWoOb
         u3+nl7lhlcQVb0bC2qL4SK78pX/qyXcyHJb0XMO09J4Jo7eFPef4VER/zH5O/0yXLUci
         CNlaqQwg2e4wlLIKMISDM8pQw9ut0wrhXjKUp0dQXaW6+60/LrY7mtNehnd7mlAh62dJ
         NZGA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023162; x=1797627962; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nTR063OD1ARWGg1sDm5QCmnVU1NAUkluwE1BD2ZwNCE=;
        b=vsscaKNIhH9+Wki40mzsNHxsbzotIqh5Ec3+0T9LiwYQy+H3vidojxA+wS2a+y3lL7
         3AB2FnR7Sr/Px8DPfynmQ/PN67xyZ8pp5lHLTkPMR+hB6M8rif4Nb5p8oIk401WTtdeR
         qRsoCp0Rjk/Ti9PjLnydHDCY1XMr0P8rprZHgn5ydJiTlvCWqrYrLPS9tBNv9vo+iXs9
         3G/n2MnuyEGffu5SHO2odivSz8kTi5k1VCmg2MIpP+Qpc0rSpxU9oeNGId1qsgReLhqa
         ZK0ffCB+1XPrBKo5aAAZXBT6nKg92YjAcJg0OduvzX9NryxXFLPhcyuAbbzYIuIH6qEx
         wg2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023162; x=1797627962;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=nTR063OD1ARWGg1sDm5QCmnVU1NAUkluwE1BD2ZwNCE=;
        b=SZVQkxaipUSqjqIwXcOq5xH1gG9pplypaZAlbCl4/vuWCMqmbjUVHp0KRrNXcnjyKL
         7+vvHA/Ode14FmkqKaF9cUbK3PiYgVKjrI4Kp6H63zD4C32uf/MUtKYNOJ57HBYF6Q94
         mGlxscVRi2RJqOt827D/MrSzoQzXGzN/WvzGoCRquUnn9qDEn4mLLbcLcQMv5yg2cys7
         3wivpHaIiSND7dnA8AxKFmTfaBpClfAHbaRDpAuf9PlXCo+bo1ydl6Z1FhtSaCO96rvH
         6fZOLgot6DyHN4lmhn1+gcBe1jzmZfNewytjb/n0CuzTzDYEePlBsphCY/P7JaU0kTks
         kYug==
X-Forwarded-Encrypted: i=1; AL+hErFqZdUz9FMDW1b/kdQoTjX1h8zZpcd/JIjiB1UvB/8i4hcZMUKseWrn0DudaMkQubP9iZcz5BwQnXaGUMU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEmnvLp+Z1DI1rfNHgYm054HZ22Mq+x6e8m5HlzO3DLDeflUWmR
	XUxSDYu8/WfxVHaKKd9KGOchTNkRpQke6ob7oWhVW8ZWBodxC0kC2n7ZDhIilgjGT471Z1h8ExV
	+oSH0o2yFM0YwqIqbsUw4rjcwyhgDUGo=
X-Gm-Gg: AZFdTZfcvIaoiZ3O/XzYp9W5scsExjUUjtV8cUB08UZSn0T6vVBnUz6+njw/g/Z5tH5
	AZ8ayEGOzeOToot3ylqtg5HsYL9o/kN2BcKcGwqwDpalT1JnSJG1i8JpGoqbZIliG8aFGfHmx2Y
	vcZMtHhmqUp7qKQAiWv1FNHnrg9COmBPjXDh+dXPQYSimxHG6OxjzWCZM2PViZMAO/v5JouY1NC
	w8qzZEK4lHdLHFK5cKN0wxlFnelRn7kW+NtFpwuHfnso8+rKJE58uIckYC53dcUuUMvndWQLlhU
	KFaXjaZt8rYvvITXDphnfoVwyfaUoKe99n9CX5rELp+WJQJP/KptkUMSKe1eMaa4YlFrZfmeWd3
	e6X4G/n5u2JTGaVGRT+vAcTAASAr8H4cCH4P+
X-Received: by 2002:a17:90b:4c8d:b0:3b4:3d75:3acc with SMTP id
 98e67ed59e1d1-3b8dd49a74amr100644a91.52.1797023161679; Fri, 11 Dec 2026
 13:06:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?Q?Johan_Dufb=C3=A4ck_Fornander?= <fornander.johan@gmail.com>
Date: Fri, 11 Dec 2026 22:05:50 +0100
X-Gm-Features: Aa3M54ogTNjOJs63tX_RAP_-eskWl5yNGbCtY-dNBsZ2-giJRnd0Q3AnnLuO_qk
Message-ID: <CAPHPS6DXkn5_KVzQv1BbpFRTO=yG7T_CURQnpM6fL6iY1XFiLg@mail.gmail.com>
Subject: Re: [PATCH v3] ACPI: power: Serialize power resource _ON and _OFF methods
To: ayush@beagleboard.org
Cc: rafael@kernel.org, lenb@kernel.org, linux-acpi@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Ayush,

Replying to: https://lore.kernel.org/r/20261210-ssd-fix-v3-1-3cf8d2ec9ff8@beagleboard.org

I reproduced the same PCIe/NVMe failure signature after s2idle on a
Lenovo Yoga Pro 7 14ASP10 (83LX000MMX), with a Ryzen AI 9 365 (Strix
Point). It reports BIOS QFCN29WW, the same version as the affected
14AKP10.

Exact model: https://psref.lenovo.com/Detail/Yoga_Pro_7_14ASP10?M=83LX000MMX

The failure occurred on Ubuntu with kernel 7.4.0-070400rc6-generic.
The affected drive is a 1 TB WD PC SN7100S at 0000:bf:00.0, behind
root port 0000:00:02.1. It holds the ext4 root filesystem. A 4 TB WD
Black SN850X is also installed.

On resume, root port 0000:00:02.1 tried to retrain the downstream link
at 2.5 GT/s. Retraining failed, followed by:

pcieport 0000:00:02.1: Data Link Layer Link Active not set in 100 msec
nvme nvme1: Disabling device after reset failure: -19

The kernel printed "PM: suspend exit", but ext4 reported EIO on the
root filesystem and journald could no longer write. I captured the
errors with dmesg --follow-new on a text console; the persistent
journal stops at suspend entry.

I haven't tested the patch or compared the ACPI tables, so I don't
know whether both models have the same M.2 power-resource race. I can
provide an ACPI table dump if that would help.

Thanks,
Johan
