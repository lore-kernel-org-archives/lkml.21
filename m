Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796617524;
	b=XAuRjVQpFJyKIqHxtghmopkivti3/PtCpiKICcQT5/sfciQHQtE8Q7SlhCNd0SdpRPx7
	 3DxwxwFcBYxyyoILn5dDQptw5vy+z39acxKlUOi4UPvcuryNYk/pTNWSKdbvBsVu9eOvg
	 7dOmD8HEeHRshv/VGadB5eNpKSIFxXyfqJqpB22kybuFCD8mr5NlyWWLzoDLyk4jJhwW9
	 Vs7gct50sQPihtAL0KrQdti8NJlouiGww2VgGuFGT+8CalqUH8lvlNS6W24Hy0W9rZhDp
	 X+N82ellbezLrUzN1/lkoGX0jSIJwgvLi1PRM+6M9VtXrop2LnkyoBxJ7RSEcrW1jxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796617524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:Message-ID:
	 In-Reply-To:References:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=VxVYl2lTLJonmtOYQ2mAx3jKVtoKQbnC7VSuCOZpyWA=;
	b=u6ULInW6/3NAJnzob2ZIZq/Kae2QWDTkKrC4KDJezljOSHQ46O7wS5Xt9gvlVoEVsIfg
	 cvvOWGhStCkEXg46jX0kAzSkfJazC5lc1XhPit78N0eCt7qecEC16xk5PHtEC9I3RApvj
	 QHfPxaqOxFTMJS5IVGYshc8CY3Rfa6WHyya9/VbTSIqdbsT39sUjKGjyMfmVjJdOimOyQ
	 EYqaCKy6rV1QzbEEae3ZjyDE4hgFF83BYkU4TGX1O77dfnXfjhPxgDsgqkUOFAK73GPQc
	 evysSy5RDFblu0uRqoX/BGeaSN15lRE8dvVDCZiDxlufdMKl1uNxKt+ylarIFIUQmIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vRFoecUc;
	arc=none smtp.remote-ip=74.125.224.48
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com [74.125.224.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03ED3606A332
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 04:25:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03ED3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=vRFoecUc
Received: by mail-yx1-f48.google.com with SMTP id 956f58d0204a3-67db6d4054eso2635053d50.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 20:25:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796617523; x=1797222323; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=VxVYl2lTLJonmtOYQ2mAx3jKVtoKQbnC7VSuCOZpyWA=;
        b=vRFoecUc0bQhAbknK7ifXusdULDMGTKRmECDpLwk5Ge7csMzjCibsFgtb/2uuZ1Fyv
         B44wPCD5ZUZOGWt6Vs6NC1suHW6gqF/MeX9Q577FjKhg7XWtmWX3eaoNQOY4YlomgRfg
         0Kb9KvLjseLmmg58v3MnockTGaAgc7NsADPII=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796617523; x=1797222323;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VxVYl2lTLJonmtOYQ2mAx3jKVtoKQbnC7VSuCOZpyWA=;
        b=JSpkJ2Rw8VgGIrtVo5kzHGPvQZ8pv6ne0t/n5Q78z/WxAftLyFN0JfXT+b25lD5amt
         cE11Vy/RwSftOBU9shKAAlOSjMpn5olWmhG3kQh/+UQT0FQl08Lppmk39dB0N4CHoaZn
         kxhe7B6qcNZ648vyLuoHW5Z15ixPaDRfHXYJDAe2NQ3w0TjNCXTY6hmCYqPTJXZWRqdZ
         Ge3NAvqN3TRER9o/ncDB2oB4vYbxYn0D+ya4NsWNdPXjHftRJIm1OSS2OPlwg6TAwwbr
         1jNwJySogIoAWUzvK6NaUxKx6Y3QhX4ClhwGo8Bsxk4aaR665aZVgyxEZ53ekEkmPhEw
         bS9A==
X-Gm-Message-State: AB4q+uHhV2xMV3DI21P6WNdE1bG/fc0ADmxEVFrQ5T//uvt1JvISnrfl
	YImV0gTATZXTUC9n9fE/f+0AO6zwc3F08kICwJdU8EIu89wL8n+7ucg9i2sCPYPBc6c=
X-Gm-Gg: AZFdTZcdMZJumBTnO4c6tpH6X6hnPRBl9R4qUzy4ow0jZ528Z+T/2J6BRGxpE5Q1wox
	nDD0fKiImIpsgJs0ZPlBr44CfoKmvAyMyODJ8Gb8hKqlGoaUP/T2CWGmCeChRewRHfDqBAH3u6B
	0bsNsTdwIMPQToTfL7Aprd09cml02OQr8G796qm+7CRymLeLg6zkLB7EPqLdM7X0y4l4K+baikN
	fe2Yz/v7tS4Qb8o3ttWkFB+odpUBBits0yT4UxjvQEDwb7UbXPI78PR1v4vr5hs9xNalxmbn+Gz
	NwzQ+tW1cLFt1lPt1W3lyDTPpY3+x/vhOVQ+GLU1X2HkBofXUNGvLajff1FeL6pW2wxp08bYAEM
	rI1I2FFi+bfJq6pvLQW0cOPYlNQe0B5FJlYtLoymyucNLFNxLGRXwTKesRCrcWWiWkzGnzjtuQE
	1XchVrJ9CBUbCQHKsDZdfJXid1cLTAYpzVWne2D+7o4HA6v1w/lW+HDQK7QzwdFXcx9PCk990ci
	Bn0fA+XMDIwgT+GzdysWIykHI//IMK9O+kZk+6AS2FgTGlACs7Y8TEmNKcqnZkEGlOQEvTZF6fD
	L8+NarkHymfl/9ho6yLzvUXPQ88ExbhYCECzT5CvBsFTbLdve83+fxXWUxVkomN+N5MEgsY7Zfs
	qevufTDq3CBgCocKD076Lr0Bws0WO3Up53ClvLxDUi7JOtjte+F1nRB06ITHc1uqQ46PosXsbqX
	d9S/Qd3hX//0Q3UZTJKGDyvErRWPIV9sWdYriCG7FlQg2j3p5BRRbZDDQLFo4GSNKyuPNG41+kc
	3gAxEAYNdpCtn9U4S6ytnARfq/28LqduBz8uHCRtYW3
X-Received: by 2002:a05:690e:1449:b0:67d:e499:b2ab with SMTP id 956f58d0204a3-67f6f35d82bmr4428241d50.71.1796617523147;
        Sun, 06 Dec 2026 20:25:23 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-67f0cd2da22sm4336202d50.23.2026.12.06.20.25.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 20:25:21 -0800 (PST)
Date: Sun, 06 Dec 2026 20:25:18 -0800
Message-ID: <94ea2351bc9fef9ac069d6b842f14af4597b627c.1796617059.git.chris@chrisdown.name>
In-Reply-To: <cover.1796617059.git.chris@chrisdown.name>
References: <cover.1796617059.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v9 08/18] printk: Add synchronisation for concurrent console
 state changes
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

