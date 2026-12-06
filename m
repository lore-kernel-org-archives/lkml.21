Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796577653;
	b=Oso0IWHXN4iZC3KtPKp8SZhJlFu89s+QeRkJknOlJOGCJRe0lhikb7pjgR+Y47GMZD3T
	 brin8d0UtyUUL0Z4HB6yYO5hv70I9YprxAstHGde7x4+VXRxHAqjBewziKlQkPHOTZkxZ
	 ocgmK7P8f866RhSpiMBCCeOG/LjzbvvyDSlyNOqjU49qnz2KU7InJjceDqdT9LU/b0p9j
	 VjKBhAJ/mHnl7Iu3hrKIi8gDDH4jYAzMzdsu9HPfwAuIs+871LvFMNdut4IuuCdB2cFNB
	 yK7Kcw59YqjpQQ5vVKhfB1l0s7siUmHHkKkCDxRj+cUFV7tTfrzozW6xQW+JFyJSvIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796577653;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=OVnyvbta1Qiw6j4mmUl2YV7uYlLbDly7A6UMtvpbz6E=;
	b=B3qgX8WcRaKVAAuySAHLyGpjVl8JOljozzMCsUpOinU38GTGg7c76snweqZN2Pqf46TS
	 8745jB65PnppA8YcUHugepPv0MbmWwnlwgh0UNrGcy4G+C39ujStNlsRluhWJH03mRFdj
	 Za3D+5zi+jeX1Rk3DZlWOIz019BhR6QoF07J8kb0sg0s+AIjtwyDk1FlEwcbEbKaBnBhx
	 vc8+nOdfqd4ddajJj0jAkCpbKl+LqtYcBCrxRtJYBfH7TZwLCRAv9Lxpeclvn2hxC3EFe
	 bqCm/Z62EU5DpEt/JFm3xf8ou/O/CDcgpdyd6p1gqLukbV4uzk5d1F3IgCHLi6gVwMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FL7gDXNE;
	arc=none smtp.remote-ip=209.85.167.197
Received: from mail-oi1-f197.google.com (mail-oi1-f197.google.com [209.85.167.197])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4528C606A339
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 17:20:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4528C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=FL7gDXNE
Received: by mail-oi1-f197.google.com with SMTP id 5614622812f47-574ae6cc614so3195603b6e.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 09:20:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796577652; x=1797182452; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OVnyvbta1Qiw6j4mmUl2YV7uYlLbDly7A6UMtvpbz6E=;
        b=FL7gDXNE8gfGNsK5TD5AouZWZLK/hEyDmDkxUbPmXPL9ZuWnp8CZUzAnQgM5o587nS
         ZiYEIm/OMvPr1fe9qoZl8O3HNaq9hIvC7HvI2Cchv6pm3nIjB93DcoMPNk/Ov2eY6NJK
         fZ/vjBYtfFstFLJjRqjf5gbl2LmBMz7PFX4J8g8gdrYkr+l40ivJeLT9V3OoeGtjt4bz
         wVjwk6MP4Jmmw4dVVs+Lc0mvss/Do+m1GFYORzSMJpOCUzlXmwQvqG9Si1oaeN/yoxmp
         6gFD5XgPD+tfc+cuWeYQKxa6xjYEtLnVy/GFXc5DBH2OXAP2NzvH8efYTIiANyQOV2EY
         OJHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796577652; x=1797182452;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVnyvbta1Qiw6j4mmUl2YV7uYlLbDly7A6UMtvpbz6E=;
        b=Weg4AmEPe6sbzApMV2yizFpgGS5sCDxVw//LV4ejaixrQCDhihsXZprSPtqSJafhMR
         z0y1o0STqhF3cvk1NkZj96dPE3e0uBvTc37LfyivoiZscoef1M7yJt4Cv3GpdkgA/gr7
         qbi9CfyJPXDNpfFkZTIYEuiiwlhsMwhxn8wAzKbZQvNVwgknsZkU7FKaBRHpVjhm8WG+
         weqJJw3dVizcXE8f+l9hHYza/gwySCjHwRLBohOUQufjd5A12EaZ/2T1YXrTPD2R3Eqv
         fvS3dV/qGAke9g+L1/LFoUaMXVPJ6Em71ySaDgjrjxDxOmtByA0Rt3fhAO+uCildXbOP
         oveg==
