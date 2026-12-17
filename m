Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797531344;
	b=ZoTh8o0xjH5Qi0/gmcbnxntxNicK6DMaD7idWtq4w8QnPF4Tg4o4Gz2X5hldypLfH0/p
	 4w/cdNPy883KapgJ0ODAFVr8fy9SlW6Y4ZGB5SDxCiHVVUxKOkB7pgZ+pbaERdFAdxBGs
	 /bWJtsP8aMjJBHYwV2K1pK1DOoe3bmVZWLN7ldUKXdMvro/OaDRfklSjWQeFa8y30FTwc
	 HBD2JO7c6+wBsgAFlJVywZLS/UcMiD+JMstblgKBTFBC0gayZWjVoOE+MY0PsegzDnsHl
	 cEpHTPjwDyxhXAv+EKwfVlvyZhisLj/xfhKYAnU6Kom31b+tGJKB535A/MQ1j/LcaFQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=IuxF5KgUKpbto95aWsHRADSOUDtrTTHhS0ndSRWYeWk=;
	b=B9Eim30N8n7aXEcW9KPlnZAjRkyMY4UN3NarDulJCnQGzk8ug++fVSyusUHmOhLQOWEp
	 wIOZw489JfIp2YZ2veOobKxanYA9dW0G9jR5bNxU4ALDwibzR6AUqkUWJmaQC0cAj3cJr
	 JjUYsJsk04OmpIi0aR8zlVQVwNl22JpGFl4SkQtzv+5kkSdAXH97IgBnBUcUthKUvVfBa
	 Yt9Yq81WGyby8z0rHWLZSJO2abrcdjvAff8ZiXLpV44ghc8WyksdBt0T1+g2hEKpkh4Uj
	 iIRAfpfz9aZ37mSTEnqlvyio4EiimSverH0riUqmNJxYJy+jNuLUp10CGsTpCUvj7ig==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="f/KJKbpg";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA48F606A329
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:15:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA48F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f/KJKbpg
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94c9138f7edso115883485a.1
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 10:15:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797531343; cv=none;
        d=google.com; s=arc-20260327;
        b=Q1UJ16gI3UJKppslhZ/8P6NHgXlJIbgJ2EBH5Xn3E71SO4glnl8e5Y/DTIy2DKk6XW
         3o7UK0Wtqu7Q+VsO6EeTA0VO8E9TAVgB7R6tIGMc6ycXFWM2JPwgzZWdENb6chIo36+I
         XBu92b1mIBXr6uOWeMFo+sXi9hUm551huRB/YIPNc7vaiQroWq1ZC9fx39bPzMGgTUrY
         faIls9fSemXW1sQtA9vfp7RJrUpz5v0T92+XN3voH3bq0wlmzpw2X80nNXDjfHtHAUzx
         duippqGicCbkErv5LIZg8BIzmdTGICiqttZ9LpJjJxAISkK14k/KfJx64g//voLekKEN
         LPDA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :reply-to:in-reply-to:references:mime-version:dkim-signature;
        bh=IuxF5KgUKpbto95aWsHRADSOUDtrTTHhS0ndSRWYeWk=;
        fh=CJUK/yp3nbahGabxT13MaNgDB9QDPVv4gswhNY260oM=;
        b=J9twFwUr8RmGx/TJVfKG80gZjo844hwqTAx1PJx+V3HP6Gm1MYi4YH+TGhBaNSTVu3
         eWJHpVHOcywwfCqxQIRNtXRLuIsV8tZQyETb/r2CPR9Y5fSlJXOQVRAvUHBTAQGc9Lhi
         nwn4TG3sXa68ahrjpIuCgkMPJT+Skt9syYZW8Bx9CRgDi1jlic1RZpi9dKeZeyh8tFV/
         YKsReS3aVlXmAmPj9+2lI+nboDtWAIsAUo+KztPOt67cY2SuZkq7yEnAysDCyXXttGKV
         +sr5J9X1ok/aTLskaWBfujwWLMvvczT/AobgxghlaRKNdneFDgaKKM6wV4js/XFS2I8a
         1rlw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531343; x=1798136143; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IuxF5KgUKpbto95aWsHRADSOUDtrTTHhS0ndSRWYeWk=;
        b=f/KJKbpgTRXgzKOlmSJuy6zqnlvqbddOg/+Wb5ufgS+fSGhUH3cSWDUJ5AYszVYhh1
         UhpBPTVoSBVlGVYzSB/mw5bxqiewL7abTpvtndWVaQbaASNRyhwYcVWazkJMdyYrTQdf
         dk9qyT2XFOoM+b/gH+4hn/+alwC8jXPnyUyEnUNA6DJ+zwJsDDdWRHCLdvG0U6CZrs7g
         WmfHftKx+4QOm82ETKN99cVH+qUVsX7aZkWnguC6maEEUDpwOnz1eTtxYr6MBSD+YCDm
         lTHF232EV1HC50YApYq9V9ObyyEGA9p3a5oZjJ4boHzCwbx9qryqogGiCWJ/IhmSFgS+
         EmQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531343; x=1798136143;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IuxF5KgUKpbto95aWsHRADSOUDtrTTHhS0ndSRWYeWk=;
        b=lJLa66k7a9pmxJdnX+OIQTvjGb9KEGRdxoAfyxVi5CKpArH60siCXpCKis3k3pvj0G
         Cj2+tg8YaWJMLzzVifqtx2UKQl8UfsXFxZD5B8Hjijr9uGWN3qgLVton8tag+MRwgvlf
         Qqm/GkMCrUFZQYEn8ZLqBAV//cD9DOfkfUfUk2TUVluQ1njtmapGp/4UitR1E0kAkwTy
         oASQ+gDFl33xke9+J4UaT5ldAq4xxkX8iVA2lj0MXqmNHFGSfYhVBAeA/CIHpqpE30nJ
         yPMGfFMlwVYvLz3RpH+G8JZfOmLzaZ7q86jxP+nNKUF0wAGQdhcHZHLJigbO2FpQjMbn
         p2YQ==