The syslog actions SYSLOG_ACTION_CONSOLE_OFF and
SYSLOG_ACTION_CONSOLE_ON currently run without any locking. This creates
a race condition if two processes attempt to toggle the console state
simultaneously.

This race has existed for donkey's years, and it can already lose the
saved loglevel, as shown below. Upcoming changes will introduce a second
piece of state (saved_ignore_per_console_loglevel) to be saved and
restored, which would be lost in the same way.

Here is a demonstration:

 CPU 0 (SYSLOG_ACTION_CONSOLE_OFF)        CPU 1 (SYSLOG_ACTION_CONSOLE_ON)
 ---------------------------------        --------------------------------
 // saved_console_loglevel is DEFAULT
 if (saved == DEFAULT) (True)
   saved = console_loglevel (7)
                                          // Race triggers here
                                          if (saved != DEFAULT) (True)
                                            loglevel = saved (7)
                                            saved = DEFAULT
   // CPU 0 continues, unaware saved
   // was just reset by CPU 1
   loglevel = minimum_console_loglevel (1)

The result is that the console is now set to the minimum loglevel, but
saved_console_loglevel is LOGLEVEL_DEFAULT. A subsequent CONSOLE_ON call
will see saved == LOGLEVEL_DEFAULT and thus refuse to restore the
original loglevel. The console is effectively stuck in quiet mode until
manually reset via sysctl. Oh dear.

SYSLOG_ACTION_CONSOLE_LEVEL also writes console_loglevel and resets
saved_console_loglevel without the lock, so it can still interleave with
CONSOLE_OFF in the same way. It gets the lock in a later patch, which
reworks that case to restore ignore_per_console_loglevel as well.

SYSLOG_ACTION_CONSOLE_OFF and SYSLOG_ACTION_CONSOLE_ON are only reached
through the syslog() syscall, so they run in user context. That context
is allowed to sleep, so acquiring a mutex there is safe. We also already
make use of syslog_lock in SYSLOG_ACTION_SIZE_UNREAD and
SYSLOG_ACTION_READ, so this is consistent.

Reviewed-by: Petr Mladek <pmladek@suse.com>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 kernel/printk/printk.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/printk/printk.c b/kernel/printk/printk.c
index b2cbbbe5fa43..df51a4fbf9c4 100644
--- a/kernel/printk/printk.c
+++ b/kernel/printk/printk.c
@@ -1900,16 +1900,20 @@ int do_syslog(int type, char __user *buf, int len, int source)
 		break;
 	/* Disable logging to console */
 	case SYSLOG_ACTION_CONSOLE_OFF:
+		mutex_lock(&syslog_lock);
 		if (saved_console_loglevel == LOGLEVEL_DEFAULT)
 			saved_console_loglevel = console_loglevel;
 		console_loglevel = minimum_console_loglevel;
+		mutex_unlock(&syslog_lock);
 		break;
 	/* Enable logging to console */
 	case SYSLOG_ACTION_CONSOLE_ON:
+		mutex_lock(&syslog_lock);
 		if (saved_console_loglevel != LOGLEVEL_DEFAULT) {
 			console_loglevel = saved_console_loglevel;
 			saved_console_loglevel = LOGLEVEL_DEFAULT;
 		}
+		mutex_unlock(&syslog_lock);
 		break;
 	/* Set level of messages printed to console */
 	case SYSLOG_ACTION_CONSOLE_LEVEL:
-- 
2.56.1

