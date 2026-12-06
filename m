Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796600393;
	b=3Fk0yPMhIUxi/1RsSLyp0xGGtDwDqEAAm6lrNixkpq1WcWUWH0WGnwTSMcnYhRhQDGqS
	 Mj4p0cWKu3M89VpS4UPJB1tauONCeYBq7K6u7g9sXZwDsfa54usSw2xqXVEqT97MFq66k
	 2/EnzWC8RBH3ATtvKrb/5ZAfPzqBLbQ7oEb34V3NncULR+Pwaduni3TzqhxJKNBUuEmH7
	 cmt+dTNJA/FGfNk/6EvRYeCp1FIWxMLHbo1w0VeRmI3HmaB7A+U98Az/14y28IQuulvya
	 6yFGw0hz+CXmbaBiPr/Dsk/ut6DX8q+qEaNs2kcMdd+BDYCKIJKjrXhFGE8htndSUVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796600393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vhkFSXBg3GgpQvepNDJMBuRf8NhXV0xRBkRjdJ1kVu0=;
	b=Fse4OH9zYPvOH/zlAWmtbDT7uq+ASm4v8cc1RPgNl83PFuwKMH/8aMVmcZvcEGcSH9T6
	 XxVidqIBMVCNJCEPE4E4CF0yMyEpkF6hPLLKf1pPPn8wTZv4KCvxYarIKK2NtAdc5aoiQ
	 AsEsqw9woLehi8SueClSpkVPB92LauA8nQSz/dJ5mw37abc7FQ+YUprrqdbPrDlruKgr7
	 bbmuQ7iDnDtUe5SpPPJLLIYI+kBYYbBox+bVOYhXwKf7CsvtvPNbIYZV9DNHG+xncW0kv
	 aGRSd1znO2BNHa6lp888Uh8b0b6E4+jOWk03JdZ8siMfHedBz4bIbDoxLXvNMCL3+vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linbit.com;
	spf=pass smtp.mailfrom=linbit.com;
	dkim=pass header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b="zmCE/3yK";
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A44EB606A338
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 23:39:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A44EB606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linbit.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linbit.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linbit.com header.i=@linbit.com header.a=rsa-sha256 header.s=google header.b=zmCE/3yK
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-48dee593f18so2950147f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 15:39:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linbit.com; s=google; t=1796600391; x=1797205191; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vhkFSXBg3GgpQvepNDJMBuRf8NhXV0xRBkRjdJ1kVu0=;
        b=zmCE/3yK5s29ldN5T0DXxc0T+kE+3oaE3JShaYDy5+tuEXLP7RDNfhCITgF4JscD6v
         aMZkHaw/mg7X7aWEICoOTniOWukReeTU1vz+oR9p6fsDTmAuNvx6nsUxRdSp5IUXyQyW
         Ysx8v8qmDVhqAUpRLhBM5oEn/pud1dd6OuKmrdwYpelj6LXhfGlwFUBlAGicN6Ixfp64
         5smizptDPFIuh7T4tni/+DJN5C5332jyTULXzCQVQ0+TaTfaXbpx76Y+TRGHf3ldkhHE
         f9pONfokv/oLjUf0uPnm4kPxmKRJbs9WXE+GEh1uA3nth+zYLCIkIyYFcl6CobxPCWrM
         99Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796600391; x=1797205191;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vhkFSXBg3GgpQvepNDJMBuRf8NhXV0xRBkRjdJ1kVu0=;
        b=Kj6d3RzSOMekeXMHH/6IjEdoVrPcfW8DQde5AOknDKsaNntbIkDlqzLz1xF3EKv1s3
         Qq+UGew4C/IXJRjsV+NQh3GkNN3PmHO7vrW2pPHv/yiADcj1XmakplK2/Dcut5AuKLOe
         a5/uNwT5yuxa/uejextJJ/nlcixuP0BNEJ7ABGz+2GPhPaXYsFyTcxxVqCEbsoBEOCnK
         tEySMNDh1pyEhMANK3PTCjib1uV6iHBk0ytYjXN12ZUpNLNy9FPyVoTcMOAjZlCwBWkB
         LOwJ2W28pvPTI+xwmiHL8D/wXPxgFjgPZnCNCFt9iNM8hEFLe+pojKjJHvj+crlJfMQF
         ek5w==
