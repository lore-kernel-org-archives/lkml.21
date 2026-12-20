Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782789;
	b=pF3Vpo511SWLnLBU+CN5yqubnHIg6cnxwMcyxlNOyr/ygeiW7PtJ2NU9CXiwwzUaFMoJ
	 qz221fOodGaYS5G0wBJ/EaNBE7uaMj9TJgVTf5LzEfrzBec6Wm3NwPY4lImbW0BLjpkRj
	 gZS+9Shwm16fuuvoPdL10JfDAsSXdE/fakwWBG5SX7q1rD9je0GptaI9COAJ17MOqwmYP
	 ulhI6vZDKEnCWEsJBzr8OQtSM0thAqBjWnCMJwaDu/If6B3vEJlYc1acItWwXElC1b/is
	 z823IotU4lADdj2FRdr/UdeZmVdu35xV+bC6YUMRt+Bxf5lw844KhYvUoYBb6ScyWFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
	b=WpMsiMnbGLh0ApyhC5OCNbg55TleCMPz9akVHwK/RvhF8Y866A9M8z9gCBltWaGkQu+f
	 9PbHe0GrEGNldDOYqBxPtbMfiL38jATXbjjFlE0up3KH7XLbIiHZpKdkbqCrIR5KiEv1r
	 HuBTwNpuxhZ5FsynPsnXJS7dbvuiFld2wYgVxbCMI5232aMcEIDqwWUt+lExY+wlw9rig
	 1CM3zXM/os9icjI+YYUOb0d549M6kcy0UK9OOOTjTh5qZvaEUgvTJIOkyeiewX6dMqbC/
	 v16k8BjUcXwpy18dEKSbSfvT6M+DvR5YkvMwreNJ2FMezUTCmuy5lppMIJDgNBnA1hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=w0lChU5n;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83456606A33A
	for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 16:06:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83456606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=w0lChU5n
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4efce145bdbso147584f8f.0
        for <linux-kernel@vger.kernel.org>; Sun, 20 Dec 2026 08:06:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1797782788; x=1798387588; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=w0lChU5ny5M8Uh16sXqSJnw1P+lYPNtuszNTKiBVhSPprHS3vlJLfEOoCEmPZNfuTA
         tw9Ko7/CaAP7QxRVRbsTidgvp55k7zgxpo5vcgONw63CD71fA2ryLOCzNUd2fwIYtmKD
         Rf/YoGXzMprU9yGHLRd5xeIIkcYqZA/Mfg96I=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782788; x=1798387588;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BEAw5b9d/Lg3wOrormyfRFpYxCISqCWTrQHi+KDidzg=;
        b=y76q4ukCWXglN94AV7a531xF9tbXdB530AXI1j5sgxflFmpOcv7CM7dZ5MWAjrqBkt
         qnJ8eOlVQp8EHhV7ejF14wuLcheoKcw80vCHm5lx+I9CfaPJAT1ulR8SCw32SoOXAO+s
         3K5XchPghdf3W99xqeLbmCvVFUfi8omSJCOej7qsELr3XTwudTWI21j39hUldGc/qOtz
         pmB7Qn/oCB9n4+qGeB6n70mq4j1dALULbSVzFEv8FIf+E5cdH/1nI2RBoamSS5JKUwf+
         MR+rER3LjUnaFza6j1iMtkldpLJygpaiazvNfQhnFtULXnPEstGSiZ7A0Fd8MolTn7sb
         pmcQ==
X-Forwarded-Encrypted: i=1; AL+hErFtczcHyICKQ3ec5DvXtvnBNOUe2aQ9fswG2Qjs+Cbk93HvAH9i/nk2jurcwRHlJ+fBK8IJSj1KwXIDQrU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF735uZEZ7jVHqHhUgq1+oPI7xME4ghcPWR8MXdsw7/0RfZ3Njf
	1wSRXmbJp1SkKwQZbgjhf1xzLNwPUlx5qKL+Ptd+Cde8GBI3jgohf9Hy62K1+mY1reI=
