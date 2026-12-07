Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796610305;
	b=1f3M9BwRorwhcMPoqPNuSbxoQfjDl5rsnOAWClgAC2pw+pF2eQoRJMI+9Yl2P18H+5KQ
	 TtMQ/YdxSd5SghVgqLokSKwbLuXbjEFMLTnUps5TfLBGKdDAxhbsPLt5BaYOoZHeEUkgt
	 p5kz1bGcaDA5/1T05fOOz0PBAdfN0MvsHzrGgcE0aVo4LQJ0t1nulIhgzqzoEDp0FY2oJ
	 rTxxAkj/38Fa8+XII1hSngd/hRWnmOJSO8ELMw9ZMPsEqo+qcgyFh0NtAc4Ye8M9kt98G
	 zwTCE0N8zGzMTJ9LpYn1djA1O9qViWjsW3lR407tT3x+deV0dl1yuahdJ8q4k9lMNvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796610305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8XBv2Me3Ob01RLkWzeoi2A+LLr1PZiAYxT/oPsdBzzA=;
	b=sbuk1Do0VvHXa3GS7l4oyk2MvhsZRXuAdyURVKLC0xiPmmIwHjZkZFkf+HnY/k8dwqNg
	 nmw9groDUumkFTDWoimO+ce33RVWXmCZ7pR/nyYSywkj+OMOTwAo6AyphnsfYW+0e/0EO
	 cMKmz9YDe/lEWCBPBV8ht5DV8zMb263CIDnfygLhTGXfZOCMdoSvs9W9IHZ/TmhDV0gA+
	 7yiDIaY6jDMd61jxW1YlYzW8/AuXEl9wynWDmRxhNkiRAYV9ckebuQLNEQIJ9MYCgk0lq
	 ZtKRQsvGrvJIaMxk6/HigPbHb+1z+1DRwPUSf/CoJeHpbeWdeXKWWQtvzjNwHttKOqA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyTHjLci;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06809606A321
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 02:25:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06809606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RyTHjLci
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39f4c0791so16966e87.1
        for <linux-kernel@vger.kernel.org>; Sun, 06 Dec 2026 18:25:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796610303; cv=none;
        d=google.com; s=arc-20260327;
        b=F/s1wmsxPKETTU0M6xvTcon/7eanDnOrYp0hqwHvGTghbLlkx2spz3kFU8cdzzSZMJ
         MpS4reROSVc9VxcJvMkUQMdru5sMwgUxZcZSe02iZ8dPcyAIKWy5oORkBpBZdSWYiZu1
         nn9eRnbGFCm5I0sJylnO0gwkCVeQXfoLqcHRCAjKZewjHlcIusdlvg9YGdW3mY6GfBEl
         IE2gcuLmIrDyJQuywdFUMvwQw0IKq+LCgWkys1qJ9KFhikgYm1GPjbmRywgHvy7gS3iJ
         4BPY4TmUFj5KiUmmCY7FifxOFSJpupeQOqWyGYjxXI7U9NRM7HwAvBSaljZvNQ5mMYTs
         1XAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8XBv2Me3Ob01RLkWzeoi2A+LLr1PZiAYxT/oPsdBzzA=;
        fh=+wuMkNiwYgk7hvmcNfLXLh5aWGYiHJcYfOWVufgE8rk=;
        b=OOE9hnUWILLg/jTTL9dQ9Xz0X4RSXAGGz2+ElNd9Y605MUHLQ7kQ6Lqcua/S/nAXiE
         oRLRFm/bbB+xVTfTxbXq7TalddGiyKdIA2MnJfmJklgES0rANdzynGFaP17zpdOlw0mX
         Nz73B9yQ5p16zGypJFoj9gcY2mv4pycTC4CVwf0GUoQSMM4n+JDCBUMbPh1pB3sXMv8s
         Gs0F41ENPyYcUzNBjg39rUj+Z4C9ZIjCpRlBgOTK+otBlgGfEwHB+wsrnrG5+sNKeDWm
         6ICVyScRIYqLuwZnk3A29ZTT9HyQC4YygYvjBwx1x6wu9X0/KJYuhKUFB1kSSfe7Aj8X
         ZzuQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796610303; x=1797215103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8XBv2Me3Ob01RLkWzeoi2A+LLr1PZiAYxT/oPsdBzzA=;
        b=RyTHjLciXbun3rlN0+d7vtROxWN6XOuqVbRUNIZScI0EiAGkFl+ht9QzqEONRw2GYj
         f2KyT8KpsuXnDJ1nIJTxdMS6nyXvx+fz7b1Oi+riHLJNAtRUBKUqjlfNRtU8Q7b5EyF7
         7OFqmGbh5IjODzSVuQyUyKQjNfRYZQVuSOB8+ypPS9ehHDyOhPLoCbKtcwfPqrBySWJk
         d9zkh3L57fEYqYrCOYyUE1mFub3jbQWBozDkgTJT0qLGB2rwH0kjD1siKhjv1Yg75J+h
         NobXOYY1XMWgwjpcziDKxwI4OZR+7MEWqKRkUEziGO4TbChK7qFv3UMsGLEmfyLdj4Ar
         NW6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796610303; x=1797215103;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8XBv2Me3Ob01RLkWzeoi2A+LLr1PZiAYxT/oPsdBzzA=;
        b=UwRQQNJFLUeeZIpQI7P7kVuXnoB69t4XLCZjfWQxXZpScCH/HfwvfKxvOlQPYhYy7t
         TNmTPxBF1NnrQFJMSEyIUoX4qWV9HKvh/VlBeNK1OVuN0Fl9DaeGwNvMbszsY4wKTrAV
         txqQSBsmEHI8m+AbGfxQORrdMtUhXskihZypitJS7Gad7HSrn4d+J4jBVM1T6fYI9LPo
         DujrFYXTAqFrq/i8XBFtAsBJV0rZmUvn9kqBlzEcphfrk14S5vn3wwXPccBdGGUFKNWo
         jgS1ZldqwAgnMhPdRropyNe/3+r0OIS9BBj74LAMitkATEItbeoFjT4HkXq7y/U8hmE9
         IcLw==
