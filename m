Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797373016;
	b=UNAk0sQKbfTRsQadvp14ZaNj/G5qfwyIEhal6zU3dcTj/GDQIXwNZjtY+pfVhhUhgeiC
	 jY6FKaFALMIIuhaYy6DXiLCreGPSpe98f9ZWq8w4Rj47+MCg27jUZZCgnVMTer8ENXsOJ
	 ZaVfP+9BxnlmG5CYgozihe8/BiwPQZ5l1/noyTUYux/Ibnp9Erxmx2tKu+g62CkZlACoT
	 L+/eb5oxrRiUwUd+yswgw7HWtbqfA/6P6XtnIPlsLTbu+aDXosBYaeYqe7sVewmkoqzjn
	 npDUwjD85aWrgc8MlPHHpwU2bkWWUtM+KliOn2n6XEByrQ+kl6OIlJhuw4E7IRaeilw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797373016;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4hwFKxcRVmq7vqbHw2T7D7Ej47RysnznVbxV52r592c=;
	b=dJLt8WjP1ew/Uw1G7i7Wwo+IXajvKQ7gzJBJwK/hflUzjqpjS388szfy6jjMXNAUVFMJ
	 IK6avhXpZoJF9IjjWQ4f9Wx4SuIZ5/cRrM9Iz4JEkdxgAO8u16a99uAXtRzAEqR5EsBAc
	 RXf+bzxWOa0dFRRoM4r4TATQveLt+p1vDrv0bnMwJAh9nCICwzmchjPL4kx/gJjouuDmY
	 vKmvYRbG48YH5g7jlpr+WdfzzVWxQnf7eccCaGj7IjvuDZGk9UEPPHb0/r/DM4VCpPIL/
	 XvxEixlQCKI4LSRfrcPeAK5yAl1U1cqsDYibeDQDj+RkRsWITCiMEQltn9f8ZIxNszA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhmP13wJ;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 243F2606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:16:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 243F2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WhmP13wJ
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55eafee7931so14621721cf.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:16:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797373015; x=1797977815; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4hwFKxcRVmq7vqbHw2T7D7Ej47RysnznVbxV52r592c=;
        b=WhmP13wJAvM/sd+uicK4DQwsUJvJbAnvFmsD8UenzC3zDnsgQIVLrDM719W8yKlrTt
         vdbwh7w1oQwKQJD/mro9GRdiSaRiyMR4mzJfjT114ide8IKVPSryF2Ck2tFVq4B50ycq
         MH9R6YjsCuGTtOTO64j8Zv3lRXde2sgCgz5ec7eFsqTgEFnuG2ra5R/51SApEJvq9mJa
         LT9gW+ZKnhpZ7TscrDTHIXmWQuIN7vcO+dZtgeWtQOQEDYzE9uGJqCDCa8uNpH0kgjMW
         ugGk69Y6YvDJd2eaLY/5qmnhyiCCsqTTMyETfZRWzwp/aDfF544/iSzrevee5FCScOTh
         X3FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797373015; x=1797977815;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4hwFKxcRVmq7vqbHw2T7D7Ej47RysnznVbxV52r592c=;
        b=rhiRIJr3N7PqgKbJ3LeWgP7lI3b+VeXEtVU3PkSDPpIVS2UBlAC1L6MeIU0oY/PfIp
         yuOQz5ZAdTQHz7bQSFKac9qGDNjyzpS0A3mrAJyb6v81dNx2xztsbSYw3JdbMPIKaw8s
         AQTJ46ISlqXXy2Si3xImr2A/RvOgaA0+0ROZpJf6uMrN0nYtjzk63g4Hw6ngkTRzZ5u+
         RQPui6/WVXY3u7i9JCI1GvmkOaI8oGiZ9/2csV1R/DQ2yZlIEwWJZjxocq02cB0ZoyZ8
         bCkjFaXXJL/SkDur1Jviuvvfi2tTcNROc6y+ScUOs/qvEbyRhRHmG2ngIy2VRi9h/aG0
         GTlw==
X-Forwarded-Encrypted: i=1; AL+hErGfKBaC8XlaCB2mjLnJBhG+6r1RpX3Nuzcazx+XjAUE+cqGfG90Uk/2j7Q4tAiu14vEmPvkx23sCkrvaxY=@vger.kernel.org
X-Gm-Message-State: AB4q+uENCuhbZxZfK1pqE+D1AvzBz640dVpxRfi8m+LfHHugY3Mg8ykz
	0UdinOoRGY2CHj+2RZiBeBmX9EY4T/VYkxdVTSaxFB5l38xDIZ/kY3un
