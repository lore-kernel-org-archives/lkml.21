Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797528199;
	b=yReZNIWGwWpzH5REKiJGgzG3GE5zAP4r+FB+Rul/GEXB4CTJp8T1qgvkXL13PMSiuyn7
	 jMLvqSx16fsxcc43sGYmNuE3twJLYwdJlC++y+4IJgR0vqkklnu+Td+k+pL0TuQhPpK8D
	 JUQ8898jhzjgwU3QXwKJIcRF5He4mATWXxI1kYmZ3r0qXmhFCkioEabEALxOPt1BtyKeX
	 AxHKTNludekcQDDqiZLKB31NmkCmpu3k0d5x+qTtKAeyKjEOm1mdu1CpjombjX6wZGP0y
	 8EbtJWVMHAuoACTuanjjtvTg1SffacjCH3OYQZPqDefznYBWvsfv30P55fnWDntRTPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797528199;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rdv7lzPUJX60V10LaS3ZJtaxrxHA+eVVRMKSsqau/kg=;
	b=UbpnbDF+ikqiadZl5L/hDgVZ8qUzHRJh3eN3VwLk3WthPNbsKNrUm+9fXVk+5E2+IWK3
	 wvGnsKxWIjQTd6xUQP039O1cJjfkxsGdRbrHBLQrc9SvdtVBgLhKS/r+9keWO3UT2+h2O
	 lv/SB10BFxY3VBKpX/dEAUgfKV2z79YUZSYqwujJbeLNmikORVtF4SuUjKmxsg3bdZRD2
	 GOCoSqgGk0Mg+P8uXdiIGe86t8Bg8SsmrAmaaQF0pz93n30DKJcVdgOE5gxXr4FZCFSnI
	 VyeT81qVhwVIEhO/T3oayCKqi9DC6hkAkvStRy6k9FOe8nD++ALhqzWBNR8UKMvkybg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWJNezbh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE305606A686
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:23:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CE305606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iWJNezbh
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c567aacc198so177806666b.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:23:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797528197; cv=none;
        d=google.com; s=arc-20260327;
        b=O+lAH04QUkRyejDcWOoR+55IDMvUC9eJjYENQf3q0JGF4WNfQkKP+dNf1fDTXxw/mw
         gOTpeTnnD82sv5dcXR9nJrAvUU71D7BBzAXNBg+ap1axyNv05i8coxhmfuZtaUopwVEm
         EgmSDYtyTgEYmT7vyTNXpmrtB/Ohz6fLZ01/GrVplOgZKxqrKvoU5fp0C1Bd3iCfmk75
         KIVdPia1Q76A3rkEnUVIVce2MlqQwCVG6w4XWzR/cHXygZSHPlavZwTkrFniGwSF4iMf
         WWXsP2xaCE9+GwYgEnKqrTrI6xFndKOLgfBczKHhW/ziJQ9K9EWs+2co1Kqr7QAGBfsS
         Ymhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rdv7lzPUJX60V10LaS3ZJtaxrxHA+eVVRMKSsqau/kg=;
        fh=bJm++UxC331a7J+yfcLQyccacwej27Jv7T+Q8Yz050o=;
        b=TgQD9JuRNvIOBGP29I56R7/sDC3pMV+XwzwSxKZRYEHKR1hCs0wii2oJzRb93cgiOI
         wEpYKlx7Eyjs0Wvu0hLmpHaxiLIuurgotl8M/frdh0KJ49wYqHDa9ogJXkxP8JJw4csm
         ALtS0rC8xEcTghDUDVFUxubWVzboAc7ys6lo6vpdFURM8sI46XA3vbusjIgAqCUHQe+f
         dId7GMoaA4tpiUChmeNUGuMd4FvjjFt6ZbbBPVBNntM76USlwdJX9a9GVD3nSUrpbjXt
         OFNYwB5GsEzfxNYqgdKbjVpGXJ4P3jqycYa28xebVT6RmddugauPeIzMPsEf1PKDgfOP
         4BOA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797528197; x=1798132997; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rdv7lzPUJX60V10LaS3ZJtaxrxHA+eVVRMKSsqau/kg=;
        b=iWJNezbh0Q0PvA8zA2noJUwYbn8mRu8pLxW+NzjK0gXePThvq/ml1BZ6YmoAHjbexI
         qSGms+OTKbc5nEdXKa8q6UyrjBVP0uQYXSY2A9DhpHeh/WSeAtl4bNM5mj//zivXWSDb
         v57JnT10AEbfdS22ZQlt8CDCIibk9EB/PCiqMI1AS8yvFXGwfhRuEfESY3kzH9LNpJ4G
         DoDnpNnIT6HdDPjnTdBBeZpBJkFhy6ilpFGnk+4z9Sd77uIFpIXxi2eemWrxEHcUYzGE
         GisJepWoUX9+W+kw0UQ+GYWCVRKmAI5iUxDUH54XYeLQ4Z8vrs3Hpv9iUDNzHr6mttu8
         hpXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797528197; x=1798132997;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rdv7lzPUJX60V10LaS3ZJtaxrxHA+eVVRMKSsqau/kg=;
        b=P9Q5wDZ1RqLqMaav1BWgA8rj+c0wMuIR3IbYX8knuBF4J/y54Ye8C2uVNARRNdj+gc
         iTlZOVUkXaulanLIJKQQeCPS+WDmFA781SoJYsnCJtGjha7/gZvqtPKbadPQgSAZnJR+
         G04T7/U/8hRFW/2zL6UQ83ctRHok+XR8lBwG3le2qGpw9NYkPlOC2YBrZdpB87r4viiy
         yOpv8GpAdWjrGuQurJm6iy6f68HiEPSl2Mg0JZie9EAwkvXXvw7WIkzhH3f9Y76NrSic
         VMyIT3M0EZPTcCDgbO8H0cLQpeWzP2s9y96czswnvdEP1PWGc8bmZqRRBuhTJrK4TRKQ
         +5CA==
