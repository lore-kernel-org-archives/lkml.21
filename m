Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798887337;
	b=UwMd0X4VDm8Al6yiJgn7i+RERSiiDU3Y7VvxWtBws8tdTBB050/gg71u4NN2upN69T3D
	 RBLT/7hOVJxsB7toxI6ixn6kNTO1zES4UFVkgYNCF58/Z/tm/5PsiU6Zgr3CCZYMuHd1K
	 2GzfwIfngYnlAVYH2pDCnCThwVOpwIkEihr1ncvN19Bsv4W+xrHTEEkkXBP+5u3w6daG3
	 KjksZioJZmuSiy8JyA0cFXVpJ3yS73s1AnQt6toGLrTxOyDhmDt9piKh80bro3+3EIfOH
	 q51+nsZl8JWW57iM+pRxlND48AffLUSTNbSdoXD3j7CvdIBUrFZ3m2v4VDGA9f8pTfA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798887337;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=NL/SU2lFp4xAGg43amJmLLzPqWeQJSrEi3mfJJfqTzs=;
	b=v1m528qqqL6T+9WsiDadpKjkLP/WbEkVj0UUZmHaMqdDpCmQjfpDbaNGevea5B+WcXgm
	 ZUylOkT7qhTbV7jGu4AyujCvEFpMPGJMViaoIdGpx0BaVGRTwNQqt9LAsi5IsSpbyjooj
	 LYIRpgKNurHhft1LjxKdHN2BRmoGFkB0+F1C1x1t1HmjJtOkmktpXN7l/x6lws1FoIGBb
	 +T+gKiIXrclQIDM78jJzcs7XbyzBSXfcwDSRlNGt22b+JeHRjsNbCJ6WIoqD/7kLE8vGo
	 jX4tSySyBh26rZYVT2lYEPOaJeHScuwaMYklXrS/Cd/kHz6NgaTQ1bXaLfhC0W91BXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cto8NxYU;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fGQtDiry;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A651A606A687
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 10:55:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A651A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=cto8NxYU;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=fGQtDiry
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798887335;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=NL/SU2lFp4xAGg43amJmLLzPqWeQJSrEi3mfJJfqTzs=;
	b=cto8NxYU36HimmBj2f1/dTssTRuE6uCaHKhg6U1AF7bkQ46imsmfuhq4pYh2Ua73bObzLK
	hGeNFE/qejghTzZptYRnY7dWvl/umUJDojCow8cnVoPIpPajfvhz9RtnHNP6xvssMDsmbk
	oplnzmCbfAWEA1XPm7Gc8MkVWCpSKbc=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-644-7nf0sIgVP9i43iT86WRctg-1; Sat, 2 Jan 2027 10:55:34 +0000
