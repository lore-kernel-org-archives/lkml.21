Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796797588;
	b=Tg+vHRFSS4YCTzKZyTIkgagXzA3OAv+P1xyzIRXxwd1Q/omtEU+7U00g5Z2n8YWC399W
	 gHlzhvOYnfCzTBsEAbjEUYdJpoFKydldnYvdJzxP6ptXWgAzZm9cW0yiFPJ83wuWMLti1
	 esFoaSq3RmYrT7dQos+G1YcAJRSx/s8pyzDyAfotcyToBqBW4fXpJodz83kwziUTDyykW
	 z62QDQTY/wRDbmAKdGTdMBSgPHDuoxcKv6ljJHAy7XAx/lAg4rqhXOY/TNCR9foTTTmj4
	 1GeaXaWXERMXCIMP0vf7cGFZ/LusrnHI2PuUFHGSnlvhYAGX2BIGsS5+5HbQ9CgPj+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796797588;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:Subject:To:Cc:MIME-Version:Content-Type:
	 Content-Disposition:User-Agent;
	bh=FZufmeG2DjNQRPk1pFVKmf5e130g84t8WDFEbdWHV7w=;
	b=Bzi6Smwuaq7spbgi9cuYxMR6BYTlAdsw0pvs17v/JqG/IB0oHl/F0uF0HAKYQerlTEOi
	 zFz0hfHnePwbx0xeTO6H7TBiXoEPqc7QS9aVbiZg3PY9hV+PlV8Z7gV6pFeJoJJHurfpE
	 nGxdp+6/4QRKgD/AETGcNdnznyOsA60f8o8z0iyPFYFPyHvoUcW93i8q+NGjGfbHIay1F
	 pu6xuw/KI64caQAlKl5h3R4irmg0hJ6uDl59vKILxKyRLAF/0ZabbMjq0kkNU2JT8kIf5
	 MAtjDP19TxerQjjF394XLkEQTHHqh4UupfAc4yjFy8aPgW+vbyVzDpDlW4SpGgQf4ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bCuf+uBg;
	arc=none smtp.remote-ip=209.85.128.171
