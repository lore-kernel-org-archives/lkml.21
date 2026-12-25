Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798197627;
	b=s6Ctrt35jdHqJxCgwsQGS7HLuJSHvbVl7Af+DTdrHTBsnDCMATwSqR0W64QTFNGAX/0B
	 M6LrAcSIgHgOqUBlrCMVlxLFuEWj8RrA9dqWtmOkEtDcXwDyesISpHCMVx/TH6gTeUSS6
	 ejl7kUWIUyObGvWzAuy1b07LPcSBtLxKKttLmVuwNMNvty8742AuDv3EHFcn+hz1E0fEt
	 Ylua1o6KVoArMPf+35WYkkhdoPKQNCQv56IwOLUU9gQAKkegvk2rga4pcYAgOGrJpv8eW
	 a34iMNA7FSJg7DQYP/AxUMbE6bQM5Mq63T0DD521vMmkPtaagry4vWuAT0ZBdyYuT6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798197627;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Lngzy9BDG5uBORzo7yXvjYi3VZ3fBWt1F9rWxeAnj4U=;
	b=fgJvW8rOYwuF0c++MES2FWmGrigqGv1T9mvfW56K8HJCWKMTtZyof1snk8fti0otUkh5
	 MzbLo9cw9W8PbLF3pBrFocpot8f9a3e4wbWMKYYdNuHlmMLkIw5gJuo5FfjdwlPwbvblE
	 Y3d29KOzuOIwBHeSBkmxCIri50w2Sd2Wj+INb/PY0O2f/WL/AYPMV6u36MBW5Cc/BV4AL
	 aWk9lSFePXrji+C89lGJxOOpJDZgfLRlURSErrIADLb6Y6+uwiBbheErSwmo6kFgmcCsC
	 DqCNQEkFDMDhOPzyFW2La57Zi6Bp10QW/63hAfnHARsKWTWGznW2sJK18Kb7XIfa3dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMCFaqw6;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89105606A320
	for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 11:20:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89105606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VMCFaqw6
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-38abd922fc3so5378320eec.0
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 03:20:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798197626; x=1798802426; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Lngzy9BDG5uBORzo7yXvjYi3VZ3fBWt1F9rWxeAnj4U=;
        b=VMCFaqw61QlfpRgheWu+UgGgf75HRlXt0vmxUrOZLUGcyjfQuxYjtIvlkXKRKyI8Ez
         oATR5JlGZ+2pqC1JSVJBSgNekZbSW8pUyO22qahXaD8b/YwF/F6POeQlrGuxJvWpfX0y
         sfjkOUW5MAxOwf/hInraL++Bz+JV94c8tFyToyOB79owfZrg74os+mBOaVGfsUed0F0E
         wHZgXtsse1hnIvfeQDl+9y8VBAfIkGC7T+WtIo/tcDimO18+oX0wl3Cx2A86x0rwdPG7
         thj+mhdZOLW66WTq3Pf/5MPnXZGd9CYM5B8/0MXQHKIS+YYn3qqQ8OBQUn5yXNdAnpWY
         O4CQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798197626; x=1798802426;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Lngzy9BDG5uBORzo7yXvjYi3VZ3fBWt1F9rWxeAnj4U=;
        b=jCYoBZGJEm4hDzptWNttaAHtXrgAYcPUYw5lNw9OeinGMBh21XjbLMwaFn6Webith/
         mU5Tyq8XizUJF7y8ZRYZgRW16osvYS/y4g32K7lOG45PWtNs+UQoG/x4uoRyfLTSNlMq
         lvzLrXx0WuzSBcbNcMK/9mH7ENu/yIfcCvD3CWpHRwZY3lB3Idwv2pp6RXkk/im5nB4h
         ruyG3EtF6quMA1SKjsBWPcORA+l7n10qbn1Ywst6S2bpVcQ1YK+6ch6GC7cnx/15Zyx7
         s03kh2/nBZqQ8PTHycg+9eqGeF+LSS0biZD/Pt4PfaGAuQve5jSnpXtfVyXA6Xe+Pkp4
         zYvQ==
