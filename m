Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796977872;
	b=Or1CYMu5j3gY3pNvoshQJMAkcPTgSTVbC7pW26EvlNYkHfbmMQSlLn1/87Zj+XnMW/0o
	 i9cgah9Zpw9pYW7P8wVsCRawrg33kBxmyLtCBDYmLrBVSCO8MgEh6Q/XFur4AlAfvbx2R
	 Nbz5Lp+214Mgvf5sM++v2sfAeNYZlio055aZ4POFz/l+wcOdqlLjq7RpNed9qnwURfIjs
	 ihIMPwIGWGZ3v1VJMMP52EISuNJcEVme1rlRr72+gSXttrrSpi7xDK1iThs2TXVadxZYr
	 imEgpDYIZ1yku+okn251bVxofflqNgqx1EiQhf0IRQ1qT6UrGR3gqurGgLTEaCmsz+g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796977872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=4HyU/3ZKamV3xQoJcbILYdhVGYmCnw1iUG6AAytNOCc=;
	b=08isv1eQ1GIdstR9cJxHv2dQc/TZ6BUxbUYFvxG9GvtwzSmvkWjFC1p4tCRA6HZL7l/H
	 hkcRWmGqnnTHiD+qF1BNFuhyBBu1IBM5uJh2g0Bb6G8WWGV3BqdtHjLUQ4w9KJkyqQJIr
	 myGCEeFoyhUTv6hfaT/jGSbwcmR0bvEVgUYpuKaloWALJuTEMTRh4hfo9Ty5vOrzy6Nb2
	 7aAToCjLO9We8jXiGr8poHU7EviowJhKD+77KuJLmZ60ENPvNiidGmpcvUGE69+vwkT5s
	 hRUjnYeMgUW6YAnfF/iF/bSSUD7kaIfhXKXBNKtuIwhNQs5FopyUjmF32XUrexeuXOQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=clyso.com;
	spf=pass smtp.mailfrom=clyso.com;
	dkim=pass header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=RtCEYI2a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A003606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 08:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A003606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=clyso.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=clyso.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=clyso.com header.i=@clyso.com header.a=rsa-sha256 header.s=google header.b=RtCEYI2a
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5588e01920so64799266b.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:31:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796977870; cv=none;
        d=google.com; s=arc-20260327;
        b=UXclEMuLJyWnB/QojxLY+na4HGwTcre6PrBMv9Et2T8xh+qYtqwgzeBMCvFNWbvrjX
         O3fLRIfEEvRy1URE/HfiT7ieLxz2MatCyPLb4Jhc956ubUurl0IzJr4ANRz7A0NWJEny
         pIfCFo5ORwIYDceF5w+2ouStDGSayNnxnjbj67gWUgmarjPqD+uY6X+MgxxeDXywMfdk
         o3xe5/oblpID/tRs9RGQhgvZ6+jCoWFGzYgmTBvqs2r7yjnL2C0ocN11ZjPNfonWpxOv
         F/Koyq1U9BdB+CZt8SzBQz8wHcUOcoT8BYln29dtasHx0AKuo+pj9QucCRakfGAsyekh
         gzSg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=4HyU/3ZKamV3xQoJcbILYdhVGYmCnw1iUG6AAytNOCc=;
        fh=frSNqWCWwd49SXgq8BfoIAsPN807XuD88hlrQQ0N118=;
        b=Sha27qoKUh2hcPYbBbeuKyF824ixCt9cqt3rNTI1Ty2ojOeeUuYOa83oldG+/ec3sz
         5EX2z1hHO/qXhUpd5LiF4gEcbroTMZS9BrP9A7naqjESgrbYwYZlhmOeodUorNewJ4C8
         Xqw0JGRHRxIW1kMlS9J94OkgM4cSMqODiIOwytiaeGODSk2eVzhRr+xA7e4xUYA35xeO
         z+TcMNFAt5kW/vinLl5bnvGFrYhUkeoEOz9fVZIE228AXINfsu8fLvXC12thilRQ0ChD
         fT7tpy0aRER6RGfsMRPSGWY6uwroPZvIZTiW5valcS7/YmIvq+QjTces/VLWPCBw+ZnX
         B6gQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=clyso.com; s=google; t=1796977870; x=1797582670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4HyU/3ZKamV3xQoJcbILYdhVGYmCnw1iUG6AAytNOCc=;
        b=RtCEYI2at8w9E3yKkKmtR71TtkZBC0vsSMvFdk2EsMvD5c6lFnnFQ4jnm5S/94FfJ0
         GO2B1m9XKFHWfVylpFYDzUNDHp3MvaRtxjT2oqsLjkHkxPxGVIeQBKEk2TRPBENvl2vI
         SjwrsvKd3KaYCOhwHIv8ftHcwJNOw6x4FUgcKWYSV8Eg/wHk0X7FDoOMqVYMjPTLmDfF
         xEffh0yQmXQNYswXqmICdOW1Qw04CBKXlE43WSUNT0ZMZUv2yeVzXLgSVl77cQ90JPsX
         PjSn82ghLlLkDPAmU1NM1VKuMFpdjePIQi0VWimZFKhOzkwQje2XynW61cPvcF2wivjn
         gy7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796977870; x=1797582670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4HyU/3ZKamV3xQoJcbILYdhVGYmCnw1iUG6AAytNOCc=;
        b=amthNe0LE2wMatfVMCmHXEwDGJQnfwNkrKBHkbLzq0PT8Vm9CGsd9Zv6u3NNG82ZIJ
         zq3HIzv4S9odUA69BFMsEKCRGZnZkl+f5UiN563w3Rh1Bs65ZJNW7NsdDAv5tKuUQs53
         i/kMoqGwUPMM94a64f/Pgv1P2LpDpAZoi4gotQFhhoOQkutxZ+v8VN9+qpHV9xeb64D+
         Qxyb07EvQ0bCoXs2C2Spy9gyEYqzHxnVPbHB+2NyeQwxXzdVWsKCSL7+TXmhNUiKm2Hw
         Fpy03dbaXIfm/aOYI0CbVT+T62HX8VYXA2VYUhPo/R27DRsQ0ckCviKTFPdHnyKMaWNF
         JAlA==
