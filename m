Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818229;
	b=fzA/uBBuYErr5sE9ruoXrshNEzOc7Zf0jbCbRPgqrLf2VmzhI1Xgq4f8sNOz3tIe+Dra
	 XcBWNPPmG6N+Hqo0LW563eQ96rXvX4gX3svx6fs994ir6Luj3tsWXVf0RxXhJOwaXlzZR
	 YWse4//OoGNPq3gMDk19Wgh5O2eBL+WzkXe056oQWv0C2CIs1wAhw0dnAd6TFaAa1oAB/
	 7c+R+hp33U5e9EOkyeWfesKnHk6KnQoE2mehdimY18NyHwKAxO9ZYq3efZI76ePOnkLlz
	 UMe9+G5SseLl0CprVjWEuN6caCPCduyPOILYEgL9A4560NKpL5JxsYHTn6JeRQpoJWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=EF6ORL1prnGFhGbmtATylWJTMVXP6XfCkj54VkHWos0=;
	b=jbgTpOR5n2OxguQRYqNTRUZzUupQ7JOLOx8IkmL0XI3hM8a0NTS+d+zlHTJoz3bYf9Tx
	 eSRL6CwSDCmv9GyS/TFSXStttR+Juqo94eHWqhb4+0BEDAYVEaWGQSQj3LrvnObnOat7f
	 I+T1qtBMyIIuyIAbFnH+U6ZUA5dLFUf7D+G/VijEX5H0eQGBz+zMivirrtCvAylizp2ry
	 CGLUcyv6tXuNOMqXZ1SAgsY8c2jJ6O/PpB9hRa51uODD2sLt1en8g2cm4Jf9qtRQt14vi
	 t3suwzJI6997ZBstkyaplHAKC7aR5ymKZ9MWzKrrn1L75VRxCNpnrL93Q+wggZnsbfw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1fdRXhL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A2E5606A33E
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:10:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A2E5606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a1fdRXhL
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso7543265e9.3
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:10:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796818228; cv=none;
        d=google.com; s=arc-20260327;
        b=dYKLK0mHdnYe2IF03HNdCfvIZoF02IlktfDWPV+ftm9kkORat9z7tCzh3o20up6a61
         tjQyQqI8L8SZZLVvHogGmzWdmlfYZ7U1Dp0rgAKvMqa+HJ/6431uYHq/LqGzGwY7jmM+
         ru/OHa4celyIVPYvUWKjuuGIpiRL2f1xyTMtP5piEBUQyK5ohv/AtDOk9xJRb/4wPyEs
         bhP9ja/8TadOaP4ZXd2s2Gqo5jj/nCSVGkQq2A+a+q4Z0u80WTfKLq21mTsxHMwgt4m+
         7WxatyITeb5/uD6vujg8bxsg2aBHbz3hLwrUiseIHkqB9ZAgTglGs9Rk8Hcw1dLmFin+
         fURA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=EF6ORL1prnGFhGbmtATylWJTMVXP6XfCkj54VkHWos0=;
        fh=a/L8TQ+LPPtsF72AQ7N+bHgTKqera41D4D7YkIc1M7g=;
        b=RFtcaLwDbBVWetfQ3+BMEYCYaVMsj+bWNL928RPM5Wx+/Nyr2Wv6cpuirvzoGnHcDs
         GxyvFo9wFMDo1xhQ6p1WzmUcOrJLzkGYO2qz4pQq1hmLQo63e0hoV2JJDEaN8XV08X/8
         1ZafoTQk56ng//07Ji3ySseGhvOzWf5RdK49pbIowYYliD5WV3LiWmZm034HOwEZezsD
         pKDqsbs9AEPxPL3MpwkOGaNDAVPeE7u+TIlPeiEdPL0zzZSVOq6nFaJAXUPRyZnbDTk3
         OYFf9opMZtxZr5HOyDIWSWPCNKPhohW8SvCAKvfvSHZYShhjfO8ykbN0sT31JRSwgDvb
         TYPQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796818228; x=1797423028; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EF6ORL1prnGFhGbmtATylWJTMVXP6XfCkj54VkHWos0=;
        b=a1fdRXhLoB500sv+TZVjBxDtgEDZ6EygbL2kjv29D4YAax6eK9A8uh/o3j2ULvgXTH
         z6v1MUygXgMxjEt/hxirjQ/gk8BUWwcRlctxhYNJzW67eaVqPfYIQ1x4HlVule+30PTw
         eOD/TInBjQsiB2X3g2WWtLM6W/ljZL8t41mxOjqs5zUWhJbaPKr97J7FrMuAvwZoZM95
         svCdp29gCflnZQSU8fs0I75hBzF05rzy/CzJtIV+j4WP5S3l1RJEExitYPcRbNY79jCH
         nl2fG9eyYlIfZUYqnu6nX/pFfOpNexV13I/u4IC8GP4kuK9W5rqPyHimWj/AnBR6tHsR
         KShA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796818228; x=1797423028;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EF6ORL1prnGFhGbmtATylWJTMVXP6XfCkj54VkHWos0=;
        b=TQkKLjM+5jWibOPYMVu6xDU22rYLT9SyOH2pd+9sbk6EbS1SqHpPBAFxADumwxRp5m
         t4BoQDhRWO99GoK0UW0oPE9/UOWAqfV7GEHwW0VDHUcJ3E+RJ7Z/mt+v1jDk78+eFgYg
         21mIwxzqohG90kIHRyA6wBVEqN0bgL2oJRdQH/4gT3z8HS2s8fzkva6sUFSsD/3tQChR
         sCAHaTZVkfu3SSw64+GFDfl6nWvePhd3bPHAGneR6+Wy/sznSuHDKsq6Ze5BnJG9bxH+
         6i9hlOvbhkHx7wWTx+fKk9OUFN9p3g0GwdL9g/5WVrdhfusCoPYXrSo2LejWQ3WzoE0G
         /X9g==
