Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797935091;
	b=s1/6gjLK7kgoUqnQQVTO7X7dHGN16htclPU9n1PF/hcExJ6HbicjHm3QdfBkMNeiSjZD
	 lO9QG9wDHOKLxWgg0vpUK53NNWN7oGzR4wFU7DQAaCtqNeNOowIEZxruAo3qoYXdILr56
	 5I58LMl5YcJujFyqTjE7GM+2przDmZSbNSM+C99Q/1A29i0BjJFdDX/OSZu2PjyyAIt0Y
	 L0r60ulFxEb1d41nSk3vFXuH70UOgArXJZP+/A5Me4aVD7t462FXhf1nmcBC1hm13Gy2f
	 3Xc6IGZjGXZaCvpy1klcd3BJRduALrEPHVcCP/iMkEHSljvzvCIebjxcjF9XExoSg2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797935091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MNCkRNj9zJdlM/rfuBY3DzuVVAEqeKOS2+foU/sMds0=;
	b=hAwOA+X8kZ5gNRUqt8OFpZJZ19/z+EbBwPQ+yWEKxp5Aq5DQhQc1RoBuUbC6wKgkQ1bk
	 GlQxILmgGGdSPB+nIoQ3g/1CEtaLNVtIWC9JJtRyggbdPt55HmiLM49oC+YRepjKprMBp
	 JDtbzyVmrvrX46dad4fB9WqukS6eCAt5lmkCtTx4HUqWeBMEKSzC6mM2SoOI1GiV4HCH1
	 UzOq6S9nchs+z85A+P47tE1pyT6/RpT3NCA+0HAhccxNhuJh4I2VMjWpIJqdtiIIWxhC3
	 5+fMcyB+Y3xCT1oCU0/Vm8Y2I5EODkIOtzdj6NHf8Vsv4rXyMd4aaVuM9LUFaJu/cDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4GwHaIX;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1013606A31A
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 10:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1013606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4GwHaIX
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8dfd7870927so402834b3a.1
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:24:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797935090; x=1798539890; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MNCkRNj9zJdlM/rfuBY3DzuVVAEqeKOS2+foU/sMds0=;
        b=g4GwHaIXU0oLNDRzsOqVXaWSYGqsI6BKzdTVzhPTbu1fTTTecPKhyi/2KFlzO5hFSt
         HqdNMrAP56qpXIjXhV0r3Ox5AJiOrvZkSvDJkSHDPdfOitiVKtZ9HdmFpmtjRqq6YlMg
         3XKfAOEeFOEJHSCnFLDFejhUpG+YRCn7/LXADb7GMiR5XBl+hbAdbPVkfTZx7w4PX8GA
         Cd0PMqGhrT1g4iOTlntkhx2MA9eZ7o2r3c7S81gBVZMCEB29577ebFuLpPFw5xBGedDw
         VvkBM6iKM4diL/pUHNRQvnLRfvE/2G3+D002Hej+3Lwb5Ur4MJL4DnMy2FUBdwwMT2/Q
         4D7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797935090; x=1798539890;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MNCkRNj9zJdlM/rfuBY3DzuVVAEqeKOS2+foU/sMds0=;
        b=bvR4qW4ToiFoY47aowWV7P9nyl1IsFHAdySSd4XVskGl9B3VPne4Y4v8YHQguH3+QS
         eXPwekUQG+Sv5EAySou+nC3bYJ7tId9N0tQPG55bvLWnACDrMUTyX0jrCmAW6OwuCLZj
         XTIeCV6BsqvGFSfg84D3fnqNQNWQv0E6aOj8W1zQPyvuhgd1BQeWm7CsaNmIhr/oylT3
         q4KRN7GC8gXPZfYbaNlH3Y3DiSTUpWmNF2R7Ut0kEuoJAZ7MYhXZWqzTaEJo1lzWkOTR
         4hMLWZN1KyAsNFuk9ciufFIL1xCuUZyCVFJDzrNbUZDIbS2hbGFRNAUYWB2SYhXW6BIx
         c4yg==
X-Forwarded-Encrypted: i=1; AL+hErGK7v0K0Bn14lBeitjW27Ee8kQPKDGuOGstcpQyPswGM9YpjtKVKCgQBN0nPPCvMVuVomddyYMv4DXRN/4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGxm70FvlA3OwCdc6Hv848PhRXEU/jbaaSv8lAg8Qr0yOtINz5z
	S9epiIfGYOGvcJbhO1jLkOp1ITPCfG4KqN8vV3y15Qex5Y/89+TwA/6l