X-Forwarded-Encrypted: i=1; AL+hErEn5zEV6mh/y1Kp7jCTJJ4h90itOQufsHT7TFBoFe7eOPaezvAbsDBFjYwhMskSDeu7TVaN3fpED7kyulw=@vger.kernel.org
X-Gm-Message-State: AB4q+uH5ylTqOhWAmKC3WP3bUE+5BXM5p6ElXNoPKuefs50PSQnHsJkP
	tyFWA4HLtI6wvw7/rr6u1lBs41BnF3iuRJe+r4qJvUw7R28Pu5l6nwsKN0tZ1e4auN0JBUkziAp
	YCFTVMoWWCm4rgQkdsrDnhZi8+P3nl06BaCjR/z45Qw==
X-Gm-Gg: AZFdTZdMBR7I7zJFCjWxW5wRK2jrP3pEUvdzkH12IL04TGcCBEmnWUnBMPeZYDosnf6
	xS5hcNzASHj4iIPXArclRTRe+gBBwIY1hJuDzPpS8O6lh5vpXn2mfCX8+Afdrnsj+TEDrAvYXGn
	9Y/O0H9lqgchUAb8qeDYPwkvauDg/7mWGDTMeXfsIG78QJ5N568lF5bBh65DaNRllIaSictvPyO
	05LD7KLY6aJ6pnSl4yVHtqq0HMmaV6Rw629ZJPbOUJYMKMCrSoOrNal+KixrcfPAsuxngfI7VQp
	ATZ7Yf1fOKk+0rfeiI5O9C/w3hiC6HLi/NAqkwUiE3Qj68eJMZ6BxYs/+bD5YQQN6D7O8MUjr3K
	BQsoPD+e5x5dqj5bBhDYOWYiw+W8IJ+67jvIomfD7Lf7w5B1g1wTGMXyHB0a+35n5CVuRtLpMV7
	2DGQRFfZ4xgMcWkrtv6zysTQ8ODjA=
X-Received: by 2002:a17:907:2d2a:b0:c55:96c1:b1ec with SMTP id
 a640c23a62f3a-c55d6f04a04mr73420166b.16.1796977869754; Fri, 11 Dec 2026
 00:31:09 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210134637.2780469-1-max.kellermann@ionos.com>
In-Reply-To: <20261210134637.2780469-1-max.kellermann@ionos.com>
From: Xiubo Li <xiubo.li@clyso.com>
Date: Fri, 11 Dec 2026 09:30:58 +0100
X-Gm-Features: Aa3M54p7M5KqFDFrXHQbLGvIWgIgV1Sz9V35RlBCGQKe9lWiFUModdK26MB5ynQ
Message-ID: <CAOJNxR+VgZCzPBTqaVmVM0meSaihrJe4Hires_3fU5u+kqfaMA@mail.gmail.com>
Subject: Re: [PATCH 1/2] ceph: validate the split lists in ceph_handle_snap()
To: Max Kellermann <max.kellermann@ionos.com>
Cc: idryomov@gmail.com, amarkuze@redhat.com, ceph-devel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Max,

On Thu, Dec 10, 2026 at 02:46:36PM +0100, Max Kellermann wrote:
> num_split_inos and num_split_realms are decoded into int.  A count
> with the high bit set moves p backwards, so a corrupt snap message
> makes ceph_handle_snap() and ceph_update_snap_trace() read before the
> message buffer.

