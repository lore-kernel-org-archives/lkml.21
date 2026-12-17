Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797527119;
	b=xSehyyO8Ed+Ab6hLgML8T6KlvOeYd88XNrkc4ywbHP16ZgfSHRXpXQcvB938ENKH+++G
	 UfiQoZ1mB8N/YX2MaFz4oPalQnA8LjOc6C2m7cqa4snkOB9NXST3miMyDUjMEXGMlHUhE
	 K6g17qnB99VxgU8dG8RoQUpTi3RUaSD2/vutgWlTMVGgmmVmZF8K6J0fG8lu7L6LLviLM
	 70cn61pj9WUTbxcGk4w9xATFLLjp/N2odCDXbrQ+6I/l2ubhm+X2s/marAnaBcryxCVKR
	 YpJCVvKZ+cVbezaUErxvDDSzxysmQsUEdZfd2nnN9xqFvds1HN5yhXFN8dKTEuwKa6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xbQcT1O5bTsn3OKLBsICjjOSk8bnxOndEpRQtXmlm5c=;
	b=O+EkZ14s4MzCGqYLoETWyzFlZpM6dQBiu1ioSLKXP6CIbQmRT/PAzre4xlHrwJEEK8sG
	 hAM0h0/nZnJJ4f/svCYlVm97Trbn73Qa4+q1WvLKkprUg8lOyje0Ub+hu4JJIo59qU8Wa
	 j0A/bpVOZ8ZrKDILOlXoPr1jFmYrgvU1LFMO+WOlLnZEuiXF0ihE+BW6Xz3ztCIE54NU8
	 QrHdp1SMtqdXyhWbg3uEDjx7Tiwua07JO0AVfQujRMD7vOB5meNwcmaNDfV0QSo7kcLcQ
	 c29haYaiXtomRu898/vR3UmAuH6z3tKFxYNbXuD+OOgiyEob0lbJJF7taXotlcK7NIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gh5iyWMm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E37A606A33C
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:05:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E37A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gh5iyWMm
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c516a574bffso186758566b.3
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:05:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797527118; cv=none;
        d=google.com; s=arc-20260327;
        b=NowcE+2UPohuP6qlyZZMGgQTNgmlJQCbKMcURT5x2CRHJV0kddQAnclLsAGSL0pV7T
         Vsf2YecLcem5Lg/NCSw+hnTo5iG+cY+4ygIwup2S0e0HLzawONA27NFoHcOn94jy3B6B
         btPpsXWmmuzNZM8K/DTXrRu75WZ7SsAcPOTb3o0CIzdiFWcPzxSR+/ZT25MnmkEvm6uo
         fMCk5nvpG2yXMs0kMTmBFNdia/CwHTtBSNzgUqpHKOGDPLUrN8/7HxIllst41CwoLWOy
         rW/AlV5TH1D5R8Ndmb+Sgs8/JbJRUin2twnigK0ouNFbVJsDsGsHpoQuxKe39ifTcYpc
         fbpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=xbQcT1O5bTsn3OKLBsICjjOSk8bnxOndEpRQtXmlm5c=;
        fh=YctwfmWxrnT7AtS21hJBsUl1kXxAzgfFNXUyevdoGa8=;
        b=RTF42ypMDzR8G0aqPOBbO/GhmNGhBGa4LKQgoc+pwxB+R2yH0+x18fbBgd2C+0ob6y
         hI+Q6ONu4LrYwspYWtwfs05g3rCfk45d+UYKItk/6r5DL8UW4BncuKTOEhhMA7va8r17
         QW6IkqrJ2XAe83gqfgxZwsFi5w+HpM+zDSGezjF16h0NpbGs/s/iOcSkG79IbPLdiX43
         VrBKpiL5UBYZKHAxzdRLEfIbsIDcyzS9iZrTiiGFTaQeRa5atm66r4lU+XPeJrtJh3Ak
         gslyQsmPqEI1+fOiXQiR0a9G7wsmU7E3uGqZl5OOuigfL2G2Ui1Whjy6KSy97wHemDcM
         JEQA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527118; x=1798131918; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=xbQcT1O5bTsn3OKLBsICjjOSk8bnxOndEpRQtXmlm5c=;
        b=Gh5iyWMmkINvi/fWs2dGH9z2UOryfYopDsIPBNgtJQ72KrQ8CB6yUDVvSBJBtanBga
         lzNgpQ4ugotr6p4bBtyBSlRsBPGp89wXjV3QqKMHhJok+jsnRDJvw5aWZsjUvxGVR3p3
         VsFGbGj+MXCUYLvbVQiCFTx4Jor9WFOUXNRlnd36dgbSlIPfncOCoXE6N9QeG9MUMcek
         ucZmhA23HfP2ZZm6QFiYlXoSj1wf2MlDBGPdDXCFVDF3D6Kb4so03tK78TUXPQrxO369
         HQqzoCB1HnPf3rHp+TTL4yJx9hlylcVYuBEnau26r7hAEv5GegMPZzg/bGhm+nXthIWm
         LX3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527118; x=1798131918;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xbQcT1O5bTsn3OKLBsICjjOSk8bnxOndEpRQtXmlm5c=;
        b=s4s6NzdDH3fp446NE/Yn69ZuObO01I3erVEtDhPtu7XL8z7l2VUsBFKbl5vxlXPmHW
         LpUplXYhgyymycnFKoIWI+l2ITJo/JG+f5GA4QhGdCE/Qr0yrinkzEmq4qS6DVCJ/xWt
         efozwML5/C05SA6H7kchR5EZSebsGGO+uRsBqiM+4sEnwZZjSzkdBrQj6noF/eiIrv0r
         +/gbdtZieLZQCIeDbc73+Muf97ka0GtoynlaeKbT9opJYv8W53bcrm6qX1XgTPuLsuvL
         S9to425ZZuGHzIOGTKrYAIBryG+6/n5JuVbr2tM12LfSEK0phZOhSncTu+Jam4YVrRD0
         rBwA==
