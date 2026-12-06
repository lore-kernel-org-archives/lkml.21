Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535352;
	b=2MnVmJGHB30PnKqzBWOxA5zRdYeeg0OrQtTwJJXEgIhaY53AmfgkwxCl9sJGl9SKlPpb
	 lYV/Xxmgq7zrRS9wOX2SF97mf6zxMjdVGFqATpKVq679sbWu2dctTRgrjV7p3CjtKrc9I
	 ZYMHnkaLVt8LZojquCtDRnBVulZJoj8KaWk+TD0T04bxrpWasZ10tT2ZEV6o43Ts2Rvza
	 K7oO3gJOL6HRhDlAUjSRsJ+gx3uXRtiB6hDWWBcUSPOsqK5EG4dV2J2XLqFTlCv4a005p
	 6DNdwVj+twhTomGw4w+P9AFQSKns+jnS06X/UICMf6vM9DU4pl6eWcXPRwvvzMnayzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Ycoegyx9DfS3WBtsy7gKR6ANqIwNG13wEld7z1zu4Lk=;
	b=dZz24Cpb3oRaye5oSyD7qg66gyM1Tc2xvoTtod523NHyRznIiKuT+7wml/oBA0AFG+T1
	 loyo+upYG6+UqkYhQZineKD8zfACLBRA5JGzFK2j8effmxULWjIcdItQAGFRDA689advi
	 CB/BEVuu/P8KhDkDJGgYY0esi3+u27CcCbTVlYJKRptt/thgqoM5CWsMhAVD3DjO2bm7H
	 EFD/dzQ6G6gL6woZO1HuL85UYZALbcCeyiGaY9J0inpSSvMcXYvYl+kmPVrVDFyHL3vHD
	 SvU0v8CIPnG/LLHsPkCYYyehmLMglzhkPixYz4mt5Q+As9IyzZuU+6N8+Wd2VSnx7jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Jv0ZO3Yy;
	arc=none smtp.remote-ip=74.125.82.42