X-Forwarded-Encrypted: i=1; AL+hErGvj9kZaDKh9hzV64SoDLWAcQQFoby+9Rzh6fcLnoqpgFNkVODus1U8Sq8pAs/t/xwUGtgRTujV+kpwtXY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFaA/2roVKClcwvwwhoBrUgpJqiTWVwK7TvcnO+CNIOq3F53OFZ
	MkAyeSkPQy3GaPUr7XbWmbt1K7rDmQTKtQyTCuNUX8E7K43/zlfX01l3
X-Gm-Gg: AZFdTZd7dnbCMKut65AIhsoFRauzyerzitQkweocIb4w1iGRI0dmt2n1kzyqOPMBJoH
	78SfxICLIn2dRzmP1EKlqtc7x/MkKBBUxaOSdLaYaEAK/KdH7wRKKZMbgydukl4BOuor9oTA+Ll
	kGGV0pOmZOw39a476X4yXcqvmLw9ZvOoC6NVR/LECo+1rqSCZq3DUpOMw2J6QjWxvlBseJJOdKa
	e5T7vfsLR9YIBc3GxJnZHY2ezfG243LbiqIKbV7yYC1TQEu9yhiQUIVNaTxBOVtlebD3nVLxpEX
	XpQXrQ0Bv63lvbwEifwXWQZKPVC+RgEE1brnvdeY4Qo5p9pJU6DMikwcwAho12E2yUoEFMxPgty
	FVWDtkTOmMRM0M3Sf7zzRn4ldb/m28q0VgokT8W5YDa8vuDkcgbkwLJJAEiXsqYHK3ym3sCvPqB
	IFICSF4rmGNAeGqjzun4InFjzxNIytHEKqf/TfxkRxoylaAj0kZX9oXclcV4ubEbJc+ntYsxdff
	VwZMPy3XEhmEqr81lTiw+zsQvn2OXcNaXrtvXXkmTVehrcN6uV4qBmNF5WfXgkPCuV9/sgkp6oc
	uZAbYrcIXpUJau6zUWR8EkoUtqjhGhlZIlKKZP/o8uPge6iEaCuYeVXnz0Y06XXfmKcuFmrHxUu
	xw3eT7e3pGToSC7GLzhsEjp7pGIH9lxUBwnwN8G1YsoLa
X-Received: by 2002:a05:7300:6d08:b0:38d:13b:21e5 with SMTP id 5a478bee46e88-38d013b264cmr14899659eec.1.1798197625461;
        Fri, 25 Dec 2026 03:20:25 -0800 (PST)
Received: from DESKTOP-TQQQPP3 ([211.226.111.4])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a363e7csm59227840eec.17.2026.12.25.03.20.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 03:20:25 -0800 (PST)
From: GeunSoo Son <soovwv@gmail.com>
To: David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>,
	Christian Brauner <brauner@kernel.org>,
	linux-btrfs@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] btrfs: don't snapshot between mounts with different idmappings
Date: Fri, 25 Dec 2026 20:20:06 +0900
Message-ID: <20261225112006.460973-1-soovwv@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.2
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

A user who is root in a container and also has an ordinary account on the
host can become root on the host through a setuid file, and can read some
files that only the host's root may read, by taking a btrfs snapshot
between two mounts with different idmappings.

This needs a container in a user namespace whose root is an idmapped
btrfs mount, and a host directory on the same filesystem that is shared
with the container, writable and without an idmapping. To read a file,
the user must also be able to open the top directory of its subvolume on
the host, and passes that file descriptor to the container.

The container's root has capabilities only in its own user namespace, and
could not open the file through the same descriptor. On the host, the
same user could neither read the file nor take a snapshot of the
subvolume it is in. An ordinary copy of the setuid file in the shared
directory belonged to an unprivileged uid on the host.

I tested this as a user of the "incus" group with Incus 7.8 on a host
with a btrfs root. The user shared a directory from their own home, which
Incus allows by default. Members of this group get a confined project,
and the Incus documentation says that confined projects prevent users
from gaining root access.

