Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798196033;
	b=OOlTlMbzR8RCsxCYAnPE4VpqIRaHEnWSusyVtUHvwW7etRbVqEyHqKt6dHyu0YRH66Hl
	 +Un98CSMiPZmL4Q9xIDbp/zKxU3fQ1iYYO5pzodg1Im5oNzUqaWr1AyaslXESJqFycWdv
	 vWhWiov3CKmDI6X+rf/rVxy/Mt91V5e5HLiTLH11hBrGFxBSaJ38o7wTDZ8S7TTqsOKE/
	 lw3RyyHZgByF24wR68/mRkqF92p34byM5xBX0OYSRZ3eKxSTGE385k0dlmMkoMwh0+HHJ
	 en+iX0DU7p1oHGOBJepdSOAZwqt6/pS+LUm17+ljqKEEJI0EduG6ethXt2s516qM3fg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=28c4KoaGBA00t6pjjIGjSBzFMVqLsSrhB4mwrmayqIQ=;
	b=z6p4fSdMfPyA7ybQoLswNknDiR0WnjRm3SThRVzt/QZcAB4ZHe/2D88WhtJmPC3Zuuwa
	 oE7v6Jk5RcK/aWxkKeEhSeTQEnRn4Otd8L9weTN1b+JPgr6qqfZsNhwQj5mshgqymFB/k
	 ZoViy2mW9342hglEYJE1EnhqUUFeoI+XdtmNAGSKN4ga+6IwHKaSBXSPR4meXZME/mCwq
	 oyjm5OuNlw76rh6RgLpdEsa0RbEjDuJs/Zbe35kFhkgVnvqFzS5TSprQT5CK/a19l0cjz
	 rgTtDdkmhl2H2eN4cfZbjX9g7w6yOefWO3WFk6/q4okO4agT1XiD5i2ly2xzvbg/1tg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPL4cX7V;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24DA1606A31F
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 10:53:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24DA1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPL4cX7V
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b8f0a24ec2so34183117b3.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 02:53:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798196032; cv=none;
        d=google.com; s=arc-20260327;
        b=dy+gbx9AhgPP30peUJO3N1Aa39YKPTH7XQb83w+Gm18UZ19OPGrufR929X9IN6BngS
         G5sbOhGYJ2EzGLRIja53H5/ByrrnwoZ7MUJ2o34AyKmIMptZ2p0zGeUwZCnMsQQdITtM
         JnjMYB5GqqxbPbLBO0nM8ldSuHe9FkxyKeviC97XwRyhK5zG5I6mX01KyKon5aMjAc6b
         DLKhM/azLvdkPT9htuUXUORt0oXXIybZVtayDBlGhzqgN8DFnIWlhrptrZQgZ1EC+WUI
         o49H0Wm8fqHn0FfKD9NnCccIslHri9wK7USi0DZrIwymsgy5PK0kI6TLitAqZhyqVSEV
         x26w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=28c4KoaGBA00t6pjjIGjSBzFMVqLsSrhB4mwrmayqIQ=;
        fh=UXsfh+utw5E9+CqBrVBrdS3W4S5Q9r+bht3OcTqj7LE=;
        b=n3fVhyLayNcEr8zBqjaHN950zDvp+x6aLlC9MZVjxj1ThGcfnRmxYw8d1KqB/zPoCg
         ulFx6ezBnpj4o23gzOTYBY2+tLOkK9tLK/y+Pv6I/akoCWDi+WTZnPymANx7hsyAjVrr
         ET6bMpKcyaSc6DbpVpnXFRBzJVn+fTc05sGvrLcDZcl1A6e5z3NWflACFxLm2aWGtUbU
         UgPaGzJfNZAkSir7b1nA4QDEu8fC2VKDTLANXeQSNKMZqrJ0wGCCrNW1u30mguPgoT1r
         MsH9JTvrRrtzY14Dn71QBrsjBSyTG0u0K3i6uKZjkKdeQ0RGMquA2i7MaD/dsphOS8i/
         eNyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798196032; x=1798800832; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=28c4KoaGBA00t6pjjIGjSBzFMVqLsSrhB4mwrmayqIQ=;
        b=zPL4cX7VIz0uz8lQC3We6pG4K8xzb1Y9VQL6mImebJLXqZht9ka7CPauT6MhzQQVLz
         X00htKsw5a/9oShG5v/HnkroYm0xrYmbYmCvHz2GrnKtnns1j7vLplq81ZnaKu7/yrky
         xuFK768WKqQEwQteRSW9yBcO6TMprJe9QOGjN3kKDoQUMhi478gteb5ndQd92uCA1/hc
         iNa5Jh5k7AGUrt5NHscRDuGa34a6+DVxJ9o50grRToCj6jm6bvQiyrN8ikB6Ht8QR3b4
         Pig4EdKa9tvPnpGK5n0NtHri5Zt5/uaumTRX3hqE8cA/wcaQfxfOlDT2ENin5MppEkhI
         IBrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798196032; x=1798800832;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=28c4KoaGBA00t6pjjIGjSBzFMVqLsSrhB4mwrmayqIQ=;
        b=K8qlI7zrB8vAGQzlCNBDwweEwzwstgIakuRxv3l/Pa/3kfXfvQPwNVJRGrCWTUZ10c
         0njp4ExnzkLnxv0t4+WBWVQm/vLv/sMTtiwUKb4tuHhDS0HIHH7eEnipzhj3vHOuAUCw
         ZQNWv9fQfQgn9PAoT/w5N3A4VRnETfcFrryQpxMAOSw5OIGYrjDAKMklCjPpgxVzBibc
         XcWFSMCv18JXZuQ75HhYw027pPescSPFRYAVXCPako8oyw7lWbDxxaluWwf88vlLzEwi
         BGaxyKYyqqOqDGTMseQ7IFwiYTTrsqZ3YSdKmF7+FDHsBjRQEUzgIcaKQ6faSdbAklOq
         EbsQ==
