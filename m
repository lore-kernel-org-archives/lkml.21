Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796727910;
	b=Q0wsA/nZG4InKxusT2nEBAfxM4R8fwARATmc3oUBQ8x+nGnG5q1n1LTNLEriLBU5yKhc
	 ZQUgQj2wZSIs8uMDHSzCxly4qf8QSeEPyGUrBqyiBAP5RE9m/fOEmiNESobhDtgwyrVDU
	 vYlSxh7tDC1B6PbcnLjDvg5LN8GYPB2ui7Wk4hdS5Sq4HoyqGEyizlYYqbS9lPj7+WlM4
	 FCUTKoFOi8Q4xvlkTzwboiYbpzrbvjsmnDF3fINcddiHLdqY6fHIyzujVWnz/1G5+7/JK
	 ynsRxd5rFAhGa+ocsFdr5qP5wKm8pAWzH3mHoskwq6yb3caZAQ3xj3CjJt+KOiYBwZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796727910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LftT8tHqb+gjn8iQ6bryTLTF83Nb/J7pVRJ9/zjaXuc=;
	b=XFc9HGKj4PRXZNg18xauCORRBT7CVpw00pJA7SpvloedJfoAg1MBkDGtA3ok+2Ovce19
	 ath0Q+vJGpb8fH2gaPwZDEzORHw8p35PVoFlEZYdP+Mi7Uvd9jHuy4M/T3WFUeeiHbMhy
	 Jrwf5NAAjtGURw9aAOFtoerzzpBou2w39Q86NDkjnr1Ha4J93PyCgp2E9w3+snuReO/ye
	 NXOvoSI4pBp3wZa8mOv8OkMzkU/Udnyo4UI3COWogB+ZV7o7Jk5e5JYfJG+oRlN2Vdw1o
	 q9smeeetFMyXSbitqtVUnGWvHyjdXxsfdfeQ9tOTmWc7autdsDiPYG0RsJq8+fqxq/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRKNBPgf;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E2DF606A32D
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 11:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E2DF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XRKNBPgf
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4c4b8e58c9aso2915645f8f.0
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 03:05:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796727908; x=1797332708; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LftT8tHqb+gjn8iQ6bryTLTF83Nb/J7pVRJ9/zjaXuc=;
        b=XRKNBPgfVJLRVUORTSLNAbA8YUSRps+rpfDbwRhNmICFiCTicnZP8yUE5cP0P7n0+q
         OtwHl4O2ko41m24s5QWMoy3UlCcT8E31qRRlOh//oT8ogSfmWL0mjy0YS/QpSSHzwCQq
         MtEvAUcMc64yga6MAphQRHHSlB9zxALUvPGlQEMh+ZRGMqCTHZ5qDerndEVVkTXpn+vp
         +XNXxSr7jHYrpj0gqeI5S8hhy4e1MVGKY+gbUGceuVyu5u8tYhULjZx0PnnQyUd/3Izp
         hiVN8ya6d0c3xMjU+77HCZZw+p7BjAZVL6gaI2qdlsS6qzQHGb0hKUmwKm70Vw63vDmu
         +7jQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796727908; x=1797332708;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LftT8tHqb+gjn8iQ6bryTLTF83Nb/J7pVRJ9/zjaXuc=;
        b=P1JXymeB5QcpzPJWVI1EtouCf1UdVPM0NjX8AYamLYTEHzUaKDJMpLVpR5FemPjpa5
         H32dk9roLkj2J6gKdXGsUluzU2Yc0WOSRPT3fOilelhgcE/K87AtRUK4NewFTR3mDHqL
         DoNE0W3rEOA1vlQ47i4CjBuMRsIOHEDWpZf4OmTlRsu8i1UUOsU8x/TRpSUnF9IR6kOj
         rci+g6z9sip8HyezlysOuVJD1uundp88jBwvBToDbMysJg44dZJCywKxaC/osP4TuSBd
         ti+ju07acayV7KyC/e4Tsi78G2ZFQR/d/Og5WtuBmhP/yr9F6cqlUx+HXqevPUIj8X1P
         Oa3w==
