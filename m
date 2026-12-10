Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796938631;
	b=MNlUfMFHsf+9dDzHDRmPBECrrwQLeXaxv7cuWtZm8Mc244FehRvcOJfiJ+ucFSboLW1S
	 TWuBTNyydg/NSWCZN8+B5JHpLAqZX0cM41etF4TAQagEQYf1FjZNvcVgv909c6hJYVtII
	 5b2VdZsDPu9bzBedtOQrWoohBgyRY3+2u+xRUVmzwRfx5cNuTOeO8UArZ1mJzjGIsv7B/
	 VzGDyWbllEZcgZihPOMzLr8VmhF1BRi8FYso/8RLiMSxT1jGweaUF7CdjhtcSbN43lz0t
	 vh8+at0vwPDzrZ8g7LYlmUpIq7bQJpGT3F+g2WwnAdDAKqgVliUpuK1HFHrvmDbZ/DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796938631;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=ezXiBb3SuwLlgIJR9wwdUuNDWCDAxGKvsPndVu/Adts=;
	b=4JtS6JHgR+N38+NzSCNRNN2hDTjqej66z16EMRb360NVppGz/7WyNJWax6PrC1KtqDcG
	 /YnLaG6qhACsZVp67rWb6LWLSB2rKSMDQ2ujdetWllDvBMhejzcsAsSdZhTxiB7rrTZOt
	 gfbYubUFyouHwM9zgW3qlwN0XlTSFvlo3uHfmG5CC72y+otwZMZ0PR66pVWj0AIkqhyJQ
	 kzAMyi9dNlx/U1JrhCRnjdokuKVedNzYI7unQ4VRsA7Z+3sQxp5icgixGif9PGRfnVndh
	 94rpLEKf1OAqep7wIyDDfejEP8wgiTvrHgfpgebijwV79rKSa19rIB0K2HTKBHIpxDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=WmNTi5zO;
	arc=none smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C3C6606A688
	for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 21:37:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C3C6606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=WmNTi5zO
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5430f70c827so1743671cf.2
        for <linux-kernel@vger.kernel.org>; Thu, 10 Dec 2026 13:37:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796938630; x=1797543430; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ezXiBb3SuwLlgIJR9wwdUuNDWCDAxGKvsPndVu/Adts=;
        b=WmNTi5zODqX6REuEO+/qIx09nemGMIQWYAOYf39mpa+6f+TDh08KpnbP3C0LRfdwHm
         eH/luabrsxhU5r4nCSKVSJ9qnMpEAtQEFhBqqv6aq52uXlVVVScTIixPPKz8tOQcwoJJ
         GnXtmy/mIV9QrbZkNX/QCbYk2jAorl645LD9rE8URzVugIG0+fheu9DM4QSjTXVctNhE
         fu3sb4/umBpB5de/QKMG2VzqojqumQG78k+d1RtFRxJe/edfwXjohn6SnpzN+kZofwdt
         9/2Y1irKEg+m226tsG3vvViU/AUflGU00u7rB6sVBF56QtUOrtrtYED1vCFwuVGe/ODu
         hL+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796938630; x=1797543430;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ezXiBb3SuwLlgIJR9wwdUuNDWCDAxGKvsPndVu/Adts=;
        b=lh9ZQ/HXh2dtMaupLIkASlH2QDRMHbrRR4Wr2P7mc9UBT/FmVf+grEtM4OM66CzvQ2
         QOI2H23XS7sVd2dR/BJqYgCARLkWtTqUwuiQ/ZZ0RCe6MqKW+lsqr+Pj97pWiNFYxGIA
         Xj91nBWI6wm9/qHGAx/o3WRVf/1EVnFhCtQD85N0CkvX9e4jL0r7d2ZlA/493MCq98pu
         CNE4ky8nceaS8Zz+w7GC8Z7EmtJmjm1CUQKK2/yd+D7n/SjtdC8Jd6JzUa8iJ0KmRN+4
         4P/VEAXuwuZlUf98FW2hvKtAfVMpoJG1qFtXYVUmOpeEe4MtBZ34AzArHi6CeGSQUmlK
         QPng==
X-Forwarded-Encrypted: i=1; AL+hErEjhoID8I0KMMznaPFiuT9fPOLOdfAL0P5Wwu/fMjcN9gsx6R8yVxEQ2gQoTTn3vn7QM8B07ybYkTjY/nw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9AhO+Sj4ZPyFiZgehhZzLYz02G/cEbuhn+zt/JlFH/INxjpn2+
	E78cbe9Njfn2fdMweL6QAdiRrpb7aYdc8id8FJYHZrDtejiYbgOTPA1AeQyAovuB7g==
