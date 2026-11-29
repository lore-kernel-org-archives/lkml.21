Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795931500;
	b=PqJfu9j71p/1kJ6AUIwBA7hsUOa3K6ZcC8nriTreL5WGF9oo83S64KvWggF+oz7Djk9g
	 tK52pjUe6cW8C7PUmux92RRvNFp7rPKEGAOByKhnZ67s9ubgbfp9VBCUKbb3yvQehBIez
	 nVNpGIJXzAwXRi3AimsfTs4a9ropHjfaQPmPQ8lmaiMhw7mF4W3UaQAZ8jusfMbP6af0q
	 klrjjxDHzzbT0FhZ3KAlhv0HuZjDJdV01byE5rSDCFaia8REQEO2sEoC0pl6FyIz4nZVO
	 ipLHBEHYdnqMn6eGqMXQLdNACGHZEBwN9RwnC5556GjF/YvX9iJmzr9Gt/QVN1ND2VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795931500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=pYttxxjl4h5QatlhJLG9A53oG0tSfVreSYSd2jOnaaU=;
	b=fVZaZJW0rqsgR9GE0E1IQyfZlJgXvy1C/tDZSv2GCx164kgHWK46XraKsHPLfwz8t4pN
	 pqUX0jF8DtSnCswHzLy7OfYFzgCPV6kk8nDFhPA+8UUdqUUXGW1mIDUAhCU8SfHio9CQz
	 AdXbp+nCaTCBHViM6nmqTowSrI/7zyWqeVglHz7hj9XasMyhJ0YQnz7X0VkuWKiT3NU8i
	 AV+XTUFZpD1ut6OAaJJKnyAVyDBGAUeIoqkHol2wOTq5pM1itxs2C38e15eaPpqcjv2Uf
	 yqMSU1s23qYgyUsu2HJkTlaMwsHOD0WNU5iZpFwAGgi3DiXJKa9ZOAcJLgud+XWloNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ljnxOdMp;
	arc=none smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DB28606A329
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 05:51:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DB28606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=ljnxOdMp
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-675617e81f9so10708654d50.3
        for <linux-kernel@vger.kernel.org>; Sat, 28 Nov 2026 21:51:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1795931499; x=1796536299; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pYttxxjl4h5QatlhJLG9A53oG0tSfVreSYSd2jOnaaU=;
        b=ljnxOdMpgkj/FTwEgBUBZZ0mLiBPDgBvUiWjvB2F6C9oetaCPGYD9DzM+IP7KFhwnU
         tfWMdJLjP3luqwE4qnuQosEmj61uekOGmSPlIYTzAGiEbCg7egcHhGlbPhlhTbIC9rLb
         cYLZTc1TqgnPrGvq6tqm/MbNJupqx4J44p0xQ=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795931499; x=1796536299;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pYttxxjl4h5QatlhJLG9A53oG0tSfVreSYSd2jOnaaU=;
        b=2DDAMi82HsEiOLw02zvlbdw67hAJjkAXIsYiFMdGcN5iDxBIwMw/G1P9LSCTznewUU
         g5HgnSKosXTfPAMB7QJI8PePjC1dBDMj+0k6LUCwS1DVsn4VD+m3VCewNxchF0+lOQ3v
         trNj77Dg//N2HLyDHmakw0kOOnhOYC4qS2ENs6/RE8CNTJKa1Xb0NNnJjDitSMxojAmq
         XfeAv1mtbIdoouQin9H/0TCWXz/c+48weuwCbhMAiC0r/8SaXbzxydb8VfKU/Sl9lfhZ
         kOBfLb9QLJ3LgOgkmwsRaPfxIxRvaap9Dv8weNMoLdeRbJqiGCHIjxuzkKIMyuKgYgER
         zfDQ==
X-Forwarded-Encrypted: i=1; AL+hErGoseo9vJKGK8C4Utdy4mJXu594EPR8k0CNuOjRPFc3DHLu2pqq394jSHxE69GVztv7XNRB2ri99hWTDyI=@vger.kernel.org
X-Gm-Message-State: APuU4Z8MiZ7PMFyVHbKkp3cDXfrK85pXw8B0cTeJJGTeMaDx43oYHJH6
	icjaz/Hh2YUCEpyigShuPqPgqZKrQZQJrB7Kd7SfoFUlemD/v10GFpDtkIydrJaLesA=
