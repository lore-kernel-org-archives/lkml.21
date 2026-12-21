Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797822509;
	b=mJkGOqKSkC2ePIrRCPqdUDOFlgcm5oClfHz57O8RbpSvJ4e5wmwSHvqzG6DbAVgaIsx9
	 ATSVk8E+LZo+pg8ka3J1xBo+y9XLrjZZGdfJL5y7WGgMAKjDhcFYJrTrYRCkC8bXTZPEF
	 jzzGtATd94bFqmZDhb6Yi3LiKiYCU09At520hQ0H7cKhgi7OfTC2t89C/OS2AILP6mKC/
	 XG2Sb4q1ffa+4gpe2w84zSxowROS47JW3L/6EszNVd/qZq6NlJ3XqZgV00c3rxXzmWuLU
	 DrnIzllRZ3OHaijBVvr9vEmRXOEUp4xuSQamctJgV9R8pQDFU2zoZxqj/88NTNWUiyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797822509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cntbbmF9YQSEkeVQ4EgWVBHxbLDVI6o5NHhWC0VF5U8=;
	b=ykk991PMauLCA6e51trDrsV7dQQk0qJE5oBpmf3utUAT/3YEEsjIsVW9IoJ0+m6hYaWX
	 c/y1F7ytX7tJr9w3/AXWckAgyM8x+jehUY5uaVNY2QSrIsY9n4GheEQTQzZb6PXYbmHUi
	 diokhe9B7x2S8hMA7DwxT1EWkBuNB77DgaHDk7pkyGS7VDi0LNPyQrxCezD2egC0k6PV5
	 UDlFw4LOY4OXPNhD6R77vcevGycH/c5x9im4oYcPdCkJ0FWUQuIuAeEF6DV8YE4T/q2LQ
	 4P7UMULV1zvdqJe5JoGK0FfLdJ+pRUYqdg0iLlQAwo9PA/z8RJY7PDrWgkOWNWmKgjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0u5nvZy;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33B54606A692
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 03:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33B54606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=U0u5nvZy
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b903d98bf6so3069927b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 19:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797822508; x=1798427308; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=cntbbmF9YQSEkeVQ4EgWVBHxbLDVI6o5NHhWC0VF5U8=;
        b=U0u5nvZyqifGneJFm56m3Abwbk6K4w/y5wdYzuazAs3Fc2QbFTNVoRH67WkZpHRrHo
         sXLjIYROeC/xnDegwNsy4Fuh7ei9sbSBOPiASvZsWDJkgKp900M3pVwCdaJKSqAC6nL2
         Fnynsuu9QyqEET5F6d4am1Z1H79g1Yx/M/J4chH/wqE/ECoownRGo4ux5N489pbnI21J
         Y1awtmf9JVikz7o0mZFuWPs5W76WVFUXu7QsG7c3ZaIQaiV34nubVktRwdQmBfxt1BLX
         hKNMCBEPTi1A+AWurKg4bx5c4QSlNs1EIuhlShfzDpfGVKYkONcwf1Qoq0TOZ+PBDkc2
         +O/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797822508; x=1798427308;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cntbbmF9YQSEkeVQ4EgWVBHxbLDVI6o5NHhWC0VF5U8=;
        b=jXggG6or7i4MOdjIFZGdXfm3/BQ0b8RmmMqDaX2MRFLB6+jT7o4B7SUMzY5PWBnIEv
         OfZOAMC1PgpjeyWElf2T7kwIBeJZD2qYUHy0R45RHLmV19ELYSh1q9n8CxJ/aeqH2TZE
         uNzBLZGI0m8l/x0kpjmU5R6uWs0vnYxKRXaT+JMl9B33o/I6KGJ3ZR2L7Wq6YZlIWalM
         y7oekv4r+k9L0utCK9AUgFRP4yG3vsI11qMamWUonUQl2paSqnx0JFBOlpbgMOcgh0i/
         lxl60sn45dyFSSU9zMOjnEsvIKblOKcGHXP0FrPnDCvHlODgKXVNKKMXSg7BM6LkBDXL
         ecAg==
X-Forwarded-Encrypted: i=1; AL+hErE2+TXKlSWVldaMYIfoW4Gjb9DyBDKHQ8tfelwpIa2a7K/PeybhzztiuYjMd4LB1HDXpkvrSh1q48K7RsI=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5agdyS2cTNLP5kZuUrbc9ghfwCk6+lbSF88cYixk/ZhsIb8XQ
	xXQ2WdaedKTJ7p9ETkHs+5X+NEFv1+pNSyfwC4bN3PpqlhM93cTRw3yd
