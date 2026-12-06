Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796541045;
	b=p2R9BY1uJ4wXn8KLrDhg+3+TNQCdEWfAo4/4UtAjhxTCHdMpRt/U/2007PA/ttAIO+G/
	 N7HoAUBDpGP5JyuY1zF9Zv1V/3ymIS0dCtbbqZrGW1S55uGhVOdDH1Pq+c4IBwkv9H4ds
	 vMCX1xiYjAWTZi2+XPARS/DID4RTiDlOmtzY7NYj+/WnC4bdwMMsNH7xjxTf912ALC9Tq
	 MlK5WgeWKVMZccm67UO88w/bLYv44ptFtuGuFicvEqd2aNyhE/UIhhd5k9fkn0GiaR7f5
	 OdQGKR6ZHFLmM/W+JA03L2DWVXrbY8QXJydOTzdq0/BPMkQ2dE5/euuVwg1HMsk+gHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796541045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=2OtG94WdeDk+QVG8R0PRUnBAbqdZyMD0luhzLmYfpOE=;
	b=HTj3dhDdhMmJh1iQUz8aCQQP96h5wF10wugw94pqO3GZ6hGoh/E9/Ih+ipSfGA45HGLc
	 cvmlsCE56fclSGfRtIvcC8VSSBO4F5xb6wCsEQ6T1S4qTb6Eao9jbj5VKnr5+osVW/TFY
	 6BIRQSBXRpqEjkfPOCa3pM7fCNKyim2q0x5HQ19cAUcVxbexvAzvMfnnW6Da7s7miZziR
	 pdKjy//bGFAg+FJlhpB6cFhm1nXU0ipDzUmWVdZ0ST/Zqwwf40Xtv3LsDNLzeph1bS8Al
	 l0COVpdUDDoxadxFxa3S5kY5bWj01f8zGitZnv9EpPMUxAcmfrs3ieNm1dGLDxI0xwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A7ssg+Ug;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB89A606A31F
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 07:10:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB89A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A7ssg+Ug
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-86298f9267fso1396489a34.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 23:10:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796541044; x=1797145844; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=2OtG94WdeDk+QVG8R0PRUnBAbqdZyMD0luhzLmYfpOE=;
        b=A7ssg+Ugi++6e0mxScHMX4zFoG5tAftIfmndjchypy8V1JkA2q+wn9IVN94bRo8Tzg
         mNVRMkZCIgDk0Xxx7tXd8/9u7GHSgyYMmuYQte2tBdtSrn4yg5aocz0pOeyXQn+YLiyw
         vdP5MIrydGdB7p2O7LaKs/FirPqWfBFqqSUf4NelvDYLPaYE2Iuo+XTnHJRXv3Iq3kAk
         WuIisAdL8SAIMbwn5f0kg9YR8vDkCQO7wRfX3/5d0VM/0clqb0e0Q/iXgwdnGjSLTp3L
         kLSJ+5frrKLfUQ5+hrbER4IHcCSVQdLitneNj8fRCJQy3yS0VBJ66Bpdm3J7jGwSHpql
         J+xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796541044; x=1797145844;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2OtG94WdeDk+QVG8R0PRUnBAbqdZyMD0luhzLmYfpOE=;
        b=XVCWlGkwBi+XGgqBY24oxQYR7NH2Y6KarvWmS/v2jGdYNI7EFlbq4TSlB3r9cXmJi0
         AtqeCErRhkg0aEm6GZLzraKi4yuR4VjL4Xtm7ObAMMVsYROr0giSimFQBNICfenB1VOc
         /5v1R96IWimlmfTvDadHbnKWH/l85/rzU1VD0gSPQv7JeOm5dvUztbSVfJHAaxQSkPhf
         zENTH3mZph/FgMGOFpVfIHNAG9V0ODZuURIudqRwzbSoKYOrDt9cp1s7Nq65Nf2i3y1L
         cT6G7jbWO0o5L2rSL2ZV3qeLrc7A+4iG+kwTH8LZHFkQMk8yl2xCJpy718Pz2gOpVgbJ
         ezLw==
X-Forwarded-Encrypted: i=1; AL+hErEL+rT1F0/WiuhVe2jUFm+AvN69wGC/ruNhtqFYzCGHSPj0I+sueMXb2FAvOqUbyEVdBOU8s0afNYIw4Hs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+AzD9OG/OxCclGjNlKwACDPITcGSBrTmnGRGGJdR31Yb+EF44L
	+H2JWRiL+gGwn9ipS9VQIKX2KEss3rIvA6WtG4moxQqEW8gE8hJDmj0q