X-Gm-Gg: AZFdTZcBJwWmkB+jXzpJWDjnwhKXKzndiy2qcjcI8PlqQKTuASql9chpfsx4WOtl/gL
	MPUYbUw1K/honm9GNNgZHTkfSQ+Bu3oskZ4QqMdWPdRfStCBAlJ+ev9lJl7CIMRuv9gBL87Ezoj
	dmEPAAzm0/v/GmMOWSepK0qsfnPdaEhGzfv1+IfVNO9Vb1eBJEgFtZWNEGC2Tw/YiqbUzjS03pD
	wqJaL6FsQsKQM7D8ZR8+5zKJw+hcKQwVdRa21aPahcSKpwpIyLLb5A+IZS6GZgHHf6s8GqBLVwk
	cBG7ZN/ACgYGiLoToD5+YfcW9xMsMwEXEeagTWQUe7Ps6H56NcOxwuK1zUjiO8Q/2PkugJdIdRq
	rH8RktOUl6ZFVnFNfLCLTLH1wWdX43t7mCWa+rxh/TwDT4DG+k9uuc8c5Sy5A+Iebr4W3Jh/XnS
	Okg5l7IplznheqW9+lX7DG2x3nJAwvNO8pGpP9JodLC3WfTqeowrl8QGKbV0EcA095gibk1fh41
	my8ovNXsBgT3IpSOiflnhaLtJE6CBGeoa/xRuNlMnml2S+L1oI947bxtcgOQbeyoXChR7IUbPKm
	/Sqd/VkcmEGd1e5h411/smhDnv58l3rlASFJCOP6ZaE14saXCqJ/kix0oOItO6MUGK4oQqneZL6
	oeBJ8kYAcTYB3DGJqzQvSATqyIA==
X-Received: by 2002:a05:622a:606:b0:55f:77ed:ea9a with SMTP id d75a77b69052e-5603fe01a3fmr1690051cf.27.1797373014910;
        Tue, 15 Dec 2026 14:16:54 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b0e35sm4864301cf.17.2026.12.15.14.16.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 14:16:54 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: Masami Hiramatsu <mhiramat@kernel.org>,
	Oleg Nesterov <oleg@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>
Cc: Ingo Molnar <mingo@redhat.com>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	Namhyung Kim <namhyung@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Jiri Olsa <jolsa@kernel.org>,
	Ian Rogers <irogers@google.com>,
	Adrian Hunter <adrian.hunter@intel.com>,
	James Clark <james.clark@linaro.org>,
	Ravi Bangoria <ravi.bangoria@linux.ibm.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-perf-users@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] uprobes: Fix 32-bit aliasing in valid_ref_ctr_vma()
Date: Wed, 16 Dec 2026 01:16:52 +0300
Message-ID: <20261215221652.95-1-ndokutovich@gmail.com>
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
Content-Transfer-Encoding: 8bit

valid_ref_ctr_vma() uses offset_to_vaddr().  offset_to_vaddr()
evaluates the address in 64-bit loff_t, but returns unsigned long, so on
32-bit kernels the result is truncated modulo 4 GiB.  A private writable
VMA mapping the same inode at a file offset 4 GiB away from
ref_ctr_offset can therefore alias into the VMA address range:
valid_ref_ctr_vma() returns true for the wrong VMA, and update_ref_ctr()
or delayed_ref_ctr_inc() updates an unrelated short in the wrong mapping
instead of accounting the real reference-counter VMA.

Check that ref_ctr_offset lies in the VMA file-offset range using 64-bit
arithmetic before accepting the VMA, matching unapply_uprobe().

Reproduced on a 32-bit i386 kernel with CONFIG_UPROBE_EVENTS=y: a uprobe
at file offset 0 with ref_ctr_offset 0x100, and a file mapped privately
executable at offset 0 and privately writable at pgoff 0x100000 (4 GiB).
Before the fix, enabling the event increments the short at offset 0x100 in
the high mapping from 0x1234 to 0x1235.  After the fix the value stays
0x1234.

Fixes: 1cc33161a83d ("uprobes: Support SDT markers having reference count (semaphore)")
Cc: stable@vger.kernel.org
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 kernel/events/uprobes.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/kernel/events/uprobes.c b/kernel/events/uprobes.c
index 747c680b1f6e..02d532265e19 100644
--- a/kernel/events/uprobes.c
+++ b/kernel/events/uprobes.c
@@ -281,14 +281,16 @@ static void delayed_uprobe_remove(struct uprobe *uprobe, struct mm_struct *mm)
 static bool valid_ref_ctr_vma(struct uprobe *uprobe,
 			      struct vm_area_struct *vma)
 {
-	unsigned long vaddr = offset_to_vaddr(vma, uprobe->ref_ctr_offset);
-
-	return uprobe->ref_ctr_offset &&
-		vma->vm_file &&
-		file_inode(vma->vm_file) == uprobe->inode &&
-		(vma->vm_flags & (VM_WRITE|VM_SHARED)) == VM_WRITE &&
-		vma->vm_start <= vaddr &&
-		vma->vm_end > vaddr;
+	loff_t start;
+
+	if (!uprobe->ref_ctr_offset || !vma->vm_file ||
+	    file_inode(vma->vm_file) != uprobe->inode ||
+	    (vma->vm_flags & (VM_WRITE | VM_SHARED)) != VM_WRITE)
+		return false;
+
+	start = (loff_t)vma_start_pgoff(vma) << PAGE_SHIFT;
+	return uprobe->ref_ctr_offset >= start &&
+	       uprobe->ref_ctr_offset < start + (vma->vm_end - vma->vm_start);
 }
 
 static struct vm_area_struct *
-- 
2.43.0

