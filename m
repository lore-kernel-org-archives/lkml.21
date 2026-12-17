Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797477366;
	b=Vftg+sT0eiLPP74cWUD2pj7V/saHAgGvGUCeaAZX4hjuy3DCnRX7A6Bh2Zs2E8ro+Vpk
	 NPakmke58kU45yiCqnPIiufc4DdwVmzNUNWIx726Gl3UcLZCgQ8NAV+1ZAceXXfFadeOa
	 ufhWNCat98xYipD5/MPthJU+jOoPee+Iew99oMbw0HnpT8Q/yEAFRggQR0FkGYyV6WUXx
	 wyKlz5I2q3U/FrJsvhxngz3aBdR9vqZtuzmOGieFRacgAU3KC3MSfKQsBShyAGV1TKis0
	 qeAt5UpX0iPyKf5dmilHQ+gQOlSabZwjQg4t1OVni1n4LzVpLnyHrBBRts8WCy0YKvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797477366;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=g3iBdeVHJEuO81bXKcQuAwOJItGq/TeydH3qhIgV5FE=;
	b=auu/efZ8d8ndxbMXbZYs9KeJLgoYwT8i+SJayegsM2Qte0GicMSF/xG46NuARumyDyNd
	 +MJY3VPu8Km8f1oO6barEobtKe36VyCoZFUo4og4HJ3vRZFqwqhrQS0dlRL8+5rXD2ikM
	 TBIG8EJDaCsuD/VTmT5F/EeRtayYxGjKCedy7biWZf8aCUPh0oxALe+rSEkvBseLL1wVm
	 eq4wva1UrUPEkIaZHbxxae6l02Hi3IV9LFEekOCh4+1pLO0XnzsrnQOFIhEwDE6TPtRhx
	 J9Kdzw6Wrbmu1ZBICtDHpw+AzG9VlgTUwtnTawrEuhO/X2dYqhDgVTQsg22ll3YRvqg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xfpRFWtK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B225606A320
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 03:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6B225606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xfpRFWtK
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so285272a12.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 19:16:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797477365; cv=none;
        d=google.com; s=arc-20260327;
        b=EvrIiUsf54ddp7bDI+OlXhFUjzFf3ek4JJ0qV7V0Kt7swpgxlG8R9muMFkprBCtBiz
         ngFBqa6D52hCjXthks8/r5ug8eZd6+xYGd1B6QqBJW99ddtbl+m+lJ2OeAD3b7YFepjd
         orTmBMTs66d4uqqRcd8CDzGSKfNMoE2buE42ssOMX4BUJFuwaUpbIslAvAlRS5vx3BK8
         KCiOO1uA2MJoc4Gl5ACrlvoM6EvJHbe1YDuhct0BAK7P4IBR03Esng/M5OnqS+bQ3HfU
         izHcoSJ7Oq2Ui6pONxVNrOkn8fs122DgW0O0GAje4ggHl/914WBfSlgQeSEMOET28uF7
         tT9g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=g3iBdeVHJEuO81bXKcQuAwOJItGq/TeydH3qhIgV5FE=;
        fh=Gs/PWsyozX53GNuoBSp9hNDT9nzixqV+0Bsg1D+NdAw=;
        b=Uv+2mSkcGlW/W/eBe4phrIOjPi9KFsQ4WJwcJw+DnHufYVCOikkwVHfg6susaQ1St1
         76M1v4sIcmLEiYU8+7Op1iFpYe+173t5Sw/6xj0UlqkujWLzxnxSs7+2nyuN+GKZyh5E
         /AenerbvwoiZyE83Nezk4BIi8d1/PxYFGDjimU+/Q6clsqsXPNMttjKKNP6qiiNybfZ9
         +0Mc4hacokAhsLx3pOClgTa4BG/+Xg8RMwzuFB3zxFxKCM4DOPMyINqLqn/A+XWyUSKh
         hhobKlquRpNbheCGxKSjbPxsr+T/oKoAk0IgkbdWD9oiXv5LKGqJ14ZsmoTTSg6zVBUL
         R5tA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797477365; x=1798082165; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=g3iBdeVHJEuO81bXKcQuAwOJItGq/TeydH3qhIgV5FE=;
        b=xfpRFWtKhOjrsEQWMuo3mwwjJGU4QvIeegxv9IxcsMfkwwZAaAKgwUXTxK+M9ZjjTv
         OLe++vI/rjLa991ChTEH9KYyCZIeNDkzgUPE57hrSgvlSNQg8Jo2fyvpZLq3yfrFZ5P1
         jm1t6qPj9aRU93ADXGoBTsIaOeQMPQYt6xVxIdjuT3CgqFg0Rn7jRqeHLv4FvreLA9p8
         VwIMmVOFjZcSwVRWHytIGhEG2SHiK3AI2wdqG4k3exFrkWP5BHv8m1tbbS3+AN1pzIz6
         omwOCxT2DxTEX2mpmLQoGjBY4b2Uf7PdYxwAqnvYGDuomEAQX1cIoq0Jxgc01sRgYBDc
         cvKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797477365; x=1798082165;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=g3iBdeVHJEuO81bXKcQuAwOJItGq/TeydH3qhIgV5FE=;
        b=JnONXINcGDt8Xfhpt/XjXW70IpYf9B36jrblhfFW8z0NlpqxTXJ4cCQLVHUqslRPv6
         VJWZZI+yOR/Mx9IuL+P2cdrC+OfuHJhykZXglXu5gG0rw1+N2JfJVtBzXAcFfCXZABLd
         HMygyd4CwEDmbEeO7E3Kd1fpYJXvdem4PlWfrRF1l2Art2au7bFvFULTcy4cUcOxIs7b
         /+5+Ih2zjjOAGW4BVPX6MvulMHQFANFkVuydopSo3nD/iO7UI0ZssqjbyrX1Tz8wGVsZ
         Bc/aHEZJqe6704UUkZ8OjbYb963R/3NSb5VAB2V9UUe34aoLq8Yvq0EyBk9HzIZ5hfBj
         KVAg==