X-Forwarded-Encrypted: i=1; AL+hErEHmmpqOd2mQn6wm5C/JHRCjw38rkdEY6MSZ7TdZsooW4diblDCnwwGZFL7TLloMNQOV0xINkUyjZPARFw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mphDB2UqWnqVPGSNaiaipW8jbNMKVrQkr9niUfGd+HmELoByO
	aL/cByr9UZ4BtQpHlWob0ATJ0GeksjFidtwKfbSr87mZuaBZBI0EE+ETCyVKsTmHgpo=
X-Gm-Gg: AZFdTZc6UnRic5m8ZF6anbw9i00OU35IN7Mc26v/VgBwV0iuaZfdja36x7KqOh7i91g
	eGVNPQ277xwGJWm1eNOPzRqP+C/2Glc/6HRKYra1VpU+jnUdnilb7+UsHcKgHt2O/AX9DsFg9Zn
	v2KLFvMzxEOjG7pMojE8SqI2dG+BjVjuxJ7ab0F+iDDSwU6nYuFBxHDE7oYMGyKVZi4zVu8QubB
	n4cN3Bjexqg2x+DC/bKzniXKlJacQtf1fFeIa/Dn1xjQLJAlKb0KUoJEk+zJrr4tmJTz7sENpWW
	Rb9aWKA8eY+nWjmShSsIMyzi3X/heADBtBg9PDtj5uLjC69bF91/7FyHNcAEQbIo0FlAo4lryMi
	O0KaJTTuTgEWZ4/dKo5jU/qtYv+iJcKYS0NJKLWHphocHhp8szCqMQlBgs57fM2S7sc3Bl4DVRp
	arZnzh7+0vZbUMl1QtAhJyYcbk8ps5ktst5HMTTyWDfnl/n9xZ5peWZQTd3Bp9rDmP6lvSfNiM9
	Jjhd0/SSldI6rBytqZkc4LtTCRUeU54T9JyCltYUQJ/jDL269S8zgwXsRsaUl7me07j/sXAvhfk
	ZgLADa5QomzWE7DjQWwqSsuB2sqT4bdrKUuvmmZR7UvPgcReBgh4PwYwFma42HdJ3nw705bNOA=
	=
X-Received: by 2002:a05:600c:1384:b0:4a3:5d64:df91 with SMTP id 5b1f17b1804b1-4bbeb8b930emr186785705e9.18.1796600391044;
        Sun, 06 Dec 2026 15:39:51 -0800 (PST)
Received: from linbit.com (h082218129081.host.wavenet.at. [82.218.129.81])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d174d08a6fsm20390804f8f.56.2026.12.06.15.39.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 15:39:49 -0800 (PST)
From: =?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
To: Jens Axboe <axboe@kernel.dk>
Cc: drbd-dev@lists.linux.dev,
	linux-block@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Philipp Reisner <philipp.reisner@linbit.com>,
	Lars Ellenberg <lars.ellenberg@linbit.com>,
	=?UTF-8?q?Christoph=20B=C3=B6hmwalder?= <christoph.boehmwalder@linbit.com>
Subject: [PATCH v5 01/21] drbd: mark as BROKEN during DRBD 9 rework
Date: Mon,  7 Dec 2026 00:39:21 +0100
Message-ID: <20261206233942.344522-2-christoph.boehmwalder@linbit.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
References: <20261206233942.344522-1-christoph.boehmwalder@linbit.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mark DRBD as BROKEN while the driver is being reworked for DRBD 9
multi-peer support. The following commits restructure the driver
extensively, and intermediate states do not compile. DRBD will be
re-enabled once the rework is complete.

Signed-off-by: Christoph Böhmwalder <christoph.boehmwalder@linbit.com>
---
 drivers/block/drbd/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/block/drbd/Kconfig b/drivers/block/drbd/Kconfig
index 495a72da04c6..b907b07468bb 100644
--- a/drivers/block/drbd/Kconfig
+++ b/drivers/block/drbd/Kconfig
@@ -8,6 +8,7 @@ comment "DRBD disabled because PROC_FS or INET not selected"
 
 config BLK_DEV_DRBD
 	tristate "DRBD Distributed Replicated Block Device support"
+	depends on BROKEN
 	depends on PROC_FS && INET
 	select LRU_CACHE
 	select CRC32
-- 
2.56.0