X-Gm-Gg: AZFdTZeP7yKnrAbLgk9Ul4ojm2Z4qAeTC6PnaU1/dhbWUc5sNWIbwMpsTJY4N5jqfO/
	mkxLJIY/1PJhjwMWAR8HVZ3vRLQ5+d4yyc63yNdLgVbNLmyzys1I5/ybhT3SNliCV2g/WU5RxIn
	/+1AcNXP1FjEK/4haX0X09TboojP/m81uG2Fh+KicQKFo8qCgociAyt7/MkvS3njDQkJPttDZNi
	+K6dIErXGK53jI1WjsW74ljXDZXIy+3iaDhTZ+24g8gYqzgReP0AfbtjwKOBqgzD98IP9NqR733
	DJ+vnSFPnqox1YQPGIHuWd0MLNc7rYMg3hBUM4tG1Emp840duamTRDrDQu0pv/wkgwKkj0yIsCz
	4tY/64mCvQ0no2JFZdyukZgt3pZs/NDihWjbeUy3Aq+KKiKafqIoC071hkeUZJ9lGp1erYWLtqL
	UqB5X4HiAK2Ms3hu+B12lac6G04/sSRjwc6ACrsM9cvQyfZFQBQhrVsj8wtN6DEVXQcHdXZRo1Z
	cPqsxljWXkTkC0QVGKMQaNUxtGr8SIkaMC4qinD2jjbi6aYZt8Wpryc+/STWkABgvE8LGfreBXv
	3uVNB5Wt8aSt509d/spzxuc3m/i4i10NYxVOIf+DLFUhemt8K1Fji41hZ1Pawd4SpvsWJb4cSMh
	3/0TQ/Wikb9izeHFwnJLvkK/vgqJq9IYv6iiBqQ7w9EKPuZFvIAKkzUQ3t3afVfnd4dPwQ/xCTW
	/63mdXhaF3oBNTEMMMORSNXxeS8u8GXzqZ/uFUHrp+SagQ1FH02qD1V/WMj7Lf3+5fmovPE1fa0
	8OE3ICLqCvQN7jTc1nmKh0l6S0ezXmozW3DDKEtmzx1d+ezD70oof3edYojrklm
X-Received: by 2002:adf:e014:0:20b0:4ec:6361:e484 with SMTP id ffacd0b85a97d-4eee1510bd3mr5950143f8f.25.1797782787899;
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Received: from chrisdown.name (82-69-42-66.dsl.in-addr.zen.co.uk. [82.69.42.66])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efcbdb135asm2486205f8f.7.2026.12.20.08.06.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:06:27 -0800 (PST)
Date: Sun, 20 Dec 2026 08:06:24 -0800
From: Chris Down <chris@chrisdown.name>
To: "Lorenzo Stoakes (ARM)" <ljs@kernel.org>
Cc: Andrew Morton <akpm@linux-foundation.org>,
	"Liam R. Howlett" <liam@infradead.org>, Jeff Xu <jeffxu@google.com>,
	David Hildenbrand <david@kernel.org>,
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
	sashiko-bot@kernel.org, Jiri Olsa <olsajiri@gmail.com>
Subject: Re: [PATCH v4 4/4] mm/mseal: add no_mseal_sys_mappings boot parameter
Message-ID: <ayf9AEhvYnzoRgAm@chrisdown.name>
References: <cover.1796862702.git.chris@chrisdown.name>
 <ac6cca360e06ffbe462ea94e26b8acd32bcef4e1.1796862702.git.chris@chrisdown.name>
 <axrjE_5ZiEKI-twA@gremlin>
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
In-Reply-To: <axrjE_5ZiEKI-twA@gremlin>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Lorenzo Stoakes (ARM) writes:
>So can we retain it, please :)

Sure, it will make a return in v5 then.

>You might want to also set !COMPILE_TEST to be explicit about this, though.

Sure, I'll add that as well.

Thanks!

Chris
