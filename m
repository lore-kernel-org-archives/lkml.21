Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796774307;
	b=VF4zMQ9EjBg5dypahtlI+RbJreo9w8JMerPYnaeiJt7VevETyedYsuaZO3Yj+wCbuZZX
	 0DPW0aTzOHHwCerqNvDPzGvcA3IMfhDXVqQLgWPOgIUhdT4+YoUfQziTki+5h0vaFKnKn
	 A2AX+m8BBkbuLVDV2TKpjHN5tD1dMg9+aJL07eTyGRABym/mowex2pqOewebA/+Q5alyk
	 +j2lnoPnW+Nh1PNtk7TiwdDuLorGHZWO0F4KVfalqf2F+80juXlUAfraR7YzB7/RoJrI3
	 oEp5WStXZyAaNHZZfahxBZzMyS7bZ5IpsJyaFe7/0SA2BKaEn5MEriMRwPgMUkbPEFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=qmHHOvomdMpmeqs+0wsAQ6CKAu8BpK/30mDxQu/ID34=;
	b=A3vZjJfun6xye1oxuCh/pyKSSGU4pI0afwvLoUF2nXUydCxrKH9Yxi24jwG20Jh99Jd5
	 GfDKW8Z7g9gYUALF1zJFX3jNFr498SYc+e61UXtc3eL6VQo7NG6HtiwC/15cFga0RilMg
	 guNuLc+QXZib9IUVjTE7ejTjau1fp9YdK1G/WGkiFf/faI9g4AR9b1htTly935OXdztpC
	 Wp6+27B/cIAkOE6ybK3lWT76lxb6Eim4kcj8UdlX0l1eFGjTH8NDbxaB1e5gNXR3h6uhe
	 Rq152ycmYyPcXoSG2W9u7DAxn2weYcbHeF/v25IVHtvKaGCQQUuOCPa+92UCNoF3UqQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b="nBC96Nm/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFCF1606A333
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 23:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFCF1606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=nBC96Nm/
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6bc0eb8c77dso173386a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 15:58:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796774305; cv=none;
        d=google.com; s=arc-20260327;
        b=HTjOgVRjCejxosOiuNLJ2BB92ukDmJp71nXHD76ia53MuF+OSblc/6f/+ogAzhKo8L
         hKTFsUC4R5WKuVAGGXaOP7FfgAynxK4JgAYzPIlwraTHJE9KrU2Y8cxaZPuJ41tWKtU+
         Tv8cfO5BHXhS9tHJ+U5ltxh91hc2KfkhCNCvSfnHFjdC91Ni4+fCCsJzVDianhCDadzv
         1RQBq4na/DIonDVEiBpc22PoO0/syBNX5d2OwxBs7MIywUQ7hQJQf147CdWvw9xI/h7i
         T3Yehj3TrIB6Iiv6Rg2Cdw/0btwBQvrG1JeoQ94vVLiHIDeq8VqtwMZhx/B6c18YvFjt
         w5CA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=qmHHOvomdMpmeqs+0wsAQ6CKAu8BpK/30mDxQu/ID34=;
        fh=da4UpSS6NLltsLB5jpR8V8jgyJzDXXlI3+DB3Ma6/dg=;
        b=l5M3WKPCLGoZIPqjGz1MBFzIqZW0/jM5vr/uyjB9i5/iDsZ+jQJ0c8K683b1k/ZmhQ
         nUGZZejXR08m08KKMBd84UvTibGCgS36BWfFS0LJz4qT+bvxgRWWRE9n3AQCRoBPw4W/
         Kqq66WtzVK7HG7jTxgBX336wsh9H39+N4Yd+zbmA70YNWNiMrAcPJTbEV9zgN6YaWn/6
         oweaLfXkDbn3Ql9XrGj3EMPQTZDKJLNjXhYAz2VYDLwySKaBjLOkQs/JDPzb2VV8cc8Q
         zdupp6UUmXfK6V8+ANV8Bx9GoNMStBLjGGN/WxWECxtV6PoVIKK2qXpIFwXrm8KoE0pn
         KvsQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796774305; x=1797379105; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qmHHOvomdMpmeqs+0wsAQ6CKAu8BpK/30mDxQu/ID34=;
        b=nBC96Nm/CV0WaqOCijV77Gqf3ClzQ1ciOOByyj2qQwWK8aHuUrk0i9924BI1JOphGC
         QhrYzZgpkWKv6FodgLZfd8ahWqp7PGa+8atrTmvMz+UqJa9X65F8aPuvNjQSPJQoyv+q
         ZyL8jpoQ85xPbgm9pjPagkUJ9Tkllqw5K/GxS1K9xnSkDNDZ2hcoaumg7fL4v6vWykRK
         9hIo1HgUAvkAjPLAMx+A6YU698kri1VVCZCld/5AwJFGZ7gkQMm0ufe42PssgxE1F0R6
         CRO9i+WpDwdJ8qy+XOPC+1qMvDCVGG4brJTMb84pBA0e5LFIi1uAOVuIGXn+lfut96VB
         DOVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774305; x=1797379105;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=qmHHOvomdMpmeqs+0wsAQ6CKAu8BpK/30mDxQu/ID34=;
        b=iqveUpkCiZ3SRVVvSHJO9wAwg11P5kQcpjH73Gq7Rwg5UT1Z01+vWWsKrf+097q7NY
         4QOoxpOzQu2QxeSSIRb2ytRo8atnnr5a+w6sMG6Zf9ZffjuYNBmgAekYiOREYjUMmzeL
         pouB7/nVlb+VcgbOm6+Wb8aAlu+iGd8rvI4AU4aN6BCgpyxzTQC3P9i5ni/cgOGObz6Z
         I3AtrWz2la7geI+w2Db+PQf8YJheRuL6H9Kp2pj7/uqYkTfHREmjnCWeB31WNvueVoTB
         4r2SX2Fj/NXRML+vTkih5XiVWpHF1RBjdOaEwP6rCc7vMJpqdU8BUNn/wUawgtu/1c8e
         DJXQ==