X-Forwarded-Encrypted: i=1; AL+hErFxZHnTBUlcwSX7iwMjJWnrJOxYO7E8izkmUPCgCmki2iOdpjCm0+NUqoCTyvfIXS/NDmHKw4ccsjIqzB0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEAEyAE3gVeNdc7rBe46pgUB80+KVR8DoQbvcH4332f2jBhrYos
	r3WkVwt1SyDZbKNqXfy7EEseb/aOVGwn+DJGP4M0sOuYokB9GlDsxoydAiH0ayFu9ARYTQEU2h4
	rA4yhpz1uVjR64g7BHf1raZFz5YxPLcI=
X-Gm-Gg: AZFdTZe5LJPbBYHavkGfePwohpI5BukCkIMNn5M9+h+RCOYuLv6wmqMB715ZO7oO9pD
	asgvyTlvbNAk09yIIA4nt8xPSjyA1o3DYffmKb7orTC43Is9SbUMewLbAtU85bsIo1iP795+lfK
	vr3B7XRYVbivLGEaE5jSTXefWoQQGB5OIDyuP3zqFDvcDKQshxAbl+W1xMSkoLNuk3znf34zmcR
	KXdgupgOs4dkYnP3Z8+UYN3rcPVMX+mdfFSfhXMRBlhrWD9tvqWGtxsdRaePg0kwSjwtnrZ+gBY
	WXsmZMvKYaWffzKm/8/yufRpf0nnAJPHaN525bFmrkA0IVKOPvWZOj/EEoJvUAsXLiNhTiWMsKB
	HiojEwozUQQbLWxLuo4UvApSMX26rbwvFllT8WYBpkY1zV5PuHxRv6Yl6EHl2+PlZJxV3Vjfs04
	Arj9M=
X-Received: by 2002:a17:907:6b05:b0:c56:af30:98f1 with SMTP id
 a640c23a62f3a-c56af30994fmr177234066b.14.1797528196912; Thu, 17 Dec 2026
 09:23:16 -0800 (PST)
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
 <7307fe2f-22b4-48cd-8e89-53cfb8110aef@app.fastmail.com>
