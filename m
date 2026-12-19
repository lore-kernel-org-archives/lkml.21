Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797662963;
	b=NAvR3yRQZPOtP7MdT+xdH7Gh6osSXgq43uLdtPGFcjI81laZJaFhuyctw8IvA6lXW3tR
	 omaxyL9X/R1DIgJYZ4BVlNyOjYbbU6ODz7AJRNeMvqwzzR8+9cn55ZTSl1JHY6ANzNNxM
	 8f1Y+mpy7H8R2uUAgNU5YbZeerICr6G8Sa0xQuMntXnK8WPBvzw9hvOT9QwMHUZIXAGGR
	 K/6AJuVoa6jsxgpvasxpy3xYVpaj0XOkRSoEVkuOK/dCqSnlj6dU7mMFQ3C5kfqceLNLJ
	 D65mrkflH6Ulna6grV9El1x5/Tmed17kloo5BjPeJODCJGGve6egyGSpEs6Vfoc0vkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797662963;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=RvFz4nOM4r5Cj1e4Xy6f0iIqriYsM+cTGKHklV9sIm8=;
	b=QDiYqGUA0N84EWzyephCDoOb3G0lvTf2lLZgdtonLUa0hcQ3kyr9cr+0nTVu8tddexse
	 5RT49yVR0FdlylBtVY3zbwWd/1xMboXh0+g8D1A22Q5+cC4zhFK+mXaLsO4xNyIwOBE4G
	 BLfCYjr4VNKtK6Gp+LatvZORXkH89B7mK0/EROFGXUbOHnMhTIsDcBybR9JL+BWacp3Kd
	 vM+eSYb9VNngeH+qSQqMxexhP1b1GGACDrEMyk3H3h2cAcZrD8wOSJ8w19NCFfnY41CHH
	 lxNgFLMWh1Fv7fVxHhzRxAJwHkVZnTijWQnp3eizhFdiIHOIuqxPUT4IWa3iJBrvnMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L7eo2YlJ;
	arc=none smtp.remote-ip=209.85.222.54
