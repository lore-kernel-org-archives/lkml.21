Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350690;
	b=zu4iul3ZIx2Aj/qBxIS40m/gW1qCZrkmYmFt549hbsWadsMA7zjOiBoVeBEAUG8Afc31
	 YQFHh1DUgbyIGjU0UweIGFcuDpHMrwXbpfScLDMBqze16z/HBgN9Kix+yccsBjM/UqlLJ
	 vWFAd89saWv4p5/AuB56rF5IPHlpV32T3TCA/FhUEMkVAoqIxUvyMJZpTkjeWJdYWGBju
	 0r33Hhi33CJ/Kb7PlyyW27YGeomZhO8sR6wJrr75uyhmUgUdqsaoJE7/YsvLLM0GR+4cf
	 dsL+B/w9/JaCAz5eUSg0AAo10x0Z7IRrkOOZbnQpuN4TvgyFDqf3zUaJp2t9FbrQp1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350690;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:In-Reply-To:References:From:Subject:To:Cc:
	 MIME-Version:Content-Type:Content-Disposition:User-Agent;
	bh=MTYgSxTGFif8+CZ90frAYaNxQWvFturqJkCAvivy508=;
	b=EsRD5gal54rQFn+HSzwAa5bcyxiapRPOsjNxU1Idlc7Y7UssUxAVc88tfbXxY65FkwOi
	 AgY5V4Ysf8VC1Wj1ci+O/WWb0t4IOGT4idN8QJHo+FVkL/c+Rr/nY1eAApWeLi4IlmDoT
	 nVx01Pv90Nwo25G/Gb2YurhiGBCjfPzE0nj6xdUDpWzeBnYixHV7YopKxgj9SL96syapc
	 bJS+UVpWua+AaMNJAfINNLVWW56whm1iE13Ma6iiMdGQwys5kqXdlT/aXROEUSB0HaDG9
	 iGt7yt4Z0Cyx98irC1onaDwYRQHtRu4GlhgXycl576T7FDihocoxHSAbm7PGVfIcdlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Al0d3nAt;
	arc=none smtp.remote-ip=74.125.224.49
