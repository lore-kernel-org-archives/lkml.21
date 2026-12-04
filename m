Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796417940;
	b=FD4sFy22ndaTr2U0WUsnFpZr6IwBKymQ2TLCxx6ViX0333YAZlvPpoxHCTs8E4U6K4Id
	 PQH9zi6F33Zav9nwVQMs9FhwwhL7c/j/kjBuVFDBCjbRNZC9rdMsZGaZ5zUN9FMnkF0AV
	 6KhkkuEk3ie1pz9wyDALiU1k3T8Hbv81xLF4nUM4Dg+YimyBHa0No6XgbA9Wq2ChMGs6d
	 3p01LyLvYmntZL0zCgnvHttjpo5U8SfN1oVlgMjVALQl6q+pvvCQjb8eTBTQoD0hllUz6
	 vl4dBdDGnW3F5k5j1hIS9RT4Rsc4UKiDIYrK6ItUOpiQvpOCOtqCUlSgdvvCas5XcdA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796417940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=9qr9Nbc/bA3Vak8Lt15rBgDlzo4ZU6ZgXqqBASVWY18=;
	b=iAvxoAgrN/98omLB6YkPqMVBc2t1+UFb08wQ1hlL4Ic5E0ozHTdbTuTfwx2TcKqrRVm9
	 s9loU1HhWXHVADcX4YWFM+g32vPnfMJ1RrYGExRxMyCzR57LXUu1j+9Ku9YxY6lfp9qtm
	 iAg7t9q8fvrZ5sfykIi/xW9/Q1cmQvVp76McF2Bp+PmfvcG7lXCIJM7YtmHGPTdFzSLCi
	 /jptIB0vKgbaUaj+TE+v+SfECBuKjT78Pa4ZZTCwGEIe51lVT3v711pjazXqF1ICkwk3Q
	 PzIoIWY4TmLt5zSCl4mBw/JEpUB8zCvjq2l+jaLQsvmIxS/c4NyFMX+/8VniK+ZHUXw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HcT/3lY0";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.47
