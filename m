Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797655223;
	b=WeRIgTBKv5yaDEc9EmGeuQCBzqSotP+mgX2Pbsz8SEKokr2mouyLWmcYHJMi5HSwv+dY
	 zqRK7ojF6UNWGCxt6GNf8kp5cVlF63mHh2NncQQK4yHXb5GTf4Xt8mdv9EDPcVUB+OeRF
	 UybR1GRCn+luBqP4Jwq81PoQQJtYMROn4a2UWBKn4tG/4HAInh3hfVDqqaDZxEu/2GuNT
	 brbHSkBXfF66VUN/FVgkZEmL4E0SnyBPxASXIx0fOjyZ2S//KRskjS900yTnZnwxGpWl3
	 fqkpPUZCcD5hbBGMoLTjRL3xoVRd8/mCo5r6xJPF6AOLbZoBHPoOhKBt4vO9gB7zRBg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655223;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=oymN+BTVkeD4OBFEipH8H4hcz9QIiTCcZGZn/3+5veU=;
	b=OIOPVU9RUweu0LfAUr21bgqCyrOLoMPO62p1fPhyvwCAWwhr4v+C+HylETwrekqJ69Vp
	 9sEAUhejYKyhFQF+GQZelqOqfEFskYCv9ffB4DBkTPOqcFbifnDdHQgJT8J1HkVmVBgp5
	 7/l1UdqvSox3cq4+fDXd8k/xBixEEIZHmPvoFHZvW3QtvVA1EvOmqzIcOGboHVaMNKSwV
	 gCANHpiskhW3wHMPyj44/0iGLz0x+i0ZHDTVYyLVmwl3k7VMQSs4xUI6ixXorxxsXpZGR
	 RvNnRA3AK4ZM82Ek3rEUZ7zlOiCK+kvsSl7WQD8CYNyffFeDpZ4sZ35LwWwG8sknJSg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=fEhWBYLw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 704C8606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 04:40:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 704C8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=fEhWBYLw
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c56c646b924so170341066b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 20:40:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797655221; cv=none;
        d=google.com; s=arc-20260327;
        b=F13/jp3FLVoJYhLqc15rD3cZ/AXkB4WJxOzvniz/Q0rAy7tct94ubdnLVhlrcJnFCQ
         UMpmXDo8fEPensrs4tg4r2F8uE7Mx8nd9lXKhxZ1pTyqOFGGUMqpnBFogpl9hkl1szIe
         SzXnL0lMVN8NDCUsPZ63xTKQvyNftzsqixyGVb31ZZ2LRV9gqAyEXVlMwXEeVenuxaza
         MUugeBCefHj7PNujc7y6xHRV7+gtdrbwS18bY/11qghzV5TMwYy8hQiOQqUknIP/U+RL
         mHNSvUByuaMDy5D2cTSWhrAM6PsImQSPNfb0/CtJuvavsTkh1K6P0yFKudPKXmrvF2L/
         O6PA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oymN+BTVkeD4OBFEipH8H4hcz9QIiTCcZGZn/3+5veU=;
        fh=n3WAZSzEhzIaHoWJVzCGZbJ2RNOsno0V9G5T225ETV4=;
        b=bOB/d7M+TpmOff2/tsJt4frfk3QB9STUwNdHX3ofayZhtYhqG8xU+LUbEz1iVYsKsd
         W85Krsicq8im6jy8pj+2V7GNKXuIEOuoJVT7Kc9dFxdW4LRwc1YYAypUjeahTVbH3rez
         4UY5zBSdfiQliruszzFk+tooUayac9FjKGm9tJ8BIa3ggi9fO9uRLvoOyb+Zf6OAhUx0
         ECYFs/HwRyAmExNyLyQE5Sewduad+z348At5gkXQ7ZhBkaz3nFwSCsYsJJpXrBa8UBqK
         oop7o3Qu2nMcjtgy+jQBrrNCNBTdaWIDHIcw/QXbAOaBvl63Ua+c3NnGw2wdlIEwBkIG
         RzAQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1797655221; x=1798260021; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oymN+BTVkeD4OBFEipH8H4hcz9QIiTCcZGZn/3+5veU=;
        b=fEhWBYLwqZrGr00QlcPxwxVNGHtllUI35PNcBZryMxudQH/O8T8IhJMYA15uLx+jq7
         r/hQvqkDrtr2kd1RC/fYxbWApffA3L76PbYxI+ZQkLweKRofoU9cp2qcuS+ivyESCBM/
         eUK3MYJT2KQ9IfVoqh9b99BacMvsIXehtR6fGjmQ4amfJZCR8jEB71VswOxO0nyn9CKa
         /r9InutAOEU7VfebYJ++48PcgnVl2dBbtRjujDRGm4Se/ch8O3M5tb6I4j+E9XV2jiAz
         TPADtjSE2ouQXsaIzeJxJlvk5m9kEImnCDIv4bEKw23K9n/dzoy9tBB42incBH54yykQ
         jUPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655221; x=1798260021;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oymN+BTVkeD4OBFEipH8H4hcz9QIiTCcZGZn/3+5veU=;
        b=SgJto2gxklRPGtiTGZgZZwdd9ZpxDnLbU34zWGWvS83xIrYmxQLc5q36Qq+cYdXwnh
         jb2tQ98jcRkP/W1rQBibl+8dcjaGBr9FpuAuZHhb5XqjgmxSIXGblFBnCEWQ+QnkeW6s
         HO6Q0WIf7Vu9/2D7HqzxUjQmM0uUC5tvCS/jopH3yURa25WdDTUIBO6mQRqyqW3qByRH
         wbxIKUJJTal59QZac1Hm3/x36WBE4u7iEJNuEQXHA7N0FppbS3gsODANy1Y03PIUg3FT
         ej9ZkLMzq60DZGbhiACEnQMBuwn26yE4NzcWeCTWwmyepVBE05fWx9XAB15JHxDoH1mz
         UjLw==
