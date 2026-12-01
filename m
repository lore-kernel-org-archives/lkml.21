Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796101585;
	b=Tlgyh42se2p9Vfl7l3OOB49MovFStYD0G5xKb9hwnYDbAz0S+3d8AFd770r8vZNvk9Cb
	 w4WSOO8KeVNph2yUEnAr9N5/4pLJ0RsKU7OXXzO4MGkIfyGZdflfMF3qDJ7VQd0umbQw8
	 +BJhYU8hmQcDhsjRME0LkYiaAK5I1OZbZ4IjN6zKJx7/SrVvY+L+E88BHGoNbE5j03k0M
	 7NMhMQo85pIWc4Y2Q7tTnJCp6Jv980w2pFMexXGdDEyxmP3wyJTDeUy3W9PmnuqngWTsD
	 abTyv4z+KueUJXMZb0p2NLBDkkMoqLxoE5fveWXjMDdJ8o6C91At5gwoZ12VtLWZB7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796101585;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:To:Cc:Subject:From:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=30kZAbpGOEHoPU43MvXqX3D2rWgO17hqwIKgi0KC4jE=;
	b=Cr9AJGhVoTj4ZJXe5bAnpqGHZb12GTQV7bJq5zaKZKAVA0Q6ewDjUjL1CuAzKyrysKkp
	 oMznRV1hxT1huoG2ks3tQjU+cWxAFdxpOHqG8jkxxvqfs5KyYdAlZ+WKFombH7/xR74aS
	 a9WznrJEl/fD1xtHsCm6tdoN9Sxs3PNHxdmTwWF+QVztG6fwwHRDpBnf3fSlL1pxkE6/G
	 GOPMuojh2vYtbAp2QD0fSnUd+3uG/2McFx34y0CzRjS+XprqYPWSJch2KZxPS21XcgqCP
	 ygLoEUuCWxlDJbURfydUMAJMiop48ylofoj0KFWnKjy3RsJ96JpMiW5ydLI/HbYw7fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FG27rbwb;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6E9606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 05:06:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F6E9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FG27rbwb
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cd69954c755so8126184a12.3
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 21:06:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796101584; x=1796706384; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=30kZAbpGOEHoPU43MvXqX3D2rWgO17hqwIKgi0KC4jE=;
        b=FG27rbwbMZmqTJAhoUIAWNl9dJZYzfFwCWFUjpYoP+e+pvP8r+RSiiPZ3S/RkQfL3K
         +Hy0F4b2yWSqUVSptEnlXtQbnM+PkfkKKceHiFnXNbUFZxeAyJTTW3EtEcSvyp5MZGIf
         qir5mtlYXIlU3B/pkQRLCSzPfP0zZYVvAP0F2Gq/SdRwpqXS3kmgAXTs6cVhSLPJGOYO
         PaMTpFQw2+DAEq79ybKR6K2g3t4I/lLLEtYuz+kwqGRvfXyZ3GeGWtLyl7ERhTmfHgWB
         LOkZwkIjZVuldUSvwaRUB2wTzINu5nUxYKOfNi9vNDvqX0R1SmCGRZEk5gZEUI2f6t/I
         MhuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796101584; x=1796706384;
        h=mime-version:content-transfer-encoding:references:in-reply-to:from
         :subject:cc:to:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=30kZAbpGOEHoPU43MvXqX3D2rWgO17hqwIKgi0KC4jE=;
        b=lGTDcBPaEXOE4L2jz6lN8YeweSsd3ZjIftcbuNxPnplU5wnJZZTe5iy8pqtqLWwFZH
         IYT0U9Q8Ie6eSmqX3TQZTnugnVEBaHosX368RHXwiDL7cERJ9n9pK9wffIik6XIlluna
         0CYaHL2OPBCHmX9goJeYlNbuRG6w7Srd8yo89smsiq43s5Wogk1UwTpjGFsEY1Hw95Y1
         OMYg2vUbZSFofjzp5EOXjf9paNGsPTSgLX+MontgYp7ezGQg9PAHA1Q5UX5/q8RuyGJD
         EYoN8o0mP/8Yjs0gQDHyMJff0nZxLPLDquW4KRmr/SfGRPGm70SINhyunBxkh37I3mdy
         7VWA==
X-Forwarded-Encrypted: i=1; AL+hErGTwB5thmxngZN6nwuJiIBl3P1VYiD3tUTiVhRfpNSCxmjNMmcjmsDAuX6OnswxThKwweH4M0o29dAefic=@vger.kernel.org
X-Gm-Message-State: APuU4Z/xsyVXwdK/qvs9B34IiTTQYoWiT2iUhy3s/+jdY9NXhiOZOV9r
	I067DCPfJhkPRnnytmh/K1NI5M6JekCvprAyN6WDXMcbGjPiAk95Xvj6
