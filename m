Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687247;
	b=yGa0R8rhso0tB/SG0I8jReNKzIK3ucIz3mlHUbPzOhz0VzR3Q8UP76HBXJ1xhfRixziQ
	 FFr6+jTt87DgB/2jDVBDeoZyYBanqTq1UwCKOrcu9v6GcWZCD0csOU4/VrARELltgPoez
	 CRTBStb9Z3yUSxg9n6TalyItvFmV2XFU2qrD0KugePh/gh3MZIeLiL/zjkbVeLQPDb2zk
	 LLqFu7QFekj7vDNjis+8Ot6uXd9zA0wSGoO2uzS9L2NLdUH+a10EelkZQQNKDVb02ePBd
	 /1QNBnTK0Hlex7SoVpkh5S9DI0zg+Km+HWMxSCIyVMWsZ3ks/Qh6+PF/Ye7cjhIEEGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eNmzj1d2qC3Ja0Z8iuheUxQ1yiQSgk7If87fzhRfReo=;
	b=f32HVfzQRngWo6xpkiC6wYvzyRLyDMNPRaIv+7X9y2pmzieuWNODv9jbet7GaCQk4GI8
	 8E7CNWIHDDnvOroCVMnJytti9gimwlpzuCuSPeAH8ERw3FI79dPsLmWx4VW619dx+Qe4l
	 epV523YizR6G+alfOIrY70emFSIvT0KIJLc+Vaoj5sX9gZhmOESEkBBxQmxX0r3jRtZHY
	 5W4HSJqtekXaWXh7PQn3rUUYH4sJ1vpilBFwBXgnM333d9dpywfdC5g51MxWIAxK4MwOW
	 M0hNLoBL++0vNUI2Zq7MgASmOds9mive6/KMPNz+miWac8fRvJd7DFt64ZfdRUpONgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYsfymYH;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B90CE606A332
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 13:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B90CE606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYsfymYH
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so1306120a91.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 05:34:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797687246; x=1798292046; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eNmzj1d2qC3Ja0Z8iuheUxQ1yiQSgk7If87fzhRfReo=;
        b=rYsfymYHCRbmR8RViOp1SaGhPlxIEL8gdDFscJ7pf8QaGv1SRWC31vEQiCIbE7XQCp
         lqQjGWi0mLZTNHxWQcnxlYjTF8FnzpsceYOxSEdWrAAQqKynmFoPZg5d+okuKcdW+DqL
         hu2HIIXgZ51whCscVvvuy0+S9w+NYtkmbcGlb3qW45kKmzYTGJuhWDevSgIXZDQgkemM
         tXQOnuScnwdHaQS+uEy37ElAdBco2+JJRkfUABulPaanEJRwsLoOTD3tbqcWfxmWwiHS
         tBqYBy5kONGbs3VDKosWqnZhhKmYWmwoAnPjzKe6OYlvgoaTgPAH5tzut5w1DVbT0CYt
         NwnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797687246; x=1798292046;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eNmzj1d2qC3Ja0Z8iuheUxQ1yiQSgk7If87fzhRfReo=;
        b=rVo9lOSy23PslXo8Po0bNIB3JYt9aNuF1qsg6MIbHrIoiCMEAl+iyoQqubFlBDgr6V
         s7oJ1X4H0VQEnn2lQ6GaknWnOBPqn5MJ/CK5yaPlnGI8910Soge9HebSctKh9FVMnRUr
         gpdsY9fW7m9/ZTRoUs0/4qDHVav9nIsZcgTxE5Z5QUX4ym9WcizZ+91C/ALiu4xTIxpl
         M6RcdOoJt4GXUoM4T8lUNXk1RcFq82RUKFi2crJZI017KKUAXu5Yk9VHHNiDV6FDEQN/
         g6TeuPtidGc1XfdVtEZrolWwujC3p4kjWCl1JHMFzkVTmGGxeA0cU9PPRdA879qWwgyX
         GHMQ==
X-Forwarded-Encrypted: i=1; AL+hErGMLhIFw/1Q7Yw+Q9l1XbRPpUEwO916E+OKgeyr84DKyxShTHHGtBPT0UBPA2hmPDxy+OFB3swiBtI8nxs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGcYwFxNjIZvs4Zgvye2D/qrcGW1Ljxil5klGf6QjVBTC0u1kLJ
	l8MyyFQbch0+ETovdsTFA6g87GySuMO3B3LZX98pvdiUtzzk0FAQ68u2
