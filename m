Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796199252;
	b=gTb+OfUU68dYzCESYqTUpXt/2Z9WzIYBrayw7DraWr0kf04Em/cirx8zmVD7J0obZvIH
	 9Tpk2+Ydcyk9LlWbLUVpMqtZaKYa19EU4of2tBOSuDkpvif5sdj/FP9eqLkL33h8dQe3h
	 lMLYZ/A25GVbPv/3PdIA2/NTHZkmY9TjaP8xxp5MIjwUCUNumAE0joWDgAaknmVPi4TGT
	 OoLU7yu0PvZRaTT8mHbvc7fungOLyVxdwcnrHV25DlnoK9NOfBDD8tBCx6iu3qa+oiXee
	 L3/W0RtAQVehikLBy4CKKtGaMnIxVuwU72nWMorUTv1FdjdrNQvhlMeTKlTVYaiEREQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796199252;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vRV7ZG51lA6iA/YBE5uFRZfuZBFJi0NKD1mjlcQaeF8=;
	b=F6xMICgcX2TsmrZFJk1UcRzp3ppPFR6FV8kduoAFQaHvsMv+osfylZhbqTH9Jxq5QEyU
	 HWBQSxX0JX3jgaz+Cvc4iNe9hPbvEcj3vLlJHlu3TYkRYyAj/4/YE4Wkys8I0UFVCoevV
	 Ifc3ONtnNivmGyVPBA6gsf6Ns2N9xwHTD7ujlQkqYz7emw8p7ZFY0LcGzFIM4ntVLxqkG
	 KBH1zFrfJxjxcj1sT6WNOC285+bA7y9gVTNLhYCs3Mwm7gZ8S4UvnWB+e0rzluuzLvPnS
	 DqhGDxylEMeKUvREQB824sCyVgiGhQSQwgIui0of0H0rhpYtaz0g6xPQT8++CXzDYFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltSmKCgT;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38728606A325
	for <linux-kernel@vger.kernel.org>; Wed,  2 Dec 2026 08:14:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38728606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ltSmKCgT
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b532f8a51eso2478050a91.1
        for <linux-kernel@vger.kernel.org>; Wed, 02 Dec 2026 00:14:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796199251; x=1796804051; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vRV7ZG51lA6iA/YBE5uFRZfuZBFJi0NKD1mjlcQaeF8=;
        b=ltSmKCgTq1ua9NmxqycRE9jD7L6RigQ6ZIZRiiREIHDO9OHTzbnD/tUA5hj/1yaPsy
         h0+AMQMenddG0jr6XNXHAQq0De/9KvDFypMYYRH93GkxDGzPdKWQ9iohiCN0s1QdVtwA
         Drn7d3GaGrF3lUJo0szcf8nsHgucK2XrhSvD+NphybOclsC64NNalnm2Taiy5dU62yKU
         RbtyaAYNF/qa1DxO3uRgQ3DK5uU/l0tNlVJ8/fZbDsHn4z/YNAwFz4LiqJQqnLkVmgMW
         1+AroPdBVjfdXstqt3fuzfw/YuNtpTqi5mZGLxrRAy3ovjc6W5xkjfVytqD4oRasbXlT
         /Rrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796199251; x=1796804051;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=vRV7ZG51lA6iA/YBE5uFRZfuZBFJi0NKD1mjlcQaeF8=;
        b=dLuSdCgScd8GirXb+NPikyb6MG0Yk67nhDc8rqTgpM6sakOdS8HOrQAxY5kqr/LCjv
         ywzcji7On9+qY35BEb5ZQxI3nTougAVO4ticOrSXGwUKNLapDDauFR6S3510N6o0Sx73
         3Ea/FPnbHgm8uQEbN/DHGveHJYu6V3xSadytguY7xdMqVyLuwWjmYvS1+M7SS3qf1k1E
         Q6t1NsK7tlYOOWD6Bo1awsUKqjLHPia8/5UzJ1VGahVscxaBlsQMVYbDoo8HHTzIN+6s
         CdCweiyU3tkS7st2wxr0EFcvGo4Cp3xkPZyLk3UebBLz6ijQoK5hSq3hwIIr28HHztgp
         DvCQ==
X-Forwarded-Encrypted: i=1; AL+hErGNqfXZXI/yBlXNRRXzn0jGSLXHT3u2ElCoO9V5IOghDtPz/bngb38/+Lu80qF5sqZzvr841L+OKuYYIPA=@vger.kernel.org
X-Gm-Message-State: APuU4Z+TN3iMGQFh0/jmXQxwbWxrr9U97IOeLq9nv56XaNBJBBvI7XMK
	Elu6ls7OnEYq/Z3qxmI3lej0Z0DkcbXBiwmvZPBCmzaUw9h8fIrz5d3y