X-Gm-Gg: AZFdTZcSFs3/Hotg0TMMPNJ7jsClZgLVKxmD35KMlW8phj34JW7JY4Z5i/8KPcf3XKc
	KDHkMETq1CGypOuEwmOIzI+FeLRd/EIMd90Vm72otpv09giNDTt6vDlaYGJKWFvrFVcBT/eaKdT
	XvTnemaPOluuDOKcH5f3aFQsd3T9+TGr/NDCDIiT4W2iYiZK1ow0S0PvLd6BSQ1lhA7EenvioYf
	2sp914hWAhVVKNd/kJXpkUERSgPWCXy4Mmpsl8HX5odi2etxNR2tLhchymtXZMtKLUGU/gQ2Ffk
	bGFvcMrhJHtDPpNp8LYfrj4smSEi1A3a47loqNfX16u5YaZOuG9Qf+Sv+UYn8Vsy3fD33NIV8mI
	whowd/VZ0DWFIOHan1qo2FjsapRp2m5rooTVHeQaQIWyn4TQkjKb0Xdn6P0DOHJNDlp4ULON5CG
	2R70BFrayF8PGtytbTH38sKrZ5tLwrr0321X2aNLYoDhZSSvOSYf5uTRA4nnRWZlfDzyX11kcDI
	krDfQ/51h6YoBill6tjfqhiN+4ebSliV4KwRilRGwJ6p2HQu0CIvxrh6de+oyAPaGSguJaFyn6R
	Hhg5L7kcXOGVSzcey4nplCfSABJ8CZ/LXl7AYCOafXOAGO0zr0Shv/5hhFiIYYTGG0uO92VUjUt
	gWJLoD3fX1LxVXme5Ae99DYCCiv4wkBoolLfZ6c6LduLzDoHea15Zt2IC3SSsZpCDaWC9dQyXmk
	BBK/z9Dpt5ty3rN9z9+nMvZ1CvuuB9j4ee706eKwfT7Tt8xbgG/Y+xXQ==
X-Received: by 2002:a05:6830:4428:b0:80c:6371:21fb with SMTP id 46e09a7af769-863f89ee5a7mr7821248a34.16.1796541043857;
        Sat, 05 Dec 2026 23:10:43 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f8313082sm7217226a34.16.2026.12.05.23.10.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 23:10:43 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Subject: [PATCH v2 0/5] mtd: docg3: fix spare-area transfers and ECC
 reporting
Date: Sun, 06 Dec 2026 00:10:33 -0700
Message-Id: <20261206-submit-docg3-oob-fixes-v1-v2-0-3b0c523d750c@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OTQ6CMBCFr0K6dpQWwZ+V9zAs2jLAGNuathIM4
 e62eAGTmcWbN9/LW1hATxjYtViYx4kCOZuE2BVMj9IOCNQlzUQpGi7KI4S3MhShc3qowDkFPc0
 YYOJQSc2RX0R/PgmW+JfHzUv4vf3pBD9QxxyYP5QMCMpLq8d8MrE75LU4x2yPFKLzn63bxHPMP
 zXSlICyVH2j66rW8jYYSc+9doa167p+AYkK4ObzAAAA
X-Change-ID: 20261204-submit-docg3-oob-fixes-v1-3ac1e192f872
To: Robert Jarzmik <robert.jarzmik@free.fr>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Ivan Djelic <ivan.djelic@parrot.com>, 
 David Woodhouse <David.Woodhouse@intel.com>, 
 Mike Dunn <mikedunn@newsguy.com>, 
 Brian Norris <computersforpeace@gmail.com>, 
 Artem Bityutskiy <artem.bityutskiy@linux.intel.com>
Cc: linux-mtd@lists.infradead.org, linux-kernel@vger.kernel.org, 
 James Hilliard <james.hilliard1@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.17-dev

DiskOnChip G3 exposes eight free bytes in its 16-byte spare area. An
AUTO read can return ECC bytes instead of those free bytes; an OOB-only
write of all eight free bytes is rejected. A later page write can also
pick up stale spare bytes instead of the bytes supplied by its caller.

Use the selected OOB layout for reads and writes. Retire staged bytes
after programming their page or when issuing an erase for their block
pair. On full-page reads, correct BCH errors in the buffer containing
the affected byte. Report the highest bitflip count across all pages read.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>

---
Changes in v2:
- Keep the requested ECC mode and default spare bytes on data pages past
  the end of a combined write's OOB, including across MEMWRITE chunks.
- Invalidate staged OOB when the matching erase command is issued, even
  if the subsequent status check fails.
- Link to v1: https://patch.msgid.link/20261204-submit-docg3-oob-fixes-v1-v1-0-ea0bf6c535ca@gmail.com

---
James Hilliard (5):
      mtd: docg3: check whole-page OOB writes in the selected mode
      mtd: docg3: invalidate staged OOB on page write and block erase
      mtd: docg3: correct BCH errors in the buffer holding the affected byte
      mtd: docg3: return the requested spare bytes in the selected OOB mode
      mtd: docg3: report the maximum bitflip count across read pages

 drivers/mtd/devices/docg3.c | 276 ++++++++++++++++++++++----------------------
 1 file changed, 135 insertions(+), 141 deletions(-)
---
base-commit: 4e5457fcbc14d21e7c004c3159e78fc63838029e
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/mtd/linux.git mtd/next
change-id: 20261204-submit-docg3-oob-fixes-v1-3ac1e192f872

Best regards,
--  
James Hilliard <james.hilliard1@gmail.com>

