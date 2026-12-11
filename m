Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.70
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967477;
	b=pz7ROKiZ2WOg04q107uyr2TJnjQ83Ls9XsrE075fU4mA4bWnW0f8q6QXBSqJormIGuMg
	 a5RGfDoT+94uVIMyB873CEpnpvpiTxZsXgQTdh/47CpXelr3se4E9lH9Eo0hKlENgMGSv
	 sUx9ew78mtDpwzkDOo/5pTGIfITvnLYSoz0xFbo63Ig/pfhEvYdAUEaBPmaSRLFqy2a5v
	 ZfSsc8CTtdlfYO76kMrpqU3wY0lbr+mgH/Yk36u6hCzQDs5yoEDMOhyTSYPf84hLAkq5a
	 d+Pt3lrxFNSvbyTVPzZ/V+rKOjQRqPrVnX8LyxdslXizSEcYF9CI7exaoaHTb5hlxFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967477;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=xkiHOlXz+BbEJZLTCyDuB9vilQX4TTiCKDsoqAsW1r0=;
	b=ZOg4ApCruPanRnn86WN2vXxO0Pqp7IDyc1L2V1DqcWVxw89OzyQszlxHhf2lTCti9VCn
	 Po+u48EAds2GTjDLMX14qkDHxNX7cnAff6La7pSxSEsfEfqvLKloLeDDqGydjfNjvxUlI
	 1OIzAWEM+GEPoiw0ZXVvbjEa5xkuCdruyRIHdRujOqfmLGBndQMqLdIXlDHyT4LMwjT8h
	 ie4GuF9t0AZQj6aB+uEToPzWujc4zFT1GDviKPjfOenTK875aLaeEnldIlG/bFIkLNAeh
	 QL8yTp76B5CGeEGhIFK3ESrzhXbT7Irypy1TRbvuJNwzQs8DDW3f1ge3x85nyb3hVgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LGD+yNW8;
	arc=none smtp.remote-ip=209.85.210.70
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com [209.85.210.70])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79942606A329
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:37:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79942606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=LGD+yNW8
Received: by mail-ot1-f70.google.com with SMTP id 46e09a7af769-862ab20625eso414837a34.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:37:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796967476; x=1797572276; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xkiHOlXz+BbEJZLTCyDuB9vilQX4TTiCKDsoqAsW1r0=;
        b=LGD+yNW8oDFKdG9Z6rbGj6bBR8XnFNUgNgLgeGpqyB2O0CjW7xjh36Woz+qR6prssV
         UiZQnNX/DnkoWNaCCdsy/uyUZ0JaUl4KQlJXj3CBDE34FRUHwrN+lYMnDtNouiVuspS9
         Iqm8hzWzWQNik8el9fhFNq9EAbPNx1xA7pkKTEznt0wLAo2CjlFBiKOxMt4cc9WoitCW
         fsQvbkmm0Us0NQUJ6eQwHHwoYc8i1LbD+rNkykN+5p21ks+NtcSepmAbaKvSmbkMMeep
         OR4XNQ5YppwMYZsLfL8leBvD5NNMPFXk63SLMHJja7L1DZ7fTOCDCw18LHWtWcCI7Ykl
         20Kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967476; x=1797572276;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xkiHOlXz+BbEJZLTCyDuB9vilQX4TTiCKDsoqAsW1r0=;
        b=elTxSShXMwsB9tlS+FIMlz1hCBBfVcrqJkfJTVErPj4cqucdayKLlBblW4e45glpAF
         ndPtO38LnSg6CQd0lVN8QepOxQW8ra3JSOq5gUyTO8wqQlVQqgtx4vGeIRM5Om/Ls/fR
         vTGorvIhMj9PWKEa5lsZvJjdHpH9eMDllH3dFajCFFShJBB7alMmkTXvJGigb34zyi7H
         Da4fkUKhgAue22R3ZCUSYCde0KjpnUHV0HIfCsQqFX0xkSENcNQlJsDNfIne2mtsR0Py
         ldvDeOjPo6ZesXQRMHJTb7Kq2sB4hwM2iO6ZVUJAnN3yfj7XKDFwn3vd922nJeySAdes
         z69Q==
