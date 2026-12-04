Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796419027;
	b=dboqfKxxaZbLFqSaHfkyGXz6b8Rhx4M0/oE7DsCemisnGo7CCSRP7KveTQaRLWjmGCTZ
	 q9zDSmATu8UOUIvMQOUBXJYJhNJ2NJwsGn7VFwrup78EruQ9Gz0aci/I8RJRFdJ+TBvV1
	 hofrTEyzsa/rCFcVIdXCCGqLmtnIa9I9nqh64ZcJ5n84vE7VAoyKbPdMWcYrhZ8MxNRJ1
	 onArakQUvgQA2MgAmWBEMYStue/P9fUpneKlZcTgOVhiAaq67lhB61cWpsEuCMbjfMZFF
	 anSCZxRJVnhPm8hX+hz677Dn1SSh3rD1IbhFqAO3G+gQ/rjIkf2QotHtgHt25E89LqA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796419027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=MWNu3AuhVvlBf9uXUbn5dQOuUsd+CkQAGgxKGX/Ul3w=;
	b=hI3L5dszqCIA1HapfexNycQKb1Vxb17bxKJ66fc5nTrjWD+LKU+lEZST/BFi715xBatg
	 ViCy8LWYC1ZUm4qE2LxjAxasvu5Ea7cPS75zRfBJDqDZFZHy1CFZmpsAbB4Qnyb5oIPxo
	 iwvMeUKkn7/RvrHi2/e0wyAkjaRAWQvVeOUFtdbBPLU0ZOqNmqbOQZA1uc58On0phOR7K
	 vGSxl/fs0KZUBsbeyIgh3u1nsBOV+XfXgXVUvhzl47dBbQAXetsEp0ev6I4KXohZz4M7S
	 1h4nrogpypdpXHXUBWU8HAONgAMULWJlwNtJixiXlkwuyOG/znEtBvgQnkggTj4cgEQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V440Px4h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B6E2606A690
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 21:17:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B6E2606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=V440Px4h
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-679a2b5fe87so1059512d50.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 13:17:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796419026; cv=none;
        d=google.com; s=arc-20260327;
        b=nYWVXXST66dez6qPqy6AZ1lzZ6ccW2ASUwlGR3uHOz195DzuGLUYLUN18I/SUfJMgC
         rgvMuWYKke915/+8UkDXDr1w4cxiNwEpDmaL+hA+paG8qEzg5GHTq3B6f7GPe3IWtNzo
         ifv2YlxjGzfb922mrLPCJZLVEWLZ76EWa5xcZo3swm8DDUNj3i6C1eJwU4D5UULse6D/
         WeplgGnG6FhmvX5dDoidMND/RpWDbt3hdXDDFpzLCjUiropfW2DlR+w0NE2wuLnd53ab
         NTSB7Fca9vDl8OOIAPRMh6onqP6ca8kJ8zv4bRqrUhtKkJuaYQTLPCPu1gny1av6n6d0
         DjCw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MWNu3AuhVvlBf9uXUbn5dQOuUsd+CkQAGgxKGX/Ul3w=;
        fh=KIjTxnepLK7K2rz7Gsst6PUhHfkUHCk45UYHooJrcK8=;
        b=pJ/FgyZGfcD3pVmncjERQxN8NRKZnqR24BPBFYoqkkZxvT68dJbJdm2PCeTDSL1ny9
         Iv6U/R1kEu78QJaFyDgO6okHQpOjgTRDzjaLW+uUPbeA1FcVRIIPpWhOMNcG1FZc5D2n
         Qwdu7D9aJ6kTp8FFi3Owyz5gwuEvkA3IXbO12xm0ucqC3IbeFwPmyf1sDFTqEucKSqa7
         6H41qscijnvsI+N12sbaVv0wIVAKBrZL8NMdX5Oh16PYP1CHr5x/K91meFXxOpM/druO
         qdLlND/nMZYx4qSwCaQjqGIUd4ANjHL7Ptmk8IYoJKor01LsWCqW7kw+k/3iK5EOao+i
         W8nw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796419026; x=1797023826; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MWNu3AuhVvlBf9uXUbn5dQOuUsd+CkQAGgxKGX/Ul3w=;
        b=V440Px4hS8uo+CnQYzJuqVN+I0jkvGdqssihwc7c9IwRfS74FWfpJRncxFtWCklwyH
         akDnqo4axWdH7ITv/nz0lF0aJE43V5PrVUaQmBv3EB2vcebJVd/1KLiIitBjiaR+Cgs7
         wVldu2jEWS937K9XurR34rzzAmHMFKVkLWm97eehbqsC3K48ZPBPXrF/bzRC/b7iup0Z
         H+wWDuPm2k+Q2IA1HT1IkQaUXSPMPyg5RK8FMTYkmOP7c/sM+ARKIYWIFos38NWXhNOi
         kSEmNVe9ds/Ti65kvac7Q60YwjBs84iGonxx2Ep6xw7ufymTfQ3JuABHFEvC7kM/RwkH
         Sz6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796419026; x=1797023826;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MWNu3AuhVvlBf9uXUbn5dQOuUsd+CkQAGgxKGX/Ul3w=;
        b=pRz04VhsdEVN5/9I5qVT7y7hkD0/qE6y7YZHexfx+1igiEnBNVY7iCvektWcThg7mm
         39fzzGoiPGJnFeeUVuhZUtJsXTeW/UQYma++JEQAz0shHqS9GsBvT9dgb3i6LrCCNmCn
         WLxEYlB0Yxrgo0RQ5kGzkFC5/pCnjqf9W+/5CbKnnsnbTmCPvNkSwCEs9TIm3L23fzD1
         XG6/SGLTH3URaFw7US+iQVpUntrkKPNq6HvMwlduwV+YMSB03E1FWL4czW6+dS0iGij4
         IaLTIVauYNuSfOv3MQxiOLsYvPUoPaM3JR9/vbvgDuY6vxNdYXKGjpMyUX25XarWUoMY
         192Q==
