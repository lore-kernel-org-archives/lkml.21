Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014059;
	b=ZZjRIu9U9r7jKian39TTSHXKPA4BMYqyCeEw8UpZct1cxlH4eZu+VlEsWy5ujKRLJcgy
	 8A7NarDFQMiMbbquetB1JxBvojMWNm7Z0uJogncSTAjNOIPXrCYVs/i7CJ3btylMxAevJ
	 C5Cp+aX+Ty7e4pHEgbSwXftSpmFq2Kh4ihsU6sP60ljqXiDzZNenAPSg+cZ4gsGdYy0sb
	 WXO6N33Cg+A2+fM/Hft5hnJZzc4sMmxHv3Xlj4bUKbUq2cEOEnLo2quRxvP0li8b7rv5r
	 cHHWOwB2QaywK3FkZ5VIvu4ohFcAOzjk1esT9U0Js7bvHO5smgF8ArhXjR+BjY+iV7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=Hs7OFyeJha/XDwRp002veTm8jbN9exuKeHQCFxPhrIo=;
	b=HbVPnhOclc0IOaRlXbn2JRXDX6XLTJEqRORm4h9eVskmwU5m1JkaTLAVwKiPKHCFOIAi
	 +vnNzhcTeWHcf9/q3tFFVCxI5frktsvBMk5zL68iKlNjcXE27Uupn9o6WARqe4L9FhBMt
	 Vcy1rQd2LZ3kGiXm2npi5C6mMCsptSagwSSvXthGluwWcXq+/X7sCXXajK4peHkqkf41m
	 unvIKknoW98XE+LuwaDHZmZIS/NeTs7ygjVMg08Wxq2NPfda8OwfaKc9fSMLqLC4m2xoS
	 h91IVo6NZlweJrJ4sltzNmPgo/Nv4zZ86a+B4P9uE0UK4uBT7dHKrEafUsctkJuezmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=f0Nlzr34;
	arc=none smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83548606A682
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:34:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83548606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=f0Nlzr34
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b335eeb340so12576967b3.0
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:34:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797014058; x=1797618858; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Hs7OFyeJha/XDwRp002veTm8jbN9exuKeHQCFxPhrIo=;
        b=f0Nlzr34jE+BOHua1tGnOIhKqJyXxO6eillnXYuu4WvTXWg1O7CeD6GVPpDGwDf/+K
         m+f8UQNIGu8QWb4/mCDH5Blw8/U7ng8vcanLiOu1V42jK9+RlvPhmIRdop6vXc6Edwxa
         p7qbC9bcXtwmtTb67m2Ggm+R3bUp5x5V5/Z6o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014058; x=1797618858;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Hs7OFyeJha/XDwRp002veTm8jbN9exuKeHQCFxPhrIo=;
        b=BmvtbwbD2mVq1X2AX6gMFgwyLHJpUBpJn7QWyMh6dXgZacG2ksJ012f8Qel2qrAaKH
         fpl2uyDaFkpUReDiUCzCJC49AlU7grXC7NA3UhgUF2VmyWqW9qHjGZtjLw0tQ90aOgyp
         O1HAml6g19f8yAfVGcHgj2wKHyEm8CIjHC+kHnKvFEiOFD894nGagUS9F86DEBcaciqP
         E6xgxTqisa1RRKq4Bg35WFvjbiq4jaEkJePzqV38HKhTdAiVr1fvBpALJb/Nx8YYJ/Ec
         KpYrp5CJuDYq2NDbhjQIwUX9nUTNuw7pSdUIm/7I9XQjiEeS9jvuJOoKHKu7pHd4BzKD
         sP3A==
X-Forwarded-Encrypted: i=1; AL+hErH7rPBJuyu5ISYm9C4XX91g3MyYtYZEKz3a07WNJb7grMsQK/Q9POzvrxRWTdzoo6gT3hfJzR4C/I2g6q0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF0XR+gqgmsBB3xXSpgMy1Ss3ZJfsdE6hKSRW7bVUAdA9WIYNbl
	pAZ7AevtmMNfMGYla1ptBeou/Y3GwxFaXJfdFov/T8Est283eRsy51p5xZoIAhYhHpQ=
