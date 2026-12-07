Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617534;
	b=d0jD15Y98pPgPCJo291uBN0ntXDNeYBFZfEXcO1xBFF+46nrZRBPcUZMbbMJ/ma5L4Lv
	 Dy+k1eSzCiJ4oaLcGGETbrEtN9iD7NtWYDQ4NSJHWl0uwRq8dxl3vK9/QSvzaa+Auk0UR
	 P6RGWiQpQIrvFzgOx8HkiLML8rH7U9MeRYy5DddrxOcyqtDdQHHXv9BG10yKnt4oRV9Km
	 ZUueBJz2GYVIjQrrwrdqjnLT4sauwV/k7yzItw90mjJr0+UnzLjbHuYO73oHGCfMs67CD
	 baxMQYf2kyvfHKQ5XCumVgw2Drr9knDq0KHnjYEwcUS8Z/DMqT+Tq+QuGbDXSWyUF2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617534;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:
	 In-Reply-To:References:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=bzLMDRW8G+GTN7CsYSkax/NFjvsK7MlqO6ZbA+Pxpe8=;
	b=4LlSHYnzyZ9j2oox8RVVTcC7gBJJb4OilSj8wcbuPz6aw57SncTwPZg/sK/Vns+3p4tw
	 K3n3kPSGnt02u1kECerfCBh/FI+YAwk3IGhz3aFqnVPuGg+LCdlL2qpk6/83hdOUxtrP5
	 cstqSUTrblw5ZUbFFDK1QF6BKDK3nRpcQrkHsbD8KQHyqCvc9nQyD1BQhzZm6xVyRtgSW
	 mXZ+Z44xAuMjrWGjOWOb81K+GMxO0J1xmmtW3BOw/X5C5K7cbW97ziqmT7Tyt+odfpdLo
	 2CXToK0JEqdIdx+NiU8oHvt+0t7RRuF+0SEWyI9B3VjnVcKDLcsCb0tCXlg/0ppRYOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=k8ShnC1d;
	arc=none smtp.remote-ip=74.125.224.46
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com [74.125.224.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73A11606A68D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:25:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73A11606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=k8ShnC1d
Received: by mail-yx1-f46.google.com with SMTP id 956f58d0204a3-67c58f18765so1557196d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:25:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617533; x=1797222333; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=bzLMDRW8G+GTN7CsYSkax/NFjvsK7MlqO6ZbA+Pxpe8=;
        b=k8ShnC1dRlf3noCI332Wd5urKivVDoRDKQtCaFvMQyJfSZnlT+VTKLIbF+sn0DJ7La
         nbvufjT4EFH8maHGmUZocV15cmXZonUFnQnPX/itRewFySkrI4XD1tueT4Y2TPhS1PQg
         5jJogHehc5YvIJ2AkN/pafly/DrVIIGtWBfuo=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617533; x=1797222333;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bzLMDRW8G+GTN7CsYSkax/NFjvsK7MlqO6ZbA+Pxpe8=;
        b=YPVSeua9utZqKp+MSkYEL1k2zDw22/27pv5+U3DnueDQKK5nUgRvYZcVNJt2OK9xUr
         90jeCVXzEX0TMjTJKDF+EIejPxXugjrPd1LiC8z4/berAEAx8OBbbjI7kmZHtBiSH554
         yIFbOkXwH7L9imFrK+kR00L6VcFKaNdludO6y7ce3EJC6Go/+fiIJ37BZn1+vDFWeDdd
         2WTTiK3ZARs6LHYns3ekzZDHD02KN7HC5Q1WRvJ/DuKyF58w/FBsl+xhodwEvvpQ6cIv
         Uruv8NxcCay5xUA4BQbDr/uFAwIpHDJ9e+qz1Qg6yMmzB9u9mDbeyOjsJspjf7tm/ZQv
         4U0w==
X-Gm-Message-State: AB4q+uF/yb2X17mluCjiWYZ+zhlXW62cm+/St2vlHiAKhRsCWO6fEWAp
	q1XNiC745IrNxwGPXr6XtVK0mWrmXnKSAyFT43oZ6+z/7cCpUcAPtqFLCsZPg7zoa3A=
X-Gm-Gg: AZFdTZciK3bd2Kpn1pe0UOtp/H/WEZdii2uWTUwRxUuLU9dPd8OWY94Pshr6EaXyc7E
	qNo9fMiVlX8s2INIvNypCWKerTSVoKtDm7qxQeunejYJDv292xTD63CTKibvnMnZYLIFwElezTY
	R8/1URjQaWWbJZy9RqssCKUh/oy/zUHWPQboM1mLD3viT0W3U6ajprJ8zyJ0tVLEp0+RRsBJTqy
	1PaFSNhlQAYbfVANKqV8p3HfJi35C8MszRqSTz+R+MnSNQhFym4ZnWYNomDCtoDj5hkMTGDEVuw
	c8Mv4zmLT4OSvp04fPd6moVkirzUltKWGn9wJuITe85HNJ4ShQi9ALxMNTDiPV/9o/1gnihlSIe
	HVwkseXbHsVCfqJBwYdV6PMzvJ5IFHFsnnUeROK8M+GZEzBWy4QcR6+y1yU+n7YYo3RkT9pDVvn
	nx7VajsMB/SQHaGNsWlb2pDm2s/hWdDLhaR+aQ/4dBEq5PaA8fgeAsJcI/1U3jc36y7+uLvmrhP
	O6Csq0okYekgHmsQAtaOHc9ZoEUJmoZarqej8gHLVmB78w4uB9DOcdEHAbL7Egdwa9EfIBG1q/8
	zoJwAv4i6FHnaUZ/Ur6Sd34stlOtVvMWKDgHRC7GqCK+6YpB86J5Zkjyi9Mz9LWUBU+wVmX+CD9
	+VyCk58Z8aBLTMzBX+gexTUSySs5mnqOXWoXm5i3+syeQBVW5+LjciR0sJIPjcXRIaIkM3yfGSL
	uYZnc6+QcYQibEfdS9t1taE+C2yeNjV+C8jI3w6qqmQIGGuP1mS5cCYftKOKeBD/HY+s8g19tyj
	LaY/dQPy0zJNvqudAtKlms=
X-Received: by 2002:a05:690e:1918:b0:67d:b1bf:c427 with SMTP id 956f58d0204a3-67f6ec63cffmr3827152d50.35.1796617533584;
        Sun, 06 Dec 2026 20:25:33 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0be017fdsm4057779d50.3.2026.12.06.20.25.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:32 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:29 -0800
Message-ID: <541d0d5c4418c860bd3ad009c44bb536dedd509c.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 13/18] printk: sysrq: Clamp console loglevel to valid range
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

