Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797882745;
	b=keZovjHr8JvpRJL7qoeCZYRiGU08LaVp016uOX2vY06vn2Kg5sbynt55D6qAmAeHqZe0
	 zrksfkP+67oeLv8vxQ1cbwIhoBwMnNsNkeliQtG9WEKtM9fqKRqHI60XrHowkDt4D8zvx
	 2Mv+Bza9G3oSfTZoyfBJbMqKe8t6Etu68tFPYN57RJLraLNn3w39H45AQz2hUDYPigiAu
	 NUU3ywDZ2e+phFGjmV9fpp84ZFknNpuQADxBXA34FSRjXVW+RfzXbvHguOj6NmnX1n2kY
	 YA+DatKv5QP32voZfpVrx3zJ9OhkqNlGa1hRM91cQ9FaJTCRGIt7Zk7XQqfutPoWL1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797882745;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XDPaazNj7GWWtrw7K9c2IIQwcM478uXkUGKmYw1kZBQ=;
	b=4cxht5SjMYUuB8BtvjppCTYdCvaOZekkzEqIe+utVAPy3OlRqgyyLpRy+ypZ/mJSIpDo
	 pQ8IFa9hmQtcJwmcZ0QEJEmkd6LPqbE2ZtV3SKLqS2CuDqhAXjgyEeaC35hduiBOx0Hqa
	 XyJMiaHdY8oPzTwpALpZDy8Y5l4Vsiu7OCtAcBffMx4LRJDiuXt25q84kwJn7yHbjGF24
	 S5sK8jKCedFUNNTymik3WlF9vuUt+IfeGguKNC3FdCMBymflyyqL0tT4gg9moC15/gDQo
	 r4Y0pkHPZQbF3kxXGAXdop5gdf0reEP1R1snB7v3WO0sQJ2gPAPuBI9WNRrcTTmEk3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5DadmfG;
	arc=none smtp.remote-ip=209.85.215.180
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com [209.85.215.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48EFF606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 19:52:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48EFF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5DadmfG
Received: by mail-pg1-f180.google.com with SMTP id 41be03b00d2f7-ce1a6b24b52so13808a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 11:52:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797882745; x=1798487545; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XDPaazNj7GWWtrw7K9c2IIQwcM478uXkUGKmYw1kZBQ=;
        b=f5DadmfG8BX4sBG6oD0USv80qN96sSZGwFPyLt7L73GxDKkOSjO7F/o7lJUFwW7Ewh
         Wbond3BAOiY1itrw36OvrHkYZPadcLChQKOCdV0ZmcvwVQDhu8CRL+AvJdlT2lHFmjEs
         Krg70Rnvchdd6a3TjrfsXblfKJcL4Mh4RjlHLir+kwlMjDsSCxvQJpn4VoRzveHPzvj7
         kQJ4Q8Lk/62m5ZzJQZpz2osSwz37bJ7HCUHRwgcxWSMLbmOb0msOGaRliSfKenpg/ScQ
         f3afmQs6UpXaYYYKfe5UQIXRIW2tOB38DQAED1RvA4dEfgCUALISR3KlhnVVuah48DTG
         diGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797882745; x=1798487545;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=XDPaazNj7GWWtrw7K9c2IIQwcM478uXkUGKmYw1kZBQ=;
        b=bHMyynkjTju/e2h2uCKb/sVv/XP95wnNLjo4gXFOr3uqLjrLEgWoKzNm6nbj1mulQl
         +XHnoJdMASeq9YelT66oBH9gj1nai9zGYFZdxGQ/NMHbUDIulVGXKNbzPUBncCXJUTXO
         AVK8R69W+8bWHsjx9EXIvERKnVnB1OqN5QrbndIK9SOiAeZvF/dbhvdBmqDeDTCOWdyN
         iZMnEX+cWmhu7QAH+mnwRAxFk79oJLtot905yyyOu3Yd0sfzD2s1RXledwErwxH3RYoB
         QB3lDGNW2a5QMdYRFVxJydiX2dXEtz0iQerVVQOdPWHJItSUvcjPOTz4deVxZT6MXUJv
         cXmQ==
X-Forwarded-Encrypted: i=1; AL+hErFL7NZ1Kpo71GPPGm69eqYUppsv9I1kwN5L182eCgA2W1BbxL+FKjk3ZjMrmmszkNRn7xfzd4mN12nl3vg=@vger.kernel.org
X-Gm-Message-State: AB4q+uF3DUcUHrybo02pC+0hWUmw5ar+aW5TVIc1o9iHGjxCg7GYQm0W
	n4mSFDtS5ruOjhMogKeHmeasqme/TEpG47Fx7zu/mL2ZqNrAJJrA27yq
X-Gm-Gg: AZFdTZeItgr0c43gypWqdghOVzLj7Z4j3EDxZE7kKyufnqwiSsjJjwPEi5snsgu09Uy
	uZP8FwpjOU/KpNKeChI08xV7QXTEkx+d+BcSnVbV8IfaOa/u3qBjEvNYHMxX8GjbluuEM1og/5C
	0UCjaWYZEfUfh7uMlt0BpxR2VxIQk3L+rS8AA35KaYTJXATElWoIjwORFmtKT5fe7Tm7zy1Rcs9
	ABvKbipWXOYbDOxo672jVs3qTIVP4EJ6GL6lEUNQv24MCBVw+LWHwdq9fhchzZYjraU1k1jAb5j
	+EIudX7JW88H51iP9IDJQ9+84CkJEFeLMvL47x3yFGd3rh4uj1898MUddjP1k9vzMsFviC52yCs
	LeWal34PlR98x8u9Hfu+aakuGHQbxmSwFkrDjKcKJrFXKtdsj5bWEn7BiXSeyN7CEDYL+tFbx90
	0oQodJuSYDNVZw4yBWE8PGX41YNtDb2sNYdoHngddZBCvvcd++L78o51uGvQytIp/k9LtJm2+dG
	ulQB5TxRmT24sreKWpatbuLPonFlDVrm+VjiKr2yhgW6mh2AW3ahPmspMlqq1PnwRYc4xXcT2oy
	PNQSJ+5PalUPPqo+Nv0vGOI+RL0uTOk+cg6w5Vh5iuVcexR72lEgEpVHqwxyjqu8D799F/3jUoQ
	t
X-Received: by 2002:a17:90b:48c6:b0:3b9:a4d7:aad8 with SMTP id 98e67ed59e1d1-3b9b6a8ce5cmr6179695a91.64.1797882744569;
        Mon, 21 Dec 2026 11:52:24 -0800 (PST)
Received: from pve-server.rlab ([49.205.216.49])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6848067asm5318741a91.4.2026.12.21.11.52.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 11:52:24 -0800 (PST)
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
Subject: [RFC 01/10] powernv/memtrace: Fix error handling in memtrace_enable_set()
Date: Tue, 22 Dec 2026 01:21:11 +0530
Message-Id: <fef5b8e0cda2609a573822768729ccc41b415349.1797881986.git.ritesh.list@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <cover.1797881986.git.ritesh.list@gmail.com>
References: <cover.1797881986.git.ritesh.list@gmail.com>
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

A write to the "enable" file should either set up the trace memory or
leave nothing behind. If it fails midway, the memory which was already
taken from the kernel should be given back, so that the next write
starts from a clean state.

memtrace_enable_set() does not do that today. The memory stays
allocated after a failure. The next write then leaks it and can also
write past the end of the newly allocated memtrace_array, because the
entry count from the failed attempt is never reset.

Fix this by giving the memory back when enabling fails midway.

While at it:
- Size the array by nr_node_ids, as a node can come online meanwhile.
- Fail if no node could provide the memory.
- Return -ENOMEM if the array allocation fails.

Fixes: d3da701d3308 ("powerpc/powernv: Allow memory that has been hot-removed to be hot-added")
Signed-off-by: Ritesh Harjani (IBM) <ritesh.list@gmail.com>
---
 arch/powerpc/platforms/powernv/memtrace.c | 21 +++++++++++++--------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/arch/powerpc/platforms/powernv/memtrace.c b/arch/powerpc/platforms/powernv/memtrace.c
index 6aa578e6348d..18fd3f03114e 100644
--- a/arch/powerpc/platforms/powernv/memtrace.c
+++ b/arch/powerpc/platforms/powernv/memtrace.c
@@ -133,10 +133,10 @@ static int memtrace_init_regions_runtime(u64 size)
 	u32 nid;
 	u64 m;
 
-	memtrace_array = kzalloc_objs(struct memtrace_entry, num_online_nodes());
+	memtrace_array = kzalloc_objs(struct memtrace_entry, nr_node_ids);
 	if (!memtrace_array) {
 		pr_err("Failed to allocate memtrace_array\n");
-		return -EINVAL;
+		return -ENOMEM;
 	}
 
 	for_each_online_node(nid) {
@@ -159,6 +159,12 @@ static int memtrace_init_regions_runtime(u64 size)
 		memtrace_array_nr++;
 	}
 
+	if (!memtrace_array_nr) {
+		kfree(memtrace_array);
+		memtrace_array = NULL;
+		return -ENOMEM;
+	}
+
 	return 0;
 }
 
@@ -279,7 +285,7 @@ static int memtrace_enable_set(void *data, u64 val)
 	mutex_lock(&memtrace_mutex);
 
 	/* Free all previously allocated memory. */
-	if (memtrace_size && memtrace_free_regions())
+	if (memtrace_array && memtrace_free_regions())
 		goto out_unlock;
 
 	if (!val) {
@@ -287,12 +293,11 @@ static int memtrace_enable_set(void *data, u64 val)
 		goto out_unlock;
 	}
 
-	/* Allocate memory. */
-	if (memtrace_init_regions_runtime(val))
-		goto out_unlock;
-
-	if (memtrace_init_debugfs())
+	/* Allocate memory and give it back if that fails midway. */
+	if (memtrace_init_regions_runtime(val) || memtrace_init_debugfs()) {
+		memtrace_free_regions();
 		goto out_unlock;
+	}
 
 	memtrace_size = val;
 	rc = 0;
-- 
2.39.5