BTRFS_IOC_SNAP_CREATE and its V2 take the source subvolume as a file
descriptor, which can come from another mount of the same filesystem.
The check of its owner uses the idmapping of the destination mount, so it
can accept a subvolume that the caller does not own. Using the source's
idmapping there would not be enough: the check only covers the top
directory, and all files in the snapshot keep their on-disk owners. On a
mount with a different idmapping, the same files belong to somebody else.
A setuid file that the container's root creates on its idmapped root is
owned by uid 0 on disk, so in a snapshot on a normal mount it is setuid
root.

Refuse the snapshot with -EXDEV if the idmappings differ. Still allow it
with CAP_SYS_ADMIN in the initial user namespace, for container managers.
Other users can no longer snapshot a subvolume into a mount with a
different idmapping, even if they own it there.

I led this work and used an AI coding assistant as a tool for research,
code, tests and text.

Fixes: 4d4340c912cc ("btrfs: allow idmapped SNAP_CREATE/SUBVOL_CREATE ioctls")
Cc: stable@vger.kernel.org # 5.15+
Signed-off-by: GeunSoo Son <soovwv@gmail.com>
---
Tested in virtual machines, each result in at least two runs or two
containers, xfstests once.

Without the patch, becoming root on the host and reading a root-only file
both worked on:
 - Arch Linux cloud image, which comes with a btrfs root, updated to
   7.3.10, Incus 7.8 with its default settings
 - Debian 13 copied to a btrfs root, 6.12.122, Incus 7.8 from the Zabbly
   packages with its default settings
 - the same Debian setup, LXD 6.10.3 (snap), user of the group set in
   daemon.user.group
 - Fedora 45, 7.2.11, SELinux enforcing, Incus 6.23
 - mainline at a79543c10b20, Incus 7.8 and systemd-nspawn
 - 6.12.123, systemd-nspawn
On Arch and Fedora I first gave root a uid and gid range for containers.
5.15 as the first affected version comes from reading the source.

With the patch, snapshot creation fails with -EXDEV in both cases on the
same mainline commit.
Snapshots within one mount, by the host's root from an idmapped to a normal
mount and between normal mounts, and between two mounts with equal
idmappings still work. So do copy, snapshot and restore as the Incus admin.
The systemd-nspawn tests with the patch also ran on a kernel with KASAN and
lockdep, which reported nothing.

The idmapped and snapshot groups of xfstests give the same results with and
without the patch: 39 pass, 6 are skipped, and btrfs/284 and btrfs/339 fail
in both. I ran them on 204d9a62039b, which has the same fs/btrfs.

mnt_idmap_equal() is new in 2eaf29389c66 ("ovl: compare lower idmaps by
their mappings"). btrfs for-next at 754436863abe does not have it yet, so
this patch is based on mainline. 6.12.123 does not have it either, so I
tested this change there with a copy of the helper, adjusted to build on
6.12.

A reproducer is available and can be sent privately to the maintainers.

 fs/btrfs/ioctl.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/fs/btrfs/ioctl.c b/fs/btrfs/ioctl.c
index 28fab57..e790635 100644
--- a/fs/btrfs/ioctl.c
+++ b/fs/btrfs/ioctl.c
@@ -1235,6 +1235,13 @@ static noinline int __btrfs_ioctl_snap_create(struct file *file,
 			btrfs_info(BTRFS_I(file_inode(file))->root->fs_info,
 				   "Snapshot src from another FS");
 			ret = -EXDEV;
+		} else if (!mnt_idmap_equal(file_mnt_idmap(fd_file(src)), idmap) &&
+			   !capable(CAP_SYS_ADMIN)) {
+			/*
+			 * The files in a snapshot keep their on-disk owners,
+			 * which are different users under a different idmapping.
+			 */
+			ret = -EXDEV;
 		} else if (!inode_owner_or_capable(idmap, src_inode)) {
 			/*
 			 * Subvolume creation is not restricted, but snapshots

base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e