X-Forwarded-Encrypted: i=1; AL+hErHAnjW1VhpQPtDY6QttBWNxU/GPcngzKaegLjgdKnndVfkyt2v5s4YJv/9s86OfAJm7E5JXU7tEEjAK1KY=@vger.kernel.org
X-Gm-Message-State: APuU4Z96rpzHWtpCnVsbu+q+U36+CRGhFBuH5Lv14PSZE3HS79mvBjYz
	ymisDHLCR5lPoneovfSASS+TX3mtxhT3TY4hlP8TNSA+D6bvG8TsFQF3JO9hZMpwVIMESeEWf4W
	u8TGerau08A==
X-Received: from oiwi27-n2.prod.google.com ([2002:a05:6809:5b:20b0:4e8:f869:7c03])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:16a7:b0:4b8:46e3:e221
 with SMTP id 5614622812f47-57f207570a9mr4912914b6e.13.1796577651986; Sun, 06
 Dec 2026 09:20:51 -0800 (PST)
Date: Sun,  6 Dec 2026 09:20:44 -0800
In-Reply-To: <20261206172044.3906249-1-irogers@google.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261206172044.3906249-1-irogers@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261206172044.3906249-3-irogers@google.com>
Subject: [PATCH 2/2] auxdisplay: charlcd: Set .owner = THIS_MODULE in charlcd_fops
From: Ian Rogers <irogers@google.com>
To: Andy Shevchenko <andy@kernel.org>, Willy Tarreau <willy@haproxy.com>, 
	Ksenija Stanojevic <ksenija.stanojevic@gmail.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-kernel@vger.kernel.org, 
	Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

charlcd_register() registers /dev/lcd via misc_register() using
charlcd_fops, and charlcd_unregister() deregisters it when a frontend
driver detaches. When userspace opens /dev/lcd, misc_open() calls
fops_get(iter->fops), which runs try_module_get(fops->owner) to pin the
owning module while the file descriptor remains open.

Because charlcd_fops omits .owner, try_module_get(NULL) silently
succeeds without taking a module reference on charlcd.ko
(CONFIG_CHARLCD=m). Once the frontend driver unregisters and is
unloaded, rmmod charlcd succeeds even if userspace still holds /dev/lcd
open, leaving subsequent write() or release() calls to execute freed
module text.

Set .owner = THIS_MODULE in charlcd_fops so misc_open() pins charlcd.ko
for the lifetime of any open /dev/lcd file descriptor.

Fixes: 39f8ea46724e ("auxdisplay: charlcd: Extract character LCD core from misc/panel")
Signed-off-by: Ian Rogers <irogers@google.com>
---
Context:
  Following the Linux Plumbers Conference discussion [1], the __must_init
  attribute (wrapping Clang's require_explicit_initialization) has been
  queued in driver-core-next for v7.5-rc1 (commit b8a53320a885 ("Compiler
  Attributes: Add __must_init macro"), alongside its initial user on
  struct kobj_type::release). This bug was found while auditing .owner
  fields across kernel registration structures and miscdevice/chrdev
  file_operations ahead of follow-up __must_init work after v7.5-rc1.

  [1] https://lpc.events/event/20/contributions/2392/

 drivers/auxdisplay/charlcd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/auxdisplay/charlcd.c b/drivers/auxdisplay/charlcd.c
index ae2692ec3963..19302c3cd02b 100644
--- a/drivers/auxdisplay/charlcd.c
+++ b/drivers/auxdisplay/charlcd.c
@@ -523,6 +523,7 @@ static int charlcd_release(struct inode *inode, struct file *file)
 }
 
 static const struct file_operations charlcd_fops = {
+	.owner   = THIS_MODULE,
 	.write   = charlcd_write,
 	.open    = charlcd_open,
 	.release = charlcd_release,
-- 
2.56.1.915.g69d5ec7298-goog

