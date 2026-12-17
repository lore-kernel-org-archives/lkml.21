Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527525;
	b=DMrN8eaj+bpWlnzgWyxbLpYRBICKZ7LCqPZGAlH+FLly8IygwF2I72W8NBpBU8kC0ibd
	 2Ti3r23pkDKcSsJDgNtSATavztUob9660CrY4eJro0EcDl2SncYDWifJRDV54ignA1lEr
	 LmpNIR9poAo3Wg0nn6XsgU4pFV2n82XaA6kOB+b8bojET4Ua53z1e+fBIhQjwyxYVnL4k
	 edwqMVnAzYzLjjmuJBs1kK56PgdXVJ/V0P33i6WKmVOHmwv9bG6mbMGob1l48gXnumMj4
	 XOvbU19uUBlyXP8AixvCDkWEhPjXh8oVw/5wsOHT2Db9HcDMEeRMXTOwwdsZ233E1Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527525;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=oDolBZtCFULh6OywXhcAW3ldxKQuE0RzuAcV1N/ZN54=;
	b=YNjtTWWxU1j3gWP4mmdoRXri526jli6zHl0g3Hlrln05CBaNh6ir4/cdExmjJA6y2eYC
	 +JnLc7FDOyHwmxVaOgLjIrsWgOK0ndPLSIH+nCXrifAoc2wA6QWIITSO43KLjQ47fZQcR
	 GrBuqzz5UpLUTuQfYULk+MTgSFL6DG6rxccr5Jdn25v5jwumitj2zTXgdzIOBtmCZk77H
	 8SjW9VFLP57eObEjsr8arYHnnYP7wK/Il8FAfy7IHUKgl/a+1WFUY4gD+r9o273l88HDt
	 8Bwsy9DvWj2eVNQkvNY2hTxuJ3go/pDAQJDwi63PR6AUdwiiQwyHD0jQiw0sfNqKHCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4OTmxU2;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D234606C089
	for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 17:12:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D234606C089
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g4OTmxU2
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so9318195e9.2
        for <linux-kernel@vger.kernel.org>; Thu, 17 Dec 2026 09:12:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797527524; x=1798132324; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oDolBZtCFULh6OywXhcAW3ldxKQuE0RzuAcV1N/ZN54=;
        b=g4OTmxU2TkMjzfULfHG95gGcTgtdO81+u1eVXgKe5u7eErjkqzwUU5FOuUI6jW3wou
         DHoJtlH35aUBBckhFHrEFJL3/jXYppuiwKrihq+Ul+Y2K8vv/Vb4RYSEiOcB8MKoi3bB
         +g8I0v0ffFOKCxISfuflfQlMjXp73EVpgtvvNi1YTY3Yy9A2+6SVcieZgxIvx6Ix467a
         ypCRuxyy4PJylq2weKoxRH7teaT0k54bx0a90l6++AabfRTIxGDOGKEg7zhbA9q+dKvm
         BdRJgkfTU+TFRBlIKnWGEPy4p03Sh6sCDHwP8o79dqcrPYelUwbsCBlW/zJjLCwHOj1E
         0yoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797527524; x=1798132324;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oDolBZtCFULh6OywXhcAW3ldxKQuE0RzuAcV1N/ZN54=;
        b=fBW27HJ0UlIRU8rV100+K7BgLMB8SVW4putyTGTwgZxzM+lZYdrN5giyVUFSa8e2RT
         ofah4nVMG+GLbibPjYHvRbHLHsGXjUoz5oKWQ9d4Hg/mdZNWks9Fn6uZyw5J9B8COXFL
         T3eDW70loOmO+fW1bQqgXnDPp/A8Msu2MWBPgh4tOWtZ+6xd64F/Jy/W8V0YQ+PUpxsC
         i5NaX+b+NmGc2fSnQXBE1uu5k+EFgFIP3L2nwYYGmS2qNxuHG6aCGF+ZcqDPofudVvIi
         15FMaddJhFRYszTOE8vMsuYvnj9YRtqeQEcFT+9dcLl4JZQBMs5ZQxVPMGWJeReVlWtM
         NTaA==
X-Forwarded-Encrypted: i=1; AL+hErEJD9HqeD8Gkjy7nfWh2pyVS45z5fI6Ruba9JEUBXX5OUs9D4fsYC+WB7tnEnu7Jg7ReElJT5ismwhl7HY=@vger.kernel.org
X-Gm-Message-State: AB4q+uFfXMa2eviB7KlMO1tbbmdHUCGV7YpoYXxtNLhHqdvhwJ3KcFVy
	mkuX8Ujw0vHNhaVfx3SDPgjQdV7nQM70OSV6KjRaB32RCRyQUThgqI5i
