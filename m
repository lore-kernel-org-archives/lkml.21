Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795916493;
	b=VGGxkwdlBTcckdHjvyxsgRKbAz7W5tKE5zg6KbxvU0z59vjCrujjsncc0cjrv4sJjik9
	 4cFy6ZhwSo/1XnKGSEI9FkmTLYbypEIE1FYQOTd0YsoNAP1QIiXYCGC/prrl9P0Mg/MbN
	 PoHb67qgJAT1ve+nqC8SOeiWPnIoI5rfgZlbuMcqt5G6WMOesYqayB3cMp5kySgKYNiXk
	 MqroMlhs7yIfOFQSAoYBaENq/tlBzFWi/HDiH5K1MDQWRl2Qe/nBgjWCzAMsEzx96oGAm
	 N4bSPe3PeCFNytbLiP28WpJ6lo8kgK4fRf9gg5LPCPcorjuHyGkb5b7bzSrrdPBl6Wg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795916493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Z3QuQkRB3dXr8SFlxGWwqBsBxSNI0q0B+YVKL7kzXqk=;
	b=1W+GnYhJC6LtYygmRKrAGdwhEF6MFtcMzORcc1sM5ii/wq9CPD09lFE+24FP3CcBXCwO
	 1GgNBojFqr3HlxBAmk3xFE2JQ8Kujyw7Se4mP0WXkj7jDnfye+c+vCZJ8/7FOWGcMu0rn
	 wNvXUvnZkqizRsQQJf6SGlTZOGq8EOHGl//GPZmEYWJ8gQRugwaD+g8JKs7bMnjLEASWc
	 8NjRdQtnJ1kkJ+9BSr+orY+fXGp+65qVhOREcRJUwPsXJvfg/cueK+MrszHNSxatHsB5q
	 GIfwUChd3zUT5MuaPBGO+sBfpXzDSUhTHLAtIm24JrfGbkJohJPhA1YeQUSu3mkvkNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Bm/IquFA";
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A91E4606A334
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 01:41:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A91E4606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Bm/IquFA
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-949dcf80821so613851185a.0
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 17:41:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795916491; x=1796521291; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Z3QuQkRB3dXr8SFlxGWwqBsBxSNI0q0B+YVKL7kzXqk=;
        b=Bm/IquFAC4SRlIeUgB72QPpKdySd2DCAUKxb139FJjHP/9m67xtQ3RCQ8sQ1uFqV0j
         HN+6WUa8fyqtfVsJtuShzgGM4Bu7G9DmGYZIgyx+m1r6VTNFf7BGwPF0HkC5Nd26X5Jf
         DWUWVHW7VetwwOKJFF5NfQBbtFERBgluHPo0WfJLWYuXUMkvCHyyBEfQ+uSMH2NRO9nu
         5RK2SySOp2C6SN1JlQTvhTMOeC3P+tA2cSSrdtC2qdkYAH3TEy4p5/o9L2VU3kC62XBC
         p0YYQPS0jcHVJ/3yXWQ7YnjyUm6cko84sSsHIzbcaKrkERp4Vc0zxFvqfowE+QGBZe48
         mhyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795916491; x=1796521291;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Z3QuQkRB3dXr8SFlxGWwqBsBxSNI0q0B+YVKL7kzXqk=;
        b=agkmuY3blgrX7FEJZ9JleOu7t7z/nzU0PgsWYaxCwAkM+ZeMB4HRWDISavWFBrcm7b
         qTFjjzfDRyQ3khSiPMqm1/IeU6ocLQWRrIwbouzdiJDVBVSThfWq8gQQnqCZhdZOhDgP
         l4b765YYYqR/bJ5kVIw+2MJ47wn8vjjlCrl6c5AE0sBuowJB5+Yr/cr7/TvsEgn6fZ9S
         e/Rm5toEH6scVCdxaOh+nF5mHV+52MTtNfBYOLogLq8dIjoDeM/ffKnrOqa8QW2nWcDC
         w0O6u+iSeIusAhu7Bi5BDch8uDcnLgsDTyLw9o1HezkSsXR3OYgoF72rAmAMHcrdGX5L
         kHTg==