X-Gm-Gg: AZFdTZfWMfs54btGZ+BmrWWa9q6Y28nb5ht4hkLuGLmYI+askF7pU7JpEJUiDJU2LBH
	+4VAxVRpjHYdgEg8yXh2tJ8rkHv1sshambLpcf94n1gWhf13BsNHrxoGj6bW118/Psv7Ae/35Qi
	x9a7+dNNgBorYiIHEj9wxBWJ0a18CKOl+2b7Pw54uuoMqVymmxRaqvn41J6LWDljy/Favt1EFIl
	lJzBvLb4ICLhxyPFXiHsHKrjtXztynODfs9SIcF8ywLuiLxK8aRCKCXMv3w2neABEdE1TQ3+SEZ
	2wDB+BUBxuEdPjMPwaf8tcDIoek95oF1pFbeVkGWxo8U9pBGoEGAuw8hkHmJHdeb3LT6vS26Fpp
	vgR5xJUsI3pIEZWV40FABK+xSUo/NE+U5GAJWP8ArSGjIMZoLyfrXko+kbrHDznLQn0i4mfhHxF
	Um9OtyfBB2ddAT+lkg0qmqcYwya7/fePhVEFPQqYIB1Q3GuTKo/BVNjWSYMdvoyaH9IGJhwVWQY
	StHzzMXDcu56avtNdGxdeGa6nD1kJ63Am5+smLzcjL516GFhmTO75aJW36NkH51m4WGByGiBw/k
	BGoKru9i3eXl5Fd1QHdnA42IE6Kn0YKzBpSg+dOEhfsoanLjL4E75ejioDSqxkhKs+TBR0e7RWG
	gkMnF2WGSK5mCmpgSftVHalOE4uE=
X-Received: by 2002:a05:690c:4005:b0:8b8:ff13:dd with SMTP id 00721157ae682-8b8ff13045fmr4271237b3.75.1797822508223;
        Sun, 20 Dec 2026 19:08:28 -0800 (PST)
Received: from mm-saas.. ([162.142.111.32])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2e5c522sm28532297b3.14.2026.12.20.19.08.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 19:08:27 -0800 (PST)
From: James Widner <jameswidner2@gmail.com>
To: Giovanni Cabiddu <giovanni.cabiddu@intel.com>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S . Miller" <davem@davemloft.net>
Cc: qat-linux@intel.com,
	linux-crypto@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Michael Bommarito <michael.bommarito@gmail.com>,
	Xin Zeng <xin.zeng@intel.com>
Subject: [PATCH 0/5] crypto: qat - fixes for the live migration import parser
Date: Mon, 21 Dec 2026 03:08:21 +0000
Message-ID: <20261221030826.2625330-1-jameswidner2@gmail.com>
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

adf_mstate_mgr_init_from_remote() and the GEN4 VF loaders trust sizes in
the remote live migration state in five places. The state is written to
the VFIO migration file descriptor of the destination VF by the process
that holds the VF's VFIO device (root, or a VMM given the device). Its
content comes from the source host, and nothing in the format shows that
a QAT driver produced it.

Patch 1 needs no debug option: a short "mregs" section makes
adf_bank_state_restore() read past the section, and past the state
buffer if the section is last, and write the values to the ring CSRs of
the bank. Patches 2 and 3 check the preamble size and length. Patch 4
stops a debug hex dump at the preamble and relies on patch 2. Patch 5
keeps a setup that failed the compatibility check from counting as
accepted. I did not find an out-of-bounds write on the import side.

The series applies to cryptodev-2.6 master (b4ad2021a7c1) as it is, and
also on top of Michael Bommarito's "crypto: qat - validate migration
section header is in bounds" [1], which bounds the section headers in
adf_mstate_sect_validate(). It does not depend on [1] and does not
replace it; [1] is not merged and the patch tracker shows it as
deferred. Reads past the buffer remain that this series does not fix:
the one [1] fixes; a debug message in adf_mstate_sect_validate() that
prints a section name from past the buffer, whose fix changes the
function [1] changes and is held back; and adf_mstate_sect_lookup(),
which reads past the buffer when a section size changes after
validation (seen only in a test that changes the size itself). The
debug-message fix and more KUnit cases can follow on top of [1], or
reworked to stand alone; please say which you prefer.

Testing performed:

  - KUnit under KASAN in a QEMU x86_64 guest, on cryptodev-2.6 master
    (b4ad2021a7c1) without and with the five patches, nothing else
    applied;
  - with and without dynamic debug for adf_mstate_mgr.c;
  - each of the five cases fails before and passes after with no KASAN
    report (patch 4's only with dynamic debug); valid streams load on
    both; three cases for the reads above fail on both;
  - W=1 build of both touched objects at every commit, no warnings;
  - not run on QAT hardware or through the VFIO ioctl and write() path.

The test code (the KUnit suite from the second patch of [1], more cases
and a local harness) and the logs are available on request.

These findings were researched and validated with substantial assistance
from LLM-based tools, including Codex Daybreak, DeepSeek 4.1 Heretic,
Claude Mythos 5.2 and Claude Opus 5.5. I have reviewed the series and
take responsibility for it.

[1] https://lore.kernel.org/r/20260614130619.2519534-1-michael.bommarito@gmail.com

James Widner (5):
  crypto: qat - check the size of the ring bank state on import
  crypto: qat - reject a migration state too short for a preamble
  crypto: qat - reject a migration preamble length below the header size
  crypto: qat - do not dump past the migration preamble
  crypto: qat - record the remote setup size only after it is validated

 drivers/crypto/intel/qat/qat_common/adf_gen4_vf_mig.c | 11 +++++++++--
 drivers/crypto/intel/qat/qat_common/adf_mstate_mgr.c  |  9 ++++++++-
 2 files changed, 17 insertions(+), 3 deletions(-)


base-commit: b4ad2021a7c1b66188b13649a5b6c10c13dd6f56
-- 
2.43.0