X-Gm-Gg: AZFdTZdFmobhaCzr6RHe3ff6himB/pPMe659D6/dTRbCedH6+KtnoMnZScnPkWAcXSg
	pau+mbOltENLO43L1VRuPXLK3Oa0JAg2XwyH/zo+CoLSc6XB4WavCAcTEJ5yYyyDVOyO7k9Csrn
	YXWuEpBqkeo+ubBR6vG8EQTBHsHkSlmvpeKnoT0ZpCEM8r/iMvGjdMpgygsXKwXLbBPqD3ws42f
	E7vTdAoP/TcF5voQyK3i6x40DJURNqcgc7LBTKX2UMfer7e15OG+Rp6je2WY04dgntMmxV5fRQi
	n0xKXjEm3/7jJ35Q94q8GghJ96H+6QLaTzIk5PE84pkkYvs9UqQPHxmgXzPSuty6t3HY+taIcSQ
	V972A6p3m2uYzPuz7HqBnVsx8mT6c2l1wz2h79CnY7XMqDprjhwUUXqxkKdoRE5ljt5iY1aR6tE
	xOaO/cpMGKvMR97FK7GCHaTAbZ2ebOuvhJq+cTfsZTNKNfLjlLuYJ8q/cBASkU0LOd44CfaeEpu
	wd66rlzyUjnPCawjrw0B5OEgPGnslX4n+Hrt17EOxbJEpbFMWzEMz5O1gZxqqPQ4Izu3CynRT7y
	MA7gXY9St3zlY22h4TF7POCqi4irjxk9vTmrLLjV2u7OqsnMkZZi5QKMa6sPxXBmG5dx4RflC40
	0Jr/T4S0pDc5w1zKsvrlKC6YdX1yXgg==
X-Received: by 2002:a05:622a:50c:b0:55d:535f:fb26 with SMTP id d75a77b69052e-55e991f0d4fmr16128991cf.40.1796938630153;
        Thu, 10 Dec 2026 13:37:10 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a761e15sm2877241cf.13.2026.12.10.13.37.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:37:09 -0800 (PST)
Date: Thu, 10 Dec 2026 16:37:09 -0500
Message-ID: <fdbbbf2a9b39c864fba16a533a775e2b@paul-moore.com>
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
X-Mailer: pstg-pwork:20261209_2027/pstg-lib:20261209_1724/pstg-pwork:20261209_2027
From: Paul Moore <paul@paul-moore.com>
To: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>, =?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack@google.com>
Cc: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>, Ada Smith <adasmithgt@gmail.com>, Hungyu Lin <dennylin0707@gmail.com>, James Morris <jmorris@namei.org>, Josef Bacik <josef@toxicpanda.com>, Serge Hallyn <serge@hallyn.com>, Serge Hallyn <sergeh@kernel.org>, kernel-team@cloudflare.com, linux-kernel@vger.kernel.org, linux-security-module@vger.kernel.org
Subject: Re: [PATCH v3 3/6] landlock: Mediate CAP_SETPCAP for inheritable  capabilities
References: <20261118145217.2551053-4-mic@digikod.net>
In-Reply-To: <20261118145217.2551053-4-mic@digikod.net>

On Nov 18, 2026 =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net> wrote:
> 
> cap_capset() checks CAP_SETPCAP with cap_capable() (through
> cap_inh_is_capped()), which skips the capable hook, so a domain denying
> CAP_SETPCAP cannot prevent adding capabilities outside of the old
> inheritable and permitted sets to the inheritable set.  Without
> no_new_privs (possible when a task with CAP_SYS_ADMIN enforced the
> domain), file inheritable capabilities can then grant permitted
> capabilities on execve().
> 
> Add a Landlock capset hook that checks CAP_SETPCAP against the domain
> under the same condition, as SELinux checks its own setcap permission in
> this hook.
> 
> Cc: Günther Noack <gnoack@google.com>
> Cc: Paul Moore <paul@paul-moore.com>
> Cc: Serge Hallyn <serge@hallyn.com>
> Acked-by: Serge Hallyn (AMD) <sergeh@kernel.org>
> Reviewed-by: Günther Noack <gnoack@google.com>
> Fixes: 97c8386f1d74 ("landlock: Enforce capability restrictions")
> Signed-off-by: Mickaël Salaün <mic@digikod.net>
> ---
> Changes since v2:
> https://patch.msgid.link/20261117101157.2520463-4-mic@digikod.net
> - Describe the hook's condition from cap_capset()'s point of view in its
>   comment (suggested by Günther Noack).
> - Shorten the commit message.
> - Add Günther Noack's Reviewed-by.
> 
> Changes since v1:
> https://patch.msgid.link/20261110202436.2408244-4-mic@digikod.net
> - Add Serge Hallyn's Acked-by.
> ---
>  security/landlock/cap.c | 31 +++++++++++++++++++++++++++++++
>  1 file changed, 31 insertions(+)

Reviewed-by: Paul Moore <paul@paul-moore.com>

--
paul-moore.com