In-Reply-To: <7307fe2f-22b4-48cd-8e89-53cfb8110aef@app.fastmail.com>
From: Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
Date: Thu, 17 Dec 2026 18:22:39 +0100
X-Gm-Features: Aa3M54o8MYEXXdCNmjKtWEDlDAj_wiFISJFag77vDPkmQznbyPKiAyZt8oTR-3Q
Message-ID: <CALWcw=FuF3h1dGqKZXmRU5QACzFxzTrt_9BjJdBhT3P66q7FCg@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] NFSv4 ACLs between filesystems and nfsd
To: Chuck Lever <cel@kernel.org>
Cc: Showta Ishizaki <zakinko@snowrabbit.org>, Jeff Layton <jlayton@kernel.org>, 
	linux-nfs@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org, NeilBrown <neil@brown.name>, 
	Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, Tom Talpey <tom@talpey.com>, 
	Christian Brauner <brauner@kernel.org>, Alexander Viro <viro@zeniv.linux.org.uk>, Jan Kara <jack@suse.cz>, 
	Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
	Andreas Gruenbacher <agruenba@redhat.com>, "J. Bruce Fields" <bfields@fieldses.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 6:17=E2=80=AFPM Chuck Lever <cel@kernel.org> wrote:
>
>
>
> On Thu, Dec 17, 2026, at 12:04 PM, Takeshi Nishimura wrote:
> > On Thu, Dec 17, 2026 at 5:41=E2=80=AFPM Showta Ishizaki <zakinko@snowra=
bbit.org> wrote:
> >>
> >> On Thu, 2026-12-17 at 14:46 +0000, Jeff Layton wrote:
> >> > It might be more palatable to do this with export_operations instead=
 of
> >> > inode_operations. This mainly be of interest to nfsd anyway.
> >>
> >> Thank you for reading it. For these three patches on their own, I thin=
k
> >> you are right: nfsd is the only caller, and an export operation would =
do.
> >>
> >> I went with inode operations because of what I would like to send afte=
r
> >> this. One part has the VFS present system.nfs4_acl and its dacl and sa=
cl
> >> siblings from the same operations, so a local nfs4_getfacl sees what a
> >> client sees. The other has setattr_prepare() ask the filesystem, rathe=
r
> >> than the owner check, whether a chmod or chown is allowed when its ACL
> >> says so. AFS-style directory ACLs are the case I have in front of me:
> >> there a writer of the directory may chmod a file it does not own. Both
> >> need the inode, not the export.
> >>
> >> If you would rather keep it to nfsd until those are worth discussing, =
I
> >> can rework this round around export_operations.
> >>
> >> > Quite a few sashiko comments on this, fwiw. You should probably have=
 a
> >> > look.
> >>
> >> Thanks, I am going through them. Some are real, the ACL cache on the
> >> client in particular, and I will fix those before the next posting.
> >>
> >> > The main question I have is what your use case is. What are you
> >> > planning to do with this?
> >> >
> >> > Are you reexporting NFS from a 3rd party server with nfsd and want t=
o
> >> > pass through native v4 ACLs? Or are you doing this to get access to
> >> > native v4 acls with an out-of-tree filesystem like ZFS?
> >>
> >> The second. What I want is ZFS with its native ACLs exported by nfsd,
>
> A similar mechanism has already been proposed:
>
> https://lore.kernel.org/linux-nfs/20260224192438.25351-1-snitzer@kernel.o=
rg/
>
> And NAK'd:
>
> https://lore.kernel.org/linux-nfs/abAb8NYJECfXkRLg@infradead.org/
>
> I don't necessarily agree that Linux NFSD is better off without an NFSv4
> ACL bypass, but a NAK is a NAK.
>
>
> > Please add Linux NTFS here too.
>
> Please do not add NTFS. As far as I am aware, Windows ACLs are not
> compatible with NFSv4 ACLs. Adding NTFS here would make this mechanism
> more complex and wouldn't fix the ACL rewriting needed to make that
> work anyway.

NFSv4 ACLs are based on WinNT ACLs, with intentional compatibility in
both directions.
SAMBA even has a NFSv4 ACL module which does SID2nfs_owner and
nfs_owner2SID translation and then passes the ACL through.
--=20
Internationalization&localization dev / =E5=A4=A7=E9=98=AA=E5=A4=A7=E5=AD=
=A6
Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