X-Forwarded-Encrypted: i=1; AL+hErHDONohSq4QIG0AInl7shoL9GiYDucOauaO8bNrEflJilGh1ERocIOLTpI3hWXBleDbGFzdbEw/etOvcWs=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KKOj4NZh9JWlcpwxuxcwwurPtiAcnyqgz71tNPk8bM64tJXI8
	9yLb92Eby4GqNP9USKF/klWIan1uYrgJV4EWwYBPuukBC7Dld0o4h14Y
X-Gm-Gg: AZFdTZdNM0HBDWhC3TqKUc6cySnpSRuUJJvQQB1L6mLxnBUqcY4X4zD4RJoNUcyR5fW
	kLyI9AIhxsqc2rXBUTup1FyDD9+vY9gmtLtJIZ0H6XP+xX9zfec2R7TmlM9iJjIirly0hxnjq+i
	YA6jpOursSo7mezsUZeutB5dj7NMTzcPYXFYVnoLVFDnaJ7d+bUfvBgabLostRbwtz8pkB82V6N
	Xjc3F/zMRDUxlhLtp5Hd0C65Vi+zHiRkEQhKXxMB/bOMhHGKbw8NAKlI55e9TQA1rzn1/33apqT
	ZWRlCjE+EkOscxuC1akJCHMr2M8eyAgyCxjxl6fmwRHvnh3454pU/ZG7Na43CrsP/yoRZebZp7Q
	kOmOBRW92GF9R9OJdW8LCsdS8VdFBbSZ+LK6IX/5TXuU34OA16GSofIonyBwZNGHFrMZlKQSHmy
	dGGv174Tu/cjfRV5JLpwsWmrfcjev7qEQb+lZSO/VG2DthytaTTY2zLOVVNwLuvhiN0rSU+ll73
	EFT4zUMlzHHC4tOs9R3zohYQpq5unSl8OFRyFyWyKlSBEGTuzblTFJ3dT+nh1Qtw1OxnNvA4W7D
	eapEuLrKb2Q7vcyzyAkfIG4/WbO1aLSBdAyi0QQMF+NIDEstTbLrMJdnCaMUGKWLJ17jcAt/5ZE
	0sSzjQ7nnp1P3LOXQ+7Opl/5sNlY=
X-Received: by 2002:a05:600c:b93:b0:4a6:30c3:1114 with SMTP id 5b1f17b1804b1-4bbeb8d75b3mr291372085e9.12.1796727908139;
        Tue, 08 Dec 2026 03:05:08 -0800 (PST)
Received: from andreayoga.localdomain (ftto-lindb29.fastnet.it. [195.96.196.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06c30215sm70186485e9.6.2026.12.08.03.05.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:05:07 -0800 (PST)
From: Andrea Parri <parri.andrea@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH 0/2] tracepoint: Fix stale probe data in system call tracepoints
Date: Tue,  8 Dec 2026 12:05:00 +0100
Message-ID: <20261208110502.166600-1-parri.andrea@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207143031.313818a7@gandalf.local.home>
References: <20261204153452.17096-1-parri.andrea@gmail.com> <e9de6675-b1b6-438d-81ca-d4310380f80a@efficios.com> <20261204155131.24670-1-parri.andrea@gmail.com> <20261207143031.313818a7@gandalf.local.home>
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

On Mon, Dec 07, 2026 at 02:30:31PM -0500, Steven Rostedt wrote:
> On Fri,  4 Dec 2026 16:51:29 +0100
> Andrea Parri <parri.andrea@gmail.com> wrote:
>
> > Keeping the iterator for faultable tracepoints removes the need for
> > that wait, at the cost of an indirect call while the tracepoint has a
> > single probe.
>
> And that's a common case. Tracing system calls is something that can be
> done in production. I would like to see benchmarks on baremetal with the
> latest intel and arm processors with a distro config to see if it's in the
> noise.

I don't have access to bare-metal machines with recent Intel or arm64
processors, so I can't run those benchmarks.

On arm64, static calls are only used with CONFIG_CFI, which GCC does not
support yet, so the series doesn't change the reader path of GCC-built
distro kernels.

Alternatively, the static call can be kept for a single probe: it stays
on the iterator until a call_rcu_tasks_trace() callback queues a work
item that switches it to the probe, unless tp->funcs has changed
meanwhile.  This is close to Mathieu's suggestion, but nothing waits
for Tasks Trace under tracepoints_mutex.  I have a version that passes
the v1 tests; it adds about 70 lines to kernel/tracepoint.c.  Would
you prefer it over v1?

Thanks,
Andrea