Received: from mail-ua1-f54.google.com (mail-ua1-f54.google.com [209.85.222.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0CAA606A32D
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 06:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0CAA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L7eo2YlJ
Received: by mail-ua1-f54.google.com with SMTP id a1e0cc1a2514c-990fbae94f5so1502836241.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797662962; x=1798267762; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RvFz4nOM4r5Cj1e4Xy6f0iIqriYsM+cTGKHklV9sIm8=;
        b=L7eo2YlJ35vZPXqG5QunsOR3ruW8DHH04ndbt84xOEhLDyyOrgP0UhcDZBXzhzw926
         9iyeAXJpfiKLAldyMQM+bFFqFwqMHMNMpeu+aajCeWjQbuanyouKsKPJmObuCsJr5UvB
         qEkUc/S+SQpet4U7T5H8r/Lv6GHNcuGwSE+PuJIFU1a1z48Q7/I94pXm1nV7GxGyjG8f
         WHZi++Xo+MGH0IKup0SPwjTFkVaAFqhjSup0IKdXn5/61/L22tHFM6Q+hh5/XwvVt7aB
         QYaSN2nmIYGvfzLR6tiRPqs8hprV4H/4d4iNv2bE41wsftV77om1+cWGga9wIpjrJ1/G
         A9mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797662962; x=1798267762;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RvFz4nOM4r5Cj1e4Xy6f0iIqriYsM+cTGKHklV9sIm8=;
        b=CjtyYGMAHK4LGdNAzlsJfiPiaZ1AVWavgMq75o0ZNlKc6BKSo4gvlHADrR4kxMqZ/j
         T1MVZV6dZ6qw6Xmjedb3bC7dr3Gf9WcnznArOtcsQkexVp7wJ4sPkzYkwMlkgZP7J3sW
         iD5zniFsrWwT7K1LWbklTx/H1Pa8Y6uNLoMDg3MzWHe23rTITSfU/EsBUMddlbGyWlmy
         cCRjyzKYcIj+kiOXI9lx6T++W8I+REjLOv8PMgJzunrWEC1mhqXu6qll3XbjnWhwRg8l
         bX9LuLgFYM3IwT19kzYSie7EdyrG654HQUhHJyl3HpUibvLprIW3JmgzgwLM2x1nPUEU
         k0Iw==
X-Forwarded-Encrypted: i=1; AL+hErGe3tOMNKhfwwdZ+cD55B1MoZOyanFB+oepRKaPgGeMw1Bc9uEtcvsNh3OlKTO8ShyUsZjLLqt23EmMeB0=@vger.kernel.org
X-Gm-Message-State: AB4q+uErCq6odiq453feXbXjAJE+IyCWZz7vMy4QDucWOopdtDcm0Zjz
	sQLKpW/x1EciyfobArSBnHONXvKEtJuJPS0q2X5QTbPYQppqJCTG6YxP
X-Gm-Gg: AZFdTZdDBJPbH5ohdxVqqG0qSyTgs4H6AX85Xz3tsFMPMVcEvrNrxX5UUNoh03QXwJW
	poiIw32kFoC+Hxoo6iy+AZWE9C4lfagSyRUF4F713XDriIFSjUay1QhitXViCNHRnol9TXAIeSS
	4udl/WcVqoJmAxsOM63MW4OKgVOpEJulaRsEUgFX9tQj679Uw57X8e77LkD23vq9gJHx82RQw8n
	hY85eOlJ3WmwvWiKIUdRG4r82uNt9jtigo9fOTHYJveoreHehZdbfS7TdZk8a1HB8WVo9UCSK5R
	mBSEwikAYCK1z6g5zKwBpSgtGM8zVkQ990IPai4tVF0db2E2+2ak+6x4zJ8FXywT0wj7nCM38cE
	Pyaultwo3LwNd9w10rfszOGylOMowBQXO4R6KvMBr5iwBPQ487MYDw5oOyNNUi13S3C4N9kkC1M
	+iKokkAcl2zbpnQIaaryvYV8ANAv9QAZ8RpwfC3ss/exx2nLAGKj1RQ02DfJm7hJonVDRfyQMvN
	AjLNlv+od06tZv90CNOnAquaYbhfyHqPBr3I3G37YBUhCpQruZZE13ayKODFnRXJ8/OumSwupgY
	AwuRFQIvjThCc22wa62blLPzMS+3oIDd3XCtk6u3R9uUzgtjUuGf4en21frj3e5o4iiLJIEWbmr
	YsRRk7XU+0WCTWx1xcqtNQ1uVyuQ+us1GNn77fc5yjuRhuGva0AmwYhLu
X-Received: by 2002:a05:6102:4498:b0:7db:320c:8f3a with SMTP id ada2fe7eead31-7dd908e79cbmr273602137.27.1797662961536;
        Fri, 18 Dec 2026 22:49:21 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id ada2fe7eead31-7dd908f8bd3sm314495137.9.2026.12.18.22.49.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 22:49:20 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 22:49:17 -0800
Message-Id: <DNOIC1WIL7QU.IGQRR2DV7CQG@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Josef Bacik" <josef@bacik.io>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
Cc: "Martin KaFai Lau" <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>,
 "Yonghong Song" <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "Mykyta Yatsenko" <yatsenko@meta.com>, "Shakeel
 Butt" <shakeel.butt@linux.dev>, "Christoph Hellwig" <hch@infradead.org>,
 "Matthew Wilcox" <willy@infradead.org>, "Darrick J. Wong"
 <djwong@kernel.org>, "Christian Brauner" <brauner@kernel.org>, "Jan Kara"
 <jack@suse.cz>, "Shuah Khan" <shuah@kernel.org>, <bpf@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 1/2] bpf: add bpf_file_readahead()
In-Reply-To: <20261211-b4-bpf-file-readahead-v2-1-4a0e6325a0fb@bacik.io>
References: <20261211-b4-bpf-file-readahead-v2-0-4a0e6325a0fb@bacik.io> <20261211-b4-bpf-file-readahead-v2-1-4a0e6325a0fb@bacik.io>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 14, 2026 at 07:09 AM Josef Bacik <josef@bacik.io> wrote:
> Add bpf_file_readahead(), which has a worker call vfs_fadvise() with
> POSIX_FADV_WILLNEED, so that the program can try again later.  The worker
> uses the credentials of the file's opener, and charges the cgroups of the
> task that the program runs in.

This is quite heavy.
can we defer vfs_fadvise() to that task, like fput() defers __fput() ?

  task_work_add(current, &ra->work, TWA_RESUME);

The work runs on return to user space, outside of rcu_read_lock_trace().
systing can call the kfunc from a syscall prog in its own thread.

Then no need for bpf_file_ra_wq, bpf_file_ra_tab, the lock, the limits,
the memcg/blkcg switch and __fput_sync().

> The worker may wait for the file system for a long time too, so there are
> only 32 work items, and one super block can't have more than 8 of them.

One stuck FUSE server with 4 mounts can still take all 32:

  bpf_file_ra_work()
    vfs_fadvise()
      fuse_readahead()
        fuse_send_readpages()    waits, no timeout by default
    ra->inode = NULL             not reached

Then every prog on the host gets -EBUSY, even for files on ext4.

> +	ra->file = get_file(file);

This can keep the file open after the task closes it.
With a prog on lsm.s/mmap_file, like in patch 2:

  task                           worker
  fd = open("foo", O_RDWR)
  mmap(fd)
    bpf_file_readahead()
      get_file()
                                 vfs_fadvise()
  munmap(), close(fd)
  execve("foo")  <- -ETXTBSY
                                 __fput_sync()
                                   put_file_access()

The diff below replaces patch 1.
It's a vfs kfunc, so it goes into fs/bpf_fs_kfuncs.c.
What changes:

                       series               diff below
  -------------------  -------------------  ------------------------
  stuck server blocks  shared work items    the calling thread
  ref from mmap_file   can outlive close()  gone when mmap() returns
  call from bpf_wq     works                -EOPNOTSUPP

Pls check that systing still gets symbols for 98% of the frames.
I compiled the diff, but didn't run it:

diff --git a/fs/bpf_fs_kfuncs.c b/fs/bpf_fs_kfuncs.c
index 35ccd98..4eca951 100644
--- a/fs/bpf_fs_kfuncs.c
+++ b/fs/bpf_fs_kfuncs.c
@@ -1,12 +1,14 @@
 // SPDX-License-Identifier: GPL-2.0
 /* Copyright (c) 2024 Google LLC. */
 
+#include <linux/backing-dev.h>
 #include <linux/binfmt_misc.h>
 #include <linux/bpf.h>
 #include <linux/bpf_lsm.h>
 #include <linux/btf.h>
 #include <linux/btf_ids.h>
 #include <linux/dcache.h>
+#include <linux/fadvise.h>
 #include <linux/fs.h>
 #include <linux/fsnotify.h>
 #include <linux/file.h>
@@ -14,6 +16,7 @@
 #include <linux/lsm_hooks.h>
 #include <linux/mm.h>
 #include <linux/net.h>
+#include <linux/task_work.h>
 #include <linux/xattr.h>
 
 __bpf_kfunc_start_defs();
@@ -498,6 +501,70 @@ __bpf_kfunc struct inode *bpf_real_data_inode(struct file *file)
 	return d_real_inode(file_dentry(file));
 }
 