X-Gm-Gg: AZFdTZd6JDc3XclpR3hYK9kXWOnNCpwpRxF5qdq6Qo2rLo36RbrrAcbgZTPkeeCzQhj
	YX5BphHLQ32QQD9w3yCQHAVWH4u1fX6wrg19T8tkP+GHfEgJS32S+fs2Z3U51eqnDyE7tLzvf0W
	pg6+M1FoNznxrJVAsA7GmRfsw2cB/UCRoTeZfVAVAELDdkuzjnsQitoBVS6uSzoNVkLqOTRBoQX
	KgyuVev2BzzrJpYFHaRUwALjSNRjWE8NpHU7t4iniWR8XEfhPqPk/gLTRUnEy37Ub+T7SnnM6mJ
	JBuSYV6W7FB8tKORU8IoyVML5e9bLdpyLcK4DLK6KIRk2LpnJWJaSh9p7IDzPcT2k1nd1MRczvS
	kVbBDDkFIcqwc6pmAQvMPx9W47waYjxx9lHADZrMf3nIHRnk/v6QRbh5JcXXOvOX4shPpuAFhix
	R7vJIqEnjeX4mzD7DdPkAs2ivSqeYRt8v6CVAZRgnukk7HpMH9b4EgUigB46Aenzsba6wfuizi6
	xmj54go5u3UbOP+qOvGw6FUUmrSx9nO11No7xvmScbc8z/TntMTLoWk10XpiDW6lIoO7ZgW3zRr
	6tizd1iwb22d4Rct7kLpUtJlv0Jg6kSC9clMejmLE4+ly6fusA==
X-Received: by 2002:a17:90b:4fd1:b0:3b0:9cc6:62ba with SMTP id 98e67ed59e1d1-3b9b418645fmr1271407a91.38.1797687245851;
        Sat, 19 Dec 2026 05:34:05 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:25af::3c1:10])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b087401bsm3013041a91.8.2026.12.19.05.34.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 19 Dec 2026 05:34:05 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Lorenzo Stoakes <ljs@kernel.org>,
	Wandun Chen <chenwandun1@gmail.com>
Cc: liam@infradead.org,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	akpm@linux-foundation.org,
	vbabka@kernel.org,
	jannh@google.com,
	pfalcato@suse.de
Subject: Re: [PATCH] mm/mlock: skip __mm_populate() for MLOCK_ONFAULT
Date: Sat, 19 Dec 2026 21:33:52 +0800
Message-ID: <20261219133352.42019-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <amC9AO3YoSnKewkp@lucifer>
References: <20260722125133.543441-1-chenwandun1@gmail.com> <amC9AO3YoSnKewkp@lucifer>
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

Hi,

This patch also fixes a user-visible bug, which may answer Lorenzo's
question of why we should care. We found it with a verification tool we
are building, which checks a syscall's code against its man page, and
then confirmed it on a running kernel.

populate_vma_page_range() returns early only when the VMA has
VM_LOCKONFAULT. mlock_fixup() sets neither VM_LOCKED nor VM_LOCKONFAULT
on a VMA that vma_supports_mlock() rejects (hugetlb, DAX, droppable, the
gate VMA). On those VMAs __mm_populate() faults in the whole range,
although the caller asked for MLOCK_ONFAULT.

On a 2 MiB MAP_HUGETLB mapping, the same on v7.4-rc7 and on 6.12:

- mlock2(MLOCK_ONFAULT) with one free huge page returns 0 and faults the
  page in: HugePages_Free goes from 1 to 0, and mincore() reports all
  512 base pages resident. On an anonymous mapping the same call leaves
  every page non-resident.

- With an empty pool (the mapping made with MAP_NORESERVE),
  mlock2(MLOCK_ONFAULT) fails with ENOMEM, though it has nothing to
  fault in.

- mlockall(MCL_CURRENT | MCL_ONFAULT) also faults the huge page in.

The patch tests the flags of the call rather than those of the VMA, so
it skips __mm_populate() on these VMAs as well. I have not tested the
patch itself.

