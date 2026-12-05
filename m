Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796474476;
	b=tE5fdKxsFFjsEVgkb1g/QNElx/ybNzQbv84sEwYTPasur3N+gK72q4tadZkNOmkXTIse
	 XOUxA1zob6GRxBTtO2O26VSHm4wNg1n8Jkq7/w/ZBqcJdmM6d2MMiA7J59tRrzItHx0Wa
	 TC5U4Z1bcwWbj2ap6qXEMeLYvV/ztmLhiHsApMrwUPnYD93Dqj5io98RGUyV3VuzvCLSt
	 0gFqKuuoewxaDAMm14QowWdgml+UuiL06k+FAAynkqER1CC99R3g3+UWHOm5Z+JVBdE8X
	 GuK4wCHUc0B9AX/MuBAdQokbk6b5v0GAk4G4sdeMArsRcnbKVGhXy73k4FRUaRFcJvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796474476;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=DMfgqf2OPbJEf7TITDQiAQLpcBxTVluQG70CNj+ZLbU=;
	b=z07Qoakq53kHR2jG9PF0By5KeMXzEGpFmbywNZyNyTlteoaO1MUYt7g758GT1JnZDi8U
	 5HuqaFGEV6NyDE3Pj2XhOU9pwPOB3vbqiKO2HDaysDUcfpoDN/sgEzB55IQYeaYm8fUee
	 rDoRwMx4PB0H3Ayda96lT3P0zUFj0pEX/NxN17TpBYi8EYNljQpGpkFbliGQlQpXHay9a
	 3UIW06xrnXmJ5M7wt/brZV1ekUvmhwvR+5a+eLC+/ImZvIFm7agVZIVpq4R8UVwBmETrD
	 wCJCwUiPYL6WVoNxukfboQnDIAxU3jRc3ax8lZjNTRfVSSuQXslo7Ya+egXXmO7B8LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KemhRv1k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8138606A330
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 12:41:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KemhRv1k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 841F31F00A10
	for <linux-kernel@vger.kernel.org>; Sat,  5 Dec 2026 12:41:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796474476;
	bh=DMfgqf2OPbJEf7TITDQiAQLpcBxTVluQG70CNj+ZLbU=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=KemhRv1kGf7FTs12Kf0hcHKxyfMo4bmxmjYQyIgY99aJ5xyNy26pcrZcmjQcbLCY1
	 HZY9USXgFScKcC8iYC7diwLud6HZgU5+knZ2L3y9Hu290GCOBNQMQ7t3sZeid2LE7I
	 +3ZjjCbmQY57jFcC0kSKsxYFG5TCbjI9jG/pYuqDqmeu+up6EiUPMaamvoxuvcnWD7
	 8zc05d7ZAv/LoCKH5nH8h7p1XGo9jqE8b7kizQF1H50vmydbn3xu9hRZGHGicIPtAf
	 xgz7x02BKYDkrumWnMwDeksz3T5RMQwaiEB1ILpkw2LF4pDnXDp0NbLQCHz/cuau0h
	 Hl47v91ARZ3sw==
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c52748f6330so159221666b.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 04:41:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGcn9Ew0ntcMsji/7Uvq/ze0NZTyvKOpxfhAX4GYXPzT7ZcrjvS5JZRcPCikCkyyxhvmRkZwyMbs0SLCfU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QQl/33Bu07cflmo3WBjn79Io9VcFyj92zCvsM13YQxolWKG/x
	rK7d97g4eBFtuUc30TK0eY44sa1BQBuc1f8PtFlSalJeNKY41tumYC+fBo86Ru42gbVlLvXa3Tl
	NW6QzL1nQD0316VH1eLUpByEbVtD9rTE=
X-Received: by 2002:a17:906:3d71:b0:c53:4e29:4cf1 with SMTP id
 a640c23a62f3a-c534e294e65mr99857166b.48.1796474475168; Sat, 05 Dec 2026
 04:41:15 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <ksmbd-match-pattern-overread.20261205@iiitd.ac.in> <20261205101738.229603-1-piyus@iiitd.ac.in>
In-Reply-To: <20261205101738.229603-1-piyus@iiitd.ac.in>
From: Namjae Jeon <linkinjeon@kernel.org>
Date: Sat, 5 Dec 2026 21:41:01 +0900
X-Gmail-Original-Message-ID: <CAKYAXd8YjBiFo9=9gZw1U37Lci7yi0BC1yiqA8AtSy73nR_MMQ@mail.gmail.com>
X-Gm-Features: Aa3M54ptaMXEHViYmYqev8knbMmm1UluzLHuoggbAFj98q4F7iF_X6tKHeDrlbE
Message-ID: <CAKYAXd8YjBiFo9=9gZw1U37Lci7yi0BC1yiqA8AtSy73nR_MMQ@mail.gmail.com>
Subject: Re: [PATCH] ksmbd: do not read past a directory entry name in __query_dir()
To: Piyus Kedia <piyus@iiitd.ac.in>
Cc: linux-cifs@vger.kernel.org, Sergey Senozhatsky <senozhatsky@chromium.org>, 
	Tom Talpey <tom@talpey.com>, ChenXiaoSong <chenxiaosong@chenxiaosong.com>, 
	linux-kernel@vger.kernel.org, Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"

> @@ -6832,6 +6833,16 @@ static bool __query_dir(struct dir_context *ctx, const char *name, int namlen,
>         priv    = buf->private;
>         d_info  = priv->d_info;
>
> +       /*
> +        * The filesystem need not NUL-terminate name, and the checks below
> +        * read it as a string: give them a terminated copy.
> +        */
> +       if (namlen >= PATH_MAX)
> +               return true;
> +       memcpy(priv->name_buf, name, namlen);
 Could we make the veto check use namlen and check the name directly?
That would avoid copying overhead.

> +       priv->name_buf[namlen] = '\0';
> +       name = priv->name_buf;
