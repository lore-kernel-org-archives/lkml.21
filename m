Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798047644;
	b=ddqwt1Z2zy/Brylglb8nHlG9ZBNnUTCW7duGqqHCXDjCmeVuIbvp8iGoHkdKJEeMriGH
	 wTxHftnqCfb9tdmNb9p25rDNDZlgTkQI1hnBhbpNBBxrLe1TUoLQuXScSrqofdSurLGUU
	 v1jNBoIxrZH1P2hyJQ6T+eDuIv8GsMFqXYV7rxKTW+EAfNhvzsjUYA8qBpB2y19X7SHOJ
	 crXjt96UZrCzOOoW8ErbkbZKdgjU0T1lwtSjLs6N5aE3uscjbuD7CpYQ+CoBcSWCiP77y
	 9tsmwDUI3nb0E2bnZGSjJdGx1cCuG1iqOBzf6VbOqN1xPw6xqaIJDtEyED9Lz5JirhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798047644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HQXXFrThmZxliD8IOsaPNsWif7D6E1vBWEpWpZOdIC4=;
	b=Pp1lu9ISD7cHM8p2RGJ/n3akzsyjAJc8nWr3CG759nda/Cq0rCSdae+ZqSaVSOYNvf7r
	 VNbLIQMZhruZP4fxrq2+y6N++en5VqKnim6wmU3nrMGy8nhvx/o/PvKbBXbHW6sjoEQD7
	 YdwbsT2dHou4FQS0wXXWxYVPYgqDjVUMi7qkFNoNimvUL3+A5VQf+EjIFXEGFTyCjOPOA
	 ab0o9O49dmVJrnSMPQRl7lCS4xPtaTUoXy4FcvwH1D3QLGSxi0sajnqgSiFEAHF7cI48N
	 GngYEZdPUlGe3DsgJUcpuYnCCo7ZVZmPcJD1eFGAdXK+u85zeAGWfSdsdiJ3raRIWqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=R8hXg8Hi;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FDFC606A334
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:40:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FDFC606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=R8hXg8Hi
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ee39ea767aso1702245f8f.1
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:40:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798047642; x=1798652442; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HQXXFrThmZxliD8IOsaPNsWif7D6E1vBWEpWpZOdIC4=;
        b=R8hXg8HirOreFXBi7kEHbn75mFvKPrnATg3+2+fuifOjPQDNZoudFaWrbn4SO55u9u
         HM5DzIFaPxmSoPj/X2EMcjnAeH3M0/YK0rTcPVz65aQig18KGhEg6+ax0RMV8j57FDOz
         gnPArT9hG8Px7YrlQaFq696fGsvsj9EWpVuuuXqZqNfQsftMgKZkSIeqkHxGEhOqRwWd
         Zw0qnSzLnMoSNL9QPBPxuikZLk10gBmjavcDydzZUC20HZYxLWT88fm6IlKgXfBm4FuS
         ZLq9bgZHsoVGj02zPKmOGUkMwsJqTQm+7Oj8ADrMpmF0tjMUDuDERBC/3n3pir4yVj6u
         24Lw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798047642; x=1798652442;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HQXXFrThmZxliD8IOsaPNsWif7D6E1vBWEpWpZOdIC4=;
        b=NKI0f/0tiXoJXwI51Ptj0W/oEA8M+w5itke6G/66UgxlPgwpuEtSLhCwvkJ5hUc03J
         annCvlYHY94w4TOVmA0huxhX55scYXL1LZjP4MdEWu5g4BmP3P8+TznCUIOoWe2g1QSF
         AgjRKSVHRIDBMwfhF3xjrnHQr6ST+0BEwhV374Vf3i0vhOPnNxQYky839+tQ9he6tV0x
         fGpccc5LP9ZY+ji8uVyCJIwpEb0mNsHqr6F/jUddnu8If189Ow4C3yHlxhC6qpRYIz/1
         EW1BV31ixj7vWQ3Ni4mH6E6cSunlnW2L+jH+6L35JqheUK0ZdzVKBQvNYCkyqzHQ1rkE
         X5HA==
X-Forwarded-Encrypted: i=1; AL+hErExpiHGS1Z8HPjBiNZ08igEnPONk64xo+JA2LmASXawzImPO7P4xtzqRq0VTvoVIIQZzThG4JIzsZJVpiY=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/KdeItOy7mqpI9opb2P6UF2uwPTqZmnx6Xgel5yv6joyKzCsS
	TpmKXnVwAI5YvqEsfKsco5VEKqyz5Ag0n3vZw1aL2knjFkLFxRBcJkRWLKRRJCc6tE0=
