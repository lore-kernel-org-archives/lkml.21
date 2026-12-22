Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935126;
	b=OisxbYEp70E+J8YM8ZSXcWLjPdfSt+AlfdHRcpKLXQyyOOfMXOit229mQ90wd4HOnXsM
	 Q8yPaLHAquDBdl1LC6QT/gHujGgKp1mbpquGsZ01hpS6SipCz1b1YShoofy0oCJB90HU6
	 FfCBJrVIyQ2HMvbEZBU9QfsAoShVswDCZS00KMKDKgWNI1IfVnBBTMSp/KJwOEjwCDlO2
	 MW/2kAFFlvRtq3k+4oS27QUwun7vtuQeaRxNIyIrcIpNqaWocOsRaCXZtP4w5jwS//adO
	 IY17drdL2o+e0OfSnahmcz0UOrorFw3JLpNuUv08IwNpRg/QS2ZblSm8mt/FMIEC/mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ptKSXaXUQNJYT1ToE0W5I3j+hGYy31ekveI8MRI7LEM=;
	b=lb+Rjo3AVca7Mk63uZncpwMOBfN8ecn5iVoplGwt7nCTje/1bH11+WIn+Ibdd8VkcTow
	 2oFd514ROpJyqKGqGg/YC/AxRZhvnNu++OM+IHlwRAj1QyqFQIXN+BYneoqN7nQyfFjjT
	 g2oFrOJi9TGgnMcPJw9p8r84zBTr06Z4HRSzmdD3d7V4736DM6Q4pdqnLEDaW5qKb03WB
	 munlJITyUrRy3lsvOzo3gzdV/WhNZmCmFbe8LQTftbUGNP4VyYuoRAzKEcgoBrrrMCBlt
	 13Bn2Y/xaq/WvDrDSt35mv45zOxaTAPBChUYhvfjS1Q1al8Zsx7wqM1kCBT7oUKtPew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icgnnVXU;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F349A606A339
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F349A606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=icgnnVXU
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so327760a12.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935125; x=1798539925; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ptKSXaXUQNJYT1ToE0W5I3j+hGYy31ekveI8MRI7LEM=;
        b=icgnnVXUVoKyOtT7rORMJrxm8ZsQ0Ion/+nz/m601nUsxYfCvGdvelDwrRt6ZRp2OL
         cnDHG64f9pE7DJFobbpuU+b05I5OKKRuvDv0A40ufCmX+PgMde/IXx+fqaMrNzE8Okgx
         O6qwp1BBsTxAMM4d2T74TlxS12c28lB7LIrHnYASdmKATR9c3W77FaAEJweGXSMpZ7l1
         e8q8BXm3kuqOzX5p8haCqVxoWpbUcIDopPZEfq2QeKGgHB3b1hOlnt9eiA+Pwrp14Qzz
         KjanD6HWpP3b/8QvKyhaiUd/lwbHKhZjew3mjh0eNzt2pdjIfHn5IxgrPLdsd2Jtdxms
         fsEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935125; x=1798539925;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ptKSXaXUQNJYT1ToE0W5I3j+hGYy31ekveI8MRI7LEM=;
        b=X416hUUnz/N4pmuVs6qFnwGS+StE0IyQVyG2EWfSJJCVxUwT4C3noJ0DLi0q/QK6Nr
         /ElaNRGxb4HkopaHsberbzb3E+bbP+pY8gv1z0SxnefSGySWjTp7MmVRvVCttiMh48VW
         KFLu6mY7fykkPFSP7ewW2IeygvmmIrFGXya+GHxw8rEVw38RApG87uOhe7O4loa0yBBP
         qC3zdQWXuNLLiw00vQruP/DLpJIa2UeXirmidbXBaeVeT1Fqbd7Wn1qdUlHKaF7SNJTv
         5iZUHbV6pZd8Mx3PLKeOPmhSblJ2fb0T/VpuBCAbj7fmFZWEziw69rrY94vvWETNvS3v
         XfWA==
X-Forwarded-Encrypted: i=1; AL+hErFQFTde8IbXtnp5xzpjwR1NcZr4SK+akcBpMboa8ukDxTnxCADaeAwXMtnBXMTiHyO5hC1RsTtjcjA5noc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGamhrWgPvvF78I9RC/chjy2fFlhbSUIW7J/+xXX0xjXOxS6Ebq
	/tag1dp0cyptqzUQ/tMY2zG4Ai5MHaY0EeUz/pahqs7LU+oKuY5Fnk7M
