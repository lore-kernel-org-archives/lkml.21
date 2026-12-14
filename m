Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797291130;
	b=eY6NO6TRdbj5rRqT+CFU3vlPPbPmPYU603gGHjUqZ2FldbJBbrpX4mptTW9VGj0K6OJE
	 yH0RY0FIB9XtBSPtXWny6W1tnnfqvlQ5xGK6WpNHrzAW1TMebMyMySg+eXCiwuKpfPcKC
	 Ghf7mt3P6HjtY6JG687Leai+NhOTgXE4SBQHztYDgMUgHIAHsMfPR2HfmVBo8mlZTUHQE
	 X1MvJkgOWrTnaAd09SlZ8249n18CUjggluS6j/F77xOUjOxhzqcLTXt/lKje9C2hjep+j
	 u17NDqtq2dvLqo7wyMRc5dX0NRS0Byafrym8FjwOGSpXKi47cv3cBfm20OYmaUO0ajQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797291130;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=z+u9qDX3cB9evjc30T0LMTjqSD/hRCj62pXzOJh6GN4=;
	b=h3bmrGqxDVPtCn/KgxdrGoUTC6la7Nkdq13HPHS4WASryhzxtKlPt4XyScRRBOgvpG4B
	 bCreKjPQ+w432DbZeYr11cr6k8j7hFO+z5zr93ku3YXIk6kXZwfWN/nToCmSnnyiZT2X1
	 SO5gou2N+I1YwdCw88rd1rGxEMQeyGRmpMYKOwAT9xyQcDcrykhyvKlWMfe/NkuzJcxZj
	 zWZlKrqqK5veDmtHY+PoaeI0RpxVGc3wb+iH5IshGuESqhSTmOs7HiT8ki0s16qL0Whrj
	 gnYADihfI4b2ceNVVTWXY+p1pUm/J/JIttE/OJqx5WSZJJbbfGXiRRpHB4bd5SQHXRA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--avagin.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XDv8ArDF;
	arc=none smtp.remote-ip=209.85.161.72
