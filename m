Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.67
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798138234;
	b=3Na6N8jMKfLR4Wi1txWi5jvxSBGlRai1KvGr9mpkBeB02HaByy6zrDWRFNFd3tNJYODt
	 mpuRrQiNRoZrdBrp9pMie25g024RJ0og7hHQdShWwJqORxVRFg0NnOY+EIKE9kOwmtqtb
	 0/51zsoQkJEdlWoLLySeIL/DD8k14uCP/bkIUOhYU48/iWv7GUD1FkYZr+WFhDyqgOKf5
	 UVuECnQ/Mfgia7tBG3ZH2tOyXT/56/ezJHNp1x3yYTKs8FYhk52alWIMslOciliJVsUaK
	 G0+uy/cBT81jWcbg5sVJIb5UXn1EVMc5+zzb+smermGxzZQ1b2TSAZfNoZ0Ws21T3Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798138234;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:To:Cc:References:Subject:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=1OZtuHeEiB1iSObQmR5HbbRykivy//IDAcX/4BhLEH0=;
	b=2o9OXOvIT8jyCM5OVtxyzMQZnMS4qxv3m42a/1qBORXo0iUF7IAgA5Lhtwn1Zk3XL09d
	 KJuFwcHJgVjO9exZBmXbkQMjK+0p3ub1nJt1XJlQZek/Qpb/uBOro1YjtD0nyR/VTWYPj
	 1uM2akJ0LxdlqZJyCeDKdueUFWK4FeQf2xCULOrZZ810DRqavddmJYn7SbvLBzTliWTX/
	 e19DDMl35NTTvNj5RSMTjbFJslm6ed/iyrfM3cSszzCdVxDUzsqfh3HkbbnhqNKqGuRww
	 7tklSVJT9C1p/5l7aPk7+se3sxvIOgk263a8y/oyT0ihXVfCr4mqFjbtc34udiXt1cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGV3hLSR;
	arc=none smtp.remote-ip=209.85.160.67
Received: from mail-oa1-f67.google.com (mail-oa1-f67.google.com [209.85.160.67])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5936606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 18:50:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5936606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fGV3hLSR
Received: by mail-oa1-f67.google.com with SMTP id 586e51a60fabf-51ac98da823so2474929fac.0
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 10:50:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798138232; x=1798743032; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1OZtuHeEiB1iSObQmR5HbbRykivy//IDAcX/4BhLEH0=;
        b=fGV3hLSRmXO9CzfvmIsSL5F/feJPV3ZUDOg3r1Ad7Dy0urSZzDYFO1bcP+GCdXCFce
         r34Eh8+v+p0w9/6eGW3pzD1w3/YN2hdbci91NDpCh6b3J16ELEAH8/+ykET0t4whO9Wz
         qx8o6Ei+BHavbXZEoHsSbccIje8nTUUh8VZjKpk/sqI/IiNVCYWwQh0AadJM7BDpZhnk
         ts+GpU6HRhXjaemTbsck0fIcKsOeY/zYR5L8LMxdI8ku2wCyHNUZZYCXuyrK3HtUrQE0
         8Bo/G/Ar5s9UyjbEDubyCtYFrSryst5i58ulrBNRFSliOr4RgvyqXfDfU5DoGTZ8vbNq
         W68Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798138232; x=1798743032;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:subject:references:cc:to:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1OZtuHeEiB1iSObQmR5HbbRykivy//IDAcX/4BhLEH0=;
        b=tlU1gmB5tB2uZ5q5hDPYJKgRq+QCN6CrKW0lLS8b34/gFPYVp6Fy0NHv/sA4rbXHkr
         i0ZDPITGXfueCxNByz/swVjQU6lHWpJ0wKJdPmSla0Yz99wJifmIHeF0jRuJUO/+fVDP
         VWuLtwdbfQM7enFLkO2s3AQOlRgN+jksq28KnqMzs4dn/CQb9Fkn+5QgTRkH7g7j0NrD
         r0euEgLGCCHOsLx/ojFF/iHnbeNoQKM7o2ZFN0BU2Hu1MAVKJiE6hw7GJmOl51PZUDFI
         +4dsoOIUK8Yn5o1zuFtw050wCVbFTfjpu7m8WpXS+C7HiyBRr4iabRIhI7CoE2/FsSxi
         laVg==
X-Forwarded-Encrypted: i=1; AL+hErHAeL7hs2TykhmfJ897U2hZKu+/+4kFdI1RI1TmTW+3IDHMZvtfnTBrR9Vb9WLSzdWZXVwa+T+xwnT5jsM=@vger.kernel.org
X-Gm-Message-State: AB4q+uF4QRrxQHa/Vthr6S0wGUBfPBJxaQMYzMLeW2s4F6k4hJUX1pmx
	plG6RYxcdPIbpNqfVdRDzgSmq07oZ3z4zI3tma4WMg4q8xu0MqjGrQ7j