X-Gm-Message-State: AB4q+uH6c21d7xTbB8y6ZPc4jHjSY2aSmDJOC2M1a4e49xgu77nUbLOU
	3cFFEF4Dw68U11EMCH6aSL8fpXDhvXQ6iHBX9O+dks2ZLau3YyvbKsbYck/WWawYepvTtxFlMut
	iBOYRVVBXSWRrEzmkJcPumlMU9up33xQ=
X-Gm-Gg: AZFdTZcAL0Q80NWCDcgCI1YtDaiGgrMR/PWWU1eSgSvJTd7cV3EtjjhcJ4Op+ZT+MDk
	8O159JlavYojk0sI1XIF3uIfQ/yVLOxWQmPX0YNCxhnRLFhKnhzS72WcHNxgzCX8bq8KUu4e7/6
	J+bQPVHXgZERifUFcN06siuFnV8eo+vb0LAOdY3cVAFB/vdOCUnyL/GxhlpKMVaX1/ARMR34g0M
	4m4br0hSByN4eA57HAEkycWwloqMRRbQ7FGo6YXmmxyqRbFamiOMbKzJodJhx9HHJwIcgOL8nfC
	qJ0GcWNy2NcueFY2Q3YDCBJ2gIlGfe5pjwwH5RUfJTz4mexB9OUUdjjO0NBtgga0hB49xACkQkq
	is5tOtQVg9NndrLibGlU/D3oJSv7fUmzzYiwQkMRxEyenj+J25BdZUDUEtEUd3vm6v2Cdj8pA25
	G8/E/KMMeDedlRdw0DIKTv1I3/XOCJOjIsxM6ZR3ZsCcQK8aHWPaknwbMrhd009TJFIAtqzKs8D
	vZE24k=
X-Received: by 2002:a05:690e:bc7:b0:67b:f328:267d with SMTP id
 956f58d0204a3-67f6a40b519mr1467200d50.22.1796419025612; Fri, 04 Dec 2026
 13:17:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <5362908d.bbe58.1a1c5478ed0.Coremail.18670333770@163.com>
 <CAEjxPJ5tOwBfXpqbb_pFkjtHGtrHYL_idAj=es9QDGE1qPLDBA@mail.gmail.com> <CAEjxPJ7qjCq-GDZs-p7X5bB-VyKcjHDpcg+LEYBOisoz3QWLgQ@mail.gmail.com>
