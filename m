Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435105;
	b=amWYdDMm0+LIjPG+fVLuQyl+K6fLR5lSZ4DgsWv6kIHuvrlc+EDoIKPCJkHMKk/D10U0
	 cGAzhm4LCCe195wYb9JOUmZvn22cNyvIvCtp+GzKf8YIxqGFR8AJXDpoUcXnd5CYOV/5C
	 aqXhQLoeK7RnAy32eNC4Kl9tqXC8YDSSgFDxeNpdepCHgQkdxyVNRmkzLVuqYbyyqzeg7
	 AjxkcQTxDJXcxJH+8tNXfWfrBZZ1jl32yrqBmpC5TfNQBZW/PddANFb4dSIlpDFh8VU79
	 N0wJD1PeG1qmiw2i0PABZKvZ04pfBoHbpV221gU/+ajf34NPs4x75vjxU9iJ530yc/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435105;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+meVkULPgwhGknbNX676I4hnJp1e0Fc2x+6KFZGoDQ0=;
	b=iC4cpYzsElfiDWOaGavgDLyJkCmf6ie0v6XEQOukoLz8YSRAYU3kPPh27KSHGzstPBKJ
	 ggta8j/RHpyo4eayUHl/MnFhnh2AzjVbP5bnx6/tl62jUygvas40gVcL+gQ4aDnWAKkW3
	 lieUWWrxX7PpmxnGsdd7vwQTbs+jEo4d0w132zptAvC2LV8WqOCIZ03Ddj6P+fGLmAiBL
	 Y9Rb2iPClHDFbCpI0/0RfbMJLSgu1IMYi/lmbWmHKZlqyf1hnzszfTMe3GNgn7Two/Ltr
	 iB++oLd6fDIWr2vWHpuDSuCKHTj114Nj80W4IHeQB5l6u63kCev6kzdg2Tu8cvh1wmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPyCdNxj;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D008606A329
	for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 15:31:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D008606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zPyCdNxj
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4a2000d5fb1so12978955e9.1
        for <linux-kernel@vger.kernel.org>; Wed, 16 Dec 2026 07:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797435104; x=1798039904; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+meVkULPgwhGknbNX676I4hnJp1e0Fc2x+6KFZGoDQ0=;
        b=zPyCdNxj3ONp3yW5ynpxCw9Z9ntQhMyxZomc1UtDSfvG/byMOGxyu+thzR9E6gzRb5
         6N0NzUNpDxdyhW/tj1iG3FI+z+my4evJJMvrD0OiMev2ckipfdOv5yt7vAjLGE4qRYUX
         Mk18/EwbzzwuVHx9lSRVz8iAGJD4eUURtgOC4O1Eq8XmrLcCi+ThpJk8CEI9gRjxizsZ
         6wNU1/ChwuPjg4i5GEe8irIDgdaXSnbgA3y72zwmSOmDkjflxCGAsfbpahtDMBiuLHb2
         SZoWO4QeyFSehYdZaLTLiNIbf7fVaFsX8ca0X2udlmvS24znztWec4slDG38ZsNYg3Kp
         39WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797435104; x=1798039904;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+meVkULPgwhGknbNX676I4hnJp1e0Fc2x+6KFZGoDQ0=;
        b=aFqkTS62krJqyb3+d3pO/u45HGXvrkVqzHTuhvjg01IXGK4U15hTM2b1ciGgnvbnhS
         uhQ+59Cp2i1S3FbHK8M2bALRvIBg4kpq9tQxqBXe5nW2Fti6t4Yr9+VCn94l0UfeS6kz
         OJaHBPL2fzE6deJhK0v6u3OxulbsrjgnZhOc9NSAbCILDkeWT0W67tCu626GcWA1B8mt
         MGzLpwXMwJWFPlZ02rlS3xGEe3uIeiEfSPaKuF+jnHV8FP0grVG1I+1DVrONrOwowHUk
         lMM9FeOZHJ9aG1FqxnGmxHywjxvcFpbpdHDKURZL1uIdJY5XXxffvV8MFl7OMK9EVydH
         2eMQ==