X-Gm-Gg: AZFdTZd9ew7SfU906aDZBFlG4qGefjR1GPQE15FDsL9jLPQB0sHCwjbykpsq92QYrq6
	EohqmbzfiMMJUbxo3Knf+ES5Xdggzig5t/9I24vY/2V4HIgBXRFcv5UmdmuyynXrwjLFf1qIcYZ
	HoSTm1rJbq41Ldlqt4CXtyFYFa/ASi5hDNfr4b+tPFb/t3zl8hkxjIJqaEpN6W2JEXAISQtoObL
	2yXVzkAUqFiusSPs9DlFajGPIasECyyzxzR0vIaxKZ1csB5Dz/PKktWCXLkRPLxSqxSQSOlY5j4
	NDJrgtAQf9/BJB/24XJYQmwctkI55gvbIBE9zMHXDdNEepoYebZNo9BdvBloG4y2fKi61x9clwl
	z+cOsL0/ccUlCBlxj9SItb4cqQss0pPNI6/0zNKjV1p/wCzHWm0Rp7UbWY19hNjZBJrQq0qR1hs
	XNHU0YDrgoHWDMXMmDO1TwQHO3yVtijByZPy6lycdmilYJOkTxXJzZg8eKRNIVvJfMyQ9kqzn1i
	9dsTJmD4iVCQ4h7N5kUxyS9LJ0e4VWoqrB3ct7UE9ThfjblYIpl8iBuHizl1VSzir5gcMkO0OX8
	SlL3mRHo/wh+ufG5DgNWuACcqPGMfadEIvfHuhrsqZOe98SErpvRrx7ERbxQcjwQZJ+ayGsn65X
	rmCBpW/inIP4KDxgDf0uLMlvixWpJcf4K2KfVdaENyC77mzDLC0JdvSHg15KQ6tCjGLJIEGIOU2
	GFzuBYX3D6iIF+l70AmyImYF+h35hLYjUhkFOwF43odYrQTut1XN1lxMBHwUs8lrZwbsrwunkc3
	yrf8POygqKnBNb9tsEhdGB9fU4bU3vtlSojUTOl
X-Received: by 2002:a05:690c:85:b0:8b1:3707:86a7 with SMTP id 00721157ae682-8b75eb0b915mr21353187b3.83.1797014058138;
        Fri, 11 Dec 2026 10:34:18 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec1ca10sm13803287b3.44.2026.12.11.10.34.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:34:17 -0800 (PST)
Date: Fri, 11 Dec 2026 13:34:16 -0500
Message-ID: <503f061c416eb822b051dc2e8607954970c8c6e7.1797013080.git.chris@chrisdown.name>
In-Reply-To: <cover.1797013080.git.chris@chrisdown.name>
References: <cover.1797013080.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 1/2] docs: filesystems: proc: Document the nbcon flag in
 /proc/consoles
To: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    linux-fsdevel@vger.kernel.org,
    Petr Mladek <pmladek@suse.com>,
    John Ogness <john.ogness@linutronix.de>,
    printk@lists.linux.dev,
    kernel-team@meta.com,
    Andy Shevchenko <andriy.shevchenko@intel.com>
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

Since commit c83a20662dd0 ("proc: Add nbcon support for
/proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
console, but the table in proc.rst was never updated. Let's do so.

The example output also never showed the spaces for unset flags, so
replace it with what a current kernel booted with "console=tty0
console=ttyS0" shows.

Acked-by: Randy Dunlap <rdunlap@infradead.org>
Tested-by: Randy Dunlap <rdunlap@infradead.org>
Reviewed-by: Petr Mladek <pmladek@suse.com>
Reviewed-by: John Ogness <john.ogness@linutronix.de>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/filesystems/proc.rst | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index fa7a468e8edf..1afa607a2152 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1670,8 +1670,8 @@ To see which character device lines are currently used for the system console
 /dev/console, you may simply look into the file /proc/consoles::
 
   > cat /proc/consoles
-  tty0                 -WU (ECp)       4:7
-  ttyS0                -W- (Ep)        4:64
+  ttyS0                -W- (EC Np a)    4:64
+  tty0                 -WU (E   p  )    4:1
 
 The columns are:
 
@@ -1685,6 +1685,7 @@ The columns are:
 | flags              | * E = it is enabled                                   |
 |                    | * C = it is preferred console                         |
 |                    | * B = it is primary boot console                      |
+|                    | * N = it is an nbcon console                          |
 |                    | * p = it is used for printk buffer                    |
 |                    | * b = it is not a TTY but a Braille device            |
 |                    | * a = it is safe to use when cpu is offline           |
-- 
2.56.1

