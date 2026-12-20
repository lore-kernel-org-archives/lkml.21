Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787648;
	b=SX9/ZYY6djZul9oKgB5WlsAYOdRV9SUmrOyj7rrK+XRhyJshMgRo7Ktn0Hzmme9aUmMJ
	 wztYiJ8Tj0Z3sr40UwR6kzDPv9CZZv3Z94IMGd7mTCuJAHSXuIREIEeDnhIfHucYOVfo2
	 byeGWovUfhgZmMQ2VQk6F2bMXkWFbEU36o/HpcBtZkwBmO6gneZITN9ETCtmJtdoViBk6
	 Quz3ZmRuzCM8bqEe1SnwpWQABW+JgVVeDjHNCquqQkxvN6aoVrGfiDKzzGRmrHIBGsOYy
	 75rrm52rF7MmJO4sQKR3audT18qoPL7lEZSy8IsH2VePcrwDwbeR2IiIq6Rfi7aYGMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
	b=SN1EWC8/GRMDS04d++DEty7j+HhIv8dn2EdHYhnMyM7jcx2trXhoPd8Un7EzCGQCd0QN
	 l2vizPCWMXDu0iaeP0tkXqPe2igbW5xGvGYD+F1+hShXyU7nZ3q/1PMbu+VhoDnZIhHLW
	 FGtK1bSNcT2Emizgbvgp02MArCPCktVGj4wUKJ8xnL6QkRpg41uc8XYyJzPHMw5scHMPl
	 24lg3fqb1+29Idn/sUSMO0H1trivL/g05sC+omC/atonAJdvrpFfY4ZY/gNX+dLhWgDyN
	 Tn/ZKfdfUiNVGpl8/yV20327y+3vEwiwnHe95ZPw2CV/fQUK7KDU9BDj3xCgEDcB9mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ryO6GnJT;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD97B606A687
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 17:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD97B606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ryO6GnJT
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso201034f8f.3
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 09:27:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797787646; x=1798392446; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=ryO6GnJTyfmnpG895fDKGbfohvZQGw6GtjNXW3TWKrh4vaNqlq5lQ+ciPdT89gGej8
         VXb1gBAlb0HvvsL3VWPtScnUfwoV1XGjoz3CxycVXfHV6I/rmsiZhSWTHHCIJPbzcBb+
         g6pkP9fCDduIi+HKIhOCuxnHVb2Drg5fpwaCs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797787646; x=1798392446;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VWdlb4328dEkcIlNu7azdYKAcaC/TH+DNuXkQ2njj48=;
        b=0HkxDBsafl9ZMbk4kbjqu64e7UPubssKOSIja7HLCWfzIgPA+lc84o4DC6CUaz5o4N
         6GjB3HxECuRWOUPgW8XXy8A3cSkwYSHlYhV4beYwjygTiFt4NLycyzxAVnnFORMCO3h8
         OwI8ItNcG3KUBiA9aTNiQ4CJOsLsz+9mrA7ozvvYBw5WXYVTl0UkJVCbM83wCmRWPKok
         xeW7yMOKA4MHjTG90099G5rubE5szjOcRP2jSE+cu/Y+/ZQcAbhLJ74EZvUkjnagRYBH
         S8g2U4rcL5dHVi2U0K09etljEZvnRD5It9zRYXnXQOpFkHzSdl9G7t34V5PMq6XUczKA
         YP2A==
X-Forwarded-Encrypted: i=1; AL+hErFU4hntpbT6puccxmFagI0pXsItO0cWMVn8BrHtTk9qY6SiAQNN3D5NtghdW7vuAehbXNU5z94V22mw/GE=@vger.kernel.org
X-Gm-Message-State: AB4q+uHxjDl60ZYrAuaHN31t7HKgCh90NdEosysYPaNUsWJ+CgrciCwE
	/MJiqMzmgWLgRyXG6Y3bTDiQw2ZDtKaqWh8wwoqZqqDTvkC8YaQx2hN6q0MhEcGMwj0=
