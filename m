Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797595788;
	b=d2cOr2HiaLq6BsCQN+cwVN5pSJWwUiB3ifsGFP5t41EmwvS6/sEMXvcxAJuVfRPt/D4R
	 2xnfFLYae1eMDHAIVWqXRbasJgCavM7EWjek0lLtCpULoDBMSt7vjyOu2ENi42YHmtTTo
	 KMovh1XEUNl4jbrx+OKmbJoq0PejqM19kD/M+BkXbm+8qchTcsWB41vHfeAbWKxoOiDPK
	 NvGTYxlO6u+Ecsrv2oxFE1eqnOktHwG9y3Zt090mptrtdaw6EN8hB2boa/bf+xF8zjekG
	 WGESycw8cZe0Fi0uE/q07JVdu9rXvHerEygCLjK4dfEVvouHbbQXhoTRU8ydAu1Hqww==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797595788;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=TRg0P0VIKkU16q73snmO6CIdLhG2sbE21+hTA5NfIjc=;
	b=VNM1VtMgxviNCIAfQj4RbgH9FOKhqYII/J87e1aKUFNFX4/vfHosQNNc7I0dVaj/h/Zb
	 alIJ8d5kaICOXUDx5T6ftx7cv+i95aWwaJN16MG1wNRNWJMgu5OeoBdYwCb6I66BBYX+0
	 wS+OGBJHR4oY7sUFLGBmuxlks0wEPXrZnkPpFm/P7IMroi9jTAY7kaq22wL26FzKrz+1w
	 r59Vq9YUA5zvDhz8f0h860doQmuj8erc2nfdZh30dmukQI4JM3vXeJlvYiDP8r9B1i3t9
	 bD4g+Ce/nZQ/qrX93HtKM43N7umsKIEGFQWFm7P9gCF7DQcWR+m/Zxv9KDYEe72HMRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QrAP16T8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.222.47
