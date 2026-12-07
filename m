Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617543;
	b=iKcG7Tb4mz9IaXvZd0dUPw14WgxlcotQZ7hnrc9BPgqtqpYscqbL9Aqn0jbQIp0cMnqW
	 +R70o+xFGesxI1PaPjPwPcaUwpKlV7PYDfdd1UMSDiJikBW9LzA4j+c8gTbp0vyr+mnFS
	 9mPo+aAK4YQVnZDdF9QKP1PtKPjQdN8JpmxmyROvbq7Who+hdr0OgfOq1uZ0dreFmyF/m
	 j6625ai70Hb+VmdhcBQbeToQ4Y1HTTMalXUtJI7ny28vXJ8S9teikltpi5lhda4Eo2Jt4
	 YlNz4JHkjapAGbBIt/dn325CsBbShVIeAtdRnhu1kTTRw6W4kMi9TAF5vRH1/6kxo+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617543;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:
	 In-Reply-To:References:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=PzJYWKjexzHtKu/THSSsRcgUZ+2kybWg8pOQrMv25hk=;
	b=oJtT1vu0BGnpcOQa+o1RClhFzwsfSmevjL0RPGS0plqYIJYHAUbqZ3ZUIIx24tLqTx+a
	 OnIDJxhyEaU5YDdYampmZ9qopdNFP0Sb+0EKR+US57JwhNx0F8JodPa7OMCWLHu//B+J3
	 Hbm5wddwURegnbEO7Fjl2X21j493Ab61RXoQAtHBZz8BgLoF9AZRgRagOD62bfBKqBMow
	 VMhRjHpUY8AaAOzpowFswWTr7G7z6L1gr7fl7vimABd88j0vPDyoNMGgoUwA48sPkDE71
	 M9aU/D9yqEMeGJktI5ur6pdhIH3GfHm28Ntz3LUQhj7m1nbalpIROYxEIPM0GvAx37A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=w2yloefP;
	arc=none smtp.remote-ip=209.85.128.176