In-Reply-To: <CAEjxPJ7qjCq-GDZs-p7X5bB-VyKcjHDpcg+LEYBOisoz3QWLgQ@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 4 Dec 2026 16:16:54 -0500
X-Gm-Features: Aa3M54qns7TmtGlzZW1tzwgmOgs0V01r5JjCoGu25Whl1p_l5IZmdE5_BSaF-dk
Message-ID: <CAEjxPJ636bks4r=xr6Ekwsh_JKp+KuXGAmMAW-WS4P_wbzoQfg@mail.gmail.com>
Subject: Re: [SECURITY] remap_file_pages() skips the SELinux backing-file checks
To: n3rd <18670333770@163.com>
Cc: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"akpm@linux-foundation.org" <akpm@linux-foundation.org>, Paul Moore <paul@paul-moore.com>, 
	Miklos Szeredi <miklos@szeredi.hu>, "security@kernel.org" <security@kernel.org>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 4, 2026 at 3:58=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Tue, Nov 10, 2026 at 12:24=E2=80=AFPM Stephen Smalley
> <stephen.smalley.work@gmail.com> wrote:
> >
> > On Tue, Nov 10, 2026 at 6:46=E2=80=AFAM n3rd <18670333770@163.com> wrot=
e:
> > >
> > >
> > > Hi,
> > >
> > > I am reporting a security bug in the Linux kernel.
> > >
> > > 1. Affected kernel versions
> > > Linux v7.3-rc7 (mainline; tested kernel 7.3.0-rc7, reproduced on two =
fresh boots), v7.3-rc6 (same code shape), and v7.2.9 (stable; mm/mmap.c:114=
3 is the same call that is at mm/mmap.c:1158 in v7.3-rc7, and the SELinux s=
ide has the same selinux_mmap_file_common() and file-has-perm helper shape)=
. Only CONFIG_SECURITY_SELINUX=3Dy plus CONFIG_OVERLAY_FS=3Dy (which select=
s CONFIG_FS_STACK) are needed. Not fixed in v7.3-rc7 as of this report; no =
CVE assigned. The dynamic verification was done on v7.3-rc7 only; the v7.3-=
rc6 and v7.2.9 statements come from a line-by-line source comparison.
> > >
> > > 2. Problem description
> > > remap_file_pages() is emulated in mm/mmap.c (SYSCALL_DEFINE5 at line =
1101 in v7.3-rc7). It does file =3D get_file(vma->vm_file) at line 1153 and=
 then ret =3D security_mmap_file(file, prot, flags) at line 1158. On a stac=
ked filesystem (overlayfs, erofs ishare, FUSE passthrough) vma->vm_file is =
not the file the caller opened: it is the FMODE_BACKING file that overlayfs=
 opened with the mounter override credentials (fs/overlayfs/file.c:51, back=
ing_file_open). The plain hook is therefore being handed a backing file. se=
linux_mmap_file() (security/selinux/hooks.c:4172) calls selinux_mmap_file_c=
ommon() with mounter_check=3Dfalse (line 4153), which reaches the internal =
file-has-perm helper with bf_user_file=3Dfalse (line 1764) and takes tsid_f=
d =3D selinux_file(file)->sid at line 1791. That fsec->sid is current_sid()=
 at file-open time (line 3853), which for a backing file is the mounter SID=
