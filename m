Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796375945;
	b=MxVvQYwlgXKJsgoWG5eLDAJEo3d61L5XEs8kn8I36liU5LUP9DQ+YU41t3hNXBmDKk7H
	 hM/UYWMbVQIT4xvH183RnlFwAoqjrPbECzqLyvxIz83qNaar/M1gviZYQz6qHRv6OUndY
	 hJPEXFIY7tcqzR8/Qo6cO37m3RqFFvHcZQV321Af0sk9dBio/9dOJYfM/LKV3g0BMjs8Z
	 /AKuv8eq7OLZ+BvnHHA69dzkLvVE61dUC/vY2XXAMeTJHEDJ/tQGE62iuJuWXH2nkEg17
	 cKW714+UJIzIYws1H8d6Nv/20ZeuCco9X6Gm7QABa/uiQyGtjRuMgTJ6xQqiblOim0Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796375945;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
	b=k+9zINpMnP3M/a+viQQoReqNu1TFs4hmiKQ+Ya6rBOzEpek0Z20uMWoFPuCreK2eY0Ck
	 O5qZxzEP0SMeunQKO33L1cpmmqG3L9oXuH0WHYPB+xBPFHOA6eB4uP4vr0pagGkAwkl4A
	 +6nwyjpgac49mQIuDU9lEBa3pherNKaQh55hV+grj+ov3+EedyIP+Htu2aucaLIVz9qXY
	 Ng4baNypB5UqkRrgzxj3e6YB8VXJrmqIiUBuCt7mnbUjkrSic/9sGv3GibqpLzawCZVJe
	 +mRadhsWfFjJKihh2vd+HrUXVeUTf47IT566cnwKXn30/LjtKewiBvtfHvx2fk67puw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2UGmHPr;
	arc=fail smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1EB8F606A32F
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 09:19:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1EB8F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2UGmHPr
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so1042521a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 01:19:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796375943; cv=none;
        d=google.com; s=arc-20260327;
        b=QPP0MRHgnEMAfZBJUOZ+MyYxOKHsoveD6ClZIH1cMZWkl4YnXxDPL9j18NHaVQNdl7
         9gudiPxFds1qXOKF9NpZKppANrnerxCeup4/8gYAvaTOTqbeWPK1Vw1kNf2WT0sdFp/h
         /gW6MZr4Zuksy7o3ebTiCIRYWqnq4l+8RHTzGWb2l2VzyHP5u19D+KbU4vWl6zRGfC9w
         IQaPa01JjZvYpU6YDumVAPRRNz3EBQSip6VEQgVcLpVuyuPto3do6rXVjbePlbGFxTk8
         pwXjEqxsuGo/j7/+QrEoaQUvnIEWKsCNQakoIVONSeWWqWM7HWpqTwPglA64PslOEh6k
         La0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        fh=ENh/Y8eaphbuJil5AXIcnivd8B+mYUSuZuZijuYKg3s=;
        b=LVWoAp5DGaQWPSOjye5YGOVuQmQ1yNinfpRdd9AXyd+Rq2EA/jSHVHNQoO+wwhtliX
         EfMlku2mcs0ZPg9tP5oLHPqDzQf/+tVVE369oCYy2kLlTRKmigRG7v1+dDoeNZZGsdAZ
         f15iBonIKPQRP+d2qhzUoDI+Z9EOVQmQnKlaPZAUqw0v9FkZUuBrDCa484jiqhgVdr+2
         zwF7sALiU70awr/6fy9NgxY8hVE9XEfcsITSiUS0fiRHlr9d1Gj1wVIh6/WXamr1JV+4
         GUBfoYHCuyKy6YZ0DEu1ZnxpeeBhx2A7X7tqgOs2R1JsUoPO9dNDJRZ3Rl2gtOBsTWn2
         7sbA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796375943; x=1796980743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        b=g2UGmHPrL2NV/nC1A+aTMhwmNrTeaC1UIUEXXPGppxxZgwcgPkEMUOb3aebHnpiJ6E
         Ah6aqY8xHjXCAbmgX0X7+wJEIt5GnXZp2tmE9Nr8nvEttVK9Oc9SkD7OMcQcfCwAtt9R
         9Rn8oZZNN8qthtghpg2b1RbsRCySGhYrirptjjzh8p5IOcTg7mTKCTGKaV5FL2EfQsht
         d5ymi1W1LCh6TWZSZWn5F1fPVbALCEd9vqPADrzdvs2HjrdeWencQqezcWbYa8SnJndX
         jt89JK2IUYNS6m6sopUAcZDWB27Grb/dtfxM8xznoasAW7RiFZGXQLnfFtiZ172UuvH9
         KqeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796375943; x=1796980743;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9ojOxgU69py/fbQI9Ii8qG+WQ1cyUwNEFaIpbxt/7HM=;
        b=n73N2yXjHFWXY8L0OAUqtHHiv1MJpPlNzKYNP+O930lKWOEp2WWUEkIBH8P565V3Se
         0d+A9SOtuz3WQfUeK7l3+rA66MjtAvzjS/VJvpmYhqqPZ6l+cKlB11yg131ualFVl1x9
         Eaw1rSaRzdTLDnGHSaXj8WaQljN1wdo1MglarRRym/QBexT0bEDAP+eyFT7ceRYFWX6a
         0uOSGjApkLojnrAcVHjTetskVzLlTEYeuyQGYfxzAIsMERRvLxLFc4uQKNHBo1dtnTBv
         x9cILbWdTmnD61N/Ga91yJkbI3nzQjKLUvEoims5fBUo4KGYRx4kqbCK4RscdWFBeUSG
         79Jw==
