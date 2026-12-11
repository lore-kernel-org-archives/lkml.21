Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797027600;
	b=vGOCD0+gsLrJb2zmQ7JcUYq9PYTdwhX8yMBc2jiDZL9JvuXy+FZ4VFFKveqeL2vVhdVG
	 WWHub2CSQVhjNQzQAE3oSA3O35dMRUo8QXgONgXaMa1Uegab2AY0330Eawf3HD9+nPfdZ
	 bxe4svpcXrajXm3hx2z7xfYNDtIp5gjCdXBN4/o+wGK3xeyOpdzj+DR9K2suSS/zfIOFg
	 d+zGuqaRWVigPxC1Ne88StVnFlqOq6yThQvk39JQm0BtGskfQH8Q+jSOM2zjipaN3qwzv
	 6Q7Ak9c1GcNRlxJGFv2h7XBZx9iBMOngBr6KuiYX0H7j6/rXWUWP6g2s3fWT0MuQJ2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797027600;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=FL4Fo6Z2s3tQPpXH5KuvSBDPVqe7kUNj+EViQ8QsLA4=;
	b=Rq1MlE7j8kz9RA1pyAv6gKPQPEJi2QqSb0ucnsbdgDKH3beE6vIGOjsf6lTdCwIEQ3yP
	 jPjhUfGv87oTBqJnMu2TZb3rGxnRRC3AMx72OZ1RY358wX6qH9ks3P6g957OSYV5ZaLZK
	 LRwXsBBl1Eiv4h+Gs7r+a1STh6Z86B2FcfwcLlNJu3W67NaEeTbiXB6Y1WwlnaSUQTBpY
	 87avXShGlPaM+uMMLIQNyS8mvBudvKawGbEJBNx9DC/NMNboLMbzS+AuIjeAP5fR5DTDZ
	 CqFE2GoWDegyUEskL6xQ7gO1a37KISTJhN8+M2wZrQnBQHRa6jM7pJn/wPMO4ZaAKcw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=InHdlYPT;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EeDuTMVV;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD93606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 22:19:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECD93606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=InHdlYPT;
	dkim=pass (2048-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=EeDuTMVV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797027599;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=FL4Fo6Z2s3tQPpXH5KuvSBDPVqe7kUNj+EViQ8QsLA4=;
	b=InHdlYPTAk40K+LdLxhOowgUqloIhdv2rgulqPyYLIaYTXvapFRAWctBJpqMTaBcO2PHmE
	PH0hJNlL18HXp27I1L6++6Oi1mpFOL4t+L2VtO3+62x1DZJ1ZHUfbSSrbo+IxyqScyv98N
	PVKurWceP0pIHrL0Ev2yn85+eRLoRN0=
Received: from mail-yx1-f70.google.com (mail-yx1-f70.google.com
 [74.125.224.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-648-6kchGFRXP3O9vy4t_Nm3hA-1; Fri, 11 Dec 2026 22:19:57 +0000
X-MC-Unique: 6kchGFRXP3O9vy4t_Nm3hA-1
X-Mimecast-MFC-AGG-ID: 6kchGFRXP3O9vy4t_Nm3hA_1797027596
Received: by mail-yx1-f70.google.com with SMTP id 956f58d0204a3-67dabc6d5dfso2399304d50.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 14:19:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797027596; cv=none;
        d=google.com; s=arc-20260327;
        b=Tq+zqrS0FdzTMUw56GAxJd/C+2iYakxZTiaDayLUfswCVDj/xqPNO2nTRLb8xPMuHv
         SU7yjPYM/urObwjc0KZpOW9EomF4HEVt6lQrmGXIQWka6ihgZtf68RlNh9J8kgHdyyoJ
         df7HNaOHB5/SaVDV0VQNLfBttDMfMunBPCKrrs2Ilur2AUS1zBpSCfi2ErKeSC6ZnF24
         bMBCBWUeCiHBDC+uaIKYjbzHZJeICnutNNnat8TOdbs91552QQcK7ZzujRxdiguEL1na
         EuuYzQXnyWzZ5CduEmlzbdWjAHKIIXatpcojCanWRaGEllxUuuf4D9z9HGMndB6kJTG2
         5kvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=FL4Fo6Z2s3tQPpXH5KuvSBDPVqe7kUNj+EViQ8QsLA4=;
        fh=sv5jSokZdkP0rrEn+b96eq6acWYwSHPC62Ndn1LzFpg=;
        b=C/h4a77F6kW81Z+R3qJi6D/jxgxP1VsUT1QSVOzDEpDa14xk/FFE3StXuSI32/4FgX
         QIEa12g9t+ozfQniv46/td50gF1SvRE+HzuwCdUTeSc6shiU7tu34MjMrHrZvVMApMw8
         ndeJ1ufA1c6VJO4uMR8LLmSlWbtwr4OGW6Ui4RIEyFD/NC11bkSy4f94GMR/ol6CzYV6
         YpmnxKYvhxQP7pnEvPWfglM29X7DXhFUjsL+ZYXwbdF6nmPinSUOgbeGe1HUv0PpoVZr
         F0OZcLi4wVOZ5OzGKl5xnaPEBPcBiotIp+vXZUiJeHkJ7hqJ81OocejxfpK6VTHYtJs9
         VX8Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797027596; x=1797632396; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FL4Fo6Z2s3tQPpXH5KuvSBDPVqe7kUNj+EViQ8QsLA4=;
        b=EeDuTMVVVP44FoH/Av44uRTsYGKyR6Lcy6A2leMyeZfh14NFEFa0chp6O1KzL3DV4E
         FF74B0mMnjzGnzsg3mwca8HhpoECafKnoctvw/K6Aa77XL5srLqIrlyU1d5fMJpWSEPI
         d0189oSto4Gq46gus9KFtE1K3MJqCtt/B/Gzxct6m8ErWlwS4+kHmQWmcGkWVNJWPT/u
         lFSiMiRkf/5Ywg6qk3fRaTvEtrYQc+lmRONavyF/GqkDlaj4uCMihIv6pFA2+E2puQ0Y
         zejd7mE4zjyMZpYkuVTFDPurnFO7A7A0s2SgpZLGnmWAVt1MfWVJsFzsbRbxo8yJaVm0
         P2nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797027596; x=1797632396;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FL4Fo6Z2s3tQPpXH5KuvSBDPVqe7kUNj+EViQ8QsLA4=;
        b=Bp5Gxp6P7vD13z4UfmCwXcKLYrNnonnzhHpJyWu4ZzPeAh8wd0XpU0EXKT/Z4u/G3C
         OUW2Bixescd/P8/q3tDKqpnBp0dzif/JP+w5VlkdeaiC9iRW3h1XwrF4Z7cimplsJHD+
         5plcRVcaXf5OvYBvCSrdx3LUmJ7D5zSXRCis23O1D2eRfuDdEdMGrvEvqh5/lAWi52eI
         1QXKu9A+lgWxXjBWreGAQxR7TrI4VtVVq8mZfyMGHJzjC+AzE4kkcJUrTVKEIEQrVpnJ
         VrvRmbqRJC22ydmDyIfK1QwMCdAODLFWCeWFB3Aa8FE+npYegE3MKsl+OWfy+J6TD9/f
         Lwtg==
X-Forwarded-Encrypted: i=1; AL+hErGxylWdwjRF/5bhFZ2KUeMKEStzAbd9IQZPKpHSB6plOYFvzwVzF+oP6cqQ93AR4WnlhYP2SaYJGAODGtY=@vger.kernel.org
X-Gm-Message-State: AB4q+uG6je2TocgfoqiQ1SZvk4KrwQ+4PPkckf/JhCfowgb/KHnrCYfG
	WpdKDVdsFJ6GK8CA9EmAvQx8Onc2MltPY6tZUhi8C2202Rf520qXkGbIBtaKczu+2wPYbBMdD3A
	yjvVMX1w26FIEfSazt6d/JzAhFeyf/3qQRUQ77Q4PpmcUCz+inAkCkvOEQ2LEN6NEAnCy3+N3f3
	QoKDpw2hNWw0tJBeiDN0FfYgeAQYXztqGr5/NWtF23
X-Gm-Gg: AZFdTZfNxnaNVRUDn0DWq0CEtFqpBqKxBo9P2wuDhT/tKALNtwS2Hu83Kn87zZLYy6l
	jHl8Kv12TZZRYsZA66JaP34xtZDBjbNEmreWC7PN+K0JPKhhvYhQvc8m91ELAiH1g/3HRvb2LUx
	kC9qC76hw+sftO+idQ3+1mDgpVKoOzX5UlqrqWye/jrzgA2TEIlPlLhlM18G4pkCUxKkmS6jP/g
	blTK66ekCbPrLaAFm9wm0Z6BAq6dXd608hH13qV+vLfEA==
X-Received: by 2002:a05:690e:140f:b0:67d:b78c:71f5 with SMTP id 956f58d0204a3-6805010a764mr2619301d50.57.1797027596222;
        Fri, 11 Dec 2026 14:19:56 -0800 (PST)
X-Received: by 2002:a05:690e:140f:b0:67d:b78c:71f5 with SMTP id
 956f58d0204a3-6805010a764mr2619287d50.57.1797027595546; Fri, 11 Dec 2026
 14:19:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <dDIXfrdZh-y7n5R7OFObc94Q4BgjSbQsAM4sU1NE7TrnVDTgwqPwfBnlrHhzB5BbzuPp1jG1f3SAsXizIY7hPTrvXiEjho5Vils6q_BXO6U=@proton.me>
In-Reply-To: <dDIXfrdZh-y7n5R7OFObc94Q4BgjSbQsAM4sU1NE7TrnVDTgwqPwfBnlrHhzB5BbzuPp1jG1f3SAsXizIY7hPTrvXiEjho5Vils6q_BXO6U=@proton.me>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Fri, 11 Dec 2026 23:19:44 +0100
X-Gm-Features: Aa3M54o5RW8jMAgt6mMTdu1zF8pvu7emPT1-3hOWcdZeubUQUQVxbfBTv0dDDXs
Message-ID: <CAHc6FU7=N=dqwwZp-rSK758cts7fTCv=_i_ciP9mz+RCgHYZuQ@mail.gmail.com>
Subject: Re: [PATCH] gfs2: validate lf_depth against inode depth in get_leaf()
To: contectforbusiness@proton.me
Cc: "gfs2@lists.linux.dev" <gfs2@lists.linux.dev>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"

Vaibhav,

On Fri, 11 Dec 2026 at 16:28, <contectforbusiness@proton.me> wrote:
>     i_depth is validated when the dinode is loaded
>     (fs/gfs2/glops.c:453-463: gfs2_consist_inode() + -EIO for
>     di_depth out of range), but lf_depth read from a leaf block on
>     disk is never compared against it.
>
>     With a crafted or corrupted leaf carrying lf_depth > i_depth,
>     BIT(dip->i_depth - lf_depth) underflows to a huge shift count.
>     The shift is undefined behavior, and on x86-64 the masked count
>     truncates to len == 0 in the u32 destination, so dir_e_read()
>     never advances its hash index and readdir spins in-kernel.
>     gfs2_dir_exhash_dealloc() likewise never advances and repeatedly
>     processes the same leaf. dir_split_leaf() performs the same
>     shift, and its !half_len guard runs only after that shift and
>     after new_leaf() has allocated a block; a larger depth delta can
>     mask to a non-zero wrong len and bypass the guard entirely.
>
>     Validate lf_depth centrally in get_leaf(), which already takes
>     the dinode (dip) and through which every lf_depth reader obtains
>     its leaf buffer: dir_e_read() via gfs2_dir_read_leaf(),
>     gfs2_dir_exhash_dealloc(), and dir_split_leaf() (get_leaf() at
>     fs/gfs2/dir.c:1030, before its BIT() use). Reject
>     lf_depth > i_depth with gfs2_consist_inode() and -EIO, following
>     the di_depth validation in gfs2_get_inode() and the existing
>     depth-inconsistency handling in dir_split_leaf()
>     (fs/gfs2/dir.c:1053-1056).

Function gfs2_get_inode() does not exist; you probably mean gfs2_dinode_in().

>     Legitimate images are unaffected: kernel-written leaves always
>     satisfy lf_depth <= i_depth (dir_make_exhash() starts at depth
>     0, dir_split_leaf() returns "can't split" when lf_depth ==
>     i_depth, and chained leaves inherit the head leaf's depth), and
>     lf_depth == i_depth remains allowed. No Fixes tag is included:
>     no introducing commit is proven.
>
>     Testing: reproduced in QEMU (GitHub Actions run
>     https://github.com/thisisforlearn/kproof/actions/runs/48776777043):
>     guest-created exhash directory with one leaf byte patched to
>     lf_depth=9 (i_depth+1), mounted read-only -- the unpatched
>     kernel reports a UBSAN shift-out-of-bounds at dir.c:1569 in
>     dir_e_read() and readdir spins; with this patch the lookup
>     fails fast with -EIO and no UBSAN report. checkpatch --strict:
>     0 errors. Harness: https://github.com/thisisforlearn/kproof
>
>     Reported-by: Guikun Yang <yangguikun19@qq.com>
>     Link: https://lore.kernel.org/all/tencent_B367A2067C2EA3845289BED747449C264D09@qq.com/
>     Signed-off-by: Vaibhav Agarwal <contectforbusiness@proton.me>
>     ---
>      fs/gfs2/dir.c | 7 +++++++
>      1 file changed, 7 insertions(+)
>
>     diff --git a/fs/gfs2/dir.c b/fs/gfs2/dir.c
>     index 52248d7..2375aab 100644
>     --- a/fs/gfs2/dir.c
>     +++ b/fs/gfs2/dir.c
>     @@ -768,12 +768,19 @@ static int get_leaf(struct gfs2_inode *dip, u64 leaf_no,
>         struct inode *inode = &dip->i_inode;
>         struct gfs2_glock *gl = gfs2_inode_glock(inode);
>         struct gfs2_sbd *sdp = GFS2_SB(inode);
>     +   struct gfs2_leaf *leaf;
>         int error;
>
>         error = gfs2_meta_read(gl, leaf_no, DIO_WAIT, 0, bhp);
>         if (!error && gfs2_metatype_check(sdp, *bhp, GFS2_METATYPE_LF)) {
>                 /* pr_info("block num=%llu\n", leaf_no); */
>                 error = -EIO;
>     +   } else if (!error) {
>     +           leaf = (struct gfs2_leaf *)(*bhp)->b_data;
>     +           if (be16_to_cpu(leaf->lf_depth) > dip->i_depth) {
>     +                   gfs2_consist_inode(dip);
>     +                   error = -EIO;
>     +           }
>         }
>
>         return error;
>

I have applied this to for-next, with some additional cleanups, but
next time, please send a properly formatted patch.

Thanks,
Andreas
