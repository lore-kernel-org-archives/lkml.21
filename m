Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014060;
	b=zhWMxpuvzh9thBy4qgUzbDePqsqWl1lfSr/df4XKzf3L2JoOtDFtwFsIUHXLbFAewo/Q
	 hK2AJmBUqMUuxot/zXClZuXpiLPGD1teugf5iqe4+sL9swRneL9WA0SKp0m3eSrqRsMxV
	 0Df+AdF2pIn24tqaQvhP4tOuVB7ayoqo9WhPq1ZDj9YrUKTkF1mxhRGRk9lnaMkfrKOm8
	 7G/dGntYIhhN/x3d1YB5DWS1pQECa/HwShWzHa8YJOJd4arV/TchfsvGQ56zGt0GcV3nl
	 pltI86dLxPRhLeTekNNdOmGwyyNNdHjvo03FSsyChLj/6uYqJtxlrbtZbpcnQnuMU1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014060;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=6XesfEIcIIXYF2Aeo8TaDKLQvUL2uX/vbH5wQlnZH/Y=;
	b=jHl/vvpTp7YmvZl7SJqxtoJ7GjJfcGvwmMpXD+mVPYY8nTGZKbnRsoduZ8vguZrl1CPD
	 UgpK1WyFWA53FT5is5MeyUsBGjK4nt5g3ny1HIX1ssm9HD7MgsTdFnf/PEb6grBAqUHm4
	 luKHccuNKp5ZHiKEviX9/VrLxsxFRjV8v3lKnVOH3aWu6fzXiY4WkF5IzwBW35BB1rC1O
	 VGAM1AJpgrUxRHL1wnobb4S3RolB4FAPvZSat1klKPDWfp2I97YueSMyH84mEKFZlL9Qb
	 yOVapJCDCE1A+1eg77+GXo04Giv+nbP4hYzGWS3pxyPcc25H//H4G5rx7TzjoJAm2tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uAiRM9dY;
	arc=none smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CE3C606A696
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CE3C606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=uAiRM9dY
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b4c685c751so10421277b3.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:34:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797014059; x=1797618859; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6XesfEIcIIXYF2Aeo8TaDKLQvUL2uX/vbH5wQlnZH/Y=;
        b=uAiRM9dYdmRb8i8sJWqNfvonwncfGMu6S4WfZROBiEEnwpgy5RlDMmjT5GsrS8F6TW
         3wHsnxDkb1Y8pCQwvuDnxaW1B34RUjS0icmBqc6q06y0jhqUvE/DHzZN7OJJ29bn3Ryq
         f+wF15xjIq1g0Lg2pUjmPqbJddLC8rD0i2Hn0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014059; x=1797618859;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6XesfEIcIIXYF2Aeo8TaDKLQvUL2uX/vbH5wQlnZH/Y=;
        b=fk5430xz3rejRYjyd8fpp8oAgVMsDY8EVzlv/UNcpaC4Fb4Su2NaAaZtprVsOUQEqh
         DwFOQnWYpzO3us6dD/oD9YiWf4vtdlgS/gVAeTejCETtqQr6ZnYowISnhr3D1Tv9s9Wt
         GIrOWwephsF3KDmCCC9qyQt9PrZOLiKHLO2Gqby+YbttI5nrGb13nwGo/NsRGAuf6o/J
         jIc7OzJ1aM7pTWmxr18jea06Offi00ia8UCwPZhKRs14sZS0Ft6hvGrR0RtdiVnBganx
         M7WxC2wFE/QWOTHz7WQ9KFe+NnHqlhXW0tIBbv2uY2qS9vqcPDrx8U0bZ7/oxJAzd3vZ
         v6tA==
