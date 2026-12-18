Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797611031;
	b=hzacQ0XpiaoAagYHjH3TmT7noialE+J3ZjDH3xwqSn+/yTUmp8o5wFhWvfzgUfffcHt0
	 tmtTNq0HHJJnO7JGQrMV+tibKE8TJKHoA1dYazkVK7eJz/8PaIFGQN6yzHJcK5zuSMwAg
	 4f5ek8r/j9tzbAwebg7AK0WHMJ1OVZEpt0caoB4AvmOFc5NTqsCn5DirNxbCrEr+G2at9
	 gO5qe9VpPqejgJPP9qhwjKeoRhvzHV+P8eQX2v+swEPaDh/x1+AK8426GUhy7PIqrkW9p
	 V4qeHm+s7zT+dqBxytniC4SFS9DDSzKSFFxtd7+thgoTQJbVh9y0aikrIS0rz4x2ISA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797611031;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=YGfNjb/y/Hxc+pdrNYTcXjJHV7SciFasccMtmcLyh18=;
	b=cpK8EcWn1L6MVzlJ3hW5vdfqKE9G3FNJdv4RdVrRWXcJB7Yalqd0bwJvtC6P6cB/fVCF
	 ZXtOGwxgY9mdhOyrokpxxlNIH+sccVoh3gn1aqKQiHm4Lmzd9lurvmdGnuAn7YiQvB3tB
	 MOKYUzJF4/8ZGqNn9gIVeNCQrs2BMEJk6f4AJNNuyeVZYSA8UVR1/jgAMVcLOXVK4Zii8
	 TqTPQsA+JN5YEwB+F8VtUXPUUS+xlM77Tn3j4J9CWTd2l1Pvf+P6ZtiEGXBdHnggJ+9fs
	 y+2Wkza3qn3iwmLuJf4sHsPbJN9GV/C0EnMnJ9wb2vM09ts3UcHvW73z/RQRYc0XMDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L8WDMOE/";
	arc=none smtp.remote-ip=209.85.221.179
