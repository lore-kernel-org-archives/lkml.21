Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.199
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272027;
	b=dd7pV4y46DGrGMaxzAipXZ6nRg85k5YzezPcZb9xi2zL1XI6Sn/hngWnagkEbncrLAHZ
	 XOYEVOXcyCqxjM+A6KfqpocLAUotrzXEHb3x/PAGGK3dvxJPeDowSRFzUmD7+/8W98vwt
	 isusuVgt0mFheCFA1TNaqz4kXazWPMbivbdVkt1GffHc/GirWzEneYwBRzJ+BpHfGnyMD
	 nj2ZPsm1DmONDk72xVSfXQlKdATvZHEyduBG9+6YTwK7WBUs2fw9sI08TY2n02THHug3G
	 h5pkCRUm1PMxm4X14ARUhWj7pvnm0dJBLX5jpeXGNlMeua1rkfuXXkZ/OkkcY0CYesg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272027;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=FhoyDF8kFmk2fjG8LoRCyGRIAr1dXgd8gIXESoHtSpY=;
	b=Va4uTmv2g1DS7kQ2VMcC65GkejitdvNZ4ZGFMHEV40KEazjaerDTHTImV5LAc4sRWuDj
	 vQwgbH48id32CVQiWI1fSQZzcrtHegI9wuPZCNrLn2hT4PGQnOEQwwEFKmdoadJocvdd2
	 u0GFtUthmY5jdFoqp4AUwd3ztKHK7fC0fkG3CRPg1SqTC+X5aYYwWv23xlvckLtQrKac4
	 aC3pkiMi64dajP0JXVG3dk2UkwIHZXrj6TYKzSrM7XCnMMgzoYcloWjZnE0g/MWEYae8Y
	 pKIbe74GEdhVvi46AGPi8lheCv18H5RnSyv7SEQzB4l4dowLi5Cc9MHznEMWR4svfyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AB8YjGMA;
	arc=none smtp.remote-ip=209.85.167.199
Received: from mail-oi1-f199.google.com (mail-oi1-f199.google.com [209.85.167.199])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DDCB606A31F
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 18:13:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2DDCB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=AB8YjGMA
Received: by mail-oi1-f199.google.com with SMTP id 5614622812f47-57eac2a0602so4066654b6e.2
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 10:13:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797272025; x=1797876825; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FhoyDF8kFmk2fjG8LoRCyGRIAr1dXgd8gIXESoHtSpY=;
        b=AB8YjGMAgubrwd/9h7p1gDeA6VCQFUO6BNWESiGFBIikSrKRFKb3f2iTNUSbjcddTT
         4HRCvpE06KJIkkF9ZegAPGqoVNeq753xu1lMlozmMOkuurZfODgocQ5yDWZOUnzWlbJP
         TtO6VQByxFAUegN1pvCzHb+oUB2ZbN9wn42J8KmP3F3pAx8JBdpyIbg+npty7A6WdJfA
         DlUfUjGoIbJ4iyTF+CO0yRukjZrDUnHFuXX2GNL/waVyIXsNNPZ5+h6aLNNhb6sJHF4O
         vr+CUCsJ/0g+zrwvWdtpzneKqcKYGQ3U5Aduy9XMT8n76MRcQNTRDFwnicvw+s4vRLv+
         WmfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272025; x=1797876825;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FhoyDF8kFmk2fjG8LoRCyGRIAr1dXgd8gIXESoHtSpY=;
        b=c4bXD9ZFIxxnE6m1PgVPZZoWiOqr11f8zzlYU23WpvuoQc0PUPDu5S7rWJLXQEP70W
         SH+gFXi8VFlDwTvmwJhH/MMlY0LC+QbCYML6xxGYtl/HrLQ7It+x/UVLdHPcxp1lIFwC
         m3eFCuZV9BZkUFN4udMoX/4KuQ64BujOu32WhjPZWkI2kwh5dz4o297PJY2Mos5Na4Zf
         dnhgnciSLAQnrAUR2ncuyqn7DnFaH4JxhIhtBTZqVwzbN5PleBWul8dALfyPukferDDs
         +xv1QNc88ihR3yfVgsYej/0RPGz3y3EpX7vFWL0XGNI6nb8yPhKi3fB/zGk6o9mzomgE
         gMLw==