Received: from mail-yx1-f47.google.com (mail-yx1-f47.google.com [74.125.224.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 111C2606A32D
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 20:58:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 111C2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HcT/3lY0
Received: by mail-yx1-f47.google.com with SMTP id 956f58d0204a3-67583c777abso1560230d50.1
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 12:58:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796417939; cv=none;
        d=google.com; s=arc-20260327;
        b=SIczS53X8j81LBWhB4r+B05XaISSXNWgO04jqYNiuaHA58F2cXMWuzdOAoUfUQxtFc
         s2JthJBwCs1dxl8Hjey9DZqzbEEkBHDTvhWA45dgHR7rYPp3XLsOGamt/9mWoPAvF+sl
         kkcyOslZPST2+P6mQjtrEAUQ/l7/E6WbMPQuDiB97kYrron5AlQ3b69vQKEvwqoa2yLe
         6TxXu5TNkPyMja1l1DMEZGKC07TmlghmWuBXU1RI2hxiReZoXMRyTWKwz2FILPnsJ84V
         rtasqYq00E0FxTUP3ncjqN5aa6Devd11+f/hVwxkfcUH9jhn+I5VSPhfXZ2tJ3giVFf/
         5GVw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=9qr9Nbc/bA3Vak8Lt15rBgDlzo4ZU6ZgXqqBASVWY18=;
        fh=KIjTxnepLK7K2rz7Gsst6PUhHfkUHCk45UYHooJrcK8=;
        b=O50mIhnOuzLgzBKZG6IgDAoHXBzAPIQGZjDYgHFd19GxHabN2HL2Z0nPkpn3wOzdgz
         pSOCZWrzD2mdvIzyZTXav7sHDl7ArL0kOXh7NS/LmynVCnTLudk+NiieqjGUBxdSIgEQ
         Gh40um3SWgojOtGBfcaObZex5wCYdoTmemigE2FcH0NSZ0VPfQDEbWFSDGjfwXpNmbps
         ZsWyAYvxfuyRsRstZNCw73QUMd+Tf/qlDP2jMSJTJwz11E3negBoV/le15HWXgzsCfkI
         V/GAS62chLS1o83iCY2c/EabCPFbWbqQYff1hl/l8FUUSVjkV8ryOl3jw7OcRTWL4fd4
         HMtg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796417939; x=1797022739; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=9qr9Nbc/bA3Vak8Lt15rBgDlzo4ZU6ZgXqqBASVWY18=;
        b=HcT/3lY0Qtas5fgLR4ate7g9+cbCvcVim9U4cLO5j8OFfcBl4RHOV0/yZ/czrR7Eju
         AvJ1ZiJEr+2fgggQ5Y7DKVV41dBYC5kn3KM90hAKvcOWPUogMtezl2Zj8cAmNZR5EWCx
         xbN/mOMES42BI21k98MVflpXyP50P9hSYlWCnxxXlfrmWChxMs6JPV/bm17LbbI4gEvm
         WGhN/9I7steFuNArE7VSTyYdMoQCBaWNOLhNKwUCO7s/Ndogbfl35h8+n0aFBl8drSQZ
         xOt0AhquOyzZx+O/PoSBol9puwRXNjUYRqT/ZJTvA3kQF8Yl8hu8uaDaObnGNfpdNpfR
         5XHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796417939; x=1797022739;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9qr9Nbc/bA3Vak8Lt15rBgDlzo4ZU6ZgXqqBASVWY18=;
        b=fTCnNPAwJT70GrOxtVthrsBZbFa8pn8k64E+RRQ5zL5LmXMNV6gPHAQbn/0uqPZ5lM
         WNBeJ9Tp2hXAZ5mApsBY5jhyvMaHDsKRMLCuAFuOjxix9Has1EwDC/K98QmQXNcZzgO4
         Lkl8UvZI7xPNmb7da9HTnG2e1jnXfkfEXHN9Of+QMdTjIo1A4n4Tmzl6+Y4q5LTmHsHw
         efNFKLkQfs5uM97PTrJLWlAhHc3IL6bbsysLeq7eFOXuo1OcV+P5OGr0VTx/tc7gcCkV
         4ZtF3+fuEFPvqtYBUn4DWTsP80QcJEdVGoOGXi35Uv6CG52Pp0bwAWwRBrlaXlMPC1Bu
         2H9Q==
X-Gm-Message-State: AB4q+uHotl4JQG8JBhH2YJ0UWlqCXORvtXBh1QSNhWSsSPHKtdAPldrb
	F1CMkzMop8DZTPoS73gJhQYlSVvAPGhRN5x+xBKXTshVyGt8TCigqztIaZHpb9xxs5/F5Mrpw/n
	ZyQcCb2p1a0s/eBImpbDYb+LTb3fBdP4=
X-Gm-Gg: AZFdTZd93yOKG7Juw2aYsUr13VE/vjjPAcnVCLN0JVko/Sd33p0SyRUm/g1Mz8flTq3
	emjAC0hzVeBbi16hygKH2YgHV/Uny+eoN3nEUUMQafe6KqUTyjLEDojV461ttFzu/kTXrvYgCEP
	L/XUNScEdJKdjZbBeUwgsqG1/YySbEHpHeI3fgM5JBNMqJd2cP3t4P/PpLNFggiSxHME2bmcBve
	Xfm2j69sgAfvloiDU+TdAMTwWGTdbdyhUY6dKifneKNaHMCFL/6H08o5qi/e9f2WGoYxE4R72b8
	wjZRQZCNBxOgB5EjmggoOfZ9Rglxta3LqNstixAaRtXKfcD7Li2ZyxXYiyomktlQwCBOMRtiexQ
	58ZZ0x2rgq95lSbITdBj3OqTJtAABFhFYavaP/CkS6v1USOROaqCMW6Zjem7MiSlaL8O6V+E+Oe
	hl02jhInfFNFP9iP0OVBJM8dIHEzmln4NUvQa9JjPYevP7MEqAw4OkhOBKGA==
X-Received: by 2002:a05:690e:1c1e:b0:67b:ea3a:1543 with SMTP id
 956f58d0204a3-67ecdf78636mr3280923d50.14.1796417938871; Fri, 04 Dec 2026
 12:58:58 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <5362908d.bbe58.1a1c5478ed0.Coremail.18670333770@163.com> <CAEjxPJ5tOwBfXpqbb_pFkjtHGtrHYL_idAj=es9QDGE1qPLDBA@mail.gmail.com>
In-Reply-To: <CAEjxPJ5tOwBfXpqbb_pFkjtHGtrHYL_idAj=es9QDGE1qPLDBA@mail.gmail.com>
From: Stephen Smalley <stephen.smalley.work@gmail.com>
Date: Fri, 4 Dec 2026 15:58:46 -0500
X-Gm-Features: Aa3M54qYeEj9V29a2fGSgI2gzt7WmvG1T5KaEhhfwBrXdYxucPjMpcHEkzUQVjw
Message-ID: <CAEjxPJ7qjCq-GDZs-p7X5bB-VyKcjHDpcg+LEYBOisoz3QWLgQ@mail.gmail.com>
Subject: Re: [SECURITY] remap_file_pages() skips the SELinux backing-file checks
To: n3rd <18670333770@163.com>
Cc: "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, 
	"akpm@linux-foundation.org" <akpm@linux-foundation.org>, Paul Moore <paul@paul-moore.com>, 
	Miklos Szeredi <miklos@szeredi.hu>, "security@kernel.org" <security@kernel.org>, 
	=?UTF-8?B?T25kcmVqIE1vc27DocSNZWs=?= <omosnacek@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Nov 10, 2026 at 12:24=E2=80=AFPM Stephen Smalley
<stephen.smalley.work@gmail.com> wrote:
>
> On Tue, Nov 10, 2026 at 6:46=E2=80=AFAM n3rd <18670333770@163.com> wrote:
> >
> >
> > Hi,
> >
> > I am reporting a security bug in the Linux kernel.
> >
> > 1. Affected kernel versions
> > Linux v7.3-rc7 (mainline; tested kernel 7.3.0-rc7, reproduced on two fr=
esh boots), v7.3-rc6 (same code shape), and v7.2.9 (stable; mm/mmap.c:1143 =
is the same call that is at mm/mmap.c:1158 in v7.3-rc7, and the SELinux sid=
e has the same selinux_mmap_file_common() and file-has-perm helper shape). =
Only CONFIG_SECURITY_SELINUX=3Dy plus CONFIG_OVERLAY_FS=3Dy (which selects =
CONFIG_FS_STACK) are needed. Not fixed in v7.3-rc7 as of this report; no CV=
E assigned. The dynamic verification was done on v7.3-rc7 only; the v7.3-rc=
6 and v7.2.9 statements come from a line-by-line source comparison.
> >
> > 2. Problem description
> > remap_file_pages() is emulated in mm/mmap.c (SYSCALL_DEFINE5 at line 11=
01 in v7.3-rc7). It does file =3D get_file(vma->vm_file) at line 1153 and t=
hen ret =3D security_mmap_file(file, prot, flags) at line 1158. On a stacke=
d filesystem (overlayfs, erofs ishare, FUSE passthrough) vma->vm_file is no=
t the file the caller opened: it is the FMODE_BACKING file that overlayfs o=
pened with the mounter override credentials (fs/overlayfs/file.c:51, backin=
g_file_open). The plain hook is therefore being handed a backing file. seli=
nux_mmap_file() (security/selinux/hooks.c:4172) calls selinux_mmap_file_com=
mon() with mounter_check=3Dfalse (line 4153), which reaches the internal fi=
le-has-perm helper with bf_user_file=3Dfalse (line 1764) and takes tsid_fd =
=3D selinux_file(file)->sid at line 1791. That fsec->sid is current_sid() a=
t file-open time (line 3853), which for a backing file is the mounter SID, =
so the fd use check at line 1797 runs from the caller SID to the mounter SI=
D and is denied when the policy has no such allow rule. The inode that gets=
 checked is file_inode(backing file), the real underlying inode, not the to=
p-level stacked file; backing_mounters_has_perm() (line 4056) is not called=
 for the intermediate layers; and fsnotify_mmap_perm() is not called either=
 (its only call site in the tree is mm/util.c:577 in vm_mmap_pgoff). The si=
bling paths do handle this correctly, which is what makes this an omission =
rather than a design choice: the mmap path has the dedicated security_mmap_=
backing_file() hook (security/security.c:2599, called from backing_file_mma=
p() at fs/backing-file.c:344) and the SELinux implementation at hooks.c:419=
6 uses mounter_check=3Dtrue; the mprotect path checks FMODE_BACKING explici=
tly in selinux_file_mprotect() (line 4215, check at line 4228) and then add=
s the intermediate-layer check plus a bf_user_file=3Dtrue check that uses u=
f_sid (line 1783). The upstream fix family 82544d36b172, 9fe595fad54d, 8c0c=
602202b9 and 78fc54b934bf covers the mmap and mprotect VMA paths only; the =
remap emulation was never converted. Effect: with SELinux enforcing and a m=
ulti-domain policy loaded, a confined process that calls remap_file_pages(2=
) on its own shared mapping of an overlayfs file is refused with EACCES, wh=
ile plain mmap and mprotect on the same file in the same domain succeed. In=
 our run, permissive mode logged avc: denied { use } with scontext user_t, =
tcontext mounter_t and tclass fd while the call returned 0; after switching=
 to enforcing the same denial was logged with permissive=3D0 and the call r=
eturned -1 with errno 13. The path also skips the top-level label recheck, =
the intermediate mounter recheck and the fanotify mmap permission event. Bo=
undaries, stated honestly: this is an access-control semantics defect, not =
a memory-safety bug (prot is reconstructed from the existing VMA, so no new=
 access right can be gained through remap), and KASAN, Oops, general protec=
tion and WARNING counts were all zero across both runs. We did not demonstr=
ate an end-to-end bypass where mmap is denied and remap is allowed for the =
same object, because that needs different labels on the top-level and backi=
ng files.
> >
> > 3. Reproducer
> > A single statically linked C program (poc/sec03_poc, source poc/sec03_p=
oc.c) runs inside a QEMU guest as root. It mounts selinuxfs, loads a self-b=
uilt minimal three-domain SELinux base policy generated from the target ker=
nel's own security/selinux/include/classmap.h (97 classes, 27 initial SIDs,=
 compiled with checkpolicy), mounts overlayfs with tmpfs lower and upper, r=
egisters kprobes on security_mmap_file (filtered with flags & 1 to exclude =
the process's own exec mappings) and security_mmap_backing_file, then dyntr=
ansitions to the confined domain and maps the overlay file. The reproducer =
is available on request; it is not included in this mail.
> >
> > 4. Conditions
> > The file must live on a stacked filesystem and the caller must hold a M=
AP_SHARED mapping of it; the file has to be opened O_RDWR, because a read-o=
nly open makes do_mmap() clear VM_SHARED and the remap emulation then retur=
ns EINVAL at its VM_SHARED check. No capability and no user namespace are r=
equired: the whole chain is one unauthenticated local syscall on the caller=
's own VMA. SELinux must be enforcing with a policy that has more than one =
domain, and the kernel needs CONFIG_SECURITY_SELINUX=3Dy, CONFIG_OVERLAY_FS=
=3Dy and CONFIG_AUDIT=3Dy to see the denial. The test setup was x86_64, QEM=
U 6.2.0 with TCG, 2 vCPU, 4096 MB, initramfs, kernel 7.3.0-rc7, KASAN enabl=
ed as a control only.
> >
> > 5. Suspected location
> > mm/mmap.c: remap_file_pages() emulation, file =3D get_file(vma->vm_file=
) at line 1153 and ret =3D security_mmap_file(file, prot, flags) at line 11=
58 (v7.3-rc7); the same call is at mm/mmap.c:1143 in v7.2.9. security/selin=
ux/hooks.c: selinux_mmap_file() at line 4172, selinux_mmap_file_common() at=
 line 4153, the internal file-map-prot helper at line 4091, the internal fi=
le-has-perm helper at line 1764 with tsid_fd =3D fsec->sid at line 1791, fs=
ec->sid =3D current_sid() at line 3853. Correct-semantics counterparts: sel=
inux_mmap_backing_file() at line 4196, selinux_file_mprotect() at line 4215=
 with the FMODE_BACKING check at line 4228, backing_mounters_has_perm() at =
line 4056, selinux_backing_file_alloc() setting uf_sid at lines 3866 to 387=
5, and the bf_user_file=3Dtrue branch using bfsec->uf_sid at line 1783. Gen=
eric layer: security_mmap_backing_file() at security/security.c:2599 (hook =
table include/linux/lsm_hook_defs.h:204), backing_file_mmap() and vma_set_f=
ile() at fs/backing-file.c:329 to 344, ovl_mmap() at fs/overlayfs/file.c:46=
8 to 476, fs/erofs/ishare.c:145. The missing companion check is fsnotify_mm=
ap_perm(), whose only call site is mm/util.c:577.
> >
> > 6. Suggested fix
> > Do not hand a possibly FMODE_BACKING vma->vm_file to the plain security=
_mmap_file() hook from the remap emulation. Two options. In mm: reconstruct=
 the user file via backing_file_user_path(file) before calling the hook, or=
 add an entry point symmetric to security_mmap_backing_file() (that hook al=
ready takes the vma, so it can supply both prot and the user path). In SELi=
nux, as a catch-all that also covers future paths handing vm_file to a plai=
n hook: make selinux_mmap_file() take the backing-file semantics when file-=
>f_mode has FMODE_BACKING, that is use bfsec->uf_sid as the fd owner, use t=
he dentry from backing_file_user_path() as the checked inode, and add the b=
acking_mounters_has_perm() intermediate-layer check. It would also be good =
to call fsnotify_mmap_perm() from the remap path so that fanotify permissio=
n events match the mmap path, and to add a self-test that asserts remap and=
 mmap reach the same SELinux decision on an overlayfs file. No patch has be=
en submitted by us.
> >
> > 7. Mitigation
> > Until a fix lands, avoid calling remap_file_pages(2) on shared mappings=
 of stacked filesystem files from confined SELinux domains; the syscall is =
deprecated and prints a pr_warn_once on first use, and mremap(MREMAP_FIXED)=
 or a fresh mmap can be used instead. Switching SELinux to permissive only =
stops the denial from blocking the call, it does not fix the wrong object a=
nd SID, so it is not a recommended mitigation. Deployments that rely on fsn=
otify permission events for DLP or HSM range enforcement should be aware th=
at this entry point generates no such event. No kernel configuration switch=
 avoids the defect; /sys/fs/selinux/enforce only decides whether the denial=
 blocks the call.
> >
> > 8. Disclosure
> > Public. This report is handled as a public report because it was produc=
ed with AI assistance, following the kernel security process; no embargo is=
 requested. The reproducer is not published here and is available on reques=
t.
> >
> > 9. AI-assistance note
> > AI was used: an AI coding assistant helped with source review, with bui=
lding and running the target kernel, and with drafting this report. Per the=
 kernel security process, an AI-assisted report is treated as public.
>
> Thank you for the bug report. For the SELinux fix, I would use the
> existing mprotect handling as the reference: check the caller against
> the saved opener SID and user-visible inode, and retain the mounter
> checks on the backing layers. Calling security_mmap_backing_file()
> alone wouldn't be sufficient, since the normal mmap path has already
> checked the user-visible file before it reaches that hook.
>
> I'd treat the missing fsnotify_map_perm() call as a separate
> mm/fsnotify issue. It isn't specific to overlayfs and could be tested
> on a regular file by having a fanotify pre-access listener deny a
> fresh mapping of a page, then trying to remap to the same offset.
>
> Could you provide Paul and me (and optionally Ondrej if interested)
> with the reproducer source and test policy? Thank you.

For anyone following this thread, proposed fixes can be found at:
https://lore.kernel.org/selinux/20261204204354.18371-2-stephen.smalley.work=
@gmail.com/T/#t
