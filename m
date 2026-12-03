Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796340596;
	b=r2sLtXD/z5J4VN5OpRLIBJOL2lVXP6f0qEYERGzBr/dW8vwvD9ij4vWT12miuYvBzIFN
	 5FSxNhyPAdscxWLOaVlGLl3Q46OFyelmPgHuJU2aTWSEdl6hHQw098rfmoPBKJ7uBzXTh
	 xqWvCAV+aLxMofdOXbSRHQJHPybHAUG9wcaD+798w73KNdiqhCxqdiHbl2pFhtFIvAxok
	 WH1ljy/4VxbVd3yF63Uh8BlJ0qic2JQWHoCxXwyGRulsOBdnBvcv9xwFVOR0EOp74kQNT
	 4OAKELNLNFh4R6b0Nv34GFn0mj3PuvKm4y+O9CKy5ipHyPYBiGIjqypY2wW14L00MHg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796340596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
	b=wbCUgrf0VMMguHJrap7lt9pZ9q+XP/K85b+wCQ5au8XkOjW6eDGayMG4z2FzteCZwFEs
	 o5KbGi+8x2Ydi/Y2bJ5PTdtVx0MWlKnZG7HmVsKqIvcW8550qC6cAp4MN/P34sGiOrqQt
	 cVctbjeBQ9MHUF7+HTt02Lnf30ktGjnwnASkwqhuAUPtbU6idre7N+rOiOjTRyB0cC0E7
	 ONtTbjf83HOl+XdToizErlgBsIqeKDfohNHe+jOiM5MsF5Wdhk41kmGg1ckzrnvL4pSqe
	 VJHMqxVhVBFf2Cy0qCUZ/dt3JQMTkNhprVsbaaRfkTLTlIypO3BGo5eKZliGkTEVCIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2Wy1s6o;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C65B5606A32D
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 23:29:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C65B5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O2Wy1s6o
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b87a1a2babso2467015a12.0
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 15:29:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796340594; cv=none;
        d=google.com; s=arc-20260327;
        b=bKgJveTSeDOGPP96/9+PSBTHqXo4nwqge6t53E7kLi9Vnel+6/2O8V+ioGegxKHX56
         KUN1S9Es9CrLjnj2U+LMr14BGmYBmviWNDeTV/C8FfwoWwmjFVdXqFAz2zv3QcNsbrUz
         4DC3GeKbyC5RprbfMMdDEPZtFR4d9w1i7Dol7+zTOTms2E5v1w+otOxP+jh1vZT9FCop
         4lCAZj/k1sCBXFAh1pQ3pamAg7/7CUPLPdPc1d2VgStYbKZ8XkTMJb+hJwnvReKGTsNS
         XTY4qjU4vlTn+6vZsIc1aPZdqCHFRuoHWlPMRVnn7nA1+vDvQ+Bl0mgx0nukOfYxCJOf
         REFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        fh=lXvjxsL1l73Fogfg5bLhq8WM160Zg5yk2qiLS2G/Isw=;
        b=p5q4LmwiTPTUzDkzLAOuW4oAXb2BlXLwJVoMffkSVuGos1dzPc0r3eHTpmM9l4YJCl
         NxneIAtXTaWVwCQM/XWzTdQTtqA+H/4d2qacrr7rG2EmbbuWAG3XaiYp6A39YWoCUrMJ
         tQQqRpKwLgUVrso+zJo/yLASod5g7kk+NoRsjNKfKEE/s2mmegUViWxjuE4HY+EWAb1v
         hm4WA6BVbjFLkXanOP7Zo+NwnmlMdSmGpve8CPwo/c0yC6uIqTDIpITskz4ZDYVN06O2
         GnJE07r9rZhsKTIoMVuoiFuoQc34jVSP/TEynqMz4/Orrka/0QS0kRIBbIxMTAXEyOGy
         9R0Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796340594; x=1796945394; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        b=O2Wy1s6oovfDNveQErqIF9d5+DmhZYSSsdVjzVT9eChor3MRNILzpNtyi1FGgdX0sS
         DDOVOf3KgXISZrcwuHgNYGdpM+4zJsCBK7oSmgGXgmByUHdHYUfx3h/HNmtG4JZZFIaB
         7jBAeNDxvNF1RLPNIkjNvNt5bLDNRKShTFAh8CAC83YuQYiWfks3C7nGhObSPQ5I8ldH
         m8C9V+e5o8SIl1Rn5LtBjg5vwiraV9VREerYYJMVrywkvnQcWpjA1poz9h3CLRlVVn8+
         7htOVK47NRwBy/Pl+B9oSzS5356+I9S9H6Mh1ceNEPvOSN9u6sOHJNOUzNuzTKj4Gi4W
         Az8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796340594; x=1796945394;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0mpWCeR+Q9oeLUq69Z1ShlSQcvglWrGRc8HOdaWsg5I=;
        b=IxrkfwAjVZphbF2kKzywiB6QcLCKRUp3IfUl7F5oMSf56iCJh0sKN6BYXsIH88iQHk
         acGBD1ocv7nq4J/1fpBwBU2EuYZ+aOAS0ewzX1vzxv2MsHTm5qAgxtgltBoZzcXa4YVv
         QNT6Nde6hUWINX8sn0NiCtcY4Pc+U/1L+l6D00/kb8ingDd+RBXUk15BoQ3n3QZHEodF
         SYSFPT+2uc7TjkStXKSIVyP+mW1KsMoC+0wWAQs8mr82U9N85FFfZHvFazwg3mZ8mb3A
         B/3w8+fAiIRkFoEKVLSKGyAG/4K1P7rhTcMeKn+Ymtq14CeRIZQirYcLcmvcK3slNFPB
         2big==
