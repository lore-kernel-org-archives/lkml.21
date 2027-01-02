Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798887549;
	b=gTejaWOr9ORLBfDIh5aUfPeDvW3H4YC3ALCR56cUB8J4yZ1PB0KfKghOajBnl+N834SB
	 Uilmomepa9Aupg1haMfa+Rt+wa0RDV62AtJu0b9GkmX+EprqcT1yO2tE9zm4lngaiJyXw
	 P4gFOfifyPDVA6FkxYy8NWcSgKVh6ozhBDQXYVgsSyi2jCyWpZpB3WZdUczIjDN2hHzV7
	 +aqumOZBMFeifDvXRe9ZeRDyzvpG6TemKWEVQhB4dA4OQFaUT2ARl5iSA+tM5LqsfHfCE
	 g+botNS7bicosX1otLTgKRvsSAFb1ZBINekEHexiOkS2oMhBBqJFKyYOJYQCiF19Ryw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887549;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=3uoELPGlnnl/huO71GjQuYAAmvHPNwJOCXxJk3mb0A8=;
	b=i6pnS2R4uq77Fn7AsnMxE+7wF6y/T05oLIqaMLOxTSB2noV81tsasY2qU08nh/Wadea+
	 kwFpP+GwkybgMSPiyaHGpH6aESWTSu8R7Pl9C1iG7SUXcv8LDtID2tBe0aiPAUVktZawZ
	 TpG9Rh0JUKmwkmeKl4kgfGmFdsS4c09eeTq56WyGcWu8tfIUFvuKdI6QFxJ4CN+01yseU
	 QHgQN46kr+MBJ/Py+sspgW8RZn2kXEfc2rugGBBpfJhSPPWL1umOLH/D3SUnRMxlD533y
	 aEvlmyfy3qBbq21jDweIGnfW13v/bR0HjXTQeQZgAc5C7tAGpD1ao4OUkGk5qiEvkQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=haV41ou2;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="PYXD/Wi7";
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A0B8606A683
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 10:59:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A0B8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=haV41ou2;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=PYXD/Wi7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798887547;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=3uoELPGlnnl/huO71GjQuYAAmvHPNwJOCXxJk3mb0A8=;
	b=haV41ou2nBqGensgJuHyh6NAnO12W9BhX9ANkpLt9GSwoolYAn7uddcPJBSyyIgBIo7KUY
	iYExjwfG/F78/TQsT69yjLnWMs34tbUJEWQUpHSsWv91dwPavgGvtgMJFfbRDdiRiyigZ1
	M37wKaoiqCdGRF996Tw1Gioxww2nblU=
