Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797612262;
	b=Rm2XDrRnAGfoj6FhtX5jbbj/fdZBq/8r+AcpM+bhYZCS4h/5DkS9EWm12Azf+Ugr5Ksd
	 Au7H+bNBJ6FG5OcQ5/7SX9+aLEgrnrBVkgY/RwaGxn5FZoJ18Mb8N5j7KIOScNwWhnQc4
	 JoiIX10brTu7qiVTLCs6rASph52WhZ9ZEhJQG4bxXCUzEem5qB54KmemTWucKWq8nWCFV
	 Uw1xynZLwyuTZChgR74eQ2ViQyMNcZb33VIaWm+EhPh2MQmyf2R9Ovdj9CSV42/m9X/i0
	 Ew2CQBYqgXgJ9sDLrS9JPCQRsIQQHa2Zq0gmjX5YpnmUG7GaLHMGymnredwcV7VUl3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612262;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=ivsmSgwG0UpDh1HN9t0llU8ep1G/tLaBA+6rV7VvmGM=;
	b=hUHAKt/4CDYt692i6R0f3HRQ9o9PfUae090zm411NbmfQlo2TJ2wtelnWbjhwtcWspLm
	 OYdqU35hgRvJjuLC7i10Bu1lYr7kH/iX0//vJi/kwTEPyuJAWr6CUknbAy0BLKE4WhPS2
	 unTeeihX/7DtCdPEUnC2gA+Qjf8X9LHnN5h5T2mUuFKMEFrTIMdICiyiGeiYxVKUSknF1
	 uIj4zzTrgb1cmt0/Iltl6VN90PKnOD9RtjfnJ4VTDa8St3iRZO7aHagyng+7rQEQ/QHhj
	 /9tdjZ6l9Y1Qc08ozfh3NUeycyJ3QDdxAenaFCZk2yAoUPQpMJs++gPTnDSZGDQnjuQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FFkPdQ2B;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SOVEBGge;
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66690606A332
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:44:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66690606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=FFkPdQ2B;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=SOVEBGge
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797612261;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=ivsmSgwG0UpDh1HN9t0llU8ep1G/tLaBA+6rV7VvmGM=;
	b=FFkPdQ2Bz5rsGpa3/tk3tQo8nNiuOo8z2ud1F16qxUU8X/uErPOyWkq6tOj2PpX4Ab+XMw
	ExbHQtZDtVdUK8HUBWbWKXqjQx5B0+rzizKBZ6ZnvAc2pwZ/JiOhlhxnjeNBCpyBI9MhIk
	k8YhObnQSZkZ3D1m6XxQ4o83dAlGib8=
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-443-LXT4c3YnMLyKpZPCeJZVDQ-1; Fri, 18 Dec 2026 16:44:18 +0000
X-MC-Unique: LXT4c3YnMLyKpZPCeJZVDQ-1
X-Mimecast-MFC-AGG-ID: LXT4c3YnMLyKpZPCeJZVDQ_1797612258
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f1a5506329so5897315ad.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:44:18 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797612257; cv=none;
        d=google.com; s=arc-20260327;
        b=YTsvepfgkAvtI2HtruslQeL25NyWTzuTcyCYx2xxqJn2UhGwdp8CeyrgRlKOwJ07nM
         uCEvbvUnFowz00ubucj2uCufEwVbkuNKyYwyzpVMG2Tm5cFpXziG6VBuZBDlzKQN8HsA
         sfhGTMTKE34crjUVqE/wYlOgx64FzdBHRez6LKXoGUeKE3h1pWvBVJ15MUZVO+aohpz+
         MeDZX0XbiQ7cJHvUFuSkGf5EDrnfFsfK1dz3r4XkIhkpQZLdWHH4OBpQMcCwGqf+CJYh
         C8+DprHYf9TY3xmiFOyZg9PXn9OOHxkR1vrDtmpNj1iQi3jENQ1RugrmD0fLqe0hFYPk
         hsMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ivsmSgwG0UpDh1HN9t0llU8ep1G/tLaBA+6rV7VvmGM=;
        fh=scGWz2UrEKddgDmjFQjhCcJlJ8/b/lywRn9au8O0ojg=;
        b=p4xiL4riY+RfgnQKbtUkG9SC/DnWvph9SRwtakUTkArOHmiWqkitlZym007rGVYabX
         egpjh8zLhuZLIuCjuit8nqJoyOPudsIIUnwLuCgxmYoRD/b33pV10h3NG5Zskq0HVvv5
         PTILsibyqhvF4kJNefRsVwMXPvp3EUalm+v6BAbpexdoSWVoWjZ5oG6lX8PdXJHz5L0n
         Dw/iLbKW0qtw2NUB+z+ME02czhYc/R0yRr5zD489jCi7jsHbpWzJYw4EmXzW7g8EjsbG
         XzaNKEBv4xVZxtPYb+DP1IK8juklqPoVVSfDZIPikyOw0WGSew+unNpkKwYPlWVh1KS7
         2h5A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797612257; x=1798217057; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ivsmSgwG0UpDh1HN9t0llU8ep1G/tLaBA+6rV7VvmGM=;
        b=SOVEBGgepGiwiXO/+bgWSQNz6rxO+eqzlfUqodldEEVqqzPoR1bIusnEqYdSmPRjf5
         RktFJkyOlK7aV3SlAQwxus2zKNY+A43ia7Z9vE2ud3Rel1qmprzBfmO1SXMRYHR3osMy
         CBnNy+G+zxowp43Z1wPGD2ZWDKt3cdFhyKytpN7n6lilJk1u+Vf1m+f9vkrXaCNmSlGf
         RKXVSgskxe5YCZPoNh4jzYkm3eWUmOs/Z04J2nM6W5HgEQ3VULI1ZmnuYk/0B9BpHrjt
         B2P+vZtGMgiurBFL87ZYl/UWT+9DOlmmO1ZyfaalzSmNk+gjGYNp52wemR63K5gfnooX
         d6kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797612257; x=1798217057;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ivsmSgwG0UpDh1HN9t0llU8ep1G/tLaBA+6rV7VvmGM=;
        b=unVkTYl/OVJsjqcSlQJp73fNKmgQt7sgDwbhqE/30zuB/5AN8bQUvzPm/vlDVzE3OF
         +JL8g2ICZg/nmhmMVJgSzPUO5yScUwU3nbjZzSx59GDP2/s6jfOux8YXYLop+emGIn6J
         Kc2YbUJrIsHoXIOHwCWjvZdvLbbnDXCjhsnAWdfBuEtGaTBTPUvuj2I79BrWXu4PJe9W
         3w9Y+WlxlPEGmJ/AxOci02IiQiDODUrELW+gxiRvrbT4/Oqmwxe+eN1X/Q40T/Kr2hKn
         +x39LXDzD0DTnfPBPdfAw+9bFHem85RJU1Hl5I52n3bQK/TWF1h1o39BeKk8Xr9REA8T
         dSpA==
