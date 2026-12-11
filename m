Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014617;
	b=SsM0/Izbiok7Bq6lAUSuiRXsLh/vPhu3ws1nybl+vt4oeREWXPNOleryHOaUcxIOxlYk
	 kC9nV/oLY67z14JtGsHAMRopJKHsSXx01RV5sXI7RTapo9bpFR/8N0ElW5TAFyaHiLgcp
	 L9ZRLymSVdFdH4rtdTfVEVcvjCm+iu0K3Aul1aDzGwi3tYVDPhiHkRt3y/tPfmHqqRU0B
	 7ut+A9sXOq+AQ5ldw//Z3zPFlPoItem15LwQdtsbAbZnjzRd1svAdj3Hw0cAXf+ZjE2tZ
	 6Evc8v21JciI5ygA9sTrnLPN4+yLsOAaaaUdWjscTR2xlhBbVm31RAAUN8oV4dKmOSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:From:To:Cc:Subject:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
	b=wrl3O32un2HeExfnzJhu3FAkY0Qgl1zXVYwCd834LuZhUHJhrhoZgOp8oaT4yHVouFLr
	 vVtDiHE+hhE2fa0FbFA9JKlhqRhZQ8nn0ItOFNKusoTeETfxCMjjn6qi0WYpTUPVEJ123
	 t+x43Ey5Soy1vZLaoN52oV456BP9vl8dbmhP5hzBpgAQet0eyaisTwD28akXE4pEHewcU
	 4Uj6fFVp3GBXr+JzBpbZLnndQpoVujHi9XOftuzzlCv2MAUqYvH+hCz9ZcZrwLqcgcxX+
	 Vn7qs7JymltYHWTDOnGwq254LJM37fwwFuuQtTgC/XlRIFY8sG5i/47KnsLhrZbf3Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqPm1e1d;
	arc=none smtp.remote-ip=209.85.217.52