Received: from mail-ua1-f47.google.com (mail-ua1-f47.google.com [209.85.222.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D414D606A32F
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 12:09:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D414D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QrAP16T8
Received: by mail-ua1-f47.google.com with SMTP id a1e0cc1a2514c-97ca72f2cd9so974317241.2
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 04:09:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797595787; cv=none;
        d=google.com; s=arc-20260327;
        b=eM5j13TO73pFFOCJJsod29o0cm5a5LNkbTeSFmxYL51v+GYHHMPCvDPhZbWbP/fYBA
         fPpBnxhrjyQE6MxIhvMFiybU1sMxx9KYY+5gC4FD0tjJgdlqo+IRFFJOhLVAOr7c47AK
         Ti2QjhXFS1A+IChxQRq5UOt3AlVVEE49Op5kiot9HNPAizoyT+VFAR8b3bF6Mk+BQR8L
         MnxMXRk8yKrqMk0xi3lUCVVkLK1SOeHWg/QYbWCU6BmQ8MQ3E6Lk5Bal8a1cUafM6Anj
         zQR2/2b0LzvkJaREVc69qfpyBGhTkmd85hLmWxoiZTj5mrKXr0ecnvY6WW/cOBexFZ1y
         po3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=TRg0P0VIKkU16q73snmO6CIdLhG2sbE21+hTA5NfIjc=;
        fh=XY0ZsWuRf1QZPn7pl7Zb5jHg92LEOsks6lxpmGcKT74=;
        b=LAG/AttiZ6JnagDPeQpQECmsFbjU7q/QKkWch+59bxZjxyH6wBMoPIYmmtLYbQv+uR
         1nbHlrjTHQtehVXQITEm1IHA0iTruIp0FcK/lfSy6h448d/wCmjm7cs6lkuYhqH/AHqf
         dEE2VSaU9UIweHsB+MhuoaSyswD5JRFY53iAbPOrupNNByETOqZiasRtiJ+35Agx4Qcs
         trNLIBt30QJ7jQjP9HI9h/ufYfSsedp+RTldpMdCrE2DJXdjcurS5R/v3YNYch9/juTh
         vwBqKWavV4m307WG99deJOjtMbJYHgjyqmKp9YqUUBKZUSxO8XrgHvF3g5AMShLoyZLT
         TEtg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797595787; x=1798200587; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TRg0P0VIKkU16q73snmO6CIdLhG2sbE21+hTA5NfIjc=;
        b=QrAP16T8E1gohzfuZI2u570CK59FyTqbQdHpgyF4HO5LteSmtuM3MkiGXBcj5Nyemx
         UaQ/YUsJ8i3XWDDVFK+4Ri3afdXF/TX6ZmcUveobylcZz87AAMIK5th6ScwYkORZ+XKf
         Cd77FeHZPIzXo0HaIhP8A/0Klk1X9ouOhSiN17JjRslVPggXNyIKFfXme4/lHXpZSo4H
         3Sb/Gywi+BOd9bFaqvX8Je7b5vUz6lgvDn/QxLlLxS5b7FzOqC2hQhLejZQIevEobQA+
         DdbBNRQmBavw44bWtAVzXHPdu1v1o10lL9m6pdIIAAZHNpIduEcqqy8M7rkwYutz/lyf
         8Dfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797595787; x=1798200587;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TRg0P0VIKkU16q73snmO6CIdLhG2sbE21+hTA5NfIjc=;
        b=EsRdliYIhS1rBA9vXRVb0m8qSkP5Vn2VKbsz+sye2qn5aXX85fF4GEQfcXKLigtAlW
         ZdmzoahK7xFOD0WlRgHF0ZYbRjDZcBnffThdONMEzdYuIM3p0ZdFhyoIofb5odla+Dui
         bsoD+gSnSnMJ2YwW2K+w1gvyhcks5+xYpwURlMsxNvQvt5KYVO5vNryLjYit9Eo49cEV
         m5szdqH08r8TepzrxaYyEO8k9W07VXniR/m+d/YXStDcKoSOH5ERFNQfzceYHMuj6yYo
         hztUBT05r5tfyIWtbQfAkKy3mtBNeyXE02t8Kq2RmkObmaOhV4p7+eXxUX5Rrk5pebkm
         yMUg==
X-Forwarded-Encrypted: i=1; AL+hErFqVvaqSdViKZufyfCitIS0fYgxvT9Rt78eom5wJbxBkFMB//XhCmX14smCruJdh86xl1PuVuYWh35zvvM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFwoJEFZkxKM3LpL0PaZKghu65ZzRmntiXy/znfuihnS6zgobAq
	EWkDe6Tn+05/1OWud3njPOiKgHl+DkC+YPdhF+Z5znd96Qwz7T5/mAP7UDsyaNIS6Cpg/zKOUPY
	bC06vjfpxQFPaVsIkScCYxubFpAbTu7U=
X-Gm-Gg: AZFdTZdC2MFrUSBAxHtLgLDwyuW976gw/6W6ZTJnaUgBIQDMQ1CziJgWgWEaaEqmIXJ
	icG46T8DkjHwSxT200hnMV5TscOfNwKinpyto0beJ5dgi0etJhsz8PMKO1y/lx/dCFlK17V8DVZ
	gHute4i1kMwoCoNvQq+A8UUGrTj7X5OMesm5Pqcu/VHHSvxvL0/i8YSo9+J4tPsVLG6ufw+pW3N
	zoTPcXNVkmqKhWZ2Bcwp4crJE+/ahfhdf9ZGM+dRPrzOMEiS8oVSvmTBgIW9sD7drfMMv5vwRTZ
	p78QpEsd05jPdrRCAlAuxS1+a7H4dY6XCkk8SLG6rRfsl+wfsIMTW8GLsBUbXjpq+FcS/LWApzf
	gSAsjZtpHVkdfAvLShBt6AvYao3mDXrAO48sVC8JZtYW7QsPMknEqhX8rG6g8gexLDAt/FWO5PI
	qcqEne2eBvWoJigUD21tvu3LuiV33gzZSH13/+
X-Received: by 2002:a05:6102:5813:b0:7cc:1b19:9258 with SMTP id
 ada2fe7eead31-7dd7ce520e0mr729477137.3.1797595786579; Fri, 18 Dec 2026
 04:09:46 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Daniel <florindanielflorin2020@gmail.com>
Date: Fri, 18 Dec 2026 14:09:35 +0200
X-Gm-Features: Aa3M54rB9-aQxHDPEZL7bMdJLOx7VW5KCRdst1x3omEmnBj5aSFt_e0_h8YGJWc
Message-ID: <CAO=70tRTYb+MT-0Z_67isNB_pcH4kxuFTanaytiAKO=mnej9Zg@mail.gmail.com>
Subject: [PATCH] docs: proc: Explain how overcommit_kbytes affects CommitLimit
To: "corbet@lwn.net" <corbet@lwn.net>
Cc: skhan@linuxfoundation.org, rdunlap@infradead.org, 
	linux-doc@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

The /proc/meminfo guide gives administrators only the ratio formula
for CommitLimit. Setting vm.overcommit_kbytes clears vm.overcommit_ratio,
so that formula yields just the size of swap.

Document how vm_commit_limit() adds the fixed allowance to total swap
and compare both settings on the same system.

I reviewed this change. I found the issue, drafted the
patch and commit message, and checked the example.
Fixes: 49f0ce5f9232 ("mm: add overcommit_kbytes sysctl variable")
---
The arithmetic was checked against mm/util.c and fs/proc/meminfo.c
for 4, 16 and 64 KiB pages. No documentation build, runtime test or
checkpatch.pl run was performed.

 Documentation/filesystems/proc.rst | 26 +++++++++++++++-----------
 1 file changed, 15 insertions(+), 11 deletions(-)

--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -1219,23 +1219,27 @@ WritebackTmp
               Always zero. Previously memory used by FUSE for temporary
               writeback buffers.
 CommitLimit
-              Based on the overcommit ratio ('vm.overcommit_ratio'),
-              this is the total amount of  memory currently available to
-              be allocated on the system. This limit is only adhered to
-              if strict overcommit accounting is enabled (mode 2 in
-              'vm.overcommit_memory').
+              The system-wide limit on committed address space. The kernel
+              enforces this limit only in strict overcommit mode
+              (``vm.overcommit_memory`` set to 2).

-              The CommitLimit is calculated with the following formula::
+              When ``vm.overcommit_kbytes`` is zero, the kernel uses
+              ``vm.overcommit_ratio`` to calculate the limit in pages::

                 CommitLimit = ([total RAM pages] - [total huge TLB pages]) *
                                overcommit_ratio / 100 + [total swap pages]

-              For example, on a system with 1G of physical RAM and 7G
-              of swap with a `vm.overcommit_ratio` of 30 it would
-              yield a CommitLimit of 7.3G.
+              A nonzero ``vm.overcommit_kbytes`` replaces the percentage of
+              RAM with a fixed amount in KiB. The kernel rounds this amount
+              down to whole pages before adding the total swap space.
+
+              For example, take a system with 8 GiB of RAM (including 2 GiB
+              allocated to HugeTLB) and 1 GiB of swap. With
+              ``vm.overcommit_ratio`` set to 50, the limit is 4 GiB.
+              Setting ``vm.overcommit_kbytes`` to 2097152 (2 GiB) changes
+              the limit to 3 GiB.

-              For more details, see the memory overcommit documentation
-              in mm/overcommit-accounting.
+              See Documentation/mm/overcommit-accounting.rst.
 Committed_AS
               The amount of memory presently allocated on the system.
               The committed memory is a sum of all of the memory which

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
