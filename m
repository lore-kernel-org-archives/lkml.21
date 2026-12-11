Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796967480;
	b=3Fq7UrmsiNeNufWCE9X/fyJea0XGkrfbFhP6cV5JTthEh+nwg2b9GlN2Jw0ja49PXezR
	 q2iwd5139+YDxlihqhqRjWtIVC1IJZHHLcTF0UCJhbc1IOXruzwixON41wlTuOcJt1OkG
	 +BTV/5J2PpYw28sCCuHqhQ1J/GCmDk05l6VPJ8sYzkAOWD+Wu2TdtsoJ4sAkH9HLpNLY3
	 O514MjDL4yZPMs2m3nOPWO0hlHGDi/o1ZzepQHkX5HJ4lpsfoBRphfHNCryCEbGa7IZXn
	 l/KuOsZxRlAkda6vRb/eObsh4UXJxWfWk6+FwD+jsvzuptMg3aadi0VHI+8naZEG7iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796967480;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=82PRIdwDOiBH6dw+6ZHcH6HKACoioBpsvhDa3M5FO50=;
	b=Q37EqPHWgc4NHGINm4BKro0ATB9qbYY3PcHlPJhqk0svaYNdMqdn+rVJBY1g+85Fltof
	 vgpQQeGvjBP1cahdmY+FNRI88IVdOPK2chzDXsBE4tJYk1SE4UazwjS1m1e1UaEjw9NIj
	 +462ukmCIUntnO2SetxkUejWImFTg81R2WBVtUu/pQjXK7CPW+/3yeU8oFwpVnkdP+kkD
	 P+VRWVQkCvZ3NJ+LVKd3bmwzE6D9qVno+QacBSFm/T0qZw7oUr4XK70sq25+M+f+RRKDQ
	 eodihfC9bVzJAfAoDNaVkmcWaab8JK8bbFaQJYEPwwrAj+X7IqA9nftfROxGj9cqyiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GUkVy8xn;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A544D606A334
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:37:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A544D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=GUkVy8xn
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8255327a28fso407709a34.0
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796967479; x=1797572279; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=82PRIdwDOiBH6dw+6ZHcH6HKACoioBpsvhDa3M5FO50=;
        b=GUkVy8xnLUT27CEoGq6ECWHkkk4RCH6u5euFVwRI6BoGQOZdod4nqEwNnm1RF9yAfq
         4Wope/QhqsgJnyymCpdeQHUR6UYzumRPGdzGznY15Ty2ZDlUYCsCkw3MzvnsKW04t1DO
         GPmk6ESxLbHDu22KsQD2FsYXCEX9nNpIUgsUmmFOIxaQgTPnw1RJHKMnE5D6kR+pTIyh
         2zBbHBsmb9ye7dqxWRaq9hBN5NFp0hYgw5voYUqqOBhI5zoF4N2NtEsrk9xRolw8yQgl
         jyK+561UQspcdx01xMRz3K8fO4Vc1noVjpOnKunbcD9hvDqomUqGrwBdL4sgPyu25wEF
         GzlQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796967479; x=1797572279;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=82PRIdwDOiBH6dw+6ZHcH6HKACoioBpsvhDa3M5FO50=;
        b=jeXcPH2httJDbxJj51s6vUS4WAJ8HumbnXyzrcokDET/5M8L8N3cMFN2XmYr7SgGn0
         3bBVAtElpXwCvJFqKMoYO0kLsArjvN22ToJqSxpAD+WXKIDKcch4TTe69WTfcdO7Fn2R
         4wknSkwYuXwUgkBr1bHNuXzFxnl6nDclSxCX4T9CLb5s6afPA9lmBrl0BMkrpYFQTrSf
         N2gRBPmHDnYp+QEbY6K5kbBMDMArZ5Y/C6arciMGH5b1kAfGP2maL8DQlo6SrDrtIKpC
         HIzgRtUlYfoLmqvYxbBXl/ekYIDVOuKxIbDXUdDO4IORemRCJckQn6t6zurSjIDeDu1N
         WpkQ==
