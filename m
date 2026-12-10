Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796888276;
	b=k1Tn6hBVr7z6P3vUqr3MPMcti5Xz1TcqaISFwIfLanN3z6x2qAI/0bRMi5CNmayVq75C
	 LOph5JpOmvvslbfr0r6/hAr26oh1RiP8s84fYWYk95p4Ax+bNXhzOcxe9kLfOZt5k9lyI
	 1OOLndzY2XCnjOAFeGe+CykXsqnBtqMpxeOnStgi0NWAVh41qniCEI9yhD1xH6+MKdkf2
	 wPG1H1zQWxEWyLtQvCUnxdQXbqbP8q+zyKLlxqDQVcEVcOwqAtoI0+sczJzjd9B20aPZo
	 qX5Tcb94wn818s2xstwvx0JWOYIv17Q8jdQHer5ZpScruxnOMYz0GLeUNybAwzh4NiQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796888276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=q7n/o5X/aTUnfMxfOWMXr+o1NJAUyk445Snn1p69kao=;
	b=5CmHzJC3ucPt3PzYqpXrwTlI7NKM6SLfPI5sjuTDz172g1EPVTA4BTlsqYtZofovwRYd
	 LEgZTyAOiLOP7XLCmYNAADuprHwlWdC4r8O3svgtTcN29zbUuK5OrAjEpWvgNCPN+8okm
	 2qAQVOmo1a32eQZ3eFzjOsHVnOkZPGEDxuygNj9QFZLeOy5xXXq4wMSUoOiHpFzp+MzOx
	 IStXLBGF76cgOrtDL5ZXsZNczWCzjiaqpKshSKGHltbbjHbLbERZRUFec5HwMSZj01Fwy
	 pPBPLxffUCNpFgRtYBtmajPhHfiVeCDWqMYDpM8YOXun2AcX8dlisPZh6F2VKFw0f/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=VOQ0Eqvs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D7B606A31D
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 07:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D7B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=VOQ0Eqvs
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c5552e47aaaso46620566b.0
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 23:37:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796888274; cv=none;
        d=google.com; s=arc-20260327;
        b=Iy/7WUsvJH4zM/Yyr5lQ90YottR2y57UwCvyzCrXbZusqXxJKqUdmbHPIyFsSVa7mP
         8cRm1ITYISR0Y5A0eLoN8Su5IvTPCqHsuq5aFjlK+1VS2bJHt8WjdjcARGyUrfKS1cz6
         xYLzmWbxixD5HCEdNNRE2/WOVe7r28HQDho7lmRuN5kg87PXKtHc7JIwHw36ZQi9rKVU
         zZ4CKWJ6M+0Qq1GMFQSndo9qHsgPdhQyCnx2AV/80S1I+EQ5o+mqF15Y1mLe3QC7syiq
         44cTgsyHoP0WTe1e5PMVoOKXNoMDLF8fJAkVH3PZcq7mhIu7Ri4roUM218M+V9b3KtuT
         yNfA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=q7n/o5X/aTUnfMxfOWMXr+o1NJAUyk445Snn1p69kao=;
        fh=hNLgNGHJjAGvwPXknAW4bNnKSd2BFkVgKs9phjw2Bkg=;
        b=cPIhnQHE2w0JdRnBBnSXisa3+/aUTNvc8V0biBCUdIUCuRRn2E8aH64ujPQK6h8tBX
         uAcTqu0g/6oe71ZqvhQ9i3Mxfa/tNZeFkzo6TIL/wKJKMMs30e8Xrg9khYGxmQrFrp2H
         TBiOscTlUitG4e8oiMiCGQVHksQ1JtLGcmRnzKRTtjbTevUObTVTSqrzkCFpGxl1KcJ2
         WytvJgP8g2V72i9KDGEJni0GIxrN4S06504cLHMyk0ib7BQFWq65OIVC1JWv6ExIyQLC
         5HXlwzokxV3xbU+vzR7ys0QG0SQQTS+VxKm9qw4N/RXq0VHOsvRMvyHNj/Y5b6yv9QwQ
         1wgw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796888274; x=1797493074; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q7n/o5X/aTUnfMxfOWMXr+o1NJAUyk445Snn1p69kao=;
        b=VOQ0Eqvsrmv1JE7O/c5Z6PA2MJEldmTVM1Oo+a3/45O9h17IlX+gl6hkEMO4bHjmBg
         yf95Rh45a9psIqdo8EcRNdVLlaYuqT1NFnY1aBeVIc0EEA/zdm34RwPYsmIVoMTh9PME
         LWRFopYSmbTZx14KJBogOGpjigSlfV8KdIb6OBtxvGWg7miZEdXpSQV9pCQphDZRleUO
         QivlA58aVQKKWY/Rbgvpocp/NYaMgl2x887VzGukIfSSqjqlRa59LCLu3Tz8kViN7rL+
         jGSsfBThXZcGC+a2fTJaqkKsGjbqk25qZjA+wiFo1w4popfJ7FHIMdND12Grk5OH/Kdq
         T22g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796888274; x=1797493074;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q7n/o5X/aTUnfMxfOWMXr+o1NJAUyk445Snn1p69kao=;
        b=gHeMKUCBdM0kNyxexdAiNDXTZ+RfQoQSGNB+ltbQJ1H25CZIrQgYsWuuOnWOhDPNqm
         l7WKHwXqXtsq4x9EeOdtMePsqd7ryY7YJIr9jjxgfUgLPgrdnRKAWS+JTxtXwLe6kO38
         jSQw3u2lw6skt0HCy31mXLoaofprjHrT3FqIxQzkJoiNyaTQnzUAkYr/Jku0AH9ItIih
         +O1/C8Vbp7J3nYJ0qmJVXFCz6qmA7cGhq/7yz/mlRGOjJhTH8SALm6+3a7j4fdtkzyir
         HY6dJv0e/vf+WtzEAD1ss5a9oDQZX+0yNCg+7rFaiRjPOoksIfvHSiku0E7dBSMYja2x
         EmSA==