X-Forwarded-Encrypted: i=1; AL+hErFaiBBG/pcXnSRFPW6kHuzP/NZ0BYg2m70LrcrLx8HdRv77G/sQyzUsDtAH5FoGGQ5UV4iRidbt12UXrDU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHHSdiHJO9Xv9ReJFPDxZKkAUwQX9PBlX04cS1kkOVGOEy5FKYH
	gmfN7PM7ruIKkFkL4YPCAEcT84OY4bRgy4wnUAQt2sRuw3gew1WEL92MIJKJQN1MrM4pwwMuYym
	vulUbYqMd28YBI3tRaMEh/XuZ6/B/58E=
X-Gm-Gg: AZFdTZdZmf9Z/PA64c5VhqJHmQvGQx+DQny+KEL4GY2CcSZITyjeff0b17qjMs1hbG/
	42of/9xYLyLn1xYGRDjVUgtYb5GXNiRdLcCv+8RLiQ+5sLb+ucrJ2OQSSdwL4PeFJcMx1VHwEf9
	2T3JRHjTG7f+GqUfoy9apviHmS+fkVbA0EqNzqnNWqu0uWZNabrlc3HAa/oOcNq3eBQaO13nPFo
	Dexu34Kj9UHvgee2Yd3TGaZQewa7gn6UN7kx5kVHTEgjT5VJte/ZnwoaWiQhldJgGeX9sKtUg9d
	ydL4RwMb4gn90nVI8JmEBIlqpoWTsrU9fNZ5XePQW1JuwO/vcBInAIfKze/8ufLL5HbyY+PWyeS
	1Dr6D2GZYPGXz6y2Ylw6PYBHBmxEYCOQYza77uPWUd1gp4nyJMAQwLiMZq/MxcYSP46OVMDruR6
	kIfJtX
X-Received: by 2002:a05:6402:450b:b0:6bd:78a:2f21 with SMTP id
 4fb4d7f45d1cf-6cb34d8fcb2mr293340a12.8.1797477364571; Wed, 16 Dec 2026
 19:16:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: samera liu <liusamera@gmail.com>
Date: Thu, 17 Dec 2026 11:15:52 +0800
X-Gm-Features: Aa3M54oivVu1hYjRgqe9Uw3NsSuKOE_JaQPgihCfSA_ozlcO5xgX_Wd1tO73PWs
Message-ID: <CAPPqa9=kRy7uJhAeMC+3G23nPgEfaf1+Fr4xEip=fh0bQffhUA@mail.gmail.com>
Subject: [BUG] sched/numa: GPF in task_numa_group after disabling memory tiering
To: david@kernel.org, peterz@infradead.org
Cc: mgorman@suse.de, ying.huang@linux.alibaba.com, sj@kernel.org, 
	linux-mm@kvack.org, linux-kernel@vger.kernel.org, damon@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

