Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=142.0.186.134
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612319;
	b=5VZof5kwtvtovmSZtRaMadKZP0xO8EN5H9Ii537XN5TxGGbki/MMOoyFKl/qCmdCVxla
	 JC0NMw7azyF1qJro+fe9dIurldA+7v5IMl2J9ZT82wbd5AjjO41mTbUmT1xzHps+WSEha
	 54yICDXhUXjdtazjHESezVHrWoLd7SVqG32xTO5Wgdd9rDk92gSQd1Sqtp7ZX5fAJ59af
	 7hnrllv/AKnRAPYeRgadV84kh0R0801b210WyryNQAqVUasQWRTvZFa+f1YMZjOo5EmcH
	 P0+6TjRHmgbP2xk7fT60sOTfFSVnMP0C8DxytUVsEZs5ZUBnW/0Xn/35UhjRYRRXYRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612319;
	h=DMARC-Filter:DKIM-Signature:X-Thread-Info:x-xsSpam:Received:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rp3+uSXmwi0EzMk9YV2JarnlJ83AD/2cki43I3TqvxM=;
	b=jRdcV3MqUisD8DkDfcYCLdFaD5mPv8wg4Rdax+T5+5ZCqHc5ZUvM8jYzgh36jsK6JKmL
	 TlBCE40WWB13jYBS/OKPQ03/eytuYJjgWa/PBdWbKFfkvlXXs7eGQxZZ9gtlIDTWIH/Di
	 RxKoU89cHp/hLtDOx/zFefgs3KzxQYBVDARo1PIl8yfpJfquAlKJJz79BTrwI9pibMQ8r
	 LMJqEnNuw6G9ryszy33CqaHmrKUm6ECcL3CsPMLmJ6McJjwirOlDg7xUwdgZaNqZNZzMi
	 1JkdFVkOwzbgUaLz2DG+Wex0y2vjljCEgY+HnK0XRSFfNFqJNDa/L3OpLxk/iU8eAbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=nalramli.com;
	spf=pass smtp.mailfrom=email-od.com;
	dkim=pass header.d=email-od.com header.i=@email-od.com header.a=rsa-sha256 header.s=dkim header.b=pxAGC2gF;
	arc=none smtp.remote-ip=142.0.186.134
Received: from s1-ba86.socketlabs.email-od.com (s1-ba86.socketlabs.email-od.com [142.0.186.134])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A110E606A336
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:58:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A110E606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=nalramli.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=email-od.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=email-od.com header.i=@email-od.com header.a=rsa-sha256 header.s=dkim header.b=pxAGC2gF
DKIM-Signature: v=1; a=rsa-sha256; d=email-od.com;i=@email-od.com;s=dkim;
	c=relaxed/relaxed; q=dns/txt; t=1796612319; x=1799204319;
	h=content-transfer-encoding:mime-version:message-id:date:subject:cc:to:from:x-thread-info:subject:to:from:cc:reply-to;
	bh=Rp3+uSXmwi0EzMk9YV2JarnlJ83AD/2cki43I3TqvxM=;
	b=pxAGC2gFvxCjnWP5xtL5UYin3/EYkbjrjpZijDogeGQaezRS/l5sPOvyVeULPub0xXnV8U4Xfoe57NiTDUKHnfpArl3LscUBD7H4fquc5Vq1o6/D3sGdOLciI5zmcaK0E8IkxCkYCr/rle2CoJrVLnI5VvHJlgio5DJdpGnZgO0=
X-Thread-Info: NDUwNC4xMi4zZDdlODAwMDE0MGE0NTUubGludXgta2VybmVsPXZnZXIua2VybmVsLm9yZw==
x-xsSpam: eyJTY29yZSI6MCwiRGV0YWlscyI6bnVsbH0=
Received: from LenovoSlim7ProX-1.. (unknown [67.149.241.172])
	by nalramli.com (Postfix) with ESMTPSA id 224CE2CE00BE;
	Sun,  6 Dec 2026 21:58:30 -0500 (EST)
From: "Nabil S. Alramli" <dev@nalramli.com>
To: mingo@redhat.com,
	peterz@infradead.org,
	juri.lelli@redhat.com,
	vincent.guittot@linaro.org,
	dietmar.eggemann@arm.com,
	rostedt@goodmis.org,
	bsegall@google.com,
	mgorman@suse.de,
	vschneid@redhat.com,
	kprateek.nayak@amd.com,
	david@kernel.org,
	liam@infradead.org,
	vbabka@kernel.org,
	rppt@kernel.org,
	mhocko@suse.com,
	kees@kernel.org,
	akpm@linux-foundation.org,
	acme@kernel.org,
	namhyung@kernel.org,
	mark.rutland@arm.com,
	alexander.shishkin@linux.intel.com,
	jolsa@kernel.org,
	irogers@google.com,
	adrian.hunter@intel.com,
	james.clark@linaro.org,
	shuah@kernel.org,
	oleg@redhat.com,
	elver@google.com,
	brauner@kernel.org,
	tglx@kernel.org,
	dev@nalramli.com