X-Forwarded-Encrypted: i=1; AL+hErFm4Ks/ynhYOkIV/msGOx5Z82n84WfGsnWEf5vPu/m46zI3RjAFHvb8+1t5S6A/oZltHMRtpAQbI4pHfBc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rrpTRIaamgLf/iMeRBLXFQpYm53FWgtBN3TKH5C52au0HMV9J
	d95ofTTAui6V4LnZVViUk7AJbidWW8pzIZcK9cDjsY14csc50Tdf1LK2rq7o98kIUpd+aZg5I3f
	HanxhTetfmg==
X-Received: from oicul2-n2.prod.google.com ([2002:a05:6809:682:20b0:4f7:c2e1:73f2])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:c1b9:b0:576:1161:cfeb
 with SMTP id 5614622812f47-57fedd1e135mr8394591b6e.66.1797272024888; Mon, 14
 Dec 2026 10:13:44 -0800 (PST)
Date: Mon, 14 Dec 2026 10:13:42 -0800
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
Message-ID: <20261214181342.532912-1-irogers@google.com>
Subject: [PATCH] scsi: bfa: Fix FDMI BIOS version attribute length calculation
From: Ian Rogers <irogers@google.com>
To: Anil Gurumurthy <anil.gurumurthy@qlogic.com>, 
	Sudarsana Kalluru <sudarsana.kalluru@qlogic.com>, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

In bfa_fcs_lport_fdmi_build_rhba_pyld(), the `FDMI_HBA_ATTRIB_BIOS_VER`
block computes `templen = fc_roundup(attr->len, sizeof(u32));` before
`attr->len` has been assigned (the buffer is zero-initialized, so
`attr->len` is 0). As a result, `templen` is overwritten with 0,
encoding `attr->len` as 4 instead of 68 and under-counting the returned
RHBA payload length by 64 bytes.

Pass `templen` rather than `attr->len` to fc_roundup(), matching all the
other FDMI attribute blocks in the same function.

Fixes: d7cbc3044f2b ("[SCSI] bfa: FDMI enhancements")
Cc: stable@vger.kernel.org
Signed-off-by: Ian Rogers <irogers@google.com>
---
Found by code inspection while auditing GCC 15.2 -Warray-bounds=2 on
bfa_fcs_lport.c; Gemini helped audit the function and draft the patch.

Verified in QEMU (x86_64 + KASAN/UBSAN) via a temporary KUnit harness
calling bfa_fcs_lport_fdmi_build_rhba_pyld() with retry_cnt=0: before
the patch, FDMI_HBA_ATTRIB_BIOS_VER encoded attr->len=4 (64 bytes
truncated); after the patch, it encodes attr->len=68 cleanly.

 drivers/scsi/bfa/bfa_fcs_lport.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/scsi/bfa/bfa_fcs_lport.c b/drivers/scsi/bfa/bfa_fcs_lport.c
index 8c9d423129c0..21f04bf3d537 100644
--- a/drivers/scsi/bfa/bfa_fcs_lport.c
+++ b/drivers/scsi/bfa/bfa_fcs_lport.c
@@ -2093,7 +2093,7 @@ bfa_fcs_lport_fdmi_build_rhba_pyld(struct bfa_fcs_lport_fdmi_s *fdmi, u8 *pyld)
 		attr->type = cpu_to_be16(FDMI_HBA_ATTRIB_BIOS_VER);
 		templen = sizeof(fcs_hba_attr->bios_ver);
 		memcpy(attr->value, &fcs_hba_attr->bios_ver, templen);
-		templen = fc_roundup(attr->len, sizeof(u32));
+		templen = fc_roundup(templen, sizeof(u32));
 		curr_ptr += sizeof(attr->type) + sizeof(templen) + templen;
 		len += templen;
 		count++;
-- 
2.56.1.987.g2ec0ab4260-goog