+struct bpf_file_ra {
+	struct callback_head work;
+	struct file *file;
+	loff_t offset;
+	loff_t len;
+};
+
+/* Runs on return to user space, outside of rcu_read_lock_trace() */
+static void bpf_file_ra_work(struct callback_head *work)
+{
+	struct bpf_file_ra *ra = container_of(work, struct bpf_file_ra, work);
+	loff_t off = round_down(ra->offset, PAGE_SIZE);
+	struct file *file = ra->file;
+	const struct cred *old_cred;
+	loff_t end, step, len;
+
+	step = (loff_t)max_t(unsigned long, file->f_ra.ra_pages,
+			     inode_to_bdi(file->f_mapping->host)->io_pages) << PAGE_SHIFT;
+	end = min(ra->offset + ra->len, i_size_read(file_inode(file)));
+	if (!step || (current->flags & PF_EXITING))
+		end = off;
+
+	old_cred = override_creds(file->f_cred);
+	while (off < end && !fatal_signal_pending(current)) {
+		len = min(end - off, step);
+		if (vfs_fadvise(file, off, len, POSIX_FADV_WILLNEED))
+			break;
+		off += len;
+		cond_resched();
+	}
+	revert_creds(old_cred);
+	fput(file);
+	kfree(ra);
+}
+
+__bpf_kfunc int bpf_file_readahead(struct file *file, u64 offset, u64 len)
+{
+	struct bpf_file_ra *ra;
+	int err;
+
+	if (!(file->f_mode & FMODE_OPENED) || !(file->f_mode & FMODE_READ))
+		return -EBADF;
+	if (!S_ISREG(file_inode(file)->i_mode) || (file->f_path.dentry->d_flags & DCACHE_OP_REAL))
+		return -EINVAL;
+	if (!len || offset > LLONG_MAX || len > LLONG_MAX - offset)
+		return -EINVAL;
+	if (current->flags & PF_KTHREAD)
+		return -EOPNOTSUPP;
+
+	ra = kmalloc_obj(*ra, GFP_KERNEL_ACCOUNT);
+	if (!ra)
+		return -ENOMEM;
+	ra->file = get_file(file);
+	ra->offset = offset;
+	ra->len = len;
+	init_task_work(&ra->work, bpf_file_ra_work);
+	err = task_work_add(current, &ra->work, TWA_RESUME);
+	if (err) {
+		fput(file);
+		kfree(ra);
+	}
+	return err;
+}
+
 __bpf_kfunc_end_defs();
 
 BTF_KFUNCS_START(bpf_fs_kfunc_set_ids)
@@ -584,11 +651,21 @@ static const struct btf_kfunc_id_set bpf_fs_kfunc_set = {
 	.filter = bpf_fs_kfuncs_filter,
 };
 
+BTF_KFUNCS_START(bpf_fs_common_kfunc_ids)
+BTF_ID_FLAGS(func, bpf_file_readahead, KF_SLEEPABLE | KF_PERFMON)
+BTF_KFUNCS_END(bpf_fs_common_kfunc_ids)
+
+static const struct btf_kfunc_id_set bpf_fs_common_kfunc_set = {
+	.owner = THIS_MODULE,
+	.set = &bpf_fs_common_kfunc_ids,
+};
+
 static int __init bpf_fs_kfuncs_init(void)
 {
 	int ret;
 
 	ret = register_btf_kfunc_id_set(BPF_PROG_TYPE_LSM, &bpf_fs_kfunc_set);
+	ret = ret ?: register_btf_kfunc_id_set(BPF_PROG_TYPE_UNSPEC, &bpf_fs_common_kfunc_set);
 	if (ret || !IS_ENABLED(CONFIG_BINFMT_MISC_BPF))
 		return ret;
 	return register_btf_kfunc_id_set(BPF_PROG_TYPE_STRUCT_OPS,

pw-bot: cr