X-Forwarded-Encrypted: i=1; AL+hErFc6k3cCSDp8UvTnT+GqxD/dPiguSloxKixR6VOf41aQxXki27u0RYOJimQtMMszYMDZVZRGY5Zme2Jxfc=@vger.kernel.org
X-Gm-Message-State: AB4q+uH8zsvcUpvriH3CK5mqIGqEEK30R84iOxjBLL8EcLwhOEy1XUzi
	yDG0lsArSWR8tDGxyMWaqJnYxaLNqJMaBM2AXnwEcLJ3X62uOSdkQIiYRqN2W7a30qOTYNF0Hce
	16M5SV6wbSDgAQPFKapq02/TNhevDFKyQhLJ5B/vbxQ==
X-Gm-Gg: AZFdTZdjzxoXvXhr2rxHHPCx14pbpAasxp+rThgOJjFutpkH/QW0BYRBpjt492OkAXu
	KTSIjNbf8FnFHUFiqq5PBHn4/6rQt1ibOybjOPjxvDoGdm554xDaiRcRhjImRrRHWA/SqwA1/y9
	TNRKLcXPRknkiv0rSkQ/Ay7oReDQR2lZ8M5RSHJkKlhd0xBn18A1zsHC8mjoikI8XkG706kSYsZ
	AsxLDKbeoOhm9smC3tEu4AZlzP5iOhlnFOBPZX0csPW5IhfkmG8vwCAsBqtRdLJbKP3IroAYN4K
	jwZvBPNVYoBAL4/e4QXC15Gh/rnfe7WwvmjeMfw0CdBRhtg7v5gyTLzxmLgT0ikmmC+oLv5EL5J
	uYU/WTxdmt095RmFvsviO0We3PoK4QLLSYSnaBU4hwwa8Oze69dV9KqapLSEPaB2ZSXO9+QU/uB
	QxizVpw1P/Ai6mNWMUZVI5AMI5YWwL6WeYO+ymMxyDse2mA/8e3lghZ4R3TQFjBvJW17mR5A==
X-Received: by 2002:a17:907:2d25:b0:c59:90be:188d with SMTP id
 a640c23a62f3a-c599c20d7a4mr22022066b.3.1797655220144; Fri, 18 Dec 2026
 20:40:20 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261209-libceph-ec-direct-reads-pool-migration-v1-0-855629aab191@uk.ibm.com>
 <47161558-3330-43fd-ba43-a41c57db507c@clyso.com> <MN0PR15MB53483E576C1D98EB6AC32CB3EC5C2@MN0PR15MB5348.namprd15.prod.outlook.com>
In-Reply-To: <MN0PR15MB53483E576C1D98EB6AC32CB3EC5C2@MN0PR15MB5348.namprd15.prod.outlook.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Sat, 19 Dec 2026 05:40:08 +0100
X-Gm-Features: Aa3M54rW5xMaWWyz1dTN4DxnhyISmCSxw-ATTj9Ljl4mHJvF9ZnWKBimFh4Hh5U
Message-ID: <CAOJNxRLgAnx0GjDf7aw4zAGqyyxdACiC1j6by26OWK3KmRcaTg@mail.gmail.com>
Subject: Re: [PATCH 00/25] libceph: EC direct reads, pool migration and EC
 pools over zones
To: Alexander Ainscow <AAINSCOW@uk.ibm.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Alex Markuze <amarkuze@redhat.com>, 
	Viacheslav Dubeyko <slava@dubeyko.com>, Jeff Layton <jlayton@kernel.org>, Kees Cook <kees@kernel.org>, 
	"Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	"ceph-devel@vger.kernel.org" <ceph-devel@vger.kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"linux-hardening@vger.kernel.org" <linux-hardening@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, 18 Dec 2026 at 12:24, Alexander Ainscow <AAINSCOW@uk.ibm.com> wrote=