Hi,

We hit a general protection fault in task_numa_group() on an x86-64 KVM
host running a vendor kernel based on Linux 6.6. We had changed
kernel.numa_balancing from 3 to 1 while two DAMOS migrate_hot schemes
targeting DRAM nodes 0 and 1 from CXL node 2 remained enabled. This
kernel includes a downstream implementation of DAMOS migration.

Selected lines from the oops follow. Timestamps are omitted.

    general protection fault, probably for non-canonical address
    0xf4a60000f1ae: 0000 [#1] SMP NOPTI
    CPU: 24 PID: 348683 Comm: CPU 2/KVM Kdump: loaded
    Tainted: G           OE
    6.6.0-145.1.24.161.sfc.7.0.3.0068.sf6.x86_64 #27
    RIP: 0010:task_numa_group+0x50/0x2b0
    Code: ... 48 8b 80 08 0a 00 00 <33> 98 20 0a 00 00 81 e3 ff 00 00 00 ...
    RAX: 0000f4a60000e78e RBX: 00000000001454bc
    RSI: 00000000001454bc RBP: 0000000000001454
    Call Trace:
     <TASK>
     task_numa_fault+0x1de/0x310
     do_numa_page+0x2ad/0x490
     __handle_mm_fault+0x2ec/0x810
     handle_mm_fault+0x1ae/0x350
     __get_user_pages+0x16c/0x500
     get_user_pages_unlocked+0xe0/0x330
     hva_to_pfn_slow+0x64/0x140 [kvm]
     hva_to_pfn+0x87/0x2a0 [kvm]
     __kvm_faultin_pfn+0x79/0x2a0 [kvm]
     kvm_faultin_pfn+0x24/0x1b0 [kvm]
     kvm_tdp_page_fault+0x11e/0x180 [kvm]
     kvm_mmu_page_fault+0x24f/0x300 [kvm]
     vcpu_enter_guest.constprop.0+0x723/0xdd0 [kvm]
     ? kvm_apic_local_deliver+0x73/0xb0 [kvm]
     vcpu_run+0x6b/0x3c0 [kvm]
     kvm_arch_vcpu_ioctl_run+0xd8/0x3c0 [kvm]
     kvm_vcpu_ioctl+0x21e/0x640 [kvm]
     __se_sys_ioctl+0x88/0xc0
     do_syscall_64+0x55/0x100
     entry_SYSCALL_64_after_hwframe+0x78/0xe2

The faulting instruction at +0x50 is xor 0xa20(%rax),%ebx. The read
address, RAX + 0xa20 = 0xf4a60000f1ae, matches the reported address.
This is consistent with the PID check after loading cpu_rq(cpu)->curr.

Using the cpupid layout from the crash analysis, (0x1454bc >> 8) &
0x1fff gives 0x1454 (5204). This matches RBP, the index used in the
preceding lookup. CPU 24 was executing the code.

Could a slow-tier access timestamp survive a move to a top-tier node
after the mode change?

A review of mainline at db76e4b3b62c shows how this might happen.

  - folio_migrate_flags() in mm/migrate.c resets cpupid on a tier
    crossing only if NUMA_BALANCING_MEMORY_TIERING is still set at
    migration time.

  - DAMOS can call migrate_pages() independently of
    should_numa_migrate_memory(). A slow-tier folio could therefore move
    before normal NUMA balancing replaces its timestamp.

  - task_numa_fault() in kernel/sched/fair.c only checks cpupid_valid()
    for a non-top-tier mem_node. A later hint fault on DRAM could pass
    the stale value to task_numa_group().

We have no per-folio trace linking the faulting page to DAMOS and have
not confirmed mem_node at the fault. The migration sequence above is a
hypothesis. We have not reproduced the crash on an unmodified upstream
kernel or tested an upstream fix.

Would it make sense to clear cpupid on slow-to-fast migrations even when
tiering is currently off? Is there another path that should already
invalidate the timestamp before the scheduler uses it?

A related discussion about the cpupid check is at

https://lore.kernel.org/lkml/20260320092251.1290207-1-donettom@linux.ibm.com/

OpenAI Codex assisted with the source comparison and drafting this
report.

Thanks!