, so the fd use check at line 1797 runs from the caller SID to the mounter =
SID and is denied when the policy has no such allow rule. The inode that ge=
ts checked is file_inode(backing file), the real underlying inode, not the =
top-level stacked file; backing_mounters_has_perm() (line 4056) is not call=
ed for the intermediate layers; and fsnotify_mmap_perm() is not called eith=
er (its only call site in the tree is mm/util.c:577 in vm_mmap_pgoff). The =
sibling paths do handle this correctly, which is what makes this an omissio=
n rather than a design choice: the mmap path has the dedicated security_mma=
p_backing_file() hook (security/security.c:2599, called from backing_file_m=
map() at fs/backing-file.c:344) and the SELinux implementation at hooks.c:4=
196 uses mounter_check=3Dtrue; the mprotect path checks FMODE_BACKING expli=
citly in selinux_file_mprotect() (line 4215, check at line 4228) and then a=
dds the intermediate-layer check plus a bf_user_file=3Dtrue check that uses=
 uf_sid (line 1783). The upstream fix family 82544d36b172, 9fe595fad54d, 8c=
0c602202b9 and 78fc54b934bf covers the mmap and mprotect VMA paths only; th=
e remap emulation was never converted. Effect: with SELinux enforcing and a=
 multi-domain policy loaded, a confined process that calls remap_file_pages=
(2) on its own shared mapping of an overlayfs file is refused with EACCES, =
while plain mmap and mprotect on the same file in the same domain succeed. =
In our run, permissive mode logged avc: denied { use } with scontext user_t=
, tcontext mounter_t and tclass fd while the call returned 0; after switchi=
ng to enforcing the same denial was logged with permissive=3D0 and the call=
 returned -1 with errno 13. The path also skips the top-level label recheck=
