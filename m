Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617510;
	b=3eKlzxK9r/macQY7Xkj2c2BRTw5dGDJCNi0qMInWLNWwRR/7njvxud34iO6SqbW8nw3e
	 7RCBqfJ2qsjxQfNLEsbvW2r5Va6916WDW06eNn6CNetNHQm0tWrLapp2PQsIiRCwlzxXi
	 EsG8V1hzxZn9cIYzMHfsV9+QSaL+cyzPBLyPW2b+fKxnt+gyPBYZuXGP4oKc5jyw5q4UJ
	 DUcGDgcbPrMF+wf2H21lJw4GMLxlMgJ5fErz76IJhpVucfTuIIeoVqsjwgiRuTimuRJ49
	 kF9I4vvst7Meoz8R/noOyRwBVaz+1KcG6oK0GMC1EAS2pfjKKcLNRIBlE36ekUs9xVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:
	 In-Reply-To:References:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=7h3kRPeZ/MMJe9ZBWQIl8hdpRvBeiAR5QPymKnry5r8=;
	b=2iDruJzyjjp/2GPnnAlj8cKCD0GgfBJUkLmpauhNJGk4voNA1M8E+JA2dK1JUZGMWOlv
	 X0AU4IYJJewzbGWoT6baCKKKs51Atnvlfs8ORjapjU6qtztF0CNI2ZYmWCpZVqlkT7oS8
	 DVNm3bkBlFARmUc5MFHAWdYITKxtsUtUkJSfD9FW8z8Kt0vJGTHa3WkBIHZMxi0jh7ebr
	 awyt3Aap6slILhn9UDxfoTRoquKb56XIbQyNAWJXKIEWiQwXlUOILwppw7H1rjZF/uD4S
	 5NCoNLIJGb7jK8npRku3k40edaxvsDoEXAys+FPBEIGPFaKa6mnM4Xfxe1eiAWWvgJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MTfTTCRL;
	arc=none smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EED26606A330
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:25:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EED26606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=MTfTTCRL
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4c685c751so22414797b3.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:25:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617509; x=1797222309; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7h3kRPeZ/MMJe9ZBWQIl8hdpRvBeiAR5QPymKnry5r8=;
        b=MTfTTCRLwZxzSnOl3CdpN0BLIidkaiIlYkvNKvQrPlGAHDXryslVKtOzlvLjGWajp6
         Tf7c+x81rLMN376F6xrATrS79tBZ17JOVGJDRzHRRGLbXdrRy9FZN9esHm3a3v5L+phF
         tphVMEButYLG88zdIVC8BTQhpuAenr4MBWC7Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617509; x=1797222309;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7h3kRPeZ/MMJe9ZBWQIl8hdpRvBeiAR5QPymKnry5r8=;
        b=rHIPmNAueh2eoGa+SjBgpv0HmXrwjQfMkWC/dDbzVanu0IrPWq4Qxc6tO0x5V2Rubv
         QNLyE7HKFtHcRGiCWojrx2EpZP+l7q3k4l0DORrS66KCmKUOvOoyU3dLW0/7+Gp8CiMg
         epDuBZVK8bPatLnwnuLBt06/6oqpq/ZvJhz313A9wJRkCjMHVO/8npjh0H3bSnaOyVjh
         4aNA/rPkVh5hdTRJzwOw7eKXgy0+w6Phqcaa8GXknJMvJLO88W+2edVDwunhL6q9c9vs
         zqPoV1NEbYlGQEQRyK4foIsTjinaWSFRD+QWCksIT6ZPeDPexoOiObbdLoaIqWEPc2lq
         MNiA==
X-Gm-Message-State: AB4q+uHCzzQD4vMocz+fwznr+q8OSaGn78fVrAvlirEymT+lSfjdIMdM
	py/3u2JPf42UcvnTfKUaQdf5tc4AKOU7oYBBKh9wOJsfS1bhj+DnSgHLiNglU+S5jEQ=