X-Forwarded-Encrypted: i=1; AL+hErFMlqLXujUdyElWzb144Obd6SJapppYhGKGF18335fiq8K6j27tD1ydAefHXog4v0ZCZXgotDNIHgQSayo=@vger.kernel.org
X-Gm-Message-State: AB4q+uECU2T9P5t2smzYwwRm2x3P8mCwK52t6OnIFEQbNEMW0AVM7zzW
	CBxnKa0KE2UtXsRSAJP7ChzH5pk+byB1JirWrNfhBEN74ZE/3IZkUE18uXpuRNYSGxBSetpmQbg
	9aCi6Rhd3AqGcmEQG7529VEGaenGZ5QQ=
X-Gm-Gg: AZFdTZeh2nDsRwbZp2BbnUnlcHXDS4OGw+4VhSDiIRMGX/isrTihLjShS8cmNYR+LxY
	Sy74fKWFJr1ILLreL2KWkmnGwWB2KXcDLnc9cRhslzNdSIjYe4/NYTPaxjGB+jlxb/gRNLoIV6s
	FCEEwDajiFxIW3e6jSxpkY5SBCn0MbymDxrTg+kPL+jfMsQ1GsdXJ5m+vniG1rBkWw+qECYPUzL
	VgXWfiy+J8G9QOe7/BxLXLSaqFRHnDipplg5OAp9hIBRP3eon1BXdWXYD6CeDxsoQvM5mL8WC5Z
	XLUdeWbpCPyW+oD942thDkf3hILnBcWvTOQvSUYUiiqMKhzPrxR/VMzmfWOSI0uKsD4fxxAGWri
	UAdXJQrEqzg4kdBMyvOvey86Qsd04xQc8b2G3sg==
X-Received: by 2002:a05:651c:145:b0:3a7:7ce9:7530 with SMTP id
 38308e7fff4ca-3b00de5d340mr12125041fa.2.1796610302876; Sun, 06 Dec 2026
 18:25:02 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205033951.1811578-2-hanchuanhua802@gmail.com> <15fcad9eccb0b9759966c06ed0fa86761ee12394343897f5a94122355dbfaf90@mail.kernel.org>
In-Reply-To: <15fcad9eccb0b9759966c06ed0fa86761ee12394343897f5a94122355dbfaf90@mail.kernel.org>
From: chuanhua han <hanchuanhua802@gmail.com>
Date: Mon, 7 Dec 2026 10:24:51 +0800
X-Gm-Features: Aa3M54rY0eeVamLDrDhzJSkT2-G272bgMIn_pz_rjl1Q7C7r46oEFCg2pDcWIss
Message-ID: <CAD0eUrbvZ-kGxKtYJ=X8JWbje=SPHnj0FB+y5uSuCReDPtrvYA@mail.gmail.com>
Subject: Re: [RFC PATCH 1/2] mm/mmap_lock: add try_lock_next_vma()
To: bot+bpf-ci@kernel.org
Cc: surenb@google.com, ljs@kernel.org, liam@infradead.org, 
	akpm@linux-foundation.org, yonghong.song@linux.dev, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com, memxor@gmail.com, 
	hanchuanhua@xiaomi.com, vbabka@kernel.org, shakeel.butt@linux.dev, 
	pfalcato@suse.de, david@kernel.org, jannh@google.com, martin.lau@linux.dev, 
	song@kernel.org, jolsa@kernel.org, emil@etsalapatis.com, 
	ihor.solodrai@linux.dev, baohua@kernel.org, linux-mm@kvack.org, 
	bpf@vger.kernel.org, linux-kernel@vger.kernel.org, martin.lau@kernel.org, 
	mason@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 12:15=E2=80=AFPM <bot+bpf-ci@kernel.org> wrote:
> Should the cover letter or changelog state that the series depends on
> 44926897b6c2, or should the series wait until that commit is in the targe=
t
> tree?
The series depends on commit 44926897b6c2 ("mm/vma: drop mm
asynchronously in vma_start_read()"), as the cover letter says. That
commit is in mm-hotfixes-unstable, but not yet in mm-unstable or
bpf-next, so the tree tested here does not have it.

Without that commit, try_lock_next_vma() would run __mmdrop() inside
the caller's RCU read side critical section, so it must not go in
before it.

--
Thanks,
Chuanhua
