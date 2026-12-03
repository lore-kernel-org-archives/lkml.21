Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796300755;
	b=Nixtu3nC/s54ln5mwt0hu4yoTdmjTgg6iqECdE5ke1dDhsLlQOrbnuj4O0kdJtKmUzRO
	 oeJE/3NwwiOOe2Ie2z/u4MF9XL20uq6rgO4SHnhoKKK+EJkspvKJQHlEDLWDPma9u2r40
	 UBNn/nHEwUF2rXHQLOIojvJ1cYG4E6tDwL3oIKePKMKLgKgBbKkl/bs9C4nzZrvZ5ohj9
	 IlQDdFYLJ2Ce5BNfwzzqmCVKP03OJMEUc72RTQUEXvJoIOCDJ0pQsJsuQC0KPjmM/g2k9
	 RpjKqSlFLGj5PAgy9rDR9z9iOP3UGvVWfbQYJbGpMj2WlNx8gX1FasqcQr5nd4JMOOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796300755;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:Content-Type:Mime-Version:Subject:From:
	 In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:References:
	 To:X-Mailer;
	bh=37HrZ/qYkA1eplIwMSL8KJBIQj1YDN4R/BecdaiEd/8=;
	b=UokaVD3ffwRAf1xirWiK+nWEbCM9/3y2/ayNhprbed+I0renDSXx3NYT7baekwauVg26
	 xHxHEIqzU3Cc/hdZL0NZrSJr0VdXRXM/QUbtE8mcOLqctfj8N4ErmGBqbcHM+m3GpGOd4
	 lAaZm2TYM66KORvI6ecM7k6Sh1+8aVJqXJD+rJNDzgXOz/LyCpvrWmAz2VRVcL2TP/cVg
	 ssqS6ZVbimt/rYfjVMfmqxMNVp+vYhdXuvuXiatQ8+BKmd/JFVz1+78Yxg5Xk1h+hubTp
	 UEVdURvkOz+8fIePDba2niT8Z4VZJjqUUwWpuz8E+ta6Vyi02u1fVA8ZuUR6mSyddcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YZ8vjyoA;
	arc=none smtp.remote-ip=91.218.175.170
Received: from mta0.migadu.com (out-170.mta0.migadu.com [91.218.175.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA33606A32F
	for <linux-kernel@vger.kernel.org>; Thu,  3 Dec 2026 12:25:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DA33606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=YZ8vjyoA
X-Envelope-To: linux-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=fkxPei9A7NPrylLzX5O3L2N6/e3f1U+QzeMmNnR33c0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796300752; v=1; x=1796905552;
 b=YZ8vjyoApLjQjpGYaU+Noljk+ITCjJHuPPlUurh5FZPDbnUN0BDDsQVD7KUsBvBGG2KziEzl
 hUsCVeMDIT4S+LklvtvV4vkClr6eC0fT378x7NWw0IMFsdyi5hUXNiNVQ6bHEaAvQQG4zZ6vT0p
 /vbdP7+Z0iEo0Ix6MU2dLFug=
X-Envelope-To: linux-kernel@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id a57da26596af38d8;
	Thu, 03 Dec 2026 12:25:51 +0000
X-Mizu-Trace-ID: a57da26596af38d8
X-Migadu-Flow: FLOW_OUT
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [PATCH] riscv: mm: Disable GCOV instrumentation in
 set_satp_mode()
From: Muchun Song <muchun.song@linux.dev>
In-Reply-To: <20261119050049.174124-1-evers_chen@163.com>
Date: Thu, 3 Dec 2026 20:25:33 +0800
Cc: Muchun Song <muchun.song@linux.dev>,
 Palmer Dabbelt <palmer@dabbelt.com>,
 Alexandre Ghiti <alex@ghiti.fr>,
 Xionggui Chen <chenxionggui@lanxincomputing.com>,
 Paul Walmsley <pjw@kernel.org>,
 Albert Ou <aou@eecs.berkeley.edu>,
 "Mike Rapoport (Microsoft)" <rppt@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Jisheng Zhang <jszhang@kernel.org>,
 "David Hildenbrand (Arm)" <david@kernel.org>,
 Vivian Wang <wangruikang@iscas.ac.cn>,
 "Guo Ren (Alibaba DAMO Academy)" <guoren@kernel.org>,
 Troy Mitchell <troy.mitchell@linux.dev>,
 Nam Cao <namcao@linutronix.de>,
 linux-riscv@lists.infradead.org,
 linux-kernel@vger.kernel.org
Content-Transfer-Encoding: 7bit
Message-Id: <A60524D7-BBFE-4E14-8EA4-A53B974135B3@linux.dev>
References: <20261119050049.174124-1-evers_chen@163.com>
To: Xionggui Chen <evers_chen@163.com>
X-Mailer: Apple Mail (2.3901.200.71.1.16)



> On Nov 19, 2026, at 13:00, Xionggui Chen <evers_chen@163.com> wrote:
> 
> From: Xionggui Chen <chenxionggui@lanxincomputing.com>
> 
> When CONFIG_GCOV_PROFILE_ALL is enabled, GCC instruments
> set_satp_mode() with GCOV counter updates.
> 
> The function temporarily enables an identity mapping to probe
> supported SATP modes. GCOV instrumentation may access counters
> outside this temporary mapping while SATP is enabled, causing
> a Store/AMO page fault during early boot.
> 
> On QEMU virt with Linux 7.4.0-rc1, the fault occurs immediately
> after writing satp. The faulting instruction is an amoadd.d
> updating a GCOV counter in set_satp_mode().
> 
> Mark set_satp_mode() with __no_profile to prevent GCOV counter
> accesses during SATP probing, while preserving GCOV coverage
> for the other functions in init.c.
> 
> Without this change, QEMU fails during early boot. With this
> change, the kernel reaches root filesystem mounting.
> 
> The fix was also verified on RISC-V hardware with Linux 7.2.0.
> 
> Signed-off-by: Xionggui Chen <chenxionggui@lanxincomputing.com>

Acked-by: Muchun Song (ByteDance) <muchun.song@linux.dev>

Thanks.

