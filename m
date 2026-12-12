Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797099111;
	b=ziWdE6kmN4DJurlftWOR7mQ3vMR8YKEtlXkEFlrBtCZpHlANKrVflnP7UU4FB4CvQ905
	 +w+So6/iM5YKMNZC3eMwO2vzVtIDvMnW1DhEV7tqUsVzced20Gfy/2BEUzPEstG9LG+W6
	 dt1jatEsO4PDcrmQr1Xk3wW3fQ8elrVyvrw33RadddC2332UawCYSBh8NjXetLYxO7oO+
	 56Pry/NJQaIHu3MtxtTNCCZ5qlKeurqBMLZTcDPCAwF+Ro33TBSDMIYqkhqBC+P7V28Et
	 o3EACMAvb7j56Oaj1Eh239PQxCAZsbB1v8xPK/xXOFfLwN+btkg87AlGj08cbSjeZBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797099111;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=pycId9wKiLDqStLy6OhieyNbJIqEf42KX0WsOWJ2x0s=;
	b=wXX/dIDVGQpMkhOEVzFjXpFpIgY/Hs7gXvvCGLCqkqKReSQFivTf9SkOBoA83JxkOwPy
	 s6pVqUFK/72Rk+9GpQ6LB9iX5QAcjE0aqQn/UH5YbX7GbTjwHwPDBYqBW2Nhyz9Im9EBa
	 J9+EG+hPFfpPTwGAn3mFiHfnvkc2/qLY2hIhHw5DLaoFAO+S7+3iRLLi4S511eV5QtdaJ
	 RyS8v1wnFuhO2xVZyVxG60a+CPwY0CFwJPUsHlEft3IMJXPX03xSV+GP5HXfrsTYlo8Ck
	 nvfbLdBlaR5R2+wzbxE5hOxcaEeu2+5abR4GnAGa4jeLboT2mXQlKa7Fapd0jZcCplw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NRKAW6Cm;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 194DA606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 18:11:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 194DA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NRKAW6Cm
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-702fd86d674so2590144eaf.2
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 10:11:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797099110; x=1797703910; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pycId9wKiLDqStLy6OhieyNbJIqEf42KX0WsOWJ2x0s=;
        b=NRKAW6CmwOuL84xvEN59VCYKpMvmqBa3imAAFW9t0W7RGXYvK1ndUX6o2HVjtwxsDi
         GnaN0zmKCV4JKvSQHsTSmgxDo6gduwMJtFRDeYgbmkHjrcMUe4JRZ05+ISemTa3rQ+ns
         JZOfsqG2Zo+6RUgFc7kFEbdWA6ZY6CuNvSwHh0ofxw2jwxsgNfXeQmdEMmle0mY+zSWb
         LM+kwo7Qz2j/pdLFri8rR7B1aYNnEKz0xPRDpK6B39cR4sF4lAv527BG7W0MUziaORuj
         EQC20FDgwS/J/3LKocktLrraaDk1qEd7JR96lM7hS8MolFS1WhllNg9/qlOVFvZ6Sxue
         E1Zg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797099110; x=1797703910;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pycId9wKiLDqStLy6OhieyNbJIqEf42KX0WsOWJ2x0s=;
        b=bCPe6Bgv+UoHbQYW6GuVyv109NTht2+SFjEBt0GBMSBzMm3vFfhB9KQVurHOZshOdu
         Pcw8u3BxJJ18ZsG1rwTsHCo89Qt8YQ7qKDh6iauXjl5+VG9MyELPlTSe4LhX/LcAlWWV
         JUqXs9uLymwUBBx2pNt6W49OMonm/pNnN9JRvh/6EAG0hr297SCG3e0RO1KbVQSgp61y
         AWqIifsOYgBAblXWx8ZcTM8sHixh3XsGUM+UzAjinddcDNxy7501aBT2dC7BQH3I/Zri
         cPYvkZf+hJtmDvJjZ64I6efDAos56rUQucxsPjJXfTk1U0V6ETzgJOwGE0ReqnIbUKp+
         nHaQ==
X-Forwarded-Encrypted: i=1; AL+hErHdWP9UAzMBPgUI+DWxQlyY8USSmvvJinj/s1tyWE5CcAKfTv+E5xY/A/CuS+6PxlW/nW4yr/BDQ8h50Go=@vger.kernel.org
X-Gm-Message-State: APuU4Z+1OXSlTAD1j1/tgLZB9s84QUb3ySXN1uMeRfLgsuRz0zxsuO0V
	dtT6Yey24pjEodD88YQ/3iIBVCp1uhTQ/k9bp+QacShJzHm9yXnBA7Ot