Cc: linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	linux-perf-users@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [RFC mm/fs 0/1] mm, fs, fadvise: Introduce POSIX_FADV_PIN / POSIX_FADV_UNPIN
Date: Sun,  6 Dec 2026 21:58:24 -0500
Message-ID: <20261207025825.1253994-1-dev@nalramli.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable

Hello mm / fs / fadvise experts,

This is a request for comment on a patch that adds two new advices for
fadvise to allow a userspace application to pin certain pages in the cach=
e.

Under memory pressure, the page cache becomes a bottleneck and pages
constantly churn, leading to a major reduction in its benefits. Certain
userspace applications may have some intelligence regarding what pages ar=
e
important, and can help influence the decisions that the kernel makes to
improve performance in such a scenario.

For those situations, I would like to introduce two new advices to be use=
d
with fadvise. With POSIX_FADV_PIN a userspace application can tell the
kernel to permanently keep certain pages in the cache, thus avoiding chur=
n
on those specific pages. This is achieved by incrementing the refcount of
their associated folios. When the application is finished, it will use
POSIX_FADV_UNPIN to decrement the refcount and release the folios. A reco=
rd
of pinned pages is kept in struct task_struct so if a process is killed
before it unpinned the pages, they will be cleaned up automatically.

I included a sleftest to verify the perfromance advantage. The test creat=
es
two sets of files, pins the pages for one set, and leaves the other set
untouched, then performs IO operations continuously on the two sets for a
period of time, and compares the number of operations between the two set=
s.

I executed the test in a qemu virtual machine running this kernel patch
with 1GB of memory, launched as below for example:

```
$ qemu-system-x86_64 \
  -m 1024 \
  -cpu host \
  ...
```

In the VM, we can run the test as follows, and normally, the difference
between the two sets will be minimal:

```
$ ./fadvise_pin \
  --num-threads ${NUM_CPUS} \
  --io-buffer-size $((4*1024*128)) \
  --timeout_s 10 \
  --writer-init-disable \
  --writer-disable \
  --consume $(( (1024 - 256 - ${NUM_CPUS}*2*4) * 1024*1024 ))

...
 INFO 2026-12-07 01:46:43.272    fadvise_pin.c:961  - regular  \
   writer_ops=3D           0 reader_ops=3D     5630393=20
 INFO 2026-12-07 01:46:43.272    fadvise_pin.c:963  - fadv     \
   writer_ops=3D           0 reader_ops=3D     5667498=20
```

However, once we introduce memory pressure, by using a larger buffer size
for example, then we will find that the pinned set significantly
outperforms the non-pinned set:


```
$ ./fadvise_pin \
  --num-threads ${NUM_CPUS} \
  --io-buffer-size $((4*1024*128)) \
  --timeout_s 10 \
  --writer-init-disable \
  --writer-disable \
  --consume $(( (1024 - 256 - ${NUM_CPUS}*2*4) * 1024*1024 ))

...
 INFO 2026-12-07 01:48:44.759    fadvise_pin.c:961  - regular  \
   writer_ops=3D           0 reader_ops=3D     1447001=20
 INFO 2026-12-07 01:48:44.759    fadvise_pin.c:963  - fadv     \
   writer_ops=3D           0 reader_ops=3D     3283220=20
```

Is this a valid approach in your opinion? and if it is, what would it tak=
e
to have it incorporated into the main branch?

Nabil S. Alramli (1):
  mm, fs: Implement page cache pinning in fadvise

 include/linux/sched.h                         |   9 +
 include/linux/sched/task.h                    |   5 +
 include/uapi/linux/fadvise.h                  |   3 +
 kernel/fork.c                                 |  69 ++
 mm/fadvise.c                                  |  54 +
 .../trace/beauty/include/uapi/linux/fadvise.h |   3 +
 tools/testing/selftests/mm/Makefile           |   1 +
 tools/testing/selftests/mm/fadvise_pin.c      | 967 ++++++++++++++++++
 8 files changed, 1111 insertions(+)
 create mode 100644 tools/testing/selftests/mm/fadvise_pin.c

--=20
2.43.0

