Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797144261;
	b=E1JVBWPm+ChlbGgJ1T3LeXqc87g4oFHi+LgkXcB1CJ9RIC5MGYIiTHoSf0KuSzrCV175
	 2V9KUxN5TRRQAPVTzg7sc7Z7MWfjQyPgx/v/K+66bRukkDmPVIMPJF4fFsNGcDedgL4NN
	 wY2BkGUrOSSRjMmZjDj7DmMp/PuUFn42qpSMZu/lXs0sdSrZlC20uoo0DMfjPLdoo2ho4
	 x20FEby9SVA8JLqIdMaMQrzcyHdR6iqngG1tJArHauSPCPsvneBuXL6ORydblpAClPElJ
	 zwlY3gLgLkFowvk3y/oYiA/Hhgh7qKW38BiiKE/MSQwpIMLjXwKEAoW1+yA++3WDFBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797144261;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G2hcTU3YHssktioimGBk+LoprJCr2xfN+4Y8GhUEagI=;
	b=Im7k//jgLK17vbMkkc+ctwUOH4XuDaIOvLUDS1lKthXhfor36n3NG/is0yt7IQyQ73fR
	 PSbsYg1Ks1uPJsH1SLLA1LphbOMKnDBweIrgkI69DVC2X5aQlRDp2C/yufjyW2L2kx9dE
	 EysIzMzaC8mlpgYouXJHeqpGWhTIfreCDsoD2IbTJlkVdi/Mrepu12tUs00pHADR8yo5v
	 NFhl/PJeuwd3Y1tzxTFSvWVP4afogZ1p7pCp8oQPnrc+htQX2mxSdRUAH6kfIzjEijAYi
	 v5+wnDwSRA28cdB/wNirzv2DgCBq1aDqzTE0SGeWYZv70i6iRVw1RZRjODSh8GY4Kcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KZ/WjZBh";
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76CB1606A31D
	for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 06:44:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76CB1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZ/WjZBh
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c3f0acc1easo1474749f8f.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 22:44:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797144260; x=1797749060; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G2hcTU3YHssktioimGBk+LoprJCr2xfN+4Y8GhUEagI=;
        b=KZ/WjZBhGkeXzAhY/2VP+5T4SNloAWL+tjTkM/l9AXF/SXNFS7/FjTF2HNoSYEyo28
         nUEOXvoCvC7JnJYASas/L1UWhf1BwuiYK0fdictRFsYvg92zzU2Aosmo7BghhMDvUUTS
         WdTE2gUSRfjgFAWDoBF4IW4BO/uM2yEHzpRqcI8b6OyfY+WA+ssDKRAdCfP9TaB8g4ap
         mKzAHuu0xfA0rNHA2e+X+OBE3V2nFtoa3LNTsbAqMrqwDF3pHbyHNTybePvp2EsXWYgE
         g2TALBJh/A5DPCLxUrmjJmZ7DDb+3SVmMOXoxPOPBpiBDCU8tE9BnczvJ39BF0ehdTWR
         kjOw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797144260; x=1797749060;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=G2hcTU3YHssktioimGBk+LoprJCr2xfN+4Y8GhUEagI=;
        b=zFXHarS+j9ZeNjYYhZiQVONxJ39ul3RYZHaFa9F7LYAr8jzglLYmnjEkajU6q/rxQ1
         HJpDe104WJaQW+oLb92Y35kWmq2kwNaADPP8i9tML7z5UMVoAzYBJoyhSoZFsEMvLSir
         mHUme2H8KszYXdN5AXv8+F6EPrm0qk7HJ3i/D+VCvRyROYzOB5L1Wcx/j4SHmMv+zhGI
         VwalUh2xSufn2KcvWUE9OXV8fHoKxnZ/Qci51lQCQR4z9QECM82hRiXesL6E6wUW//+q
         bmYOM8rXOMQ8KhlXvUsqpcJIWNrRs7CBlvWKNyGnfUtuycJrWmweK5yA97OTe1/KyIQJ
         qPMg==
X-Forwarded-Encrypted: i=1; AL+hErEhB8d7nbC5cuZQiWhxgS2/YlBYZkl0qQjV9xQbAa7tzkNsBejNGDCBPto9EO3aP3FgmroFkmj99eFF+6o=@vger.kernel.org
X-Gm-Message-State: AB4q+uE2fSAB5bIT51foPjyqcvwvxz7CDs3uin9cBPIt5BNZ+LEWJYWG
	VK0VqoNaDLjrJxaNNSad4uBPR6q78ILRDUNiAfSWcAuEBNoncqc0Gffo
