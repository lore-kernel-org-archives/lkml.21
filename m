Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796025388;
	b=e4iDe1903oO43oRJ9wPvt3JPSIRKrCVHfRguvJvFw5CCvQvkjB2BpfzLjEpWGqrL6sd6
	 WnNQCHNuJYkp1sGLNLkDKp+LsryteFefFBFfFF1E9wwMZEXSLAfLb5QbNJkwri5EyDTcX
	 bHmFpZ5SB9FS8BO/e6B76yngct0oREAIbj9BGzOc7QW00qKJsZnyjnZxZWiHMajfhh651
	 A88zx7gYwLXLCq7e6DqqjPlovlIvg4D6/fPXdO/CR9nzc8O1AjU45i4dCiY0H/fK5j1qD
	 +bcueVQfMbh6/0JmqwQwh1OikY9lRBRdxs1wPjEBXbpbvQb5AE6ukEdJUgBrK8I9a3A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=ZRiKpM4QuKcAmR9eNixwGwsy+EMSIV8jf/0l9jve0J4=;
	b=UBTX1E+6ibq+X0IMlWnXdhOu46rETBoIZDSAz5lS0nYOxbdkzLB5jr2Bnkd/61EqlXWP
	 zhqBg9DDL8QwvTlv/CGuMsFym3oIZaZZB08ttGTrFVEXiZUZbBtZMekse1wOT76Qvb4io
	 WD+sMi17tvjcaQf6yMiXgoNdwBpte0EOkxxCApvW0ULvOVeUg0C8PgMDk/tCc3keIYFe6
	 jHkJH3zo4EytwzuKZt+ZgWHf149vJ0fA6VqafyVXB7xpQLNfOGC73UiLq7gv6iBaEi+iX
	 TJzlVpTTBRvUpAEQ0GqnZh+ZO6WyewhavzilVZg2i/vnQwaK3x1t0Ow0/arGynKcN6A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmteFG33;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9611606A320
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:56:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9611606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lmteFG33
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-70bf1671c21so5755948eaf.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:56:27 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796025387; cv=none;
        d=google.com; s=arc-20260327;
        b=cCVFFTV6dHnQ6jRF8O53jmgtSOj1NKatEZY355Z830q4jbOZ+1NH5myG0Mg1gsIOmS
         RIpvxHQOvULvUjJzpRz0ahWhSr4iP1iKItmaMW4ebOkjeiTily54p8U2FHNUEXBPizh2
         d9oN9f7N2kuBZ1K+9S1oL1S9xjUWjIPH5NwLphhbnX6zarEWLbgJr9PEb1V9hyJg3jEN
         emgi6AW0JyT9OatXyFnqEgN808BzeKUz0+YREmC7UJmeyGOqLu9PhXkod/auEzLxOj9k
         M8Q1pbQqi9ODsJFkU6l9T/ujnLIFy6dBofOi9qsk/awMIQv+iTrY2VrFAE2G3xUMmh+6
         dGjg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ZRiKpM4QuKcAmR9eNixwGwsy+EMSIV8jf/0l9jve0J4=;
        fh=YSNVyLOx5fT637NcsfMU6w/3a6aVuQpPIiKFH9zDnwM=;
        b=ImRoV55w9OmIbcedfCopLvOUo7gQjmcDJoAhaRzD4X/knLSWqkrhNw/2pCKD++N+XR
         7K6FqVMRe4LkkThYab4MKs5G81TKkNEwnEcTQwKWczejSqxwu030p3PdIAhbXXqaMDWh
         Ldc82/qfTa0cWw/CUAf5kQ8VdnRjFriztFVxwxu/6XC8IVPt6nB3LxgkWcnhY51Z02ys
         3lPcghWheAi+Ge+ePliD7kJpoSXYJgO7VYrkQQ2I0OHpkClgwTkmsS/EPRO8E7dnOltN
         oyQl0Cy8svYxhaeF+kOGjVp6c3zWp4aGcdMiIh6G0/ENFm49RJccftpyd+WtWUup8mMy
         tFDg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025387; x=1796630187; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZRiKpM4QuKcAmR9eNixwGwsy+EMSIV8jf/0l9jve0J4=;
        b=lmteFG33Mp4wX85Kn9YwbZEMG5NKp5ct2t7WfXj8R7YGMOPEY6ThpQNhwcvjtPVP3N
         3D3HH6TT0fpCfUezQb9rx8nXPofadTw5rYi4ksmeP1UebV/4fu+3ZBk4Em6SgFW9jdHf
         1Cjdg/sOSdfiZolxsoyyD2zMAXc+uLzGr3K3OO2XjsJpQy1eeeCWyLrbpmGL51LP8yqd
         kJeGhDy9yDARP6cUGuo44VPJucFyCsAwGpXLX5/Wi2MRJ06xzdHkyoKjrn6b5SFviSAv
         djgzQ4nhKmXYHo7PYOCAQO77hFY669qHOCjJi4IdjtRBTENipAJvkBW2rtB+3+K15qeS
         o8sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025387; x=1796630187;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZRiKpM4QuKcAmR9eNixwGwsy+EMSIV8jf/0l9jve0J4=;
        b=sjTtqb/smRvNIu8uy7Ujf4p12khQxdJLiADoqTD1n9Lp+MgPYDsuexhO3CbglM5l9Y
         ryxzURN53DC9UpI1YuJymkF8pXbHG5oFcMOVCUlouWXVgjJfN1KGdBjpdPdqNFfppUSJ
         dfZDzeCMm1nAHNUQ+0vQyooQ88g32IlRCfBRIEQejHZ446zGvl9G5z3sEyQbxUc86yl9
         EZ4+THPEEwG7w+sY0KLxttycwgUgmnsz+RY/vbcTl/QxfygRcw8S5/dPpOubJYlyFbCx
         SDsFAMTLSiHXv/0f1VVd9C+Q5Mm9p72+KsIsGXcxJmymCGUTPd8RRs2G4YUMqPrNH0l4
         ZHnw==