X-Forwarded-Encrypted: i=1; AL+hErHgD5Er5iNcdRSBQHiZJCc0RnLInmKVYWEMk0ndNZyQkUmmh6NiOdAJkAqlstOlZNurarEtOrkHrrVK/+c=@vger.kernel.org
X-Gm-Message-State: APuU4Z/GbSUx7oO8CMMa43VnhSinzm9jz+IiFc4ckd2b9C45U68ulVD2
	Au/aeAr+VB/pIaRsZEVS8mYUIWMPd3hmq+HOq3eVgqtjmbB/pMeR1HJNuqFqA48r7VruPHHEMlp
	qYdxXF32Qlw==
X-Received: from otmm8-n2.prod.google.com ([2002:a05:6830:60c8:20b0:863:ee9a:4882])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6830:4424:b0:834:b015:ae9e
 with SMTP id 46e09a7af769-8645bf4b81cmr1813227a34.12.1796967474237; Thu, 10
 Dec 2026 21:37:54 -0800 (PST)
Date: Thu, 10 Dec 2026 21:37:29 -0800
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
Message-ID: <20261211053731.819146-1-irogers@google.com>
Subject: [PATCH v2 0/2] scsi: qla2xxx: Fix format-string and stack overflow
 bugs in qla2xxx_print_sfp_info()
From: Ian Rogers <irogers@google.com>
To: Nilesh Javali <njavali@marvell.com>, GR-QLogic-Storage-Upstream@marvell.com, 
	"James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
	"Martin K. Petersen" <mkp@kernel.org>
Cc: linux-scsi@vger.kernel.org, linux-kernel@vger.kernel.org, 
	llvm@lists.linux.dev, Elkin Cruz <elkin@google.com>, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

v1 fixed the -Wformat-security bug where qla2xxx_print_sfp_info() passed
SFF-8472 transceiver EEPROM strings directly as snprintf() format strings.
Sashiko AI review on v1 [1] flagged a pre-existing stack buffer overflow
immediately below in the same function's PRINT_FIELD() media block
(leading to changes-requested in linux-scsi patchwork).

v2 expands this into a 2-patch series addressing both issues in
qla2xxx_print_sfp_info():

1. Format a0->vendor_name and a0->vendor_pn directly with "%.*s" in
   ql_dbg() (unchanged code from v1).
2. Fix the PRINT_FIELD() stack buffer overflow and truncation by
   enlarging str to char str[128] and switching PRINT_FIELD() from
   strcat() + snprintf() + manual leftover/ptr tracking to bounded
   scnprintf().

Both patches were verified before and after in QEMU (CONFIG_KASAN=y,
CONFIG_KASAN_STACK=y, CONFIG_FORTIFY_SOURCE=y,
CONFIG_STACKPROTECTOR_STRONG=y) using a local KUnit harness invoking
qla2xxx_print_sfp_info() on synthetic SFF-8472 EEPROM buffers (reproducing
both the "%08x%08x" format-string expansion and the FORTIFY_SOURCE
__fortify_panic() in strcat() before the fixes, and confirming clean
output with zero sanitizer/WARN splats after). Neither patch was tested on
QLogic Fibre Channel hardware.

Changes since v1:
  - Add patch 2/2 fixing the PRINT_FIELD() stack buffer overflow in the
    SFP Media block (84 bytes > 64) and truncation in the SFP FC Link Tech
    block (77 bytes > 64) flagged by Sashiko AI review [1].
  - Add before/after QEMU KUnit harness verification details for both
    patches.

v1: https://lore.kernel.org/r/20261119170511.1515433-1-irogers@google.com
[1] https://lore.kernel.org/r/sashiko-outbox-223648@kernel.org

Ian Rogers (2):
  scsi: qla2xxx: Format SFP EEPROM vendor strings with %.*s
  scsi: qla2xxx: Fix stack buffer overflow in qla2xxx_print_sfp_info()

 drivers/scsi/qla2xxx/qla_init.c | 53 ++++++++++++---------------------
 1 file changed, 19 insertions(+), 34 deletions(-)

-- 
2.56.1.987.g2ec0ab4260-goog

