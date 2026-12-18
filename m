Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632050;
	b=A6u4Sj2W+BwQfgEgbBQAaofbbMrlcWPrdnZCJeLGmy1Bmal6r9NtrqowIYafFBZrNGYe
	 Yu1w0SgNaYNUn1oKIzn4P6LnNRBV2atNMNF1SnSPs0Ds4I7B1GrAts4hLw4c9r74vw3t5
	 ra7w2WVvBPxzJUyNWxFwJvbFSHPW8FMnc1XrPB+F+Utx2sMCz+KPbNP7AHrxB1o3AmrxP
	 l/yPUjALt9/RolNNh8Ecf9qCTw3M2mwfvG7Z5wNdN94nmvyhgWgR/ucuKkrbKGrshwxKC
	 oVwVbvuL3Mw1l6KhF0s7+U32zcFv1fQkR4exa+udeoBqhDuRo8YXAvsyLy04+bIKWcg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632050;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=Cwz+ckTJQ8OrD/a0pbHOh7WCfAEGba7DPrY96l+BXx4=;
	b=Owquf8jSkQZpG7FRdCRZ8A+r3oAmwXB3aSq4Owlokpz+yLjmibg4UMc7C4jNQjb04MvY
	 2GmAh4FppWRE3+sLgxQqTkZxJevDMpoFrCyirnyQzR2eAtS7JRAO8lvZSwRp9oSxz72v8
	 oTFV9F1ZuuW0MYqeoBtR2Cf3PSwvRikyuknnATR71i8bf9Qyi+I4qunj9+IFiJQSJ8jOO
	 WidswbfosUyfQKKTc+SPY426NSw1QdvyxYJf4lQZQ/m8wUNA3C5G5608Dl5yNWVrlGZvw
	 rqdBvn1gJIFx3dzW32BlMA0JBnFdnDFtvS38yPKlP4esE53L1OD1ROr/SguRvlAeiRg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT7Bmef8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6FCA606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 22:14:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6FCA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eT7Bmef8
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6bb06dc1fd5so2770460a12.1
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 14:14:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632048; cv=none;
        d=google.com; s=arc-20260327;
        b=rdhCo9z2c/66Te2cGUeSY9R56AEXEDAMg1u6Fe5hGphvKqiQ5vJ203cABswGi0P0BW
         oK5e4DAki5UyfM6+R3B+LA8ukAekDVY03ANOLrjqoSVHk2MTYUqqi79cn099WtPPA37L
         UJVAu4fzER7YxqRdE8nAdgi6IcURxkxh0YiQ8bK7xMUuRf/KvxFy57ucXpYGxrqfkSLZ
         doA/jOpIgP5XrlJm+B/rt+h9LcnDCFXBgk6cizWkZCTrnoM6WPbe+pL3zsWP4rDN1Lzg
         Za4VZ9bdbXoG+Y8UnpDxcV+qV8PyATjU/XfruIMDrKPL5E9zTFBU5PRs94tlwxbVjoSg
         aN7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=Cwz+ckTJQ8OrD/a0pbHOh7WCfAEGba7DPrY96l+BXx4=;
        fh=3EUy1CMhn924pK1NRXyObzi93WsQDymasljOIO6RzsA=;
        b=X7Bzq5N42ZtL43tE+Z260usa9s77xqJ8YBofpj87E3reJ5oIZSwcPnDDeywXzbPyUe
         KXqIrOqfrPaNR4KjOjA8uBYx13QV0HP6i03LV2Qn+La8KLHM3PNT8Y4T82Eiz40ouO9i
         mYb7XPDsyOdr0F7hSBvtVMgoWfGO9bSJaxsSzGJR/8qcrxjFw5Z1ZcBYWgwAmHiG7rx+
         97xR8HNAzJwDmj3ExAiZPeEK7oSBzT3PWy5RapGNEH3dNnYkH5moYCh7CxN/u68+emVy
         cVyDY6by/DAAQcTYFQlky16Xtm/+ie5Oa6qMZ3aHgXElx7tDhSJhQFfQWfpQD5giioNo
         6p3w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632048; x=1798236848; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Cwz+ckTJQ8OrD/a0pbHOh7WCfAEGba7DPrY96l+BXx4=;
        b=eT7Bmef8f3zZBOGoJcxIu41Sj98NYcDaIQEtJuj1YIaUeWu5CC9djyJ6bFn/GcfX6W
         cf7tmoHmz1ohhbsFQ5SV70OpMJO+5iyBglgiyJ6Zxi8BeiVNzEgMhXVwvmvoT1qDixBj
         QydyhYRFFEX7tTXNhgVyhJzhO5svxT7vWqlZ1rRx7jtRz568tmUodz7hHf4fJAoSIT59
         DQndRxyWMA7mJku2jS166W+8+3lp+sFalcunhAFxsV7+bf+IMSJrPQu8ct3kwhq0eEqw
         IGfUbnTMq2B+LwlXrGgBatMNmQNtIZoCIQw8fgHsUYUE3r7VBmXF6ZNSL/qGftBSQdw7
         u17Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632048; x=1798236848;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Cwz+ckTJQ8OrD/a0pbHOh7WCfAEGba7DPrY96l+BXx4=;
        b=WGhGQmHx+k06gZQxfS2oJk+tZYGsKpSd1pLxLDp/fhLduefs6H5Wsbxq4Qdz1caLOw
         +wjz9k8MD9qYcCP5x0Eudxpkkyr4Bx9ypnFXpbGIYnHn791mx2jOmFRMLTDLIXDrGWSP
         xG0NSOenB4cMAiQWMP4cwo/U4bK39HkMRS+6wEyMoEVJTmnE3EZdaTG7N4JBuHBf5MTx
         KywFCLlvCryMu9bpN0Ym/d2C5xb8p3jFHzD1D1TmGo44CNyVbobnaofuxs/cEDoOSgmk
         XkRXTOOX+KaXijEB9/V7HAz5vEjg5Zi1ojLDKzTmLbVe8VSoHJugk+VibcMDPGXGfFg9
         Gulg==
