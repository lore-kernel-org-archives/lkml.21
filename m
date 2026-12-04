Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388341;
	b=v5xjMwUHGR1sdEeOn0atAVN4h1sB6ZmOp7D9h8gdB0SWsLjNKtwefTHLJXgHbNr7tSSq
	 aFIAloA7wdukT4Lx+DAkFqe5GFGrS3eSF18ewnT/13HsWntsJlL+OOL2fIFvJ+5Pu3Wwq
	 NEI0OFEVcF0GZoXRH9SkScCvL0ZsfnKWNmj94c9CIlWC1aYUsgo+WzP8+Z86JNdaMO+Rl
	 roI3X6OJrDRVHakVQURQKqnXjgR2EOu5d9jM5T65ZT5LZp29RXdFesh8LVRl9HaYhpUz1
	 NWoNR+8h517El2wldC8qtPKyJBc7z2t7nNL8es5Rg0yppJ567mY6QU/UPiwH6k8jEXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MYrUzbcqTc1wx+dfzLJXC5+E4mIuoce11d0SXG+FsLM=;
	b=5PgbXJJkTi+wxvWbatUFqcr3VATYvJFZ4yf0qoitCKS8RonTQ6hrXwulqSXMPQp1mUpx
	 sQ5g+mXWlainmGLMJ6+ZvMY88hOUVOoYEJx/wNl/XPFUBu5lp00tdSZ/IA+tBlCNFOe26
	 OUreG3biScuXzLy3utFMkvLNQJFQqBHlpybjEmXB58DQ/yls76fRbPoJu6Bs+N8KOV/TC
	 bh23O/BsG6dTtdCXLN+9+6CEGx9YAIXuRVbUvhWd32XUQAToJxV5pB7RBsEeBIbWQLrES
	 vgJWm8ryLdADgpEBzKZ0sOkEU8FXuFesNsa7orLEF87KQgFs8fgqIUI+OyGsFii04nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsFqwFLg;
	arc=none smtp.remote-ip=209.85.216.51