Received: from mail-yw1-f176.google.com (mail-yw1-f176.google.com [209.85.128.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A670260A2608
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:25:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A670260A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=w2yloefP
Received: by mail-yw1-f176.google.com with SMTP id 00721157ae682-8b335eeb340so19867277b3.0
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:25:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617542; x=1797222342; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=PzJYWKjexzHtKu/THSSsRcgUZ+2kybWg8pOQrMv25hk=;
        b=w2yloefPMqVLOp5AXVcyoMOtyipIUUXeYxtKnT05cUm461HyHA+O945JvpdOO90eJE
         gaDWhCWiGLr/pdwwqaM3cif4E5Bi8FuJuCIAmbRQAjv08O/mh/dtPigaIfQXXd3rzeAO
         GJqWo40wCOH3oIm4felN3hVJZQwIigowEoXcc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617542; x=1797222342;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PzJYWKjexzHtKu/THSSsRcgUZ+2kybWg8pOQrMv25hk=;
        b=uNrrD8jRBb/cIlFyCae+aW4grJQL4GOsaC9xrP5JDHKVlRBPbhUqhQGvH9vg2OSWM/
         /jjXWSdhGmxrFH5oeqwdjKN8ZfNAZsdvVPt8E3PsakEpwAlrrCc10dfTVaJUx9ZsuWaA
         mTcehwjtmXmq0O6sTO3oQ8XevKulkCnlaExxmG69ODOlcuOjjBnpB6tNjJeVRzIuu2bH
         AgGH49cRI6c0DfE2JdLwlmo+cQgp4W6s76Hig/t48p9JOeuk+QhJQwV1LWC/Wfuu405g
         L3dd01lAaUvmR8UiPRNWsmD9FGh2zUkekkwdWQ2aeOI8Q9gHujecGn8hvTc4/kH8t8ob
         /gFA==
X-Gm-Message-State: AB4q+uFawVQUCrIWwcCSxpEFbXkfsFynBwotOW6oZa/U61wIDcWhPL5N
	RruDKOzhkzduv5E4oshIXvdSU+450+tUHq2id39umXLJn21GdgTyjvlfM0kmhGYUe3I=
X-Gm-Gg: AZFdTZe4KLudxHXabo/xXIIXDMGgeaJyYsx5xxGj0wyCc8yACnWRrEUEQ5YVrz20uMG
	0UfShdcc5LNZxb7UU70zHUOGNKoxuEBbKvavf+NXOHeEcfBX4B4PoS6JlAveARvDfJsf/ywAxN1
	QiZRz1GvZZjyedhXjpqvHXHeiQcUG/efZR+Gqu2rb2u1QB+bmcI1RDPd3nzYxi0saf281k7QO+x
	TCxZHRUoIhEeA+Z0+qNPcQA+qMhmVwAXnxh7NkR7IZhVBehDmOIpQn0hT+Aj4d4RkQnNU4fJhD3
	9D0IgPJFG+m4idM+70aIOLgABFMVTQGvcAmpgbqcNDhVqwtw/OokwKuVz/d7h0U9v5SZlTYYWFV
	n/jSpfJCHJdCr1SqBJ3XZq5FAwEsX2ESSUkT7cussTEY1u2XSgGwSDuE3ZmpDFTGmDvGGEPe/o5
	GV6kgA2erGTtsfmuZ2fhei27FaVN1Br/HLpgCmER+IIbqqXDVTABxcAnY0iFJ41yjObBAIhpcYV
	M4O00H9CcFamisOCsIZ+D94gBLs5ZpQ4r4RQKtZLNu4hxISw8864KrIpkKHPh7kxfr07M1vvNxT
	UJrps8W6516ofamW4r7ReIq+bInCxM0CDDJnyNOgEJxDBzogXPmo9AONuPzsdIqji6nE0m8eSiK
	FArQmB+FRhy35OeO75338mkCaWIXgi1ic3o2tmw6qkeObeR3qQIB9M2yNptT45Ap7amAx9zYd89
	FhpjKvPK/drFQClC3dzk420Ck5IBSjjgwaic+KP3liSnCl3MubI6TxjcZToGIDHxtU7KiZerXU8
	wKvXAPbSIU7XGcGWLRzT8Q=
X-Received: by 2002:a05:690c:61c4:b0:8b4:dccd:6ddb with SMTP id 00721157ae682-8b66066fadamr30288197b3.50.1796617541746;
        Sun, 06 Dec 2026 20:25:41 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd1bc00sm4096213d50.16.2026.12.06.20.25.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:41 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:39 -0800
Message-ID: <a538db0187d55b9eb1ade705123ec8e27b6e1e6c.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 18/18] printk: Purge default_console_loglevel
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

default_console_loglevel (then DEFAULT_LOGLEVEL) was created in Linux
0.99.13 (September 1993) to power what we now call
SYSLOG_ACTION_CONSOLE_{ON,OFF}. It was originally hardcoded to 7.

In Linux 2.1.32 (1997), Chris Horn made it configurable by sysctl
through kernel.printk.

Its demise came about in July 2009 in commit 1aaad49e856c ("printk:
Restore previous console_loglevel when re-enabling logging"), which
replaces default_console_loglevel with the previously used
console_loglevel. However, the documentation was never updated, and we
still kept on telling users that this sets the default value for
console_loglevel, even though this hasn't been true for over 15 years.

Purge both the documentation and all remaining references to
default_console_loglevel. Its slot in console_printk[] stays as an
unused entry, so kernel.printk keeps its four fields. That slot used to
read CONSOLE_LOGLEVEL_DEFAULT (typically 7) and now reads 0, so the
fourth field of /proc/sys/kernel/printk changes from 7 to 0. That is
deliberate, as nothing in the kernel reads it any more.

Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/admin-guide/sysctl/kernel.rst | 5 ++---
 include/linux/printk.h                      | 1 -
 kernel/printk/printk.c                      | 2 +-
 3 files changed, 3 insertions(+), 5 deletions(-)

diff --git a/Documentation/admin-guide/sysctl/kernel.rst b/Documentation/admin-guide/sysctl/kernel.rst
index 8e5889c89f47..8b58d5ecca46 100644
--- a/Documentation/admin-guide/sysctl/kernel.rst
+++ b/Documentation/admin-guide/sysctl/kernel.rst
@@ -1128,8 +1128,8 @@ This sysctl is deprecated and will be removed in future. Please consider using
 here.
 
 The four values in printk denote: ``console_loglevel``,
-``default_message_loglevel``, ``minimum_console_loglevel`` and
-``default_console_loglevel`` respectively.
+``default_message_loglevel``, ``minimum_console_loglevel`` and an unused legacy
+value respectively.
 
 These values influence printk() behavior when printing or
 logging error messages.
@@ -1141,7 +1141,6 @@ default_message_loglevel messages without an explicit priority
                          will be printed with this priority
 minimum_console_loglevel minimum (highest) value to which
                          console_loglevel can be set
-default_console_loglevel default value for console_loglevel
 ======================== =====================================
 
 
diff --git a/include/linux/printk.h b/include/linux/printk.h
index 7a84815974e8..de231178f142 100644
--- a/include/linux/printk.h
+++ b/include/linux/printk.h
@@ -72,7 +72,6 @@ extern int console_printk[];
 #define console_loglevel (console_printk[0])
 #define default_message_loglevel (console_printk[1])
 #define minimum_console_loglevel (console_printk[2])
-#define default_console_loglevel (console_printk[3])
 
 extern void console_verbose(void);
 
diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index e66199a56273..7e3412995308 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -66,7 +66,7 @@ int console_printk[4] = {
 	CONSOLE_LOGLEVEL_DEFAULT,	/* console_loglevel */
 	MESSAGE_LOGLEVEL_DEFAULT,	/* default_message_loglevel */
 	CONSOLE_LOGLEVEL_MIN,		/* minimum_console_loglevel */
-	CONSOLE_LOGLEVEL_DEFAULT,	/* default_console_loglevel */
+	/* legacy default console loglevel, unused */
 };
 EXPORT_SYMBOL_GPL(console_printk);
 
-- 
2.56.1

