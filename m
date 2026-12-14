Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797226890;
	b=lPHbFOdh6MhnLDJ4VgtraqGGCJ2gMa1e+zkFHF1hTyx0t/x+SceHVMDvGzHMg2BTbMac
	 3RrmCnIzOIzNoYTF36DEDl3woRC/JwMTlOHjp6Iw87rnvL589rUWkySl0ZfoXC2mVXCYv
	 cPjAOKUIqDuDusPvBJJ9YM0rR98hTmo6+TRUbtQYA/BWztl3sbxhP9pYJMYqo20rzRPz8
	 IuwMKtgd6++FmwNQCJIvLWFCUGW/2QAf6nlgjXU958DP1jqdNAYcZ0si62RwHDrzgtuxW
	 07sQOFHkkMn9FybHHi3Q1v6zxrR3KWxm7hFqJvU188e3iH+er+mdPUN6XMS8Yu2Y9PQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797226890;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:MIME-Version:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=CEu43mfmAl2qXqCcMAhhMQwmwE8E43Y1E0R1S5vRzDg=;
	b=m1MrRuFm/cQLDE16VilUzLfX0PGfA+DteKTXBAYGSDC5uLddnegB2k5TGkHCsDqrdEN4
	 5KHqKs6J0bMeipne88loMunOXiL2pNuyzeyEycanGg/gMHg98QoI0dmnX6xZZNLGjyVkC
	 K0oa9k8jUsq3lJDZQ0mFdfimwtXZYbBAtEt5MyUZ00tWoxON/W/zVhJjERR3I3XunN951
	 3xb0UNfCgzURy2ac70hjmA6IQ/7N6AhVZ1XakR0S8O3KW+iKHnxwhdpHnB6grLTZYG6wz
	 9dyNoM0TMkVsDeSddHeChYbHLq1frRlGScB6vVYSTX5eWQ2OF8wbtAYGYNmFEkLrbRA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw8AtCu2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3D8606A329
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 05:41:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C3D8606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Kw8AtCu2
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b62e916f9dso2366846c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 21:41:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797226889; cv=none;
        d=google.com; s=arc-20260327;
        b=G8+eVh0wsoKA3YgIL3BKXbZrTja7C9W/lbJxyrIrbKwM2hP3A2evD3H0HAwuoGIu9A
         d1cHUcLBDG9uT1geVwt9w9mZ1rMbKTAk+dNI3E9wB3xuV2oHNL+vFUP+vZj22KAseN6s
         CagticnJ2WTrYFEZ3Sy88uoWmFwaqet/FieU/4Uf/CWG3J6ODUwvmhRWEh8PlKJTtdQc
         vCHlghhYaWbY4u/+NU8mppqKl4qJwObrA5jLKK15GGlZXotU1o8j1nToAa2IE5smb3vy
         NToe2Jnb0WCUj8FS1p6pJ0CAhrtPrbzA1ZJUwrCaMp+sdII/8TjOBIZkYXElfpfTWlLs
         /KbQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:mime-version:from:dkim-signature;
        bh=CEu43mfmAl2qXqCcMAhhMQwmwE8E43Y1E0R1S5vRzDg=;
        fh=ONFyWNqcXdp028Su7bKyygHC66A32vPy3tJn1i+RRwA=;
        b=H61Ne1ZYhNmdUqvIl0VFK0vyo2FMli+eZH9LoWRZQyzCETQqzpn+IPuf4XTzy/2EhS
         VPncCXqiED8uTkBLDVDRHFOZuYmk1NPM03YvCBAMLEAUAWJY/bkoQt7P/tt+k4sJqA6k
         nb/1BTh9BsPuk2CTysh8aqo6+etW9YexMTqgL/QYKlotTTbuhTDz3wftEExAbqbOITER
         eit9caw8iMSXzASIGuK33HGsB1lNVuJqy9Vra3SQ5CHRsjCbqHe09P/lIvdvoYjgwnoV
         EYqqRDhFonJC/juIPu1aQWfGg+ixmglj8civHhhw7zB3qshbcliJHkVv4zAl+jvGcOVA
         aMJA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797226889; x=1797831689; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:mime-version:from:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CEu43mfmAl2qXqCcMAhhMQwmwE8E43Y1E0R1S5vRzDg=;
        b=Kw8AtCu2/pIItlz8RbBBVtMh4puyvwFBROkoq1cm8tJX1j3NN4RUHT3v3uQ1tOTj9y
         Bk2nxj5sMZDc7vsp8nd+d9AgYn8S1OIbwOc5QfYEXs3zRTbm9NnOFZEytdBWgdsltH/f
         PU0ZxC0OfaPHWT5UQkD0F+caIHzx2tbVw9U5r+v4G4YT+j1U2tinsNjzxsMd9ZBxJovz
         QuwZ7hLgG2YftMA1bqkHrTv1JjsbsDVydXvbUb8SOEg6lpD6Mtb+0PP7FjMBEFeulz3o
         4B6429+GrCOKGCLXJln1s4uMxti15SgHKSZGuIQ80lPxOWjjOszrU11YW2rKK3bwHUgE
         +aEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797226889; x=1797831689;
        h=content-type:cc:to:subject:message-id:date:mime-version:from
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CEu43mfmAl2qXqCcMAhhMQwmwE8E43Y1E0R1S5vRzDg=;
        b=dXn2WQnAjr9VF4bPKOYbnemDFiOij76AeMuX33C/HnUJMR5xLQAxf7Qa951WzQccXl
         FNpUhgLGVA/hX3BStTUfh4VdhMO93PhL3CTgbGx5XNKoN+9HrS0tMwYknFLf6DyaUzHK
         1IBl+JYwR/t64hagyvFQuo7d7Vfm7p4SY7ZTG2Pe6lgGATx7fdVryDB9in6qe/O2Sf/u
         YeeBv+vFG5B7kkNs0khoeomsxkVQxTtfZoqpl2KIN361RDHMXCzIKN4pb8b4CtQp27CL
         FMDJanKILZxaAE6x+ZDIgIoAjjHXHunOCYbXpjqVQlNjaxiehRI3u81Wa9hvWCWXrTCg
         ZZZg==