X-Gm-Gg: AZFdTZe26FNPV4DH9BPI7DRBgl2ML+6WV975GFbkfhM8AKvPMqWpSbzy7ef1U1dnIL8
	FsJB6JrhuOYidObQytEhZFURRUYJZqOy73y/JhsK7e2RgoWoGAbe6bnRplZNMx92wA7L590Wj6v
	VBRyTTt91qBaWpXOuqlUdSD+qroBqrls1AeYjH+UwKk59ZmaLSYyqnFjXZmW2N2Xdf9Csjc8lbg
	UGTKPRGBnq9AiWrQ6qwWDaGNtkiUEaWFPGIvsGlAgOuf8vHHuUCkdtwwk+92S9nmAbLY8BgJwX8
	5T+MPAZJkCViLMNPVCyX5MvQAuqWE90qedjKZ5kGhZZddQQgdooSfifMXy4cjuCISLDtmpJ73ij
	42chqxF30kcd9NxxW5+nLWBgZ9Upg7hx2adGg6RbFlxyHQBcrh8dTrq1qBMy4WJjqxiSBJ0iYJ/
	EXDQIi+DO8tmaxj/LwCuTmU0ylb9+fcXE22gHejFMUej67XwXLsC2WYGzYqbGncSswyQo4Xws65
	RdP3uUWtjJSpfFQg5a9xh77dJniku/z6ptCDnhiDvGHGNqjl+X9L/xyUwyY6SczBoJTYgi4PR4w
	2fv1QOTo8BWZDMEZysSU95uol3VRLwjsGxhygo6W+U/Ms6rjl5MIwjZdqXxfd9EUpZnd6dppk2F
	N9A==
X-Received: by 2002:a05:6871:b2c:b0:514:9348:5343 with SMTP id 586e51a60fabf-519824a21c3mr6642193fac.27.1798138232559;
        Thu, 24 Dec 2026 10:50:32 -0800 (PST)
Received: from [192.168.0.98] ([50.26.120.197])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-5220f0d9bc2sm4056818fac.8.2026.12.24.10.50.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 10:50:31 -0800 (PST)
Message-ID: <067fff96-63b5-4d70-bb57-a721281bc645@gmail.com>
Date: Thu, 24 Dec 2026 12:50:28 -0600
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
To: gye976@gmail.com
Cc: Brendan.King@imgtec.com, airlied@gmail.com, alessio.belle@imgtec.com,
 arpe1618@gmail.com, christian.koenig@amd.com, donald.robson@imgtec.com,
 dri-devel@lists.freedesktop.org, imagination@lists.freedesktop.org,
 linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, luigi.santivetti@imgtec.com,
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 opensource@mtcoster.net, phasta@kernel.org, sarah.walker@imgtec.com,
 sashiko-bot@kernel.org, simona@ffwll.ch, sumits@kernel.org,
 tzimmermann@suse.de
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
Subject: Re: [PATCH 0/7] drm/imagination: Fix and consolidate the VM bind
 paths
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Hi Gyeyoung,
On Sat, Dec 19, 2026 at 04:36:05PM +0900, Gyeyoung Baek wrote:
 > This series moves allocation to the front and release to the end,
 > leaving only the application itself in the apply stage:

I tested this on a GX6250 (MT8173, Amazon Fire HD 10 2017, META
firmware), with drm-misc-next merged into v7.4-rc7 plus board patches,
and KASAN and lockdep on. I could reproduce the bugs without the
series, and they are all gone with it.

- With a kprobe on the GEM free and on pvr_mmu_flush_exec(), unmapping
   the last user of a BO frees it before the flush, 20 times out of 20.
   Mapping over it frees it with no flush in that call at all. With the
   series the flush comes first every time.
- With failslab on, destroying a VM that has mappings never returns.
   With the series it returns in a few ms, with no warning.
- A map that replaces the last user of a BO gives a "possible recursive
   locking" lockdep report on the reservation lock, because the BO is
   freed under drm_gpuvm_exec_lock(). It is gone with the series.

Four processes doing random overlapping maps and unmaps next to a GL
client, and a KDE Plasma Mobile desktop, ran without any report.

One small thing, VM_UNMAP on a range with no mapping went from about
27 us to 81 us here. That's a debug kernel and one run, so take it as a
hint only, but it matches Sashiko's note about the flush on -ENOENT.

Killing a GL client while it renders still causes GPU resets, with and
without the series. That is a separate bug, and this patch fixes it on
top of yours (no resets in 10 kills):
https://lore.kernel.org/r/20261218-rbrue-sheldon-upstreaming-pvr-close-drain-v1-1-f4f3afa696de@gmail.com

Tested-by: Ryan Brue <ryanbrue.dev@gmail.com> # amazon-suez

I tested this with the help of an LLM.