Received: from mail-lj1-f199.google.com (mail-lj1-f199.google.com
 [209.85.208.199]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-657-DfSOO2aONnqcQgbT395q6g-1; Sat, 2 Jan 2027 10:59:05 +0000
X-MC-Unique: DfSOO2aONnqcQgbT395q6g-1
X-Mimecast-MFC-AGG-ID: DfSOO2aONnqcQgbT395q6g_1798887544
Received: by mail-lj1-f199.google.com with SMTP id 38308e7fff4ca-3cf6b1a16bcso4437511fa.2
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 02:59:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798887544; cv=none;
        d=google.com; s=arc-20260327;
        b=OCh8saruh9mZUi+TevbEYKaidp+Fyzxy9tcj28mB4SlpkkPof4R1fxDaUSP9meozwO
         cutL74S6kTCgYiQK6wsxEA/hZI9k/z403IuzLqHmzzW+lSw/IgWnu20FNXBpYqrei2Nv
         wRRXhigLHHi8zLzSxmyXUEBbR+hjH1ShtwLo3nj5qQ9onYV5/f5AC5qOffkExQDJkrPx
         QgImu0m3U/2CGAtpfV37A+EpFYO+9Bq1gJ5TG3yL2UOxeuoJhu1kQfU6b9DQSZ2vzauw
         oKchbTsoRt/YuLx5EAS+10Iyqgd2PspWnG4ztShzD+XactWJZj2owzcl3OUXvZfWWk1B
         Ui0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3uoELPGlnnl/huO71GjQuYAAmvHPNwJOCXxJk3mb0A8=;
        fh=0TGcnKbIM3BA/2PYZzeD55BiyQc1DscnHFx5ag3/xUU=;
        b=BcpdHMu2PjM6MD/slyfnFrMsbHivSLkecsFFM8KPDXIU7pu0db9ojzACWGKLBn6HHv
         RSeKV8vNxh1LmAhUwE8xY3RJN+rxmEAQA+b5XSsKhtQKhJRgYLgCdqS2qsz4NGnjKDu4
         zPY+1RIMb4QIDLD41n6QVsXmsLvhARj//wH9UuouVkoazJK3eEdWFFSKsF4ziJkHPKr5
         F5KGxITu7VpMdVa9jv3Q5uCvb+uP/mCNAt2KVHJzGJWVHpvQO40Hdjpyz1y26jbjtYdS
         EEUk5r7sHsBot5O6YdHrgRxoCimq+5Gz5+1/l2ioZqk3Furt3zPm9CXMbGFvtFqtZiXH
         dxBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798887544; x=1799492344; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uoELPGlnnl/huO71GjQuYAAmvHPNwJOCXxJk3mb0A8=;
        b=PYXD/Wi7EMalOZgNJRS/HOJ6EC+W4CYMts26LeG3riRDrOpo6g7rKrSNx/lY6FIYJS
         hQaMbB9XBgefO9BHzUA2iziWW0oMixmZyh7PuF/tC3ZWAtJvrZYVLSEGqXEHHpSgACVZ
         WpnyqxSyQ5byDZ6SRyxFmTNgYBaat/h7Hl+OX/qT14K7N0soAAEo/spi10xfcotvZORu
         nAWezbBO1eWXxLgI+pZdim6GBauQZw0k3XVkOyjHTPuqMj0nBqVMkiin/SBIoH5L9mt8
         cZyuyw3DwwfAbOeVUnt45bG5Qg/EY0EedpCR4jerN6tLxsEwQ7zHQlDHOoUVscuxgEnp
         x3hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798887544; x=1799492344;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3uoELPGlnnl/huO71GjQuYAAmvHPNwJOCXxJk3mb0A8=;
        b=sGhIqGToDmeZefGTMjaPYPVemJNOp9pFNNZzV+YVX1PHV20SR/uqkcl5dUQd+y6ZGk
         ySqO11wR+TjziVYVMOISLhw/En7ZI4YVwLOIonYQZeb/Ht3zOOaewYL2aBocsj/vUrpn
         6QS5HicVzOSZph1tzFL/jQ3rVAvenI9b/JnO0FBiOqxU3BCFhGLjD2XThni/8EK2IYvZ
         rusO/hl4Wi2KMtkXUc5Q0BaS/jeKVE7BguNdPNp16UDinouvUbsmZjgmgH0N2fvj/fZB
         rTPRJ7x0MPK1YBDR75JJvX/0UNVxR9za/yGFisDuRADfUcLyAtWDYb6AdIlTE0jd4f6Q
         jVZw==
X-Forwarded-Encrypted: i=1; AL+hErHv9J3i/Tc/2KF/DPTOTLcaB5QFJcSucXKLXxDcqh5OgM633fwfTdEevs50Won3/aOzy+Sg1D9b058AhrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7Yb62AjJWcMF3q/vOS4GZ5Iy3UtyQEijuGKsJIobEIedf1MNb
	TWALKJ/Ex86oNyNdbFpKjx2PfB8oVNwMdv1jDy4f7Nopj9kXrR3buNU7FWOq9zwmS2rVFiewY1n
	vMMuMz1SuPDnL3t9G3Jg/Oa3p0Pb/48zgRHK+D/BzCSLIEdIhidGRCI+FudJHfkI0UH4BkNX2OD
	+WgNqwsr9WejGcGagIqQ7p0qG8H8W+phVNsP3OJ5QUBfbi73yw
X-Gm-Gg: AZFdTZcat5Xpbj93PDmGDHwmHoyEzORu6PH3hyIzVOugA/lFymMR2wp0Uq4mULwzbzb
	V1SIyacepjcSa+XxBfQlUpajm/kM3f3IJ7mSBEixdalkvqFjioqX0+3WuwI34SI+PjuzCgIjWAp
	FVAnkNYxPj3VHr9FrdLjEn9ZOal71IUyU/vbK0+DRZuLLjgXOYeoJqyW00gYK7Rurt/bERcx4aP
	Lmz2rHnptGSVc2QQuvRckTbx4GBLmSstVmKBqQjlGF02IhZ5677TnKqqlK8lpoCSeOqbXAPsnTZ
	v4DB2FKSMnKobvt+
X-Received: by 2002:a05:6512:1103:b0:5c3:ab61:26e8 with SMTP id 2adb3069b0e04-5c5a3ae5d0emr7851847e87.6.1798887544130;
        Sat, 02 Jan 2027 02:59:04 -0800 (PST)
X-Received: by 2002:a05:6512:1103:b0:5c3:ab61:26e8 with SMTP id
 2adb3069b0e04-5c5a3ae5d0emr7851843e87.6.1798887543743; Sat, 02 Jan 2027
 02:59:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261230075606.274038-1-xyangxi5@gmail.com>
In-Reply-To: <20261230075606.274038-1-xyangxi5@gmail.com>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 2 Jan 2027 11:58:52 +0100
X-Gm-Features: Aa3M54ptVsS3ypZ64RlZo6bwfW-shS9VaE3UrO-dpouqCpTDV3pGH-E2x_pqhRA
Message-ID: <CAHc6FU7Cij8mbzC2aUbT7Ub9-oSXSf+sVFXL-p42JvcS8HZ-tQ@mail.gmail.com>
Subject: Re: [PATCH] gfs2: Fix double put in the glockfd iterator
To: Yangxi Xiang <xyangxi5@gmail.com>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 30 Dec 2026 at 08:56, Yangxi Xiang <xyangxi5@gmail.com> wrote:
> seq_read_iter() can stop filling its buffer with the glockfd iterator
> already pointing at the next file. gfs2_glockfd_seq_stop() drops the
> file and task references but leaves both pointers in the iterator.
>
> On a subsequent read, gfs2_glockfd_seq_start() returns NULL for a
> nonzero position. seq_read_iter() still calls ->stop(), dropping
> the same references a second time. This can lead to a use-after-free.
>
> Clear i->file and i->task after dropping their references.
>
> Fixes: 4480c27ca3ea ("gfs2: Add glockfd debugfs file")
> Cc: stable@vger.kernel.org
> Signed-off-by: Yangxi Xiang <xyangxi5@gmail.com>
> ---
>  fs/gfs2/glock.c | 8 ++++++--
>  1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/fs/gfs2/glock.c b/fs/gfs2/glock.c
> index 21b71fe286b7..44bd37c5be8c 100644
> --- a/fs/gfs2/glock.c
> +++ b/fs/gfs2/glock.c
> @@ -2575,10 +2575,14 @@ static void gfs2_glockfd_seq_stop(struct seq_file *seq, void *iter_ptr)
>  {
>         struct gfs2_glockfd_iter *i = seq->private;
>
> -       if (i->file)
> +       if (i->file) {
>                 fput(i->file);
> -       if (i->task)
> +               i->file = NULL;
> +       }
> +       if (i->task) {
>                 put_task_struct(i->task);
> +               i->task = NULL;
> +       }
>  }
>
>  static void gfs2_glockfd_seq_show_flock(struct seq_file *seq,
> --
> 2.34.1
>

Applied, thanks.

Andreas