Received: from mail-oo1-f72.google.com (mail-oo1-f72.google.com [209.85.161.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA6E8606A322
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 23:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA6E8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--avagin.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XDv8ArDF
Received: by mail-oo1-f72.google.com with SMTP id 006d021491bc7-6df538053fcso214950eaf.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 15:32:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797291129; x=1797895929; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z+u9qDX3cB9evjc30T0LMTjqSD/hRCj62pXzOJh6GN4=;
        b=XDv8ArDFFt5LYmMjjt/gNWFpeEDMHgo6Hy/3jXIfkvwFe1hxG/0ig7bwycSzBVRe+X
         ga3Oaa7TRqYjnQA0qmSeLgiH3K5/1u3paC3tKq02jEWinlq+eOlVc7TxhIS4NQEZ1BZQ
         VRLUUiBemN+iI9N2dmoQ3jUmMTEom+wVEFFA3+uDBNpd/HRT9OqmEfmzjybafcEekeRF
         ldAHcgHCjQARwQFrKXhG1p8D8atyGAJe97NOP9S0jJnODZjGjAFHPDZcMbR81Gih+0Ci
         kqioLIH63kxGEHfMlLnmlvnRSCQX7vWZHW5TB5FwSZWAm1RnQwzMcLt7DPSYHT8PisMs
         ppQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797291129; x=1797895929;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=z+u9qDX3cB9evjc30T0LMTjqSD/hRCj62pXzOJh6GN4=;
        b=nGNa3R+oa7d+VMjK6O48MkIPqA/IQLHL15MbGiE+WzkiQHEEZEbwA9iaacVM9rFfGG
         YKBkZpgFhE9GGQKiMNEEwzAoRJeI6gIjlgUqHBt+UnMPF6H80oMNdg9HP6W52p/OTVgV
         F+550Qp35H3eXYqsQWU2KfJ9p75H9vFNnxMOt9zBNLUhwS4ZinB0fy3U3rsVLRuB+sAj
         m/K4bBgaNKl9V5SxxXqD1Zq47DLeyas96vsLJlDCTVpnj9Qo7ahuOm0SiRazhfJBuuQp
         HaIXbGCj3OAiktkOH+moeCcSVpDc30/Rv9sBwaaz4+rWr16HnxvS8L2DWYFxnrfFBp/w
         mxyw==
X-Gm-Message-State: APuU4Z97cugiGHtnK7mSSqgaXiijGIvRGF1pfCD+m2qsoOrcpsTBS59U
	V+yUFj34NQJY26J6ATOWfQRVCZ9xCbCwbuveIlBwMNR91vSspeiSZwscc0tcSKDinNGw8dSuI1u
	8SNgR6A==
X-Received: from jafm13-n1.prod.google.com ([2002:a05:6638:8c4d:10b0:624:4cc5:bbac])
 (user=avagin job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:f032:b0:71c:602d:16fd
 with SMTP id 006d021491bc7-71dfa1a1e5dmr313864eaf.52.1797291128501; Mon, 14
 Dec 2026 15:32:08 -0800 (PST)
Date: Mon, 14 Dec 2026 23:31:56 +0000
In-Reply-To: <20261214233158.1683994-1-avagin@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261214233158.1683994-1-avagin@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214233158.1683994-2-avagin@google.com>
Subject: [PATCH 1/3] selftests/mm: find the VMA containing an address in __get_smap_entry()
From: Andrei Vagin <avagin@google.com>
To: Shuah Khan <shuah@kernel.org>, Andrew Morton <akpm@linux-foundation.org>, 
	David Hildenbrand <david@kernel.org>
Cc: linux-kernel@vger.kernel.org, Andrei Vagin <avagin@google.com>, 
	"Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>, 
	Michal Hocko <mhocko@suse.com>, Lance Yang <lance.yang@linux.dev>, linux-mm@kvack.org, 
	linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

softdirty_supported() maps a test page and looks up its VmFlags in
/proc/self/smaps.

The test page can be merged with an adjacent compatible VMA.
__get_smap_entry() only matches VMAs that start at the given address, so
it fails to find the entry for a merged VMA and the test aborts with
"No VmFlags for ADDR".

Rework __get_smap_entry() to parse the range of each VMA and to look up
the field in the VMA that contains the given address. While at it,
stop the search at the end of that VMA, so that a field of the next VMA
is never returned.

Fixes: 0389c305ef56 ("selftests/mm: skip soft-dirty tests when CONFIG_MEM_SOFT_DIRTY is disabled")
Suggested-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Andrei Vagin <avagin@google.com>
---
 tools/testing/selftests/mm/vm_util.c | 44 ++++++++++++++++------------
 1 file changed, 25 insertions(+), 19 deletions(-)

diff --git a/tools/testing/selftests/mm/vm_util.c b/tools/testing/selftests/mm/vm_util.c
index 515031b8283d..1bf127058f2d 100644
--- a/tools/testing/selftests/mm/vm_util.c
+++ b/tools/testing/selftests/mm/vm_util.c
@@ -316,37 +316,43 @@ int gather_folio_orders(char *vaddr_start, size_t len,
 	return 0;
 }
 
+/*
+ * Look up the value of the @pattern field of the VMA that contains @addr in
+ * /proc/self/smaps. @addr doesn't have to be the start of the VMA.
+ */
 char *__get_smap_entry(void *addr, const char *pattern, char *buf, size_t len)
 {
-	int ret;
-	FILE *fp;
+	unsigned long start, end;
+	bool in_vma = false;
 	char *entry = NULL;
-	char addr_pattern[MAX_LINE_LENGTH];
-
-	ret = snprintf(addr_pattern, MAX_LINE_LENGTH, "%08lx-",
-		       (unsigned long) addr);
-	if (ret >= MAX_LINE_LENGTH)
-		ksft_exit_fail_msg("%s: Pattern is too long\n", __func__);
+	FILE *fp;
 
 	fp = fopen(SMAP_FILE_PATH, "r");
 	if (!fp)
 		ksft_exit_fail_msg("%s: Failed to open file %s\n", __func__, SMAP_FILE_PATH);
 
-	if (!check_for_pattern(fp, addr_pattern, buf, len))
-		goto err_out;
+	while (fgets(buf, len, fp)) {
+		/* Each VMA block starts with a "start-end perms ..." line. */
+		if (sscanf(buf, "%lx-%lx ", &start, &end) == 2) {
+			if (in_vma)
+				break;
+			in_vma = (unsigned long)addr >= start &&
+				 (unsigned long)addr < end;
+			continue;
+		}
 
-	/* Fetch the pattern in the same block */
-	if (!check_for_pattern(fp, pattern, buf, len))
-		goto err_out;
+		if (!in_vma || strncmp(buf, pattern, strlen(pattern)))
+			continue;
 
-	/* Trim trailing newline */
-	entry = strchr(buf, '\n');
-	if (entry)
-		*entry = '\0';
+		/* Trim trailing newline */
+		entry = strchr(buf, '\n');
+		if (entry)
+			*entry = '\0';
 
-	entry = buf + strlen(pattern);
+		entry = buf + strlen(pattern);
+		break;
+	}
 
-err_out:
 	fclose(fp);
 	return entry;
 }
-- 
2.56.1.987.g2ec0ab4260-goog

