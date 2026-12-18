Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797633051;
	b=Z+SW2eGHFnl9dA527hTULvzJs7s6LmroAxZjksxiXEdogxHqGAukt3/5b8UqVucc3XV7
	 V1XHKW2LBfwldGN6ClA51R7KD+Xi+mgewcPxcbki5ta8b9rHXefqwRs14IyFFpRo2kuBD
	 HkCM1E3hRfk1ITlUAwRER4Stnt1cdnkcbo48/GSRFNxYAU8goLZXCSLpa1kcWT4tBswKh
	 bss9t3IByDda7jUBZl00QyQQ9wXtisA1JuWd/8IZO1EWfpu0LHqW2mpFWqI1DVj3BGK5G
	 T6Uzv/vzaoKUYRzT2jfqTxxywTnzBmZd4w0IITYpag0r4xjwnC2dkArA2sMdR+jxXWw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797633051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=F+veUeLFMPbTPorAh6hZ0+doXClyGQi491we261vIo8=;
	b=HRbVpNiZxc3Kbb/ak20Qgehaq3DDVtqYS3xHf8KOC7bZRZKxbuXvDMXQe35nxWU/y7Ku
	 S/3GIP2J2nJwF1z8he1wJVLIzXNNhM1i8DHOdoGXDt35EnyMEGKjc0rNCQkV8nY9GQX8e
	 mPsGiXlGlWByN9v95w8YHI4nN2UzYD38ieMoMeGkYtGjp/z1AYeWD2/03yhfHjhbIfPQO
	 eIyiFpqH+0KCJRy3dpOzi6OdMWXWIZZSOoOFmGBb4rnnSMhyzZYCLiDyaePabGuXZsB0l
	 bi/d7nNn63n1O2jomnsB9YbTh372X2IOZbskY39nW8m/qXFDr7BEL4OuSbZJMbMe4kA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TAY8fqBi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EAB6606A32E
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:30:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3EAB6606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TAY8fqBi
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c567aacc198so419096366b.3
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:30:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797633050; cv=none;
        d=google.com; s=arc-20260327;
        b=sDM6yUvnhmlEhhvRGtfNKucb2AUT1epnTQ7peGyAG/uV2o2wlQmk3RzH626PQwJofd
         TweZRgFn5tFzJgqpDrb2+v8j/t5DF7+4kySDcmJrhqP4s7vpy4qnZrhepyyalxYB+8EH
         CpGj56pyeUrlqmuWywhKUZeYwQzAE68K/QVX9/AABhmcjYd0AqE1N1Y8OaFUxtFC562C
         LXFfl0ZXBKTxReR1+znqpgOd/XIEKHFAWSAxdjCH6xG9UQDs4vUxsOs6RNg+F3dQx9dt
         V8aGWyYxa7dGlszzaBy8U60zM3LPXRe/c3P2uaA+BBxHeC6QOjgFbk8md4880MCJ4i7g
         zvAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=F+veUeLFMPbTPorAh6hZ0+doXClyGQi491we261vIo8=;
        fh=xrzXvNdp2CXJj3hMDZLyqGAIjTyl+QyzLPIMOfw5jDA=;
        b=Hh5VpowtbAx7bku2FDlNewTlDfJD99Cfg26pEcUNrSIxZYJgvPHwXH3fb7pk+pMAVg
         7ACjLainVJ4skX9GG3pyO8IH2JaTSzCFY0OagLBkrXYwZB21OwsgihrlZAPVEGdx+Bvz
         /cvlC0B0RliGbNRI+UONJlBPMHGT7Ur/UT6vPgXzOLBgYU2QzuxARe2psX7Hcjw6aegx
         sHkVmUQhiUQ+bHnkAnO/i1p063WNea4f8A9pQ24UIU9l8bFHQvkXcdLyMLmyYSYOsA0l
         TKEOxhRfC276OcnNvAh10S96/HvDRqlthysC6aYvSLHAVNFwinldF1G3UTPvhi4u7lZQ
         +8pA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797633050; x=1798237850; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=F+veUeLFMPbTPorAh6hZ0+doXClyGQi491we261vIo8=;
        b=TAY8fqBiMBsFSkpNjIKVPK4Zv4rPVy1+mtrQtYGmwuNzARNDMSikFOPquskcxmn+EE
         FFH9Jka9HrzUjXVYmB4nUntapN2LltSumFiOgK3PARPxAtKWzCWDO/qZ0P8KQjV24vxS
         9lL1Yt+5hFOldTKh+6tRt2LloXIOwCC7pOZnDyxGEDdttn3S6kHhNNJQJfxriyVAACb/
         bqIMu7neIe5amEjuWc5kyaWZJ7iHlfTEzsRjnI2MUdzF5A0eIX6B/b0WRKAdzrcCplIW
         Vn9XEZXeKoMPBYpcrRNG0e0JC5eNzQJwQQiv493TMKbuxxx70ufFqyBdxzk6aKAjx+Qm
         b4nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797633050; x=1798237850;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=F+veUeLFMPbTPorAh6hZ0+doXClyGQi491we261vIo8=;
        b=sThtNxxyL8NemuU3NivjuFu5kthXnd/eFc/8rsGyOmCV34omq1hCovAxVuoqXGpqQj
         QluLO0C6IERobpxXS5KxbiviR7EJM8yLwYcmXL9wNTJXWN/zBZfJCjv6isR6ak7MbcnG
         VSoRUBM9SkmyrI31y6u2HshTqQm2g9GMZLyJrzJacDS5oa9zh8lIZMPf3g7VdZeXbbu4
         8E5KfTareraLOGVLUiBvoVWWtJBve+v/2LBQ6zjItzpFG62mBSqNmHWtGscyWoCtnbBC
         1zH6T3ToNmXdNdlRPgYaUTqSLrEOycOt+bb+fw4IE8lOjqvbxbJBjpStNpJiJfT0Wa82
         EVSQ==