X-Gm-Gg: AZFdTZcgWqMfdOplSzwXyBZRoUUC318KaXsMva0wJ9SNeDsV/oZ4cwYryEiTIhb/Rcc
	nmZEK7KnsRXoLloG0kZTiMBjha2S/nnY+853ena8xCeFIonZT3pqNX+K13A81++6Sx5QWe1idB/
	Ri/uIa2NpF9I/22CsN7Ou6sPNatwJ4EtSNGTjNnBaQBv1eE5gOqiQCDTmF3iso3RiiW2hg+NAzC
	uJBOXzm2fSKtUMy4fV6tNJEEAhg8exdZWTczeIbCuNH+SWmAbDYq83oEd90stEHiMJsCoj7MI/p
	cTtgt5khVHEjm4nVWsX48Tus9jsJRZi4uX4tV8sbfrmnzuE988n9Oc7fPR62SrEe2DwxiCM8t77
	iy6vzyY2B5PnOGV6DfV3X61u2urhSOC82mYCtV+m3L2opxJ7psooLp7Yc15yRyrn6bW1+p21DZQ
	KcKE/6UHdjwSVPw4la+Jf1xJdEaOpTyBRnpmhCdRyn55ELYmokXHSYyMrgFXryQdQxvx9+KPQiP
	tBNoa9X5luf/CMpm0dqLsFFUaaLwMQaxP+RIKNVlgOucob4hQeW8auBUYYnAHq48s2Xqx7qE6pK
	C/jvEKMgvsUJDYumd1682flocSR/ouNu3UOlI7kjU9Ns2PPnzafycfft6FZddS3KntWeJYIQnrP
	rhr+DQYVP41unEZARwX/4nkgeIESdCcVkJmuQG9lNBqIGfCz1+XtE+e0rrJzDmUFjOtyi8K+6Hv
	fomXeS93GY6TiI9L+9fDIfPUiia0PEDxq6zYlx2hkG6hIHMVx8MNgcU0ochoAlZURyIs5lmbM/U
	/sxU5FiSNhEB0ZV1CDsb6JG8FTGIrzrtlw3Ks4KSpE=
X-Received: by 2002:a05:6000:178a:b0:4e2:b959:d45 with SMTP id ffacd0b85a97d-4eee3c8d27amr8443178f8f.29.1797787646205;
        Sun, 20 Dec 2026 09:27:26 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee1419f78sm11749159f8f.31.2026.12.20.09.27.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 09:27:25 -0800 (PST)
Date: Sun, 20 Dec 2026 09:27:23 -0800
From: Chris Down <chris@chrisdown.name>
To: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>
Cc: Jeff Xu <jeffxu@google.com>, David Hildenbrand <david@kernel.org>,
	Vlastimil Babka <vbabka@kernel.org>, Jann Horn <jannh@google.com>,
	Pedro Falcato <pfalcato@suse.de>, Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Kees Cook <kees@kernel.org>,
	Andrey Vagin <avagin@gmail.com>,
	Alexander Mikhalitsyn <alexander@mihalicyn.com>,
	Shuah Khan <shuah@kernel.org>, Oleg Nesterov <oleg@redhat.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>, Jiri Olsa <jolsa@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>, Andy Lutomirski <luto@kernel.org>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Heiko Carstens <hca@linux.ibm.com>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Christian Borntraeger <borntraeger@linux.ibm.com>,
	Sven Schnelle <svens@linux.ibm.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Paul Moore <paul@paul-moore.com>, James Morris <jmorris@namei.org>,
	"Serge E. Hallyn" <serge@hallyn.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Randy Dunlap <rdunlap@infradead.org>, linux-mm@kvack.org,
	linux-hardening@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-doc@vger.kernel.org, linux-security-module@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org, x86@kernel.org,
	linux-arm-kernel@lists.infradead.org, loongarch@lists.linux.dev,
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
	linux-kernel@vger.kernel.org, kernel-team@meta.com,
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Mark Brown <broonie@kernel.org>
Subject: [PATCH v5 2/5] mm/mseal: make MSEAL_SYSTEM_MAPPINGS depend on
 !COMPILE_TEST
Message-ID: <f928c05b51f1398bb9160b55aeef4388482847f7.1797787473.git.chris@chrisdown.name>
References: <cover.1797787473.git.chris@chrisdown.name>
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
In-Reply-To: <cover.1797787473.git.chris@chrisdown.name>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

allmodconfig and allyesconfig turn on everything they can, and a kernel
which seals system mappings breaks software which moves or unmaps them.
Those configs can't select MSEAL_SYSTEM_MAPPINGS today, but only because
they also set CHECKPOINT_RESTORE.

Let's make that explicit with a dependency on !COMPILE_TEST, instead of
relying on what else those configs happen to set.

Suggested-by: Lorenzo Stoakes <ljs@kernel.org>
Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index ceee5d051882..09b0c26a05eb 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -1351,6 +1351,7 @@ config MSEAL_SYSTEM_MAPPINGS
 	depends on 64BIT
 	depends on ARCH_SUPPORTS_MSEAL_SYSTEM_MAPPINGS
 	depends on !CHECKPOINT_RESTORE
+	depends on !COMPILE_TEST
 	help
 	  Apply mseal on system mappings.
 	  The system mappings includes vdso, vvar, vvar_vclock,
-- 
2.56.1