X-Forwarded-Encrypted: i=1; AL+hErGtJoNoKrR1btcsWsKPtklKQ41QGlM1Gnn7vrnL6HGql7rYRcA8Id5EmyL1shUHlilkPiqE3/CKEA6tdVY=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pnELxoJvYb/nsB9QPhMPLBrmbgoUrQEsu2vogoMwWLuCiFK4s
	2ZiuoGsVMzoXCLvv6BquwnAGEjI/0Db+wMWlFVdSV5GzrPKNMRTYVFZPiGNcZS57VUa/dVElVh+
	eCzh87z46kKKME1dwDBF6ODZ3Z3misS8=
X-Gm-Gg: AZFdTZf8B3+feH83EjS6ydRgUQfnYwWeqX3Kuhq5gwKX8qN9X80gDWeMpEoVV14V2xU
	BnFCndaetFR4BUR8I/vT+vi7gneaBPdTCXOBAjGYmIK+LgjSntF/SE9BJq/fiUsHXDY3RK3PGou
	Ss5tZ2BGOqfMDA4uKAYbcTsy/cxdQHjKq6w8U4xb+lj2wPHC1YWQ+BD8ocZ8la4MHqdcmr8H84S
	2xUiqu0w/MaB4HUjbE8WnVX9HI0bnb6F5CtV5pDL6XLH/4uXmDZKUHjI+UcdMKQCsSWYFTyCYTq
	PU+qyBaq2F9gzmWZcE8ESZ0ZxVdKyvE2XYkA7xc/CDOS47TZb+RiAkiM6bgsR90D9TAVu5FumzH
	G0NnqU1Dfn30r2zxd1LBkMUJ0/lD9CQVv9Lyc/Ge+cmsWssJuReTg7a6OgRZV477G7Tr6d75E4i
	w+8cE5o4zF2wAmuGk=
X-Received: by 2002:a05:6402:1f09:b0:6bb:2a86:1a31 with SMTP id
 4fb4d7f45d1cf-6bcc0c4d0damr812737a12.13.1796375943139; Fri, 04 Dec 2026
 01:19:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202215427.798262-1-koray.fra@gmail.com> <20261202215427.798262-8-koray.fra@gmail.com>
 <CAOQ4uxj8apXMryrEe6rxr3J-GxkosQi0_bswBebe=+Q4Nwr2Kg@mail.gmail.com>
 <DNBG4CTMANHS.3R8P5B5RXPPKW@gmail.com> <CAOQ4uxg0uUY8WAS8gZtmVwdkVNwwVt+wknYh3OxCmD89SyOc=g@mail.gmail.com>
 <DNBGY6MXWJKQ.2CUSAV3EEWYWB@gmail.com> <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
 <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
 <DNBHRDG9W7P2.3O58E7BX732IA@gmail.com> <CAOQ4uxgDr2ENDzRN8CpOZw6VVvr7kLbFjw1qaTtN=Y7pn_-P8A@mail.gmail.com>
 <DNBIELTZPYTD.3DYIH3G2S1GWY@gmail.com> <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