Received: from mail-pj1-f51.google.com (mail-pj1-f51.google.com [209.85.216.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806B2606A32C
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 12:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 806B2606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WsFqwFLg
Received: by mail-pj1-f51.google.com with SMTP id 98e67ed59e1d1-3b532dfb874so627093a91.3
        for <linux-kernel@vger.kernel.org>; Fri, 04 Dec 2026 04:45:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796388341; x=1796993141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MYrUzbcqTc1wx+dfzLJXC5+E4mIuoce11d0SXG+FsLM=;
        b=WsFqwFLgHIVZshJKsiZUGFAfixRvUWoRN9ZVt0nKsZUJlTxTvQojWdpNlPidE8YjQS
         v0HSPjL+dTWQU7kkLTauejrzDp6vjvte+uNeOC4CRNWZz3Ep8k6xcx/keMHeCSvytfTT
         r4PWU0/q4coUcCnvdeovBYd0aoW0SEtuVUMe5dQlgV4R5qfXjKV+AnczQLQD4wEqKwpK
         khc8IjVJlA6QVStPceqMA3/GTxMZfECXC8MgbE/bozPLuIyQyZOOOC8TYbO9orth/uAK
         +GxpF5Iu82niSN9/89mT6i7M/1jt0d6F5t3BbkFMBTg/J+19w1hJnUHSZIvRZTgswnb6
         tJmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796388341; x=1796993141;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MYrUzbcqTc1wx+dfzLJXC5+E4mIuoce11d0SXG+FsLM=;
        b=D3sWdPxW0uu0RowqCnzye9JHa65osp40cpqA9h1fLSFqDgFTUTDfS+Da+U2xZMBved
         CKN+XkVIwKvfI8xTZwK0B42dJEKEdKFr1C/GQyJL/pXXyYmP6aPdAAFJJ9HfP6VBiCbm
         otquaOyLwDlO/ZtqOS0KsUko4olN1jYJj9zfsbNo3YwvxqJS/4LFSEzl8pMhVnuFX7fJ
         vPzFeIAYWG9Xw9hXPBcKFudvXpk7b4fdus8gN0aYC0moCU0H2WhpUQhJv6/0P9dfhhe3
         ouAOb38UeDc2ppZoBO8mKnDq4awy6i3WFeJ5SBi6GI8aVRTJjRzj+3uBwY652OLQiJyy
         RwxA==
X-Forwarded-Encrypted: i=1; AL+hErEM7E+8PWL2AmpT3raSB2F/5lzXQPhZpsevtwmck3S+NKiIE13qphrEaY33N+V4I2rwy3YNk+iF5cNpCpM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpixic4GnxU5E+p6+SQ6s3gV1jfWwSJFm0a/OaOPM2hrDRNmmq
	DSvufJNqZSbtbiCW5eZNSj1xJ+LgIYDRPLQDnjVVp1oReiuRq7VQTx5M
X-Gm-Gg: AZFdTZdqZ+QhA0uxEQvo44LhAJLCMu+RPfJsIWlZ5QFbZPgmXxVHOfyqJ8TdQe9y7NW
	2tXfNygZAExvu9/Z+BXxZgxojX2X9+z+WI156XGRdGjkoKvmbTexSBqNQwfcov+MPTbj+Pwt4Fs
	HUK5JM/+H9Ox6fAtxO3KqPRcpzeVJaqN4/RQVQUgcaZLjFiwaZE18WeTOjOVn1EdAZO9d5RH4Ie
	AYlHJJWkgSAOhHBdMSNiRAY0i1q5/9m8eUMWltVBSWcCgECcx08KDWZ87cjSBacplKCZ8/zs2HJ
	kf5oOzIW1mnzt++kr185kDf3HErCD1odQ7jdt9V+5RdilVnDGIUGLcHcM8eCpVbOPIuIUsQSaMz
	G2ig4vehOT7zRGYvZfjO0gu9msLE5Ywq2WqruZDhs9tY4LKXwwNWZkU2uaxBY48xL1tKNBAg+bG
	gyX4i/3F9LLHjAC0Az8URul8944+ctKQBHTgVLNwcMeZBhv3tEni12YHyHu8PMj4DvyvuudgtnU
	tAJ8fprqNMmAeKsxiC+Y+FB9zMUAffkjXqXrAq6T9oe2C03uxfQ3pJWQMYcFXGppdEFUbcigQzJ
	AQL7WSKcdJxWRAzuCOCFjET4f33BHU3gDvmWgxc6DwQNdbAijjlx3ZSSiHS1cEUn+eem4prPMza
	Hpg==
X-Received: by 2002:a17:90b:4a06:b0:3a4:77b8:1770 with SMTP id 98e67ed59e1d1-3b5e063ee0emr1757844a91.15.1796388340599;
        Fri, 04 Dec 2026 04:45:40 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5dfd04e53sm1684971a91.2.2026.12.04.04.45.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 04:45:40 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Linus Walleij <linusw@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: Emil Renner Berthing <kernel@esmil.dk>,
	Hal Feng <hal.feng@starfivetech.com>,
	Drew Fustini <drew@beagleboard.org>,
	linux-gpio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH v2 0/2] pinctrl: starfive: jh7100: validate pins/pinmux groups
Date: Fri,  4 Dec 2026 20:45:29 +0800
Message-ID: <20261204124531.80365-1-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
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

The JH7100 binding documents each pin group as using exactly one of
"pins" or "pinmux". This series encodes that rule in the schema and
keeps a small driver-side validation helper so unvalidated DTs do not get
silently accepted.

OpenAI Codex helped draft this revision, and I reviewed the result.

Tested with:
- scripts/checkpatch.pl --strict --ignore UNKNOWN_COMMIT_ID --git HEAD~2..HEAD
- gmake DT_SCHEMA_FILES=starfive,jh7100-pinctrl.yaml dt_binding_check

Changes in v2:
- Add schema validation requiring exactly one of "pins" or "pinmux".
- Factor the driver property presence/count checks into a static helper.

Zhiqi Zhang (2):
  dt-bindings: pinctrl: starfive,jh7100: Require pins or pinmux
  pinctrl: starfive: jh7100: Reject malformed pin properties

 .../pinctrl/starfive,jh7100-pinctrl.yaml      |  6 ++
 .../starfive/pinctrl-starfive-jh7100.c        | 61 +++++++++++++------
 2 files changed, 49 insertions(+), 18 deletions(-)

-- 
2.54.0 (Apple Git-157)

