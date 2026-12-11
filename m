Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014058;
	b=Lrg9me8zIDzM7K/ngjWi78OV/mQ+QDOxdUOGwuj7iQSIvkZR/kXFUa//V2d4ZQ9LHZDk
	 o/1Ub1mCToJwXqkn1njp1ti/mxdE1HMtiMGtIF9Jppe88V9Dl2/1pO6TvYTRFkVOsV8hn
	 QEU4e4iiGhxCFMgXLtg0tEGv6PpGDpiFygz0K5KIxhcIE7tBwSJ0qBcV5sw1YhuWUK67h
	 S9Rr1MhgnQ9tPezEekKHyjDVEVMXwWaBTmSJ0AUwTqU9erqMp4XkbW+Pcc7UOJMcUK1Z4
	 QkKK7kdvKtiaLrH3CxKkSpLdGSS4E6h5BupwDNnVLQQo/ScAI5x5/0Yvw2hxg+ujk+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=ex8TOa68e/HayWY9gdsBdkjW1vsjrVwYi6gqhUu1gEc=;
	b=hyM44VM/fOhrUC8YOJgWG6jRhxRv6zjLROgpykkDJAjDDgBnnfUnG2w/4gABf3xA4sT5
	 hDY0RAMDm5YxQkmli0dO6rBdPmLJ6RIiIo8bDIABaJ4TBQO+D//3jlVaWNvVR8irDYmIC
	 rgmRggeE0yD+BsVJs8AqqcptCxoQ3XdnSMOnfzh3wdsrxKvnlnFiNcAjKvSf9237UiWuW
	 YlZC1l7Ght9Rzcmnus6T/Z8aC28OPv8p5BfTt4spxTKBUvJeKsC95fg5o8QpPhSOwvaNi
	 5SnQDzEoGIdfpQGIhiXobn0cs4C6M66reHeDBVyhwDlrzNAs1vq9HEs4CbVebsqa8Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b="v/6VOyJn";
	arc=none smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8657606A334
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:34:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8657606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=v/6VOyJn
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so9503537b3.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:34:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797014057; x=1797618857; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ex8TOa68e/HayWY9gdsBdkjW1vsjrVwYi6gqhUu1gEc=;
        b=v/6VOyJnPMKf1RjjYEzptzf5OKGL0RD1yeIrqRjKlXKrLSH0a8cCKMAgYWTBnfVWTl
         MH1KxBN0eDLwvHkJImQcG0eLP/jLdUpJJoxR18OKLdU2FRXtNf80MhdfHeBr93XWuOyy
         OocDCRzU+IDvDMErE/6rEJin5yZtEpITKNTMI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014057; x=1797618857;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ex8TOa68e/HayWY9gdsBdkjW1vsjrVwYi6gqhUu1gEc=;
        b=fsA2XWPgKy2CeZlpbfYHTHlm8HWLZwzOt0n/DjtpFBmfxQRr2fJjL+zrDYzswIAtiY
         qasCfyD980eeLcJWZ1OX3PoUEc8CsWI9NrR3did9b6WTjkO32kZTmEuqUDQ49fy1u99b
         bNVNxfV+lOtO59Y+1WgUKBFtI4+vnNqBESFNHTiq+SnOSfuWMlTY+9Rtumj1ZjFgM1Ph
         cM67siWoRGegOg910e7J5ClYIoOQfvE6m9VzVxpPYByUkyJDPwLQHW9+Mnkh+OskVnGD
         wnk3yfbzZJbG4PTQgQtj6dzoEoFDOaGY5G3FMSHnpuc2nnG2BJHJW0GoClsIjwb2BuQ0
         yfLA==
X-Forwarded-Encrypted: i=1; AL+hErHxmAWX3zSBJoUHDUdwvNxHvAfsS+Fi2N1A+9a7AyKaFhR7qRQ3eCq3qmF7aCCUYAGOJCksaW/gUL5cFZo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEo25g4sMignNAYo336ZUI7nZTcK6ine5/6Zjmaes2F2kpkrq+
	+fYVQtuONfyvR9+Yg+pOE6YKiH7x3M7Rq0kjfoszCEjpfYyVFCSRSbFJczqShL4Xxho=
X-Gm-Gg: AZFdTZflqC22lRNFeQNJ08Mq3zWezXPamppCt/OETeInjB58we/qWNxxsbpHHdHSIXi
	TORUMv+cfx9gEXXMMCf1ApKqESVn4xFjwCeQGhL2AIFqoEAKKDmYowax3l7KxGCnD7Oa7WcbCUx
	Utr9SwpkyfJg+2sTAUVGgPCKDgsVEqwAVVpbpDQGmkcRRCyB5wrkAq7XySZhYZVGzBuM48HcZyS
	JZmKIfd6dpENUIA2bEaBTQSnX8qieKaD56mlR8CHNPR2ET3kpN3LSbvpi7RvC5Fn/dGJ4FQDzEF
	X6Htj6Po/+N3ZXjcn0i8JXIbbOJ8P1QiXL0uXpFQf8sd0vSSVjBCzLGvSx1gdDFttXtk4DSUVR6
	cqc+WRNM4fEQ3lH4EExGtIqou+1JKYlrwIRoJsaT/TXR6vjPfrskW8j8PULK6eFIfRum+eij4TX
	WQ2p+VP96ed5d1jHRZdsB7JPjowki90I2/2TowfKAxOB/ClmmXaaWu2RAtFBM4rvORulD/ThjmU
	sbaErdpmoM454FVIPi1YOIaRwO8i9oAb9Z3UF9bM6uOMMTkacUnnAqVIwuyy6h4ZV6Sx0Y+2ECQ
	jfhy/lGcbxyuffL0vbZOpdWZL7WzV5XSd7A93seOJi70Ddvu6q7s/lTlIoR3W5bksXP8NQ/Myao
	cOUN1j3ZskDXcJp4MYgv/o+Y/z2BGvfHAsa13PDNnCCGCtEVt0A11+WD3xTOH5vcJnLG/bpVw2n
	wXxcM38hx6FO7sKQixo+uTN5+nJwV19Q5QOOOu73b50r/z1QBCwDs9/F4AmkImRzED35dxm0mXJ
	izj2HHGgbwFxBtIGjY=
X-Received: by 2002:a05:690c:ec7:b0:8b4:dba5:f12c with SMTP id 00721157ae682-8b75ea9953emr21353627b3.28.1797014056744;
        Fri, 11 Dec 2026 10:34:16 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75eb959a9sm13793167b3.20.2026.12.11.10.34.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:34:16 -0800 (PST)
Date: Fri, 11 Dec 2026 13:34:14 -0500
Message-ID: <cover.1797013080.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/2] docs: filesystems: proc: Document the nbcon flag in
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

Document the N flag in /proc/consoles, and while there, fix the example
output and the description of p, as John asked.

v2:

- Take the example from a boot without an early console, so ttyS0 keeps
  its p flag (John, Petr)
- Add a patch rewording the description of p (John, Randy)

v1: https://lore.kernel.org/r/5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name

Chris Down (2):
  docs: filesystems: proc: Document the nbcon flag in /proc/consoles
  docs: filesystems: proc: Clarify the p flag in /proc/consoles

 Documentation/filesystems/proc.rst | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)


base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1

