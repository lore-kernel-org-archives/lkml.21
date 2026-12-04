Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796346220;
	b=0w/uOhTr94Kz7gmkXpJSZxmgS2cqo12VJWpwwO4tamhlp2/Ac2ZgNacb1tdNDrDkWqKS
	 0I7+1VCQJh82pw67maaD/N8XYPuxM7WJSfHuVVZ9BDdzikNMc+H8ZPNNC3P7gx1oOitVe
	 B++ccU1oFVp0kQxRAcGeb5xBzDZygE+VbBhmWtjyrW7UXDxGCNS6D5EpDmjrWNOrtUWhh
	 itXR1Ln7wRblIFGmWL5FEyYmiYOjQddbZMrtKFCkeJGbGKLqH/ugf56NDXY6M6uosGYfX
	 vGQF2n0rZVZMgXmhcq1bExb03cfO9UCwryzkRr+dTjnZz6PjOgWagbU7+m3wl2pD7rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796346220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 Content-Type:MIME-Version:Content-Transfer-Encoding;
	bh=Bl66oT9BrgaWwOfzu8XsIytj1kZnUNsWK4U6vcyApOY=;
	b=P+PQwlLdPesr2/VWRhmtTu9mePQL6ij1LskzcWTZTSHpj8ChYHhcgxmbgZ4Bocl9kJJp
	 1CRFn5UiBXjMQFcbN0Y1NQ9FVMQhVZbQtNplIdgEmdAc0hdnK1aKUhFeTFxc7kKqfbtsV
	 J7o230gU+w5dvuMHC0p3OaYj1i4SxjfpkQG/1XVQV9JbBh0t6l7G0U5rd6Y+BS0SnVzfv
	 gOSynGCEXUiO2jgTiS6PLw13l1coWdE7boaMM/VxvU93Gd8ugdLn+vb7P2984TtsRjpi2
	 Cjoy4HsODo8ToI8bclXdq3+4FH6vvyEi5wTlcTbvh9c1IOOuvmZ99FR/mnEi0hp++vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMwVW6e7;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8624606A338
	for <linux-kernel@vger.kernel.org>; Fri,  4 Dec 2026 01:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8624606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xMwVW6e7
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f03f3631b2so3071875ad.2
        for <linux-kernel@vger.kernel.org>; Thu, 03 Dec 2026 17:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796346219; x=1796951019; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Bl66oT9BrgaWwOfzu8XsIytj1kZnUNsWK4U6vcyApOY=;
        b=xMwVW6e76spp7pKcfRPU6wtLxCeBgIaVHcfaIZGOv/j6qOLtNbHPgrrZ2ve9QqPpHz
         lklvWG3KX+VuNjDE2bTzK/aqwClRoLoFeUSI4dmqFPzl/ySrCthY/TwArpPge88lMigz
         Oyqnz1ParjUVLMglmC7+70JamrnlHHCJ6CInrg3qfKeoBXcUqdhCTqF2IfUNbyP6IbH1
         k4t5xUNiNJ+dGjVxFKlgFIfNB1BuRjp0n6vla1BOe6hksFh8JMi22KGuiNQq4PKID47f
         eMC35baerYMk4pkT+hKNNTc0jhmwCpZVWDMY8y9ZUpbgsgKWduK9gwSsYDEhQNrT/2fl
         kNLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796346219; x=1796951019;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bl66oT9BrgaWwOfzu8XsIytj1kZnUNsWK4U6vcyApOY=;
        b=KHaF2KNPKr2BPqTceimSSrKOTnHBa6LuCIJNbGJVBoh9IJJKgTOyZDFpbkxj/OpLYe
         wM8hZrr2ofUFqi0wkc59HaqiTyAMyafX29y3vs3FULXAj1BJ2SOyBmWHMgYiyBHRsOsp
         OyVZIxQNGYdHr67kROMRRY2+p5GkFAyBYKQFEBuHYNg+kgxJbbUpJN2tJsKslb/kcv9Z
         FkfwgMNkGlLxhm9sirX9DaeNbijtS8s9uV561aq/VgFavonO/qEwEWo4yT8JshB6386F
         msAmd2IF6GpRywCsw9wdGORHBZBwAUNe2jnvBZ+R7HzPEY/tDA9zViDclhzGNUdDYLx8
         pA8Q==