X-Forwarded-Encrypted: i=1; AL+hErHHdlZGZNLt3E9y4bs3bioNA3V2M3BEjyKdV3oOfpGOEn+xIcasr0kPwADzkKWs7gpfUJ/Tpa1wAcROit0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8+hvS1CP1Es6YYxHzyBeC19pfRCBT5obL2Xuv8NmCo6hkTUXzQ
	b1LqArlNFq/xcRJkJRQrICQBDTkFOzAb08n5pENQTi7/Z8jeAzXfsqrdV4V/u1ZqsbSNUNufwxW
	qG+5o2/D5kpnBxxLrsfEUptXEtMAnu/s=
X-Gm-Gg: AZFdTZe1/lba+ppxHMmmhe0xe0U6U4DsVG2oYcKhsYP8rwbQzNX1lOp27S87S8ryoBs
	OREVMh9rBHcUdL5EpkALAqa/cP9r9zYyAXyQIxbpON8AFhUrVpmDpK6j/7f/AH4V+P6MXlUx4uP
	Mru0snpWmDB/0CS/KZgPe6E6zOW7bGVmfZST/WntR82PweB7T1wpF4Mc1akyYHcc8lJw+6V9JgI
	fP3GvlL8uAVm8z68i8Xl3yLOVGMYi9j51irl2ejbnd2AVk2fjQxwgIo8oalYPa/oE1NxtGtCx51
	pmNE02tXyRr4kCEwSc8Yd9XlvUKN8hHJcHYmGEgL7smNGaWhNFzKoL1iS7x8o6L4vzQiElQGHUV
	+tYDpe2LEGUdxCld3Sbw89etr94ZGj6kcwrFh9XGEug31jIGu4fMGXfJcdbPTkd5tiyl1FJA32A
	dYXyq+NLDm2knjyA==
X-Received: by 2002:a05:6820:a74b:10b0:71a:fe9a:6e91 with SMTP id
 006d021491bc7-71b395fe3d3mr18415050eaf.84.1796025386763; Sun, 29 Nov 2026
 23:56:26 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Forest Huang <foresthuang3@gmail.com>
Date: Mon, 30 Nov 2026 15:55:53 +0800
X-Gm-Features: Aa3M54q01VSHemahL9z57mTLH0QIHMoIFAITaYBxzztjqgLjPjBnWmlkpORG78k
Message-ID: <CA+_=DuRsVXZuvxJuGBmLX-9=p-K9wa0k+4EW9F_hOJU_ATbCQQ@mail.gmail.com>
Subject: [PATCH] fs: require CAP_SYS_CHROOT for empty mount namespace reset
To: Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>
Cc: linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

copy_mnt_ns()'s CLONE_EMPTY_MNTNS branch replaces the caller's
fs_struct.root and .pwd with the new namespace root.  This is
equivalent to chroot(), but the only privilege check on the path is
CAP_SYS_ADMIN in the caller's user namespace.  A task rooted in failfs
deliberately counts as chrooted: current_chrooted() is true and
create_user_ns() refuses to create a new user namespace.  The empty
mount namespace reset clears that state: after
unshare(UNSHARE_EMPTY_MNTNS) with only CAP_SYS_ADMIN, current_chrooted()
becomes false, unshare(CLONE_NEWUSER) succeeds, and the process regains
the full capability set in the child user namespace.  The same reset
also clears an ordinary chroot.

The PoC runs as a user-namespace process with
CAP_SETGID|CAP_SETUID|CAP_SYS_ADMIN|CAP_SETFCAP, no CAP_SYS_CHROOT and
no CAP_SETPCAP, no_new_privs, and a private fs_struct.  It enters
failfs with fchroot(FD_FAILFS_ROOT), then shows that
unshare(CLONE_NEWUSER) fails while the failfs root is installed, that
UNSHARE_EMPTY_MNTNS succeeds and clears the root (open("/") reports
nullfs), and that a child user namespace then gets the full capability
set and can install a tmpfs root.  No host pathname escape or kernel
privilege escalation is claimed.