Received: from mail-vk1-f179.google.com (mail-vk1-f179.google.com [209.85.221.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C07606A6AB
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:23:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37C07606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L8WDMOE/
Received: by mail-vk1-f179.google.com with SMTP id 71dfb90a1353d-5f1cecbcc5dso165923e0c.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 08:23:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797611030; x=1798215830; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YGfNjb/y/Hxc+pdrNYTcXjJHV7SciFasccMtmcLyh18=;
        b=L8WDMOE/2xt2WYW+WAQZLdHNmgVtdvNEJb5ISm0Kjs+2pwoautqRXbelsoSlIl4iTl
         efPwbiROk7fDC8mv21Jz04203ClLSSEOUNNysiI5SAY0CRz5HkqANVQBXx7nM4Q0RXny
         2iXRCfSUSF6iM5a4PLPYUr0PLYbISXH2V+jBBpbugj3HQ5VY8+eJHZo6QYkob3YMj0RI
         h3EUmjPHrBAvlfZeBg604mpoGqOEOBNKVGBJKNPPjvu4ztXrQUGwrgBI59AJFv9+t2Zx
         MJOwsLEMQEqfcUhXD41iDUuONx6E3fxiA+dT18lnApZAsyWBi8VKkK63057jgukD2x99
         Mucw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797611030; x=1798215830;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YGfNjb/y/Hxc+pdrNYTcXjJHV7SciFasccMtmcLyh18=;
        b=ACLw9VJxmy2b6wN9RlnmxMhO3HHdrMJYM7V/2OWN1D/hX7z0xt6bH8MzcTOu19fVt6
         Jqv+D9IdOFLlWGgUxv7DBGIf+7VwrRfk25Ns/0fM2It88+CI4FKpYL5TlF6S2ELH1ezH
         JEhR7/68SDIF0ffT+aHXhSTVypKO6a4kcoYSBQHXt45Lla4tW8tbz/W8SucJsDPTNY4H
         MKB85JEiFw9ebaGy/DmPwI4YbDDqNkDHy3YTASpf8htjdELwHY9LyoaGlphpfZ9LxgAh
         eAmGdJPEkHGUYGsXOef9oq8xmrY827+kDmYRQzo+IdTqxiJpLxOwQHnwJxW1DWhvI5Y7
         4TCQ==
X-Forwarded-Encrypted: i=1; AL+hErEVL8CohOjerUsKA9YKAk+rCDQbLLo8iF6dW1VUhQkyDHUmcsoT+AkrMtvRqJlbCmbYUvBkxpZlKTxGmFE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGf4u2dyxwHJmqchc0KyWqtUjiH5tP7AmuqZFZ8XjiyzWG22Zpf
	kZS/Nj2/74ZxKIVgQBJr36WhNxKf1REgpjTL8p1ddVN/DrHTJ8RIc7+O
X-Gm-Gg: AZFdTZdBIIqO5mOSK9SLr8eBQ6tGxX/fVeh6ntJuvWljJQ5MLSnhAjZ8UQ0FSQgwdJo
	DSFF5kLuwMs3dJh60P12uMzCWY8rngs1vyopOezlZmAXaz4btzzsUMJ72Ut/Qgl/LAdh21JA6xN
	Yq4tER4t64DCU6+g5DEhGs3tjhWZmooM95GEZ81ekcxI01KHZGk0FucQ08yyStWl54hGEGx4kEW
	csAfgM4CPLUkLLS1NtMMdxuT1hkmEBOSZ1mUprtoB+dddGLpq1AhF8dRorwMBL0yAH+X9rugcql
	ouKG8Fs4eQKuqZIxJDkRtb6D/UZjAKRo27cXkWU8EHYuTxN6Z/fpkPH3/4j58ZJn/eSHHhW3oCm
	tZRnflxX0iRRSnukeB5TeotjVHdEknvxpiEWQNPEdNyl4sKQbwKV+7kRf+tUa+N8vLCGic8Msye
	4I3+TWwtP4YZmzTI07yDlOE2J6XvkYkzaqhG2MCsFoWslSyNxafP/8Z7TWP1ttOh6EFRO18HjxS
	ik0Dp9QFsUJi/ez6u8P/RStgSmq3DnuBf3VpCnCsZOetIZQ1xZ15L6DgSqTZ9pjbhL0IEhdBsKj
	fRvxsw+AEG4YNNtrtrTQsGskNIjCCrz0pUJEASUftGTjrLc1OgJLOVr7Kxx2Y1PEyK7+6ICD7YL
	b7ebJGmG2UFt1B2ybyN7zeBi2RY1ssLBN9tF/xFzOxBsWfO7I3VCIJpA=
X-Received: by 2002:a05:6122:1286:b0:5f1:c972:5f4e with SMTP id 71dfb90a1353d-5f1c9725f51mr1168117e0c.23.1797611029794;
        Fri, 18 Dec 2026 08:23:49 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id 71dfb90a1353d-5f1cc2e90a3sm704864e0c.0.2026.12.18.08.23.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 08:23:49 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Fri, 18 Dec 2026 08:23:47 -0800
Message-Id: <DNNZXDNUC1BF.HHNHER7BQFBM@gmail.com>
Cc: <kernel-team@android.com>, <linux-kernel@vger.kernel.org>,
 <linux-fsdevel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
 <bpf@vger.kernel.org>, <linux-modules@vger.kernel.org>,
 <linux-kselftest@vger.kernel.org>
Subject: Re: [PATCH v5 0/8] kallsyms: Add KALLSYMS_QUERY_BY_NAME and
 KALLSYMS_QUERY_BY_ADDR ioctls
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Christian Brauner" <brauner@kernel.org>, "Jonathan Corbet"
 <corbet@lwn.net>, "Shuah Khan" <skhan@linuxfoundation.org>, "Randy Dunlap"
 <rdunlap@infradead.org>, "Daniel Borkmann" <daniel@iogearbox.net>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai"
 <ihor.solodrai@linux.dev>, "John Fastabend" <john.fastabend@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Daniel Gomez" <da.gomez@kernel.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Aaron Tomlin" <atomlin@atomlin.com>, "Alexander
 Viro" <viro@zeniv.linux.org.uk>, "Jan Kara" <jack@suse.cz>, "Samuel Wu"
 <wusamuel@google.com>
In-Reply-To: <20261218-imstande-beiwohnen-entnimmt-732463346627@brauner>
References: <20261211013215.2443888-10-wusamuel@google.com> <20261218-imstande-beiwohnen-entnimmt-732463346627@brauner>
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

On Fri, Dec 18, 2026 at 11:14 AM Christian Brauner <brauner@kernel.org> wrote:
> [3/8] bpf: Add bpf_kallsyms_query_name()
>       https://git.kernel.org/vfs/vfs/c/be3b1d4466a6

FYI there is a conflict with Emil's
commit eb7f20bd44b7 ("bpf: Speed up kallsyms dumps") in bpf-next.
It's one trivial hunk in include/linux/filter.h.