X-Forwarded-Encrypted: i=1; AL+hErEFI+Kw4Ni2dJLvoOVNneY60lISlb7zBWoqDUso0dcngSCykXK3ieXGaxCquZ0BCgRIrKEWHu2S8PKRS5Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDhbKFq1BowR0AsP3Xtw4we7IIvThuwP7Dx4q4sXmW0Fh59gKB
	FFe4GUMKBJU07EHQUy2KdCg+DQzXgAsipxSt5+LwfwbLQepsLhfWCVO7g0lx0lpT2t8aX9k+HYf
	X5kmSbXE+CgU7ErOKOFh+yvNz4BOq+/xGmCgcLFeKhxTO6Oa9SOgLQMWYVfN2nEeRj5//Rz10xK
	Xoy09wIVxRIGBpMl+K5juF+2GINpJGSu9UP7pkYOt9
X-Gm-Gg: AZFdTZfLO8fJ6QlrXL5kLy+D3eJeEuHjJyMiN9wxV+ihDJ5WNa1n3ilCeZXWaN46rpY
	Smw1LHXfw7nVrwGH5wGHxL/XsjG3dG2nwgN9r8+Yz2noB6Fg6N1GMT/XtYIR7QCbqBx+1Iu1+ob
	i9or/aUT3liyauIDC+b/G3kVXhSqUifSia05jn4caxmqSkBxybvI9DC2wUHNjaK4prfN5XxOo9h
	4hhfNrPakzJzYjNEH23QOnVsSF+yc5eoW2Zkm8NRZhMsoB1FGAml0X6yzXVQ1IzNMdVcwXYQ2PM
	9/JSfmat9xsvVoaPMQQh6NTLpCG8O5w=