X-Forwarded-Encrypted: i=1; AL+hErHflvlDpTtrPI/bTsQL9JZGmh+c9TNqwUqiH35O1SuuREriOSONE5yFPH80m0TMoeKGmQff6W2CF/8BJ2g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+L6gllsL1JF0TnpDlzpBrx69z+4T3DzVaKViEwIHdzp1Jybqu0
	vyuaXwdNsqVDLfqdvNoEEbC+M6N5kpkwSeaL4Ryf/4rxajYL3+f7yriSiFluY8RIAP3qiQ+3YRv
	YVJVk3KfqLOhHxEsUbg1Q5QN0Z1mfT58=
X-Gm-Gg: AZFdTZePv6IssdUeFfOnU5OTWkoG3vecGs+K36BX8qDD1/BuynhpySwoGpnsG2DDUJt
	gFGu+bUbEPoIo5NqDY+8+f6gwJmJMZpquFWvVXRwXOry0+FrLTNdbZI7zgfh8cnUePm87vd6yxw
	UNRvKi5YpyThwbdEHHOerZ7Qu8hCmzjo88Xfdxutf4FPRvnYVzN2f9pIlsaasWqlh+saFQSn05J
	WVgV4WSAKfqRfC5uj7UmrU2ITnR690GPRNL3wO3B59FvJluA7EVx80bqJdi+t+Jot8m59+g6Jio
	/46vcGOPiWth0DXgKnZezgjS4kUAlHqof6qTogEAdFhiDKgZ0OmLKMw0EvQtTEwYzfklyMckecv
	qUFR6bz7L9EQxlGWk6PBZMadCCiyct2joCYiIOa3ussY85kD1Fb6VEO5BQGakeaJhtKT2qQ==
X-Received: by 2002:aa7:d597:0:b0:6bb:20b8:3c4d with SMTP id
 4fb4d7f45d1cf-6bc9c465d8emr1701287a12.5.1796340594326; Thu, 03 Dec 2026
 15:29:54 -0800 (PST)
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
In-Reply-To: <DNBH43REY8LD.3M3FCVP415K61@gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Fri, 4 Dec 2026 00:29:41 +0100
X-Gm-Features: Aa3M54q8eDbaNIfUxF3EMJBl4UDGcttQvEV1lrcjFz5DYdtfaMQY6DF2kqA6SSA
Message-ID: <CAOQ4uxhTgXAvinFnbsdt2XkBiBXtJUXUk4X6XSu9Wpg598QaYA@mail.gmail.com>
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

