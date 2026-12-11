Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948534;
	b=blvGh022/0p3xQ8bqgoFQsy1S76wft6KzvFlUPXqAQuw1VLvWZe605XmIGCbsxKs6bHd
	 RqjpdOIL/pqU33FI799ZwO9HHrdAXg8ZNwhkM0C8RrT5h0ZCR/JuARnUyQ2vXLto3IsVe
	 L3Klph8lqLmfJ4MhjFuoRCLquAQlgqDJH6WX13253Gzk1WRmma9oEvUdTYGJa6oaGT3dB
	 6yUjma64ERw2oqr20FclmX8QJFVdEBN4Iq9DDSYdxPzInSrJ9oEUlvsjL4u5Zn1ICVqh5
	 P47f0wu6WDt7RdQ2T0AoYFfZfTZcJnbTm4io2/LlffFOzlBqPJrRvY7crqpA1ZHfbkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Y+mxyKTGLWG4AE0fBCy85GxOyJOINvgyZNni/J2EiS0=;
	b=AqZcK0gCs3t3Q7mldfJuBlTB0QyqkzRJI2RBB7amKOdoxIPgmOpmT/oWugYMONV9BK/i
	 oMd9kMfPiJJiDi6Hy/ziAyphQZu/lUKBdHHcUAw5+SnCK+OmnZCZra5YRtUudSQLSkO+g
	 roLtA5r/h2soB9uUUUrv3+lYB6bby/XijeffBctSl68+Svaz1wdRdVNPsZI7RoLt6QueI
	 dSXHK3ST6YrVCUPs+Mc3sTh4+3rT4bE/3X/22cc03cQOHxXrn8R+eXjS0hkT4XT20VSed
	 HodwReatQ3SVgix3qZviq2Vj+sKAMaQMz8tJULleE9AJblkT+u6OnbH9mxf3+8zBuSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=csXp9fMH;
	arc=none smtp.remote-ip=209.85.161.70
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55A6F606A327
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 00:22:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55A6F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--nilayvaish.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=csXp9fMH
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71bce33c4d6so449042eaf.3
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 16:22:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796948533; x=1797553333; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y+mxyKTGLWG4AE0fBCy85GxOyJOINvgyZNni/J2EiS0=;
        b=csXp9fMHSrbPMIts4m8BslUKZD4KTgWy4IHZwzAtE4JH3alP1yjTzuE1H2HJi2wKS7
         1jRhfQh7CTka1pPoFJZYX2bBr5ijtHup4GOXUG2xbMupxTnuBlwI11mk5iFw0Pxlm55q
         g36RKu29qGlbBUgyzjgjJEQ4oATZhEbq+RhOPrCzizzRNvV2nwsp1Ue4LS7CjXSS3d2D
         ipO7sXFPKffyn3ayXUzQlvCf4X9iEXnzLhXjDkriR9Y1qC9DwqKvQhK8mOK33Kdf+cLr
         arEknXjMI1K+xaDBzUXi2Uq+0bgW7GaSsoEPUeGO50Od/TgI+lD9/NlERNOI276XpHZ7
         BlhA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796948533; x=1797553333;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y+mxyKTGLWG4AE0fBCy85GxOyJOINvgyZNni/J2EiS0=;
        b=ymiyIDkMMOuFKp2tRlcDJeGObS206lpN09HXXWm4UcYMFORQY4QS3IXQFH3Vzsmu0Z
         s9TTODGUDvvDfQIySPvCXzp2Pu4giNx1NcDap8j3wVnnFFAhPDp5SX8W+a9gEF2RZtm7
         1fnLo2FhxSr4w+XfeRD1anTyRikjVreRdmYXIFmFQ/YsnZSPJBzs9pRrFsBNXQb4mhu7
         0yXNuLViI6f+6JZ2XXmaJ57SvwmFLLp0vpoiMqq/D9q94bEzkRhh06RluCve0N/q2orx
         ONIwn5Am3rnbantRV7Tg2qM6JZnXY12BRD5FQVX4KaYjAazbuCdoi2tjYtp7e5CnUXG8
         WhYA==