X-Forwarded-Encrypted: i=1; AL+hErGetxsY2/Gq9P5WjOL6NX22EW8LvC9VcLvLLYzDiKIzFpPJ+z3hMGW9ggcPjPcSuqsfrustUOM1klKqm+U=@vger.kernel.org
X-Gm-Message-State: AB4q+uFXrclQBPKaTAR6jFykfo0fKXAr5kv49mdArF1xoAY+br5Rp+fh
	bzwQ3rb9iJIqGx+2a8J4HEPsqXu9lBcaBkeH/qVfL8E+0Caz7EkXCeNy1dNZTSPhBFwgPO5Tgue
	Ah7ahVRkO8LsErPoeaFow5QcJo1Z5bvI=
X-Gm-Gg: AZFdTZcD8ivbqW9QbA5jSpRQYkcmD/eq/cIGobp0YvhrSgcw5vWfcBD9NiuFgLkI1PI
	tW+q5vTaaTM6kexxPrTHt2W4507Gfg3QmexEeEFCinscig2oXqtQt1HZjOi13SOfvLaGdV8rEt3
	KR36ASIBQ6DzbxsLW9GhXnqg422PIjstmh145rgsn3GOaO53bbceEookEPHhmBWSHHvbi19h9n+
	u9JVFkpBzLH17TPZGkN1VbchUN4Q9PW3Ejt/j5Ex1gKooFM4ZV47GpcJVzom1DLLirtMeeW1HUp
	7hNmyxhvkfngx7Dx1RoBuwMFvVgwd2gZP2r11nrmkAdEQj5kD7Ie0o39Hn/7+CqHBFoAz3h24qS
	j1k4/MbvWXZial4GU4j4iL1vWZa8M/6wzm73UN1vPpeVgABpiqk9B4KGnEHBns+DWbajnWy0Wki
	ACAa8mnLRt/ffLKnJhWhxqh1OngmJSZRMjkW2x9dzJLgBUJi+07ePoKF+YHuxcl0vFn2eZ
X-Received: by 2002:a17:907:3e9e:b0:c52:4eb6:3a76 with SMTP id
 a640c23a62f3a-c56a36de6bdmr549395066b.24.1797632048066; Fri, 18 Dec 2026
 14:14:08 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 14:14:06 -0800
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
Date: Fri, 18 Dec 2026 14:14:06 -0800
X-Gm-Features: Aa3M54rpfcqvrELYaNw9TFuQJp1eyKz_-gKTPLh4I0L23jBJgzjZl9I0vNrm4Yg
Message-ID: <CAJdSjCzo_ha-xSSHyekDxwHe8Q=F8O9vKGgZn9bZ1x2a2C1vdw@mail.gmail.com>
Subject: [PATCH] dt: dt-extract-compatibles: prune all hidden directories
To: robh@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The extractor removes hidden directories from the os.walk() directory
list while iterating over it. When two hidden directories are
adjacent, removing the first skips the second. The extractor can then
report stale compatible strings from the skipped directory.

Filter the list in place so os.walk() prunes all hidden directories.
Explicit file arguments and the existing symlink behavior are
unchanged.

Tested with CPython 3.12.16 and the in-tree leds-gpio.c from
f9a8dc781b30. Two recursive CLI cases failed on stock; all five checks
passed with the patch. The controls cover visible recursion, explicit
file input, and directory symlinks. Python compilation and git apply
--check also passed.

Fixes: 8f51593cdcab ("dt: dt-extract-compatibles: Don't follow
symlinks when walking tree")

diff --git a/scripts/dtc/dt-extract-compatibles
b/scripts/dtc/dt-extract-compatibles
--- a/scripts/dtc/dt-extract-compatibles
+++ b/scripts/dtc/dt-extract-compatibles
@@ -98,9 +98,7 @@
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