X-MC-Unique: 7nf0sIgVP9i43iT86WRctg-1
X-Mimecast-MFC-AGG-ID: 7nf0sIgVP9i43iT86WRctg_1798887333
Received: by mail-lf1-f72.google.com with SMTP id 2adb3069b0e04-5c5d211d200so2582760e87.1
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 02:55:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798887333; cv=none;
        d=google.com; s=arc-20260327;
        b=qvHMfcAIVcxjue3nYHqG9SQNqXIfo4fP68mV+NFYsy56YGsAQ9C3jl/l2wD2h6s779
         O3yGPvAUaTaQBuHAm96VDre4q+rcuPwGeySN1j2oRdrH3/a142TIePA948a1//14QF55
         DQrXkmstVbjKmGmcJim3kBUkTSsL2GRiIlXvI02kEOIBOQ6hjNB+S9VADMGT/WpVziK6
         gKk+0aZn0IoSEiufcy1kcyYVXllRSwvugQFZjscEBCPsPRydQ/Q458sX6ebYvfqMU+XO
         MPlbuSG9FQ4iZP45/kImiI+6DwtgAcqVLHzzhhQsJnWyzIzQJdsW/7UPL4rzuyx93H6y
         WrcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=NL/SU2lFp4xAGg43amJmLLzPqWeQJSrEi3mfJJfqTzs=;
        fh=xoXqLIh6IFFRodInImkN6TkC04ZdoJD5MclBscbkY3s=;
        b=CBdaRvGp7i9Z+5i+VqL2CfyGFEBctwd60RDRm2WvpWH8kGFsynK/xfUWKq5twO/RPR
         d5i2HXtcRa4I/dvJjBXnPdBNKFxYQyUBOX1tfDD88xjvhnyNfLgdE9RbPX7PRKjjaidx
         aBTLTWxCyKgZwgejFmyaL42zUI+FFvTJfZesoUosQmG+jiGZLbm9r/MtMw9896fgZLVc
         PrhtJ/7GmWCBwCwVfB7pRcCi6+kz07G9w4tHSz/RxinU7IwcljrEcYk4tvCMlR1snXfh
         dn54quxm9ZZKDLZEyerj41lHp25JDB/DRgSSFK0f4t+W774RiSvsDQ+4du+UDMURcR4U
         3qDA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798887333; x=1799492133; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NL/SU2lFp4xAGg43amJmLLzPqWeQJSrEi3mfJJfqTzs=;
        b=fGQtDiryhwWfzbasrvQERENLu/TJVRRx15kGs0X611FlNkKIKZkOO2PPGLS1oPsMr6
         n+JYL4QQ0zdYKCr7va7JrGtrEW89uYXgUOe6ti5prJxDZ9LYHSPpXG9eDvK961GT8dNM
         7wtztKttwtlFzOFG4+G4pizqZuQWGxk3c6g3SCq8G74MPwxoOXngI2uq90rclOGETVGz
         ysw8bqEzm6XFBkwugKEeMTdwgJGVP7PAigFkWuk7Is+eSnANwbmRN0sZJMlV65wiCh2L
         IFl7FebrEY0UpMLzc26eTPlde3UdbTKeo+4WOU/C4UJUcp/7fMBCMKgGnThuAT9xhvq9
         M3Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798887333; x=1799492133;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NL/SU2lFp4xAGg43amJmLLzPqWeQJSrEi3mfJJfqTzs=;
        b=th2RwrBs5B9lZ8wRwl8dykhLlJ5qrWUW7KQvBhc304PlOU+4J+Bqlci/jyW6LE3IKG
         aiBZGBajWBxGTiKyTInOX35NCZ3ntylWXFC7G2DIsDhRoLJ/TnwpMZb0ijSnVmL5PX8G
         8z9PLG6BkxTAzUStK+lTu25CXG4IB86ztEY0mEo0bfNtzq88OfoHEJuPQuNFUESh8JD5
         evr+YubFaRA1XXQU6RiBjG3yqR/64K76DB89qukiQe5M35b8o4qrAhr6iuNMaJIBZdzJ
         WB5QFFDb8ARNC/GX3e1Sk1hEaodeTfyq6UPkMzXjel8UzM0GAHLLx9FwTxyQrYbQXV1f
         fMPA==
X-Forwarded-Encrypted: i=1; AL+hErFFvab86xGPKtRiXzdkQ3gbRzK+14SPXjUoo92k8CSzI/6FXfLSo5jKOjJjbNINgIYbrp91qSzBz5wmE6o=@vger.kernel.org
X-Gm-Message-State: AB4q+uGiI0sRPjJ4PwKtTwYAE8u0UXZ7hqccGSLkmK7kiCtS6u1yx1O0
	sWgZeBRPAgmllVbeJWQqDkBNl7BJqNeek1JnyDxsNIAnI2fEeUKu7flZ6Eg2l7UinXs3nSXiFXw
	m+FyG4iqmn8oHwy0uBizdGlrb6ggaCXoV/hiEKWHxiVtW23lauutycE/as8TTE5xEhzNK14M57T
	Q8eMYijbshshvn8/WUH+5Vdsri2hbf4aKiQBTxnaa2