X-Forwarded-Encrypted: i=1; AL+hErEY4bHChWUQQsQkVxeURhiufJ3xhkn7ZK5coyL7Jitlfozbx/yCCkGBthMkpMpwWkbfOIo82uUVEN1bTXM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHBXgct2IKWobcPY1HZ45hgom9eD+xgRBp8/KTxnmOYfzqySq/a
	Ty/TlqYn5UtY/ngfSuPDjO14lAwPlf6HtsRa9qBLUMTiSO+tSdPu8r55Tt06lzo2K06a2rHxo68
	0N1QcyGQ90kA9xqnAah/ii0C3sWStX6wEUdADA18Zhw==
X-Gm-Gg: AZFdTZeUGU9Rx1s7Lqcg7Uk6RCeXqQdgvwMsY7Bf4S4UkQHWGYN+PKmAAR27JKXJLMl
	ZdpDKojew0T5FzjywGgvnqXhe6hvaU7PBbmfD2BHlcLyCyrhUZ8ms/oYNMLCgrW5OPdP5dJknnE
	vdCBy0oYBF5+Ps20abH6Ybj0Md8FPEgfB+7V26YSP/8V/CoroFLQHrYc2vfkLBZITZEjncIaL04
	P1bMFLvkwn/zwlE+pNlv1D0bJs4mfLc/ExqsJly4Qy+i70XzeH/UABeQMVcCtARIf5xvx03WrZx
	gNgFjo9l5u76V5cupU9K7ubGWorxVM7m5r3ZLhktLroPtF0txRpb4TbQ5tNnlcuxLzZ0FSVnury
	uT2xe5cNOYrV/9bsr/z9JkfoqAV218Rqjdbtw4fRTI0FbzkZ44Pw4/MdH8bWeXrU8GPKSRNGOe+
	nzmmWBivp02geXofFg3icfYulzXxU=
X-Received: by 2002:a17:907:3f91:b0:c52:7db:cabb with SMTP id
 a640c23a62f3a-c5595a97985mr422695866b.1.1796888273659; Wed, 09 Dec 2026
 23:37:53 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205-ceph-mmap-no-overwrite-v2-0-c57e78bb1ad1@clyso.com> <20261209185928.2804456-1-amarkuze@redhat.com>
In-Reply-To: <20261209185928.2804456-1-amarkuze@redhat.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Thu, 10 Dec 2026 08:37:42 +0100
X-Gm-Features: Aa3M54oOEi1XGTDUS6N24xQQ-ad5gKg2erKIFBWYcMSv_TT_uAnuE8NX8v2qBG4
Message-ID: <CAOJNxRL6ScNUgc80305oy2KEhTMOys9YeaSBaWZaQ1dEn5sLUA@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] ceph: don't let a mapped write overwrite other
 clients' writes
To: Alex Markuze <amarkuze@redhat.com>
Cc: Ilya Dryomov <idryomov@gmail.com>, Viacheslav Dubeyko <slava@dubeyko.com>, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Alex,

Thanks for the careful review.  All four points are right, and I
reproduced each with three kernel mounts (B maps the file, C keeps it
open for writing, so it is in MIX) and fault injection where needed.
v3 fixes them:

1) A busy folio is waited for after the gathered ones are sent, and an
error that redirties folios (-ENOMEM) is returned from  ->writepages,
so a WB_SYNC_ALL writeback retries it.  Before,  fdatasync() returned
0 with pages still not on the OSDs.

2) dr->base is cleared for a lazy I/O range.  With init_on_alloc=0 a
lazy I/O pwrite() + fsync() oopsed on it.

3) The single-folio path drops a folio written back without Fc too.

4) A write fault that writes back an older snap context's folio faults
the current data in again.  I could not reach this path in a test, so
the fix follows the code.

I also fixed a few more:

- zeros of a punched hole or truncate are taken into the copy, so they
no longer go over C's later write;
- a page pinned by O_DIRECT during writeback no longer loses the DMA'd
bytes or goes out whole over C's;
- after a failed request only what is not out yet is resent;
- the copies are charged to the memory cgroup, and -ENOMEM in the
fault is VM_FAULT_OOM;
- kept folios are gathered across batches and objects, as v2's msync()
of a large mapping was about 20 times slower;
- new patch 1: writepages stops again at nr_to_write.

Thanks,
Xiubo

On Wed, 9 Dec 2026 at 19:59, Alex Markuze <amarkuze@redhat.com> wrote:
>
> Hi Xiubo,
>
> In patch 2, fdatasync() can return success with a tagged folio still
> dirty. If the merge batch stops at a busy folio, ceph_writepages_start()
> can release the remaining folios without revisiting them. An allocation
> failure has a similar effect: ceph_folio_write_done() redirties the
> folio, but ceph_merge_batch_flush() drops -ENOMEM. Please retry skipped
> folios for WB_SYNC_ALL and propagate allocation failures from both the
> batch and single-folio paths so writeback can retry or report an error.
>
> Please also set dr->base to NULL when ceph_folio_note_write() sets up a
> new lazy-I/O dirty range. That range has no saved folio, but writeback
> and cleanup both read the field.
>
> Without the cache or lazy-I/O cap, writing the changed bytes doesn't
> make the rest of the cached folio current. The merge path drops the
> clean folio; write_folio_nounlock() leaves it in the mapping. The
> single-folio fallback needs the same invalidation. When a write fault
> flushes an older snap context, refetch the folio before using it as the
> base for the next mapped write.
>
> Thanks,
> Alex