X-Gm-Gg: AZFdTZdLCZoWC+aZKLKZoccmsUyXVNa8iZy2sCBGDjZ1/z1GsoZ/pyn+4TMmPZwR6Ls
	RY+0Grdr/823gVP1qEL3fujtM+5WEmZVVaJs62X27cnphw3nnkvsvKG3Ns43nEeLy6kpymVqLfQ
	Ymi87h6rRy+La0P47VfI3NJMWo0CzCKZeEvyDrVDKu93rjqFl71p1CurBNF5YrMLFuNk6IWDU4a
	9vgbQbybbBLU8RHzgTW3WHw/RnjAkcs1B+D+DiOwJSHA7MtDQlZMC+stsPm22SeG4Bvc9tVvyWO
	Dk5uJ75gUIUuHKz1zxe8BFb52/MLBFNI9B9cDFaiCfKsYyVJuNrL/PIJLLoDpwV70qSz+6ffR6M
	L56kjwVrR1oWCqg1E47uxxPp7nZBxdBRPm+6pTSH7lTOOaTJAOoJiZTeNKc6m3gDWvjb2uFa/Gx
	m5o+x19nyMAXoP4yB3aLeAPKF1jIZwpwWzngw5qrvHg+1LjFxCxb/k/D8faorIM0KhKUVpW/Bfl
	yMweMCRGsQZh3HD90Gmo/RMBA4zkPBPhXKBpvUc/R8JFs2It4K7eWqm4hpOxyKO7rM273CMDpuP
	vH3VKSUn7tPAyv6TnWCLqUfmegUGuNkOa+YJLW09nZ9d27BJwR8wsvw=
X-Received: by 2002:a17:90b:51c2:b0:3b4:1ada:3c81 with SMTP id 98e67ed59e1d1-3bbbb45617emr1389329a91.34.1797935125277;
        Tue, 22 Dec 2026 02:25:25 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.25.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:25:24 -0800 (PST)
From: "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
To: linuxppc-dev@lists.ozlabs.org
Cc: Marco Elver <elver@google.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Christophe Leroy <chleroy@kernel.org>,
	Venkat Rao Bagalkote <venkat88@linux.ibm.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	linux-kernel@vger.kernel.org,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>
Subject: [RFC v2 12/15] pseries/papr_scm: Don't look at struct page in the MCE handler
Date: Tue, 22 Dec 2026 15:53:59 +0530
Message-Id: <ecc7bcd6f14384477cffcb64a5378c864662ba26.1797933993.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797933993.git.ritesh.list@gmail.com>
References: <cover.1797933993.git.ritesh.list@gmail.com>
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

A memory error (UE) in a pmem namespace which has no struct pages
e.g. a raw mode namespace, can crash the kernel in the MCE handler of
papr_scm for e.g. like this:

  BUG: Unable to handle kernel data access on read at 0xc00c0000004000c0
  Faulting instruction address: 0xc0000000001bb428
  Oops: Kernel access of bad area, sig: 11 [#1]
  Workqueue: events machine_process_ue_event
  NIP [c0000000001bb428] handle_mce_ue+0x84/0x144
  Call Trace:
    notifier_call_chain+0x114/0x284
    blocking_notifier_call_chain+0x64/0xac
    machine_process_ue_event+0x98/0x100
    process_one_work+0x3cc/0x8bc
    worker_thread+0x300/0x498
    kthread+0x174/0x1ac

This is because handle_mce_ue() looks up the struct page of the
reported address, which may not exist. Here:

	!is_zone_device_page(pfn_to_page(phys_addr >> PAGE_SHIFT))

Persistent memory only has struct pages if its namespace was set up
with a memmap. Without one this reads a struct page which does not
exist. That can fault as shown above or it can read garbage and
return without recording the bad block.

handle_mce_ue() only has to first check whether the address belongs to
one of the nvdimm regions. This function walks over the regions which
already checks for that, by comparing the address with the resource of
each region.

So, fix this by dropping the struct page check - which is unncessary and
wrong.

Fixes: 85343a8da2d9 ("powerpc/papr/scm: Add bad memory ranges to nvdimm bad ranges")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/pseries/papr_scm.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/arch/powerpc/platforms/pseries/papr_scm.c b/arch/powerpc/platforms/pseries/papr_scm.c
index d008dba56708..2a04bf59b853 100644
--- a/arch/powerpc/platforms/pseries/papr_scm.c
+++ b/arch/powerpc/platforms/pseries/papr_scm.c
@@ -1338,8 +1338,7 @@ static int handle_mce_ue(struct notifier_block *nb, unsigned long val,
 	phys_addr = evt->u.ue_error.physical_address +
 			(evt->u.ue_error.effective_address & ~PAGE_MASK);

-	if (!evt->u.ue_error.physical_address_provided ||
-	    !is_zone_device_page(pfn_to_page(phys_addr >> PAGE_SHIFT)))
+	if (!evt->u.ue_error.physical_address_provided)
 		return NOTIFY_DONE;

 	/* mce notifier is called from a process context, so mutex is safe */
--
2.39.5

