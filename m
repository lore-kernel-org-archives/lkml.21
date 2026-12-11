Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.127.231.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796959891;
	b=nuw9IS87hvcFws+D/ezhWWMpOUyVBRlHaA4r9WZ4Ie6dQ5/d7liVQfAbvq5/awG7H1hb
	 T7qQEMIkEGPHeObZkUg2zJuzhomfOm7z6CIn6y0cc/Qy8LvAfZEN5j3F2Duu+pIYfnukJ
	 zZUuBtLjRPGA/bPXXT0OuCYKfRYGlGq1Z4O4aBenwLO8ld9R33IVjfbwQzzCQ6UT6h+UX
	 Ecqy0al4YtI3JOn5z5ekjxRRIyf/cSojh/63KFAUdS8xOvbgs0w5jvRL6EyDaety6bMKP
	 gK099SuEKx4CjXcNUnRfkSF4SMUUX2Twgr2nGctbvfEm0fZKA2CZtekBG4Ep8TYqcFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796959891;
	h=DMARC-Filter:DKIM-Signature:To:From:Subject:Message-Id:
	 X-Original-From:Date:Content-Transfer-Encoding:In-Reply-To:User-Agent:
	 References:Reply-To:Cc:Mime-Version:X-Lms-Return-Path:Received:
	 Content-Type;
	bh=g92mPOZbljdyJv9tQUAiYjCm0IY/CZ95QZ0Wl0kqUJ0=;
	b=E8l3h4YRbBaDwOVHyHAl4Yv2YjGUisTcmI25eCqK3KayH7FBypvpbsEwlRB2jvqHBqpg
	 dSLM6+uZ1H89Yno9zjsDUMT0cOKO5l8huDzIPsWSQp5U7UDv2hZ9x3vIltkQqZIXXsa+K
	 pE5lq94w7NTamjNp9ToBVUJ6xhU9pvMFIUPm+yYYy2rX9JWCzfN495ZFO7RDx5kL5E0gp
	 n27XmEmHJlwPM3RATs0EO96V6jSVoHXuQ0ZB23ciggTF+6RvvJdIhlfCTaa+xu0BBWbke
	 S3QsP20CRoYOgRxJs9/FtbzIhUzfSSH+/7Ba0d6eEXHqCYFugW4X5xkRnc0jbBJ2d/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fygo.io;
	spf=pass smtp.mailfrom=fygo.io;
	dkim=pass header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b="x/0lAir8";
	arc=none smtp.remote-ip=209.127.231.46
Received: from va-2-46.ptr.blmpb.com (va-2-46.ptr.blmpb.com [209.127.231.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 875E6606A31D
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 03:31:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 875E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=fygo.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fygo.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fygo.io header.i=@fygo.io header.a=rsa-sha256 header.s=lark2612080907 header.b=x/0lAir8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 s=lark2612080907; d=fygo.io; t=1796959879; h=from:subject:
 mime-version:from:date:message-id:subject:to:cc:reply-to:content-type:
 mime-version:in-reply-to:message-id;
 bh=g92mPOZbljdyJv9tQUAiYjCm0IY/CZ95QZ0Wl0kqUJ0=;
 b=x/0lAir817gJZFoLqiS99ggZ54TwqK7eBgsK79kFLifHLHoK0SjyTdJWt0tz+pXih1U5mx
 ilgsl/0HnEmkVRh3TxlpYwZMnZDA2+tKxDcmp+oAbyUg5d8u3CB8Zly28myXPrMT8c8fhA
 bqS7Lc85dmF3mAPkxmWaGAYSLEORSd0VgAxumybeXFoRRkX4LUZv9yHZ1TIUwBo+oQp+Wk
 o89fGMjqKhYURKH23CN5m/HKH8hm/ZQWJvRCgChdyr+3PPtdyUwjqhmt7VF4dwRJ1iP31h
 c9+pJUVG86Zt/B80nHIC3tfOXOU1G1o/hfWmXB/1M980IWALKzoeaqJU1r74Zw==
To: "Miroslav Cimerman" <mc@raidlab.org>, "Song Liu" <song@kernel.org>, 
	"yu kuai" <yukuai@fygo.io>
From: "yu kuai" <yukuai@fygo.io>
Subject: Re: [PATCH] md: don't update curr_resync_completed when curr_resync is ACTIVE
Message-Id: <b19b4973-b644-4c60-833d-250d4980731d@fygo.io>
X-Original-From: yu kuai <yukuai@fygo.io>
Date: Fri, 11 Dec 2026 11:31:14 +0800
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <20261204000339.1209921-1-mc@raidlab.org>
User-Agent: Mozilla Thunderbird
References: <20261204000339.1209921-1-mc@raidlab.org>
Reply-To: yukuai@fygo.io
Cc: "Li Nan" <magiclinan@didiglobal.com>, "Xiao Ni" <xiao@kernel.org>, 
	"Logan Gunthorpe" <logang@deltatee.com>, "Jens Axboe" <axboe@kernel.dk>, 
	<linux-raid@vger.kernel.org>, <linux-kernel@vger.kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Lms-Return-Path: <lba+26b1b6e86+dc9908+vger.kernel.org+yukuai@fygo.io>
Received: from [192.168.1.104] ([39.182.0.158]) by smtp.larksuite.com with ESMTPS; Fri, 11 Dec 2026 03:31:17 +0000
Content-Type: text/plain; charset=UTF-8

=E5=9C=A8 2026/12/4 8:03, Miroslav Cimerman =E5=86=99=E9=81=93:

> MD_RESYNC_ACTIVE (3) in curr_resync marks a sync that has started but
> has done nothing yet. If the sync is interrupted before the first
> ->sync_request() call, md_do_sync() takes this marker as a position
> and stores it in curr_resync_completed. md_update_sb() then saves 3 as
> recovery_offset of the new member, and the next recovery skips its
> sectors 0-2.
>
> Update curr_resync_completed only when curr_resync is above
> MD_RESYNC_ACTIVE.
>
> Found with FuzzyRAID, a fault injection tester for RAID.
>
> Fixes: eac58d08d493 ("md: Use enum for overloaded magic numbers used by m=
ddev->curr_resync")
> Cc:stable@vger.kernel.org # 7.0+
> Signed-off-by: Miroslav Cimerman<mc@raidlab.org>
> ---
> 7.0+ because cc0dab317acb made the bug reachable by removing the
> MD_RECOVERY_INTR check.
>
> Arrays that already saved 3 as recovery_offset are not repaired by this
> patch.
>
> Tested on md-7.5 with RAID1 on null_blk members, the recovery
> interrupted by writing "frozen" to sync_action or by a member failure:
> stale sectors 0-2 (512 B blocks) or failing reads (4 KiB blocks) on
> stock, everything copied with the fix.
>
>   drivers/md/md.c | 2 +-
>   1 file changed, 1 insertion(+), 1 deletion(-)
Applied

--=20
Thanks,
Kuai
