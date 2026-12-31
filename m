Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798679957;
	b=CKCx0Upryqm9R0i8Lb6s0vrR16MFKxff0+4p/f1Qxh+fOs1z1bbILu/+U+T1j6hSgv3v
	 mBWOAb/Pw1mYj189KPTRG6umtDm+VpHZLLm4NZ3bZyNyjEw3mgJ/v+Gm6lJQu9XjZklbW
	 2C45Y7T9/JD7MS1n1+GIRzgfF3yXxxdVYTQvEJTuFaDHRc2c0udFP0aeExuOa0H26n/OH
	 f7suI7a75FAMwoLOkgkH74QF3b8rfzt70sOFx7rXoziFZOAUg+e9geRU3MtyBDfOM7tFs
	 hfJRqOS6GcvKtJYMVqPq9/LqgN0U1MIzgltzJvpVEn4uth9F+dGY4e1aafRV/ZCH/aw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798679957;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=rT6LdPBRY6nGs2RIJjk7q26HlSEGgRtghyyK6k47K2M=;
	b=xKLzu0Q2CHYQKKFv2mwAJwDOCfq+zeSRGkvGRoa4WhBmbeZ2hhjB+1sh8y9nmrnJx9vn
	 pTKF0MopfUq43QItvYkc4Ne0ewohZAxgSo+Jaj9uAsKd+hM4k8F+zrlyerGKGwcyJu7fG
	 Qd7gR2+/dSKwhx9n0zE6u6pyT/v2u4Slr9E4IbJCG/6ZD5XVQp2Sd51ZQVixOy7B1b0vt
	 ORkv50lAw6NH8v3bDK/czjoNlBoLM8WadIpmTXA97vS/NtlCGOLNJdkkNSUmvMu8lwQl+
	 mrlydG+NWDmixhAl4xnr2dhXv7V47znvKxdvYNd6qWJMRDL/QO8uVZTPN+ArOHcfbTw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=drpetric.com;
	spf=pass smtp.mailfrom=petric.cc;
	dkim=pass header.d=drpetric.com header.i=@drpetric.com header.a=rsa-sha256 header.s=google header.b=XK66nnif;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.43