X-Gm-Gg: AZFdTZcBPWMo9k3hoop6UuC9NIVWk8mZ7DFgvuQ4eupkQuOIdLZHa63aPJNXMIcez/x
	Y0V6v7wniCqduLSsBwihvnb0CG/M4ecCrPJEs9BuB3UejCjeML3hYKeUrixmodYl+lfPzobK0R5
	73B1Rg0jL5O0p5F0Qd+O8oXOJh5jqVm+1eacBKeRwY7pUefhId+5vovKbIVEL3tHEKaTXZsEVLY
	npyrqqHaGVrBIHynPsNgKVZLtSpopMblJK5sicchSrdjdHlKI5nw8NJKH5rGfe2wQXkh3YSH7dA
	IU3R0YWdq//r1bTZW5ItsdaghdfyeyxD5p8J5WxREAmE2lbnWNrjJGZBBFkRLQHW0IOgibUvtgf
	T+a3cobmjJGErjc20Nhy99+/+lp7SUQ4TINYqdkKS5nXlVzaWKcwASzqXALd/wKcCsP/ig/vE+R
	bihLmneXmlvtQi8pJsn4YAElCiq2hiHim/V4hR8ZkT8UXBN0TiBX4sDpso+BNDZVvTW4jsDpYxa
	oYDE6uqoom3AuzgD+DRf3X9434lytMJo3kRwOLjTON1OrU+Sd+XRubLeJe3PRnHK92jVb6pxpCo
	hLfYpB2CcYWhxKPRjXMgx9c/7JaJRpZr8MpDZGnocbRXtXNiERSsiT8iLTNrIIQ6Devv0MVPl4+
	b2EakCSSUovlPcVqQRaiSz75agzmUJ9zDSTARwbcNMUYgULSPmluvRsxSAQ8kK/N70gyYp6d8i8
	L+qJrhIA++DnA3HCmqrKDlolJ6EnSu9vL1DZCcYNKZsbE5So9NpgORiIV5t5buskEdNZ1UhygQS
	6j9E6sUNFmLSKiZu9ntaGc=
X-Received: by 2002:a05:690c:6d08:b0:8b1:3707:86a7 with SMTP id 00721157ae682-8b660d7e35emr37138117b3.83.1796617509011;
        Sun, 06 Dec 2026 20:25:09 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b658c45ff8sm40807947b3.0.2026.12.06.20.25.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:07 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:04 -0800
Message-ID: <835855888d2a418433150ff3776cc70567f4b241.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 03/18] printk: Prioritise user-specified configuration over
 platform defaults
To: Petr Mladek <pmladek@suse.com>
Cc: linux-kernel@vger.kernel.org,
    Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
    Sergey Senozhatsky <senozhatsky@chromium.org>,
    Steven Rostedt <rostedt@goodmis.org>,
    John Ogness <john.ogness@linutronix.de>,
    Geert Uytterhoeven <geert@linux-m68k.org>,
    Tony Lindgren <tony.lindgren@linux.intel.com>,
    kernel-team@fb.com,
    Joel Granados <joel.granados@kernel.org>,
    printk@lists.linux.dev,
    Breno Leitao <leitao@debian.org>,
    Xuanqiang Luo <xuanqiang.luo@linux.dev>,
    kernel-team@meta.com
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

Platform code routinely calls add_preferred_console() before we ever
look at the kernel command line. Xen and powernv do that for hvc0, for
example, and some MIPS machines do it for ttyS0 with a fixed baud rate.
After that first registration we short-circuit on every duplicate
name/index match, so a subsequent console= parameter for the same
console never refreshes the options that the platform supplied.

Historically that just meant you couldn't tweak baud/flow control for a
platform-provided serial console unless you picked a different device
name, but the per-console loglevel plumbing in this series relies on
those later console= entries being able to update the stored option
string. Without that, console=hvc0,115200 simply never takes effect on
machines where the platform has already added hvc0.

Teach __add_preferred_console() to update the existing slot when the
same console is mentioned again on the command line: we keep the
original slot, but replace its option string so that the command line
can override what firmware seeded. Braille options given for a console
which was already added are still ignored, as they were before.

This also changes which entry wins when the command line itself gives
the same console more than once, as can happen when a bootloader appends
its own console=. The first entry's options used to be kept. Now the
last entry which has options replaces them, so console=ttyS0,9600
console=ttyS0,115200 gives 115200 where it used to give 9600.

Only the command line gets to do this. If the device tree or a platform
default adds the same console again after the command line was parsed,
the stored options stay as they were, so that a later default can't undo
what the user asked for on the command line.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/printk/printk.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index 05f8ffe11975..06f20858ffab 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -2593,6 +2593,19 @@ static int __add_preferred_console(const char *name, const short idx,
 		    (devname && strcmp(c->devname, devname) == 0)) {
 			if (!brl_options)
 				preferred_console = i;
+
+			/*
+			 * Only the command line is allowed to override the
+			 * options of a console which was already added, so
+			 * that a default added later can't undo what the
+			 * user asked for.
+			 */
+			if (!user_specified)
+				return 0;
+
+			if (options)
+				c->options = options;
+
 			set_user_specified(c, user_specified);
 			return 0;
 		}
-- 
2.56.1