X-Received: by 2002:a17:902:f686:b0:2f0:446a:dd3 with SMTP id d9443c01a7336-2f5807e5124mr3270885ad.37.1797612257461;
        Fri, 18 Dec 2026 08:44:17 -0800 (PST)
X-Received: by 2002:a17:902:f686:b0:2f0:446a:dd3 with SMTP id
 d9443c01a7336-2f5807e5124mr3270735ad.37.1797612256894; Fri, 18 Dec 2026
 08:44:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216042525.65520-1-seanjc@google.com> <20261216042525.65520-2-seanjc@google.com>
In-Reply-To: <20261216042525.65520-2-seanjc@google.com>
From: Paolo Bonzini <pbonzini@redhat.com>
Date: Fri, 18 Dec 2026 17:44:03 +0100
X-Gm-Features: Aa3M54oQYs4EX41RNZ9gpdUteADrTEUHUksf2PRfXHCgmN9uRYzZJJpq_iHh42s
Message-ID: <CABgObfYz=qsFvHiUucCB8Tm8fB_oRL+uVU1hhdPhHkE8Jdtnpg@mail.gmail.com>
Subject: Re: [GIT PULL] KVM: Generic changes for 7.5
To: Sean Christopherson <seanjc@google.com>
Cc: kvm@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 5:25=E2=80=AFAM Sean Christopherson <seanjc@google.=
com> wrote:
>
> The highlights are support for posted writes for I/O eventfd and eliding
> VMA-based mmu_notifiers for gmem-only memslots (which is safe now that GP=
Cs
> don't piggyback the memslot overlap detection).
>
> And apparently everyone wanted to beat on the dirty ring this cycle?
>
> The following changes since commit 7475ea8b58616b33c04afb976cf0fbaad9dd63=
fb:
>
>   Linux 7.4-rc2 (2026-11-08 16:22:20 -0800)
>
> are available in the Git repository at:
>
>   https://github.com/kvm-x86/linux.git tags/kvm-x86-generic-7.5
>
> for you to fetch changes up to 5a6d05a6b8f3c7db0c30b792661a66e8ad1cfc87:
>
>   KVM: selftests: Test ioeventfd posted writes with virtio-ccw notify on =
s390 (2026-12-07 14:58:46 -0800)

Pulled, thanks.

Paolo

> ----------------------------------------------------------------
> KVM generic changes for 7.5
>
>  - Fix a longstanding flaw where KVM would incorrectly trigger async #PF
>    handling on fatal GUP errors, e.g. on -EFAULT.
>
>  - Allocate memslot metadata with semi-custom usage of kvzalloc() so that
>    creating small memslots doesn't burn 8KiB of data just to store a few
>    bytes (literally, in some cases).
>
>  - Skip VMA-based mmu_notifiers for gmem-only memslots now that GPCs have
>    their own invalidation mechanism, i.e. don't rely on the common flow t=
o
>    detect memslot.
>
>  - Add support for posted writes for I/O eventfds, e.g. so that KVM can
>    forward NVMe doorbell writes to userspace without a full exit.
>
>  - Fix a number of dirty ring bugs.
>
>  - Fix a variety of minor bugs and documentation/comment goofs.
>
> ----------------------------------------------------------------
> Alexandru Elisei (1):
>       KVM: Skip gfn-based MMU notifier invalidations for guest_memfd-only=
 memslots
>
> Christian Borntraeger (4):
>       KVM: Set up async page faults only for faults that need to wait
>       KVM: selftests: Test that KVM_RUN fails for unresolvable host fault=
s
>       KVM: selftests: Use UCALL_EXIT_REASON in ioeventfd_posted_write_tes=
t
>       KVM: selftests: Test ioeventfd posted writes with virtio-ccw notify=
 on s390
>
> Fred Griffoul (2):
>       KVM: Add helpers to allocate memslot metadata
>       KVM: Use kvzalloc() for memslot metadata that fits in a slab bucket
>
> Fuad Tabba (10):
>       Documentation: KVM: Fix references to non-existent identifiers
>       Documentation: KVM: Fix lock names and a lock type in locking.rst
>       Documentation: KVM: Fix the function that implements halt polling
>       Documentation: KVM: Drop the stale number of vCPU request flags
>       KVM: Fix comments that refer to non-existent identifiers
>       KVM: Fix the range of reserved arch-independent request bits
>       KVM: Fix typos in comments
>       KVM: Stop KVM_PRE_FAULT_MEMORY when the vCPU's dirty ring is full
>       KVM: Warn userspace against ioctls while an exit is pending
>       KVM: selftests: Test KVM_PRE_FAULT_MEMORY against a full dirty ring
>
> Hang Nan (1):
>       KVM: coalesced_mmio: reject zone sizes that don't fit in an int
>
> James Houghton (4):
>       KVM: Don't reset dirty ring entries that KVM hasn't pushed
>       KVM: Use smp_store_release() to mark dirty ring entries as dirtied
>       KVM: Annotate concurrent accesses to dirty ring indices
>       KVM: selftests: Verify KVM doesn't reset unused dirty ring entries
>
> Sean Christopherson (2):
>       KVM: Don't WARN on -EIO return from kvm_arch_vcpu_pre_fault_memory(=
)
>       KVM: Disallow prefetching PFNs (for SPTEs) via VMAs for gmem-only m=
emslots
>
> Shu Takahashi (Velcore Consulting Inc.) (1):
>       KVM: Account dirty ring backing pages to the active memcg
>
> Siddharth Mishra (1):
>       KVM: Disable preemption while pushing to the dirty ring
>
> Thanos Makatos (3):
>       KVM: Extract logic to get a maybe-unaligned ioeventfd value to a ma=
cro
>       KVM: Add support for posting writes to userspace on ioeventfd write=
s
>       KVM: selftests: Add testcases for ioeventfd posted writes
>
>  Documentation/virt/kvm/api.rst                     |  74 ++-
>  Documentation/virt/kvm/halt-polling.rst            |   2 +-
>  Documentation/virt/kvm/locking.rst                 |  10 +-
>  Documentation/virt/kvm/review-checklist.rst        |   2 +-
>  Documentation/virt/kvm/vcpu-requests.rst           |   3 +-
>  arch/x86/kvm/mmu/page_track.c                      |   6 +-
>  arch/x86/kvm/x86.c                                 |  10 +-
>  include/linux/kvm_dirty_ring.h                     |   9 +-
>  include/linux/kvm_host.h                           |  18 +-
>  include/linux/kvm_irqfd.h                          |   4 +-
>  include/trace/events/kvm.h                         |   4 +-
>  include/uapi/linux/kvm.h                           |  17 +-
>  tools/testing/selftests/kvm/Makefile.kvm           |   2 +
>  tools/testing/selftests/kvm/dirty_log_test.c       |  25 +
>  tools/testing/selftests/kvm/faultin_efault_test.c  | 168 +++++
>  .../selftests/kvm/ioeventfd_posted_write_test.c    | 694 +++++++++++++++=
++++++
>  .../testing/selftests/kvm/pre_fault_memory_test.c  | 102 +++
>  virt/kvm/binary_stats.c                            |   4 +-
>  virt/kvm/coalesced_mmio.c                          |  15 +-
>  virt/kvm/dirty_ring.c                              |  38 +-
>  virt/kvm/eventfd.c                                 | 100 ++-
>  virt/kvm/guest_memfd.c                             |   2 +-
>  virt/kvm/kvm_main.c                                |  51 +-
>  23 files changed, 1252 insertions(+), 108 deletions(-)
>  create mode 100644 tools/testing/selftests/kvm/faultin_efault_test.c
>  create mode 100644 tools/testing/selftests/kvm/ioeventfd_posted_write_te=
st.c
>