X-Forwarded-Encrypted: i=1; AL+hErHdt4Wb4BdwTY2lVbqDOCM6UTKLq2POGTPtsOU7qpqenqMuFv9fMdXZuh3uy2KamslutVRiTxDToYT9FaU=@vger.kernel.org
X-Gm-Message-State: AB4q+uE8rp9naGQkDB7FEwM0wMS6hxYARjfBeR1W7yCuaX2/Jppx0h5S
	oao829rO2mTTUNA0fe/genZVVJDYotvxoFT0nw39/NM1kTNl5ye1Cqx9y6LM5H54z8KTrxlOG4o
	6A81DA9VoCyrAbSTfQF5I8/WvQfAIPAA=
X-Gm-Gg: AZFdTZfuXB/3UmDXp8yE6L7K+DUs5oaty9Oc7SRbI56WgUFmtZp1KmyZELlG+4cHHnz
	jhvcIwpuikVw9zVLM8YyCMzlBYuv9fukRHQSxZump9w0DpGJB2UvK3ZFgiOde3mT6II2IH9hPYm
	oPmOjIuJLPv5MEbOnu2GG5Kc8fbNxOTVmzKpezSd2TSC3YYYXAobN8OC9vl8FzTtzxM68kU6XrS
	BiZ8mmeFEeEYQiguBwV7UjcrmJPn44ffiaKfBjgQLx0RvW2WltVcHvf093PTGA3j5FIQMJ163zB
	Ui0eOXn42PT9BjGroOMQnjsg4n8m+hon0JqFZiNODwG1vJ4zGjDZRMhxMdFTo9EO1PIR6rTT82A
	D/VpXbmd5JtU/jZy+ph9niWv+x+tXh1v2YLuvhKWhIHU8po7ov4GjRMdDduvRZqAi/+KaZhAsJR
	IltfVMn2Q1Zatx
X-Received: by 2002:a05:620a:5408:20b0:94d:4e7a:fe6f with SMTP id
 af79cd13be357-94f126c86a9mr371193985a.65.1797531342726; Thu, 17 Dec 2026
 10:15:42 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217113808.16536-1-zakinko@snowrabbit.org>
 <39870f9de27903fdb6a6731ad691ba0e6e4ad33b.camel@kernel.org>
 <20261218-acl-reply-jlayton-1@snowrabbit.org> <CALWcw=EWkgPGdg2tAU9Egj=3XP8awv8G6jf-BsfGwUGkX3AUvA@mail.gmail.com>
 <7307fe2f-22b4-48cd-8e89-53cfb8110aef@app.fastmail.com> <CALWcw=FvoUpC_4RbGSeSDTW0-czCnyuitnYv4GwJyjZM-6=x_g@mail.gmail.com>