I could reproduce this.  With an UPDATE whose num_split_inos is
overridden to 0xfffffff0 the unpatched kernel reports

  BUG: KASAN: slab-out-of-bounds in ceph_update_snap_trace+0xdf0/0x12a0 [ceph]
  Read of size 4 at addr ffff8881562513c4 by task kworker/2:0/34

and with this patch the message is rejected for every count I tried
(0xffffffff, 0xfffffff0, 0x7fffffff, 0x20000000, 1000000 and
0xffffffff/1 for inos/realms, for both UPDATE and SPLIT):

  ceph: [...]: corrupt snap message from mds0

Regular snapshots (SPLIT with split_realms, UPDATE, DESTROY) still work.

One remark, not a blocker: a bad count now ends in "bad" with the
sessions left open, while a bad trace sets close_sessions.  A SPLIT that
is dropped this way leaves the inodes in the old realm, and in my test a
write after the snapshot then showed up in the snapshot.  Setting
close_sessions for the two new failures would be consistent with what
ceph_update_snap_trace() errors do.

Reviewed-by: Xiubo Li <xiubo.li@clyso.com>
Tested-by: Xiubo Li <xiubo.li@clyso.com>

Thanks
Xiubo

On Thu, 10 Dec 2026 at 14:46, Max Kellermann <max.kellermann@ionos.com> wrote:
>
> num_split_inos and num_split_realms are decoded into int.  A count
> with the high bit set moves p backwards, so a corrupt snap message
> makes ceph_handle_snap() and ceph_update_snap_trace() read before the
> message buffer.
>
> Decode both counts as u32 and skip both lists with ceph_decode_skip_n()
> for every op, before taking snap_rwsem.
>
> Fixes: 963b61eb041e ("ceph: snapshot management")
> Cc: stable@vger.kernel.org
> Signed-off-by: Max Kellermann <max.kellermann@ionos.com>
> ---
>  fs/ceph/snap.c | 32 +++++++++++++-------------------
>  1 file changed, 13 insertions(+), 19 deletions(-)
>
> diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
> index 895968ab6a1f..479ee2357870 100644
> --- a/fs/ceph/snap.c
> +++ b/fs/ceph/snap.c
> @@ -1030,9 +1030,9 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>         void *p = msg->front.iov_base;
>         void *e = p + msg->front.iov_len;
>         struct ceph_mds_snap_head *h;
> -       int num_split_inos, num_split_realms;
> +       u32 num_split_inos, num_split_realms;
>         __le64 *split_inos = NULL, *split_realms = NULL;
> -       int i;
> +       u32 i;
>         int locked_rwsem = 0;
>         bool close_sessions = false;
>
> @@ -1054,6 +1054,17 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>         doutc(cl, "from mds%d op %s split %llx tracelen %d\n", mds,
>               ceph_snap_op_name(op), split, trace_len);
>
> +       /*
> +        * Skip both lists even for non-split messages: the MDS can include
> +        * split_realms in an UPDATE.
> +        */
> +       split_inos = p;
> +       ceph_decode_skip_n(&p, e,
> +                          array_size(num_split_inos, sizeof(*split_inos)), bad);
> +       split_realms = p;
> +       ceph_decode_skip_n(&p, e,
> +                          array_size(num_split_realms, sizeof(*split_realms)), bad);
> +
>         down_write(&mdsc->snap_rwsem);
>         locked_rwsem = 1;
>
> @@ -1066,10 +1077,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>                  * (with caps) and child realms that belong to the new
>                  * child.
>                  */
> -               split_inos = p;
> -               p += sizeof(u64) * num_split_inos;
> -               split_realms = p;
> -               p += sizeof(u64) * num_split_realms;
>                 ceph_decode_need(&p, e, sizeof(*ri), bad);
>                 /* we will peek at realm info here, but will _not_
>                  * advance p, as the realm update will occur below in
> @@ -1136,19 +1143,6 @@ void ceph_handle_snap(struct ceph_mds_client *mdsc,
>                                 continue;
>                         adjust_snap_realm_parent(mdsc, child, realm->ino);
>                 }
> -       } else {
> -               /*
> -                * In the non-split case both 'num_split_inos' and
> -                * 'num_split_realms' should be 0, making this a no-op.
> -                * However the MDS happens to populate 'split_realms' list
> -                * in one of the UPDATE op cases by mistake.
> -                *
> -                * Skip both lists just in case to ensure that 'p' is
> -                * positioned at the start of realm info, as expected by
> -                * ceph_update_snap_trace().
> -                */
> -               p += sizeof(u64) * num_split_inos;
> -               p += sizeof(u64) * num_split_realms;
>         }
>
>         /*
> --
> 2.53.0
>