X-Forwarded-Encrypted: i=1; AL+hErHjPTCcKKSunr0mNRW2qSj5A6UPw9awnnB5j00kj3aTzJjKKxS5r4RplmmNQ7MHC4+o9T20PmJnfLB3CPU=@vger.kernel.org
X-Gm-Message-State: APuU4Z+9KXgucP1cP9N6rkZmmIpEfBMnnFsUVBFCRY9j/D14MQbZtNEr
	9I7tvbuNrkLUYTLTjnwh/rVJW9eOSO2L97cEeKISV0foKaXU2ekSfDY3m3Gpm1nd8kEUuQ==
X-Gm-Gg: AZFdTZcbeYkwtuQE6LMKCrV+ZKQuwPyLmoec6XvpLHAslQbEm9FLAT9Y8EYCrZ9m0ry
	HRLkQhtQdLYRw9kCGj++ZMrordn9dbxys+SMaGvt91BmRTD6DSzBmBh8OKObp0+gAi/VN4PK3s+
	1IG3vyUXI5LY/XNTzH6iMoZ+eEH/wSVV5UA9FncOU+Oc/A0WgCPNATBwRGHG9xcIl7n1/0K6+FY
	PABd0p3uCvuh+T15YdbYrOPDkUZuqgN6UGrAacLY4HrSP9BjF/lGl6HlJv3NNDsATBuZg8gm2PI
	RcyRqoAq38oBQHmVQVchp235blHiA76pK518Qn3q67dSWUBXz7etni2BZvTfNtjkbzyZL0E7it9
	z0MqOg53kULh2Y2HjkpntMx3V4dH9l++u9aCo3ESqUyaW3vBibiC5C39fnMATk654pwxID0QuGz
	uWVl6ZhG8ioNSH3buBzeDIQ4LP8oDMIx6NBxvGGleX/QZP7jNG4QFHs0zCQWpl6EXOQDwiGxpHb
	q9pyyTfQSFpPbb/+BCIc9gV+6qTTafa1RltGShvAL1jTKLEFXx1+1hpV6z3ZFn7tIR/no7GVYTq
	r3hLBN8+kcH3pobaQEqbMKHGXZuBp8Urteqz5aeUgtrIRADl+xlq7zFYozWgwAPG6ABbnykZBAY
	3ZIHd
X-Received: by 2002:a05:620a:6c1a:b0:93f:57a3:ed4e with SMTP id af79cd13be357-949ba9fd6e0mr4606322985a.40.1795916491670;
        Sat, 28 Nov 2026 17:41:31 -0800 (PST)
Received: from localhost ([138.197.109.108])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-949bb34ad6dsm2195651985a.12.2026.11.28.17.41.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 17:41:31 -0800 (PST)
From: Nikolai Dokutovich <ndokutovich@gmail.com>
To: David Hildenbrand <david@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	linux-mm@kvack.org,
	linux-kernel@vger.kernel.org,
	Nikolai Dokutovich <ndokutovich@gmail.com>
Subject: [PATCH] mm: document the vma parameter of clear_young_dirty_ptes
Date: Sun, 29 Nov 2026 04:41:29 +0300
Message-ID: <20261129014129.57392-1-ndokutovich@gmail.com>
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

The function takes a vma and obtains the mm from it.  The kernel-doc
still documents an @mm parameter that the function does not have.

Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
---
 include/linux/pgtable.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 66d369870a74..c8932dfea8cf 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -658,7 +658,7 @@ static inline pte_t ptep_get_and_clear(struct mm_struct *mm,
 /**
  * clear_young_dirty_ptes - Mark PTEs that map consecutive pages of the
  *		same folio as old/clean.
- * @mm: Address space the pages are mapped into.
+ * @vma: VMA containing the mapped pages.
  * @addr: Address the first page is mapped at.
  * @ptep: Page table pointer for the first entry.
  * @nr: Number of entries to mark old/clean.
-- 
2.43.0