X-Gm-Gg: AZFdTZcjN5JWH4gNxvYOxKHTlGa2hd3xXc8JWABv53UniScmbNEZh8cUNA+Pzzr4EzR
	CGaNO9laqWT3TWeJ1GsdSK5MRcO2qiGmjZ/OUAX0EwfL7uXN6A/D8AQf2lc7TW5uE/paiadzhoG
	DjG0xcRnZv+Jv069+1IQ3552TyaXK7Q5r8BM3cVQ27RF3aFFQPS8sVHCIyCmoCyFgIJhScCx3qT
	/yx/iwmh9mXnNY4iOMe/eQwdlpwQ3p8julsYqketGmYc1vBMWyILSJB09UDSCL38lIsXdlGYZ1D
	rrqb4Mch4yJHTRQo5NH12GpknXuKEvON2AAV4XgDBBBDdxjJJwvy///BNYQ0K7aF9WJkdheA7+M
	/n+IbwwyRTLuEQ5Zug0hVQetrLxMlMWGTP4ZBW5UkafYv5XdkAd8379iqdz5KDUZV3Cf6gFjtIg
	SjqzseRKQbbhlB/FCEJ70fP0fdG8DULHEzSD0HQMQ6rVZlSIWf6nxPmENV7+8Sw+4XnaRQmKyk7
	WnJfq2c0S5RkwEW49RcfLPi++7vvTBP1weBcdI9rrmKVYQDuaOheexYAESlsD9nmd+KYFXrppfy
	elHxSslIys0JKFXxalxlnuW4J2WKje+Wex4qvmNRTR+2St7ost3JB4yDs2Jyf2q33zf88Oo5uU4
	SIEi3y/PXgkXfdCg3iQDhymzP/cS7bM4=
X-Received: by 2002:a05:6000:2c05:b0:4cd:bb56:3cad with SMTP id ffacd0b85a97d-4e4b5149a63mr6978341f8f.11.1797144259863;
        Sat, 12 Dec 2026 22:44:19 -0800 (PST)
Received: from box (078132001202.public.t-mobile.at. [78.132.1.202])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c6d913fsm2227237f8f.22.2026.12.12.22.44.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 22:44:19 -0800 (PST)
From: Martin Leitner-Ankerl <martin.ankerl@gmail.com>
To: Joe Damato <joe@dama.to>
Cc: Nathan Chancellor <nathan@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Andi Kleen <ak@linux.intel.com>,
	Youling Tang <youling.tang@linux.dev>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	llvm@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Youling Tang <tangyouling@kylinos.cn>,
	Nikolay Borisov <nik.borisov@suse.com>
Subject: Re: [PATCH] x86/cpu: Use prefetcht0 for prefetch() on 64-bit
Date: Sun, 13 Dec 2026 07:43:03 +0100
Message-ID: <20261213064410.1508857-1-martin.ankerl@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ax2KmZ9voUl78HoV@MacBook-Air-4.local>
References: <20261103060658.696994-1-martin.ankerl@gmail.com> <20261211225639.GA2970893@ax162> <ax2KmZ9voUl78HoV@MacBook-Air-4.local>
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

On Sat, Dec 12, 2026 at 09:55:37AM -0800, Joe Damato wrote:
> On Fri, Dec 11, 2026 at 03:56:39PM -0700, Nathan Chancellor wrote:
> > I think we can just apply this workaround under a
> >
> > CONFIG_CLANG_VERSION < 240000
> >
> > conditional now, which would address Andi's concern of regressing GCC
> > and give us a deadline for cleaning this up at some point.
[...]
> Martin: Are you comfortable making the changes Nathan suggested and sending a
> v2?

Yes, v2 follows right after this mail. Thanks a lot for testing this on
real hardware! -16% cycles per packet is much more than I could show in
a VM, where I had no NIC to measure.

Since CONFIG_CLANG_VERSION is 0 with gcc, the condition is
CONFIG_CC_IS_CLANG && CONFIG_CLANG_VERSION < 240000. gcc and clang 24
get __builtin_prefetch() as today, and v2 still defines
ARCH_HAS_PREFETCH for all of x86-64, so prefetch_range() is not empty
any more. Your table is in the changelog with a link to your mail, and
I kept your Tested-by, since the clang path is still the same inline
assembly.

Nice to see this fixed in LLVM, thanks Nathan!

Martin