X-Forwarded-Encrypted: i=1; AL+hErFitHm7SIH8ukK68pDoib60ElxiXWHeCkNswHpREhGyIoCw8uS+B5oph1sWHb86eglVEeolc57jhwXzWIg=@vger.kernel.org
X-Gm-Message-State: AB4q+uEKIbfkIl8dfPbtGfFmGwdvIR2qY40Q5oVve2HqIL1kzTzLnFHE
	oaqszM4+drMQVK+Eeye/G5f9NIOBnZT8bzAlzenJzs7RH0bzjjYkqzWA8VmRLlayL/LZ8vc6yo4
	H5fiHXh0kC+1ld0vIlXBW2puodweTsQM=
X-Gm-Gg: AZFdTZf7w+XzyUQAGO0NwZSDcRsI6wsIEPosfV5Zqa47x3XR7JTlSHUM6WHjgDjkeT+
	zeAgxFZIzwftAR4PXSFesbOrHKCbMuFVxZlCXtPuLc5KIHvUhopwIGjI5hqtLGtEJJ96n5DAbL2
	S0ONuykjVN0AmMYZBpL11yMTgqJC4ka1ow69zk3sPresWuessiuN8TPYdfUIBdXwX52G1i8dybB
	WAW9RhRmsUWfPrqxa6Z/gB8GMyBHPwT447iHXFK0jqmVazQ02n/CrbvoM6t4gMz0Qd5F7ucj7Ez
	NwyfyQPdSNcPyWsmvEcmD+1l/8vBXlcG955DjhStvpG1Gb3IqnB7qVkqVpZo11gKNcYGhpTyo7k
	w+63R5SF44jjCyFgDZvYeZlpQNfBq0KDvTehO4+WF/BS+q88fSFCgLaoOdzc+
X-Received: by 2002:a05:690e:130d:b0:682:2f98:ebd8 with SMTP id
 956f58d0204a3-6822f98f248mr1077927d50.18.1798196032136; Fri, 25 Dec 2026
 02:53:52 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com> <067fff96-63b5-4d70-bb57-a721281bc645@gmail.com>
In-Reply-To: <067fff96-63b5-4d70-bb57-a721281bc645@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Fri, 25 Dec 2026 19:53:41 +0900
X-Gm-Features: Aa3M54p-G4JlzWoCs5wwGWn7X_eFEmGhXAr0sLnWovt0jP56LGe8cogjOIA6rsw
Message-ID: <CAKbEznuM0kyM_f8q9zArxZGY2FOyt7O+oqwCecFB=gFDAMrR_w@mail.gmail.com>
Subject: Re: [PATCH 0/7] drm/imagination: Fix and consolidate the VM bind paths
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Brendan.King@imgtec.com, airlied@gmail.com, alessio.belle@imgtec.com, 
	arpe1618@gmail.com, christian.koenig@amd.com, donald.robson@imgtec.com, 
	dri-devel@lists.freedesktop.org, imagination@lists.freedesktop.org, 
	linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org, 
	linux-media@vger.kernel.org, luigi.santivetti@imgtec.com, 
	maarten.lankhorst@linux.intel.com, mripard@kernel.org, 
	opensource@mtcoster.net, phasta@kernel.org, sarah.walker@imgtec.com, 
	sashiko-bot@kernel.org, simona@ffwll.ch, sumits@kernel.org, 
	tzimmermann@suse.de
Content-Type: text/plain; charset="UTF-8"

Hi Ryan,
Thanks for testing.

> One small thing, VM_UNMAP on a range with no mapping went from about
> 27 us to 81 us here. That's a debug kernel and one run, so take it as a
> hint only, but it matches Sashiko's note about the flush on -ENOENT.

Yes, I see two reasons for the slowdown.

One is the unnecessary flush that Sashiko noted: v1 flushes even when
the unmap removed nothing. I'll fix it in v2 to flush only when needed.

The other is allocation. Previously, an unmap with no mapping returned
early, before allocating anything. Now everything is allocated up front,
since run_job() of the upcoming async VM_BIND cannot allocate.

This is an intentional trade-off. Only an unmap that fails anyway pays
extra, so normal use is not affected.


-- 
Thanks,
Gyeyoung