In-Reply-To: <DNBJCCVIF3ZQ.3TWT8QZBX62DS@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 10:18:51 +0100
X-Gm-Features: Aa3M54oG9cD7ZXaSqKq3H0vdKsrSGJldKr5NNkZxC5hXQ5N1LIsJOv_pv39dmzE
Message-ID: <CAOQ4uxi46-TQ5LG7tLH9GEoepfBnWmBTb4EyXB0__69eASjpVg@mail.gmail.com>
Subject: Re: [PATCH v4 7/7] docs: add fileattr API documentation
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 1:52=E2=80=AFAM koraynilay <koray.fra@gmail.com> wro=
te:
>
> On Fri Dec 4, 2026 at 1:07 AM CET, koraynilay wrote:
> > On Fri Dec 4, 2026 at 12:45 AM CET, Amir Goldstein wrote:
> >> On Fri, Dec 4, 2026 at 12:37=E2=80=AFAM koraynilay <koray.fra@gmail.co=
m> wrote:
> ...
> >>
> >> We are talking past each other.
> >>
> >> I didn't mean to remove any INFORMATION that you included in your
> >> docs, I just proposed a compact format for the same exact
> >> information that was in two bloated tables inside one compat
> >> table, so I ask again: what information is missing in the table
> >> format that I proposed?
> >>
> >>> >  | ``NOCOMP``       |   -   | RW  |  ....
> >>
> >> is a non converted old flag entry
> >>
> >>> >   | ``COMPR``          | RO | RW  | Compressed file flag.
> >>
> >> is a readonly converted flag
> >>
> >>> >   | ``BTIME``          | MRW | -  | Birth time.
> >>
> >> a masks only flag
> >>
> >> What information does it not describe that you want another table or m=
ore
> >> columns to describe?
> >
> > Ah, I'm sorry, yeah I understand now, that makes sense.
> > Basically it's "concept" "xflag support" "flag support" and if someone
> > wants to see the actual macros they can just grep the concept string an=
d
> > find both, right?
>
> Updated: https://koraynilay.neocities.org/vfs-masks/fileattr
>
> What do you think?
>

Awsome!

Things to improve:

1. The order (by bit order) makes no sense.
   I suggest to order similar to your seconds table:
   Start with BOTH, which are likely the most important,
   followed by XFLAGS only, followed by FLAGS only.
   Those are arguably the legacy least important and when
   a legacy flag is converted to an XFLAGS it goes up the
   list because it is obviously important.

2. MRW: Read-write only with masks.
   I know I suggested the name, but now it looks a bit like RMW...
   It would read better as RWM (Read-Write only with Masks)
   and would look better in the legend.
   I am indecisive about the desired internal order in the table for
   XFLAGS-only vs. MASKS-only (RWM). With PROJINHERIT
   being the last in the BOTH group, this order also happens to
   place PROJID just below PROJINHERIT which is a nice outcome

3. Some flags are implemented by a single filesystem, e.g. most of the
   XFLAGS-only flags are XFS-only and HUGE_FILE/EXTENT/EA_INODE are
   ext4-only. You already note "(XFS)" for REALTIME and FILESTREAM;
   please do that consistently for all single-fs flags, so readers know
   which flags are generic and which are fs-specific.

4. FS_RESERVED_FL is reserved for e2fsprogs, it is not a file
   attribute and has no place in this table.
   The "Reserved for ext3/ext4" comments in uapi fs.h are historical
   bit allocations, not descriptions. INLINE_DATA, HUGE_FILE and
   JOURNAL_DATA are real attributes, describe what they mean.
   EOFBLOCKS has no in-tree user, so it can be dropped or marked unused.

Thanks,
Amir.