Received: from mail-yx1-f43.google.com (mail-yx1-f43.google.com [74.125.224.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41934606A31F
	for <linux-kernel@vger.kernel.org>; Thu, 31 Dec 2026 01:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41934606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=drpetric.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=petric.cc
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=drpetric.com header.i=@drpetric.com header.a=rsa-sha256 header.s=google header.b=XK66nnif
Received: by mail-yx1-f43.google.com with SMTP id 956f58d0204a3-68081eb31cfso5945289d50.0
        for <linux-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:19:17 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798679956; cv=none;
        d=google.com; s=arc-20260327;
        b=SKMju9QX4WgndkUQJ4jcJDDRDpaejgZ7XMhXqAiwdek1TL3pcu5FCRWJ0NuxKOQZ8h
         yn9To4ZYzeveK/JBCE9wPfOcNM28dk+CRFO62dGhG1ANe0F5XOisASRMajE6PWLSGG/c
         XQYrivr1oI5aDP8meOWCJXMDr14Lo1cOG2xg+1+QtplDGJIAG+Mfg71ilvp1IJ1Zv1r/
         vCtTWPZ2QhIUhMv2wQQtkO7tN71BXn+UduKRP+XZBmxIiCPyyI2FejmfSRnRvwX/vh7Y
         BS9pDL1c8OITRGFdLcHp1WRMoNVsJAFo6DXYgR4ms3YpkfyUNh6tB7etyhN2mXvvhTjX
         Kekg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=rT6LdPBRY6nGs2RIJjk7q26HlSEGgRtghyyK6k47K2M=;
        fh=3BlrdbZkw/bCzZYBsacabbmlBDjp3aGZ/ZhmGiNR8iE=;
        b=oSeWIIqroJA5iVMAen2W3ylZ64MI/O0S2OI6yilDxSKmoQmLwgrE5uD6AAL3sfh653
         rAi4izu8/MgFBuaXrgfHr3S4OE6dWhaTULY9PRsVKCh8UOj/1SUdn4CA5cY6VHOuojt5
         4uMpSSqWKgJmu9pcbfzp+pgrNL2GlmDeysfwJ/0QzuFCU9L52dUzjnSl6fkf8uswedyW
         AOdx/quYSOgjJVk0B8s57s33qByyFGbJtVQW5V+BwoUiZISaKJP+yqIK+aM8T8u8Xymp
         c6bhrYxLdBwAz6ty269HZGXQxFvSKxoMzTdD4DAMGqTXOIFZlTQCCWw5xHgkK7wktZ0Z
         fkKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=drpetric.com; s=google; t=1798679956; x=1799284756; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rT6LdPBRY6nGs2RIJjk7q26HlSEGgRtghyyK6k47K2M=;
        b=XK66nnifbEG30wWZs4jsiS1HQJmhjrq1WinEtDHqLhqoYgrPw2UwkQNMw4f5n1Hoju
         7wSrSIigts2T0d0eKWjCWAUgRNOWleKRBqmbcmmOpJ9wep0AoD57PELJtMMcU+ednLwE
         P5b4x3Z/OgQiPbdOUGvw3WTPuKRvb/x8ufq3qe4jExERag4a4LGbSMVpXefcW0On0cuN
         tuaQ9y7w4Me1M8cNW54b15UXEG4uLnC5HOdi9GRiUvtwy5ZDFi9u0gECO+TjwOCUhgr5
         VeUspVg+z7eJirq+f8bS+akURGR2b6sVVDBPLFXy0fMyQMn26hH+/eyDzzFNwvYiVC55
         /tEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798679956; x=1799284756;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rT6LdPBRY6nGs2RIJjk7q26HlSEGgRtghyyK6k47K2M=;
        b=cMhZV8bZCvYIX39MQiPYceFmawqBKkpP3R6yFQIKJLhdfCth2FGZXf027T8z400iIp
         yabX9ciVJz2X6FJ6HCUL0cpiAS8avPyH84ZWvVL/PaDOXASPOyfcE0HZ73XFmFY+rOeQ
         g9aQLfRz30p3x/1Zk0omXK5oQb8WLZK1UG5iPgwTKGEq0MIsg7F9U3O2yqu3TSQ+0+kH
         zEWDkwBC4NPL3MUetDnbXLI8mZUmGVNF5jWZ+H3oI/iPWyQ96XROfbzqhY7Mu8sWRSCV
         /lszZDZAKg5NRu+CHge20mnWBg0ygEa3sQYS9iQpN9XMeWRT8q4k2VeA++gQHyvrr0ly
         RALg==
X-Gm-Message-State: AB4q+uEE7jPvT675AE5hFYXKmMz13Og+kRf2DOAYiHLv1hpHaFX9g3Kl
	9nEf5xzaQy+942vQ8eiNXn2D8WT7FND7flZQPZVoO9JQqqD2Rsm94/7DUznwo5B77xnIGZWWgvA
	ThxAjqB5eivS7pQqHEFN0qXeSRKl9qBZE1pAHK1QA1Q==
X-Gm-Gg: AZFdTZf4yVQipEbRhktc3gBZm7ESWeVhkYcw9ruy7se6OCMUJP1FqVZUhe3o4QgdVhU
	6Jk5IpQ1rVYhIyijnzM+8pfcrvj2k36UvNKnzeEFcI+yJZZWKH5twUxYxzAqXGdg+auBW70O6dP
	6k+3RSUHWtytvy9fnaWf+iwo8wTjAdZ6G7RYftRZ3z7DIZCoWXYIwAUOtEipe9X5WELs/N3SFLW
	vs0xousgic4MYHhlu4Vb9WG2lEAyM6i28/hfXQ35eg3HbT3oXa73d4VjYH2cPXi6rGbofmBgQ2Z
	Utb6/NgbatIUKmJB+EWXuIIqB5uOf/JLvGy6v4iGGuLCW7lMOVA3W66m2pBusK7y97wai8e9yYk
	8R8oELgLXyX84BOyYTdHRFW1Wq0oLMWaM7kfC7PdYz2RB0TUXdNyTfU0D8V6iv80aPgwhg9u1bO
	Mtc7PUFmvuIese56Z+MJFTx4Kb8iVOnJCBe+OlXofUYyjeAbJ70hdIZlqj1/yDVnBlno6uxgowW
	je3ZECzAX27TuRoGx2prB3lT8KsGUA4sQ3wJ3siJUyOpvTwXkXpcysS3LkcWGBvyj9KSrx3GuOQ
	EQNcYzRkumBEKPWcduTwKMuElqCyMyOU05LWenQ9t5eczpBM0xoMVW/3XusA0zHbQwTS6gd+3S0
	=
X-Received: by 2002:a05:690e:168b:b0:681:f6ec:5020 with SMTP id
 956f58d0204a3-6820eb6afe3mr6208407d50.72.1798679956204; Wed, 30 Dec 2026
 17:19:16 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Vlad Petric <vlad@drpetric.com>
Date: Wed, 30 Dec 2026 20:19:05 -0500
X-Gm-Features: Aa3M54qTwprT6Nd3oX9bNWhV-UVanqYe6XC_Co7AvwNTEL3omFeUhN7vdY896eA
Message-ID: <CAJuH0wCpN=QLvc-XeCst4ZKXCug0YWRMdvNxs+nttQnoT3P-BA@mail.gmail.com>
Subject: ext4: silent zero pages in files written near ENOSPC (7.3.10,
 delalloc + dioread_nolock)
To: linux-ext4@vger.kernel.org, tytso@mit.edu
Cc: linux-kernel@vger.kernel.org, jack@suse.cz, libaokun@linux.alibaba.com, 
	yi.zhang@huawei.com
Content-Type: multipart/mixed; boundary="000000000000dafb700663e3cf5f"

--000000000000dafb700663e3cf5f
Content-Type: text/plain; charset="UTF-8"

Hi,

On a nearly full ext4 filesystem, some files that were written successfully
have pages of zeros once they're read back from disk. No write() and no
syncfs() returned an error, and the kernel log says nothing.

This is on 7.3.10, which already has "ext4: record writeback error when
discarding pages on failed delalloc" (CVE-2026-157504). The symptom is
similar, but I see neither an error from syncfs() nor the "Delayed block
allocation failed" message, so I think it's another problem.

Setup: Linux 7.3.10, built from the stable tarball with a distribution's
config; x86-64, in a VM, on a virtio disk; a 300 MB filesystem made by
mkfs.ext4 with its defaults, and default mount options.

What the attached script does:
 1. Writes files of 3 KB to 900 KB with buffered writes until ENOSPC, and
    unlinks the one that failed.
 2. Deletes a third of the files, and goes on writing; six times.
 3. Calls syncfs(), and checks that it succeeded. All files still read back
    right at this point, from the page cache.
 4. Drops the page cache and reads all files again. Some now have runs of
    4 KB pages that are all zeros.

With the same script:
 - nodelalloc: 25 of 25 rounds clean
 - dioread_lock: 25 of 25 rounds clean
 - XFS: clean

So it seems to take both delayed allocation and dioread_nolock. I haven't
found the cause, and I haven't tried other kernel versions, mainline
included. I'm happy to test patches.

To run it, as root (it overwrites the device):
    python3 ext4-full-repro.py /dev/vdX ext4 -

Vlad Petric

--000000000000dafb700663e3cf5f
Content-Type: text/x-python-script; charset="US-ASCII"; name="ext4-full-repro.py"
Content-Disposition: attachment; filename="ext4-full-repro.py"
Content-Transfer-Encoding: base64
Content-ID: <f_myavlbxl0>
X-Attachment-Id: f_myavlbxl0

IyEvdXNyL2Jpbi9lbnYgcHl0aG9uMwoiIiJGaWxlcyB3cml0dGVuIHdoaWxlIHRoZSBkaXNrIGlz
IG5lYXJseSBmdWxsIGhhdmUgcGFnZXMKb2YgemVyb3Mgb25jZSBub3RoaW5nIGlzIGNhY2hlZCwg
dGhvdWdoIGV2ZXJ5IHdyaXRlIGFuZCB0aGUgc3luY2ZzKDIpIGFmdGVyIHRoZW0Kc2FpZCBhbGwg
d2FzIHdlbGwsIGFuZCB0aGUga2VybmVsJ3MgbG9nIHNheXMgbm90aGluZy4gTGludXggNy4zLjEw
LCB3aXRoIGV4dDQncyBvd24Kb3B0aW9uczsgbm90IHdpdGggbm9kZWxhbGxvYywgbm9yIHdpdGgg
ZGlvcmVhZF9sb2NrLiBERVYgaXMgb3ZlcndyaXR0ZW4uCiAgICBleHQ0LWZ1bGwtcmVwcm8ucHkg
REVWLW9yLUlNQUdFIGV4dDR8eGZzIE9QVElPTlN8LSBbU0VFRF0gW1JFUFNdIiIiCmltcG9ydCBl
cnJubywgb3MsIHJhbmRvbSwgc3VicHJvY2Vzcywgc3lzCmRldiwgZnMsIG9wdHMsIHNlZWQsIHJl
cHMgPSBzeXMuYXJndlsxXSwgc3lzLmFyZ3ZbMl0sIHN5cy5hcmd2WzNdLCBpbnQoc3lzLmFyZ3Zb
NF0pIGlmIGxlbihzeXMuYXJndikgPiA0IGVsc2UgMSwgaW50KHN5cy5hcmd2WzVdKSBpZiBsZW4o
c3lzLmFyZ3YpID4gNSBlbHNlIDI1OyByID0gcmFuZG9tLlJhbmRvbShzZWVkKTsgTSA9ICIvbW50
L2V6Ijsgb3MubWFrZWRpcnMoTSwgZXhpc3Rfb2s9VHJ1ZSkKZGVmIHNoKCphKTogc3VicHJvY2Vz
cy5ydW4oYSwgY2hlY2s9VHJ1ZSwgc3Rkb3V0PXN1YnByb2Nlc3MuREVWTlVMTCwgc3RkZXJyPXN1
YnByb2Nlc3MuREVWTlVMTCkKZGVmIHB1dChwLCBkKToKICAgIGZkID0gb3Mub3BlbihwLCBvcy5P
X1dST05MWSB8IG9zLk9fQ1JFQVQgfCBvcy5PX0VYQ0wpCiAgICB0cnk6CiAgICAgICAgbiA9IDAK
ICAgICAgICB3aGlsZSBuIDwgbGVuKGQpOiBuICs9IG9zLndyaXRlKGZkLCBkW246XSkKICAgIGZp
bmFsbHk6IG9zLmNsb3NlKGZkKQpmb3IgcmVwIGluIHJhbmdlKHJlcHMpOgogICAgaWYgbm90IGRl
di5zdGFydHN3aXRoKCIvZGV2Iik6IHNoKCJ0cnVuY2F0ZSIsICItcyIsICIwIiwgZGV2KTsgc2go
InRydW5jYXRlIiwgIi1zIiwgIjMwME0iLCBkZXYpCiAgICBzaCgqKFsibWtmcy5leHQ0IiwgIi1x
RiIsIGRldiwgIjMwME0iXSBpZiBmcyA9PSAiZXh0NCIgZWxzZSBbIm1rZnMueGZzIiwgIi1xZiIs
ICItZCIsICJzaXplPTMwME0iLCBkZXZdKSk7IHNoKCJtb3VudCIsICooWyItbyIsICJsb29wIl0g
aWYgbm90IGRldi5zdGFydHN3aXRoKCIvZGV2IikgZWxzZSBbXSksICooWyItbyIsIG9wdHNdIGlm
IG9wdHMgIT0gIi0iIGVsc2UgW10pLCBkZXYsIE0pCiAgICBoYWQgPSB7fTsgZnVsbCA9IDAKICAg
IHRyeToKICAgICAgICBmb3IgbiBpbiByYW5nZSg0MDAwKToKICAgICAgICAgICAgZCA9IHIucmFu
ZGJ5dGVzKHIuY2hvaWNlKCgzMDAwLCA1MF8wMDAsIDI1MF8wMDAsIDkwMF8wMDApKSk7IHAgPSBm
IntNfS97bn0iCiAgICAgICAgICAgIHRyeTogcHV0KHAsIGQpOyBoYWRbcF0gPSBkCiAgICAgICAg
ICAgIGV4Y2VwdCBPU0Vycm9yIGFzIGU6CiAgICAgICAgICAgICAgICBhc3NlcnQgZS5lcnJubyA9
PSBlcnJuby5FTk9TUEM7IGZ1bGwgKz0gMTsgb3MucGF0aC5leGlzdHMocCkgYW5kIG9zLnVubGlu
ayhwKQogICAgICAgICAgICAgICAgZm9yIHEgaW4gci5zYW1wbGUobGlzdChoYWQpLCBsZW4oaGFk
KSAvLyAzKTogb3MudW5saW5rKHEpOyBkZWwgaGFkW3FdCiAgICAgICAgICAgICAgICB0cnk6IHB1
dChwLCBkKTsgaGFkW3BdID0gZAogICAgICAgICAgICAgICAgZXhjZXB0IE9TRXJyb3I6IG9zLnBh
dGguZXhpc3RzKHApIGFuZCBvcy51bmxpbmsocCkKICAgICAgICAgICAgICAgIGlmIGZ1bGwgPT0g
NjogYnJlYWsKICAgICAgICBmZCA9IG9zLm9wZW4oTSwgb3MuT19SRE9OTFkpOyBvcy5mc3luYyhm
ZCk7IG9zLmNsb3NlKGZkKTsgc3VicHJvY2Vzcy5ydW4oWyJzeW5jIiwgIi1mIiwgTV0sIGNoZWNr
PVRydWUpCiAgICAgICAgYXNzZXJ0IGFsbChvcGVuKHAsICJyYiIpLnJlYWQoKSA9PSBkIGZvciBw
LCBkIGluIGhhZC5pdGVtcygpKSwgImJlZm9yZSIKICAgICAgICBvcGVuKCIvcHJvYy9zeXMvdm0v
ZHJvcF9jYWNoZXMiLCAidyIpLndyaXRlKCIzIik7IGJhZCA9IFtdCiAgICAgICAgZm9yIHAsIGQg
aW4gaGFkLml0ZW1zKCk6CiAgICAgICAgICAgIHggPSBvcGVuKHAsICJyYiIpLnJlYWQoKQogICAg
ICAgICAgICBpZiB4ICE9IGQ6IHogPSBbaSBmb3IgaSBpbiByYW5nZSgwLCBsZW4oZCksIDQwOTYp
IGlmIHhbaTppICsgNDA5Nl0gIT0gZFtpOmkgKyA0MDk2XV07IGJhZC5hcHBlbmQoKHAsIGxlbihk
KSwgbGVuKHopLCB6WzBdIC8vIDQwOTYsIHpbLTFdIC8vIDQwOTYsIG5vdCBhbnkoYW55KHhbaTpp
ICsgNDA5Nl0pIGZvciBpIGluIHopKSkKICAgIGZpbmFsbHk6IHNoKCJ1bW91bnQiLCBNKQogICAg
aWYgYmFkOiBwcmludChmInJlcCB7cmVwfTogQkFEIChmaWxlLCBzaXplLCBiYWQgcGFnZXMsIGZp
cnN0LCBsYXN0LCBhbGwgemVyb3MpIiwgYmFkWzo0XSk7IGJyZWFrCmVsc2U6IHByaW50KCJvayIs
IHJlcHMpCg==
--000000000000dafb700663e3cf5f--