X-Forwarded-Encrypted: i=1; AL+hErHQrJ/8NxMqw++RH7OofcE3t5M7pK0ndvAvDsllLBJBFxZXDl9aWOZgYODt2v4hGywKLk7HffjvAVbD3TI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGvcOmxlPluU+/n065fvzBGALHdVDWwZ9jYgXPvQl3MGjsGbcwZ
	BJLIPpHsOcDOjR8O0oLhXTDQTO8IeNxPuqlHfRAX//7lkr4VgrXjJqCuPGqD9W27eQpOUdSSvVq
	BIYNjWa0XNjBZDplvMu2fD8i27keUNPc=
X-Gm-Gg: AZFdTZdWlfj8JsYufPLRObBy3QYY/JnmzENW/mn2l16KTHHoZAUX10RAgscE7qMaNo3
	4Va3qb7pn7AzE4yzZzVepinbzo/GUtB2257Mjif2ICUMt5ftlealVYZlsB7bj8V9qx2Hiey8meb
	OS6tciSiWYwt5dl+DoyTI3etMSnMeou8nWOFLNFzfl3LWkvXJoeVhdc8vi8+01XRO9QBrW0Nv04
	x4GouD4FiHVHZzZHziIjWVtyJnuPD17iYiaTEaqgOrY/uMjeyML6wKA75LwKhRLObeos+QSctI8
	Dq8UZBe5mku11yFz8/S9QfdhSa86RNOsWAoyuyQKulgEpIht0wgtKRJmmEXF3VjYk3VVfRAw70F
	rPzUQNiIs+k3DwY7u2lnovL8N3/IderGqX5IlcTKSOdtbtfnXI9GpPKsp9g==
X-Received: by 2002:a17:907:3f9a:b0:c52:4f3a:bb15 with SMTP id
 a640c23a62f3a-c56a35bce43mr190464966b.19.1797527117491; Thu, 17 Dec 2026
 09:05:17 -0800 (PST)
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
 <39870f9de27903fdb6a6731ad691ba0e6e4ad33b.camel@kernel.org> <20261218-acl-reply-jlayton-1@snowrabbit.org>
In-Reply-To: <20261218-acl-reply-jlayton-1@snowrabbit.org>
From: Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
Date: Thu, 17 Dec 2026 18:04:40 +0100
X-Gm-Features: Aa3M54qUYnHsKp5urXVEdPojQVWoGB_2COVfylXCBZ6r6OcnxbkrxTixb-DNU-Q
Message-ID: <CALWcw=EWkgPGdg2tAU9Egj=3XP8awv8G6jf-BsfGwUGkX3AUvA@mail.gmail.com>
Subject: Re: [RFC PATCH 0/3] NFSv4 ACLs between filesystems and nfsd
To: Showta Ishizaki <zakinko@snowrabbit.org>
Cc: Jeff Layton <jlayton@kernel.org>, linux-nfs@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, cel@kernel.org, 
	neil@brown.name, okorniev@redhat.com, Dai.Ngo@oracle.com, tom@talpey.com, 
	brauner@kernel.org, viro@zeniv.linux.org.uk, jack@suse.cz, trondmy@kernel.org, 
	anna@kernel.org, agruenba@redhat.com, bfields@fieldses.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 5:41=E2=80=AFPM Showta Ishizaki <zakinko@snowrabbit=
.org> wrote:
>
> On Thu, 2026-12-17 at 14:46 +0000, Jeff Layton wrote:
> > It might be more palatable to do this with export_operations instead of
> > inode_operations. This mainly be of interest to nfsd anyway.
>
> Thank you for reading it. For these three patches on their own, I think
> you are right: nfsd is the only caller, and an export operation would do.
>
> I went with inode operations because of what I would like to send after
> this. One part has the VFS present system.nfs4_acl and its dacl and sacl
> siblings from the same operations, so a local nfs4_getfacl sees what a
> client sees. The other has setattr_prepare() ask the filesystem, rather
> than the owner check, whether a chmod or chown is allowed when its ACL
> says so. AFS-style directory ACLs are the case I have in front of me:
> there a writer of the directory may chmod a file it does not own. Both
> need the inode, not the export.
>
> If you would rather keep it to nfsd until those are worth discussing, I
> can rework this round around export_operations.
>
> > Quite a few sashiko comments on this, fwiw. You should probably have a
> > look.
>
> Thanks, I am going through them. Some are real, the ACL cache on the
> client in particular, and I will fix those before the next posting.
>
> > The main question I have is what your use case is. What are you
> > planning to do with this?
> >
> > Are you reexporting NFS from a 3rd party server with nfsd and want to
> > pass through native v4 ACLs? Or are you doing this to get access to
> > native v4 acls with an out-of-tree filesystem like ZFS?
>
> The second. What I want is ZFS with its native ACLs exported by nfsd,

Please add Linux NTFS here too. NTFS has WinNT ACLs, which are like
NFSv4/ZFS ACLs, and direct 1:1 ACL access would be preferable. The
POSIX-draft ACLs to WinNT ACLs API always ruin them.
--=20
Internationalization&localization dev / =E5=A4=A7=E9=98=AA=E5=A4=A7=E5=AD=
=A6
Takeshi Nishimura <takeshi.nishimura.linux@gmail.com>