:
>
> Hi Xiubo,
>
> Thank you for testing it so thoroughly, and for the fix to 21/25.
>
> I'll send v2 rebased onto testing, with your fix folded in and the two
> conflicts resolved. It will also drop the note that ceph PR 73794 is
> under review, as it has since been merged.
>
> May I add your Tested-by to the series?
>

Hi Alex,

Sure. While I will test it again with the V2.

Thanks
- Xiubo

> Alex
> ________________________________
> From: Xiubo Li <xiubo.li@clyso.com>
> Sent: 18 December 2026 02:02
> To: Alexander Ainscow <AAINSCOW@uk.ibm.com>; Ilya Dryomov <idryomov@gmail=
.com>; Alex Markuze <amarkuze@redhat.com>; Viacheslav Dubeyko <slava@dubeyk=
o.com>
> Cc: Jeff Layton <jlayton@kernel.org>; Kees Cook <kees@kernel.org>; Gustav=
o A. R. Silva <gustavoars@kernel.org>; ceph-devel@vger.kernel.org <ceph-dev=
el@vger.kernel.org>; linux-kernel@vger.kernel.org <linux-kernel@vger.kernel=
.org>; linux-hardening@vger.kernel.org <linux-hardening@vger.kernel.org>
> Subject: [EXTERNAL] Re: [PATCH 00/25] libceph: EC direct reads, pool migr=
ation and EC pools over zones
>
> Hi Alex,
>
> Thanks for the series.  I rebased it onto the current ceph-client
> testing branch (52117d176e39) and tested it against a vstart cluster
> built from ceph main (0689d850668, which has the pool migration
> series): 6 OSDs, EC 2+1 and 4+2 pools with ec_optimizations and
> split_reads, a replicated pool, CephFS and krbd, on a KASAN kernel.
> One problem, in 21/25 (split sparse reads all fail on current
> testing, with a fix), and two rebase conflicts, in 12/25 and 20/25: I
> replied to those patches.  What I tested, all on the series plus the
> change suggested in my reply to 21/25:
>
> - Data checks on CephFS (EC 2+1, EC 4+2, replicated; buffered,
>    O_DIRECT, 4K reads; read_from_replica=3Dbalance): no bad data; direct
>    and split reads both taken (442 direct, 432 split in one run).
> - krbd image with an EC 2+1 data pool (read_from_replica=3Dbalance):
>    fio crc32c verify and O_DIRECT reads of 4K to 4M; 20482 direct and
>    3641 split reads, the image reads the same with 1M O_DIRECT and 4K
>    buffered reads.
> - krbd on an EC 2+1 pool: 64K O_DIRECT readers against full-stripe
>    writers for 30s, 3251 reads, no torn read; split reads that saw a
>    version mismatch went to the primary.
> - Killing readers (SIGKILL) while their split sub-reads wait on a
>    stopped OSD: the cancel path of the split ran 20 times (one
>    sub-read cancelled, one already completed each time), the split was
>    released, no hung task, no KASAN report.
> - osd_request_timeout with a stopped OSD: reads fail with ETIMEDOUT,
>    later reads are fine.  umount -f while split sub-reads wait on a
>    stopped OSD: the readers get errors, no KASAN report.
> - OSDs killed and restarted under readers: 21011 split reads, 915
>    sub-reads got EAGAIN and their reads went to the primary, no bad
>    data.
> - 9/25: with one OSD down (noout) the 2+1 pool gets primary-first
>    pg_temps ([NONE,x,y] with the primary not on shard 0).  Writes and
>    reads of objects in those PGs work with the series; with
>    is_primaryfirst_pg_temp() made to return false, a write to such a PG
>    stays stuck until the OSD comes back (more than 10 minutes here).
> - Pool migration of a replicated rbd pool to an EC 2+1 pool with
>    ec_optimizations, with a krbd image mapped (read_from_replica=3Dbalanc=
e)
>    and a writer (write + read back) and a reader running through the
>    migration: 423 writes, 82609 reads, no bad data; 24 migration
>    redirects, each resent; the watch moved to the new pool, a resize
>    after the migration reached the mapping, and the whole image matches
>    the expected content afterwards.  A client without the series is
>    refused by the monitors while require_min_compat_client is vampire.
> - A client without the series (testing as is) still works against a
>    cluster with the stretch_zones osdmap flag and EC pools with
>    ec_optimizations and split_reads: the same CephFS and krbd data
>    checks pass.
> - rmmod of rbd/ceph/libceph after the runs: no KASAN report, no
>    "objects remaining" from the libceph slab caches.
>
> Thanks,
> Xiubo
> Unless otherwise stated above:
>
> IBM United Kingdom Limited
> Registered in England and Wales with number 741598
> Registered office: Building C, IBM Hursley Office, Hursley Park Road, Win=
chester, Hampshire SO21 2JN