X-Forwarded-Encrypted: i=1; AL+hErEoO7q1hxlykw5d5e6K+XWznFUhHrVMMCQdWb3Yc7kq8qmpEvrEalOoxTsOHCLB4uubo0KRvrR5HeKL+rg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/pg9byuN75RtE6nzMUYFVtgakqfMJpSm68Tt2euZUvlrvkQJF2
	ryHCInDuPRYknguRGw2VkZF8UFmUYXP2PrPy8fGy4E5hBSn4HAuk3rn8uznCqgSmMGFOd8ArMM3
	SfXcVof5BaA==
X-Received: from oaeh6.prod.google.com ([2002:a05:6870:1706:b0:4a6:98a5:8dea])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6820:1896:b0:71b:40c:9d86
 with SMTP id 006d021491bc7-71c4cf25902mr985279eaf.44.1796967476180; Thu, 10
 Dec 2026 21:37:56 -0800 (PST)
Date: Thu, 10 Dec 2026 21:37:30 -0800
In-Reply-To: <20261211053731.819146-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261211053731.819146-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261211053731.819146-2-irogers@google.com>
Subject: [PATCH v2 1/2] scsi: qla2xxx: Format SFP EEPROM vendor strings with %.*s
From: Ian Rogers <irogers@google.com>
To: Nilesh Javali <njavali@marvell.com>, GR-QLogic-Storage-Upstream@marvell.com, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

In qla2xxx_print_sfp_info(), the verbose logging path passes the 16-byte
SFF-8472 transceiver EEPROM fields a0->vendor_name and a0->vendor_pn
directly as the format string argument to snprintf(). Per SFF-8472, these
ASCII fields are space-padded rather than NUL-terminated, and their bytes
originate from pluggable SFP optics over I2C; any '%' byte in EEPROM data
or a corrupted I2C read is interpreted as a printf format specifier with
no variadic arguments supplied.

Format a0->vendor_name and a0->vendor_pn directly in ql_dbg() using "%.*s"
bounded by sizeof(), matching the non-verbose ql_dbg() call immediately
above in the same function.

Discovered via Clang's -Wformat-security on an x86_64 LLVM=1 allyesconfig
build; Gemini assisted with triaging the warning, drafting the fix and
changelog, and writing the QEMU KUnit test harness. Verified with a local
KUnit harness calling qla2xxx_print_sfp_info() in QEMU (CONFIG_KASAN=y,
CONFIG_KASAN_STACK=y, CONFIG_FORTIFY_SOURCE=y,
CONFIG_STACKPROTECTOR_STRONG=y): before this patch, 16-byte non-NUL-
terminated "ACME%08x%08xTEST" and "PART%08x%08xNUMB" vendor fields
expanded "%08x%08x" into unpassed register values ("ACME000000000340" /
"PART000000000340"); after this patch, both print verbatim. Build-tested
with LLVM=1 W=1 and -Wformat-security; not tested on QLogic Fibre Channel
hardware.

Fixes: e4e3a2ce9556 ("scsi: qla2xxx: Add ability to autodetect SFP type")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/scsi/qla2xxx/qla_init.c | 10 ++++------
 1 file changed, 4 insertions(+), 6 deletions(-)

diff --git a/drivers/scsi/qla2xxx/qla_init.c b/drivers/scsi/qla2xxx/qla_init.c
index bd98de1d50a8..c231b6bac95c 100644
--- a/drivers/scsi/qla2xxx/qla_init.c
+++ b/drivers/scsi/qla2xxx/qla_init.c
@@ -4130,15 +4130,13 @@ static void qla2xxx_print_sfp_info(struct scsi_qla_host *vha)
 	if (!(ql2xextended_error_logging & ql_dbg_verbose))
 		return;
 
-	memset(str, 0, STR_LEN);
-	snprintf(str, SFF_VEN_NAME_LEN+1, a0->vendor_name);
 	ql_dbg(ql_dbg_init, vha, 0x015a,
-	    "SFP MFG Name: %s\n", str);
+	    "SFP MFG Name: %.*s\n",
+	    (int)sizeof(a0->vendor_name), a0->vendor_name);
 
-	memset(str, 0, STR_LEN);
-	snprintf(str, SFF_PART_NAME_LEN+1, a0->vendor_pn);
 	ql_dbg(ql_dbg_init, vha, 0x015c,
-	    "SFP Part Name: %s\n", str);
+	    "SFP Part Name: %.*s\n",
+	    (int)sizeof(a0->vendor_pn), a0->vendor_pn);
 
 	/* media */
 	memset(str, 0, STR_LEN);
-- 
2.56.1.987.g2ec0ab4260-goog