X-Gm-Gg: AZFdTZd1q2gpKkX4apOVvTCPkxzI2ZRcdJTe437Gkg2Nm5P4Th5aemxJXtX1fFgvN1/
	Wk54dVlwl7SemUV5B51C3A8lTgJskn0aMwldp50Sl+CySRfhANsbmdQobAziOaG1hPQWPgqB82a
	mUwHOx612fauFF0F4+saVYDDnEBkeie2UxkC2KXq7epmA20WVRTKVcPyfjpT/yNRxc2vVjwaNaT
	DTdV9Cg9AMR8FYLHQy3BWVst6TRJS2tedSdQ2Rf/Lb1irCdZn3BwLdwVwvo7FiV8AvMb8skj2Jb
	OI0jA35kK+4xZoUj
X-Received: by 2002:a05:6512:1103:b0:5c5:823a:eced with SMTP id 2adb3069b0e04-5c5a3cff79amr7207267e87.33.1798887332799;
        Sat, 02 Jan 2027 02:55:32 -0800 (PST)
X-Received: by 2002:a05:6512:1103:b0:5c5:823a:eced with SMTP id
 2adb3069b0e04-5c5a3cff79amr7207262e87.33.1798887332408; Sat, 02 Jan 2027
 02:55:32 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <179782946959.3834726.9439892894269840582@otcaix.iscas.ac.cn> <179790806012.1290947.7595839390089923469@otcaix.iscas.ac.cn>
In-Reply-To: <179790806012.1290947.7595839390089923469@otcaix.iscas.ac.cn>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 2 Jan 2027 11:55:19 +0100
X-Gm-Features: Aa3M54qG000CaN_LUdP-zn1jpB94XfpyGeOnmWrehIBW_vtHNDy9Jbhzb19gOko
Message-ID: <CAHc6FU7HotR+PXBKWBbQTt6LqEauqYHvz91PNFjzOcT8F8Qyyw@mail.gmail.com>
Subject: Re: [PATCH v2] gfs2: add smp_mb__after_atomic() in gfs2_log_release()
To: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
Cc: gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Tue, 22 Dec 2026 at 03:58, Yang Wang <wangyang25@otcaix.iscas.ac.cn> wrote:
>
> gfs2_log_release() increments sdp->sd_log_blks_free via atomic_add() and
> then inspects sd_log_blks_needed. Because atomic_add() does not return a
> value, it carries no full memory barrier on weakly ordered
> architectures, allowing the subsequent check to reorder before the
> increment.
>
> Add smp_mb__after_atomic() immediately after atomic_add() in
> gfs2_log_release().
>
> Found by static analysis and manual code review. Not triggered at
> runtime and not tested on a GFS2 cluster.
>
> Fixes: 5ae8fff8d031 ("gfs2: Clean up gfs2_log_reserve")
> Signed-off-by: Yang Wang <wangyang25@otcaix.iscas.ac.cn>
> ---
> Changes in v2:
> - Add Fixes tag and rewrite changelog in 72-column plain text.
> - Use full author name Yang Wang.
>
> diff --git a/fs/gfs2/log.c b/fs/gfs2/log.c
> index b55daf1e6..25f033498 100644
> --- a/fs/gfs2/log.c
> +++ b/fs/gfs2/log.c
> @@ -466,6 +466,8 @@ void gfs2_log_release_revokes(struct gfs2_sbd *sdp, unsigned int revokes)
>  void gfs2_log_release(struct gfs2_sbd *sdp, unsigned int blks)
>  {
>         atomic_add(blks, &sdp->sd_log_blks_free);
> +       /* Publish free space before checking sd_log_blks_needed. */
> +       smp_mb__after_atomic();
>         trace_gfs2_log_blocks(sdp, blks);
>         gfs2_assert_withdraw(sdp, !sdp->sd_jdesc ||
>                         atomic_read(&sdp->sd_log_blks_free) <=
>

Applied, thanks.


Andreas