, the intermediate mounter recheck and the fanotify mmap permission event. =
Boundaries, stated honestly: this is an access-control semantics defect, no=
t a memory-safety bug (prot is reconstructed from the existing VMA, so no n=
ew access right can be gained through remap), and KASAN, Oops, general prot=
ection and WARNING counts were all zero across both runs. We did not demons=
trate an end-to-end bypass where mmap is denied and remap is allowed for th=
e same object, because that needs different labels on the top-level and bac=
king files.
> > >
> > > 3. Reproducer
> > > A single statically linked C program (poc/sec03_poc, source poc/sec03=
_poc.c) runs inside a QEMU guest as root. It mounts selinuxfs, loads a self=
-built minimal three-domain SELinux base policy generated from the target k=
ernel's own security/selinux/include/classmap.h (97 classes, 27 initial SID=
s, compiled with checkpolicy), mounts overlayfs with tmpfs lower and upper,=
 registers kprobes on security_mmap_file (filtered with flags & 1 to exclud=
e the process's own exec mappings) and security_mmap_backing_file, then dyn=
transitions to the confined domain and maps the overlay file. The reproduce=
r is available on request; it is not included in this mail.
> > >
> > > 4. Conditions
> > > The file must live on a stacked filesystem and the caller must hold a=
 MAP_SHARED mapping of it; the file has to be opened O_RDWR, because a read=
-only open makes do_mmap() clear VM_SHARED and the remap emulation then ret=
urns EINVAL at its VM_SHARED check. No capability and no user namespace are=
 required: the whole chain is one unauthenticated local syscall on the call=
er's own VMA. SELinux must be enforcing with a policy that has more than on=
e domain, and the kernel needs CONFIG_SECURITY_SELINUX=3Dy, CONFIG_OVERLAY_=
FS=3Dy and CONFIG_AUDIT=3Dy to see the denial. The test setup was x86_64, Q=
EMU 6.2.0 with TCG, 2 vCPU, 4096 MB, initramfs, kernel 7.3.0-rc7, KASAN ena=
bled as a control only.
> > >
> > > 5. Suspected location
> > > mm/mmap.c: remap_file_pages() emulation, file =3D get_file(vma->vm_fi=
le) at line 1153 and ret =3D security_mmap_file(file, prot, flags) at line =
1158 (v7.3-rc7); the same call is at mm/mmap.c:1143 in v7.2.9. security/sel=
inux/hooks.c: selinux_mmap_file() at line 4172, selinux_mmap_file_common() =
at line 4153, the internal file-map-prot helper at line 4091, the internal =
file-has-perm helper at line 1764 with tsid_fd =3D fsec->sid at line 1791, =
fsec->sid =3D current_sid() at line 3853. Correct-semantics counterparts: s=
elinux_mmap_backing_file() at line 4196, selinux_file_mprotect() at line 42=
15 with the FMODE_BACKING check at line 4228, backing_mounters_has_perm() a=
t line 4056, selinux_backing_file_alloc() setting uf_sid at lines 3866 to 3=
875, and the bf_user_file=3Dtrue branch using bfsec->uf_sid at line 1783. G=
eneric layer: security_mmap_backing_file() at security/security.c:2599 (hoo=
k table include/linux/lsm_hook_defs.h:204), backing_file_mmap() and vma_set=
_file() at fs/backing-file.c:329 to 344, ovl_mmap() at fs/overlayfs/file.c:=
468 to 476, fs/erofs/ishare.c:145. The missing companion check is fsnotify_=
mmap_perm(), whose only call site is mm/util.c:577.
> > >
> > > 6. Suggested fix
> > > Do not hand a possibly FMODE_BACKING vma->vm_file to the plain securi=
ty_mmap_file() hook from the remap emulation. Two options. In mm: reconstru=
ct the user file via backing_file_user_path(file) before calling the hook, =
or add an entry point symmetric to security_mmap_backing_file() (that hook =
already takes the vma, so it can supply both prot and the user path). In SE=
Linux, as a catch-all that also covers future paths handing vm_file to a pl=
ain hook: make selinux_mmap_file() take the backing-file semantics when fil=
e->f_mode has FMODE_BACKING, that is use bfsec->uf_sid as the fd owner, use=
 the dentry from backing_file_user_path() as the checked inode, and add the=
 backing_mounters_has_perm() intermediate-layer check. It would also be goo=
d to call fsnotify_mmap_perm() from the remap path so that fanotify permiss=
ion events match the mmap path, and to add a self-test that asserts remap a=
nd mmap reach the same SELinux decision on an overlayfs file. No patch has =
been submitted by us.
> > >
> > > 7. Mitigation
> > > Until a fix lands, avoid calling remap_file_pages(2) on shared mappin=
gs of stacked filesystem files from confined SELinux domains; the syscall i=
s deprecated and prints a pr_warn_once on first use, and mremap(MREMAP_FIXE=
D) or a fresh mmap can be used instead. Switching SELinux to permissive onl=
y stops the denial from blocking the call, it does not fix the wrong object=
 and SID, so it is not a recommended mitigation. Deployments that rely on f=
snotify permission events for DLP or HSM range enforcement should be aware =
that this entry point generates no such event. No kernel configuration swit=
ch avoids the defect; /sys/fs/selinux/enforce only decides whether the deni=
al blocks the call.
> > >
> > > 8. Disclosure
> > > Public. This report is handled as a public report because it was prod=
uced with AI assistance, following the kernel security process; no embargo =
is requested. The reproducer is not published here and is available on requ=
est.
> > >
> > > 9. AI-assistance note
> > > AI was used: an AI coding assistant helped with source review, with b=
uilding and running the target kernel, and with drafting this report. Per t=
he kernel security process, an AI-assisted report is treated as public.
> >
> > Thank you for the bug report. For the SELinux fix, I would use the
> > existing mprotect handling as the reference: check the caller against
> > the saved opener SID and user-visible inode, and retain the mounter
> > checks on the backing layers. Calling security_mmap_backing_file()
> > alone wouldn't be sufficient, since the normal mmap path has already
> > checked the user-visible file before it reaches that hook.
> >
> > I'd treat the missing fsnotify_map_perm() call as a separate
> > mm/fsnotify issue. It isn't specific to overlayfs and could be tested
> > on a regular file by having a fanotify pre-access listener deny a
> > fresh mapping of a page, then trying to remap to the same offset.
> >
> > Could you provide Paul and me (and optionally Ondrej if interested)
> > with the reproducer source and test policy? Thank you.
>
> For anyone following this thread, proposed fixes can be found at:
> https://lore.kernel.org/selinux/20261204204354.18371-2-stephen.smalley.wo=
rk@gmail.com/T/#t

Sorry, take two:
https://lore.kernel.org/selinux/20261204211116.32439-2-stephen.smalley.work=
@gmail.com/T/#t
