Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.200
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079262;
	b=fpC71ombn3sP2MiUgE/+bD+sVQrHVKpqnOOB6javhGwhAHn0bKwV+MSAq9d0B+WECoAN
	 7Ss/mCxi33RM0FSaqh4SHLGzZRbEuteuCs6OnZ47S+mDlw/CAevbL89GZO6rYl6NclZoy
	 scG1bPYpQwFKZWkJ/3J904CyO7ip5lIU2+DTJ9ZGuWle6l4EOCwprYOKQGxuDKcfQBc17
	 Ir7+H0gaMFmAHtvvl44CHafFLNmytRqtbENXbACPWxYgq1WT8O13ZxT/iqEfu+IKRrIhO
	 UT6UxQ7xHQOnlT9a96h5Q52FDaM4FI1eSkEGXLciPFUby2fQJU2jCGPEgYtirNUK7RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079262;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=ooQPWoKhbJCn1xD+KMhFGFYVwMGRhMdPi2Fe5RC3xHk=;
	b=dOrBr+vCD77pqD6DZrv4GBZbYRo3p/e/YWQCzk6Evt7ZnWEdiy7VEM2beBtEbcSqJwwx
	 bP1PO7qkSvGlOf1TXzqW0G7Q3gy4wAlsZau6SExjCtFZ3+68sJ4L+HezyAhuTFeWDnRW5
	 O9JtPCSkKra1/dF1pHWF8KTGZT0259tauSK8nHEMPG+bWuaNAiFzrsjCUnWDN+8zn9BLo
	 VVKtwWCUqyiwwFTegNW9yWNiyMOEzPM6spHvEprRPDn9x+HB0HQjAqQIzeWra/FWPchmK
	 qfYctwzqF0YeqlH3NvVkS/8y2o3vgDds7Q6Szv9u1+ALHNUgCBB07GfRXkU7DD3e8Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q8PGWhnC;
	arc=none smtp.remote-ip=74.125.82.200
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5C3606A682
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A5C3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Q8PGWhnC
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-384c78aa0dbso13535784eec.0
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:54:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796079261; x=1796684061; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ooQPWoKhbJCn1xD+KMhFGFYVwMGRhMdPi2Fe5RC3xHk=;
        b=Q8PGWhnCRBwx5GdwBzX1D6vm8RlKGn5C6D2GChlns6tOdNQo97OHt7rtfhjyiFt/uR
         i4vs1Yl/JdYtMfaBuOn7jOMrMIixgiZ2Si2bqkbQHgQD2cvnVliG+x2eGnCsvi1+p0TX
         Lx8F2hEyPTf4pz2O11i23KDskwtT2NthWatOOWpYP8XdITYPiT5RqYsNrEmHQapp5+YK
         7WOmc9lnqZetqmLZLVdVvgKRIMvJAjePGG/8YxBCekWqB2awLc9z/KxWuaGTiv5QQV9D
         +fkxEZblB+lT95DYQAN/As4tfqqJjfo9poCimb7l1gnkcsjFSEPmr80SzJArDd5yl/Ka
         r32Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079261; x=1796684061;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ooQPWoKhbJCn1xD+KMhFGFYVwMGRhMdPi2Fe5RC3xHk=;
        b=oZrH+USZO9VYPNid9TMdejy0cp0RnZ2OUtjAHi+/4XcBKke0wTy+cYhMQ6fR73fyR8
         QjsmA4QLsS+BTkGWe9iaKTX4q3HBx+OGqkwPMXi3vUUoEaw78ZJ61Kkw7ELvDoNI708j
         ud8nuNO2lXgRasXDWhnXIt4i0MLyq/4o2q0pcEkbxQxe6hTSllzVgqGNXDsYYMu8v+yw
         gv2keu+ChlV7YmHPov0Cwoh4HtypegPacB2KtsQxX5fqSneJ90KSeMnuUDoGDCjw4VN2
         bkQW+5j2/WM+P1fJ5snUImDPMxE6b2DUCAxM2RdK20qE8R+oIgInp3UDUjQ9dRIIo05e
         j4Lw==
X-Forwarded-Encrypted: i=1; AL+hErHbYzyZrxP/MH+/Xhj3JtEZxO/3UgRSnKkwQkEUDBx29Dbo+cSg7esQV5/PdMFK3vCEMvS11Rsk2/SX32k=@vger.kernel.org
X-Gm-Message-State: APuU4Z9HXDsJ5SDUO0ClGkfoItU9MW3Nf61i9gNenNOqJjV4ZWSVqBgF
	iPxNBlspTWV++yx+bpKKn/+VeO4EXXOSAcEaxwFsKtzk5S/H/6t4cmGKQ+/eEcGc43EyHUWLT2z
	KQoSFqKhqwA==
X-Received: from dydd28.prod.google.com ([2002:a05:693c:61dc:b0:380:d132:ca9a])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:7300:f14e:b0:386:d917:8d8a
 with SMTP id 5a478bee46e88-386d91794ecmr15639567eec.27.1796079261083; Mon, 30
 Nov 2026 14:54:21 -0800 (PST)
Date: Mon, 30 Nov 2026 14:54:07 -0800
In-Reply-To: <20261130225410.98349-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261130225410.98349-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.839.g22a8290db9-goog
Message-ID: <20261130225410.98349-4-irogers@google.com>
Subject: [PATCH 3/5] watchdog: ebc-c384_wdt: Set .owner = THIS_MODULE in watchdog_ops
From: Ian Rogers <irogers@google.com>
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>
Cc: Nathan Chancellor <nathan@kernel.org>, linux-watchdog@vger.kernel.org, llvm@lists.linux.dev, 
	linux-kernel@vger.kernel.org, Ian Rogers <irogers@google.com>, 
	William Breathitt Gray <vilhelm.gray@gmail.com>
Content-Type: text/plain; charset="UTF-8"

watchdog_open() calls try_module_get(wdd->ops->owner) to prevent the
watchdog driver module from being unloaded while /dev/watchdog is open,
and watchdog_release() calls module_put(wdd->ops->owner). Because
try_module_get(NULL) succeeds without incrementing any module reference
count, omitting .owner = THIS_MODULE allows the module to be unloaded
while the watchdog character device is open.

Set .owner = THIS_MODULE in ebc_c384_wdt_ops, found with Clang's
require_explicit_initialization attribute.

Fixes: c36a483d8007 ("watchdog: Add watchdog timer support for the WinSystems EBC-C384")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 drivers/watchdog/ebc-c384_wdt.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/watchdog/ebc-c384_wdt.c b/drivers/watchdog/ebc-c384_wdt.c
index c80a28b09de0..e931f43bcc3f 100644
--- a/drivers/watchdog/ebc-c384_wdt.c
+++ b/drivers/watchdog/ebc-c384_wdt.c
@@ -78,6 +78,7 @@ static int ebc_c384_wdt_set_timeout(struct watchdog_device *wdev, unsigned t)
 }
 
 static const struct watchdog_ops ebc_c384_wdt_ops = {
+	.owner = THIS_MODULE,
 	.start = ebc_c384_wdt_start,
 	.stop = ebc_c384_wdt_stop,
 	.set_timeout = ebc_c384_wdt_set_timeout
-- 
2.56.1.839.g22a8290db9-goog