X-Forwarded-Encrypted: i=1; AL+hErG/i9cM7u9kPhrVh3AO1kBkyog5gywDV/UzCGDP/vm/zGfFy7x2vS4tYIS3TCz8FIkjJ1Xt4gg4xLto/+Q=@vger.kernel.org
X-Gm-Message-State: APuU4Z+YHeI7+bHKsbwB1R4g6oGPCUZAQgKN276Dfe1ZGQUoojiW62sT
	dfb7ZkW6i+aoflsyRWtxudHvSI00sd3KM1bDoD4JMPO166+gPknMM8Ncpa40G5T81ghNgjI0zF7
	c+Ts4MjQPYvM/iGz02A+yWIBVllxwokw=
X-Gm-Gg: AZFdTZeGwP86d+d+LDHzGzTGldyjExqomuj+th5p8q2MHKJQT4WxoR+uzfOqGaG++yB
	iL4ynfM6VLTeOYfL1OHWQo8ZZzsJS18CpQQgg9QRoc17FQxC8ep384JQAXTj5AZSk1+KKL3Q1aL
	guzkLLWpaDIFK3Jscjxo1WcIPAEQ6zKGwalk8I1vMBljeh5GH7fxFDbWwXxpP9TDgR9LiVUBGVQ
	Vqdi4xvaiaekPOxl4yDBsw68FFtfDiQzVjy+JKAhCyzKLyAd9H7EMxz3G1y+zr8rDs7G90nnYhV
	lWtS5NohcUhdNxBxBkdWUAbwrIaZk9SB9LF9gaF6y3jx9fvaj7s0fAUsxuIgfWTZwCGH9OhHZFe
	BVcdYEG2Bhy8YTDDlUNYfHPMmu+rfyF2zQS+YEpniBYJE50LFy3Uhr5SlXyeUTUU0wDoAe7xfmM
	VZFSRGty9pG67Jsw0=
X-Received: by 2002:a05:600c:4e8f:b0:4a2:c2b:a91b with SMTP id
 5b1f17b1804b1-4bc0ed14c54mr47845035e9.10.1796818227517; Wed, 09 Dec 2026
 04:10:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261118-f2fs-gc-v1-1-297612253f6c@gmail.com> <2c62efde-f872-49c9-a5b5-8d3107c75751@kernel.org>