X-Forwarded-Encrypted: i=1; AL+hErGdlE7YnbXakr6QIzmnsACD1LQuxZlCPiFATS9IH2Qr1pRH233eaOJSduESm/kL3QN7qr0f7IGsbOCRvTQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z8zO8ZQcr/O+o+ME3UWlXojZzZQw4abDkEKtRcl4VgWRWGjsNfT
	LgVGotSpk3qRnvcAj1lMqZfz0Q5YqRmM1iAYHaiTh/8JLsUm1FUQcwqg8iukA1j74ozAxBITUQQ
	9sa96ZO9CKCDSwlFJ2KZcGg==
X-Received: from oocq9.prod.google.com ([2002:a05:6820:80c9:b0:71b:1b35:a5a8])
 (user=nilayvaish job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:824:b0:71a:fbc6:6a9b with SMTP id 006d021491bc7-71c4cf81339mr631050eaf.64.1796948532976;
 Thu, 10 Dec 2026 16:22:12 -0800 (PST)
Date: Thu, 10 Dec 2026 16:21:50 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211002150.826553-1-nilayvaish@google.com>
Subject: [PATCH] arm64: hibernate: save MTE tags for all pages of a hugetlb folio
From: Nilay Vaish <nilayvaish@google.com>
To: catalin.marinas@arm.com, will@kernel.org
Cc: mark.rutland@arm.com, david@kernel.org, yang@os.amperecomputing.com, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	Nilay Vaish <nilayvaish@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

hugetlb keeps its MTE state in the folio flags only:
folio_set_hugetlb_mte_tagged() sets PG_mte_tagged on the head page and
leaves the tail pages alone. swsusp_mte_save_tags() nevertheless lets
every page of a tagged hugetlb folio fall through to page_mte_tagged(),
which tests the per-page flag. That is false for every tail page, so
only the tags of the head page are saved and the tags of the rest of the
folio are lost across hibernation. page_mte_tagged() also warns when it
is called on a hugetlb page.

Decide on folio_test_hugetlb_mte_tagged() alone for hugetlb folios, and
use page_mte_tagged() only for other pages.

Tested with QEMU (virt,mte=on) by hibernating to disk and resuming with
a tagged 2 MiB hugetlb page mapped: before the change the warning fires
and 511 of the 512 pages come back without their tags; after it all 512
keep their tags and there is no warning.

Fixes: 25c17c4b55de ("hugetlb: arm64: add mte support")
Cc: stable@vger.kernel.org
Signed-off-by: Nilay Vaish <nilayvaish@google.com>
---

Notes:
    This patch was written with the help of an AI coding assistant (Gemini).

 arch/arm64/kernel/hibernate.c | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/arch/arm64/kernel/hibernate.c b/arch/arm64/kernel/hibernate.c
index 8c39863d2d63..763ea1497ec1 100644
--- a/arch/arm64/kernel/hibernate.c
+++ b/arch/arm64/kernel/hibernate.c
@@ -286,12 +286,12 @@ static int swsusp_mte_save_tags(void)
 				continue;
 			folio = page_folio(page);
 
-			if (folio_test_hugetlb(folio) &&
-			    !folio_test_hugetlb_mte_tagged(folio))
-				continue;
-
-			if (!page_mte_tagged(page))
+			if (folio_test_hugetlb(folio)) {
+				if (!folio_test_hugetlb_mte_tagged(folio))
+					continue;
+			} else if (!page_mte_tagged(page)) {
 				continue;
+			}
 
 			ret = save_tags(page, pfn);
 			if (ret) {

base-commit: 36727e33dc6a7655d52370afb22696a0b418d70c
-- 
2.56.1.987.g2ec0ab4260-goog

