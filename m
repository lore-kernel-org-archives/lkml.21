Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675410;
	b=rlDAB2S4KS8aVqMeY8ebvLmK8E3EA5xWHs//my5y3upd1SLJeX9pH4GZOuUCEe4lnCY/
	 LgYmFIWpccG9j110pSLSZaWEJ4fSCZ2GMlLpPzyPSWuSB93S1NrezRyZYbOum1g6qUuhW
	 nIbQdkV+/aR526i6szLk97zgTANkS8q4GXfdiS9+8R8ybgyA+KOPh6lK7opcwAKFGRsnl
	 EkI7cPOoejKlK8Aa6NcBLMUWaqzfdE5fNkBshuk3kQga4yxqduoBwhrlw5HFnt5fQxgiW
	 xQDgBm55np7B9xXgOhwf4NVAEFt9ET0y+rBH/8ZEnPLObt0tw+VUmFQMnFNepQu7WEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675410;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=YP0Ns/5HGKUuAU78EhscOPeqdDpp7mByRBmnNnVTbcA=;
	b=fg3eRSAuzTZw4IiG0MqqiITlVQ3d4+pfog0IPEfqeALhpudZmNFJThpmieTD0U/Y00Ml
	 TtBb7Jd2Tkzx3L+yKLgqAOR4lR/ZMsTkJYrexfG8vre7wI+r9clfcQ9beHA3MJesLO8pl
	 KSm2FWRdahDcDvm/7MwNRqU6/isAt8/Gr7L9IP/5KpjB7rgpVo+5xsreijSHy61ErAmnD
	 HNTmoQbei4REuvg+d5vZVQyCEhu8AxLkP2GTSgj7ITxYLfThExGGYgprbz7GCddGLYpVO
	 eOCpIfoVp8eiFIA5NmthgOqFHWbYyXAZq/YGeWsJj/9o0RSX8Bf/XOuW00QZAKfy06w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P3hCUGTv;
	arc=none smtp.remote-ip=74.125.82.197
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F257606A682
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 20:30:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2F257606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=P3hCUGTv
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so7491242eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 12:30:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796675409; x=1797280209; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=YP0Ns/5HGKUuAU78EhscOPeqdDpp7mByRBmnNnVTbcA=;
        b=P3hCUGTviVELpLbKs/P7w5smCOWeADmdspryd763550PGYWt9PWpwQruK87cE+9s2+
         EN+9aOruHLY9CmPYDkgSKwSpzVg/IvB0sRHqQOQ0tcFNKl9iUbOqy1yx+n8/y3m4npyW
         4l6LV+odpBxklPPqzjmNyZPff+YcKbAwz5+urKcCls+MvGz090dRFD3p3IqMX9TnHWOz
         gtjrTeHQrVsA/FCKrm31Ia4//EaF3XTEcPKiNKqG1SVmBgGOJ5qyN9SGWKKtJJgx4BVC
         cT35G1cnxWhqeVYundkrqEj4aaBkVvkSvweY6K/75DXOHV1jGiKJNWdVwlehz7zNtxDt
         wAsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675409; x=1797280209;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YP0Ns/5HGKUuAU78EhscOPeqdDpp7mByRBmnNnVTbcA=;
        b=ZWXT9aK3WmA2LXwDKBOzGiiA5XLVQK/mrwefifksvQk0DHD/Mbl0x6AZSEnA8HCq+F
         nRxTTkAHn0rPQ9ADTsGafZ2RBkdujnXhS5AU/e6VGQcD907aIIRRVBwBedWAbIY0cslR
         oMM3dicGIiHB0DWDdVTPSKgDHL/BaglRDe5Zfc4M2ORULV7fzpFhoVX7IZZoYg4xGx+I
         KYqgmKt5cTaynMwmKtZxMFh74GOiPuKmcCGOq53QjO8cI2f2Uy6LVTQ4PjUTFGQv0axY
         VBNsIGM34cWQ+WItHuSYMoRdXUiMHB5zLYOugRVV2msdX+YqNHvFjVs7ZqQOPVJ9mX8C
         Xn7A==
X-Forwarded-Encrypted: i=1; AL+hErGMdeQ4aAIwia1/V6+GqkKSymQLma4yPLTaUAgk/RXI41BW2/rOGTnE/dCDRsOkpQe5d2zRE6YDkgiqLys=@vger.kernel.org
X-Gm-Message-State: APuU4Z+5DHsZmj+p2bIIjtYMo+QKP+Pte9ba8J2vP3M4irMjkx93aX31
	onmK44BZol2OCEU86Lge29r+XhxTqyV6c8Q4iNNPatY9ZwPXunQaX/6u69bUEgmnTzxfonexdQ5
	k8FXcDAjmrQ==
X-Received: from dybnl5.prod.google.com ([2002:a05:7300:cf85:b0:386:c57e:ee36])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:8a:b0:386:c724:cc68
 with SMTP id 5a478bee46e88-38751fc4e22mr12216207eec.2.1796675408550; Mon, 07
 Dec 2026 12:30:08 -0800 (PST)
Date: Mon,  7 Dec 2026 12:30:02 -0800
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
Message-ID: <20261207203004.1294373-1-irogers@google.com>
Subject: [PATCH v2 0/2] auxdisplay: Set missing .owner = THIS_MODULE in
 miscdevice fops
From: Ian Rogers <irogers@google.com>
To: Andy Shevchenko <andy@kernel.org>, Willy Tarreau <willy@haproxy.com>, 
	Ksenija Stanojevic <ksenija.stanojevic@gmail.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

Set missing .owner = THIS_MODULE in the miscdevice file_operations for
panel (/dev/keypad) and charlcd (/dev/lcd) so both modules stay pinned
while open.

Found while auditing .owner fields for the __must_init effort queued in
driver-core-next for v7.5-rc1 [1]. An AI coding assistant helped audit
call sites and Fixes commits; build-tested as modules with LLVM=1
(x86_64 allmodconfig) and checkpatch --strict, not runtime-tested on
hardware.

Changes in v2:
- Rebased directly onto clean v7.4-rc5 to drop spurious
  prerequisite-patch-id entries (no external dependencies; thanks Andy).
- Tightened commit messages and removed redundant per-patch notes.
- Link to v1: https://lore.kernel.org/r/20261206172044.3906249-1-irogers@google.com

[1] https://lpc.events/event/20/contributions/2392/

Ian Rogers (2):
  auxdisplay: panel: Set .owner = THIS_MODULE in keypad_fops
  auxdisplay: charlcd: Set .owner = THIS_MODULE in charlcd_fops

 drivers/auxdisplay/charlcd.c | 1 +
 drivers/auxdisplay/panel.c   | 1 +
 2 files changed, 2 insertions(+)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.987.g2ec0ab4260-goog