X-Gm-Gg: AZFdTZevOesuilki+2XZ6dqnatiNfMuzeyHawkIrxDkWf7d6qZ+qofjHw8WhcA+178c
	4see/lkFdQuRbXNpPqedv3gimUf7+9w53anBoIgDG5c9AP8PpYsvh32Hrk5PlZTQt+sygcH5QcQ
	z5JLGrZleRxQQDlfMY5XCUxvG9yLU/7+uP6gNWq1S8t3TH7P22tdKYm/7MLMBFAaRDNWsTuGo4D
	QIXhxFqlhgbmSVAV6dUYCMxPJH6bThojUZt77yXi0HCmYTF0nmBPDL0+7QVE5ULFg9VVuQfu+is
	k3LrOtXB8fOL6mZ3FR2a0KcR3MqY2IF17HjJ+M31rFdH6OAJn0BBGWEnB2jJC7+YOtXSItYGab6
	zst0kbzgAmVmIUfIOpuLt4PYQFOZCSSxP1bKyU68LpFc8yMd4YPD1CPEgadVEIIDzfMU7ZEiGgc
	xNP7Ziy8iCel9mthCC2Lpc2gHXB5LN08Obfiwqs6Rl11r/smsmBFV5dPAapJzp0sARvMMzJxjm+
	siOs+aWfz/ePkSd9nGaX+j0fIJ56k2b/PPdME0aTMxnOZWFjrJcft1AJ0kcAom4CDoMxkZ7CKpr
	ce1eTlt+bgsw0x+9Ya+yN8rVDFDkH6boLUjM5HrmNqTQThou+VS1eWixKueGH2D85uPevFLsxg=
	=
X-Received: by 2002:a05:6000:4203:b0:4c9:3c6e:1a0e with SMTP id ffacd0b85a97d-4f00e1d8551mr10850851f8f.50.1798047642502;
        Wed, 23 Dec 2026 09:40:42 -0800 (PST)
Received: from pathway.suse.cz ([176.114.240.130])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm27672497f8f.58.2026.12.23.09.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:40:42 -0800 (PST)
Date: Wed, 23 Dec 2026 18:40:39 +0100
From: Petr Mladek <pmladek@suse.com>
To: Linus Torvalds <torvalds@linux-foundation.org>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
	John Ogness <john.ogness@linutronix.de>,
	Sergey Senozhatsky <senozhatsky@chromium.org>,
	Steven Rostedt <rostedt@goodmis.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Peter Zijlstra <peterz@infradead.org>, printk@lists.linux.dev,
	linux-kernel@vger.kernel.org, Kees Cook <kees@kernel.org>
Subject: Re: [GIT PULL] printk for 7.5
Message-ID: <aywHlyeD69f-XJBt@pathway.suse.cz>
References: <ayqzfj2Z0jcme4Y4@pathway.suse.cz>
 <CAHk-=wgOs=mO_zSA3PH9sgFwh1jmw=Xn=wkjOpd=R3o0=d6jtA@mail.gmail.com>
 <ayvkYvMHUaXayMX8@pathway.suse.cz>
 <CAHk-=wji=o8Sbx+JgFa+yjBAT+9uPttJFYE3OE9zvUW7hzrmnw@mail.gmail.com>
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
In-Reply-To: <CAHk-=wji=o8Sbx+JgFa+yjBAT+9uPttJFYE3OE9zvUW7hzrmnw@mail.gmail.com>

On Wed 2026-12-23 08:15:22, Linus Torvalds wrote:
> On Wed, 23 Dec 2026 at 07:13, Petr Mladek <pmladek@suse.com> wrote:
> >
> > In reality, I see '%pS' and frieds used at nearly 800 locations, see
> 
> That may be the case, but I am *not* willing to complketely break
> basic debugging infrastructure. No way.
> 
> > Note that the hashing still can be disabled by
> > "no_hash_pointers" or "hash_pointers=never" parameters.
> 
> Totally irrelevant.  By the time the oops happens, it's too late.
> 
> This is non-negotiable. Oops output DOES NOT GET HASHED.
> 
> Distros already limit visibility into dmesg etc and doing other stupid
> things, we're not making this even worse for some bogus reason that
> isn't even relevant.
> 
> KASLR is purely to make  remote attacks harder. Anybody who thinks
> KASLR is relevant on a local system is very mistaken.
> 
> This "hash pointers in error output" is pure security theater and it
> makes problems harder to debug.

I am going to create a pull request without these controversial
changes. Let's sort them separately the next year.

As I already wrote, I am not familiar with the various attack vectors.
I just think that it is not that black a white. We introduced the
hashed pointers for a reason and I think that the kernel logging
was one of them. I know that the read access is limited but
there might be ways around it, for example, sniffing a netconsole
commes to my mind.

IMHO, systems without CONFIG_KALLSYMS are a special category.
They might want to prevent printing addresses in non-critical
situations where "normal" systems show symbol names. At least
in some situations, e.g. via procfs or sysfs.

The other situation when an address does not point to a symbol is
questionable. The address is likely broken anyway so it need not
harm when it gets printed.

Let's revisit the idea the next year.

Best Regards,
Petr