X-Gm-Gg: AZFdTZeajG80MgU6wU1rlGGPuBMixGVAz2PEfArvSVRxnwKgpCyKUprs2+ewV/CKyX8
	i4EfNVs7W4mAK2Qd1q8c2CEXBVEdD6ZKQt9rfQyxuYtr4/RFCm+/fEu6GN3anRqNIx6KOJGdr3H
	7BBcAvODONjqwxD/vHVJe267IYLIU9NImuKHVQ8fVdrSc4vIcQgYeoIcUBk61/P8noeZ+ZY70J8
	TqEKeVOCM2GMz6aXAff0ty39+X/RDg0DN3rM4s4ALe8/aFc1CxGbDjpGA5S1FBQ0d/wI4zB++WM
	yFeQUSEn+Vb0Jt5LnLQIpiFoQnJnNqlXNh3bbk6OfsPzN+YoZycOTkYHOx5lClHztognQvfh2jS
	vH+uwzKD5SYc7yXFFUrNbebO6pVrMseVzd5Jg0wSRKi44T8kQHZYB1C/XJ2t0XoSI5SwjVhgAqD
	DeqFJQZRA2CB7bdeX42Shgley0wPIjUwaTGxQwHSjS7/ILs3OuW2gMWI/Z4rlS2F1eCSrVBRnRy
	YxZJzhRHVsIJq3aqyHjsDaf0XfaLBSr9v7waI3Ut/C+2bMIr1aq9jxruvgQG81uy/gKRr5ehnWQ
	sWN+L4+hFk1OppUfXrzkxzB84/o1cmpaB9ItFCHrFguo3PmQRqUgkKY5qpy+rDw4M9NbQ2WOp2p
	WcpsAdIcxbNEyQu6kdnARlmbWj/j+alppibMJH5LWbxiM4tr6OphrBM9Uj1hykHOGVrj4yiVrNw
	ROpdd1TBycomoyFlrsYSEv7f6cRaavLb/h5m0=
X-Received: by 2002:a17:90b:3e81:b0:3b3:b92a:aff9 with SMTP id 98e67ed59e1d1-3b41c977019mr35150257a91.56.1796199251259;
        Wed, 02 Dec 2026 00:14:11 -0800 (PST)
Received: from localhost.localdomain (c-67-170-60-64.hsd1.wa.comcast.net. [67.170.60.64])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5210be133sm29956405a91.11.2026.12.02.00.14.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 00:14:10 -0800 (PST)
From: Gabriel Changamire <gaberashawn@gmail.com>
To: Kees Cook <kees@kernel.org>
Cc: Andy Lutomirski <luto@amacapital.net>,
	Will Drewry <wad@chromium.org>,
	Shuah Khan <shuah@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Gabriel Changamire <gaberashawn@gmail.com>
Subject: [PATCH 1/2] docs: proc: document Seccomp_filters in /proc/PID/status
Date: Wed,  2 Dec 2026 08:13:42 +0000
Message-ID: <20261202081343.9325-2-gaberashawn@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261202081343.9325-1-gaberashawn@gmail.com>
References: <20261202081343.9325-1-gaberashawn@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Commit c818c03b661c ("seccomp: Report number of loaded filters in
/proc/$pid/status") added a Seccomp_filters line to /proc/PID/status
in v5.9, but the field was never added to the documentation.

Add it to the example output and to Table 1-2, next to the existing
Seccomp entry.

Signed-off-by: Gabriel Changamire <gaberashawn@gmail.com>
---
 Documentation/filesystems/proc.rst | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/filesystems/proc.rst b/Documentation/filesystems/proc.rst
index fa7a468e8edf..36a59f38e1c8 100644
--- a/Documentation/filesystems/proc.rst
+++ b/Documentation/filesystems/proc.rst
@@ -202,6 +202,7 @@ read the file /proc/PID/status::
   CapAmb: 0000000000000000
   NoNewPrivs:     0
   Seccomp:        0
+  Seccomp_filters:        0
   Speculation_Store_Bypass:       thread vulnerable
   SpeculationIndirectBranch:      conditional enabled
   voluntary_ctxt_switches:        0
@@ -288,6 +289,7 @@ It's slow but very precise.
  CapAmb                      bitmap of ambient capabilities
  NoNewPrivs                  no_new_privs, like prctl(PR_GET_NO_NEW_PRIV, ...)
  Seccomp                     seccomp mode, like prctl(PR_GET_SECCOMP, ...)
+ Seccomp_filters             number of seccomp filters attached to the task
  Speculation_Store_Bypass    speculative store bypass mitigation status
  SpeculationIndirectBranch   indirect branch speculation mode
  Cpus_allowed                mask of CPUs on which this process may run
-- 
2.47.3