X-Gm-Gg: AZFdTZcEDE+0JM8rjBS1hHhrCP92Yok5qn+ojq0G7tDCLwj5kUYzN608+Mf2eUpA21j
	EbW5GAXi7F4r0r9EThbQbNYFwqDma5expysX4a2jadxK4T2cW8Iez5jzN4sXUaMhNNzpuu0BQ7G
	hx46gQHUTIimdQ2ObadNc2A5UNf2Y4RSbH4NYcRgWAjQP7KshIadNTOTJfCKKc/j+uytU8vtPwW
	9E7Xo1kwCoFk6XAaJOq/I5802nmRq8JQ/wxnHD3r1QNrBNm3PH0pV30OtzTBerD9RZPAxUaKjjb
	B4CNt6H33VFAejmI0vs9/9WSgLD+Jhvs0qBOVaEZGl2hyCtFaGqQ9Z+TIzieeZK6J3oxeg7GEpU
	WIeAMkaDUbx8oY+iOwO/yzcMjhIUMpcC7S4J2n+nZwSW1j0mZ0woEbwk/+yKIdEUDrefwA/l9b2
	/EaXPR7JMNF6HnRCQzFRUKpqYeq6Yk6PsGcOlPw8AgPhjTVG2nykvb91KrEY5F4q5G3BwyiqB67
	zX5UGC0GdfO0dI6etlCR08Pmso6R0LJihYK4I1rvEtDOIByK7KZqOnnjkQFX64RFb8InjEzpycy
	mhf5+Fj9fMI399PpO9HgbbKSXhuz0yoe3GjDiolSpixJT6fBUbbe/rEDhkOuTTRxFS25hdqkjdA
	=
X-Received: by 2002:a05:600c:6748:b0:4bc:2d18:a4a with SMTP id 5b1f17b1804b1-4bd9e0b4b5emr41442235e9.18.1797527523949;
        Thu, 17 Dec 2026 09:12:03 -0800 (PST)
Received: from localhost (ip87-106-108-193.pbiaas.com. [87.106.108.193])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda368faffsm4985775e9.0.2026.12.17.09.12.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 09:12:03 -0800 (PST)
From: =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
Date: Thu, 17 Dec 2026 18:11:13 +0100
Subject: [PATCH v3 23/27] selftests/landlock: Fix stale comment in audit.h
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-selftests-refactor-v3-23-1293e8d64a05@gmail.com>
References: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
In-Reply-To: <20261217-selftests-refactor-v3-0-1293e8d64a05@gmail.com>
To: =?utf-8?q?Micka=C3=ABl_Sala=C3=BCn?= <mic@digikod.net>, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack@google.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-security-module@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?G=C3=BCnther_Noack?= <gnoack3000@gmail.com>
X-Mailer: b4 0.15.2

A 64-bit hexadecimal domain ID has at most 16 digits, not 17.  Size the
buffer accordingly and drop a redundant domain_id check in
audit_match_record().

Signed-off-by: Günther Noack <gnoack3000@gmail.com>
---
 tools/testing/selftests/landlock/audit.h | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/tools/testing/selftests/landlock/audit.h b/tools/testing/selftests/landlock/audit.h
index 173dcd1088db..d23bb2ad3a30 100644
--- a/tools/testing/selftests/landlock/audit.h
+++ b/tools/testing/selftests/landlock/audit.h
@@ -274,15 +274,14 @@ static int audit_match_record(int audit_fd, const __u16 type,
 		*domain_id = 0;
 		if (matches[1].rm_so != -1) {
 			int match_len = matches[1].rm_eo - matches[1].rm_so;
-			/* The maximal characters of a 2^64 hexadecimal number is 17. */
-			char dom_id[18];
+			/* A 64-bit hexadecimal number has at most 16 digits. */
+			char dom_id[17];
 
 			if (match_len > 0 && match_len < sizeof(dom_id)) {
 				memcpy(dom_id, msg.data + matches[1].rm_so,
 				       match_len);
 				dom_id[match_len] = '\0';
-				if (domain_id)
-					*domain_id = strtoull(dom_id, NULL, 16);
+				*domain_id = strtoull(dom_id, NULL, 16);
 			}
 		}
 	}

-- 
2.56.1