X-Gm-Message-State: APuU4Z8GAW+2ZoQoTMMyzsSO4jtxzY2IgNKt6mvm+ljP5iUpDoZWBwa2
	UL7f5wabOssYFpD8hhExs7RRM2APPA+slKtsK9/ZdufNMhsf0DzbSKiueZ/3B415ilAVR0hTo+p
	Lxqr7SJFyhiTUEKrfhdpRbPFl0uVSfI8=
X-Gm-Gg: AZFdTZesXxOMpWd8o7FHoTP+AxFTHM0oQilF49KyrvAek61IPWA5/tYMy5viXdzAjMa
	kQ+mi6nsILHrlTt+Jr3c94bbpOLsOUJzYTVVvbX6yxekywc88y8GvTj8lKxxMOF200LLGO3CIVG
	FyP/7KMvAT8h2zHpndnp98CLA/LASVXrstfV+U38a2kgWOM/6jyXHNJqtUucWO1LeEZVKw6pgMM
	s4jckG9dnIKLF10srwzqaP+zAixuLxyoFOJ4sJPxdkQIdtXLxmhMIvSpU3JX2MbE/LNAgxuP4se
	Es0vtlIM1MazaNuWOCQEOWV0COfZ/93CUxahe6oCk7EflQ4brnMTfofaWr0obN5Dbd1+SXDkA76
	YGfKUYU2wyYhtfZrCap+yHVQSfS2IjURyaeJa+BIMMRmOvo3tn9MwScbwQnhjNlsdsxVczeY6KR
	bVkUFxumA=
X-Received: by 2002:a05:701b:4187:10b0:1b6:15cc:b7ef with SMTP id
 a92af1059eb24-1b62532c05amr4351287c88.25.1797226889449; Sun, 13 Dec 2026
 21:41:29 -0800 (PST)
Received: from 407408718192 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 23:41:28 -0600
From: Uphold Justice <justiceupholdyqm@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 23:41:28 -0600
X-Gm-Features: Aa3M54qaEKuYCfDUa5eL-NKTLckA9ZOIjGekuop_ZnGeyKoslF0Z5Ax6iuydGr4
Message-ID: <CA+TLk-4W+GznSHwrKKRXvQ-U8rqax290BCoJ=Qa7WwuykbTvpA@mail.gmail.com>
Subject: perf/core: PERF_SAMPLE_RAW can overflow the 16-bit perf_event_header.size
To: linux-perf-users@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, bpf@vger.kernel.org, 
	Peter Zijlstra <peterz@infradead.org>, Ingo Molnar <mingo@redhat.com>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, Jiri Olsa <jolsa@kernel.org>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>
Content-Type: text/plain; charset="UTF-8"

Hi,

struct perf_event_header.size is a 16-bit field. perf_prepare_sample()
adds the PERF_SAMPLE_RAW payload size to it without checking the
remaining space, while PERF_SAMPLE_STACK_USER and PERF_SAMPLE_AUX
explicitly clamp to U16_MAX.

bpf_perf_event_output() passes an arbitrary size from the BPF program
to perf_prepare_sample(). The generic helper path has no
PERF_MAX_TRACE_SIZE check; tracepoint raw output does have that check
(8192), so the BPF helper bypasses it. The verifier bounds the size by
the referenced memory, which can exceed 64 KB.

Reproduced on Linux 5.15.0-198 x86_64, root with CAP_BPF/CAP_PERFMON:

1. BPF_MAP_TYPE_ARRAY with a 70,000-byte value.
2. PERF_TYPE_SOFTWARE/PERF_COUNT_SW_BPF_OUTPUT event with
   sample_type = PERF_SAMPLE_RAW.
3. Socket-filter program calls
   bpf_perf_event_output(ctx, perf_map, BPF_F_CURRENT_CPU,
                         map_value, 70000).
4. Loopback UDP packet triggers the filter.

Observed:

    raw_size=70000 data_head=4480 data_offset=4096
    header.type=9 header.misc=1 header.size=4480
    expected raw payload=70000; header.size is smaller

header.size=4480 is 8 + header_size + (70000 mod 65536), and
data_head=4480 shows that perf_output_begin() reserved only the
wrapped length while perf_output_sample() wrote the full 70,000-byte
payload. Userspace parsers then desync and may skip or corrupt
subsequent records.

The page-masked __output_copy() keeps the write inside the ring data
pages, so this is not a kernel out-of-bounds write. The trigger is
local and requires BPF/perf privileges; it is a correctness/DoS issue
for the BPF program's own consumer, not a remote or unprivileged
vulnerability.

Options:

A. In perf_prepare_sample(), clamp or drop oversized RAW samples the
   same way AUX is handled, and mark the record.
B. In bpf_perf_event_output(), reject size > PERF_MAX_TRACE_SIZE (or a
   dedicated PERF_MAX_RAW_SIZE that fits the 16-bit header budget).
   This restricts the existing BPF output API, so it needs discussion.
C. Add a final header->size <= U16_MAX check in perf_prepare_sample()
   as defense in depth.

I can test a patch on the 5.15 setup above. I used AI assistance to
identify this issue; the numbers above are from the runtime harness.
I am not subscribed to the lists, so please Cc me on replies.

Thanks,
Hanyang Zhou