X-Gm-Gg: AZFdTZey2s+ICvCQiDJk5YOBcln5BbL56QrCWx/DqNfVIXgW41ztg5L1l9vVFTa7XQn
	9PmE7X4rkAahYpcbXbRrq7Gu5b1ldrqspi0R5JVBMxg4dMaisUU5lX6RWktpOnTOkh5PQbeljLz
	ENKkq7bNMAsneuCETU1vsDYuz11gzvNzUT4wf9IVUKtfwSlFL35qIQgf3mw1i2y+G5JLHwLBAF6
	rNCM7uil7NMoyJY2BpJczn8g7sc3UrPaMqBTpKnjJpgUO6HaIA+WQXpkaLTcauN434Xw1knegrR
	lDROC9m9YVx0y4WP7NK9TfWD1qlX3GKLYekJtJXCREHZ07gMOopQSiWlxA+O0eZyQMpEYoWYAAT
	Cgqicz4pZbqs07F0QFQ2+895e6ERFo8HvCGR0yF2NnjsMdROtOblAepcXzoMLFhhrX7od26HDgz
	YPFMhJ8Olj5+A/j9t0gGpQECrm/vPhk6aXK+sWvyiDKUH3Q+e8LghgzIWr8UHNk00YTg4nony6y
	Am2ECRmOwu1c/I6goOA/fQKjjmoYxqK6dVyxo7REnM8pRoOQCRImiQSYTlRGI2jboUAv1lIDymx
	4o+gdUEHpRnrMl155qzt/kmy6ZnYrRAgxD14eV1eraKuGL8buROCj965JlUY1DIlXOGCyVnG3QZ
	J
X-Received: by 2002:a17:90b:4984:b0:3bb:7312:a78c with SMTP id 98e67ed59e1d1-3bbbaeb7b14mr1721177a91.5.1797935090165;
        Tue, 22 Dec 2026 02:24:50 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7aa48546sm6354912a91.0.2026.12.22.02.24.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:24:49 -0800 (PST)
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
Subject: [RFC v2 02/15] powernv/memtrace: Fix cleanup order in memtrace_free_regions()
Date: Tue, 22 Dec 2026 15:53:49 +0530
Message-Id: <8777441fef5fe8fe2dd6fbf5cccee4eb26f7edaf.1797933993.git.ritesh.list@gmail.com>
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

The debugfs "trace" file only makes sense as long as it fully
represents trace memory which the user can read. So when the trace
memory is torn down, the "trace" file should be removed first, before
we unmap the io mapping and give the memory back to the kernel.

memtrace_free_regions() does it the other way round. It removes the
file last and only if the memory could be given back. If that fails,
the file is left behind without its io mapping and reading it can
dereference a NULL pointer.

Fix this by removing the debugfs files first.

Fixes: d3da701d3308 ("powerpc/powernv: Allow memory that has been hot-removed to be hot-added")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/powernv/memtrace.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/powerpc/platforms/powernv/memtrace.c b/arch/powerpc/platforms/powernv/memtrace.c
index 18fd3f03114e..49413d1d7801 100644
--- a/arch/powerpc/platforms/powernv/memtrace.c
+++ b/arch/powerpc/platforms/powernv/memtrace.c
@@ -235,10 +235,14 @@ static int memtrace_free_regions(void)
 		if (ent->nid == NUMA_NO_NODE)
 			continue;
 
+		/* Remove the debugfs files first, they need the io mapping */
+		debugfs_remove_recursive(ent->dir);
+		ent->dir = NULL;
+
 		/* Remove from io mappings */
 		if (ent->mem) {
 			iounmap(ent->mem);
-			ent->mem = 0;
+			ent->mem = NULL;
 		}
 
 		if (memtrace_free(ent->nid, ent->start, ent->size)) {
@@ -248,11 +252,7 @@ static int memtrace_free_regions(void)
 			continue;
 		}
 
-		/*
-		 * Memory was freed successfully so clean up references to it
-		 * so on reentry we can tell that this chunk was freed.
-		 */
-		debugfs_remove_recursive(ent->dir);
+		/* Mark the chunk as freed so that a retry skips it */
 		pr_info("Freed trace memory back on node %d\n", ent->nid);
 		ent->size = ent->start = ent->nid = NUMA_NO_NODE;
 	}
-- 
2.39.5