X-Forwarded-Encrypted: i=1; AL+hErF7Yti2Gq5t1b2xsyVTaQimL371eeZIkd6Vjz4OLIJFeVh6zkJ+B814t2IvE3Udva8VDr7D8Sf3ERWsmi4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCRPT9SF5idAo+vEAwVXSGQ/ldbk85BbVO5HJKhihmVa8rKzDs
	EpMLMdAd/MZHF7r+Axov/3RQW4jZB9FMVaCrgn84azpjcU9ss64a8c+15tjDqd+a
X-Gm-Gg: AZFdTZeZZcJ7z+ZJMYaHJICgNF2YCUm5tCTcQgkWR7buTl/UJCoNnEfza3nuCpx6m7t
	VDgRj/oGTQvUvTgvzz4IQwcfusLIQxh1wQLoIkBZVE854sg4B8p1j3Hvo9EXD5dskXoh9Xw7pgC
	f+OQ5s3uroakUzxlfIBVbBZGORIPzi//7Q9bm6tiq+0G6Mk4ZA6jSkeV71JOtvyjco+BzzK0AuJ
	GUZhaLqBlF/oUuGyNQYsepwbmSJvQOdN2iVWP8X063CgPYzk5AD+Yb9wSS3XdymWrblklVCllZZ
	wUCHHgjGqVHcn4o9mYNAudVDUqLIEo7AeKmXLM33MVv+H0D5s6/7uX9QYS0cp9pJ4lARqgJaKdd
	pGke7abQB/7s1xzsTAaVlE2Oqd3Yh9GwpW03EQNv/lqsMLjZSO3eJbE+HiBA3YgBY9RmOD379Wy
	Bj5TLJYX7ulGDsXQPC0Lrb1v2O4QsX/H3sFBQ/eT2Lh1VfzK4Im7kzsAF3ty5+hJci0oFYReV53
	eDDCoOHZcPf20VPZwclRjBih8zIunialG4cGs/wgSiJEgO/Q8zhYGdyNi+aQlcDL1MVUUBCe+sC
	6Wd/yRGacoQZvkis30+BKIXiu2KigJn7piuZY7ZypDOxdVbDMW+rv9qOPgfhPpu6E0d+tYA+fmY
	gAoFFcCQZFWQ=
X-Received: by 2002:a05:600c:1d2a:b0:4bd:8bd5:f38a with SMTP id 5b1f17b1804b1-4bd936a263cmr49471655e9.10.1797435103889;
        Wed, 16 Dec 2026 07:31:43 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9281374esm31827235e9.0.2026.12.16.07.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 07:31:43 -0800 (PST)
Date: Wed, 16 Dec 2026 15:31:42 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org>,
 deduce@gmail.com, Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Petr Pavlu <petr.pavlu@suse.com>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>, Luis Chamberlain <mcgrof@kernel.org>,
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen
 <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, Stanislaw
 Gruszka <stf_xl@wp.pl>, Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?=
 <kwilczynski@kernel.org>, Yaxiong Tian <tianyaxiong@kylinos.cn>, Tiezhu
 Yang <yangtiezhu@loongson.cn>, Mitch Hen Chez <mitch9654@gmail.com>,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH RFC 0/2] ftrace: Drop weak function entries of modules
 at build time
Message-ID: <20261216153142.043ad2ff@pumpkin>
In-Reply-To: <20261216092130.58e4b857@gandalf.local.home>
References: <20261212-ftrace-mod-weak-buildtime-v1-0-65531f7459df@gmail.com>
	<20261215155952.40471032@gandalf.local.home>
	<20261215222547.2715a8a8@pumpkin>
	<20261216092130.58e4b857@gandalf.local.home>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 16 Dec 2026 09:21:30 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:

> On Tue, 15 Dec 2026 22:25:47 +0000
> David Laight <david.laight.linux@gmail.com> wrote:
> 
> > Is it worth putting that code into the module loader?
> > It processes the symbol table, elf sections and relocation information
> > while the module code is still writeable.
> > It could probably use the relocation info from the mcount section to
> > directly patch out the calls as well as determining which symbols
> > (if any) they apply to.  
> 
> You mean on the user space side of the module loader?

I've not looked at which bits do what.
But I thought most of it was in kernel since 2.6?

David

> 
> -- Steve
> 