Received: from mail-yx1-f49.google.com (mail-yx1-f49.google.com [74.125.224.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587B0606A687
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 02:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 587B0606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=Al0d3nAt
Received: by mail-yx1-f49.google.com with SMTP id 956f58d0204a3-67db3a48dc6so431761d50.3
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 18:18:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1796350689; x=1796955489; darn=vger.kernel.org;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MTYgSxTGFif8+CZ90frAYaNxQWvFturqJkCAvivy508=;
        b=Al0d3nAt1idai4Syeno8NT1UJ60j1z1xRKEDQLjIH2OpSl9lTs9GUNAtXtmY678eZq
         WjVtUk1otZiANONYynVRNzUFhAwtsxeJoPSK8yMldBJyDVjvcLMoRmUtbCGQVsezGt63
         YfQmjhw7RdoYOO3xnWTHUHBvwJDgIj65/k8P4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796350689; x=1796955489;
        h=user-agent:content-disposition:content-type:mime-version:cc:to
         :subject:from:references:in-reply-to:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MTYgSxTGFif8+CZ90frAYaNxQWvFturqJkCAvivy508=;
        b=XkB/ie8zGWmfqLFuv8FHpKG1+/8PBxRafYMsQlBxCPVrekhnx51xk0mFa9WEBGbMnS
         r89HNAhqyJTwUb2W/Qm/DVQMCfW6s4zmgk9ILmXbJlLJvAFN6lhphQ30QORSzai45wT+
         m3uORZUSp7dCgL1w8ZmNC4AAb3AEEhGXasxZkZz7WgxAgANsgviXsB37NHwCvvB+4UIX
         eIZHLTkB5K6Z/nFXy1NDQqyEI82S0FFbyo7XzNFLBR6oKfIdib17gRmyt86zXA4aEP0t
         Fcvxz2y+5hkOxrEI5fi4hbI8RP5AA6YmlkgfawyRDxlDQz5BCYjueQjQxyd1tUHy56vN
         d6ZQ==
X-Forwarded-Encrypted: i=1; AL+hErEmqMYb5YU+sQ6p6urrUKqfH7rwjn/IzCKQZeXmzD99fRKClNxXzavJ/d4I6Co6hy+HG71afLEVoXPvXFs=@vger.kernel.org
X-Gm-Message-State: APuU4Z+u9kiEeoDPlgPTF//sXE6lJCmzfQeL1ElOqkf/KQ/Co7bAMbfW
	hrz/pI7NCzTdlGAdXiAGBtrqKD4RlIwX2w7UoyTFeXpxvtT+o1VcX9W4PdAMps+4wWA=
X-Gm-Gg: AZFdTZfIpWDJak3QlXhD/Ex9CUIuztoUmzN4zi0/E13U5jAbiIwZH10X7UduoybLTGm
	7v554ErXZ+SweBCUuWcw76+f4a4wk+qbKJT6SM2LHIjCEJrfrwQl90Bzl5SGCFv47ta3eE3/8Kz
	W7Tao/R3+aPuLFJ8DzoWH2rsC4wAeh10DLi82qFuyhbMqTjbzFnn+1XYEQGdMRR587/qkg3VnPU
	rGXwRCqbzHtxtfk3amDaB+HLaGUmoxy8nJEVHz7zQIOlUD+sTCg5Y2zfOjxs+lQmd8QNrTaSEfn
	3tN98T7Rhkl0D4WintLwr2i7D0fTtXz3Lq+AJGNxSrD1xQHzrNwnqJ2O1nPOZ26SUAIdmRD9rdi
	QEE95ivl73F78XUXSR6bZm7zFtSBXxVUfTEnWvxsMZeC7O3X8Ik6UQpKImNWqK6tWABsaM2jt6C
	1oqasuNsDuuEgP8PfdQNbec1kewqzYpgS2aOl4BLHGgaPH05BiepmT7BfqP5NeblSG5R/2+HCf8
	lfoDbuhPtxrZb8KCvpcneLUZAMmK7L7XOIEcObMN5M/3eEjsMkt+3wgI3c4A6/UPTQTsSAvcouw
	YL0D7vUKch4lrkjF6jUk9vXhzf73TTW/9epsQFLsafAX+Aib5ZBNVtDkzz5JlJEfAUrzua+KYw9
	D1vStXjZc+Cm1WmTjqnSMGTm7V2d1hNcxUeGT2o5tKEiOGjNjagGcJZo5OqkVXjyP/ghyYvclIq
	pHBVVM5mNCYdeA1RL6NLD6Xm1itEiH3MKnB9rUaR24OxYra34T4eD+0YiELG4yNSqfueGs8dXof
	cmT5IXcuYTy2e2cOciTMrjH
X-Received: by 2002:a05:690e:1445:b0:67d:a221:7c5f with SMTP id 956f58d0204a3-67f6eca521bmr331975d50.79.1796350689500;
        Thu, 03 Dec 2026 18:18:09 -0800 (PST)
Received: from [172.18.0.2] (c-73-207-185-9.hsd1.ga.comcast.net. [73.207.185.9])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b660e10477sm3733527b3.43.2026.12.03.18.18.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 18:18:08 -0800 (PST)
Date: Thu, 03 Dec 2026 18:18:06 -0800
Message-ID: <d860614379ba9acbda91f13da645ad97a10a2de5.1796349991.git.chris@chrisdown.name>
In-Reply-To: <cover.1796349991.git.chris@chrisdown.name>
References: <cover.1796349991.git.chris@chrisdown.name>
From: Chris Down <chris@chrisdown.name>
Subject: [PATCH v2 2/3] mm/util: drop FOLL_FORCE from get_cmdline()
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
    audit@vger.kernel.org,
    sashiko-bot@kernel.org,
    kernel-team@meta.com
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

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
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