Require CAP_SYS_CHROOT in the user namespace that owns the new mount
namespace when the caller is currently chrooted.  This mirrors
mntns_install()/setns() and covers both unshare(UNSHARE_EMPTY_MNTNS)
and clone3(CLONE_EMPTY_MNTNS).  A non-chrooted caller keeps the
existing CAP_SYS_ADMIN-only behavior, and the devtmpfs boot caller is
unaffected because it passes with init_cred.


HEAD commit:    8d7fe9885c62fc9a95bf55d9db244d9672a8aadc
git tree:       fe970b05333fb8e41da21e9e289f652abcc7cba7
source version: Linux 7.4.0-rc4
compiler:       gcc 11.4.0, GNU ld 2.38
QEMU:           6.2.0, x86-64 TCG

Console output:
https://gist.githubusercontent.com/ForestHYS/bf96bdc7ca4b82b7634028a80ea5aa18/raw/810f10a97a53d7c5ff3a3dfa3761265cf8b28b88/console-output.txt
Kernel config:
https://gist.githubusercontent.com/ForestHYS/bf96bdc7ca4b82b7634028a80ea5aa18/raw/810f10a97a53d7c5ff3a3dfa3761265cf8b28b88/kernel-config.txt
PoC source:
https://gist.githubusercontent.com/ForestHYS/bf96bdc7ca4b82b7634028a80ea5aa18/raw/810f10a97a53d7c5ff3a3dfa3761265cf8b28b88/poc.c
Init harness:
https://gist.githubusercontent.com/ForestHYS/bf96bdc7ca4b82b7634028a80ea5aa18/raw/810f10a97a53d7c5ff3a3dfa3761265cf8b28b88/init.c
Fixed-kernel console:
https://gist.githubusercontent.com/ForestHYS/bf96bdc7ca4b82b7634028a80ea5aa18/raw/810f10a97a53d7c5ff3a3dfa3761265cf8b28b88/fixed-console-output.txt

Build the test kernel from the commit above with the attached config:

    mkdir -p build
    cp kernel-config.txt build/.config
    make O=build olddefconfig
    make O=build -j"$(nproc)" bzImage

Compile the PoC and the init harness, then create an initramfs:

    gcc -static -O2 -Wall -Wextra -o failfs-poc poc.c
    gcc -static -O2 -Wall -Wextra -o init init.c
    mkdir -p rootfs/proc rootfs/sys rootfs/dev rootfs/tmp
    cp failfs-poc init rootfs/
    chmod 0755 rootfs/init rootfs/failfs-poc
    (cd rootfs && find . -print0 | cpio --null -o -H newc | \
        gzip -9) > initramfs.cpio.gz

Boot the guest:

    qemu-system-x86_64 -m 512M -smp 2 \
        -kernel build/arch/x86/boot/bzImage \
        -initrd initramfs.cpio.gz \
        -append 'console=ttyS0,115200 panic=-1 rdinit=/init loglevel=7
selinux=0 lsm=capability' \
        -nographic -no-reboot -monitor none

On the unmodified kernel the PoC printed SUMMARY PASS and POC_EXIT=0,
with unshare_empty=0 and open_root=allowed f_type=0x4e554c4c.

With this patch every chrooted empty-mount-namespace transition returns
EPERM, open_root stays denied, and the PoC prints SUMMARY FAIL /
POC_EXIT=1 because its bypass scenario no longer succeeds.  The failfs
confinement is held.

Fixes: 9d4e752a24f7 ("namespace: allow creating empty mount namespaces")
Signed-off-by: ForestHYS <foresthuang3@gmail.com>
---

Validation: scripts/checkpatch.pl --no-tree --strict reports no errors
or warnings, and git apply --check succeeds.  The patched kernel was
built and booted in QEMU; all chrooted empty-mntns transitions returned
EPERM and the PoC reported SUMMARY FAIL, confirming that the
confinement is held.

diff --git a/fs/namespace.c b/fs/namespace.c
index aecd05ac0..320b6e903 100644
--- a/fs/namespace.c
+++ b/fs/namespace.c
@@ -4420,6 +4420,17 @@ struct mnt_namespace *copy_mnt_ns(u64 flags,
struct mnt_namespace *ns,
  return ns;
  }

+ /*
+ * Creating an empty mount namespace resets root and pwd to the new
+ * namespace root, like chroot().  A task that currently counts as
+ * chrooted must not lose that confinement: require CAP_SYS_CHROOT in
+ * the owning user namespace, mirroring mntns_install()/setns().
+ * Non-chrooted callers keep CAP_SYS_ADMIN-only behavior.
+ */
+ if ((flags & CLONE_EMPTY_MNTNS) && current_chrooted() &&
+    !ns_capable(user_ns, CAP_SYS_CHROOT))
+ return ERR_PTR(-EPERM);
+
  old = ns->root;

  new_ns = alloc_mnt_ns(user_ns, false);

Thanks,

Forest Huang