Received: from mail-yw1-f171.google.com (mail-yw1-f171.google.com [209.85.128.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06F14606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 06:26:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06F14606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=bCuf+uBg
Received: by mail-yw1-f171.google.com with SMTP id 00721157ae682-8b502b9b702so7355347b3.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 22:26:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796797587; x=1797402387; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=FZufmeG2DjNQRPk1pFVKmf5e130g84t8WDFEbdWHV7w=;
        b=bCuf+uBgS+2EM/bpGPoqIvo9dFKdwP4oNnWF+gYRYAU6BYfghGyhMpVPecjdjwStiZ
         6V9c7ZIwdfHH/1x/0eyxT4l9byBhPJBLB45QtmKl5Zu8h31/0rUnHYJMaEy5a+NLrV/H
         vc/LNwFgrh2NlQjN5Bj6e9hzVcAn64IDhzrYA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796797587; x=1797402387;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:message-id:date:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FZufmeG2DjNQRPk1pFVKmf5e130g84t8WDFEbdWHV7w=;
        b=zMnDKkmaw3I8TlQ8/XA01slP20b4jk2+cGicMNVmKYJivENwppYFXQXwQzlLLTtyr3
         WNezHpGt2DNdxrOmCPOOJQHwyIiAwJwtj46Vvq5evlINDwU71uDGRW+iDv+HQoQEJDPj
         B902gYar3ykv9quVaT3cWOSVJv4a1lLaTHNjlTfAJbjGCWtSeUA447ZFFSGl2ZXw5OPf
         Y2gygT8ZQ1e+byDEPgsD7p+Q3Mxt1+rz76PuBdrBIkYX3G4m95cu3IIvep+THW6Ki1WZ
         2ZMDS/Qm4RWBKEIKyQH3VqGAuU23WI91CIRJa9IBjUxK9xCX/bajvtzr9jH8PdVubNW2
         o7AA==
X-Forwarded-Encrypted: i=1; AL+hErETu95bWTPVIQ4+oPhmWSMphbBmkPWVfKGq+QLkoxvJX8638ILpTacHUqcVwOR1XWwty2W81WS4/X6d65c=@vger.kernel.org
X-Gm-Message-State: APuU4Z+g/RT9FCVUkdY5thsmTw32hsi6lGNB2u486Up2fONh56lnok4A
	FZ4BNTLTVYv07x1aoeCvUcS+8YvJ4Ei9rLAdSFm/JBPvhbACmiZJVO8UCRUis1cIy2I=
X-Gm-Gg: AZFdTZcxCLVDkYve4LTLD6NSVzOATgJGVF3132hySvbtntLhRQMN6pDIBbc+p32ycif
	EOGpg+eSq7enbLzoubIlTxPxkoFkQtunJMl5NnCTlciOHAwhSV0yuo0zgoopdTQKY625y0Rr9YD
	B/cIXPFbsa6dWc4k46Rug+ooqgC6/BglXkOwxA+mM04J0bWktblYcu44uSmM4PWZSaiN3y5iX6b
	FBQAULW8P1GO0FhdwwHMsSGsYfsJo7wyzjci/MaBzcOk6cK9vnWpUBHY6VQ1i/zNIlzQQVx4g/X
	U7GPPm83eZ0ddWb6iyGpUyobJKL+iYy5Df8FW25/Vja4kgeE8Ka9IcIFJmGrlzMZwSzOyXMHdQe
	P+lzs3UZaMbXAAhycPd+fUz/x1+3cpHTmFDW2DiAX0CWwzkS3c4zK2Ral2eeAeYvZwOxyvPKx7D
	MAMinZvcTeRM7rHudKwkWxZ+5sQQpICNzyO0547pAXcYoEoEq8QhdwaLUNh4dTeZuVfgLtkru6s
	Tv/JUWUPLI3aWNCu9mNtUXPK9Jtocj+HUm+vme2mb5mBMofCQghREDje7awLHikv0YePCrottD8
	LOJ9GKYBswgJvTuXl8aAGxHV15IgtMwQyGTQKx2UpW9L81kNKgxSegem1lFyvosXpGPwf9FMHJt
	3jYW8i+tSFRg3UNWr+r0sXh27OdDXcN+/fLWz7zZDNz64xClDpc9Lf7vrGFAOH6MZNNN5Y+DkQH
	aMdUWorcmWVMxy7H5Q8qWrtL+xh9tp6q6kgFdwrCKL7Z3KLuJMI1nPLrKl0CZEVpNR9M4DBmesa
	50iZVXJ5dna3dKzg98=
X-Received: by 2002:a05:690e:1909:b0:67d:b8a9:2569 with SMTP id 956f58d0204a3-6802daddb48mr656099d50.86.1796797587044;
        Tue, 08 Dec 2026 22:26:27 -0800 (PST)
Received: from localhost (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadb6a3sm910875d50.9.2026.12.08.22.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 22:26:25 -0800 (PST)
Date: Wed, 09 Dec 2026 01:26:22 -0500
Message-ID: <cover.1796791543.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 0/2] docs: coding-assistants: Tell assistants to search the
 lists for an earlier fix
To: Jonathan Corbet <corbet@lwn.net>,
    workflows@vger.kernel.org
Cc: Shuah Khan <skhan@linuxfoundation.org>,
    Randy Dunlap <rdunlap@infradead.org>,
    linux-doc@vger.kernel.org,
    linux-kernel@vger.kernel.org,
    w@1wt.eu,
    sashal@kernel.org,
    arighi@nvidia.com,
    rostedt@goodmis.org,
    tj@kernel.org,
    konstantin@linuxfoundation.org,
    ljs@kernel.org,
    laurent.pinchart@ideasonboard.com,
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

coding-assistants.rst currently does not tell an assistant to check whether
a fix has already been posted, and thus an assistant that follows it can
end up writing a fix that is already on the list. That happened recently
with a sched_ext fix, which was applied and then had to be promptly backed
out [0].

Patch 1 changes the procedure's steps to "#." so that Sphinx numbers them.
Without it, adding a step means renumbering every step after it, which
buries the actual change in the diff. The rendered page doesn't change.

Patch 2 is the real patch to tell the assistant to check for prior art.

v2:
- Use curl against lore.kernel.org instead of lei, which is unlikely to be
  installed, and document the useful search prefixes (Konstantin).
- Use b4 mbox --minimize to keep the thread small in the model's context,
  with a curl fallback if b4 is missing (Konstantin).
- Fix a typo in the patch 1 commit message.
- Carry Lorenzo's Reviewed-by on both patches. Patch 2 changed quite a lot,
  so Lorenzo, please say if you want to look again.

v1: https://lore.kernel.org/r/cover.1796704776.git.chris@chrisdown.name

[0]: https://lore.kernel.org/r/20261204093507.424049cf@gandalf.local.home

Chris Down (2):
  docs: coding-assistants: Let Sphinx number the bug procedure's steps
  docs: coding-assistants: Tell assistants to search the lists for an
    earlier fix

 Documentation/process/coding-assistants.rst | 48 +++++++++++++++++----
 1 file changed, 39 insertions(+), 9 deletions(-)


base-commit: a0ead7121d71c55e27bf89e312f26903315c3864
-- 
2.56.1