X-Forwarded-Encrypted: i=1; AL+hErFjcI/TGOliuo8Nx0/Rc1pAxluNxG0tDELrYlgi8IhMHDpeVpDTiEy7RmqjqN6IXbM0B9LTlQ1U2lMetVw=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZMRDywV440N02isvbkz9c8IB4w5WPr/a16pc/IG18dpHCyKF4
	hSKULeFsZKTM/2KF6njpxg6ekiiDRG2MHijdd8lzY6hXbFR1buwpJUnn
X-Gm-Gg: AZFdTZcMpfC297ZgJCP/yF/qg1dDWVXpN6hfCwbfrnbhJGf1mijHD/coE+jp+uIyEVa
	7QfXW810Pmebhtg62dE5gsNZircS4NP8UirYn1v1DVziPJgcBrDdGwFELXkS8nNFPvMm2d34ale
	2J8Sacbfo+wHc5aHXHV4kbRhGQt5qC7PA9BTogEoYejvR6dcThnFbwA4O7jObeFWDvpLI7oweir
	Lu5lyuBp3vqvIwkqu9CWsk3SDy4Y11+hS4xw3Bh8A88oETbLn3iJmUrTkfu9bSjTEAtP34IgaE7
	e1lB0cg9OhltKj7sdiJ24RQDAc+p8lCCWP7xhbyMju+cuj1cgiz2IvdF6y0sARr+vDtZBxGCCfu
	HLmXJVzSkyXUjlMpPf/b58AgspFk4PHH7TGINtxEebuR+hFiBI/JpV6HrpJVx7+tJKkNvjPUZaT
	mTmISxj6U+ExVayoj0kP0QeCyyWrT3Tof1fn3xHpejalnF1j/zNTZTadEDsaAiEtaI4H887b48u
	ZH7K+8u54dvIqJJYJhhUHuto/1M+sT4iS6gtVDoZgvvro4hq/Edw7QBtaKj0Q+sik7ZnNggdbUZ
	+m67zRZsAFkLzUDE7I/jvRGIJ/4ouwl/RJynmyqMIxP1lzC1fwo8C/MumxODATSUdvxKdkAI2ra
	ezX30RQlg9vDRpmmJH87yittLkFNYwSLrcD3T++Ni/8Ek6A==
X-Received: by 2002:a17:902:e80d:b0:2e9:7dda:bfc7 with SMTP id d9443c01a7336-2f1ba1a632amr2914535ad.66.1796346219101;
        Thu, 03 Dec 2026 17:03:39 -0800 (PST)
Received: from localhost.localdomain ([183.96.175.225])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b784d7b8sm2211305ad.10.2026.12.03.17.03.35
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 17:03:38 -0800 (PST)
From: Joonho Lee <mynameisjune111@gmail.com>
To: Takashi Iwai <tiwai@suse.de>
Cc: linux-sound@vger.kernel.org,
	anton.yakovlev@opensynergy.com,
	mvaralar@redhat.com,
	tiwai@suse.com,
	perex@perex.cz,
	mst@redhat.com,
	virtualization@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-doc@vger.kernel.org
Subject: Re: [PATCH v33 04/18] ALSA: pcm: notify drivers after linked prepare completes
Date: Fri,  4 Dec 2026 10:03:32 +0900
Message-ID: <179634617856.15491.368694265706846481@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <871p7zyjfb.wl-tiwai@suse.de>
References: <20261113-fix-virtio-snd-recovery-final-v33-0-13a934ad5ece@gmail.com> <20261113-fix-virtio-snd-recovery-final-v33-4-13a934ad5ece@gmail.com> <871p7zyjfb.wl-tiwai@suse.de>
Content-Type: text/plain; charset="utf-8"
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

Hi Takashi,

I tested virtio-snd without "prepare_complete" on QEMU. At first guess I
thought it needs a direct callback at that time, but I think that not
introducing the callback from your introduction is much more beneficial.

But in some cases, if both streams were already PREPARED when B's
re-prepare failed, userspace could still call START on the group. A
started on the device, B rejected START, and ALSA stopped A and returned
-EPIPE. Is this rollback implementation policy is acceptable? Love to
hear your thoughts.

Thanks,
Joonho
