Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796851611;
	b=GSRocYZlf3xvxqVX8XjtzAUyqDRP+ZA1hYhI82TnbSKBDxZkgImv5zwjg2Vj6sUsEftL
	 eyh6SpWyfWKB6gLiX3NuYbdEmdthX0i1y0HApHK71hwqNsMbTVdLfaXyWolJNGrgr0uhS
	 ZVTofwxTb/hDg2lHy00rn/cVYVoLMEL6+xY2q/zs5BZRhybu0gRqV/jKSrCJJzCxA+ulA
	 /Yxf38REaYVvBlpCGzjYY18a7O7/AJCxoDJWM5vVqGJSdEB3BrfAHjWPB6oG2xEISA3LD
	 AY77P1OrALJzhmO0PJa9LlCiKUa1lgq+0pJc3fNVO6Nds1Q74qOS0bCdjn5g7UiTyQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796851611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=0D3uvmwfSuLbCyr+bWZTO7wYJbUYkXf32mHdBzjJuGs=;
	b=zzoxMhRH60cfRMOMuuWNDhkInn8/z2Jjl7iMErHR0S+5hpi3/OH3jVBnxr2/fksI7aEd
	 WrLnqTQ7FczFojhwvbccaG1vHw8hDsWCzYzDTkrOaCTPFFfX0yGobmWD1XHcNwNU95urY
	 rO8geJsIzuQO4oDv25qNS9E8YmAnu9OPWzlUs+fzZv0HNVTIp9Gb8+u4VE7hh2RY0hLa6
	 zlojphKnk9GCWPKoH50cLuVefBDbo8LBH3lhbz944BhEXZhkhvP6+lQk1TCTDMrx2eEEy
	 PTsguTLZVGdJM4SuU3bWIrH43Fg/kPvdec+6DAgPWENgnr8AInZf7iKwcPep6n7AtaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=c+qLVruz;
	arc=none smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F643606A323
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 21:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F643606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=c+qLVruz
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-67db8985419so1852805d50.1
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 13:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796851610; x=1797456410; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=0D3uvmwfSuLbCyr+bWZTO7wYJbUYkXf32mHdBzjJuGs=;
        b=c+qLVruzN7zrqh3fNk5EsVVhkDe2P7D9jtuO2Qk2E4ZuI6weyhMX3Ccr3fbnS4Iie+
         cOX99hbcum0w2ciiA/nnzNZMPnoRfblVGi45WJtJJivtuf9ohtw2frXlccBRww3exNWX
         zlGpMMKpp6WnCGgSFJjNKc9Bp0KPL0TmwweEM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796851610; x=1797456410;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0D3uvmwfSuLbCyr+bWZTO7wYJbUYkXf32mHdBzjJuGs=;
        b=x/GoOJ1VZ/xv32LktA2t8FxQaLiO1ZnbMPw9kVATDUkfNjIkgUCryFntw0Dxxzfsty
         UWJbTbVzHERyIMbpZQ7EslCxx5DAsR8GAkl/gRhrX9iYtHf579DUV7gAyO64UnFyyMS0
         Qr2+O/aO0tKUEFXQ4liddDQT0LKf2tnTzYSwOaKsM9oKNAPsGa0SXIi/6MdwblbC1g0N
         B4DSqYRiFnbm8XSRfIQ5xh4L4Ki2YWSx/MBxROi1dS+gHK9WRZNXUsNrgWzGZsadbNV+
         KL2BUt/5goduZNnsGmg3ly/MuXt2Kb4rNDQuw9/sZYYlWFiXa9zbavBFZZMun89dJxAc
         rsYA==
X-Forwarded-Encrypted: i=1; AL+hErG+1PxkamP1cMRh8Ras3xlwL/d2ou2ASOj44Ey3NeLsw75xu+Ka48p8cNsBHuHjdcqCz8OwB+VahNXGU50=@vger.kernel.org
X-Gm-Message-State: APuU4Z96Z2ejuzK10q37fASGoURqXtqModiyr23ucrYI0miborxs/k0t
	iQgVpwYbaWf/YXblqRSQnD84zVP3Dl9pY5ZmPSQtqScxTVDOcR1H1NuDKtra8TZ0V88=
X-Gm-Gg: AZFdTZd+gE/9+HsaQAA/muyB1Sf8Q1sOTTgriheegXGqtIKQ9ySIulP7YScuSdhtMd9
	+QwkxQeT3CQGXFmkOWYjj/7wFf56BRB8r+A5sgjZ4r3J0fsaA4IrbcRLUKmv7KgsatT9pfoDMUl
	52UsSYoKn+tu87xAw9KWJzHTwVXSRh9DGk1qrqb/n+cd2DK3cwWRI48JK6l7nNLWbz+m2CUwFDe
	5zRHxB7C9FfiK0+tWkQ3xRmEHtQztrPRt+pHf9645HRQcCZFwg/2zFYX+5UNphdyELmG00TEnz9
	RVigf1vlsPxa3ec3eaSAejycBIGF91Dj8v+2+ht4gOQLx8hSn0bdRkC8/hcMJh/n8GefLUuCpPY
	zdK/W99RtBfrNYtprfwqcb4E1SbgnCLuLhJn/oWIu73jZ6ngl/ii5Q6LnXuZzlVNnXf1TIGMfuy
	Ed6VHrCVVwc1OWmHKOYiRCoRD/i0ITfWONp6wejIJL4iU1ss2W/wrMixdFnF7heiIERbVO4u6ch
	ZWFKlGztnBIyAAjMwmC7uVzm5MdVM0KViFVSnjmjn9Of6aoRfE0XOd5YG6wrABH+7JTKAM36Y5C
	9AB8hk67VSfB+OOuh6cpshfbGbQ+RlpwlTI3sAjfZpH7V5Ac3fnUzSQQW1Gy2T81XJ9DjRp2ftK
	YBcmyFjlJEzFSI6tQEOyo+uJDlgrzv1r0AWswIVyA6UFzpaFf4W4mD7PbyAi4bFHYuK08IfMq95
	ojHmec9nsKZg9CbnHQChvTkN5SK1cYT57BdPrbz74qejgo1VjlQ/e5tc4/2YgjbF2J0v3TgY5zK
	kDUQsEcpKuzBjHXBxh/
X-Received: by 2002:a05:690c:92:b0:8b4:d584:6182 with SMTP id 00721157ae682-8b735b7a6d4mr21740897b3.41.1796851610369;
        Wed, 09 Dec 2026 13:26:50 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366bfbd7sm15472897b3.29.2026.12.09.13.26.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 13:26:49 -0800 (PST)
Date: Wed, 09 Dec 2026 16:26:48 -0500
Message-ID: <5d391311830fcf3c9e6043b6c10e0b9371b987d3.1796838655.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH] docs: filesystems: proc: Document the nbcon flag in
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

Since commit c83a20662dd0 ("proc: Add nbcon support for
/proc/consoles"), /proc/consoles shows an N among the flags of an nbcon
console, but the table in proc.rst was never updated. Let's do so.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/filesystems/proc.rst | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index fa7a468e8edf..7286f02369e4 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1670,8 +1670,8 @@ To see which character device lines are currently used for the system console
 /dev/console, you may simply look into the file /proc/consoles::
 
   > cat /proc/consoles
-  tty0                 -WU (ECp)       4:7
-  ttyS0                -W- (Ep)        4:64
+  ttyS0                -W- (EC N  a)    4:64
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

base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1