In-Reply-To: <CALWcw=FvoUpC_4RbGSeSDTW0-czCnyuitnYv4GwJyjZM-6=x_g@mail.gmail.com>
Reply-To: mjnowen@gmail.com
From: Mike Owen <mjnowen@gmail.com>
Date: Thu, 17 Dec 2026 18:15:31 +0000
X-Gm-Features: Aa3M54r7Z47bRLexUhtxAYRf7JxmvOIHO3K_8LOWDLbuRiGYrN-r3Co5NjM9NS8
Message-ID: <CADFF-zc6WX=xjb1QkzNsJ8UvjmZE+M0zVpH-Ex0KE7sB9hpdRQ@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] NFSv4 ACLs between filesystems and nfsd
To: Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
Cc: Chuck Lever <cel@kernel.org>, Showta Ishizaki <zakinko@snowrabbit.org>, 
	Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	NeilBrown <neil@brown.name>, Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
	Tom Talpey <tom@talpey.com>, Christian Brauner <brauner@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
	Andreas Gruenbacher <agruenba@redhat.com>, "J. Bruce Fields" <bfields@fieldses.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

>Are you reexporting NFS from a 3rd party server with nfsd and want to
pass through native v4 ACLs? Or are you doing this to get access to
native v4 acls with an out-of-tree filesystem like ZFS?

FWIW, pass-through native v4 ACLs working in the re-export use-case
would be awesome to see!

On Thu, 17 Dec 2026 at 17:48, Takeshi Nishimura
<takeshi.nishimura.linux@gmail.com> wrote:
>
> On Thu, Dec 17, 2026 at 6:17=E2=80=AFPM Chuck Lever <cel@kernel.org> wrot=
e:
> >
> >
> >
> > On Thu, Dec 17, 2026, at 12:04 PM, Takeshi Nishimura wrote:
> > > On Thu, Dec 17, 2026 at 5:41=E2=80=AFPM Showta Ishizaki <zakinko@snow=
rabbit.org> wrote:
> > >>
> > >> On Thu, 2026-12-17 at 14:46 +0000, Jeff Layton wrote:
> > >> > It might be more palatable to do this with export_operations inste=
ad of
> > >> > inode_operations. This mainly be of interest to nfsd anyway.
> > >>
> > >> Thank you for reading it. For these three patches on their own, I th=
ink
> > >> you are right: nfsd is the only caller, and an export operation woul=
d do.
> > >>
> > >> I went with inode operations because of what I would like to send af=
ter
> > >> this. One part has the VFS present system.nfs4_acl and its dacl and =
sacl
> > >> siblings from the same operations, so a local nfs4_getfacl sees what=
 a
> > >> client sees. The other has setattr_prepare() ask the filesystem, rat=
her
> > >> than the owner check, whether a chmod or chown is allowed when its A=
CL
> > >> says so. AFS-style directory ACLs are the case I have in front of me=
:
> > >> there a writer of the directory may chmod a file it does not own. Bo=
th
> > >> need the inode, not the export.
> > >>
> > >> If you would rather keep it to nfsd until those are worth discussing=
, I
> > >> can rework this round around export_operations.
> > >>
> > >> > Quite a few sashiko comments on this, fwiw. You should probably ha=
ve a
> > >> > look.
> > >>
> > >> Thanks, I am going through them. Some are real, the ACL cache on the
> > >> client in particular, and I will fix those before the next posting.
> > >>
> > >> > The main question I have is what your use case is. What are you
> > >> > planning to do with this?
> > >> >
> > >> > Are you reexporting NFS from a 3rd party server with nfsd and want=
 to
> > >> > pass through native v4 ACLs? Or are you doing this to get access t=
o
> > >> > native v4 acls with an out-of-tree filesystem like ZFS?
> > >>
> > >> The second. What I want is ZFS with its native ACLs exported by nfsd=
,
> >
> > A similar mechanism has already been proposed:
> >
> > https://lore.kernel.org/linux-nfs/20260224192438.25351-1-snitzer@kernel=
.org/
> >
> > And NAK'd:
>
> Which mechanism, or API, would you recommend to implement NFSv4 ACL
> access from nfsd to a Linux filesystem then?
> --
> Internationalization&localization dev / =E5=A4=A7=E9=98=AA=E5=A4=A7=E5=AD=
=A6
> Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
>