On Fri, Dec 4, 2026 at 12:07=E2=80=AFAM koraynilay <koray.fra@gmail.com> wr=
ote:
>
> On Thu Dec 3, 2026 at 11:59 PM CET, koraynilay wrote:
> > On Thu Dec 3, 2026 at 11:52 PM CET, Amir Goldstein wrote:
> >> On Thu, Dec 3, 2026 at 11:20=E2=80=AFPM koraynilay <koray.fra@gmail.co=
m> wrote:
> >>>
> >>> On Thu Dec 3, 2026 at 6:45 PM CET, Amir Goldstein wrote:
> >>> > On Wed, Dec 2, 2026 at 10:54=E2=80=AFPM koraynilay <koray.fra@gmail=
.com> wrote:
> ...
> >>> >> +|                        | ``FS_XFLAG_FILESTREAM``        |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_COWEXTSIZE``        |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_CASENONPRESERVING`` |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_PROJID``            |
> >>> >> ++------------------------+--------------------------------+
> >>> >> +|                        | ``FS_XFLAG_HASATTR``           |
> >>> >> ++------------------------+--------------------------------+
> >>> >
> >>> > Still very much not happy about this section.
> >>> > How about merging only some of it with with XFLAGS table above
> >>> > For example:
> >>> >
> >>> >> +| Flag Macro                     | Hex Value  | Xflags mode | Fla=
gs mode  | Description and Constraints                           |
> >>> > ...
> >>> >> +| ``FS_XFLAG_CASEFOLD``          | 0x00040000 | RO | RW  | Case-i=
nsensitive lookups.                             |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_CASENONPRESERVING`` | 0x00080000 | RO |  -  | Case n=
ot preserved in directory lookups.              |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_PROJID``            | 0x00100000 | RW |  -   | Proje=
ct ID value flag (VER1).                         |
> >>> >> +|                                |            |        | Updates =
require ``init_user_ns``.                     |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_COMPR``             | 0x00200000 | RO | RW  | Compre=
ssed file flag.                                 |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>> >> +| ``FS_XFLAG_ENCRYPT``           | 0x00400000 | RO | RO | Encrypt=
ed file flag (fscrypt). Read-only.             |
> >>> >> ++--------------------------------+------------+--------+---------=
----------------------------------------------+
> >>>
> >>> Oh, yeah, the 2 columns for RO/RW are nicer and I can add a column so=
 we
> >>
> >> Yes.
> >>
> >>> have "Flag Macro" "XFlag Macro" ((I really don't like "Xflag")) and h=
ave
> >>> only 1 table instead of 2?
> >>
> >> One table, yes.
> >> Writing all the flags there like this and their hex values:
> >>
> >> FS_XFLAG_ENCRYPT | FS_XFLAG_ENCRYPT
> > (Assuming you meant FS_XFLAG_ENCRYPT | FS_ENCRYPT_FL)
> >>
> >> I think it's just silly and has no place in this doc.
> >
> > Hmm, can you check how it looks? https://koraynilay.neocities.org/vfs-m=
asks/fileattr
> > (don't mind the unclear writing in the note above it, I haven't read it
> > manually yet)

In my eyes it is ugly, because it looks like a page from a spec, which
is not what
this doc is about, but I can get over it if it means so much to you.

How exactly is this:

 | ``NOCOMP``       |   -   | RW  |  ....
 +------------------------+-----+-------+----------------------------------=
---------------------+
  | ``COMPR``          | RO | RW  | Compressed file flag.

Less informative than your expanded form?

As a design/overview doc, what is missing to you when you read this?

Thanks,
Amir.