The sysrq loglevel handler (keys 0-9) directly assigns the numeric key
value to console_loglevel without any validation. This creates an
inconsistency with other interfaces: the per-console sysfs loglevel
interface and the SYSLOG_ACTION_CONSOLE_LEVEL syslog command both clamp
or reject values outside the valid range.

Users may see a different in behaviour for sysrq 0. That sets
console_loglevel to 0, so not even KERN_EMERG messages reach the
console. With this patch sysrq 0 is clamped to 1, and KERN_EMERG still
prints.

Use console_clamp_loglevel() to clamp the requested loglevel to the
valid range [1, 8]. This makes sysrq consistent with syslog() and the
per-console sysfs file. The loglevel= boot parameter and kernel.printk
still accept any value.

Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 drivers/tty/sysrq.c      | 2 +-
 include/linux/printk.h   | 1 +
 kernel/printk/internal.h | 2 --
 3 files changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/tty/sysrq.c b/drivers/tty/sysrq.c
index 2632617bc3af..2bfedaa755c1 100644
--- a/drivers/tty/sysrq.c
+++ b/drivers/tty/sysrq.c
@@ -101,7 +101,7 @@ __setup("sysrq_always_enabled", sysrq_always_enabled_setup);
 
 static void sysrq_handle_loglevel(u8 key)
 {
-	u8 loglevel = key - '0';
+	u8 loglevel = console_clamp_loglevel(key - '0');
 
 	console_loglevel = CONSOLE_LOGLEVEL_DEFAULT;
 	pr_info("Loglevel set to %u\n", loglevel);
diff --git a/include/linux/printk.h b/include/linux/printk.h
index d345d3a34acf..7a84815974e8 100644
--- a/include/linux/printk.h
+++ b/include/linux/printk.h
@@ -65,6 +65,7 @@ static inline const char *printk_skip_headers(const char *buffer)
 int match_devname_and_update_preferred_console(const char *match,
 					       const char *name,
 					       const short idx);
+int console_clamp_loglevel(int level);
 
 extern int console_printk[];
 
diff --git a/kernel/printk/internal.h b/kernel/printk/internal.h
index 0828aa67c604..aa840e2521c0 100644
--- a/kernel/printk/internal.h
+++ b/kernel/printk/internal.h
@@ -20,8 +20,6 @@ enum loglevel_source {
 	LLS_IGNORE_LOGLEVEL,
 };
 
-int console_clamp_loglevel(int level);
-
 enum loglevel_source
 console_effective_loglevel_source(int con_level);
 int console_effective_loglevel(int con_level);
-- 
2.56.1