X-Gm-Gg: AZFdTZczhmNyL+0kCI6PqDW2GLerlC0KDZ0S23xByS9SVXixJt6pRJm11Xvq+pOM1HQ
	dpg9rl/6pVWWFSTafXqqSXQXmqmN9W52lG/r9DoOtQH7icuOO3nEU42hjIN7KBaGGLDU9aBZpxa
	ADxqbz2aCj5dyKaVByFIQsi7x52hHa9qluz+MFKeOJvtcBRnnxqAohrOz+H43Bv0JfQ7yBFlYBl
	s0OUQcDZO8vY5vyrdvr9wxdVF3xLEXJKAK8WvFgnP1Hr9Y3YqO6KEC4Ov/k+oZ/touUrJqmK+wa
	DH6LzF3LP9c227kxQjf7fC17yK4ffqaM+PGbrz+7qg9WqrtZidiQiHLPfLBfY5cqH1dPJ79zxCu
	G1J6Ue8DzOjfFosMe/mVvNDHsM9Lt3xh9K8EeGu0+Zd2tcsWsK/dnpQHw2TtRETsZZ5wmOZNtRI
	CSYHAsEccF7h/rEvhsJ099RGMT8X687WWDqw3T1UTS5QJ7rSM22vuaFPElttYK+4xt3Ld9ZoGQX
	qSBNLdp4y0bdoB5Xc/kpMw13zCm3aIwouhF4l9I78QqvdmAorFQjwHFNY+qA76I2myS33Jisx24
	RrGGroZRrzXZNlRYiUB3JV2kZAw2Ty6vrNpXIIaqPH2VcBPe3UZYf1fl9CJPXb855NEgcBxSntl
	LmkeaMEKSI95BC61dqPWcA6LkpjCGAuXDbkVA4AO7h9GnJwDtXsQd96B6qVDa6jXzdB8XZ0EHgn
	mO2DbyXRQedVKiHW/owEnF0NduDqTziYXY2T5FQyvMAo9LVkaEDIGAKiEb6yRkFSyNxlGUVoyhV
	VBVKn03XGt2tgYtK9UzMCE=
X-Received: by 2002:a05:690c:b11:b0:8b4:c9bc:e129 with SMTP id 00721157ae682-8b5204e7a1cmr141959387b3.49.1795931499239;
        Sat, 28 Nov 2026 21:51:39 -0800 (PST)
Received: from [172.20.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202b085bsm115595577b3.16.2026.11.28.21.51.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 21:51:37 -0800 (PST)
Date: Sat, 28 Nov 2026 21:51:36 -0800
Message-ID: <ee6684aab8419d0d4c7484673194b61c05bfd388.1795891579.git.chris@chrisdown.name>
In-Reply-To: <cover.1795891579.git.chris@chrisdown.name>
References: <cover.1795891579.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH 2/2] mm/util: drop FOLL_FORCE from get_cmdline()
To: Andrew Morton <akpm@linux-foundation.org>,
    David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>,
    "Liam R. Howlett" <liam@infradead.org>,
    Vlastimil Babka <vbabka@kernel.org>,
    Mike Rapoport <rppt@kernel.org>,
    Suren Baghdasaryan <surenb@google.com>,
    Michal Hocko <mhocko@suse.com>,
    linux-mm@kvack.org,
    linux-kernel@vger.kernel.org,
    Chris Mason <mason@kernel.org>,
    Paul Moore <paul@paul-moore.com>,
    Kees Cook <kees@kernel.org>,
    Willy Tarreau <w@1wt.eu>,
    audit@vger.kernel.org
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
User-Agent: Mutt/2.4.3 (cc9e3943) (2026-10-09)

get_cmdline() passes FOLL_FORCE, so it reads a task's arguments even
after the task has made them unreadable with mprotect(PROT_NONE).

It has done that from the start, because access_process_vm() used to
imply force, and commit f307ab6dcea0 ("mm: replace access_process_vm()
write parameter with gup_flags") only made that explicit. Right after
that, commit 272ddc8b3735 ("proc: don't use FOLL_FORCE for reading
cmdline and environment") dropped it again for /proc/pid/cmdline and
/proc/pid/environ, but get_cmdline() was missed.

None of the callers of get_cmdline() are debuggers, and there is no
reason for audit or Yama to see arguments that the task itself can't
read. Let's drop FOLL_FORCE, which leaves get_cmdline() with the same
flags as /proc/pid/cmdline.

Signed-off-by: Chris Down <chris@chrisdown.name>
---
 mm/util.c | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/mm/util.c b/mm/util.c
index c250aa088046..8073af6708fb 100644
--- a/mm/util.c
+++ b/mm/util.c
@@ -1048,8 +1048,7 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
 	if (len > buflen)
 		len = buflen;
 
-	res = access_process_vm(task, arg_start, buffer, len,
-				FOLL_FORCE | FOLL_ANON);
+	res = access_process_vm(task, arg_start, buffer, len, FOLL_ANON);
 
 	/*
 	 * If the nul at the end of args has been overwritten, then
@@ -1064,8 +1063,7 @@ int get_cmdline(struct task_struct *task, char *buffer, int buflen)
 			if (len > buflen - res)
 				len = buflen - res;
 			res += access_process_vm(task, env_start,
-						 buffer+res, len,
-						 FOLL_FORCE | FOLL_ANON);
+						 buffer + res, len, FOLL_ANON);
 			res = strnlen(buffer, res);
 		}
 	}
-- 
2.56.1