X-Forwarded-Encrypted: i=1; AL+hErG5FjVbtZhXk9OQA50Y0zhQEjiuNbBx6tMGT3clQ8PNTB6WXmDckNykMLP+ORW/kpzYuIew88Ylex0EDHg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFDoihjMQ/A4LVC4gtFiJxFOyzOFtKujB8Xp+byGOC+6BGYk7o3
	+QI8tYbPtCoHU72PiCMFQtKplhtUtT1DZcOW2XQvb/jzojciKibR/EMUFIS9Ot0/MBLZJKNpKJh
	HQTEwBOzUaC7sj5J1aq72Oso1OjPsUxg=
X-Gm-Gg: AZFdTZeT0XgvzxpzMSkL/H87IvZMUysfIlm/7UPUfkSFB/qR220biz5lnVD3+PF36Na
	me7MlibGgmmTn0si3V2j6l1+qHKfAft4BozwyB0pIpapa6tqrPxuIAp6hju4XED2m2V+oehDzxo
	7R50XEMtFXaMmzAXItyQ+FZIVF1uYTHXmzgHFlVnqcQwAP3y8zXfJ2VAf9RI9Gw1WtS7spVxpRA
	S5TkW068wXBrWCefrfVAnUcWeTN6986HtHxcnUWKPa+eLB3gBPlxIFZ1KE2lDGBwIIgab2FfaDe
	Z1xDqTpROuyABeyF9Y7SwYVkLQ7FK0D4dA8oKuiDYaPimkEuTSu5KeFKM9PfHKwnlH9Z4P9dkAB
	vHsdG4e+MNRUn78BUpY5eJdzzRoVUcFjfFT3AOTZUthHiFF1Jr8Vl9OK5w8QyiPG5bK363UxDhV
	5oWwEo2Crr6IWFZTm1GS+YZ0jZ5nNjvi1xFHZa7yJZv+yFFOIr3R4QyuxXJ/EBGFaYwJ4N
X-Received: by 2002:a17:906:c102:b0:c31:8cfe:9a25 with SMTP id
 a640c23a62f3a-c56a35a26eemr500007166b.9.1797633049412; Fri, 18 Dec 2026
 14:30:49 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 14:30:47 -0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: tokenjunkielabs@gmail.com
Date: Fri, 18 Dec 2026 14:30:47 -0800
X-Gm-Features: Aa3M54pWPT3h34cUcZsOTtYkMiBUtc6mh3_6rq3ICK_go4b1TmEr_Om76z18KRU
Message-ID: <CAJdSjCwDoSRVo0zFYCURt6yABmnOgcGeTV1zd248-iGO8zzXdw@mail.gmail.com>
Subject: [PATCH v2] dt: dt-extract-compatibles: prune all hidden directories
To: robh@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From: Bryce Muhlnickel <tokenjunkielabs@gmail.com>

The extractor removes hidden directories from the os.walk() directory
list while iterating over it. When two hidden directories are adjacent,
removing the first skips the second. The extractor can then report stale
compatible strings from the skipped directory.

Filter the list in place so os.walk() prunes all hidden directories.
Explicit file arguments and the existing symlink behavior are unchanged.

Tested with CPython 3.12.16 and the in-tree leds-gpio.c from f9a8dc781b30.
Two recursive CLI cases failed on stock; all five checks passed with the
patch. The controls cover visible recursion, explicit file input, and
directory symlinks. Python compilation and git apply --check also passed.

Fixes: 8f51593cdcab ("dt: dt-extract-compatibles: Don't follow
symlinks when walking tree")
Signed-off-by: Bryce Muhlnickel <tokenjunkielabs@gmail.com>
---
Changes in v2:
- Correct author identity and add sign-off.
- Resubmit as a clean inline patch. No code changes.

 scripts/dtc/dt-extract-compatibles | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/scripts/dtc/dt-extract-compatibles
b/scripts/dtc/dt-extract-compatibles
index 87999d7..abc3fb4 100755
--- a/scripts/dtc/dt-extract-compatibles
+++ b/scripts/dtc/dt-extract-compatibles
@@ -98,9 +98,7 @@ def print_compat(filename, compatibles):
 def glob_without_symlinks(root, glob):
 	for path, dirs, files in os.walk(root):
 		# Ignore hidden directories
-		for d in dirs:
-			if fnmatch.fnmatch(d, ".*"):
-				dirs.remove(d)
+		dirs[:] = [d for d in dirs if not d.startswith(".")]
 		for f in files:
 			if fnmatch.fnmatch(f, glob):
 				yield os.path.join(path, f)