X-Forwarded-Encrypted: i=1; AL+hErHwOZR0DBr2yp4RJ5pHOpD1dHl6xKI26VS6rP9Q88V+Ujf/q2F+ioXw5Wmnm+ROZ/ZoK3+rnnM9qf7yIWQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEaD/BvcCRkrHTJEXjy+U1+vtTuZqiqBRzxBU3MCdy6cBaAOce
	drtMlhwGanrGNQodon2GGxmERfSyhYLiEgAd5/fN6t6Nc1dbrWxe7cPInO0gJoQLj7mYIUj+bmz
	5GcfEl1FdyDNerOggPy304456jZhjp+16D1IjSHhRLw==
X-Gm-Gg: AZFdTZe6ja54sC9+AZAAsDBDx+QAmcGe5CgEZWLF1BldOnjOxE/OG7rGwgmDsdM7nmV
	aaLNM7s+NneNrN7zoGTzgAks9cxBTIbVfWJifkJYNqeI70/C7jOLyy170bJLDkMcqqgvctJyswA
	w+jtAudpTcvvvwmWhkbVZJXgcv9DZiFcMrJe0KB31P2Jm0tEF3qOeGojlU30qjVZgV6UlmbB3Ch
	b7RMjTvA/2DRMO4BijfPBwv4xcIl3gTYzh9NEINttv7ajVfqWyrmFub4eV/yrDOhRhiJ2hPXTWg
	vPJ8rrXoIghpFB6WQFsNk327H7HoJnJ2S3UO1TLXlrT8ZKTwbOccqGjtmgivQusp4FwcEV+BCmN
	janYdhs2/5TmTjkbr//er88ZLuRnDZB3TFoWgPVjYfo/GcqXFrtdJJxnwUkSEF3TcZrsYSxl0hg
	5N2S8XKh0nWyoRK9+3MJWZsZdmi3I=
X-Received: by 2002:a05:6402:5518:b0:6b7:8591:4824 with SMTP id
 4fb4d7f45d1cf-6be65ff5e04mr425002a12.37.1796774305083; Tue, 08 Dec 2026
 15:58:25 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-b4-libceph-revoke-fixes-v1-0-9afe8acaf610@uk.ibm.com>
 <20261207-b4-libceph-revoke-fixes-v1-5-9afe8acaf610@uk.ibm.com>
 <20261208083615.2325217-1-zhuyiming@kuaishou.com> <MN0PR15MB534851D9ABFF2FFC3C48598BEC562@MN0PR15MB5348.namprd15.prod.outlook.com>
In-Reply-To: <MN0PR15MB534851D9ABFF2FFC3C48598BEC562@MN0PR15MB5348.namprd15.prod.outlook.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Wed, 9 Dec 2026 00:58:14 +0100
X-Gm-Features: Aa3M54rSFQdrl7IioLqxH_50Viof9Pl1vY8-ku27XE_Ywq20QpN3Ts_z9qF2Wd8
Message-ID: <CAOJNxRLo6xAtZB=p9GWiew298-dAnJr6+uQjk6UntwLd29PK4Q@mail.gmail.com>
Subject: Re: [PATCH 5/8] libceph: don't receive a reply that was revoked as it
 was handed over
To: Alexander Ainscow <AAINSCOW@uk.ibm.com>
Cc: zhuyiming <zhuyiming@kuaishou.com>, 
	"ademaria@cloudflare.com" <ademaria@cloudflare.com>, Alex Markuze <amarkuze@redhat.com>, 
	"carges@cloudflare.com" <carges@cloudflare.com>, 
	"ceph-devel@vger.kernel.org" <ceph-devel@vger.kernel.org>, "idryomov@gmail.com" <idryomov@gmail.com>, 
	"jlayton@kernel.org" <jlayton@kernel.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, "mchangir@redhat.com" <mchangir@redhat.com>, 
	"slava@dubeyko.com" <slava@dubeyko.com>, "stable@vger.kernel.org" <stable@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

On 12/7/26 23:59, Alex Ainscow wrote:
> Let get_reply() hand the reply over with ceph_msg_hand_over(), and have
> a revoke before the connection takes it up withdraw it.

Reproduced with your delay (1 ms between alloc_msg() and mutex_lock()
in ceph_con_in_msg_alloc()), ms_mode=crc, no sparseread, 512 KiB
O_DIRECT reads, a reader killed every 30 ms: the base hit a KASAN
slab-use-after-free in __ceph_msg_data_cursor_init(), a
wild-memory-access in _copy_to_iter(), a GPF and a panic within ~95 s.
With the series: none in 58553 (crc) and 54851 (legacy) reads.

But keeping the handover state on struct ceph_msg is racy when the
request is resent to another OSD inside that window, as zhuyiming
pointed out.  I reproduced it with the whole series applied (KASAN
slab-use-after-free in ceph_msg_data_next() on osd0's connection after
the request had been resent to osd1 and completed there).  Keeping the
state on the connection fixes it.

So I'll hold my tags on this one until v2.

Thanks,
- Xiubo