The reproducer, run as root:

---8<---
// MLOCK_ONFAULT and MCL_ONFAULT on a hugetlb mapping
#define _GNU_SOURCE
#include <errno.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/syscall.h>
#include <sys/wait.h>
#include <unistd.h>

#define HPAGE (2UL << 20)
#define PG 4096UL

static void set_pool(const char *n)
{
	FILE *f = fopen("/proc/sys/vm/nr_hugepages", "w");
	fputs(n, f);
	fclose(f);
}

static long field(const char *file, const char *key)
{
	char line[256];
	long v = -1;
	FILE *f = fopen(file, "r");
	while (fgets(line, sizeof line, f))
		if (!strncmp(line, key, strlen(key)))
			v = atol(line + strlen(key) + 1);
	fclose(f);
	return v;
}

static int resident(void *p, size_t n)
{
	unsigned char v[512];
	int r = 0;
	mincore(p, n, v);
	for (size_t i = 0; i < n / PG; i++)
		r += v[i] & 1;
	return r;
}

static void *map(int hugetlb, int noreserve)
{
	int fl = MAP_PRIVATE | MAP_ANONYMOUS | (hugetlb ? MAP_HUGETLB : 0) |
		 (noreserve ? MAP_NORESERVE : 0);
	void *p = mmap(NULL, hugetlb ? HPAGE : 4 * PG, PROT_READ | PROT_WRITE,
		       fl, -1, 0);
	if (p == MAP_FAILED) {
		printf("  mmap: %s\n", strerror(errno));
		exit(1);
	}
	return p;
}

static void report(const char *what, long ret, void *p, size_t n)
{
	printf("%s = %ld %s\n", what, ret, ret ? strerror(errno) : "");
	printf("  resident: %d of %zu, HugePages_Free: %ld\n", resident(p, n), n / PG,
	       field("/proc/meminfo", "HugePages_Free:"));
}

static void anon_onfault(void)
{
	void *p = map(0, 0);
	report("anon 16K: mlock2(MLOCK_ONFAULT)",
	       syscall(SYS_mlock2, p, 4 * PG, MLOCK_ONFAULT), p, 4 * PG);
}

static void hugetlb_onfault(void)
{
	set_pool("1");
	void *p = map(1, 0);
	report("hugetlb, pool of 1: mlock2(MLOCK_ONFAULT)",
	       syscall(SYS_mlock2, p, HPAGE, MLOCK_ONFAULT), p, HPAGE);
}

static void hugetlb_onfault_empty(void)
{
	set_pool("0");
	void *p = map(1, 1);
	report("hugetlb, empty pool: mlock2(MLOCK_ONFAULT)",
	       syscall(SYS_mlock2, p, HPAGE, MLOCK_ONFAULT), p, HPAGE);
}

static void hugetlb_mlockall(void)
{
	set_pool("1");
	void *p = map(1, 0);
	report("hugetlb, pool of 1: mlockall(MCL_CURRENT | MCL_ONFAULT)",
	       mlockall(MCL_CURRENT | MCL_ONFAULT), p, HPAGE);
}

static void in_child(void (*test)(void))
{
	pid_t pid = fork();
	if (!pid) {
		test();
		exit(0);
	}
	waitpid(pid, NULL, 0);
}

int main(void)
{
	in_child(anon_onfault);
	in_child(hugetlb_onfault);
	in_child(hugetlb_onfault_empty);
	in_child(hugetlb_mlockall);
	return 0;
}
---8<---

Output on v7.4-rc7 (x86_64 defconfig, 6.12 is the same):

anon 16K: mlock2(MLOCK_ONFAULT) = 0
  resident: 0 of 4, HugePages_Free: 0
hugetlb, pool of 1: mlock2(MLOCK_ONFAULT) = 0
  resident: 512 of 512, HugePages_Free: 0
hugetlb, empty pool: mlock2(MLOCK_ONFAULT) = -1 Cannot allocate memory
  resident: 0 of 512, HugePages_Free: 0
hugetlb, pool of 1: mlockall(MCL_CURRENT | MCL_ONFAULT) = 0
  resident: 512 of 512, HugePages_Free: 0

Thanks,
Ding Feng