X-Gm-Gg: AZFdTZciyEaBXKarBzk+P+P8y8Yh18EMdsKyeWdSMgvsMb4lvaidI+bqwlCqN1tEi9W
	R3kACwko+aYksR6yK+pSxrMy+QffwL4peMQYbu3qF8e9WuMNXaq1Bpc26jIYMNFSNZhL6mEDrXk
	K8Kgb1wt+MoiQG235KTv4gZ1bBZEsSq0/dqvr6CM3adqMJwbK1orMPKt+RXI1L+2QF6iASvdlQh
	LqYnOSy5LVLr3AiEpofaOd7pTI1JjdAppFJIyf8MyXMtyTOl4Io2OaKQuEwSJR1zP5B25iT2gNm
	KjTHYtR0zA9JDAo1SFti3XWnuCRpH5k/zyyfgb95OcL0yv0jro0L43HScZSgTI+mW3VO2nAEaNN
	shDcdyidzMAzgQAgQJ5sziUJdWOjKIp5O/6iZdtBjuws5zqSX0B3K3QHktDeB8xDSWZgyN3AjLM
	sOoG6DwJlhBJdBs7bwS7rUn02we83zn257F1ixC0LKXeicswk1lSGywYceFdKEh6QBO8zUdtUPS
	mai2o/Jftg1NO/nJX3hurmDrqVxOItxvSruzNk0p2VDRWF6H6am1v5mEFh47jCB1FLgcFTJ6D/q
	a+rz85V5PM09lV9xlW7aY+PtcaBg1b7MJajqASUD0oOtYembsVF7lANL0zv205CUN1PUNR6kHBh
	wYvAyE3DJ4Ibkcs3XjyPK4lyc3SlJ32I06Gk=
X-Received: by 2002:a17:90a:e70c:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3b41cafe407mr37970536a91.47.1796101584267;
        Mon, 30 Nov 2026 21:06:24 -0800 (PST)
Received: from localhost ([153.61.198.245])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b405ffa98esm58322987a91.17.2026.11.30.21.06.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 21:06:23 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 01 Dec 2026 05:06:23 +0000
Message-Id: <DN94VGIZQ06L.7HW6JYIMAWZF@gmail.com>
To: "Gabriele Monaco" <gmonaco@redhat.com>, <linux-kernel@vger.kernel.org>,
 <linux-trace-kernel@vger.kernel.org>, <bpf@vger.kernel.org>, "Steven
 Rostedt" <rostedt@goodmis.org>, "Masami Hiramatsu" <mhiramat@kernel.org>
Cc: "Nam Cao" <namcao@linutronix.de>, "Wen Yang" <wen.yang@linux.dev>,
 "Tobias Schaffner" <tobias.schaffner@siemens.com>, "Viktor Malik"
 <vmalik@redhat.com>, "Peter Zijlstra" <peterz@infradead.org>, "John Ogness"
 <john.ogness@linutronix.de>
Subject: Re: [PATCH v3 05/18] rv: Add generic monitor event tracepoints and
 BPF kfuncs
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
In-Reply-To: <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
References: <20261126130004.127155-1-gmonaco@redhat.com> <20261126130004.127155-6-gmonaco@redhat.com> <DN6DWMLNI044.39KJNBB9RWCQY@gmail.com> <091bc888a43c8b690df49bdc2292dbbd967bdd91.camel@redhat.com>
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

On Mon, Nov 30, 2026 at 02:56 AM Gabriele Monaco <gmonaco@redhat.com> wrote:
> Especially the events channel has the potential to flood other bpf_printk
> readers, I'm not sure whether that's acceptable.
>
> We can apply filters for rv, but then any other user interested in bpf_printk
> would need to filter rv out.

Well, yes, but one filter drops them for all trace_pipe readers:

  cd /sys/kernel/tracing/events/bpf_trace/bpf_trace_printk
  echo '!(bpf_string ~ "rv: *")' > filter

trivial thing, so I really don't get the idea of introducing extra kfuncs
to behave like printk-s.

> If the amount of messages isn't an issue on the standard bpf_printk, we can just
> use that, users are going to need to parse strings either ways.

bpf_printk is based on ftrace/tracing/ring_buffer and it's definitely flood-proof.
Last time I checked it worked from NMI and from page fault handlers where
normal printk isn't an option.