X-Forwarded-Encrypted: i=1; AL+hErFlkKXu80Jq5EKf4VgDEVm+RWheClLKUL9oTXydoAz6KD/R+5w7+FKCzyCHH9tvKBE98RkWr099vVPVpJM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEMqanxJOJG30pnRlxrZ0qm80vrN8TRxq0li97uKmYOPRfSfPi3
	jQ8D47c+y2ZvpYDkwKzTK3zDGa1JXofQLGHxU8kldMr3Kjd1ibe2bMz43E1iWPBbCNA=
X-Gm-Gg: AZFdTZeVnmXqMOjepPdMRmq0IZEsBPbH8HyT1BihObQqK0Zyv0qQ//msZDwfoERIyzN
	hY1ZE484DZYFkHSzYDQfL3pTLcwU956YPmpRPw3j44N3R4LhcZh//lsHFYtWZPHH/ypw3ZCmN5I
	hnM8yVeVG/u6boaWLHnaCF5i3/dEGLBMLau+ln7Is77/a1nAS6F2G4lqJyfTlcLmybRAYFEb07V
	x5x7+0wet4+PXPXqTKUNLkuoBKYp22EIuHC2Gl6hCsxNLGpKuZlSnZ/lMEOb5GL86xdocK+qi8w
	uCcV9sNobEqLp6I148LFt9TLDs5z3dVSaaXG8Qmadrf4fLEjJNaYkrzqFHDr8I2fx5Xda/gjrOx
	4llb/253fH8LUvGnCbyggpk3D0C/zhGCxIfXEhs3o0o6+6Tpsx1/oS71chGN2Zg+9J4wtklit7d
	pOG+VGQwU3L1CwCLjvItcFRzoPu5NaY2i5n9IVHr8I/VhI+OVov5OYs3kcawrxfU4cKmfd0xu5t
	Dkd7bGDT1IiXiUTJI6pB+2TLTDM5lrRkGFJebw2nbCnH0ii5QRCcH2SMVDWBoWkOkiFfn8qMSUW
	FAXSucJG1YBFHwtJwXCessf8lXT1mJJHuImYll0eNbnwQdI0tsVPc0tfPrm/Yps479zVEr8pbnh
	gnDwEBP+KIezlQlz549ewMkS/sMMizRxHFeGo3yub3TCZeWM8EtfoVelW/E60+CK36KvekY9h6m
	X2PO+zdf3QePaEQmYwYLP4X2IPH5O5pobVhqFMEBudiBrgaTbSechhMEMusD3S7bJ952lk2lvE9
	q19VNfKpAl74wISCdM=
X-Received: by 2002:a05:690c:6608:b0:8b4:ef8d:88a9 with SMTP id 00721157ae682-8b75e9ab039mr15737117b3.12.1797014059457;
        Fri, 11 Dec 2026 10:34:19 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b75ec101cesm13872807b3.40.2026.12.11.10.34.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:34:18 -0800 (PST)
Date: Fri, 11 Dec 2026 13:34:17 -0500
Message-ID: <1de6ae907b4376064c17eb9220b0de395baa4e25.1797013080.git.chris@chrisdown.name>
In-Reply-To: <cover.1797013080.git.chris@chrisdown.name>
References: <cover.1797013080.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/2] docs: filesystems: proc: Clarify the p flag in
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

The current description doesn't say what CON_PRINTBUFFER does. The flag
makes a console replay the existing printk backlog when it is
registered, and register_console() clears it on the preferred console if
a boot console was already registered, which is why p can be absent.
Describe the behaviour instead.

Suggested-by: John Ogness <john.ogness@linutronix.de>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 Documentation/filesystems/proc.rst | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index 1afa607a2152..fed07ca3263c 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1686,7 +1686,7 @@ The columns are:
 |                    | * C = it is preferred console                         |
 |                    | * B = it is primary boot console                      |
 |                    | * N = it is an nbcon console                          |
-|                    | * p = it is used for printk buffer                    |
+|                    | * p = it replays printk backlog on registration       |
 |                    | * b = it is not a TTY but a Braille device            |
 |                    | * a = it is safe to use when cpu is offline           |
 +--------------------+-------------------------------------------------------+
-- 
2.56.1