In-Reply-To: <2c62efde-f872-49c9-a5b5-8d3107c75751@kernel.org>
From: Wong Steve <shyckless@gmail.com>
Date: Wed, 9 Dec 2026 20:10:14 +0800
X-Gm-Features: Aa3M54pFON7HJyhmY70UYTTIc3-SnLIEcz3CUMPaOssnm8tregMbGqDWdVbgLDs
Message-ID: <CA+X8SdhPJsf5KfEF_3QPxDnvnAbTLtp9N+k_EJ2M4AaZGy_trQ@mail.gmail.com>
Subject: Re: [PATCH] f2fs: don't read inode->i_ino after iput() in gc_data_segment()
To: Chao Yu <chao@kernel.org>
Cc: jaegeuk@kernel.org, linux-kernel@vger.kernel.org, 
	linux-f2fs-devel@lists.sourceforge.net
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Chao,

  On 12/9/26, Chao Yu wrote:
  > The similar patch from Wentao Liang:
  >
  > https://lore.kernel.org/linux-f2fs-devel/233616a7-798e-4229-97e4-0919cc=
61fc40@kernel.org
  > https://lore.kernel.org/linux-f2fs-devel/20261207071104.3790955-2-chao@=
kernel.org

  Thanks for pointing it out. Wentao's patch is the same change, so please
  go ahead with it and drop mine.

  For the record, I posted mine on 11-18:
  https://lore.kernel.org/all/20261118-f2fs-gc-v1-1-297612253f6c@gmail.com/

  If you think it fits, could you add

  Reported-by: Suyuan Wang <stevewong@hust.edu.cn>

  when applying Wentao's patch? No problem if not.

  Thanks,
  Suyuan

Chao Yu <chao@kernel.org> =E4=BA=8E2026=E5=B9=B412=E6=9C=889=E6=97=A5=E5=91=
=A8=E4=B8=89 20:05=E5=86=99=E9=81=93=EF=BC=9A
>
> On 11/18/26 20:53, Suyuan Wang via B4 Relay wrote:
> > From: Suyuan Wang <stevewong@hust.edu.cn>
> >
> > When gc_data_segment() finds an inode that has both the inline-data fla=
g
> > and a data block, it puts the inode before logging the error:
> >
> >       iput(inode);
> >       set_sbi_flag(sbi, SBI_NEED_FSCK);
> >       f2fs_err_ratelimited(sbi,
> >               "inode %llu has both inline_data flag and "
> >               "data block, nid=3D%u, ofs_in_node=3D%u",
> >               inode->i_ino, dni.nid, ofs_in_node);
> >
> > At this point the inode has not been added to the GC inode list and
> > i_gc_rwsem has not been taken, so nothing else is holding it. iput()
> > may drop the last reference, so reading inode->i_ino for the message is
> > a use-after-free.
> >
> > Move the iput() below the error message so i_ino is read while the
> > reference is still held.
> >
> > Found with a static analysis tool and checked by hand.
>
> The similar patch from Wentao Liang:
>
> https://lore.kernel.org/linux-f2fs-devel/233616a7-798e-4229-97e4-0919cc61=
fc40@kernel.org
> https://lore.kernel.org/linux-f2fs-devel/20261207071104.3790955-2-chao@ke=
rnel.org
>
> Thanks,
>
> >
> > Fixes: fc01008c92f4 ("f2fs: fix to do sanity check on F2FS_INLINE_DATA =
flag in inode during GC")
> > Cc: stable@vger.kernel.org
> > Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
> > Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
> > ---
> > Compile tested only (x86_64, W=3D1 and sparse show no new warnings). Th=
e
> > use-after-free is in the corrupted-inode error path and hasn't been
> > reproduced at runtime.
> > ---
> >  fs/f2fs/gc.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/fs/f2fs/gc.c b/fs/f2fs/gc.c
> > index 5b948c92f981..edbfb45f15fc 100644
> > --- a/fs/f2fs/gc.c
> > +++ b/fs/f2fs/gc.c
> > @@ -1664,12 +1664,12 @@ static int gc_data_segment(struct f2fs_sb_info =
*sbi, struct f2fs_summary *sum,
> >                       }
> >
> >                       if (f2fs_has_inline_data(inode)) {
> > -                             iput(inode);
> >                               set_sbi_flag(sbi, SBI_NEED_FSCK);
> >                               f2fs_err_ratelimited(sbi,
> >                                       "inode %llu has both inline_data =
flag and "
> >                                       "data block, nid=3D%u, ofs_in_nod=
e=3D%u",
> >                                       inode->i_ino, dni.nid, ofs_in_nod=
e);
> > +                             iput(inode);
> >                               continue;
> >                       }
> >
> >
> >
> >
> >
>