X-Gm-Gg: AZFdTZf9U8VZcOBe3RG6cVJyY8zvsVQlUeJ6x78pvct7ZWSU/wQAGMIgrcUKmlD05r+
	BZwvQ6wYHsipdu8dMjxgVidT3E9Hu7sQuYIt+ZsvWetrIwameZI5Uv+Tnq+KnQa9rDhg2qx8UP8
	5dPZQr7JsIiC9vtZKocnRZy5aaRwcmcQ+zMyMCWIiBkg2K0lstiM8ACyc3IFP2dLHVZT6Sep5V4
	IEqc7HFL4oVos6oDbkZW2nUx1U6gnrgwQiFRtQ/9YiH8RyCHJC5bkCcQNgno46p6etgUG/J3fRA
	2hnfjutqf3L+DN8QhzerH/ifMxktNhX42EvhcOdIPZn1Wv282bD9B0jwre7riBelQDxSzVEGkBl
	Tl2J9WmcaW1C0eaBd560vpy+y7pdfAZEf9WMFN2sKszq+OviFRnV7ahRGqzuGJnNS3Tnpcw1hHM
	D5tB3f2/x4ax/fI4pp2vfsSn2oKkk0LLjAE6I+8ixfW9UwQuitHqtd3RNymdZL94OEmVZAwmWpz
	xtaddvtFhxXW0A5v6xuGqBY5qRDb7CGMpiHm/Jd4M5qOlXwvvHJVaxrjE00RIehYybt6gCKNXpM
	faUUzlAGICscg1QQQsMBxTB/8TujARyW+RE6tM2WAjzD74AplKwDttfwab++jxgOcvPYXXVeBtX
	mx5ThPr3iOB+K/OopBhsX4cQDC+Pke2kMFVP322VD
X-Received: by 2002:a05:6820:3109:b0:71a:df61:2f5 with SMTP id 006d021491bc7-71c62390711mr1610218eaf.20.1797099109781;
        Sat, 12 Dec 2026 10:11:49 -0800 (PST)
Received: from starship.unifi.local (107-216-42-6.lightspeed.austtx.sbcglobal.net. [107.216.42.6])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5b79c428sm808862fac.12.2026.12.12.10.11.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 10:11:49 -0800 (PST)
From: Lawrence Lin <deduce@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Lawrence Lin <deduce@gmail.com>,
	David Laight <david.laight.linux@gmail.com>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Stanislaw Gruszka <stf_xl@wp.pl>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Daniel Gomez <da.gomez@kernel.org>,
	Sami Tolvanen <samitolvanen@google.com>,
	Aaron Tomlin <atomlin@atomlin.com>,
	=?UTF-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Yaxiong Tian <tianyaxiong@kylinos.cn>,
	Tiezhu Yang <yangtiezhu@loongson.cn>,
	Mitch Hen Chez <mitch9654@gmail.com>,
	linux-modules@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] ftrace: Drop weak function locations of modules when loading them
Date: Sat, 12 Dec 2026 12:11:38 -0600
Message-ID: <20261212181138.596259-1-deduce@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261212091029.71b89c3f@robin>
References: <20261206-ftrace-mod-bsearch-v3-0-2c94043621d6@gmail.com> <20261206-ftrace-mod-bsearch-v3-2-2c94043621d6@gmail.com> <axbZLf14HnDcko0K@wp.pl> <20261207181941.3384cac2@pumpkin> <20261207133246.566a3ae9@gandalf.local.home> <20261210170918.983659-1-deduce@gmail.com> <20261211093604.7a207671@pumpkin> <20261211170315.3a0fc351@gandalf.local.home> <20261212090645.7087d6d2@pumpkin> <20261212091029.71b89c3f@robin>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Sat, 12 Dec 2026 09:10:29 -0500, Steven Rostedt wrote:
> Do we do that? That is, do we strip out symbols for functions that do
> get called?

Not by default, but it can be asked for. INSTALL_MOD_STRIP=1 runs
"strip --strip-debug", which keeps them. Any other value is passed to
strip as its options, and --strip-unneeded removes the symbols of the
static functions: kvm.ko goes from 3878 function symbols in .text to
1720. I don't know how many people install modules that way.

I loaded kvm.ko stripped like that and read its call sites from
/proc/kcore again. Of its 1507 sites in .text, 18 are the weak ones,
629 are in functions that lost their symbol, 860 in functions that
kept it:

              weak (18)          stripped (629)     kept (860)
  for-next    nop                nop                nop
  v3          call __fentry__    call __fentry__    nop
  build time  call __fentry__    nop                nop

Records listed in available_filter_functions for the module:

  for-next    1507, of which 647 as __ftrace_invalid_address___
  v3           860
  build time  1489, of which 629 as __ftrace_invalid_address___

So what David describes happens with v3: it cannot tell the 629 from
the 18, drops them all, and those functions then run with the call
left in. With the weak ones removed at build time the 629 keep their
record and get their nop, and only the 18 that are never run keep the
call.

The build-time prototype still has the problem from my earlier mail
with those 629: it took out the check in ftrace_module_enable(), so
they are not disabled, and reading available_filter_functions hits the
WARN_ON_ONCE() in t_show() when it finds no name for them. That part
would need the check kept in some form for records without a symbol.

x86_64 only, as before.

Lawrence