Received: from mail-vs1-f52.google.com (mail-vs1-f52.google.com [209.85.217.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5343606A688
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 18:43:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5343606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lqPm1e1d
Received: by mail-vs1-f52.google.com with SMTP id ada2fe7eead31-7db2031924dso769257137.2
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 10:43:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014616; x=1797619416; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
        b=lqPm1e1dWYdAHT93V0CcvZjnTgS6J44qtp7ctZ+ZWGWrV65k3KqKLePiHXRSha/8uw
         UZ6IsBbVeF1eI2Vs3vdchceSvCtwGjpWzgBHFjBIt+MVTF4BKdw7cb2jeRuDpC02/EsM
         CuuROQyvtuZWGntZqyE7xdfhonqhLUegiSZKbtTlczgCBPblEjCbX9Xn3ULxK80mrQW5
         Zmmi0QyFcWmcAezP2QyiT+P4LBRMsebTz3Vqfb1a9kTbNqWCgRW90IcnSQNfbfsYlKRj
         7mszKz//ONBUO1dHHjKANb16v4pzzZfY+zXwGVLK6fRVH8hbDxHdZOhL6dzirCPDM3DD
         In1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014616; x=1797619416;
        h=mime-version:content-transfer-encoding:references:in-reply-to
         :subject:cc:to:from:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YCcht6UJLpCmh74cnxr9WyZITAmcHyPu+0/PPNTQyoc=;
        b=Sf1gN8jJCkXiqDrmVneAhbkPclPGZxkGi1hIByHAm0VJPHZPmDivUolcszPFjt8Pxm
         o704YN9iT3VTLDjm2H8JpYq1B25FX5BQ//UiCTVHrMGT6gR/CC8iAxMYy3WWW8nWZ/z4
         W2oLs/9HoUHN/jpwitaPtSquvDgLYIOuMbC/xJqyuGy2KZmIE9QutlsiY0y0bKIUzHMe
         qifB8YQWM9sOgQk2GGt3ykvajtl7y+mdsDFU8WnsJVShuoFZ3fF4QGfKSnhDpblJ0JM6
         cKTHIhWUQ3g3YF5nEpP30BBkYpPz8hrUw0DtAosoBuQMXkCy7ead35kvrs5ihGLtJSBY
         xawg==
X-Forwarded-Encrypted: i=1; AL+hErGUqwYzRTNSUsXr/jxZEbNmD79uKOaeTIe3qfCBtdWlT5GGkl9rbZCDb5wT/JUJcutv6e6HWawUu8YbXw4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFvBCGxWiuwL9AoKFtwbyksc6eTNvNjIeNjEkghh2O3AhxFa64
	wraQN4H8+fAq/6A+PkEeLqCqUtBEwkFy7rkhhJneEE1WlvZiXv2Reo1x
X-Gm-Gg: AZFdTZfDv83bnQeqVwdLLOP1iz0AvTZv3mKp1OOZTaeOqL79yFRYc8hfITQg+O4YmPx
	iSCN0oZY61kxB+vx933egPfrFFlbifuTIlPdtxbXcJXOsXCrSFlZUJNIw2Aa/uBd2MmtjjlcSdP
	rRKTkKl/5lqyCHXa44aTbC+HuguAXOP4tA9oeJDgKoEbVlWXcNZSqMSoHSONNEtY0JMNmaZQ8tS
	Uv/pzWLEu1l5kcMJcf5G6Ur7VzbjQYm1TabwPJqwzc7gd4SPUT4p3XmAo8rPjR6G4WkpGWNdwFf
	uonHlS19GDQkpiX9VBXZN7aCbB8WjFOxHmX+nC6+rxTpNxqksxAamSMNgNgKe4OQbnZXNvZRkXN
	ghZzn7MDX2ejQiPrtq9QXB6v/UgahXeBAAAzL1MUbW5lnzIpGVmHZOUg91m31gD0G48mGyj/x78
	9nnYr8QnaGLCFy/HxJorW6ki0Wn6dIZnRnojNjfdkF/Ts+yMsJmsY1Qc+imXuqn9o7daO6/YTV3
	yIhkYqPlLm7HFUYJXcZgBFG+tPHHDJ33ZO7R56bDZhr67Kxd61D3d4j5xKM25+ERMJ2m72Mz8Ze
	B3pdIoHPXQ7+7A9Mf4pUxAFl6OpbvO4hcNGCIS6AnBETqjsJO4muVTAkLtQACI3sIdxdtLn4la1
	TMqla+JA67s3rGMktKxGtMytkZwlxDuEsFA==
X-Received: by 2002:a05:6102:4414:b0:7db:276f:bfe1 with SMTP id ada2fe7eead31-7db732960d6mr2983403137.26.1797014615386;
        Fri, 11 Dec 2026 10:43:35 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d148762sm1314599241.1.2026.12.11.10.43.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:43:34 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 11 Dec 2026 10:43:33 -0800
Message-Id: <DNI4IKK5OZBN.3V1KTSZM5TESU@gmail.com>
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Andrii Nakryiko" <andrii.nakryiko@gmail.com>
Cc: "Stephen Brennan" <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-debuggers@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>, "Aaron Tomlin" <atomlin@atomlin.com>,
 "Andrew Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko"
 <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Daniel Gomez" <da.gomez@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>,
 "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai
 Lau" <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>,
 "Nicolas Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
In-Reply-To: <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com> <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <CAEf4BzbXoVVbZXvVNCyiHqqWnJw3xwjgebhJFqvPiraeULXfCw@mail.gmail.com> <DNGP1L603JBO.19Y8XCLIIOWHS@gmail.com> <CAEf4BzYnXyerYtm0E-8wy4k8c2VN-uzd5ErTrbOOPEBfXrC2RQ@mail.gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 11, 2026 at 10:23 AM Andrii Nakryiko <andrii.nakryiko@gmail.com> wrote:
> Seems like Omar and Stephen would really benefit from having ability
> to have global variables embedded, while keeping much larger "tracing
> extras" BTF separately, so that's just another vote for a separation.

I see. so the main use case is to keep global vars in vmcore memory.
Fine, but then there is no need for separate .ko, ELF section
and sysfs file.
Just add them to base BTF under bool kconfig?
bpf progs will be able to use them via typed __ksym.
That would be a plus.

If we go with separate ko then it can still be one 12M ko
with global and inlines and kdump service will load it
at boot.
I'd think for drgn run in kdump the inline func info will also
be useful to stack traces at least.