Received: from mail-dl1-f42.google.com (mail-dl1-f42.google.com [74.125.82.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99850606A321
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:35:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99850606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=Jv0ZO3Yy
Received: by mail-dl1-f42.google.com with SMTP id a92af1059eb24-1a3c08d6928so3392107c88.0
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:35:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796535352; x=1797140152; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Ycoegyx9DfS3WBtsy7gKR6ANqIwNG13wEld7z1zu4Lk=;
        b=Jv0ZO3YyswZbO7TmlPFVe9xqTDa9gdAJIfeCJw8UrXYeyilUrArPCRiFvJFg34Ie7a
         lg58i166z/vHFYChD1NUyzlgccxm3byR8yOUKISiDr3iL/gSMZQ0nbgg9cbrGFLNz3YF
         0Qe0uUBhSpEL5Ls8rM3ftQxBML641b/o34R7w=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535352; x=1797140152;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ycoegyx9DfS3WBtsy7gKR6ANqIwNG13wEld7z1zu4Lk=;
        b=DGpi8GG/aQ1j2MihfJWe+lXDxTsaTClHQqvlEiKup0TpTgmtpjRcShFBx43eWFx2g3
         +Gw0EuSb8zgyJckZ0RHPM/mUItVbZNUg0k+JFweYwdsu+J9pEAjR8z7+3gPjYgVHMLBa
         oF1QsYGqK0TwypaIadMaseqymD/E/sLNzILOJzWrgCkU4YBUDh+NswizdkIdmdyuhv5q
         TaCAuWDh7imzzIaMgcqRlJT6B4szfbb1FBXELYK44dnSaCClMELnoBswmge4fkCETlv1
         4QLtOPXT0aezp8L7eUm9VgCSYGYrSxE1UXRMozM8i8r8HluhP56PKjeG31sgEMJWXAIf
         JF9A==
X-Forwarded-Encrypted: i=1; AL+hErESHZAllPXI9b5WhoE7e8PXKqO6Z0fx6um44213JHrD38smSuuPVhRNbjaxrOWmpWjYAHnhztAsgxpg00c=@vger.kernel.org
X-Gm-Message-State: APuU4Z8cZdnJFHW3kkzPpqAFvrr7ozykvLzMp8rEFh360iK3szDkKbfz
	qcZOKPlwDN6XlL9FtgWMuxbcpjlLrQokl0SKAkgVQ/1SXaLbHs5JTrEEb9+DGp/uJw==
X-Gm-Gg: AZFdTZdvC+ShGLSM7V3M6SHJKjT/YT4lGKqR7/aher/pS2I61dr5o1WpxEJQW3K/j4D
	Gw8jbDWEXOUNl+OCXx4S1OAJPmClX7BTsVRO5eHKgU/gMIoX+kFmsUvSF8sjRY31NtF7co2NX9e
	kWUjFRP6+/G6y+EtBjEr/oSBNyprHYit1IUubzdq2qF1bXH/mpkCc6a9P8vpAADIuGce6T6Jc1M
	zONzf4KnELidPYgta7bizwNU9HL3rbQPw/74VNoF7dauuVjlvwXJtaYIkeMFzXdKgqx7JF+bIu9
	JClcYrSrKJzpA4c3zWUw9sbodVwbKaPsfb2mXzCsJLubzUFv4gwLR/KyCV9ZrP/PqKaE4H4f/lw
	sPcNkVCBSbijKP56Lpa3m4bbB+nBuTElNHAuaSgRnE7YXTOr9gbqDBktH8Pi2AZF1ygL6uMAELP
	1Xa5JbqOkMwmYxzqbjxvyH5hK0kUmO3UV+c4BOX8Y4VpPtkrS/ql5j4VmRHGI9/JKZtYKoJ5Fzj
	iyV7TM0uKmgv4KjjlbcjV15O3xKKhJVnjiH8OKPQ0Lxe/PD1MvWjcL4YkjwezQiaFfvdla/69Nz
	3kbKI+/192J04uJ87HzXYOEgL+b8TZpxo9RQr97+J/3pFaBFPuAwHsELTow3nl9w4JrM
X-Received: by 2002:a05:701a:c9dd:10b0:1af:16c4:d06b with SMTP id a92af1059eb24-1b5d71035b9mr6282428c88.10.1796535351776;
        Sat, 05 Dec 2026 21:35:51 -0800 (PST)
Received: from google.com ([2a00:79e0:2031:6:b038:d139:bc86:b03e])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d04e7sm22829904c88.1.2026.12.05.21.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:35:51 -0800 (PST)
Date: Sun, 6 Dec 2026 14:35:47 +0900
From: Sergey Senozhatsky <senozhatsky@chromium.org>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Hongfeng Chen <hongfengchen@xiaomi.com>, 
	Barry Song <baohua@kernel.org>, Minchan Kim <minchan@kernel.org>, linux-kernel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-mm@kvack.org, 
	Sergey Senozhatsky <senozhatsky@chromium.org>
Subject: Re: [PATCH v2] zram: keep the hot statistics per CPU
Message-ID: <axTz9ORI72HJ34d-@google.com>
References: <20261124001128.7408D1F000C6@smtp.kernel.org>
 <20261206052927.2499698-1-senozhatsky@chromium.org>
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
In-Reply-To: <20261206052927.2499698-1-senozhatsky@chromium.org>

On (26/12/06 14:29), Sergey Senozhatsky wrote:
> When several processes free swapped out memory at the same time, e.g.  on
> munmap() or exit, all CPUs update pages_stored, compr_data_size,
> same_pages, huge_pages, huge_pages_since and notify_free stats, so the
> cachelines bounce a lot [1].  Keep the six counters per CPU instead, as
> s64 + u64_stats_sync updated with preemption disabled.
> 
> munmap() test:
>                   before     after
>   4 x 256 MiB     18.69 ms   14.12 ms   (-24%)
>   8 x 128 MiB     14.82 ms   10.09 ms   (-32%)
> 
> Link: https://patch.msgid.link/20261123054746.2579253-3-senozhatsky@chromium.org
> Link: https://lore.kernel.org/20261017031542.3504947-1-hongfengchen@xiaomi.com [1]
> Signed-off-by: Hongfeng Chen <hongfengchen@xiaomi.com>
> Signed-off-by: Sergey Senozhatsky <senozhatsky@chromium.org>
> Co-developed-by: Hongfeng Chen <hongfengchen@xiaomi.com>

Andrew, can you please replace 25-new.git/tree/patches/zram-keep-the-hot-statistics-per-cpu.patch
with this patch?
